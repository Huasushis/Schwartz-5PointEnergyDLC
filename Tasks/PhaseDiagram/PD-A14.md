# PD-A14 精确可实现域

给出恰好可实现的有序参数、两临界根、边界曲线和端点、实现势刚性及对角线上闭包外线段。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a14Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A01、PD-A08、PD-A09、PD-A10、PD-A11、PD-A13、PD-N01、PD-N03 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A14.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a14` |
| 原论文位置 | [§1.2 与 §7 R27](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a14) |
| 认领 | [#162](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/162) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A14 --statement
python scripts/verify_task.py PD-A14
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
