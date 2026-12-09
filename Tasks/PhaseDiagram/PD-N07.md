# PD-N07 三角双锥端的边界根弧

0.35 到 1/2 的根弧在三角双锥端参数趋于 0，指数有有限端值；全阶符号与外侧接续成立。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n07Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N03 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N07.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n07` |
| 原论文位置 | [§6 R15–R17、附录 A.1 C6](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n07) |
| 认领 | [#178](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/178) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N07 --statement
python scripts/verify_task.py PD-N07
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
