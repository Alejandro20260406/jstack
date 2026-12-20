# jstack · 个人跨 Agent 通用 Skill 总库

> **设计原则（奥卡姆剃刀）**：
> 1. **严格分层，只放跨项目通用能力**——具体项目的专属技能（例如红房子的 `kindle-curator`）留在各自项目的 `.agents/skills/` 里，绝不混进 `jstack`；
> 2. **只留现代模型尚未内化的高杠杆能力**——绝不当“囤了一堆却不知道用哪个”的仓鼠；
> 3. **手动/自动分明**——改变沟通节奏的模式类 Skill 一律设为手动触发（`disable-model-invocation: true`，平时 **0 Token 消耗**）；意图极其唯一的管家类设为自动触发；
> 4. **一处维护，三端秒同步**——同时映射至 **Antigravity**、**Claude Code**、**Codex**（支持 Windows & macOS）。

---

## 一、实时 Skill 使用说明书（速查表）

> 本表由 `skill-librarian` 实时同步维护；不知道用哪个时，对照中间「什么时候用」一眼找到。

| Skill 名称 | 触发方式 | 解决什么痛点 | 什么时候该用它？ | 怎么喊 / 使用示例 |
| :--- | :---: | :--- | :--- | :--- |
| **`grill-me`** | 手动 | 想法模糊时，AI 喜欢瞎猜直接开写 | 只有一个模糊念头，还没想清楚细节和边界时 | `用 grill-me 帮我理清这个想法：我想做一个……` *(Antigravity 可直接 `/grill-me`)* |
| **`in-your-own-words`** | 手动 | 需求明确，但怕 AI 理解歪或动了不该动的地方 | 准备做中等以上改动前，想花 30 秒确认对齐 | `先用 in-your-own-words 复述一遍你的理解和改动方案再改` |
| **`reframe`** | 手动 | 非研发最大盲区：不懂某领域行话，问不出高水准要求 | 跨入不熟悉领域（动效、排版、音视频、架构等）前 | `用 reframe 给我科普做这个功能涉及的专业术语，并用专家语言重写需求` |
| **`product-qa`** | 手动 | AI 默认太顺从，不会像 PM/设计师/质检员那样挑刺 | 做完一个大功能或页面改版、准备收工验收时 | `用 product-qa 从产品、设计和质检视角毒舌审一遍刚改好的页面` |
| **`handoff`** | 手动 | 对话太长变卡，或准备换另一个 Agent 接力干活 | 开新对话，或从 Antigravity 切去 Codex / Claude Code 时 | `用 handoff 生成一份交接单，我要发给 Codex / 新对话接着干` |
| **`skill-librarian`** | **自动** | 防止囤垃圾 & 防止说明书和三端脱节 | 想给 `jstack` 新增、修改、删除任意通用 Skill 时 | 直接随口说：`把刚才这个好做法存进我的 Skill 库，顺手更新说明书` |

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
powershell -ExecutionPolicy Bypass -File "G:\我的云端硬盘\jstack\scripts\sync-win.ps1"
```

### macOS（切到 Mac 后运行一次即可三端对齐）
```bash
bash "/Users/<你的用户名>/Library/CloudStorage/GoogleDrive-<账号>/我的云端硬盘/jstack/scripts/sync-mac.sh"
```

### 映射路径一览

| AI 工具 | 全局规则位置 | 通用 Skill 映射目录 |
| :--- | :--- | :--- |
| **Antigravity** | `~/.gemini/AGENTS.md` | `~/.gemini/config/skills/<skill-name>` |
| **Claude Code** | `~/.claude/CLAUDE.md` | `~/.claude/skills/<skill-name>` |
| **Codex** | `~/.codex/AGENTS.md` | `~/.codex/skills/<skill-name>` *(保留 `.system`)* |
