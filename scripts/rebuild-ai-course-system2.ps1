$ErrorActionPreference = 'Stop'

$root = 'E:\BaiduNetdiskDownload\-AI-main'
$databaseDir = Join-Path $root 'database'
$workDir = Join-Path $root 'tmp-db-import'
$dbName = 'ai_course_system2'
$sourceDb = 'ai_course_system'
$mysql = 'C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe'
$password = 'Lsx20040302'

New-Item -ItemType Directory -Force -Path $workDir | Out-Null

function Invoke-MySql {
    param(
        [Parameter(Mandatory = $true)][string]$Database,
        [Parameter(Mandatory = $true)][string]$Sql
    )

    $tmpFile = Join-Path $workDir ([System.Guid]::NewGuid().ToString() + '.sql')
    [System.IO.File]::WriteAllText($tmpFile, $Sql, [System.Text.UTF8Encoding]::new($false))
    try {
        $cmd = "`"$mysql`" --default-character-set=utf8mb4 -h localhost -P 3306 -u root -p$password $Database < `"$tmpFile`""
        cmd.exe /d /c $cmd
        if ($LASTEXITCODE -ne 0) {
            throw "mysql exited with code $LASTEXITCODE while executing temporary SQL file $tmpFile"
        }
    } finally {
        Remove-Item -LiteralPath $tmpFile -Force -ErrorAction SilentlyContinue
    }
}

function Get-SanitizedSql {
    param(
        [Parameter(Mandatory = $true)][string]$Path
    )

    $text = [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
    $text = $text.Replace("`r`n", "`n")

    $lines = foreach ($line in ($text -split "`n")) {
        if ($line -match '^\s*USE\s+ai_course_system\s*;?\s*$') {
            "USE $dbName;"
            continue
        }

        if ($line -match '^\s*CREATE DATABASE\b') {
            continue
        }

        if ($line -match '^\s*INSERT INTO ') {
            $line
            continue
        }

        $updated = $line
        if ($updated -match '\sCOMMENT=') {
            $updated = $updated -replace '\s+COMMENT=\x27[^\x27]*\x27', ''
            $updated = $updated -replace '\s+COMMENT=.*?(;)$', '$1'
        }
        if ($updated -match '\sCOMMENT ') {
            $updated = $updated -replace '\s+COMMENT\s+\x27[^\x27]*\x27', ''
            if ($updated -match '\sCOMMENT ') {
                if ($updated.TrimEnd().EndsWith(',')) {
                    $updated = $updated -replace '\s+COMMENT\s+.*?(,)$', '$1'
                } else {
                    $updated = $updated -replace '\s+COMMENT\s+.*?(;)$', '$1'
                }
            }
        }
        $updated
    }

    return ($lines -join "`n")
}

function Import-SqlFile {
    param(
        [Parameter(Mandatory = $true)][string]$FileName,
        [switch]$Optional
    )

    $path = Join-Path $databaseDir $FileName
    Write-Host "Importing $FileName" -ForegroundColor Cyan
    try {
        $sql = Get-SanitizedSql -Path $path
        Invoke-MySql -Database $dbName -Sql $sql
    } catch {
        if ($Optional) {
            Write-Warning "Skipping optional SQL file $FileName because import failed: $($_.Exception.Message)"
        } else {
            throw
        }
    }
}

function Copy-TableFromSource {
    param(
        [Parameter(Mandatory = $true)][string]$TableName
    )

    $sql = @"
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS $dbName.$TableName;
CREATE TABLE $dbName.$TableName LIKE $sourceDb.$TableName;
INSERT INTO $dbName.$TableName SELECT * FROM $sourceDb.$TableName;
SET FOREIGN_KEY_CHECKS=1;
"@
    Write-Host "Copying $TableName from $sourceDb to $dbName" -ForegroundColor Yellow
    Invoke-MySql -Database 'mysql' -Sql $sql
}

function Test-SourceTableExists {
    param(
        [Parameter(Mandatory = $true)][string]$TableName
    )

    $sql = "SELECT COUNT(*) AS total FROM information_schema.tables WHERE table_schema = '$sourceDb' AND table_name = '$TableName';"
    $tmpFile = Join-Path $workDir ([System.Guid]::NewGuid().ToString() + '.sql')
    [System.IO.File]::WriteAllText($tmpFile, $sql, [System.Text.UTF8Encoding]::new($false))
    try {
        $result = Get-Content -Raw -Encoding UTF8 $tmpFile | & $mysql --batch --skip-column-names --default-character-set=utf8mb4 -h localhost -P 3306 -u root "-p$password" mysql
        if ($LASTEXITCODE -ne 0) {
            throw "mysql exited with code $LASTEXITCODE while checking table existence for $TableName"
        }
        return ($result.Trim() -eq '1')
    } finally {
        Remove-Item -LiteralPath $tmpFile -Force -ErrorAction SilentlyContinue
    }
}

function Add-ResourceRecord {
    param(
        [Parameter(Mandatory = $true)][string]$Title,
        [Parameter(Mandatory = $true)][string]$Description,
        [Parameter(Mandatory = $true)][string]$FileName,
        [Parameter(Mandatory = $true)][string]$FilePath,
        [Parameter(Mandatory = $true)][Int64]$FileSize,
        [Parameter(Mandatory = $true)][string]$FileType,
        [Parameter(Mandatory = $true)][int]$CategoryId
    )

    $safeTitle = $Title.Replace("'", "''")
    $safeDescription = $Description.Replace("'", "''")
    $safeFileName = $FileName.Replace("'", "''")
    $safeFilePath = $FilePath.Replace("'", "''")
    $safeFileType = $FileType.Replace("'", "''")

    $sql = @"
INSERT INTO resource (category_id, title, description, file_name, file_path, file_size, file_type, download_count, status)
SELECT $CategoryId, '$safeTitle', '$safeDescription', '$safeFileName', '$safeFilePath', $FileSize, '$safeFileType', 0, 1
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM resource WHERE file_path = '$safeFilePath'
);
"@
    Invoke-MySql -Database $dbName -Sql $sql
}

Write-Host 'Rebuilding ai_course_system2 from database/ scripts only...' -ForegroundColor Green

Invoke-MySql -Database 'mysql' -Sql @"
DROP DATABASE IF EXISTS $dbName;
CREATE DATABASE $dbName DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
"@

$requiredFiles = @(
    'ai_course_system.sql',
    'create_tech_article.sql',
    'create_assessment_tables.sql',
    'insert_assessment_test_data.sql',
    'create_competition.sql',
    'create_wechat_account.sql',
    'create_app_knowledge_point.sql',
    'create_experiment_tables.sql',
    'create_resource_submission.sql',
    'create_learning_roadmap.sql',
    'create_ethics_banner.sql',
    'create_ethics_workshop.sql',
    'add_user_points.sql',
    'fix_ability_dependencies.sql'
)

$optionalFiles = @(
    'create_question_bank.sql',
    'law_case_submission.sql'
)

foreach ($file in $requiredFiles) {
    Import-SqlFile -FileName $file
}

foreach ($file in $optionalFiles) {
    Import-SqlFile -FileName $file -Optional
}

foreach ($table in @('showcase_work', 'kg_knowledge_point', 'kg_learning_roadmap', 'kg_roadmap_item', 'kg_roadmap_topic')) {
    if (Test-SourceTableExists -TableName $table) {
        Copy-TableFromSource -TableName $table
    } else {
        Write-Warning "Skipping source table copy for $table because it does not exist in $sourceDb"
    }
}

$resourceDir = Join-Path $root 'backend\uploads\ai_intro'
if (Test-Path $resourceDir) {
    $files = Get-ChildItem -Path $resourceDir -File | Sort-Object Name
    foreach ($file in $files) {
        $categoryId = if ($file.Extension -in '.ppt', '.pptx') { 1 } else { 5 }
        $desc = if ($file.Extension -in '.ppt', '.pptx') { '项目内置课程 PPT 资源' } else { '项目内置课程讲义资源' }
        Add-ResourceRecord -Title $file.BaseName -Description $desc -FileName $file.Name -FilePath $file.FullName.Replace('\', '/') -FileSize $file.Length -FileType $file.Extension.TrimStart('.') -CategoryId $categoryId
    }
}

Write-Host 'Database rebuild complete.' -ForegroundColor Green
