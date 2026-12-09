# PD-N16 外端点删除面积有理包围

外端点软势删除集的 Lebesgue 面积位于给定有理区间。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n16Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N01、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N16.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n16` |
| 原论文位置 | [§1.4、附录 A.3 D8 original](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n16) |
| 认领 | [#187](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/187) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N16 --statement
python scripts/verify_task.py PD-N16
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
