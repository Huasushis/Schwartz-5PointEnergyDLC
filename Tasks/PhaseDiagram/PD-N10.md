# PD-N10 余域的嵌套导数

邻域以外所有可行候选中，非正能量差同样蕴含严格负深度导数。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n10Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N03、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N10.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n10` |
| 原论文位置 | [§8 N4、附录 A.2 D3](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n10) |
| 认领 | [#181](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/181) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N10 --statement
python scripts/verify_task.py PD-N10
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
