# NA 多相后续主定理组装

由 DLC 已实现的半轴分类和各明确数学接口，得到固定势的非空有限性、任意有限相共存、目标深度联合实现及局部余维。

| 项目 | 登记内容 |
| --- | --- |
| 固定命题 | [FivePointMonotone.PhaseDiagram.Phases.assembleSpec](../../FivePointMonotone/TaskStatements/PhaseDiagram/Phases.lean) |
| 直接数学依赖 | N01、N02、N03、N04、N05、N06、N07、N08、N09、N10、N11、N12、N13T、N13、N14、M-2 |
| 交付文件 | `FivePointMonotone/Solutions/PhaseDiagram/N/NA.lean` |
| 交付声明 | `FivePointMonotone.Solutions.PhaseDiagram.N.na` |
| 原论文位置 | [定理 A、推论 B/C](../../docs/phase-diagram/papers/N相论文_统一尺度简化与Lean拆解.md) |
| 实现步骤 | [本任务形式化指南](../../docs/phase-diagram/N相形式化指南.md#na) |
| 认领 | 本地验收通过 |

## 本地验收

~~~sh
python scripts/verify_task.py NA --statement
python scripts/verify_task.py NA
~~~

题面命令检查固定命题。交付命令检查登记声明的完整类型和传递公理。数学依赖以题面参数接入，各任务可直接提交自己的验收结果。
