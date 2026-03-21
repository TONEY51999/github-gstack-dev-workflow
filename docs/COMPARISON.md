# gstack-dev-workflow vs 原版 gstack 对比

## 概述

本文档详细对比 WorkBuddy 平台的 `gstack-dev-workflow` 与 Garry Tan 开源的原版 `gstack` 之间的差异。

## 核心理念对比

| 维度 | gstack (原版) | gstack-dev-workflow |
|------|---------------|---------------------|
| **核心思想** | 别让一个AI什么都干 | 别让一个AI什么都干 |
| **实现方式** | CLI 二进制工具 | Skill 文件 + MCP 工具 |
| **平台依赖** | Claude Code | WorkBuddy / CodeBuddy |
| **触发方式** | Slash commands | 快捷指令 + 对话触发 |

**结论**：核心理念完全一致，实现方式因平台而异。

## 角色对比

### 原版 gstack 的 12 个角色

根据公开资料，原版 gstack 包含以下角色：
1. CEO — 产品方向
2. CTO/Tech Lead — 技术方案
3. 资深设计师 — UI/UX
4. Staff Engineer — 代码审查
5. Release Engineer — 发布上线
6. QA Engineer — 测试
7. ...（其他角色未完全公开）

### gstack-dev-workflow 的 11 个角色

| 序号 | 角色 | 对应原版 | 说明 |
|------|------|----------|------|
| 1 | PO | CEO | 产品Owner，负责需求分析 |
| 2 | Architect | CTO/Tech Lead | 架构师，负责技术方案 |
| 3 | Designer | 资深设计师 | UI/UX设计 |
| 4 | Frontend Dev | - | 前端开发（新增细分） |
| 5 | Backend Dev | - | 后端开发（新增细分） |
| 6 | Frontend Reviewer | Staff Engineer | 前端代码审查（细分） |
| 7 | Backend Reviewer | Staff Engineer | 后端代码审查（细分） |
| 8 | Frontend QA | QA Engineer | 前端测试（细分） |
| 9 | Backend QA | QA Engineer | 后端测试（细分） |
| 10 | Release Engineer | Release Engineer | 发布工程师 |
| 11 | Retrospective Master | - | 复盘大师（新增） |

**主要差异**：
- 原版前后端不分，我们细分为前端/后端 Developer、Reviewer、QA
- 我们新增了 Retrospective Master 角色，专门负责复盘

## 工作流程对比

### 原版 gstack 流程

```
① 描述需求
② /plan-ceo-review → 压力测试产品方向
③ /plan-eng-review → 敲定技术方案
④ 退出 plan 模式，开始写代码
⑤ /review → 偏执级代码审查
⑥ /ship → 一键发版
⑦ /qa → 系统化测试
⑧ /retro → 本周回顾
```

### gstack-dev-workflow 流程

```
① 需求输入
② /plan → PO分析产品方向 → PRD输出
③ /arch → Architect确定技术方案 → 架构设计
④ /design → Designer出UI设计规范
⑤ /code → Developer写前后端代码
⑥ /review → Reviewer代码审查
⑦ /test → QA测试验证
⑧ /ship → Release Engineer部署上线
⑨ /retro → Retrospective Master复盘总结
```

**主要差异**：
- 我们增加了 `/design` 阶段，原版没有明确的设计阶段
- 我们将 `/qa` 细分为 `/test`，并区分前后端
- 我们的流程更细，原版更简洁

## 技术栈对比

### 原版 gstack

- **前端**：未明确限定，可能是通用 Web
- **后端**：未明确支持
- **部署**：本地部署为主

### gstack-dev-workflow

- **前端**：小程序 + Web（React/Vue）+ H5
- **后端**：Java/Go/Python/Node.js
- **数据库**：NoSQL + MySQL + Redis
- **部署**：CloudBase 云开发 + CloudRun

**主要差异**：
- 我们更聚焦于云开发场景
- 我们明确支持全栈开发（前后端+数据库）
- 原版更通用，我们更垂直

## 触发指令对比

### 原版 gstack

```
/plan-ceo-review
/plan-eng-review
/review
/ship
/qa
/retro
```

### gstack-dev-workflow

```
/dev      # 新增：完整流程向导
/plan     # 对应 plan-ceo-review
/arch     # 对应 plan-eng-review
/design   # 新增：UI设计
/code     # 新增：编码
/review   # 同原版
/test     # 对应 qa
/ship     # 同原版
/retro    # 同原版
```

**主要差异**：
- 我们增加了 `/dev` 作为入口
- 我们将 planning 细分为 `/plan` 和 `/arch`
- 我们增加了 `/design` 和 `/code`

## 实现方式对比

### 原版 gstack

- **形式**：CLI 二进制文件
- **优势**：Token 开销小，执行效率高
- **劣势**：需要单独编译，跨平台需要不同二进制

### gstack-dev-workflow

- **形式**：Skill 文件 + MCP 工具
- **优势**：
  - 无需编译，纯文本配置
  - 跨平台（只要有 WorkBuddy）
  - 易于修改和定制
  - 可与其他 Skill 组合
- **劣势**：
  - Token 开销相对较大
  - 依赖 WorkBuddy 平台

## 适用场景对比

| 场景 | gstack (原版) | gstack-dev-workflow |
|------|---------------|---------------------|
| 通用编程 | ✅ 适合 | ⚠️ 需要调整 |
| Web开发 | ✅ 适合 | ✅ 非常适合 |
| 小程序开发 | ❌ 不支持 | ✅ 原生支持 |
| 全栈开发 | ❌ 不支持后端 | ✅ 完整支持 |
| 云原生部署 | ❌ 本地为主 | ✅ CloudBase |
| 企业级项目 | ✅ 适合 | ✅ 适合 |
| 个人项目 | ✅ 适合 | ✅ 适合 |

## 优缺点总结

### 原版 gstack 优点

1. 执行效率高（CLI 二进制）
2. Token 开销小
3. 通用性强
4. 社区关注度高（2万+ Star）

### 原版 gstack 缺点

1. 需要 Claude Code 平台
2. 不支持后端开发
3. 不支持小程序
4. 定制需要重新编译

### gstack-dev-workflow 优点

1. 全栈支持（前后端+数据库）
2. 小程序原生支持
3. 云开发集成
4. 易于定制（纯文本）
5. 角色更细分

### gstack-dev-workflow 缺点

1. 依赖 WorkBuddy 平台
2. Token 开销相对较大
3. 社区较新，文档待完善
4. 需要预装多个依赖 Skill

## 选择建议

### 选择原版 gstack 如果你：

- 使用 Claude Code 作为主要 AI 编程工具
- 主要做前端/Web 开发
- 追求极致的执行效率
- 不需要后端支持

### 选择 gstack-dev-workflow 如果你：

- 使用 WorkBuddy / CodeBuddy
- 需要全栈开发（前后端）
- 开发微信小程序
- 使用 CloudBase 云开发
- 需要灵活定制工作流

## 两者可以共存吗？

**可以**。两者核心理念相同，只是实现平台不同：
- 在 Claude Code 上用原版 gstack
- 在 WorkBuddy 上用 gstack-dev-workflow

未来可以考虑：
- 将 gstack-dev-workflow 移植到 Claude Code
- 或将原版 gstack 移植到 WorkBuddy

## 致谢

感谢 Garry Tan 开源 gstack，为本项目提供了核心理念和灵感。
