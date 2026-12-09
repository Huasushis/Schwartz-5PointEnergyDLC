# PD-A19 五个符号块的积分零点数

五个依次支持于相邻区间的交替 Laplace 积分，有两个其他根和一个已知双根时，已穷尽实根且该双根恰为二重。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a19Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A19.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a19` |
| 原论文位置 | [§3 R04 有符号测度版；§11 F5](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a19) |
| 认领 | [#167](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/167) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A19 --statement
python scripts/verify_task.py PD-A19
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
