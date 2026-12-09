# PD-A01 球面分类与有序参数

球面的五点极小性等价于有序两深度域极小性。允许极小形状的有序参数由全等类确定。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a01Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | N01、F-1、M-2 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A01.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a01` |
| 原论文位置 | [§3 R01 的几何归约](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a01) |
| 认领 | [#149](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/149) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A01 --statement
python scripts/verify_task.py PD-A01
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
