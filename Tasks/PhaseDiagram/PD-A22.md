# PD-A22 自然删除的集合最小性

自然删除保留全对角线，正方锥实现区间恰为 (0,s_b]；它在允许类别中为集合最小删除，面积最小值取到。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a22Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A03、PD-A09、PD-A13、PD-A14、PD-A15、PD-A17、PD-A21、PD-N08 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A22.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a22` |
| 原论文位置 | [§1.3、§9 N6、§11 F8](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a22) |
| 认领 | [#170](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/170) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A22 --statement
python scripts/verify_task.py PD-A22
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
