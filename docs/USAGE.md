# gstack-dev-workflow 使用指南

## 安装

### 方式一：通过 WorkBuddy Marketplace 安装（推荐）

1. 打开 WorkBuddy
2. 进入 Skills Marketplace
3. 搜索 `gstack-dev-workflow`
4. 点击安装

### 方式二：手动安装

1. 下载本 Skill 到本地：
```bash
git clone https://github.com/your-repo/gstack-dev-workflow.git
cd gstack-dev-workflow
```

2. 复制到 WorkBuddy skills 目录：
```bash
# Windows
copy .\SKILL.md %USERPROFILE%\.workbuddy\skills\gstack-dev-workflow\
copy .\references %USERPROFILE%\.workbuddy\skills\gstack-dev-workflow\

# macOS/Linux
cp ./SKILL.md ~/.workbuddy/skills/gstack-dev-workflow/
cp -r ./references ~/.workbuddy/skills/gstack-dev-workflow/
```

3. 重启 WorkBuddy

## 前置依赖

使用本工作流前，请确保已安装以下 Skills：

```bash
# BMAD 系列（多角色开发 Agent）
/install bmad-po
/install bmad-architect
/install bmad-dev
/install bmad-review
/install bmad-qa
/install bmad-sm

# UI/UX 设计
/install ui-ux-pro-max

# 云开发部署
/install cloudbase
```

## 快速上手

### 场景 1：从零开始一个新项目

```
用户: /dev

AI: 启动全栈开发向导
    1. 首先，让我们进行产品规划...
    [调用 bmad-po]
    
    2. 接下来，确定技术架构...
    [调用 bmad-architect]
    
    3. 现在进行UI设计...
    [调用 ui-ux-pro-max]
    
    ...
```

### 场景 2：已有需求，直接开始规划

```
用户: 我想做一个在线商城小程序，用户可以浏览商品、下单购买、查看订单

用户: /plan

AI: [调用 bmad-po 进行需求分析]
    输出：
    - 用户故事
    - 功能列表
    - 优先级排序
    - PRD 文档
```

### 场景 3：已有设计，开始编码

```
用户: /code

AI: 开始编码实现
    [调用 bmad-dev]
    1. 确定技术栈（前端：React，后端：Node.js）
    2. 初始化项目
    3. 编写前端代码
    4. 编写后端API
    5. 数据库设计
```

### 场景 4：代码写完，需要审查

```
用户: /review

AI: 启动代码审查
    [调用 bmad-review]
    - 前端代码审查：检查组件设计、状态管理、性能优化
    - 后端代码审查：检查API设计、安全性、错误处理
```

### 场景 5：准备上线

```
用户: /ship

AI: 开始部署上线
    [调用 CloudBase MCP 工具]
    1. 检查发布清单
    2. 配置环境变量
    3. 执行数据库迁移
    4. 部署前端到静态托管
    5. 部署后端到云函数/CloudRun
    6. 健康检查
    7. 正式上线
```

### 场景 6：项目结束，复盘总结

```
用户: /retro

AI: 启动项目复盘
    [调用 bmad-sm]
    1. 本周完成的功能回顾
    2. 做得好的（Keep）
    3. 做得不好的（Problem）
    4. 改进建议（Try）
    5. 技术债务记录
    6. 下周计划
```

## 进阶用法

### 跳过某些阶段

工作流支持灵活跳转，不一定要按顺序执行：

```
用户: /plan    # 只做产品规划
用户: /arch    # 只做架构设计
用户: /code    # 直接开始编码（假设已有PRD和架构）
```

### 重复某个阶段

```
用户: /review  # 第一次审查发现问题
[修改代码后]
用户: /review  # 再次审查
```

### 组合使用

```
用户: /plan && /arch    # 规划和架构一起做
用户: /code && /review  # 编码并立即审查
```

## 技术栈选择指南

### 前端技术栈

| 场景 | 推荐技术 | 触发方式 |
|------|----------|----------|
| 微信小程序 | 原生 / WeUI | `/code` + 指定小程序 |
| Web应用 | React + Vite + Tailwind | `/code` + 指定React |
| Web应用 | Vue 3 + Vite | `/code` + 指定Vue |
| H5移动端 | React / Vue | `/code` + 指定H5 |

### 后端技术栈

| 场景 | 推荐技术 | 部署方式 |
|------|----------|----------|
| 云函数 | Node.js / Python | CloudBase |
| Web服务 | Java Spring Boot | CloudRun |
| Web服务 | Go Gin / Echo | CloudRun |
| Web服务 | Python FastAPI | CloudRun |
| Web服务 | Node.js Express | CloudRun |

### 数据库选型

| 数据类型 | 推荐方案 |
|----------|----------|
| 文档数据 | NoSQL |
| 关系数据 | MySQL |
| 缓存数据 | Redis |
| 文件存储 | 云存储 |

## 常见问题

### Q: 快捷指令不生效怎么办？

A: 检查是否已正确安装本 Skill，并重启 WorkBuddy。

### Q: 可以只使用部分角色吗？

A: 可以。工作流是模块化的，可以根据需要调用特定角色。

### Q: 前后端 Reviewer 有什么区别？

A: 虽然都使用 `bmad-review`，但检查重点不同：
- 前端 Reviewer 侧重：UI还原度、响应式、组件设计、性能
- 后端 Reviewer 侧重：安全性、事务一致性、API设计、错误处理

### Q: 如何自定义工作流？

A: 可以修改 `SKILL.md` 中的角色定义和快捷指令映射。

## 最佳实践

1. **不要跳过规划阶段** — `/plan` 和 `/arch` 是 foundation，不要省
2. **及时审查** — 代码写完后立即 `/review`，不要堆积
3. **定期复盘** — 每周五用 `/retro` 复盘，持续改进
4. **小步快跑** — 每个阶段产出物要具体、可验证
5. **文档沉淀** — 每个阶段的输出要保存，便于追溯

## 示例项目

### 示例 1：待办事项小程序

```
/plan    → 输出 PRD：用户可以添加、完成、删除待办
/arch    → 技术方案：小程序 + 云函数 + NoSQL
/design  → UI设计：简洁列表风格
/code    → 实现前端页面和后端API
/review  → 代码审查
/test    → 功能测试
/ship    → 部署上线
/retro   → 复盘总结
```

### 示例 2：企业官网

```
/plan    → 输出 PRD：公司介绍、产品展示、联系我们
/arch    → 技术方案：React + 静态托管
/design  → UI设计：企业风格设计规范
/code    → 实现响应式官网
/review  → 代码审查（侧重SEO、性能）
/test    → 多端兼容性测试
/ship    → 部署到 CDN
/retro   → 复盘总结
```

## 更新日志

### v2.0.0 (2026-03-21)
- 增加 Retrospective Master 角色
- 明确前后端 Reviewer 检查重点
- 添加快捷指令系统
- 强化 Release Engineer 发布检查清单

### v1.0.0 (2026-03-20)
- 初始版本
- 10 个基础角色
- 4 个开发阶段
