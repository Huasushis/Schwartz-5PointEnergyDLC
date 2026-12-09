# PD-N14 原最大深度软势的有限支撑符号

外端点软势的低乘积等能点满足 β>0、ab<0.015，规定 79 个移位系数具有给定正负号。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n14Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N01、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N14.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n14` |
| 原论文位置 | [§12 F9、附录 A.2 D7](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n14) |
| 认领 | [#185](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/185) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N14 --statement
python scripts/verify_task.py PD-N14
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
