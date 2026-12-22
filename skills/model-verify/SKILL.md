---
name: model-verify
description: >-
  大模型“打假 / 测血统”工具（基于开源项目 Ikaleio/dubias 的 lmfpd CLI）：一键自动探测本机原生 Codex 订阅模型或任意第三方中转 API，通过数字指纹比对与可选分词器探针验证背后真实模型。
disable-model-invocation: true
---

# Model Verify（大模型指纹验真 · Dubias）

当用户调用本 Skill 时，使用开源工具 `Ikaleio/dubias`（`lmfpd` CLI）在本地完成模型数字指纹检测，**绝不把用户的任何 API Key 发给第三方网页代理，也绝不擅自修改或破坏用户现有的 `config.toml` 配置**。

## 执行步骤

### 1. 确认检测目标（默认走最省额度参数）
- **测本机 Codex 订阅套餐模型**（用户未提中转 API 时默认此模式）：
  - 默认自动读取 `~/.codex/config.toml` 里当前配置的 `model`（若用户指定了某模型名，则以用户指定为准）；
  - 默认用 **`-e low`**（低推理档位，快且极省额度）跑 **1 轮（3 样本）**；若用户要求更严谨或指定档位（如 `medium` / `high` / `max` / 多轮 `-n 3`），按用户要求传参。
- **测第三方中转站 API**：
  - 向用户确认 3 个参数：`Base URL`、`API Key`、对方宣称的 `Model` 名称，以及协议类型（`responses` / `chatcompletion` / `message` / `gemini`）和是否开启 `--tokenizer` 分词器探针。

### 2. 运行跨平台检测脚本（自动定位最新原生 `codex.exe`）
- **Windows**：
  - 测本机 Codex：
    ```powershell
    powershell -ExecutionPolicy Bypass -File "G:\我的云端硬盘\jstack\skills\model-verify\scripts\run-dubias.ps1" -Mode codex [-Model "<模型名>"] [-Effort low] [-Rounds 1] [-Tokenizer]
    ```
  - 测中转 API：
    ```powershell
    powershell -ExecutionPolicy Bypass -File "G:\我的云端硬盘\jstack\skills\model-verify\scripts\run-dubias.ps1" -Mode api -BaseUrl "<URL>" -ApiKey "<KEY>" -Model "<模型名>" [-Api chatcompletion] [-Tokenizer]
    ```
- **macOS**：
  - 对应运行 `scripts/run-dubias.sh`（自动定位本机 `codex` 可执行文件或走 API 模式）。

### 3. 异常保护原则（铁律）
- 如果本机 `codex.exe` 报 `config.toml` 字段不兼容错误，**严禁擅自修改 `config.toml` 或强行关闭正在运行中的 Codex 桌面版**——立刻把具体报错行号告诉用户，由用户决定是否处理或改用网页手动模式（https://lm.ikale.io）。
- 如果需要测试 Key，**严禁把真实 API Key 原文打印到日志、文档或 Git 提交里**。

### 4. 用大白话汇报检测结果
解析脚本文本/JSON 输出，给用户一份极简清晰的结论卡片：
1. **检测配置**：目标模型、推理档位、有效样本数（如 `3/3`）、指纹库收录模型总数；
2. **指纹匹配 Top 5 排名表**：模型名、得分/相似度、置信度；
3. **分词器探针结果**（若开启 `--tokenizer`）；
4. **客观解读提醒**：
   - Dubias 只能在内置指纹库里排名——若某新款模型尚未入库，排名第一只代表“指纹最接近的已收录型号”，不能仅凭单轮结果一口咬死掺假；需要铁证时建议多跑 2～3 轮或开启 `--tokenizer` 交叉验证。
