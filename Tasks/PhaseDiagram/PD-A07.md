# PD-A07 临界支撑与不等深矩形排除

正方锥和对角临界支撑在正轴非负，等号各只在临界指数；浅层深度矩形内的非对角点满足严格支撑。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a07Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A04、PD-A06、PD-N01、PD-N03 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A07.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a07` |
| 原论文位置 | [§4 R06、R10–R11](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a07) |
| 认领 | [#155](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/155) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A07 --statement
python scripts/verify_task.py PD-A07
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
