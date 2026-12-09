# PD-A06 移位矩差商与展开

移位指数展开的系数由 dₙ、Kₙ 和 Dₙ 给出，差商在对角线连续延拓。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a06Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A06.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a06` |
| 原论文位置 | [§3 R14](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a06) |
| 认领 | [#154](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/154) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A06 --statement
python scripts/verify_task.py PD-A06
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
