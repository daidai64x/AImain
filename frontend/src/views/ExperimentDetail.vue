<template>
  <div class="experiment-detail-page" :class="'theme-' + ((experiment.experimentNo || 1) % 5 || 5)">
    <div v-if="!experiment.title" class="loading-container">
      <el-loading-spinner></el-loading-spinner>
      <p class="loading-text">正在加载实验内容...</p>
    </div>
    <template v-else>
    <div class="detail-header-bar">
      <el-button icon="el-icon-arrow-left" @click="goBack">返回实践应用能力</el-button>
    </div>

    <div class="detail-hero">
      <div class="hero-content">
        <div class="hero-badge">实验{{ experiment.experimentNo }}</div>
        <h1 class="hero-title">{{ experiment.title }}</h1>
        <p class="hero-desc">{{ experiment.description }}</p>
      </div>
      <div class="hero-icon">
        <i :class="getExperimentIcon(experiment.experimentNo)"></i>
      </div>
    </div>

    <div class="detail-container">
      <div class="detail-main">
        <div class="info-card theory-card">
          <div class="card-header">
            <div class="header-icon icon-theory">
              <i class="el-icon-reading"></i>
            </div>
            <div class="header-text">
              <h3>关键概念</h3>
              <span>实验核心知识点与学习目标</span>
            </div>
          </div>
          <div class="card-body">
            <div v-if="experiment.experimentNo === 2" class="content-text">
              本实验围绕大模型本地部署展开，学习如何在个人计算机环境下构建私有化、可离线运行的人工智能应用环境。通过部署 DeepSeek 大模型并结合 AnythingLLM，实现模型对话与知识库构建，理解大模型运行机制、模型选型原则以及本地部署的基本流程。掌握从环境搭建、模型下载、运行配置到功能测试的完整过程，认识本地部署在数据安全、离线运行、个性化定制和长期成本优化等方面的优势，培养大模型应用与实践能力。
            </div>
            <div v-else-if="experiment.experimentNo === 3" class="content-text">
              本实验围绕 AI Agent（智能体）搭建展开，通过使用扣子（Coze）等大模型应用开发平台，学习智能体、工作流、知识库、提示词工程和工具调用等核心概念，掌握基于大模型构建智能应用的基本方法。通过搭建智能仓储客服系统，理解知识库增强生成（RAG）和多节点工作流的运行机制，体验从知识导入、意图识别、信息检索到生成回复的完整过程，培养大模型应用开发与调试能力。
            </div>
            <div v-else-if="experiment.experimentNo === 4" class="content-text">
              本实验围绕 QCLAW 智能代理工具的实践应用展开，学习 AI Agent、Skills 技能生态、任务自动化和代码生成等核心概念，掌握 QCLAW 的安装配置、技能调用、自定义 Agent 创建以及 AI 辅助开发方法。通过腾讯会议自动化、文件管理和小游戏生成等实践任务，理解大模型与工具调用协同工作的机制，体验 AI 从对话生成到自动执行任务的完整流程，培养利用智能代理解决实际问题的能力。
            </div>
            <div v-else-if="experiment.experimentNo === 5" class="content-text">
              本实验基于 PyTorch 框架，利用 BP（反向传播）神经网络完成 MNIST 手写数字识别任务，通过构建多层全连接神经网络模型，实现对 0~9 手写数字图像的分类识别。实验重点理解神经网络前向传播、反向传播机制以及模型训练与优化过程，并通过损失函数与准确率评估模型性能。实验同时引入数据预处理、模型训练、梯度更新和可视化分析等完整深度学习流程，帮助理解人工智能模型从数据输入到预测输出的全流程机制。
            </div>
            <div v-else class="content-text">{{ experiment.theoryContent || '暂无内容' }}</div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 1" class="info-card video-resource-card">
          <div class="card-header">
            <div class="header-icon icon-video">
              <i class="el-icon-video-play"></i>
            </div>
            <div class="header-text">
              <h3>理论知识视频</h3>
              <span>配套Bilibili视频讲解</span>
            </div>
          </div>
          <div class="card-body">
            <div class="video-file">
              <div class="video-icon">
                <i class="el-icon-video-camera"></i>
              </div>
              <div class="video-info">
                <div class="video-title">AI创作应用实践 - Bilibili理论知识讲解</div>
                <div class="video-desc">本视频涵盖AI创作应用实践的理论知识讲解，帮助学生深入理解实验背景和核心概念。</div>
              </div>
            </div>
            <div class="video-actions">
              <el-button size="small" type="primary" icon="el-icon-video-play" @click="openVideo">前往观看</el-button>
            </div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 2" class="info-card ppt-resource-card">
          <div class="card-header">
            <div class="header-icon icon-ppt">
              <i class="el-icon-document"></i>
            </div>
            <div class="header-text">
              <h3>理论学习课件</h3>
              <span>配套PPT课件资料</span>
            </div>
          </div>
          <div class="card-body">
            <div class="ppt-file">
              <div class="ppt-icon">
                <i class="el-icon-document-copy"></i>
              </div>
              <div class="ppt-info">
                <div class="ppt-title">2-本地部署AI大模型ppt.pptx</div>
                <div class="ppt-desc">大模型本地部署理论学习课件，包含大模型基础、Ollama框架、DeepSeek模型部署、AnythingLLM知识库构建等内容。</div>
              </div>
            </div>
            <div class="ppt-actions">
              <el-button size="small" type="primary" icon="el-icon-download" @click="downloadPpt">下载课件</el-button>
            </div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 3" class="info-card doc-resource-card">
          <div class="card-header">
            <div class="header-icon icon-doc">
              <i class="el-icon-link"></i>
            </div>
            <div class="header-text">
              <h3>理论知识文档</h3>
              <span>配套官方文档资料</span>
            </div>
          </div>
          <div class="card-body">
            <div class="doc-file">
              <div class="doc-icon">
                <i class="el-icon-reading"></i>
              </div>
              <div class="doc-info">
                <div class="doc-title">Coze 扣子官方文档</div>
                <div class="doc-desc">扣子（Coze）是字节跳动推出的 AI 应用开发平台，提供智能体、工作流、知识库等核心功能的官方文档与使用指南。</div>
              </div>
            </div>
            <div class="doc-actions">
              <el-button size="small" type="primary" icon="el-icon-link" @click="openDoc">前往阅读</el-button>
            </div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 4" class="info-card video-resource-card">
          <div class="card-header">
            <div class="header-icon icon-video">
              <i class="el-icon-video-play"></i>
            </div>
            <div class="header-text">
              <h3>理论知识视频</h3>
              <span>配套Bilibili视频讲解</span>
            </div>
          </div>
          <div class="card-body">
            <div class="video-file">
              <div class="video-icon">
                <i class="el-icon-video-camera"></i>
              </div>
              <div class="video-info">
                <div class="video-title">QCLAW实践应用 - Bilibili理论知识讲解</div>
                <div class="video-desc">本视频涵盖QCLAW智能代理工具的理论知识讲解，帮助学生深入理解实验背景和核心概念。</div>
              </div>
            </div>
            <div class="video-actions">
              <el-button size="small" type="primary" icon="el-icon-video-play" @click="openVideo4">前往观看</el-button>
            </div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 5" class="info-card video-resource-card">
          <div class="card-header">
            <div class="header-icon icon-video">
              <i class="el-icon-video-play"></i>
            </div>
            <div class="header-text">
              <h3>理论知识视频</h3>
              <span>配套Bilibili视频讲解</span>
            </div>
          </div>
          <div class="card-body">
            <div class="video-file">
              <div class="video-icon">
                <i class="el-icon-video-camera"></i>
              </div>
              <div class="video-info">
                <div class="video-title">BP神经网络识别手写字体 - Bilibili理论知识讲解</div>
                <div class="video-desc">本视频涵盖BP神经网络与手写数字识别的理论知识讲解，帮助学生深入理解实验背景和核心概念。</div>
              </div>
            </div>
            <div class="video-actions">
              <el-button size="small" type="primary" icon="el-icon-video-play" @click="openVideo5">前往观看</el-button>
            </div>
          </div>
        </div>

        <div v-if="experiment.experimentNo === 1 || experiment.experimentNo === 2 || experiment.experimentNo === 3 || experiment.experimentNo === 4 || experiment.experimentNo === 5" class="info-card focus-card">
          <div class="card-header">
            <div class="header-icon icon-focus">
              <i class="el-icon-s-flag"></i>
            </div>
            <div class="header-text">
              <h3>重点学习以下内容</h3>
              <span>实验核心能力培养与知识要点</span>
            </div>
          </div>
          <div class="card-body">
            <div v-if="experiment.experimentNo === 1" class="key-concept-list">
              <div class="concept-item">
                <div class="concept-num">1</div>
                <div class="concept-body">
                  <h4>生成式 AI 基础</h4>
                  <p>了解生成式人工智能的基本原理及工作方式，认识 AI 在文本生成、图像生成、音频生成、代码生成等领域的应用场景，理解生成式 AI 的核心能力和发展趋势。熟悉豆包、讯飞星火、Midjourney 等常见 AI 创作工具，掌握不同工具的特点及适用范围，为后续创作实践奠定基础。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">2</div>
                <div class="concept-body">
                  <h4>提示词工程基础</h4>
                  <p>理解提示词（Prompt）在 AI 创作中的重要作用，学习通过描述对象、风格、场景、内容要求等方式准确表达需求。掌握提示词优化方法，学会通过多轮交互不断调整生成结果，提高内容质量和创作效率，培养人与 AI 高效协作的能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">3</div>
                <div class="concept-body">
                  <h4>AI 创作流程</h4>
                  <p>掌握 AI 创作的一般流程，包括工具选型、需求分析、创意构思、内容生成、多轮优化以及成果整理与展示。理解从创意形成到作品完成的全过程，体验 AI 辅助创作模式，提高问题分析、表达设计和成果呈现能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">4</div>
                <div class="concept-body">
                  <h4>人机协同创作</h4>
                  <p>认识 AI 是辅助工具而非完全替代者，理解“AI 生成 + 人工筛选 + 优化完善”的创作模式。学会利用 AI 提供创意、生成内容，并结合人工判断进行修改、补充和优化，提升创作效率、创新能力和表达能力，实现人机协同创作。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">5</div>
                <div class="concept-body">
                  <h4>AI 创作伦理规范</h4>
                  <p>树立原创意识和责任意识，了解 AI 创作中的知识产权保护、学术诚信和内容安全要求。掌握规范引用来源的方法，避免侵权、抄袭和违规内容，养成保存提示词、操作记录和创作过程的习惯，提高作品的可信度和规范性，培养负责任使用人工智能的意识。</p>
                </div>
              </div>
            </div>
            <div v-else-if="experiment.experimentNo === 2" class="key-concept-list">
              <div class="concept-item">
                <div class="concept-num">1</div>
                <div class="concept-body">
                  <h4>大模型基础与本地部署概念</h4>
                  <p>了解大语言模型的发展现状及应用场景，理解本地部署的意义，认识数据隐私保护、离线运行、低延迟响应以及个性化定制等优势。掌握大模型运行所需的软件环境和硬件条件，理解本地 AI 系统的基本组成结构。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">2</div>
                <div class="concept-body">
                  <h4>Ollama 框架与模型管理</h4>
                  <p>认识 Ollama 的功能与作用，掌握框架安装、环境验证以及模型管理方法。学习常用命令的使用方式，能够完成模型下载、启动、查看和删除等操作，理解 Ollama 在本地大模型部署中的核心作用。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">3</div>
                <div class="concept-body">
                  <h4>DeepSeek 模型部署与参数选择</h4>
                  <p>了解 DeepSeek 系列模型的特点，学习不同参数规模模型的区别，能够根据计算机硬件配置选择合适的模型版本。掌握模型下载、运行及测试流程，理解模型参数规模与性能、资源消耗之间的关系。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">4</div>
                <div class="concept-body">
                  <h4>AnythingLLM 与知识库构建</h4>
                  <p>掌握 AnythingLLM 的安装与配置方法，实现本地模型可视化交互。学习上传文档、构建知识库和智能问答系统的方法，理解大模型结合知识库实现私有化应用的基本原理，提高信息管理与知识应用能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">5</div>
                <div class="concept-body">
                  <h4>大模型应用与问题排查</h4>
                  <p>熟悉本地部署的完整流程，掌握模型运行测试和常见问题处理方法。理解硬件资源、模型参数以及系统环境之间的关系，提高动手实践能力和自主解决问题能力，培养部署、调试和维护人工智能系统的基本素养。</p>
                </div>
              </div>
            </div>

            <div v-else-if="experiment.experimentNo === 3" class="key-concept-list">
              <div class="concept-item">
                <div class="concept-num">1</div>
                <div class="concept-body">
                  <h4>AI Agent 与智能体基础</h4>
                  <p>了解 AI Agent 的基本概念和应用场景，理解智能体的组成结构及工作原理。认识智能体在智能客服、知识问答、办公助手等领域的应用方式，掌握智能体、工作流、知识库和大模型之间的关系，理解大模型应用开发的基本框架。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">2</div>
                <div class="concept-body">
                  <h4>知识库构建与信息管理</h4>
                  <p>学习知识库的创建方法，掌握文档导入、知识管理和数据维护等操作。理解知识库增强生成（RAG）的基本思想，使智能体能够结合外部知识完成更加准确的问答，提高大模型在垂直领域中的应用能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">3</div>
                <div class="concept-body">
                  <h4>工作流与节点编排</h4>
                  <p>认识工作流的运行机制，掌握开始节点、意图识别节点、知识库检索节点、大模型节点和输出节点等功能。学习通过节点编排构建智能体业务流程，理解不同节点之间的数据传递关系，提高智能应用设计能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">4</div>
                <div class="concept-body">
                  <h4>提示词工程与意图识别</h4>
                  <p>掌握系统提示词和用户提示词的设计方法，学习如何通过 Prompt 约束模型行为，提高回答质量。理解意图识别机制，能够区分产品相关问题和非产品问题，实现更加准确、可靠的人机交互体验。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">5</div>
                <div class="concept-body">
                  <h4>大模型应用开发与测试</h4>
                  <p>学习利用大模型完成知识问答、智能客服等应用开发，掌握智能体创建、功能测试和结果优化方法。通过多轮对话和实际测试，提高发现问题、分析问题和解决问题的能力，培养大模型应用开发思维。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">6</div>
                <div class="concept-body">
                  <h4>人机协同与智能应用实践</h4>
                  <p>理解“知识库 + 大模型 + 工作流”的智能应用模式，体验 AI Agent 在实际场景中的应用价值。通过构建智能仓储客服系统，认识人工智能技术在企业服务、信息管理和自动化办公中的作用，提高创新实践能力和系统设计能力。</p>
                </div>
              </div>
            </div>
            <div v-else-if="experiment.experimentNo === 4" class="key-concept-list">
              <div class="concept-item">
                <div class="concept-num">1</div>
                <div class="concept-body">
                  <h4>AI Agent 与智能代理基础</h4>
                  <p>了解 AI Agent 的基本概念和工作方式，认识智能代理在自动办公、代码生成、任务执行等场景中的应用。理解 Agent 的角色设定、任务规划以及多工具协同机制，掌握 AI 从理解需求到完成任务的基本流程。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">2</div>
                <div class="concept-body">
                  <h4>QCLAW 环境配置与基础使用</h4>
                  <p>掌握 QCLAW 的下载、安装、登录和基础配置方法，熟悉主界面、积分机制以及远程连接功能。了解平台运行方式和基本操作流程，为后续 AI 自动化应用实践奠定基础。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">3</div>
                <div class="concept-body">
                  <h4>Skills 技能系统与工具调用</h4>
                  <p>理解 Skills 的作用机制，学习通过 SkillHub 安装和管理技能。掌握腾讯会议等外部工具的授权与调用方法，理解大模型结合工具执行实际任务的过程，提高 AI 自动办公能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">4</div>
                <div class="concept-body">
                  <h4>自定义 Agent 构建</h4>
                  <p>学习创建专属 Agent，掌握角色设定、目标描述、约束规则以及技能绑定方法。理解智能体个性化配置机制，能够根据不同需求构建专用 AI 助手，提高任务执行效率和智能化水平。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">5</div>
                <div class="concept-body">
                  <h4>AI 辅助开发与代码生成</h4>
                  <p>掌握利用 QCLAW 生成代码和应用的方法，体验通过自然语言完成小游戏开发、文件生成与路径管理等操作。理解 AI 辅助编程模式，提高代码生成、修改和调试能力，培养人机协同开发思维。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">6</div>
                <div class="concept-body">
                  <h4>自动化任务与问题解决能力</h4>
                  <p>学习利用 AI 完成会议创建、文件管理和应用生成等自动化任务，掌握任务执行结果验证和问题排查方法。提高独立实践能力，培养利用智能代理解决实际问题和优化工作流程的能力。</p>
                </div>
              </div>
            </div>
            <div v-else-if="experiment.experimentNo === 5" class="key-concept-list">
              <div class="concept-item">
                <div class="concept-num">1</div>
                <div class="concept-body">
                  <h4>PyTorch 基础与张量操作</h4>
                  <p>学习 PyTorch 框架的基本使用方法，掌握 Tensor 数据结构的创建、转换与计算方式。理解 GPU/CPU 设备切换机制，为深度学习计算加速提供基础能力。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">2</div>
                <div class="concept-body">
                  <h4>MNIST 数据集与数据预处理</h4>
                  <p>了解 MNIST 手写数字数据集的结构（28×28 灰度图像），学习 torchvision.datasets 的使用方法。掌握数据预处理流程，包括 ToTensor 转换、Normalize 标准化、DataLoader 批量加载与 shuffle 操作。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">3</div>
                <div class="concept-body">
                  <h4>BP 神经网络结构设计</h4>
                  <p>理解多层感知机（MLP）结构，包括输入层（28×28=784维）、隐藏层（如 300、100 神经元）、输出层（10分类）。掌握 nn.Linear、ReLU 激活函数以及 Sequential 模块的使用方法，理解网络层级结构设计思路。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">4</div>
                <div class="concept-body">
                  <h4>前向传播与反向传播机制</h4>
                  <p>掌握神经网络核心训练流程：前向传播（Forward）数据输入 → 网络计算 → 输出结果；损失计算（Loss）使用 CrossEntropyLoss 计算误差；反向传播（Backward）计算梯度；参数更新（Optimizer）SGD / Momentum 更新权重。理解 loss.backward() 与 optimizer.step() 的作用。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">5</div>
                <div class="concept-body">
                  <h4>模型训练与优化方法</h4>
                  <p>学习完整训练流程，包括 batch 训练机制、epoch 迭代训练、学习率调整（Learning Rate Decay）、动量优化（Momentum）。理解训练集与测试集的区别以及模型泛化能力评估方法。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">6</div>
                <div class="concept-body">
                  <h4>模型评估与可视化分析</h4>
                  <p>掌握模型性能评估方法，包括 Loss 曲线分析、Accuracy（准确率）计算、Train/Test 对比分析。学习使用 matplotlib 进行训练过程可视化，分析模型收敛情况与训练效果变化趋势。</p>
                </div>
              </div>
              <div class="concept-item">
                <div class="concept-num">7</div>
                <div class="concept-body">
                  <h4>深度学习工程实践能力</h4>
                  <p>通过完整实验流程，培养神经网络模型搭建能力、数据处理与训练流程设计能力、模型调参与结构优化能力、实验结果分析与可视化表达能力。</p>
                </div>
              </div>
            </div>
            <div v-if="experiment.experimentNo === 1" class="concept-summary">
              <div class="summary-label">总结</div>
              <p>通过本实验，学习生成式 AI 的基本原理和提示词设计方法，掌握 AI 辅助创作流程与人机协同模式，提升创新实践能力，树立原创、规范、负责任的人工智能应用意识。</p>
            </div>
            <div v-else-if="experiment.experimentNo === 2" class="concept-summary">
              <div class="summary-label">总结</div>
              <p>通过本实验，掌握大模型本地部署的基本原理与操作流程，理解模型运行机制和知识库构建方法，提升人工智能应用实践能力，培养数据安全意识和自主部署、调试与维护大模型系统的能力。</p>
            </div>
            <div v-else-if="experiment.experimentNo === 3" class="concept-summary">
              <div class="summary-label">总结</div>
              <p>通过本实验，掌握 AI Agent 的基本原理与构建流程，理解知识库增强、工作流编排和提示词设计方法，提升大模型应用开发能力，培养利用人工智能解决实际问题的能力与创新意识。</p>
            </div>
            <div v-else-if="experiment.experimentNo === 4" class="concept-summary">
              <div class="summary-label">总结</div>
              <p>通过本实验，掌握 AI Agent 与 Skills 技能调用机制，理解智能代理与工具协同工作的原理，提升 AI 自动办公、辅助开发和任务执行能力，培养利用智能体解决实际问题和实现人机协同的创新实践能力。</p>
            </div>
            <div v-else-if="experiment.experimentNo === 5" class="concept-summary">
              <div class="summary-label">总结</div>
              <p>通过本实验，掌握基于 PyTorch 的 BP 神经网络构建与训练方法，理解手写数字识别任务的完整流程，能够完成数据处理、模型设计、训练优化与结果分析，提升深度学习模型的工程实践能力与问题分析能力。</p>
            </div>
          </div>
        </div>
      </div>

      <div class="detail-sidebar">
        <div class="sidebar-card">
          <div class="sidebar-title">
            <i class="el-icon-s-operation"></i>
            <span>实验导航</span>
          </div>
          <div class="sidebar-list">
            <div
              v-for="item in experimentList"
              :key="item.id"
              class="sidebar-item"
              :class="{ active: item.id === experiment.id }"
              @click="switchExperiment(item)"
            >
              <div class="item-no">{{ item.experimentNo }}</div>
              <div class="item-info">
                <span class="item-name">{{ item.title }}</span>
                <span class="item-desc">{{ item.description }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    </template>
  </div>
</template>

<script>
import api from '@/api'

export default {
  name: 'ExperimentDetail',
  data() {
    return {
      experiment: {
        id: null,
        experimentNo: '',
        title: '',
        description: '',
        theoryContent: '',
        requirementContent: ''
      },
      experimentList: []
    }
  },
  async created() {
    await this.loadExperimentList()
    this.loadExperiment()
  },
  watch: {
    '$route': function(newRoute) {
      console.log('路由变化:', newRoute.path, newRoute.params, newRoute.query)
      if (newRoute.params.id || newRoute.query.id) {
        this.loadExperiment()
      }
    }
  },
  methods: {
    loadExperiment() {
      const query = this.$route.query
      const routeId = this.$route.params.id
      // 优先使用 query 参数，否则从实验列表中查找
      if (query.id) {
        this.experiment = {
          id: parseInt(query.id, 10),
          experimentNo: query.experimentNo ? parseInt(query.experimentNo, 10) : null,
          title: query.title || '',
          description: query.description || '',
          theoryContent: query.theoryContent || '',
          requirementContent: query.requirementContent || ''
        }
      } else if (routeId && this.experimentList.length > 0) {
        const found = this.experimentList.find(item => item.id === parseInt(routeId, 10))
        if (found) {
          this.experiment = { ...found }
        }
      }
    },
    async loadExperimentList() {
      try {
        const res = await api.experiment.getAssignments()
        if (res.code === 200) {
          this.experimentList = res.data || []
        }
      } catch (error) {
        console.error('加载实验列表失败:', error)
      }
    },
    goBack() {
      this.$router.push({
        path: '/ability/2',
        query: { categoryName: '实践应用能力' }
      })
    },
    downloadPpt() {
      const link = document.createElement('a')
      link.href = '/templates/2-本地部署AI大模型ppt.pptx'
      link.download = '2-本地部署AI大模型ppt.pptx'
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    },
    openVideo() {
      window.open('https://space.bilibili.com/517221395', '_blank')
    },
    openDoc() {
      window.open('https://www.coze.cn/docs', '_blank')
    },
    openVideo4() {
      window.open('https://www.bilibili.com/video/BV1LXE16gEku/', '_blank')
    },
    openVideo5() {
      window.open('https://www.bilibili.com/video/BV1Y7411d7Ys/', '_blank')
    },
    switchExperiment(item) {
      if (Number(item.id) === Number(this.experiment.id)) {
        console.log('当前已是该实验，无需跳转', item.id)
        return
      }
      console.log('准备跳转到实验:', item.id, item.title)
      this.$router.push(`/experiment/${item.id}`).catch(err => {
        console.error('路由跳转失败:', err)
      })
    },
    getExperimentIcon(no) {
      const icons = ['el-icon-magic-stick', 'el-icon-cpu', 'el-icon-s-custom', 'el-icon-data-analysis', 'el-icon-s-platform']
      return icons[(no - 1) % icons.length] || 'el-icon-s-opportunity'
    }
  }
}
</script>

<style scoped>
.experiment-detail-page {
  max-width: 1180px;
  margin: 0 auto;
  padding: 24px;
  color: #1f2d3d;
}

.detail-header-bar {
  margin-bottom: 20px;
}

.detail-hero {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  padding: 40px 48px;
  background: linear-gradient(135deg, #f0f2ff 0%, #e8e4f3 100%);
  border-radius: 16px;
  color: #303133;
  margin-bottom: 28px;
  box-shadow: 0 10px 40px rgba(102, 126, 234, 0.12);
  border: 1px solid rgba(102, 126, 234, 0.15);
}

.hero-content {
  flex: 1;
}

.hero-badge {
  display: inline-flex;
  align-items: center;
  height: 28px;
  padding: 0 14px;
  border-radius: 14px;
  background: rgba(102, 126, 234, 0.12);
  color: #667eea;
  font-size: 13px;
  font-weight: 600;
  margin-bottom: 14px;
}

.hero-title {
  margin: 0 0 12px;
  font-size: 32px;
  font-weight: 700;
  color: #303133;
  letter-spacing: 0.5px;
}

.hero-desc {
  margin: 0;
  font-size: 15px;
  color: #606266;
  line-height: 1.6;
  max-width: 600px;
}

.hero-icon {
  width: 88px;
  height: 88px;
  border-radius: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 40px;
  flex-shrink: 0;
  color: #fff;
  box-shadow: 0 8px 24px rgba(102, 126, 234, 0.25);
}

.detail-container {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 300px;
  gap: 24px;
}

.detail-main {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.info-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 14px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
  transition: box-shadow 0.3s ease;
}

.info-card:hover {
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.card-header {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 22px 26px;
  background: linear-gradient(135deg, #f8fafc 0%, #ffffff 100%);
  border-bottom: 1px solid #f0f2f5;
}

.header-icon {
  width: 48px;
  height: 48px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  color: #fff;
  flex-shrink: 0;
}

.icon-theory {
  background: linear-gradient(135deg, #409eff 0%, #66b1ff 100%);
}

.icon-focus {
  background: linear-gradient(135deg, #f56c6c 0%, #ff8c8c 100%);
}

.icon-requirement {
  background: linear-gradient(135deg, #67c23a 0%, #85ce61 100%);
}

.icon-ppt {
  background: linear-gradient(135deg, #e6a23c 0%, #f5c842 100%);
}

.icon-video {
  background: linear-gradient(135deg, #00a1d6 0%, #fb7299 100%);
}

.icon-doc {
  background: linear-gradient(135deg, #165dff 0%, #36cfc9 100%);
}

.header-text h3 {
  margin: 0 0 4px;
  font-size: 18px;
  color: #1f2d3d;
}

.header-text span {
  font-size: 13px;
  color: #909399;
}

.card-body {
  padding: 26px;
}

.content-text {
  color: #344054;
  line-height: 2;
  font-size: 15px;
  white-space: pre-wrap;
}

.key-concept-title {
  font-size: 18px;
  font-weight: 600;
  color: #1f2d3d;
  margin-bottom: 28px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f0f2f5;
}

.key-concept-list {
  position: relative;
  margin-bottom: 28px;
}

.key-concept-list::before {
  content: '';
  position: absolute;
  left: 20px;
  top: 8px;
  bottom: 8px;
  width: 2px;
  background: linear-gradient(to bottom, #d0d4f7, #d8d0e8);
}

.concept-item {
  position: relative;
  padding-left: 56px;
  padding-bottom: 28px;
}

.concept-item:last-child {
  padding-bottom: 0;
}

.concept-num {
  position: absolute;
  left: 0;
  top: 2px;
  width: 42px;
  height: 42px;
  border-radius: 50%;
  background: linear-gradient(135deg, #f0f2ff 0%, #e8e4f3 100%);
  color: #667eea;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 15px;
  font-weight: 700;
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.15);
  border: 1px solid rgba(102, 126, 234, 0.2);
}

.concept-body h4 {
  margin: 0 0 10px;
  font-size: 16px;
  color: #1f2d3d;
  font-weight: 600;
  letter-spacing: 0.3px;
}

.concept-body p {
  margin: 0;
  font-size: 14px;
  color: #606266;
  line-height: 1.9;
}

.concept-summary {
  padding: 20px 24px;
  background: linear-gradient(135deg, #f0f2ff 0%, #e8e4f3 100%);
  border-radius: 12px;
  color: #303133;
  border: 1px solid rgba(102, 126, 234, 0.15);
}

.concept-summary .summary-label {
  display: inline-block;
  font-size: 14px;
  font-weight: 600;
  color: #667eea;
  margin-bottom: 10px;
}

.concept-summary p {
  margin: 0;
  font-size: 14px;
  color: #606266;
  line-height: 1.8;
}

.ppt-file {
  display: flex;
  align-items: flex-start;
  gap: 14px;
}

.ppt-icon {
  width: 48px;
  height: 48px;
  border-radius: 10px;
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  flex-shrink: 0;
}

.ppt-info {
  flex: 1;
  min-width: 0;
}

.ppt-title {
  font-size: 15px;
  font-weight: 600;
  color: #1f2d3d;
  margin-bottom: 6px;
}

.ppt-desc {
  font-size: 13px;
  color: #606266;
  line-height: 1.7;
}

.ppt-actions {
  display: flex;
  gap: 10px;
}

.video-file {
  display: flex;
  align-items: flex-start;
  gap: 14px;
}

.video-icon {
  width: 48px;
  height: 48px;
  border-radius: 10px;
  background: linear-gradient(135deg, #00a1d6 0%, #fb7299 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  flex-shrink: 0;
}

.video-info {
  flex: 1;
  min-width: 0;
}

.video-title {
  font-size: 15px;
  font-weight: 600;
  color: #1f2d3d;
  margin-bottom: 6px;
}

.video-desc {
  font-size: 13px;
  color: #606266;
  line-height: 1.7;
}

.video-actions {
  display: flex;
  gap: 10px;
}

.doc-file {
  display: flex;
  align-items: flex-start;
  gap: 14px;
}

.doc-icon {
  width: 48px;
  height: 48px;
  border-radius: 10px;
  background: linear-gradient(135deg, #165dff 0%, #36cfc9 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  flex-shrink: 0;
}

.doc-info {
  flex: 1;
  min-width: 0;
}

.doc-title {
  font-size: 15px;
  font-weight: 600;
  color: #1f2d3d;
  margin-bottom: 6px;
}

.doc-desc {
  font-size: 13px;
  color: #606266;
  line-height: 1.7;
}

.doc-actions {
  display: flex;
  gap: 10px;
}

.detail-sidebar {
  position: sticky;
  top: 24px;
  align-self: start;
}

.sidebar-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 14px;
  padding: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
}

.sidebar-title {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 16px;
  font-weight: 600;
  color: #1f2d3d;
  margin-bottom: 16px;
  padding-bottom: 14px;
  border-bottom: 1px solid #f0f2f5;
}

.sidebar-title i {
  font-size: 18px;
  color: #409eff;
}

.sidebar-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.sidebar-item {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  padding: 14px;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.25s ease;
  border: 1px solid transparent;
}

.sidebar-item:hover {
  background: #f8fafc;
  border-color: #e4e7ed;
}

.sidebar-item.active {
  background: linear-gradient(135deg, #f0f2ff 0%, #f8f7fc 100%);
  border-color: #667eea;
}

.item-no {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 600;
  flex-shrink: 0;
}

.item-info {
  display: flex;
  flex-direction: column;
  gap: 4px;
  min-width: 0;
}

.item-name {
  font-size: 14px;
  font-weight: 600;
  color: #1f2d3d;
}

.item-desc {
  font-size: 12px;
  color: #909399;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

@media (max-width: 768px) {
  .detail-container {
    grid-template-columns: 1fr;
  }

  .detail-sidebar {
    position: static;
  }

  .detail-hero {
    flex-direction: column;
    text-align: center;
    padding: 30px 24px;
  }

  .hero-title {
    font-size: 24px;
  }

  .hero-icon {
    width: 64px;
    height: 64px;
    font-size: 28px;
  }
}

/* ===== Theme 2 (Pink) ===== */
.theme-2 .detail-hero {
  background: linear-gradient(135deg, #fce4ec 0%, #f8bbd0 100%);
  box-shadow: 0 10px 40px rgba(245, 87, 108, 0.12);
  border-color: rgba(245, 87, 108, 0.15);
}
.theme-2 .hero-badge {
  background: rgba(245, 87, 108, 0.12);
  color: #f5576c;
}
.theme-2 .hero-icon {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  box-shadow: 0 8px 24px rgba(245, 87, 108, 0.25);
}
.theme-2 .key-concept-list::before {
  background: linear-gradient(to bottom, #f8bbd0, #f48fb1);
}
.theme-2 .concept-num {
  background: linear-gradient(135deg, #fce4ec 0%, #f8bbd0 100%);
  color: #f5576c;
  box-shadow: 0 4px 12px rgba(245, 87, 108, 0.15);
  border-color: rgba(245, 87, 108, 0.2);
}
.theme-2 .concept-summary {
  background: linear-gradient(135deg, #fce4ec 0%, #f8bbd0 100%);
  border-color: rgba(245, 87, 108, 0.15);
}
.theme-2 .concept-summary .summary-label {
  color: #f5576c;
}
.theme-2 .sidebar-item.active {
  background: linear-gradient(135deg, #fce4ec 0%, #fdf2f4 100%);
  border-color: #f5576c;
}
.theme-2 .item-no {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
}
.theme-2 .sidebar-title i {
  color: #f5576c;
}

/* ===== Theme 3 (Sky Blue) ===== */
.theme-3 .detail-hero {
  background: linear-gradient(135deg, #e3f2fd 0%, #b3e5fc 100%);
  box-shadow: 0 10px 40px rgba(79, 172, 254, 0.12);
  border-color: rgba(79, 172, 254, 0.15);
}
.theme-3 .hero-badge {
  background: rgba(79, 172, 254, 0.12);
  color: #4facfe;
}
.theme-3 .hero-icon {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
  box-shadow: 0 8px 24px rgba(79, 172, 254, 0.25);
}
.theme-3 .key-concept-list::before {
  background: linear-gradient(to bottom, #b3e5fc, #81d4fa);
}
.theme-3 .concept-num {
  background: linear-gradient(135deg, #e3f2fd 0%, #b3e5fc 100%);
  color: #4facfe;
  box-shadow: 0 4px 12px rgba(79, 172, 254, 0.15);
  border-color: rgba(79, 172, 254, 0.2);
}
.theme-3 .concept-summary {
  background: linear-gradient(135deg, #e3f2fd 0%, #b3e5fc 100%);
  border-color: rgba(79, 172, 254, 0.15);
}
.theme-3 .concept-summary .summary-label {
  color: #4facfe;
}
.theme-3 .sidebar-item.active {
  background: linear-gradient(135deg, #e3f2fd 0%, #f2fafe 100%);
  border-color: #4facfe;
}
.theme-3 .item-no {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}
.theme-3 .sidebar-title i {
  color: #4facfe;
}

/* ===== Theme 4 (Green) ===== */
.theme-4 .detail-hero {
  background: linear-gradient(135deg, #e8f5e9 0%, #b9f6ca 100%);
  box-shadow: 0 10px 40px rgba(67, 233, 123, 0.12);
  border-color: rgba(67, 233, 123, 0.15);
}
.theme-4 .hero-badge {
  background: rgba(67, 233, 123, 0.12);
  color: #2e7d32;
}
.theme-4 .hero-icon {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
  box-shadow: 0 8px 24px rgba(67, 233, 123, 0.25);
}
.theme-4 .key-concept-list::before {
  background: linear-gradient(to bottom, #b9f6ca, #a5d6a7);
}
.theme-4 .concept-num {
  background: linear-gradient(135deg, #e8f5e9 0%, #b9f6ca 100%);
  color: #2e7d32;
  box-shadow: 0 4px 12px rgba(67, 233, 123, 0.15);
  border-color: rgba(67, 233, 123, 0.2);
}
.theme-4 .concept-summary {
  background: linear-gradient(135deg, #e8f5e9 0%, #b9f6ca 100%);
  border-color: rgba(67, 233, 123, 0.15);
}
.theme-4 .concept-summary .summary-label {
  color: #2e7d32;
}
.theme-4 .sidebar-item.active {
  background: linear-gradient(135deg, #e8f5e9 0%, #f4fdf6 100%);
  border-color: #43e97b;
}
.theme-4 .item-no {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
}
.theme-4 .sidebar-title i {
  color: #43e97b;
}

/* ===== Theme 5 (Pink-Yellow) ===== */
.theme-5 .detail-hero {
  background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
  box-shadow: 0 10px 40px rgba(250, 112, 154, 0.12);
  border-color: rgba(250, 112, 154, 0.15);
}
.theme-5 .hero-badge {
  background: rgba(250, 112, 154, 0.12);
  color: #fa709a;
}
.theme-5 .hero-icon {
  background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
  box-shadow: 0 8px 24px rgba(250, 112, 154, 0.25);
}
.theme-5 .key-concept-list::before {
  background: linear-gradient(to bottom, #ffecb3, #ffe082);
}
.theme-5 .concept-num {
  background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
  color: #e65100;
  box-shadow: 0 4px 12px rgba(250, 112, 154, 0.15);
  border-color: rgba(250, 112, 154, 0.2);
}
.theme-5 .concept-summary {
  background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
  border-color: rgba(250, 112, 154, 0.15);
}
.theme-5 .concept-summary .summary-label {
  color: #e65100;
}
.theme-5 .sidebar-item.active {
  background: linear-gradient(135deg, #fff3e0 0%, #fffbf2 100%);
  border-color: #fa709a;
}
.theme-5 .item-no {
  background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
}
.theme-5 .sidebar-title i {
  color: #fa709a;
}

.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 60vh;
  gap: 16px;
}

.loading-text {
  font-size: 15px;
  color: #909399;
}
</style>
