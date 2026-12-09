# PD-N08 稳定临界根与支撑符号

所列有理矩形包含唯一稳定临界根；归一化根曲线、二阶凸性与大深度尾界的有限标量不等式成立。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n08Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N08.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n08` |
| 原论文位置 | [§8 E1–E2、附录 A.2 D1](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n08) |
| 认领 | [#179](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/179) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N08 --statement
python scripts/verify_task.py PD-N08
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
