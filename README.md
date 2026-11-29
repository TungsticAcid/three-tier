# three-tier — 三层分工（DeepSeek Harness Skill）

把「谁判断、谁执行、谁验收」分开：

```
负责人（当前会话）  →  组长（子 agent）  →  组员（孙 agent）
判断 / 派活 / 验收      拆解 / 把关          执行单一任务
```

负责人不碰项目正文：现状靠「侦察包」，验收靠回执证据 + 另派复核。逐层只回**四行回执**（结论/改动/验证/未决），正文落盘。

## 适用

- 目标含 2 个以上可独立验收的产物
- 有依赖链需要人盯，或几个方向可并行
- 预计单会话上下文会超长

不适用：一次问答、单文件小改、20 分钟内能收尾的活——**不要启用三层**，普通会话直接做。

## 安装

复制到用户级技能目录（二选一）：

```powershell
# Windows
Copy-Item -Recurse . "$env:USERPROFILE\.dsh\skills\three-tier"
# 或仓库级
# <repo>/.agents/skills/three-tier/
```

然后在会话里加载：`/three-tier` 或让 agent 调用 `skill` 工具。

前置条件：

- DSH 子智能体递归深度 ≥ 2（设置 → 插件 → 子智能体）；
- 并发上限按「容量核算」配（公式见 `references/planning.md`）。

## 结构

| 文件 | 内容 |
|---|---|
| `SKILL.md` | 入口：何时用、四步流程、四文件契约、硬护栏 |
| `references/planning.md` | 容量核算、委派闸门、全员就绪、任务板 |
| `references/protocol.md` | 任务单八项、回执、两层验收、复议、对外决策 |
| `references/roles.md` | 三层边界、复核者守则、五种模式 |
| `references/memory.md` | 四契约文件、三层记忆、体积预算 |
| `references/templates.md` | PROJECT / DECISIONS / ARTIFACTS / handoff 骨架 |
| `references/notify.md` | 跨会话通知：先落盘再通知 |
| `references/deploy-models.md` | （模板）模型档位、账号池、回退链 |

## 两个要点

1. **接口先定稿**：schema/字段表/API 必须先完成并被消费方确认，再开下游——否则下游建好又得重建。
2. **先落盘再通知**：跨会话叫醒前，先把要读的文件写完并确认非空，通知正文只给路径。

## 关于 deploy-models.md

仓库里发布的是模板 `references/deploy-models.example.md`（`<...>` 占位符），**不含任何内部端点或账号**。

部署时复制一份成 `references/deploy-models.md` 并填入你环境真实的 provider 与模型 id；该文件已在 `.gitignore` 里，不会被提交回本仓库。

## License

MIT，见 [LICENSE](LICENSE)。

