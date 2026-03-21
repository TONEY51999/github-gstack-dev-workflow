# gstack-dev-workflow

<p align="center">
  <h3 align="center">gstack-style 全栈开发工作流</h3>
  <p align="center">
    让 AI 分工协作，每个专精一件事
    <br />
    <a href="#快速开始">快速开始</a>
    ·
    <a href="#使用指南">使用指南</a>
    ·
    <a href="#角色说明">角色说明</a>
  </p>
</p>

---

## 简介

本项目受 Y Combinator 总裁 Garry Tan 开源的 **gstack** 启发，将 gstack 的核心理念移植到 WorkBuddy/CodeBuddy 平台，打造一套完整的全栈开发工作流。

**核心理念**：别让一个 AI 什么都干，给它装上不同人格，每个专精一件事。

### 为什么要用这个工作流？

很多人在使用 AI 编程助手时会遇到这样的困境：
- 同样是用 AI，别人能做出复杂完整的项目，自己做出来的却像 Demo
- 功能凑合，审美说不过去，细节经不起推敲
- 产品方向没人帮你想过，技术方案没人帮你审过，代码质量没人帮你把过关

**根本原因**：一个人干一整个团队的活，结果就是什么都做了，什么都不精。

**解决方案**：把工作拆分成 11 个专精角色，每个角色只负责一件事，通过快捷指令快速调用。

---

## 快速开始

### 安装

```bash
# 方式1：通过 WorkBuddy Marketplace 安装（推荐）
# 打开 WorkBuddy → Skills Marketplace → 搜索 "gstack-dev-workflow" → 安装

# 方式2：手动安装
# 下载本仓库到本地，复制到 ~/.workbuddy/skills/gstack-dev-workflow/
```

### 前置依赖

```bash
# 安装以下 Skills
/install bmad-po
/install bmad-architect
/install bmad-dev
/install bmad-review
/install bmad-qa
/install bmad-sm
/install ui-ux-pro-max
/install cloudbase
```

### 开始使用

安装完成后，在对话中直接使用快捷指令：

```
/dev      - 启动完整开发流程向导
/plan     - 产品规划阶段
/arch     - 架构设计阶段
/design   - UI设计阶段
/code     - 编码实现阶段
/review   - 代码审查阶段
/test     - 测试验证阶段
/ship     - 部署上线阶段
/retro    - 复盘总结阶段
```

---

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

---

## 角色说明

| 角色 | 快捷指令 | 职责 | Skill |
|------|----------|------|-------|
| **PO** | `/plan` | 需求分析、PRD撰写、用户故事 | `bmad-po` |
| **Architect** | `/arch` | 技术选型、架构设计、方案评审 | `bmad-architect` |
| **Designer** | `/design` | UI/UX设计、设计规范输出 | `ui-ux-pro-max` |
| **Frontend Dev** | `/code` | 前端代码实现（小程序/Web/H5） | `bmad-dev` |
| **Backend Dev** | `/code` | 后端API开发（Java/Go/Python/Node.js） | `bmad-dev` |
| **Frontend Reviewer** | `/review` | 前端代码审查、UI还原度检查 | `bmad-review` |
| **Backend Reviewer** | `/review` | 后端代码审查、安全审计 | `bmad-review` |
| **Frontend QA** | `/test` | 前端功能测试、自动化测试 | `bmad-qa` |
| **Backend QA** | `/test` | API测试、集成测试 | `bmad-qa` |
| **Release Engineer** | `/ship` | 环境配置、部署上线、发布检查 | CloudBase MCP |
| **Retrospective Master** | `/retro` | 项目复盘、经验总结、流程改进 | `bmad-sm` |

---

## 技术栈支持

### 前端
- 微信小程序（原生/WeUI）
- React + Vite + Tailwind
- Vue 3 + Vite
- H5移动端

### 后端
- Java Spring Boot
- Go Gin / Echo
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

---

## 使用指南

详见 [docs/USAGE.md](docs/USAGE.md)

### 场景示例

**场景 1：从零开始一个新项目**
```
用户: /dev
AI: 启动全栈开发向导，引导完成整个流程
```

**场景 2：已有需求，直接开始规划**
```
用户: 我想做一个在线商城小程序
用户: /plan
AI: [调用 bmad-po] 输出 PRD、用户故事、功能列表
```

**场景 3：代码写完，需要审查**
```
用户: /review
AI: [调用 bmad-review] 前端代码审查 + 后端代码审查
```

**场景 4：准备上线**
```
用户: /ship
AI: [调用 CloudBase MCP] 部署上线
```

---

## 与原版 gstack 的对比

| 特性 | gstack (原版) | gstack-dev-workflow |
|------|---------------|---------------------|
| **平台** | Claude Code | WorkBuddy / CodeBuddy |
| **实现方式** | CLI 二进制 | Skill 文件 + MCP 工具 |
| **触发方式** | Slash commands | 快捷指令 + 对话触发 |
| **前端支持** | 单前端框架 | 小程序 + Web + H5 |
| **后端支持** | 无 | Java/Go/Python/Node.js |
| **部署方式** | 本地部署 | CloudBase 云开发 |
| **角色数量** | 12 个 | 11 个 |

详见 [docs/COMPARISON.md](docs/COMPARISON.md)

---

## 项目结构

```
gstack-dev-workflow/
├── SKILL.md                    # Skill 主文档
├── README.md                   # 项目说明
├── LICENSE                     # MIT 许可证
├── docs/
│   ├── USAGE.md               # 详细使用指南
│   └── COMPARISON.md          # 与原版 gstack 对比
└── .github/
    └── workflows/             # CI/CD 工作流
```

---

## 贡献

欢迎提交 Issue 和 PR！

### 提交 Issue
- 报告 Bug
- 提出新功能建议
- 询问使用问题

### 提交 PR
1. Fork 本仓库
2. 创建你的分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

---

## 致谢

- 感谢 [Garry Tan](https://twitter.com/garrytan) 开源 [gstack](https://github.com/garrytan/gstack)，提供核心理念和灵感
- 感谢 WorkBuddy/CodeBuddy 团队提供 Agent 平台

---

## 许可证

[MIT](LICENSE) © 添福 (Toney)

---

<p align="center">
  Made with ❤️ by 添福 (Toney)
</p>
