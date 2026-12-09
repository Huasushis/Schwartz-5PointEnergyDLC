# PD-A18 谱紧性与极限比较

受约束非对角极小者趋于正方锥时，存在归一化概率谱，满足径向、切向及能量三条积分不等式。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a18Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A02 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A18.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a18` |
| 原论文位置 | [§10 F1–F2](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a18) |
| 认领 | [#166](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/166) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A18 --statement
python scripts/verify_task.py PD-A18
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
