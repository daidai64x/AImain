$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

$backendPort = 8080
$frontendPort = 8081
$mysqlPort = 3306
$javaPath = 'D:\jdk-21.0.10.7-hotspot\bin\java.exe'
$mysqlExe = 'C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe'
$dbName = 'ai_course_system2'
$dbUser = 'root'
$dbPassword = 'Lsx20040302'
$backendJar = Join-Path $scriptDir 'backend\target\ai-course-backend-1.0.0.jar'
$backendLog = Join-Path $scriptDir 'backend-run.log'
$backendErrLog = Join-Path $scriptDir 'backend-run.err.log'
$frontendLog = Join-Path $scriptDir 'frontend-run.log'
$frontendErrLog = Join-Path $scriptDir 'frontend-run.err.log'

function Write-Step($message) {
    Write-Host ""
    Write-Host $message -ForegroundColor Yellow
}

function Test-PortListening {
    param([int]$Port)
    $result = cmd /c "netstat -ano | findstr LISTENING | findstr :$Port"
    return ($LASTEXITCODE -eq 0 -and -not [string]::IsNullOrWhiteSpace(($result | Out-String)))
}

function Stop-PortProcess {
    param([int]$Port)

    $lines = cmd /c "netstat -ano -p tcp | findstr LISTENING | findstr :$Port"
    $processIds = @()
    foreach ($line in $lines) {
        $parts = $line.Trim() -split '\s+'
        if ($parts.Count -lt 5) {
            continue
        }

        $localPort = [int]($parts[1].Substring($parts[1].LastIndexOf(':') + 1))
        if ($localPort -eq $Port) {
            $processIds += [int]$parts[4]
        }
    }

    foreach ($processId in ($processIds | Sort-Object -Unique)) {
        $process = Get-Process -Id $processId -ErrorAction SilentlyContinue
        if ($process) {
            Write-Host "Stopping process $($process.ProcessName) ($($process.Id)) on port $Port" -ForegroundColor DarkYellow
            Stop-Process -Id $process.Id -Force
        }
    }
}

function Test-MySqlReady {
    if (-not (Test-Path $mysqlExe)) {
        throw "MySQL client not found: $mysqlExe"
    }

    $startInfo = New-Object System.Diagnostics.ProcessStartInfo
    $startInfo.FileName = $mysqlExe
    $startInfo.Arguments = "--host=localhost --port=$mysqlPort --user=$dbUser --password=$dbPassword --database=$dbName --batch --skip-column-names --execute=`"SELECT 1;`""
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true

    $process = New-Object System.Diagnostics.Process
    $process.StartInfo = $startInfo
    $null = $process.Start()
    $output = $process.StandardOutput.ReadToEnd().Trim()
    $null = $process.StandardError.ReadToEnd()
    $process.WaitForExit()

    return ($process.ExitCode -eq 0 -and $output -eq '1')
}

function Wait-Until {
    param(
        [Parameter(Mandatory = $true)][scriptblock]$Condition,
        [Parameter(Mandatory = $true)][string]$Description,
        [int]$TimeoutSeconds = 60,
        [int]$IntervalSeconds = 2
    )

    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    while ((Get-Date) -lt $deadline) {
        try {
            if (& $Condition) {
                Write-Host "${Description}: OK" -ForegroundColor Green
                return
            }
        } catch {
        }
        Start-Sleep -Seconds $IntervalSeconds
    }

    throw "$Description timed out after $TimeoutSeconds seconds."
}

function Test-Http200 {
    param([string]$Url)
    try {
        $response = Invoke-WebRequest -UseBasicParsing $Url -TimeoutSec 10
        return ($response.StatusCode -eq 200)
    } catch {
        return $false
    }
}

function Get-AdminToken {
    try {
        $response = Invoke-RestMethod -Method Post -Uri "http://localhost:$backendPort/api/auth/login" -ContentType 'application/json' -Body '{"username":"admin","password":"123456"}' -TimeoutSec 10
        return $response.data.token
    } catch {
        return $null
    }
}

function Test-AuthorizedEndpoint {
    param(
        [string]$Token,
        [string]$Url
    )

    if ([string]::IsNullOrWhiteSpace($Token)) {
        return $false
    }

    try {
        $response = Invoke-WebRequest -UseBasicParsing $Url -Headers @{ Authorization = "Bearer $Token" } -TimeoutSec 10
        return ($response.StatusCode -eq 200)
    } catch {
        return $false
    }
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AI Learning System Starting..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Step "[0/4] Cleaning old backend/frontend processes..."
Stop-PortProcess -Port $backendPort
Stop-PortProcess -Port $frontendPort
Start-Sleep -Seconds 2

Write-Step "[1/4] Verifying MySQL readiness..."
Wait-Until -Description "MySQL port $mysqlPort listening" -TimeoutSeconds 30 -Condition {
    Test-PortListening -Port $mysqlPort
}
Wait-Until -Description "Database $dbName reachable" -TimeoutSeconds 30 -Condition {
    Test-MySqlReady
}

if (-not (Test-Path $javaPath)) {
    throw "JDK not found: $javaPath"
}

$env:JAVA_HOME = Split-Path -Parent (Split-Path -Parent $javaPath)
$env:Path = "$(Join-Path $env:JAVA_HOME 'bin');$env:Path"
$backendSource = Join-Path $scriptDir 'backend\src'
$jarNeedsBuild = -not (Test-Path $backendJar)
if (-not $jarNeedsBuild) {
    $jarTimestamp = (Get-Item $backendJar).LastWriteTime
    $jarNeedsBuild = $null -ne (Get-ChildItem $backendSource -Recurse -File | Where-Object { $_.LastWriteTime -gt $jarTimestamp } | Select-Object -First 1)
}

if ($jarNeedsBuild) {
    Write-Step "Backend sources changed; rebuilding with JDK 21..."
    $mavenCommand = (Get-Command mvn.cmd -ErrorAction Stop).Source
    Push-Location (Join-Path $scriptDir 'backend')
    try {
        & $mavenCommand -DskipTests package
        if ($LASTEXITCODE -ne 0) {
            throw "Backend build failed with exit code $LASTEXITCODE."
        }
    } finally {
        Pop-Location
    }
}

Clear-Content -Path $backendLog -ErrorAction SilentlyContinue
Clear-Content -Path $backendErrLog -ErrorAction SilentlyContinue
Clear-Content -Path $frontendLog -ErrorAction SilentlyContinue
Clear-Content -Path $frontendErrLog -ErrorAction SilentlyContinue

Write-Step "[2/4] Starting backend..."
$backendCommand = "cd /d `"$scriptDir\backend`" && `"$javaPath`" -jar target\ai-course-backend-1.0.0.jar 1>> `"$backendLog`" 2>> `"$backendErrLog`""
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", $backendCommand -WindowStyle Hidden

Wait-Until -Description "Backend port $backendPort listening" -TimeoutSeconds 60 -Condition {
    Test-PortListening -Port $backendPort
}
Wait-Until -Description "Announcement API ready" -TimeoutSeconds 60 -Condition {
    Test-Http200 -Url "http://localhost:$backendPort/api/announcement/list?page=1&size=1"
}
Wait-Until -Description "Competition API ready" -TimeoutSeconds 60 -Condition {
    Test-Http200 -Url "http://localhost:$backendPort/api/competition/list"
}

$adminToken = $null
Wait-Until -Description "Admin login ready" -TimeoutSeconds 60 -Condition {
    $script:adminToken = Get-AdminToken
    -not [string]::IsNullOrWhiteSpace($script:adminToken)
}
Wait-Until -Description "Protected progress API ready" -TimeoutSeconds 60 -Condition {
    Test-AuthorizedEndpoint -Token $script:adminToken -Url "http://localhost:$backendPort/api/progress/user"
}
Wait-Until -Description "Assessment overview API ready" -TimeoutSeconds 60 -Condition {
    Test-AuthorizedEndpoint -Token $script:adminToken -Url "http://localhost:$backendPort/api/assessment/overview"
}

Write-Step "[3/4] Starting frontend..."
$frontendCommand = "cd /d `"$scriptDir\frontend`" && npm run serve 1>> `"$frontendLog`" 2>> `"$frontendErrLog`""
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", $frontendCommand -WindowStyle Hidden

Wait-Until -Description "Frontend port $frontendPort listening" -TimeoutSeconds 90 -Condition {
    Test-PortListening -Port $frontendPort
}
Wait-Until -Description "Frontend homepage ready" -TimeoutSeconds 90 -Condition {
    Test-Http200 -Url "http://localhost:$frontendPort/"
}

Write-Step "[4/4] Startup complete"
Write-Host "Backend : http://localhost:$backendPort/api" -ForegroundColor White
Write-Host "Frontend: http://localhost:$frontendPort/" -ForegroundColor White
Write-Host "Database: $dbName" -ForegroundColor White
Write-Host "Test Account: admin / 123456" -ForegroundColor Gray
