# PD-A13 单 Gaussian 相变与内部实现

单势在临界指数前后分别唯一实现 T 与正方锥，端点二者共存；内部非对角点由两个正权 Gaussian 唯一实现，全部外侧和边界点排除。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a13Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A01、PD-A02、PD-A03、PD-A08、PD-A09、PD-A10、PD-A11、PD-A12、PD-N01 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A13.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a13` |
| 原论文位置 | [§6 R19 与 §7 R24、R26](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a13) |
| 认领 | [#161](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/161) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A13 --statement
python scripts/verify_task.py PD-A13
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
