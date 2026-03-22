---
name: gstack-dev-workflow
description: |
  gstack-style 全栈开发工作流 for WorkBuddy - 让AI分工协作，每个专精一件事。
  基于 WorkBuddy 官方 BMAD Agents 的快捷指令包装层，提供9个快捷指令（/dev /plan 
  /arch /code /review /test /ship /retro）统一调度 BMAD Agents。支持小程序、Web、
  H5全栈开发。非 BMAD 替代品，而是让 BMAD 更易用的包装层。
version: 2.0.0
author: 添福 (Toney)
license: MIT
---

# gstack-dev-workflow

## ⚠️ 重要说明

**本项目是 WorkBuddy 官方 BMAD Agents 的快捷指令包装层。**

- 核心能力来自：`bmad-po`、`bmad-architect`、`bmad-dev`、`bmad-review`、`bmad-qa`、`bmad-sm`
- 本项目提供：**快捷指令统一入口** + **全栈场景增强** + **中文优化**

**不是 BMAD 替代品，而是让 BMAD 更易用的工具。**

## 简介

一套完整的 gstack-style 全栈开发工作流，将软件开发拆分为11个专精角色，每个角色负责特定环节，通过快捷指令快速调用。

**核心理念**：别让一个 AI 什么都干，给它装上不同人格，每个专精一件事。

## 适用场景

- 微信小程序开发
- Web应用开发（React/Vue）
- H5移动端开发
- 全栈项目（前端+后端+数据库）

## 依赖要求

- WorkBuddy / CodeBuddy Agent 环境
- 以下 Skills 需预先安装：
  - `bmad-po` - 产品规划
  - `bmad-architect` - 架构设计  
  - `bmad-dev` - 代码开发
  - `bmad-review` - 代码审查
  - `bmad-qa` - 测试验证
  - `bmad-sm` - 复盘总结
  - `ui-ux-pro-max` - UI设计
  - `cloudbase` - 云开发部署

## 快速开始

安装后，在对话中直接使用快捷指令：

```
/dev      - 启动完整开发流程向导
/plan     - 产品规划阶段（PO）
/arch     - 架构设计阶段（Architect）
/design   - UI设计阶段（Designer）
/code     - 编码实现阶段（Developer）
/review   - 代码审查阶段（Reviewer）
/test     - 测试验证阶段（QA）
/ship     - 部署上线阶段（Release Engineer）
/retro    - 复盘总结阶段（Retrospective Master）
```

## 完整工作流

```
① 需求输入
② /plan   → PO分析产品方向 → PRD输出
③ /arch   → Architect确定技术方案 → 架构设计
④ /design → Designer出UI设计规范
⑤ /code   → Developer写前后端代码
⑥ /review → Reviewer代码审查
⑦ /test   → QA测试验证
⑧ /ship   → Release Engineer部署上线
⑨ /retro  → Retrospective Master复盘总结
```

## 角色说明

| 角色 | 触发指令 | 职责 |
|------|----------|------|
| PO | /plan | 需求分析、PRD撰写、用户故事 |
| Architect | /arch | 技术选型、架构设计、方案评审 |
| Designer | /design | UI/UX设计、设计规范输出 |
| Frontend Dev | /code | 前端代码实现（小程序/Web/H5） |
| Backend Dev | /code | 后端API开发（Java/Go/Python/Node.js） |
| Frontend Reviewer | /review | 前端代码审查、UI还原度检查 |
| Backend Reviewer | /review | 后端代码审查、安全审计 |
| Frontend QA | /test | 前端功能测试、自动化测试 |
| Backend QA | /test | API测试、集成测试 |
| Release Engineer | /ship | 环境配置、部署上线、发布检查 |
| Retrospective Master | /retro | 项目复盘、经验总结、流程改进 |

## 技术栈支持

### 前端
- 微信小程序（原生/WeUI）
- React + Vite + Tailwind
- Vue 3 + Vite
- H5移动端

### 后端
- Java Spring Boot
- Go Gin/Echo
- Python FastAPI
- Node.js Express

### 数据库
- NoSQL（文档数据库）
- MySQL（关系型数据库）
- Redis（缓存）

### 部署
- CloudBase 云开发
- CloudRun 容器服务
- 静态托管

## 更多信息

- [项目概述](references/summary.md)
- [详细使用指南](references/usage.md)
- [与gstack对比](references/comparison.md)

## 许可证

MIT License
