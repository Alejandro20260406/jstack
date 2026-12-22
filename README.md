# jstack · 个人跨 Agent 通用 Skill 总库

> **设计原则（奥卡姆剃刀）**：
> 1. **严格分层，只放跨项目通用能力**——具体项目的专属技能（例如红房子的 `kindle-curator`）留在各自项目的 `.agents/skills/` 里，绝不混进 `jstack`；
> 2. **只留现代模型尚未内化的高杠杆能力**——覆盖从**商业构思 → 架构设计 → 需求对齐 → 体验验收 → 上线排雷 → 跨工具交接**的完整创业级个人闭环；
> 3. **手动/自动分明**——改变沟通节奏的模式类 Skill 一律设为手动触发（`disable-model-invocation: true`，平时 **0 Token 消耗**）；意图极其唯一的管家类设为自动触发；
> 4. **一处维护，三端秒同步**——同时映射至 **Antigravity**、**Claude Code**、**Codex**（支持 Windows & macOS）。

---

## 一、实时 Skill 使用说明书（按产品全生命周期排序）

> 本表由 `skill-librarian` 实时同步维护；不知道用哪个时，对照中间「什么时候用」一眼找到。

| 阶段 | Skill 名称 | 触发方式 | 解决什么痛点 | 什么时候该用它？ | 怎么喊 / 使用示例 |
| :--- | :--- | :---: | :--- | :--- | :--- |
| **立项/战略** | **`ceo-review`** | 手动 | 模型默认太顺从，不会拷问真伪需求与变现 | 新想法立项或做大版本前，验证商业化与 MVP 边界 | `用 ceo-review 从创始人视角拷问一下我这个产品想法` |
| **需求/概念** | **`reframe`** | 手动 | 跨领域盲区：不懂行话，问不出高水准要求 | 进入不熟悉的专业领域（动效/排版/音视频/安全等）前 | `用 reframe 科普这个领域的核心术语，并用专家语言重写需求` |
| **需求/对齐** | **`grill-me`** | 手动 | 想法模糊时，AI 喜欢瞎猜直接写代码 | 只有一个模糊念头，还没想清楚细节和边界时 | `用 grill-me 帮我理清这个想法：我想做一个……` *(Antigravity 可 `/grill-me`)* |
| **技术/蓝图** | **`eng-plan`** | 手动 | 对外产品没想好表结构、鉴权和成本，写到一半返工 | 做带后端/数据库/登录/付费的真实产品开工前 | `用 eng-plan 给我出一份最简稳妥的技术架构、数据表和成本蓝图` |
| **开工/确认** | **`in-your-own-words`** | 手动 | 需求明确，但怕 AI 理解歪或误改无关模块 | 做中等以上改动前，花 30 秒复述确认边界 | `先用 in-your-own-words 复述一遍你的理解和改动方案再改` |
| **体验/验收** | **`product-qa`** | 手动 | AI 站程序员视角，看不出按钮重复、UI 跳动和体验别扭 | 做完一个功能或页面改版、准备验收时 | `用 product-qa 从产品、设计和质检视角毒舌审一遍刚改好的页面` |
| **上线/安全** | **`ship-review`** | 手动 | 非研发盲区：越权、注入、密钥泄露、接口被刷爆账单 | 产品准备发布公网或接入真实用户/支付前 | `用 ship-review 对整个项目做一次上线前安全与并发排雷` |
| **模型/验真** | **`model-verify`** | 手动 | 怀疑中转 API 掺假或想验证本地 Codex 订阅模型血统 | 想一键跑 Dubias（`lmfpd`）数字指纹检测时 | `用 model-verify 测一下我本地 Codex 套餐的模型` / `测一下这个中转 API` |
| **协作/切换** | **`handoff`** | 手动 | 对话太长变卡，或准备换另一个 Agent 接力干活 | 开新对话，或从 Antigravity 切去 Codex / Claude Code 时 | `用 handoff 生成一份交接单，我要发给 Codex / 新对话接着干` |
| **复盘/防呆** | **`zijiu`（自纠）** | 手动 | 找到最早能避免错误的环节，提炼其他任务也能用的经验，避免堆积多余规则 | 纠正了可能复发的错误，想判断哪些改进值得长期保留时 | `用自纠复盘，假如从头再来，最早在哪一步能发现问题？`（Codex 可用 `$zijiu`，Claude Code 可用 `/zijiu`） |
| **总库/管家** | **`skill-librarian`** | **自动** | 防止囤垃圾 & 防止说明书和三端脱节 | 想给 `jstack` 新增、修改、删除任意通用 Skill 时 | 直接随口说：`把刚才这个好做法存进我的 Skill 库，顺手更新说明书` |

---

## 二、极简全局规则（`global-rules/AGENTS.md`）

三端共用[全局规则](global-rules/AGENTS.md)。涉及个人 Skill 仓库增删改时，必须调用 `skill-librarian`。

1. **Git 版本控制** 新代码项目先初始化 Git 并配置忽略项，验证后原子提交，里程碑适时打标签。
2. **项目文档同步** 同一轮更新 `DEVELOPMENT.md`，记录关键决策及其原因。
3. **回归保障** 为核心功能保留自动化测试，优先给容易复发的问题补测试。
4. **环境可复现** 维护依赖版本、配置示例和安装、启动、验证方式。
5. **最小改动、实证交付与数据保护** 按范围修改，实测后交付，保护密钥、真实数据与配置，如实说明验证局限。

第 2～4 条适用于预计长期复用、继续维护或交接开发的项目。独立的一次性任务可省略这三项，转为长期使用时再补齐。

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
