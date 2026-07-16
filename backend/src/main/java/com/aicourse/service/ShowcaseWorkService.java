package com.aicourse.service;

import com.aicourse.entity.ShowcaseWork;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 优秀作品Service接口
 */
public interface ShowcaseWorkService extends IService<ShowcaseWork> {
    
    /**
     * 获取轮播作品列表（最多5个）
     */
    List<ShowcaseWork> getCarouselWorks();
    
    /**
     * 检查轮播作品数量是否已满
     */
    boolean isCarouselFull();
    
    /**
     * 添加轮播作品
     */
    boolean addCarouselWork(ShowcaseWork work);
    
    /**
     * 更新作品排序
     */
    boolean updateSort(Long id, Integer sort);
}
