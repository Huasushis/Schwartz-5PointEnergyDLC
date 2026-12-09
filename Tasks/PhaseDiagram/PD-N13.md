# PD-N13 余域的径向等能三符号

等能竞争者在相邻范围之外满足同样的三个严格符号。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n13Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N01、PD-N08 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N13.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n13` |
| 原论文位置 | [§11 F4 余域、附录 A.2 D6](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n13) |
| 认领 | [#184](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/184) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N13 --statement
python scripts/verify_task.py PD-N13
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
