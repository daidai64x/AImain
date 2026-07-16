package com.aicourse.service.impl;

import com.aicourse.entity.AppKnowledgePoint;
import com.aicourse.mapper.AppKnowledgePointMapper;
import com.aicourse.service.AppKnowledgePointService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AppKnowledgePointServiceImpl extends ServiceImpl<AppKnowledgePointMapper, AppKnowledgePoint> implements AppKnowledgePointService {

    @Override
    public List<AppKnowledgePoint> getRandomPoints(int limit) {
        return baseMapper.selectRandom(limit);
    }
}
