# PD-A05 低阶矩与混合谱的系数约束

一至六阶移位矩不低于 T；谱的七、八阶系数受六、八、九阶系数的明确不等式控制。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a05Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A02 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A05.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a05` |
| 原论文位置 | [§3 R03](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a05) |
| 认领 | [#153](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/153) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A05 --statement
python scripts/verify_task.py PD-A05
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
