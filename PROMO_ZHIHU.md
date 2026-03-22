# 知乎发布文案

---

## 标题（3选1）

**选项1（推荐）**：
> 我把 Garry Tan 的 gstack 移植到了 WorkBuddy，还增加了全栈开发支持

**选项2**：
> WorkBuddy 也能用 gstack 了！9 个快捷指令搞定全栈开发

**选项3**：
> 一个人也能有 11 人团队：我的 WorkBuddy 全栈开发工作流开源了

---

## 正文

### 开头（抓眼球）

YC 总裁 Garry Tan 开源的 gstack 火了，6 天 25k stars。

但问题是：**它只支持 Claude Code**。

我用 WorkBuddy，想用 gstack 怎么办？

于是我把 gstack 的理念移植到了 WorkBuddy，还增加了原版没有的功能：
- ✅ 后端开发支持（Java/Go/Python/Node.js）
- ✅ 微信小程序支持
- ✅ CloudBase 云开发一键部署
- ✅ 9 个快捷指令（/plan /code /ship 等）

### 项目介绍

**gstack-dev-workflow** 是一个全栈开发工作流 Skill，让你用 9 个快捷指令调度 11 个 AI 角色：

```
/plan   → PO 做需求分析
/arch   → 架构师定技术方案  
/code   → 前后端开发写代码
/review → 代码审查
/test   → QA 测试
/ship   → 一键部署上线
/retro  → 复盘总结
```

### 核心特点

**1. 基于 WorkBuddy 官方 BMAD**

不是从零开发，而是包装官方 Agents，让它们更易用：
- 官方提供：`bmad-po`、`bmad-dev`、`bmad-review` 等
- 我们提供：快捷指令入口 + 全栈场景优化

**2. 全栈支持**

| 前端 | 后端 | 数据库 | 部署 |
|------|------|--------|------|
| 小程序/React/Vue/H5 | Java/Go/Python/Node.js | NoSQL/MySQL/Redis | CloudBase/CloudRun |

**3. 中文优化**

针对国内开发者习惯优化，文档、提示词都是中文。

### 与原版 gstack 对比

| 特性 | gstack (Claude Code) | gstack-dev-workflow (WorkBuddy) |
|------|----------------------|--------------------------------|
| 平台 | Claude Code | WorkBuddy |
| 后端支持 | ❌ 无 | ✅ 完整支持 |
| 小程序 | ❌ 不支持 | ✅ 原生支持 |
| 云开发 | ❌ 本地部署 | ✅ CloudBase |
| 快捷指令 | ✅ 有 | ✅ 有 |

### 使用示例

**开发一个待办小程序**：

```
用户: /plan
AI: 输出 PRD、用户故事、功能列表

用户: /arch
AI: 确定技术方案：小程序 + 云函数 + NoSQL

用户: /code
AI: 编写前端页面和后端 API

用户: /ship
AI: 部署到 CloudBase，生成访问链接
```

### 开源地址

GitHub: https://github.com/Toney51999/gstack-dev-workflow

**安装**：
```bash
# 下载 release
# 解压到 ~/.workbuddy/skills/gstack-dev-workflow/
# 重启 WorkBuddy
```

### 最后

如果你：
- 用 WorkBuddy
- 需要全栈开发
- 喜欢 gstack 的理念

欢迎试用，提 Issue，给 Star！

---

## 标签

`WorkBuddy` `CodeBuddy` `AI编程` `gstack` `全栈开发` `微信小程序` `云开发`

## 封面图建议

可以用 ASCII 艺术字封面（已包含在项目 README 中），或者简单截图：
- 9 个快捷指令列表
- 完整工作流图
- 与原版 gstack 对比表格

---

## 发布时机

建议：GitHub 仓库创建并推送后，立即发布

## 后续互动

- 回复评论，解答疑问
- 根据反馈迭代
- 邀请用户提交 Issue 和 PR
