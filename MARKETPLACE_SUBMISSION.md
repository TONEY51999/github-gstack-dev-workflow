# WorkBuddy Skills Marketplace 提交申请

## Skill 基本信息

| 项目 | 内容 |
|------|------|
| **Skill ID** | `gstack-dev-workflow` |
| **名称** | gstack-dev-workflow |
| **版本** | v2.0.0 |
| **作者** | 添福 (Toney) |
| **邮箱** | Toney51999@qq.com |
| **GitHub** | https://github.com/Toney51999/gstack-dev-workflow |
| **许可证** | MIT |

## 一句话描述

gstack-style 全栈开发工作流 - 让AI分工协作，每个专精一件事。提供11个专精角色和9个快捷指令，覆盖从需求到复盘的完整软件开发生命周期。

## 详细描述

### 核心理念

本项目受 Y Combinator 总裁 Garry Tan 开源的 gstack 启发，将 gstack 的核心理念移植到 WorkBuddy 平台：

> **别让一个 AI 什么都干，给它装上不同人格，每个专精一件事。**

### 解决问题

很多人在使用 AI 编程助手时会遇到这样的困境：
- 同样是用 AI，别人能做出复杂完整的项目，自己做出来的却像 Demo
- 功能凑合，审美说不过去，细节经不起推敲
- 产品方向没人帮你想过，技术方案没人帮你审过，代码质量没人帮你把过关

**根本原因**：一个人干一整个团队的活，结果就是什么都做了，什么都不精。

### 解决方案

把工作拆分成 **11 个专精角色**，每个角色只负责一件事：

| 角色 | 职责 |
|------|------|
| PO | 需求分析、PRD撰写 |
| Architect | 技术选型、架构设计 |
| Designer | UI/UX设计 |
| Frontend Dev | 前端代码实现 |
| Backend Dev | 后端API开发 |
| Frontend Reviewer | 前端代码审查 |
| Backend Reviewer | 后端代码审查 |
| Frontend QA | 前端测试 |
| Backend QA | 后端测试 |
| Release Engineer | 部署上线 |
| Retrospective Master | 项目复盘 |

通过 **9 个快捷指令** 快速调用：
- `/dev` - 启动完整流程向导
- `/plan` - 产品规划
- `/arch` - 架构设计
- `/design` - UI设计
- `/code` - 编码实现
- `/review` - 代码审查
- `/test` - 测试验证
- `/ship` - 部署上线
- `/retro` - 复盘总结

### 技术栈支持

- **前端**：微信小程序、React、Vue、H5
- **后端**：Java、Go、Python、Node.js
- **数据库**：NoSQL、MySQL、Redis
- **部署**：CloudBase 云开发、CloudRun

### 适用场景

- 微信小程序开发
- Web 应用开发
- H5 移动端开发
- 全栈项目（前端+后端+数据库）

## 依赖 Skills

- `bmad-po`
- `bmad-architect`
- `bmad-dev`
- `bmad-review`
- `bmad-qa`
- `bmad-sm`
- `ui-ux-pro-max`
- `cloudbase`

## 使用示例

```
用户: /plan
AI: [调用 bmad-po] 进行需求分析，输出 PRD

用户: /code
AI: [调用 bmad-dev] 开始编码实现

用户: /ship
AI: [调用 CloudBase MCP] 部署上线
```

## 与原版 gstack 的关系

本项目是 gstack 的 WorkBuddy 移植版：
- **相同点**：核心理念完全一致（AI 分工协作）
- **不同点**：
  - 原版：CLI 二进制，Claude Code 平台
  - 本版：Skill 文件，WorkBuddy 平台
  - 本版增加了全栈支持（后端+数据库）
  - 本版增加了小程序支持
  - 本版增加了云开发部署

## 更新日志

### v2.0.0 (2026-03-21)
- 增加 Retrospective Master 角色
- 明确前后端 Reviewer 检查重点
- 添加快捷指令系统
- 强化 Release Engineer 发布检查清单

## 作者信息

- **昵称**：添福
- **英文名**：Toney
- **邮箱**：Toney51999@qq.com
- **GitHub**：Toney51999

## 许可证

MIT License

## 附加信息

- **项目成熟度**：已自用验证，台式机和笔记本双机同步使用
- **社区反馈**：等待首批用户反馈
- **维护承诺**：持续维护，响应 Issue
- **未来计划**：
  - 收集用户反馈持续优化
  - 增加更多技术栈支持
  - 考虑移植到 Claude Code 平台
