# PD-A15 正方锥稳定性上界

若正方锥在闭域内保留完整相对邻域并为极小，则 s≤s_b；达到端点时谱刚性。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a15Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A02、PD-A03、PD-N08 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A15.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a15` |
| 原论文位置 | [§8 E1–E2](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a15) |
| 认领 | [#163](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/163) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A15 --statement
python scripts/verify_task.py PD-A15
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
