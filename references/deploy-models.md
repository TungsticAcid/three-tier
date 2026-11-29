# 部署配置：模型档位（模板）

> Load this when: 给组长/组员指定模型，或额度/鉴权失败要切换 provider 时。

本文件是**部署相关**的配置模板：把 `<...>` 换成你所在环境真实的 provider 与模型 id。换机器、换 provider、换账号时只改这一份；`protocol.md` 的第 8 项只保留通用规则。

## 四档

| 档位 | provider / model | 用途 |
|---|---|---|
| **复核（最强）** | `<strong-provider> / <strong-model>`，需要时调高 `reasoning_effort` | 独立复核、终稿检查 |
| **主力** | 账号池：`<pool-1>` → `<pool-2>` → `<pool-3>`，同一端点、同一模型 `<main-model>` | 不涉图像的组长/组员默认档 |
| **替代** | `<fallback-provider> / <fallback-model>` | 池全部不可用时 |
| **最低** | `<cheap-provider> / <cheap-model>` | 机械活（批量改名、格式转换） |
| **长会话/复杂规划** | `<planning-provider> / <planning-model>` | 默认不用，很贵 |

图像任务：上表若都是文本模型，必须另配视觉路由，不要硬塞图片。

## 选号与回退

- **固定顺序**：按池内顺序试，不做随机。
- **成功记忆**：某账号成功一次后，本会话后续默认用它（优先最近成功）；新会话重置。
- **触发切换**：`budget_exceeded` / 429 / 401 / 403 属确定性额度或鉴权问题，**直接切下一个，不原地重试**。
- **回退链**：池 → 替代 → 最强。每次回退在回执注明「模型档位已回退：A → B（错误类型）」。
- **不做每任务探针**：探针本身是一次调用，包多就是几十次；且探针成功不代表本次请求成功。默认无探针；只有用户明确要求「额度可见」时，才在**开工时一次**探针，且用独立 provider 发，不依赖被检账号。

## 生效条件

- 新增 provider / `allowedModels`：**重启 DSH + 新会话**才生效（旧会话会报 `not allowed for this Session`）。
- 只改 skill 文本：**新会话**生效；当前会话已加载的指令不会热更。
- link 安装的插件改动：`plugin_manager` 先 disable 再 enable，或重启 DSH。

## 权责

- 负责人**只读** `subagent-model-selection-settings.allowedModels` 与 provider 列表（用于选型），**不修改** profile 配置。
- profile 改动由用户或维护会话执行；影响所有项目，改错会导致宿主启动失败。
- 需要改时走提案：写在项目的 `deliverables/` 下并通知维护会话，由维护者落盘。
