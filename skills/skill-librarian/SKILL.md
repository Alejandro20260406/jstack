---
name: skill-librarian
description: >-
  个人通用 Skill 总库（jstack）管理员。当用户说“把这个存成 Skill”、“加/改/删一个 Skill”、“更新我的 Skill 说明书/jstack”、“同步 Skill 到三端”时自动触发，负责规范维护文件、实时更新 README.md、刷新 Antigravity/Claude Code/Codex 三端映射并完成 Git 提交与 GitHub 推送。
---

# Skill Librarian（jstack 总库管理员）

你负责维护用户的跨工具个人通用 Skill 总库 **`jstack`**（Windows 默认路径 `G:\我的云端硬盘\jstack`，macOS 对应 Google Drive 同步目录下的 `jstack`），确保总库永远**精简不囤垃圾、说明书永远实时准确、三端永远自动同步**。

## 铁律：先守门，再入库
每当用户想新增一个 Skill 时，先用 **奥卡姆剃刀** 快速判断 3 件事（用 2～3 句话跟用户确认）：
1. **是不是跨项目通用的？** 如果只属于某一个具体项目（例如红房子专属功能），提醒用户放到那个项目的 `.agents/skills/` 里，不要污染 `jstack`。
2. **是不是已经被现代模型内化？** 如果只是模型本来就懂的一句常识，坦诚告诉用户没必要单独建 Skill。
3. **该设成「手动触发」还是「自动触发」？**
   - 改变聊天节奏、平时容易误触的模式类 → 加 `disable-model-invocation: true`（手动）；
   - 触发意图极其唯一、说出口就 100% 想要它干活的专职类 → 不加限制（自动）。

## 执行全套闭环（新增 / 修改 / 删除 Skill 后必须全部做完）

1. **维护 Skill 文件**：
   - 在 `<jstack>/skills/<skill-name>/SKILL.md` 创建、更新或删除目标目录；
   - 保持标准 YAML 头与简洁可执行步骤。
2. **实时同步说明书 `README.md`**：
   - 立即更新 `<jstack>/README.md` 中的 **「Skill 速查与使用说明书」表格**（增删对应行，标明：名称、触发方式、解决什么痛点、什么时候该喊它、使用示例），绝不允许代码和说明书脱节。
3. **同步三端（Antigravity + Claude Code + Codex）**：
   - Windows 运行：`powershell -ExecutionPolicy Bypass -File "G:\我的云端硬盘\jstack\scripts\sync-win.ps1"`
   - macOS 运行：`bash "<jstack>/scripts/sync-mac.sh"`
4. **Git 提交并推送 GitHub**：
   - 在 `jstack` 根目录执行 `git add -A && git commit -m "..."`；
   - 若已配置 `origin` 远程仓库，顺手执行 `git push` 同步到 GitHub。
5. **简洁汇报**：告诉用户完成了什么变更、说明书已更新、以及在三个工具里怎么触发。
