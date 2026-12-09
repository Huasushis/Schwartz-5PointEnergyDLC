# PD-N02 薄域上的十二个矩不等式

给定直线段和固定乘积双曲线上十二个严格矩不等式均成立。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n02Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | 公共定义与锁定的 Mathlib |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N02.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n02` |
| 原论文位置 | [§4 R07、R09、附录 A.1 C1](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n02) |
| 认领 | [#173](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/173) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N02 --statement
python scripts/verify_task.py PD-N02
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
