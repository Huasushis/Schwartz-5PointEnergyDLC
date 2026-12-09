# PD-N03 对角临界根与有限偏导正性

所列有理矩形有唯一对角临界根；有限系数和偏导在规定范围满足严格符号。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n03Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N03.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n03` |
| 原论文位置 | [§4 R10–R11、附录 A.1 C2](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n03) |
| 认领 | [#174](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/174) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N03 --statement
python scripts/verify_task.py PD-N03
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
