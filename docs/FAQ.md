# 常见问题 (FAQ)

## 关于与 BMAD 的关系

### Q1: 这个项目和 WorkBuddy 官方的 BMAD 有什么区别？

**A**: 我们是 BMAD 的**快捷指令包装层**，不是替代品。

- **BMAD 官方**：提供专业的 Agents（bmad-po, bmad-dev 等），能力强但调用分散
- **本项目**：提供统一的快捷指令入口（`/plan`, `/code`, `/ship` 等），使用更方便

**类比**：
- BMAD = Linux 内核（强大但需专业知识）
- 本项目 = Ubuntu 发行版（包装后更易用）

### Q2: 如果我已经在用 BMAD Agents，还需要这个项目吗？

**A**: 看个人习惯：

- **喜欢快捷指令** → 用本项目，记住 9 个指令即可
- **喜欢直接调用** → 继续用 BMAD，功能一样
- **需要全栈/小程序** → 用本项目，有场景优化

### Q3: 本项目会替代 BMAD 官方 Agents 吗？

**A**: 不会，也做不到。我们**依赖** BMAD 官方 Agents，它们是核心能力提供者。我们只是包装层，让调用更方便。

---

## 关于与 gstack 的关系

### Q4: 这个项目和 Garry Tan 的 gstack 有什么关系？

**A**: **理念移植，非官方合作**。

- **原版 gstack**：Garry Tan 为 Claude Code 开发的，CLI 二进制实现
- **本项目**：受 gstack 启发，为 WorkBuddy 开发的，基于 BMAD 包装

**关系**：
- 核心理念相同（AI 分工协作）
- 实现方式不同（Claude Code vs WorkBuddy）
- 平台不同（不竞争，互补）

### Q5: 为什么不用原版 gstack？

**A**: 原版 gstack 仅限 Claude Code 平台，且：
- 不支持 WorkBuddy
- 不支持后端开发
- 不支持小程序
- 不支持 CloudBase 云开发

如果你用 WorkBuddy，需要全栈开发，就用本项目。

---

## 关于使用

### Q6: 快捷指令和直接调用 BMAD 有什么区别？

**A**: 功能一样，体验不同：

| 方式 | 示例 | 特点 |
|------|------|------|
| 快捷指令 | `/plan` | 简单、直观、易记 |
| 直接调用 | `/install bmad-po` 后对话 | 灵活、可定制 |

**推荐**：新手用快捷指令，进阶用户直接调 BMAD。

### Q7: 支持哪些技术栈？

**A**: 
- **前端**：微信小程序、React、Vue、H5
- **后端**：Java Spring Boot、Go Gin/Echo、Python FastAPI、Node.js Express
- **数据库**：NoSQL、MySQL、Redis
- **部署**：CloudBase 云开发、CloudRun、静态托管

### Q8: 可以在非 WorkBuddy 平台使用吗？

**A**: 不可以。本项目依赖 WorkBuddy 的 BMAD Agents 和 MCP 工具。

如果你用 Claude Code，请使用原版 gstack。

---

## 关于贡献和反馈

### Q9: 如何提交反馈或建议？

**A**: 
- 提交 GitHub Issue
- 发送邮件到 Toney51999@qq.com
- 在 WorkBuddy 社区分享使用体验

### Q10: 可以贡献代码吗？

**A**: 欢迎！请：
1. Fork 本仓库
2. 创建 feature 分支
3. 提交 PR

**特别欢迎**：
- 更多技术栈支持
- 使用案例分享
- 文档改进

---

## 关于未来

### Q11: 本项目会收费吗？

**A**: 不会。MIT 开源协议，永久免费。

### Q12: 会长期维护吗？

**A**: 会。但请注意：
- 核心能力依赖 BMAD 官方，如官方有重大变更，我们需要同步适配
- 建议锁定版本使用

### Q13: 会被 WorkBuddy 官方收编吗？

**A**: 希望如此！如果官方认可我们的价值，愿意收编或合作，非常欢迎。

---

## 其他问题

### Q14: 为什么叫 gstack-dev-workflow？

**A**: 向原版 gstack 致敬，同时表明：
- gstack-style（gstack 风格）
- dev-workflow（开发工作流）
- for WorkBuddy（平台标识）

### Q15: 有微信群或社区吗？

**A**: 暂时只有 GitHub。如果用户多了，会考虑建立社区。

---

**还有其他问题？** 提交 Issue 或发邮件！
