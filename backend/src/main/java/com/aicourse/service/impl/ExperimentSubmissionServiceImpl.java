package com.aicourse.service.impl;

import com.aicourse.entity.ExperimentSubmission;
import com.aicourse.mapper.ExperimentSubmissionMapper;
import com.aicourse.service.ExperimentSubmissionService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class ExperimentSubmissionServiceImpl extends ServiceImpl<ExperimentSubmissionMapper, ExperimentSubmission> implements ExperimentSubmissionService {
}
