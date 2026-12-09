# PD-A02 完全单调势的 Gaussian 谱

正半轴上的每个非恒定完全单调平方距离势都有非负 Gaussian 谱，正指数质量非零，所有指数矩在内积 t<1 处可积。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a02Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A02.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a02` |
| 原论文位置 | [§3 R01 的积分表示](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a02) |
| 认领 | [#150](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/150) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A02 --statement
python scripts/verify_task.py PD-A02
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
