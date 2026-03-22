# 掘金发布文案

---

## 标题（3选1）

**选项1（推荐）**：
> WorkBuddy 版 gstack：9 个快捷指令搞定全栈开发工作流

**选项2**：
> 基于 BMAD 封装的全栈开发工作流，支持小程序 + CloudBase

**选项3**：
> 开源：gstack-dev-workflow，让 WorkBuddy 像 gstack 一样工作

---

## 正文

### 背景

最近 YC 总裁 Garry Tan 开源的 gstack 很火，核心理念是：

> 别让一个 AI 什么都干，给它装上不同人格，每个专精一件事。

但 gstack 只支持 Claude Code，我用 WorkBuddy，怎么办？

于是基于 WorkBuddy 官方 BMAD Agents，封装了这个工作流：

**gstack-dev-workflow**

### 技术架构

```
┌─────────────────────────────────────────┐
│           gstack-dev-workflow           │
│         (快捷指令 + 场景优化)            │
├─────────────────────────────────────────┤
│  /plan  /arch  /code  /review  /ship   │
├─────────────────────────────────────────┤
│         WorkBuddy BMAD Agents           │
│  bmad-po / bmad-dev / bmad-review ...  │
├─────────────────────────────────────────┤
│         CloudBase MCP 工具              │
│      云函数 / CloudRun / 静态托管       │
└─────────────────────────────────────────┘
```

### 核心特性

**9 个快捷指令**

```javascript
// 产品规划
/plan → 调用 bmad-po → 输出 PRD

// 架构设计  
/arch → 调用 bmad-architect → 技术方案

// 编码实现
/code → 调用 bmad-dev → 前后端代码

// 代码审查
/review → 调用 bmad-review → 质量检查

// 测试验证
/test → 调用 bmad-qa → 功能测试

// 部署上线
/ship → 调用 CloudBase MCP → 一键部署

// 复盘总结
/retro → 调用 bmad-sm → 经验沉淀
```

**11 个专精角色**

| 角色 | 职责 | 对应 Skill |
|------|------|-----------|
| PO | 需求分析、PRD | bmad-po |
| Architect | 技术选型、架构 | bmad-architect |
| Designer | UI/UX 设计 | ui-ux-pro-max |
| Frontend Dev | 前端开发 | bmad-dev |
| Backend Dev | 后端开发 | bmad-dev |
| Reviewer | 代码审查 | bmad-review |
| QA | 测试验证 | bmad-qa |
| Release Engineer | 部署上线 | cloudbase |
| Retrospective Master | 复盘总结 | bmad-sm |

**全栈技术栈**

```yaml
frontend:
  - 微信小程序 (原生/WeUI)
  - React + Vite + Tailwind
  - Vue 3 + Vite
  - H5 移动端

backend:
  - Java Spring Boot
  - Go Gin / Echo
  - Python FastAPI
  - Node.js Express

database:
  - NoSQL (文档数据库)
  - MySQL (关系型)
  - Redis (缓存)

deployment:
  - CloudBase 云函数
  - CloudRun 容器服务
  - 静态托管
```

### 使用示例

**开发一个待办小程序**

```bash
# Step 1: 产品规划
/plan
# 输出: PRD.md (用户故事、功能列表、优先级)

# Step 2: 架构设计
/arch
# 输出: 技术方案 (小程序 + 云函数 + NoSQL)

# Step 3: 编码实现
/code
# 输出: 前端页面 + 后端 API + 数据库设计

# Step 4: 代码审查
/review
# 输出: 审查报告 (问题列表、优化建议)

# Step 5: 测试验证
/test
# 输出: 测试报告 (通过率、bug 列表)

# Step 6: 部署上线
/ship
# 输出: 线上地址 + 二维码
```

### 与原版 gstack 对比

| 维度 | gstack | gstack-dev-workflow |
|------|--------|---------------------|
| 平台 | Claude Code | WorkBuddy |
| 实现 | CLI 二进制 | Skill 包装层 |
| 前端 | 单框架 | 小程序+Web+H5 |
| 后端 | ❌ 不支持 | ✅ 完整支持 |
| 数据库 | ❌ 不支持 | ✅ NoSQL+MySQL |
| 部署 | 本地 | CloudBase |

### 与 BMAD 的关系

**不是替代，而是包装**

```
BMAD Agents (官方提供核心能力)
    ↓
gstack-dev-workflow (提供快捷指令 + 场景优化)
    ↓
用户 (更低的使用门槛)
```

### 安装

```bash
# 1. 下载 Release
curl -L https://github.com/Toney51999/gstack-dev-workflow/releases/download/v2.0.0/gstack-dev-workflow-v2.0.0-release.zip

# 2. 解压到 WorkBuddy skills 目录
unzip gstack-dev-workflow-v2.0.0-release.zip -d ~/.workbuddy/skills/gstack-dev-workflow/

# 3. 重启 WorkBuddy
```

### 依赖

```bash
# 需要预先安装
/install bmad-po
/install bmad-architect
/install bmad-dev
/install bmad-review
/install bmad-qa
/install bmad-sm
/install ui-ux-pro-max
/install cloudbase
```

### 开源地址

GitHub: https://github.com/Toney51999/gstack-dev-workflow

### 最后

欢迎：
- ⭐ Star 支持
- 🐛 提交 Issue
- 🔀 提交 PR
- 💬 交流讨论

---

## 标签

`WorkBuddy` `CodeBuddy` `AI编程` `gstack` `全栈开发` `微信小程序` `云开发` `BMAD` `开源`

## 封面图

建议使用：
1. ASCII 艺术字封面（项目 README 中有）
2. 架构图（上面的技术架构图）
3. 快捷指令列表截图

---

## 发布时机

GitHub 仓库推送后，立即发布掘金

## 系列文章建议

1. **介绍篇**（本文）：项目介绍 + 快速上手
2. **实战篇**：用 gstack-dev-workflow 开发一个完整项目
3. **原理篇**：如何基于 BMAD 封装自己的工作流
4. **对比篇**：gstack vs BMAD vs 自定义工作流
