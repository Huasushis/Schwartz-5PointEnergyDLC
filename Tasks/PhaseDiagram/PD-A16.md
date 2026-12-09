# PD-A16 删除区域严格嵌套

s 增大时，较小深度非正能量差的低乘积点进入较大深度的严格次水平集；集合面积严格增加。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a16Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A03、PD-A15、PD-N09、PD-N10 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A16.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a16` |
| 原论文位置 | [§8 N1–N5](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a16) |
| 认领 | [#164](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/164) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A16 --statement
python scripts/verify_task.py PD-A16
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
