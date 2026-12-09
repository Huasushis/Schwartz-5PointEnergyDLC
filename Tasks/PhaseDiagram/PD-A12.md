# PD-A12 紧闭域的双 Gaussian 构造

满足约束唯一极小性、径向负导数和相应切向条件时，任意充分大硬指数配合正权 Gaussian 实现唯一极小。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a12Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A12.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a12` |
| 原论文位置 | [§7 R24a–R24b](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a12) |
| 认领 | [#160](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/160) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A12 --statement
python scripts/verify_task.py PD-A12
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
