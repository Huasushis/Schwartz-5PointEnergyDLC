# PD-A11 乘积约束内的唯一全局极小

内部参数在其软指数下是 ab≤目标乘积的唯一极小点，径向导数严格负；边界根能量可被另一参数严格降低。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a11Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A09、PD-A10 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A11.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a11` |
| 原论文位置 | [§7 R20–R23](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a11) |
| 认领 | [#159](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/159) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A11 --statement
python scripts/verify_task.py PD-A11
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
