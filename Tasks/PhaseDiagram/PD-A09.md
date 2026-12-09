# PD-A09 固定乘积唯一极小与软指数

每个 Gaussian 的每条固定乘积纤维恰有一个有序极小者；不等深软指数唯一、单根且固定 b 时随 a 严格减小。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a09Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A04 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A09.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a09` |
| 原论文位置 | [§5 R12–R13](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a09) |
| 认领 | [#157](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/157) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A09 --statement
python scripts/verify_task.py PD-A09
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
