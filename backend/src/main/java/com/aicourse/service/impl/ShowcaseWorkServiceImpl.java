package com.aicourse.service.impl;

import com.aicourse.entity.ShowcaseWork;
import com.aicourse.mapper.ShowcaseWorkMapper;
import com.aicourse.service.ShowcaseWorkService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 优秀作品Service实现类
 */
@Service
public class ShowcaseWorkServiceImpl extends ServiceImpl<ShowcaseWorkMapper, ShowcaseWork> implements ShowcaseWorkService {

    @Override
    public List<ShowcaseWork> getCarouselWorks() {
        return baseMapper.selectActiveWorks();
    }

    @Override
    public boolean isCarouselFull() {
        LambdaQueryWrapper<ShowcaseWork> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ShowcaseWork::getStatus, 1);
        long count = this.count(wrapper);
        return count >= 5;
    }

    @Override
    public boolean addCarouselWork(ShowcaseWork work) {
        if (isCarouselFull()) {
            throw new RuntimeException("轮播作品数量已达上限（最多5个）");
        }
        
        // 设置默认值
        work.setCreateTime(LocalDateTime.now());
        work.setUpdateTime(LocalDateTime.now());
        if (work.getSort() == null) {
            work.setSort(1);
        }
        if (work.getStatus() == null) {
            work.setStatus(1);
        }
        
        // 判断是否为视频
        if (work.getFilePath() != null) {
            String lowerPath = work.getFilePath().toLowerCase();
            work.setIsVideo(lowerPath.endsWith(".mp4") || lowerPath.endsWith(".webm") || lowerPath.endsWith(".ogg") ? 1 : 0);
        }
        
        return this.save(work);
    }

    @Override
    public boolean updateSort(Long id, Integer sort) {
        if (sort < 1 || sort > 5) {
            throw new RuntimeException("排序必须在1-5之间");
        }
        
        ShowcaseWork work = new ShowcaseWork();
        work.setId(id);
        work.setSort(sort);
        work.setUpdateTime(LocalDateTime.now());
        
        return this.updateById(work);
    }
}
