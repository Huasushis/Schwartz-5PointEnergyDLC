# PD-N12 对角邻域的径向等能三符号

等能竞争者在近对角范围满足 α>0、J(0)>0、J(−1)<0。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.n12Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-N01、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/N12.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.n12` |
| 原论文位置 | [§11 F4 近对角线、附录 A.2 D5](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-n12) |
| 认领 | [#183](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/183) |

参考程序、选定参数及复核命令见[数值预研](../../docs/phase-diagram/数值参考.md)。

## 本地验收

~~~sh
python scripts/verify_task.py PD-N12 --statement
python scripts/verify_task.py PD-N12
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
