# PD-A20 次水平集的等能比较传递

坐标严格凸、轴严格递减时，Gaussian 等能点的比较推出严格次水平集内的严格比较。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a20Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A20.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a20` |
| 原论文位置 | [§11 F0](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a20) |
| 认领 | [#168](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/168) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A20 --statement
python scripts/verify_task.py PD-A20
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
