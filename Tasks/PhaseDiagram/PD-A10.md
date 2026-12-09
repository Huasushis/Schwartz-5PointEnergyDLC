# PD-A10 连续边界根弧与外侧支撑

四张根弧合成连续边界，指数严格递增，端点连续延拓；边界有非负支撑，外侧有严格支撑。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a10Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A04、PD-A05、PD-A06、PD-A07、PD-A09、PD-N04、PD-N05、PD-N06、PD-N07 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A10.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a10` |
| 原论文位置 | [§6 R15–R18](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a10) |
| 认领 | [#158](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/158) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A10 --statement
python scripts/verify_task.py PD-A10
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
