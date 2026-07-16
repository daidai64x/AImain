package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.AppKnowledgePoint;
import com.aicourse.service.AppKnowledgePointService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/app-knowledge")
public class AppKnowledgePointController {

    @Autowired
    private AppKnowledgePointService appKnowledgePointService;

    @GetMapping("/random")
    public Result<List<AppKnowledgePoint>> getRandomPoints(
            @RequestParam(defaultValue = "4") Integer limit) {
        List<AppKnowledgePoint> points = appKnowledgePointService.getRandomPoints(limit);
        return Result.success(points);
    }

    @GetMapping("/all")
    public Result<List<AppKnowledgePoint>> getAllPoints() {
        List<AppKnowledgePoint> points = appKnowledgePointService.list();
        return Result.success(points);
    }
}
