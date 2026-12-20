# MySkills · 个人跨 Agent 通用 Skill 总库

> **设计原则（奥卡姆剃刀）**：
> 1. **只放跨项目通用的硬核 Skill**——某个项目的专属能力（例如红房子的 `kindle-curator`）留在各自项目的 `.agents/skills/` 里，绝不混进总库；
> 2. **只留现代模型尚未内化的能力**——不囤“仓鼠库存”，全部配置 `disable-model-invocation: true`（按需手动触发，平时 **0 Token 消耗、不污染上下文**）；
> 3. **一处维护，三端秒同步**——同时映射至 **Antigravity**、**Claude Code**、**Codex**（支持 Windows & macOS）。

---

## 一、实时 Skill 使用说明书（速查表）

> 本表由 `skill-librarian` 实时同步维护；不知道用哪个时，对照中间「什么时候用」一眼找到。

| Skill 名称 | 解决什么痛点 | 什么时候该喊它？ | 怎么喊 / 使用示例 |
| :--- | :--- | :--- | :--- |
| **`grill-me`** | 想法模糊时，AI 喜欢瞎猜直接写代码 | 只有一个模糊念头，还没想清楚细节和边界时 | `用 grill-me 帮我理清这个想法：我想做一个……` *(Antigravity 也可直接敲 `/grill-me`)* |
| **`in-your-own-words`** | 需求明确，但怕 AI 理解歪了或动了不该动的地方 | 准备做中等以上改动前，想花 30 秒确认对齐 | `先用 in-your-own-words 复述一遍你的理解和改动方案，确认完再改` |
| **`reframe`** | 非研发最大的盲区：不知道某个领域的专业术语，问不出高水准要求 | 跨入一个不熟悉的领域（如动效、排版、音视频、架构）前 | `用 reframe 给我科普一下做这个功能涉及的专业术语，并用专家语言重写我的需求` |
| **`handoff`** | 对话太长变卡，或准备换另一个工具接力干活 | 要开新对话，或从 Antigravity 切去 Codex / Claude Code 时 | `用 handoff 生成一份交接单，我要发给新对话 / Codex 接着干` |
| **`skill-librarian`** | 防止囤垃圾 & 防止说明书过时 | 想给总库新增、修改、删除一个通用 Skill 时 | `用 skill-librarian 把刚才这个通用做法存成新 Skill，顺手更新说明书并同步三端` |

---

## 二、极简全局规则（`global-rules/AGENTS.md`）

本仓库同步维护一份不足 15 行的三端统一全局规则（仅保留模型默认不会自动做、且跨项目缺一不可的 3 条铁律）：
1. **Git 版本控制铁律**：新代码项目先 `git init` + `.gitignore`，每轮验证通过后原子提交并适时打标；
2. **开发文档同步**：持续迭代项目维护 `DEVELOPMENT.md`，架构/接口/存储/坑点变更同一轮同步；
3. **最小改动、实证交付与沟通偏好**：只改明确范围不手痒乱改无关模块；改完必须实测再宣称完成；大白话直说、不确定绝不瞎编。

---

## 三、多端同步方法（Windows & macOS）

### Windows（自动建立目录联接，安全保留 Codex 内置 `.system`）
```powershell
powershell -ExecutionPolicy Bypass -File "G:\我的云端硬盘\MySkills\scripts\sync-win.ps1"
```

### macOS（切到 Mac 后运行一次即可三端对齐）
```bash
bash "/Users/<你的用户名>/Library/CloudStorage/GoogleDrive-<账号>/我的云端硬盘/MySkills/scripts/sync-mac.sh"
```

### 映射路径一览

| AI 工具 | 全局规则位置 | 通用 Skill 映射目录 |
| :--- | :--- | :--- |
| **Antigravity** | `~/.gemini/AGENTS.md` | `~/.gemini/config/skills/<skill-name>` |
| **Claude Code** | `~/.claude/CLAUDE.md` | `~/.claude/skills/<skill-name>` |
| **Codex** | `~/.codex/AGENTS.md` | `~/.codex/skills/<skill-name>` *(保留 `.system`)* |
