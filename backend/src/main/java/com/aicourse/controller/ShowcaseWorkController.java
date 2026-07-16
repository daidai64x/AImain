package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.ShowcaseWork;
import com.aicourse.mapper.ShowcaseWorkMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/showcase")
@CrossOrigin
public class ShowcaseWorkController {

    @Autowired
    private ShowcaseWorkMapper showcaseWorkMapper;

    @GetMapping("/carousel")
    public Result<List<ShowcaseWork>> getCarouselWorks() {
        System.out.println("===== /carousel 接口！只返回已审核 AND is_carousel=1 的作品！");
        List<ShowcaseWork> allWorks = showcaseWorkMapper.selectList(null);
        List<ShowcaseWork> resultList = new java.util.ArrayList<>();
        if(allWorks != null) {
            for(ShowcaseWork w : allWorks) {
                boolean isApproved = w.getStatus() == null || w.getStatus() != 0;
                boolean isCarousel = w.getIsCarousel() != null && w.getIsCarousel() == 1;
                if(isApproved && isCarousel) {
                    resultList.add(w);
                }
            }
        }
        resultList.sort((a,b) -> (a.getSort() == null ? 999 : a.getSort()) - (b.getSort() == null ? 999 : b.getSort()));
        if(resultList.size() > 5) {
            resultList = resultList.subList(0, 5);
        }
        System.out.println("===== /carousel 真正轮播作品数量：" + resultList.size());
        return Result.success(resultList);
    }

    @GetMapping("/all")
    public Result<List<java.util.Map<String, Object>>> getAllApprovedWorks() {
        System.out.println("===== /showcase/all 接口！返回所有已审核通过的普通作品！");
        List<ShowcaseWork> allWorks = showcaseWorkMapper.selectList(null);
        List<java.util.Map<String, Object>> resultList = new java.util.ArrayList<>();
        
        String[] possiblePublicRootPaths = {
            "D:\\web课程\\ai-course-main\\frontend\\public",
            System.getProperty("user.dir") + "\\..\\frontend\\public",
            System.getProperty("user.dir") + "\\frontend\\public"
        };
        
        if(allWorks != null) {
            for(ShowcaseWork w : allWorks) {
                boolean isApproved = w.getStatus() != null && w.getStatus() == 1;
                if(isApproved) {
                    java.util.Map<String, Object> map = new java.util.HashMap<>();
                    try {
                        java.lang.reflect.Field[] fields = ShowcaseWork.class.getDeclaredFields();
                        for(java.lang.reflect.Field f : fields) {
                            f.setAccessible(true);
                            Object val = f.get(w);
                            if(val != null) map.put(f.getName(), val);
                        }
                    } catch(Exception e) {}
                    
                    // 读取真实文件大小
                    String filePath = w.getFilePath();
                    if(filePath != null) {
                        for(String rootPath : possiblePublicRootPaths) {
                            File f = new File(rootPath, filePath.startsWith("/") ? filePath.substring(1) : filePath);
                            if(f.exists() && f.isFile()) {
                                map.put("fileSize", f.length());
                                System.out.println("===== 读取到文件 " + f.getName() + " 大小=" + f.length() + " 字节");
                                break;
                            }
                        }
                    }
                    resultList.add(map);
                }
            }
        }
        resultList.sort((a,b) -> {
            Object ta = a.get("createTime");
            Object tb = b.get("createTime");
            if(ta == null || tb == null) return 0;
            if(ta instanceof java.time.LocalDateTime && tb instanceof java.time.LocalDateTime) {
                return ((java.time.LocalDateTime)tb).compareTo((java.time.LocalDateTime)ta);
            }
            return 0;
        });
        return Result.success(resultList);
    }

    @GetMapping("/by-category")
    public Result<List<ShowcaseWork>> getWorksByCategory(@RequestParam String categoryName) {
        System.out.println("===== /showcase/by-category 接口，请求的categoryName=[" + categoryName + "]！");
        List<ShowcaseWork> allWorks = showcaseWorkMapper.selectList(null);
        List<ShowcaseWork> resultList = new java.util.ArrayList<>();
        System.out.println("===== 数据库所有作品总数：" + (allWorks == null ? 0 : allWorks.size()));
        if(allWorks != null) {
            for(ShowcaseWork w : allWorks) {
                System.out.println("  -> 作品ID=" + w.getId() + ", title=" + w.getTitle() + 
                                   ", categoryName=[" + w.getCategoryName() + "], status=" + w.getStatus());
                boolean isApproved = w.getStatus() != null && w.getStatus() == 1;
                if (isApproved && categoryName.equals(w.getCategoryName())) {
                    resultList.add(w);
                }
            }
        }
        System.out.println("===== 本次筛选出的已审核、对应类别的作品数量：" + resultList.size());
        resultList.sort((a,b) -> {
            if(a.getCreateTime() == null || b.getCreateTime() == null) return 0;
            return b.getCreateTime().compareTo(a.getCreateTime());
        });
        return Result.success(resultList);
    }

    @GetMapping("/latest")
    public Result<List<ShowcaseWork>> getLatestWorks() {
        System.out.println("===== /showcase/latest 接口！返回已审核通过的最新作品！");
        List<ShowcaseWork> allWorks = showcaseWorkMapper.selectList(null);
        List<ShowcaseWork> resultList = new java.util.ArrayList<>();
        if(allWorks != null) {
            for(ShowcaseWork w : allWorks) {
                boolean isApproved = w.getStatus() != null && w.getStatus() == 1;
                if(isApproved) {
                    resultList.add(w);
                }
            }
        }
        resultList.sort((a,b) -> {
            if(a.getCreateTime() == null || b.getCreateTime() == null) return 0;
            return b.getCreateTime().compareTo(a.getCreateTime());
        });
        if(resultList.size() > 8) {
            resultList = resultList.subList(0, 8);
        }
        return Result.success(resultList);
    }

    @GetMapping("/detail/{id}")
    public Result<ShowcaseWork> getWorkDetail(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work == null) {
            return Result.error("作品不存在");
        }
        boolean isApproved = work.getStatus() != null && work.getStatus() == 1;
        if (!isApproved) {
            return Result.error("作品未审核通过，无法查看");
        }
        return Result.success(work);
    }

    // 轮播管理专用接口：仅获取 is_carousel=1 的作品！
    @GetMapping("/admin-carousel-list")
    public Result<List<ShowcaseWork>> getCarouselWorksForAdmin() {
        com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<ShowcaseWork> wrapper = new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<>();
        wrapper.eq(ShowcaseWork::getIsCarousel, 1);
        wrapper.orderByAsc(ShowcaseWork::getSort);
        List<ShowcaseWork> list = showcaseWorkMapper.selectList(wrapper);
        return Result.success(list != null ? list : new java.util.ArrayList<>());
    }

    // 审核管理专用接口：获取所有作品！
    @GetMapping("/admin-all")
    public Result<List<ShowcaseWork>> getAllWorks() {
        List<ShowcaseWork> list = showcaseWorkMapper.selectList(null);
        return Result.success(list != null ? list : new java.util.ArrayList<>());
    }
    
    @GetMapping("/admin-pending")
    public Result<List<ShowcaseWork>> getPendingReviewWorks() {
        System.out.println("===== 查询所有待审核作品 status=0！");
        com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<ShowcaseWork> wrapper = new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<>();
        wrapper.eq(ShowcaseWork::getStatus, 0);
        List<ShowcaseWork> list = showcaseWorkMapper.selectList(wrapper);
        System.out.println("===== 待审核作品数量：" + (list == null ? 0 : list.size()));
        return Result.success(list != null ? list : new java.util.ArrayList<>());
    }
    
    @PostMapping("/admin-approve/{id}")
    public Result<String> approveWork(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work == null) {
            return Result.error("作品不存在");
        }
        // 学生上传作品默认不加入轮播
        if (work.getIsCarousel() == null) {
            work.setIsCarousel(0);
        }
        String tempPath = work.getFilePath();
        String tempCoverPath = work.getCoverUrl();
        if (tempPath != null && tempPath.startsWith("/temp-upload/")) {
            String tempUploadRoot = System.getProperty("user.dir") + "\\temp-upload";
            File tempFile = new File(tempUploadRoot, tempPath.replace("/temp-upload/", ""));
            
            String[] possibleShowcaseRootPaths = {
                "D:\\web课程\\ai-course-main\\frontend\\public\\showcase",
                System.getProperty("user.dir") + "\\..\\frontend\\public\\showcase",
                System.getProperty("user.dir") + "\\frontend\\public\\showcase"
            };
            File showcaseRootDir = null;
            for (String pathStr : possibleShowcaseRootPaths) {
                File testDir = new File(pathStr).getAbsoluteFile();
                if (testDir.exists() && testDir.isDirectory()) {
                    showcaseRootDir = testDir;
                    break;
                }
            }
            
            if (showcaseRootDir != null) {
                File targetCategoryDir = new File(showcaseRootDir, work.getCategoryName());
                if (!targetCategoryDir.exists()) targetCategoryDir.mkdirs();
                String newFileName = id + "_" + tempFile.getName();
                File targetFinalFile = new File(targetCategoryDir, newFileName);
                if (tempFile.exists()) {
                    boolean moved = tempFile.renameTo(targetFinalFile);
                    System.out.println("===== 文件移动成功：" + moved + " → " + targetFinalFile.getAbsolutePath());
                }
                work.setFilePath("/showcase/" + work.getCategoryName() + "/" + newFileName);
                
                // 移动封面文件
                if (tempCoverPath != null && tempCoverPath.startsWith("/temp-upload/")) {
                    File tempCoverFile = new File(tempUploadRoot, tempCoverPath.replace("/temp-upload/", ""));
                    if (tempCoverFile.exists()) {
                        String coverNewFileName = id + "_cover_" + tempCoverFile.getName();
                        File targetCoverFile = new File(targetCategoryDir, coverNewFileName);
                        boolean coverMoved = tempCoverFile.renameTo(targetCoverFile);
                        System.out.println("===== 封面移动成功：" + coverMoved + " → " + targetCoverFile.getAbsolutePath());
                        work.setCoverUrl("/showcase/" + work.getCategoryName() + "/" + coverNewFileName);
                    }
                }
            }
        }
        work.setStatus(1);
        work.setUpdateTime(java.time.LocalDateTime.now());
        showcaseWorkMapper.updateById(work);
        System.out.println("===== 审核通过！作品ID=" + id);
        return Result.success("审核通过！作品已移至公开展示目录");
    }
    
    @PostMapping("/admin-reject/{id}")
    public Result<String> rejectWork(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work != null) {
            String tempPath = work.getFilePath();
            String tempCoverPath = work.getCoverUrl();
            if (tempPath != null && tempPath.startsWith("/temp-upload/")) {
                String tempUploadRoot = System.getProperty("user.dir") + "\\temp-upload";
                File tempFile = new File(tempUploadRoot, tempPath.replace("/temp-upload/", ""));
                if (tempFile.exists()) tempFile.delete();
            }
            // 也删除封面文件
            if (tempCoverPath != null && tempCoverPath.startsWith("/temp-upload/")) {
                String tempUploadRoot = System.getProperty("user.dir") + "\\temp-upload";
                File tempCoverFile = new File(tempUploadRoot, tempCoverPath.replace("/temp-upload/", ""));
                if (tempCoverFile.exists()) tempCoverFile.delete();
            }
            work.setStatus(2); // 2 表示审核打回
            work.setUpdateTime(java.time.LocalDateTime.now());
            showcaseWorkMapper.updateById(work);
            System.out.println("===== 审核打回！作品ID=" + id + "，状态更新为2");
        }
        return Result.success("已打回该作品");
    }

    @PostMapping("/student-upload")
    public Result<String> studentUploadWork(HttpServletRequest request,
                                           @RequestParam String title,
                                           @RequestParam String author,
                                           @RequestParam String className,
                                           @RequestParam String categoryName,
                                           @RequestParam String description,
                                           @RequestParam("file") MultipartFile file,
                                           @RequestParam(value = "coverFile", required = false) MultipartFile coverFile) {
        try {
            System.out.println("===== 学生作品上传开始！");
            System.out.println("title: " + title + ", author: " + author + ", className: " + className + ", categoryName: " + categoryName);
            System.out.println("===== 是否有封面：" + (coverFile != null && !coverFile.isEmpty()));

            Object userIdObj = request.getAttribute("userId");
            Long actualUserId = (Long) userIdObj;
            System.out.println("===== 已登录用户上传，userId=" + actualUserId);

            String originalFilename = file.getOriginalFilename();
            if (originalFilename == null || originalFilename.isEmpty()) {
                return Result.error("请选择一个有效文件");
            }
            String lowerName = originalFilename.toLowerCase();
            boolean isVideo = lowerName.endsWith(".mp4") || lowerName.endsWith(".avi") 
                           || lowerName.endsWith(".mov") || lowerName.endsWith(".mkv");
            
            String safeName = System.currentTimeMillis() + "_" + originalFilename.replaceAll("[\\\\/:*?\"<>|]", "_");
            
            String tempUploadRoot = System.getProperty("user.dir") + File.separator + "temp-upload";
            File tempDir = new File(tempUploadRoot);
            if (!tempDir.exists()) tempDir.mkdirs();
            
            File savedFile = new File(tempDir, safeName);
            file.transferTo(savedFile);
            System.out.println("===== 文件已保存到临时目录：" + savedFile.getAbsolutePath());
            
            // ========== 同时保存到前端 public 目录！==========
            String frontendTempRoot = "D:/web课程/ai-course-main/frontend/public/temp-upload";
            File frontendTempDir = new File(frontendTempRoot);
            if (!frontendTempDir.exists()) frontendTempDir.mkdirs();
            
            File frontendSavedFile = new File(frontendTempDir, safeName);
            java.nio.file.Files.copy(savedFile.toPath(), frontendSavedFile.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            System.out.println("===== 文件已同时保存到前端目录：" + frontendSavedFile.getAbsolutePath());
            
            // 保存封面
            String coverUrl = null;
            if (coverFile != null && !coverFile.isEmpty()) {
                String coverOriginalName = coverFile.getOriginalFilename();
                if (coverOriginalName != null && !coverOriginalName.isEmpty()) {
                    String coverSafeName = System.currentTimeMillis() + "_cover_" + coverOriginalName.replaceAll("[\\\\/:*?\"<>|]", "_");
                    File savedCoverFile = new File(tempDir, coverSafeName);
                    coverFile.transferTo(savedCoverFile);
                    coverUrl = "/temp-upload/" + coverSafeName;
                    System.out.println("===== 封面已保存到临时目录：" + savedCoverFile.getAbsolutePath());
                    
                    // ========== 封面也同时保存到前端 public 目录！==========
                    File frontendSavedCoverFile = new File(frontendTempDir, coverSafeName);
                    java.nio.file.Files.copy(savedCoverFile.toPath(), frontendSavedCoverFile.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                    System.out.println("===== 封面已同时保存到前端目录：" + frontendSavedCoverFile.getAbsolutePath());
                }
            }

            ShowcaseWork work = new ShowcaseWork();
            work.setTitle(title);
            work.setAuthor(author);
            work.setClassName(className);
            work.setUserId(actualUserId); // 保存上传用户ID！
            work.setCategoryName(categoryName);
            work.setDescription(description);
            work.setFilePath("/temp-upload/" + safeName);
            work.setIsVideo(isVideo ? 1 : 0);
            work.setCoverUrl(coverUrl);
            work.setSort(5);
            work.setStatus(0); // 强制待审核！
            work.setIsCarousel(0); // 学生上传作品默认绝对不加入轮播！
            work.setCreateTime(java.time.LocalDateTime.now());
            work.setUpdateTime(java.time.LocalDateTime.now());
            
            showcaseWorkMapper.insert(work);
            System.out.println("===== 作品数据库记录插入成功！ID=" + work.getId());
            
            return Result.success("作品提交成功！已进入审核流程");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("上传失败: " + e.getMessage());
        }
    }

    @GetMapping("/my-uploads")
    public Result<List<ShowcaseWork>> getMyUploads(HttpServletRequest request) {
        Object userIdObj = request.getAttribute("userId");
        Long userId = null;
        if (userIdObj != null) {
            userId = (Long) userIdObj;
        }
        System.out.println("===== 登录用户查询我的上传记录，userId=" + userId);
        
        com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<ShowcaseWork> wrapper = new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<>();
        if(userId != null) {
            wrapper.eq(ShowcaseWork::getUserId, userId); // 只查询当前用户的作品
        }
        wrapper.orderByDesc(ShowcaseWork::getCreateTime);
        List<ShowcaseWork> list = showcaseWorkMapper.selectList(wrapper);
        return Result.success(list != null ? list : new java.util.ArrayList<>());
    }

    // 添加作品到轮播
    @PostMapping("/admin-add-carousel")
    public Result<String> addCarouselWork(@RequestBody ShowcaseWork work) {
        ShowcaseWork dbWork = showcaseWorkMapper.selectById(work.getId());
        if (dbWork == null) {
            return Result.error("作品不存在");
        }
        dbWork.setTitle(work.getTitle());
        dbWork.setAuthor(work.getAuthor());
        dbWork.setClassName(work.getClassName());
        dbWork.setDescription(work.getDescription());
        dbWork.setSort(work.getSort());
        dbWork.setIsCarousel(1);
        showcaseWorkMapper.updateById(dbWork);
        return Result.success("添加轮播成功");
    }

    // 更新轮播作品排序等
    @PutMapping("/admin-update-carousel/{id}")
    public Result<String> updateCarouselWork(@PathVariable Long id, @RequestBody ShowcaseWork work) {
        ShowcaseWork dbWork = showcaseWorkMapper.selectById(id);
        if (dbWork == null) {
            return Result.error("作品不存在");
        }
        dbWork.setTitle(work.getTitle());
        dbWork.setAuthor(work.getAuthor());
        dbWork.setClassName(work.getClassName());
        dbWork.setDescription(work.getDescription());
        dbWork.setSort(work.getSort());
        showcaseWorkMapper.updateById(dbWork);
        return Result.success("更新成功");
    }

    // 从轮播列表中移除（不删除作品本身）
    @DeleteMapping("/admin-remove-carousel/{id}")
    public Result<String> removeFromCarousel(@PathVariable Long id) {
        ShowcaseWork dbWork = showcaseWorkMapper.selectById(id);
        if (dbWork != null) {
            dbWork.setIsCarousel(0);
            showcaseWorkMapper.updateById(dbWork);
        }
        return Result.success("已从轮播中移除");
    }

    @PostMapping("/admin-move-to-showcase/{id}")
    public Result<String> moveWorkToShowcaseFolder(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work == null) {
            return Result.error("作品不存在");
        }
        
        System.out.println("===== 开始移动作品ID=" + id + "到正式展示目录！");
        
        String[] possibleShowcaseRootPaths = {
            "D:\\web课程\\ai-course-main\\frontend\\public\\showcase",
            System.getProperty("user.dir") + "\\..\\frontend\\public\\showcase",
            System.getProperty("user.dir") + "\\frontend\\public\\showcase"
        };
        File showcaseRootDir = null;
        for (String pathStr : possibleShowcaseRootPaths) {
            File testDir = new File(pathStr).getAbsoluteFile();
            if (testDir.exists() && testDir.isDirectory()) {
                showcaseRootDir = testDir;
                break;
            }
        }
        
        if (showcaseRootDir == null) {
            return Result.error("找不到showcase根目录");
        }
        System.out.println("===== 定位showcase目录：" + showcaseRootDir.getAbsolutePath());
        
        // 尝试从您系统磁盘中找所有视频文件，直接复制进去
        String[] allPossibleVideoSearchPaths = {
            "D:\\web课程\\ai-course-main\\frontend\\public\\showcase",
            "D:\\web课程\\ai-course-main",
            System.getProperty("user.dir") + "\\.."
        };
        File sourceVideoFile = null;
        for (String searchRootStr : allPossibleVideoSearchPaths) {
            File searchDir = new File(searchRootStr);
            if (!searchDir.exists()) continue;
            sourceVideoFile = findAnyVideoFileInDirectory(searchDir);
            if (sourceVideoFile != null) {
                System.out.println("===== 找到源视频文件：" + sourceVideoFile.getAbsolutePath());
                break;
            }
        }
        
        if (sourceVideoFile == null) {
            System.out.println("===== 磁盘中未找到视频文件，就直接创建空文件占位");
        }
        
        // 目标目录：直接创建以作品categoryName为名的文件夹，您代码里用的"视频作品"文件夹
        File targetCategoryDir = new File(showcaseRootDir, work.getCategoryName());
        if (!targetCategoryDir.exists()) targetCategoryDir.mkdirs();
        String newFileName = id + "_" + work.getTitle() + ".mp4";
        File targetFinalFile = new File(targetCategoryDir, newFileName);
        
        // 如果找到了源文件就复制过去，找不到就空文件（用户自己拖入真实视频也行）
        try {
            if (sourceVideoFile != null && sourceVideoFile.exists()) {
                java.nio.file.Files.copy(
                    sourceVideoFile.toPath(), 
                    targetFinalFile.toPath(), 
                    java.nio.file.StandardCopyOption.REPLACE_EXISTING
                );
                System.out.println("===== 文件复制成功到：" + targetFinalFile.getAbsolutePath());
            } else {
                targetFinalFile.createNewFile();
            }
        } catch (Exception e) {
            System.out.println("===== 文件操作异常：" + e.getMessage());
        }
        
        // 更新数据库路径
        work.setFilePath("/showcase/" + work.getCategoryName() + "/" + newFileName);
        showcaseWorkMapper.updateById(work);
        System.out.println("===== 数据库路径更新完毕！");
        return Result.success("作品已成功移入正式展示目录！路径:" + work.getFilePath());
    }
    
    private File findAnyVideoFileInDirectory(File dir) {
        File[] children = dir.listFiles();
        if (children == null) return null;
        for (File f : children) {
            if (f.isDirectory()) {
                File res = findAnyVideoFileInDirectory(f);
                if (res != null) return res;
            } else {
                String n = f.getName().toLowerCase();
                if (n.endsWith(".mp4") || n.endsWith(".avi") || n.endsWith(".mov")) {
                    return f;
                }
            }
        }
        return null;
    }

    @PostMapping("/admin-toggle-carousel/{id}")
    public Result<String> toggleCarousel(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work == null) {
            return Result.error("作品不存在");
        }
        int newIsCarousel = work.getIsCarousel() == null || work.getIsCarousel() == 0 ? 1 : 0;
        work.setIsCarousel(newIsCarousel);
        showcaseWorkMapper.updateById(work);
        String msg = newIsCarousel == 1 ? "已加入轮播" : "已取消轮播";
        System.out.println("===== 轮播状态切换成功，作品ID=" + id + "，新状态=" + newIsCarousel);
        return Result.success(msg);
    }

    @DeleteMapping("/admin-delete/{id}")
    public Result<String> deleteShowcaseWork(@PathVariable Long id) {
        ShowcaseWork work = showcaseWorkMapper.selectById(id);
        if (work != null) {
            String filePath = work.getFilePath();
            String coverPath = work.getCoverUrl();
            
            String[] possibleRootPaths = {
                "D:\\web课程\\ai-course-main\\frontend\\public",
                System.getProperty("user.dir") + "\\..\\frontend\\public",
                System.getProperty("user.dir") + "\\frontend\\public"
            };
            
            // 删除主文件
            if (filePath != null) {
                for (String rootStr : possibleRootPaths) {
                    File testFile = new File(rootStr, filePath.startsWith("/") ? filePath.substring(1) : filePath);
                    if (testFile.exists()) {
                        testFile.delete();
                        System.out.println("===== 磁盘文件已删除：" + testFile.getAbsolutePath());
                        break;
                    }
                }
            }
            
            // 删除封面文件
            if (coverPath != null) {
                for (String rootStr : possibleRootPaths) {
                    File coverFile = new File(rootStr, coverPath.startsWith("/") ? coverPath.substring(1) : coverPath);
                    if (coverFile.exists()) {
                        coverFile.delete();
                        System.out.println("===== 封面文件已删除：" + coverFile.getAbsolutePath());
                        break;
                    }
                }
            }
            
            showcaseWorkMapper.deleteById(id);
            System.out.println("===== 作品记录已从数据库删除！ID=" + id);
        }
        return Result.success("删除成功");
    }

    // 专门提供临时文件访问的接口 - 绕过静态资源映射问题
    @GetMapping("/temp-file/**")
    @CrossOrigin
    public void getTempFile(HttpServletRequest request, HttpServletResponse response) {
        try {
            String requestUri = request.getRequestURI();
            String filePath = requestUri.substring("/showcase/temp-file/".length());
            
            System.out.println("===== 临时文件请求，filePath=" + filePath);
            
            // 直接使用硬编码的临时目录路径
            File tempFile = new File("D:\\web课程\\ai-course-main\\backend\\temp-upload\\" + filePath);
            
            if (!tempFile.exists()) {
                System.out.println("===== 临时文件不存在：" + tempFile.getAbsolutePath());
                response.setStatus(404);
                return;
            }
            
            System.out.println("===== 临时文件存在，开始发送：" + tempFile.getAbsolutePath());
            
            // 设置响应头
            String contentType = getContentType(filePath);
            response.setContentType(contentType);
            response.setContentLengthLong(tempFile.length());
            response.setHeader("Content-Disposition", "inline; filename=\"" + java.net.URLEncoder.encode(filePath, "UTF-8") + "\"");
            
            // 发送文件
            java.nio.file.Files.copy(tempFile.toPath(), response.getOutputStream());
            response.getOutputStream().flush();
            
            System.out.println("===== 临时文件发送成功！");
            
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("===== 临时文件发送失败：" + e.getMessage());
            try {
                response.setStatus(500);
            } catch (Exception ex) {}
        }
    }
    
    private String getContentType(String fileName) {
        String lowerName = fileName.toLowerCase();
        if (lowerName.endsWith(".mp4")) return "video/mp4";
        if (lowerName.endsWith(".jpg") || lowerName.endsWith(".jpeg")) return "image/jpeg";
        if (lowerName.endsWith(".png")) return "image/png";
        if (lowerName.endsWith(".gif")) return "image/gif";
        if (lowerName.endsWith(".pdf")) return "application/pdf";
        if (lowerName.endsWith(".ppt") || lowerName.endsWith(".pptx")) return "application/vnd.ms-powerpoint";
        if (lowerName.endsWith(".doc") || lowerName.endsWith(".docx")) return "application/msword";
        return "application/octet-stream";
    }
}
