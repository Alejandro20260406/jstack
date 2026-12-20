---
name: handoff
description: >-
  跨对话或跨 Agent（Antigravity / Codex / Claude Code）无缝交接：把当前工作进度、改动文件、已踩坑点和下一步精确指令浓缩成一份可直接复制粘贴的交接单。
disable-model-invocation: true
---

# Handoff（跨对话 / 跨工具无缝交接单）

当对话太长准备开新窗口，或准备从当前 Agent 切换到另一个 Agent（Antigravity ↔ Codex ↔ Claude Code）继续干活时使用。

## 生成原则

- **零废话、高信息密度**：控制在 30～50 行以内，新 Agent 读完 10 秒即可接手，不需要重翻旧聊天。
- **不重复已落盘的文档**：如果项目已有 `DEVELOPMENT.md` 或 `Git` 历史，只指出路径和最新 Tag/Commit，不把全文再抄一遍。

## 固定输出模板（输出为一个可直接复制的 Markdown 代码块）

```markdown
# 任务交接单

## 1. 当前目标与背景
- 工作区路径：<绝对路径>
- 正在做的事：<1~2 句话>
- 必读参考文档：<如 AGENTS.md / DEVELOPMENT.md，及最新 Git Commit/Tag>

## 2. 已完成并验证的部分
- <已完成事项 + 关键文件路径>

## 3. 当前卡点 / 尚未完成的部分
- <精确到具体现象、报错信息或待修改文件>

## 4. 关键约束与已踩的坑（严禁重复踩）
- <绝对不能碰的模块 / 特殊环境限制 / 用户明确否决过的方案>

## 5. 下一棒立刻执行的第一步
- <清晰、可执行的具体下一步指令>
```
