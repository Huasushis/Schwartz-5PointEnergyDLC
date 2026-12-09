# PD-A23 固定外端点的面积下确界

固定原正方锥深度上限时，所有允许删除面积严格大于基准面积；薄带删除逼近基准面积，所列下确界不取到。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a23Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A13、PD-A14、PD-A16、PD-A17、PD-A21、PD-A22、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A23.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a23` |
| 原论文位置 | [§1.4 与 §12 F11](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a23) |
| 认领 | [#171](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/171) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A23 --statement
python scripts/verify_task.py PD-A23
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
