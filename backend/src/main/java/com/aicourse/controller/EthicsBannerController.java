package com.aicourse.controller;

import com.aicourse.entity.EthicsBanner;
import com.aicourse.service.EthicsBannerService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/ethics")
public class EthicsBannerController {

    @Autowired
    private EthicsBannerService ethicsBannerService;

    @GetMapping("/banners")
    public Map<String, Object> getBanners() {
        LambdaQueryWrapper<EthicsBanner> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsBanner::getStatus, 1)
                .orderByAsc(EthicsBanner::getSort)
                .orderByDesc(EthicsBanner::getBannerId);

        List<EthicsBanner> banners = ethicsBannerService.list(wrapper);
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("code", 0);
        result.put("data", banners);
        result.put("message", "success");
        return result;
    }
}
