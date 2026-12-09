# PD-A03 几何驻点与谱消项

族内全局极小者满足两个深度的驻点；比较 T 及固定乘积给出能量积分不等式与切向积分等式；对角线导数有显式公式，坐标二阶导数严格为正。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a03Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A02 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A03.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a03` |
| 原论文位置 | [§3 R01–R02](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a03) |
| 认领 | [#151](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/151) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A03 --statement
python scripts/verify_task.py PD-A03
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
