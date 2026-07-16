package com.aicourse.mapper;

import com.aicourse.entity.AppKnowledgePoint;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface AppKnowledgePointMapper extends BaseMapper<AppKnowledgePoint> {

    @Select("SELECT * FROM app_knowledge_point WHERE status = 1 ORDER BY RAND() LIMIT #{limit}")
    List<AppKnowledgePoint> selectRandom(int limit);
}
