# PD-A21 两个必要删除集

保留到 s_b 的闭域必须删除 H_*，保留到 s* 的闭域必须删除 H_{s*}。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a21Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A03、PD-A04、PD-A09、PD-A18、PD-A19、PD-A20、PD-N11、PD-N12、PD-N13、PD-N14 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A21.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a21` |
| 原论文位置 | [§11 F3–F8 的必要性；§12 F9–F10](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a21) |
| 认领 | [#169](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/169) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A21 --statement
python scripts/verify_task.py PD-A21
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
