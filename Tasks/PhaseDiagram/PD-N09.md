# PD-N09 对角邻域的嵌套导数

低乘积近对角点的非正能量差蕴含保持构型固定时的深度导数严格负。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n09Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N03、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N09.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n09` |
| 原论文位置 | [§8 N2–N3、附录 A.2 D2](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n09) |
| 认领 | [#180](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/180) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N09 --statement
python scripts/verify_task.py PD-N09
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
