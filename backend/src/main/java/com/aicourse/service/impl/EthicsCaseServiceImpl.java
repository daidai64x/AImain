package com.aicourse.service.impl;

import com.aicourse.entity.EthicsCase;
import com.aicourse.mapper.EthicsCaseMapper;
import com.aicourse.service.EthicsCaseService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class EthicsCaseServiceImpl extends ServiceImpl<EthicsCaseMapper, EthicsCase> implements EthicsCaseService {
}
