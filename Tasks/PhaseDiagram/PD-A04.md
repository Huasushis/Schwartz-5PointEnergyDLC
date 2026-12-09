# PD-A04 幂级数与指数多项式的零点

首项正且至多两次变号的幂级数，有已知正双根时只在该处取零；四项异指数和的三个不同实根均为单根并穷尽实根。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a04Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A04.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a04` |
| 原论文位置 | [§3 R04](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a04) |
| 认领 | [#152](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/152) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A04 --statement
python scripts/verify_task.py PD-A04
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
