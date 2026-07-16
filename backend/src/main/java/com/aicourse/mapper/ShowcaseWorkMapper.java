package com.aicourse.mapper;

import com.aicourse.entity.ShowcaseWork;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 优秀作品Mapper接口
 */
@Mapper
public interface ShowcaseWorkMapper extends BaseMapper<ShowcaseWork> {
    
    /**
     * 查询启用的轮播作品（按排序）
     */
    @Select("SELECT * FROM showcase_work WHERE status = 1 ORDER BY sort ASC LIMIT 5")
    List<ShowcaseWork> selectActiveWorks();
}
