package com.aicourse.service;

import com.aicourse.entity.AppKnowledgePoint;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

public interface AppKnowledgePointService extends IService<AppKnowledgePoint> {

    List<AppKnowledgePoint> getRandomPoints(int limit);
}
