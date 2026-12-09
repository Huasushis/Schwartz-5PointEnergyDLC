# PD-A08 最大浅层深度与乘积界

全局极小参数满足 a≤s*、ab<0.033，a=s* 迫使临界正方锥和单指数谱；真正不等深者还满足 a<s†。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Domain.a08Spec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Domain.lean) |
| 直接数学依赖 | PD-A02、PD-A03、PD-A05、PD-A07、PD-N02 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/Domain/A08.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.Domain.a08` |
| 原论文位置 | [§4 R07–R11](../../docs/phase-diagram/papers/可行域边界论文_重写与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/可行域形式化指南.md#pd-a08) |
| 认领 | [#156](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues/156) |

## 本地验收

~~~sh
python scripts/verify_task.py PD-A08 --statement
python scripts/verify_task.py PD-A08
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
