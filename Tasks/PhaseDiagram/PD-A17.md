# PD-A17 闭域内部正方锥及非对角逼近

删除给定软势低乘积次水平集、保留较小深度完整邻域时，所有较小正方锥均可实现，且为约束非对角实现域的闭包点。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a17Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A09、PD-A12、PD-A14、PD-A16、PD-A15 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A17.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a17` |
| 原论文位置 | [§9 U1–U2](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a17) |
| 认领 | [#165](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/165) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A17 --statement
python scripts/verify_task.py PD-A17
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
