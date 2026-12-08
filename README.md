# 五点完全单调势众包项目

本项目用 Lean 证明单位球面上五个互异点的能量极小构型分类。对通常的反幂排斥势，以及在整个正半轴上完全单调且非常数的势，所有极小构型都由一个只含两个参数的几何族给出。把完全单调性的假设放宽到球面上实际出现的距离范围，分类还涵盖常数势和低次多项式势。

## 球面五点能量问题

在单位球面上放置五个点 $x_0,\ldots,x_4$。用直线连接两个点，所得线段的长度 $r_{ij}=\lVert x_i-x_j\rVert$ 称为弦长。给定一个以平方弦长为输入的势函数 $V$，把十个点对的势能相加。

```math
E_V(x_0,\ldots,x_4)=\sum_{0\le i\lt j\le4}V(r_{ij}^2).
```

例如取 $V(u)=u^{-1/2}$，每对点的能量就是 $1/r_{ij}$，这给出五点的 Thomson 问题。完全单调要求 $V$ 及其各阶导数交替满足符号条件，即 $(-1)^n V^{(n)}(u)\ge 0$。特别地，缩短弦长会使点对能量上升或保持原值。球面上平方弦长的实际范围是 $(0,4]$。有限区间定理在区间内部使用上述导数条件，并要求 $V$ 在 $4$ 处连续。旋转、反射或重新编号得到的点集视为同一构型。

### 正交两深度族

把一个点放在北极。另外四点分为两对。每对点位于同一水平圆的一条直径两端。两条直径在水平面上的方向互相垂直。参数 $a,b$ 是这两对点从赤道向南沿球轴量出的深度，取 $0\le a\le b\le 1/2$，所得构型记为 $D(a,b)$。

| 极小构型的形状 | 对应深度 | 几何描述 |
| --- | --- | --- |
| 正三角双锥 | $a=0,\ b=1/2$ | 两个相对的顶点和与其轴垂直的等边三角形 |
| 正四棱锥 | $0\lt a=b\lt 1/2$ | 四个底点处于同一高度，组成正方形 |
| 两深度不同的构型 | $0\lt a\lt b\lt 1/2$ | 四个底点分布在两个高度，每个高度有一对点 |

在这个族内，五点的总能量只依赖 $a,b$。因此给定势以后，只需在一个闭三角形参数域上最小化二元函数。公开进度页首页可拖动两个参数查看构型。 [交互构型](https://phat-137.github.io/Schwartz-5PointEnergyDLC/) · [数学定义与族内能量公式](docs/五点完全单调势_数学论文_修订版.md)

## 三个 Lean 主定理

### M-1 有限区间上的全局分类

对在平方弦长区间 $(0,4]$ 上完全单调的势，令 $t$ 为两个单位向量的内积。由 $r^2=2-2t$，定理证明 $V(2-2t)$ 可展开为关于 $1+t$ 的非负系数幂级数。用 $c_n$ 表示第 $n$ 阶系数，全部全局极小构型按下表分类。

| 势的类型 | 判据 | 所有全局极小构型 |
| --- | --- | --- |
| 常数势 | 一阶及以上系数均为零 | 任意五个互异点 |
| 非常数一次势 | $c_1>0$，二阶及以上系数均为零 | 五点的质心恰在球心 |
| 二至六阶的非仿射多项式势 | 七阶及以上系数均为零，二至六阶至少一个系数为正 | 正三角双锥及其全等构型 |
| 含高阶项的势 | 七阶及以上至少一个系数为正 | 在 $D(a,b)$ 中取到最低能量的全部构型及其全等构型 |

[Lean 证明 `m1`](FivePointMonotone/Solutions/Main/M1.lean)

### M-2 正半轴上的完全单调势

如果 $V$ 在整个正半轴上完全单调且非常数，其展开的各正阶系数都严格为正。因此这类势总落入 M-1 的最后一类。全局最低能量可在两深度族中取得，**所有**全局极小构型也都由其中的最优深度对给出。库仑势、正指数 Riesz 势及正权反幂混合势都属于这一情形。不同势可以给出不同的最优深度。 [Lean 证明 `m2`](FivePointMonotone/Solutions/Main/M2.lean)

### M-3 高阶势的两深度归约

只要已经给出非负系数的展开，且七阶或以上有一个严格正的系数，就能使用这个归约定理。族内最优深度对一定存在，相应形状是三角双锥、正四棱锥或两深度不同的构型。一个构型全局极小当且仅当它与某个族内极小构型全等。证明先处理有对称性的构型，再对其余可能的极小构型比较十个内积的相对次序，允许内积相等。通过初筛的 15850 个候选次序由 Lean 核验的整数证书逐一排除。这个归约是 M-1 的高阶分支和 M-2 共用的结论。 [Lean 证明 `m3`](FivePointMonotone/Solutions/Main/M3.lean) · [弦序全覆盖证明](FivePointMonotone/Solutions/Orders/B06.lean)

论文定理 1 专门处理反幂势的相变。正指数势 $r^{-s}$ 有唯一临界值 $s_*\approx15.048$。低于临界值时，唯一极小形状是正三角双锥。高于临界值时，唯一极小形状是随指数变化的正四棱锥。临界点两者并列。论文也处理 $-2\lt s\lt 0$ 的有符号 Riesz 势和对数势，两者的极小形状都是正三角双锥。论文定理 2 在具有非恒等正交对称性的构型中求极小值，得到两深度归约。论文定理 3 给出有限区间上的全局分类，对应 M-1。 [修订版数学论文](docs/五点完全单调势_数学论文_修订版.md) · [正指数相变的 Lean 任务](Tasks/Riesz/RZ-8.md) · [三个主声明与验收记录](docs/结项说明.md)

## 文献背景

- **Thomson 问题与早期相变实验。** 经典问题是在球面上排布电荷，使库仑能量最小。Melnyk、Knop 和 Smith 于 1977 年用数值实验研究反幂势，观察到指数增大时，五点的最优形状从三角双锥变为正四棱锥。 [Melnyk、Knop 和 Smith，1977](https://doi.org/10.1139/v77-246)
- **若干特殊势的严格证明。** Dragnev、Legg 和 Townsend 证明正三角双锥是五点对数能量的唯一极小构型。Tumanov 分析了五点双二次势。Schwartz 用计算机辅助证明解决了五点在 $r^{-1}$ 和 $r^{-2}$ 两种势下的极小化，再对 Riesz 势给出相变证明。第一个众包工程形式化 Schwartz 分布式证明中给出的指数区间。 [对数势](https://msp.org/pjm/2002/207-2/pjm-v207-n2-p04-s.pdf) · [双二次势](https://arxiv.org/abs/1208.5044) · [五电子问题](https://arxiv.org/abs/1001.3702) · [Riesz 相变专著](https://arxiv.org/abs/1610.03303) · [Schwartz 的分布式证明](https://arxiv.org/abs/2301.05090v4) · [原众包工程](https://github.com/Phat-137/Schwartz-5PointEnergy)
- **从反幂势到一般完全单调势。** Cohn 和 Kumar 建立了球面点集普适最优性的理论，研究一个点集在整类完全单调势下同时取到最小值的条件。对球面五点，Ballinger 等人的实验和 Cohn 的猜想 3.1 提出了三角双锥与正四棱锥这两类候选。Qiwei Zhang 的 2026 年预印本给出一种反幂混合势，其中不同深度的构型能量低于这两类。本项目的全局归约将第三类形状也纳入统一分类。 [Cohn 与 Kumar](https://arxiv.org/abs/math/0607446) · [Ballinger 等人的实验](https://arxiv.org/abs/math/0611451) · [Cohn 的猜想 3.1](https://arxiv.org/abs/1003.3053) · [Zhang 的预印本](https://hexagonmath.org/2612.00111v1)

## 项目入口

- [结项说明](docs/结项说明.md)
- [修订版数学论文](docs/五点完全单调势_数学论文_修订版.md)
- [自包含形式化说明](docs/自包含形式化说明.md)与[证明节对应表](docs/证明节与任务对应.md)
- [独立重放验证](#独立重放验证)
- [任务清单与任务卡](TASKS.md)
- [GitHub 任务记录](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/issues?q=is%3Aissue+label%3A%E4%BC%97%E5%8C%85%E4%BB%BB%E5%8A%A1)
- [原 50 项工作量复核与拆分依据](docs/任务工作量复核.md)
- [认领、模型登记和验收](CONTRIBUTING.md)
- [本地进度页](site/index.html)
- [公开进度页](https://phat-137.github.io/Schwartz-5PointEnergyDLC/)
- [数值实现与复核](reference/numerics/README.md)
- [F-1 本地认领验收](F-1本地认领验收.md)
- [弦序基准与分包依据](本地弦序重放与分包.md)

每张任务卡提供命题的真实 Lean 文件、目标声明、直接依赖、数学输入输出、形式化指南和验收命令。Riesz 临界区间保持 RZ-6 一个任务。既有整数见证和 Riesz 包围均可本地复用。

## 认领与实现

**本轮众包认领已经结束，63 项任务均已验收。** 原任务卡、Issue、认领记录和 PR 供查阅。[任务记录](TASKS.md) · [原认领与验收流程](CONTRIBUTING.md)

## 独立重放验证

安装 Git、Python 3.9 或更新版本与 Lean 的 Elan 工具链管理器。在一个新目录克隆仓库并检出固定的证明版本。仓库的 `lean-toolchain` 指定 Lean 4.36.0，`lake-manifest.json` 锁定 Mathlib 和其他依赖。若系统的 Python 命令为 `python3`，请相应替换下列命令中的 `python`。

~~~sh
git clone https://github.com/Phat-137/Schwartz-5PointEnergyDLC.git
cd Schwartz-5PointEnergyDLC
git checkout --detach b16602067b54889d656004d305b8718b846ad15f
lean --version
lake exe cache get
python scripts/verify_task.py --input-integrity
python scripts/verify_task.py M-3 --closed
python scripts/verify_task.py M-1 --closed
python scripts/verify_task.py M-2 --closed
~~~

`--input-integrity` 核对候选表和 14 包证书的原始字节。随后，`--closed` 从 Lean 源码构建各定理及其依赖，核对声明的完整类型，并检查传递公理。验收脚本允许 Lean 的三项标准公理 `propext`、`Classical.choice` 和 `Quot.sound`。首次编译 M‑3 会连同 B02、B06 的证书证明一起构建，耗时取决于机器和缓存。三条命令在同一检出目录依次运行，可以复用已编译的依赖。 [验收脚本](scripts/verify_task.py) · [Lean 验收命令](FivePointMonotone/Verification/TaskAudit.lean)

复核时，在独立检出目录按上述顺序执行，并记录实际提交 SHA、Lean 版本、每条命令的退出状态和日志。要求三条定理命令均退出成功，且分别输出 `Verified task type and transitive axioms for …`，声明名应为 `FivePointMonotone.Solutions.Main.m3`、`FivePointMonotone.Solutions.Main.m1` 和 `FivePointMonotone.Solutions.Main.m2`。有步骤失败时，报告首个失败的命令及完整错误信息。

[结项说明](docs/结项说明.md)列出三个声明的完整类型、数学结论和已有的 GitHub Actions 验收链接。

## 项目归属

本项目是[超理论坛](https://chaoli.club/) **Lean Learning Meow 大语言模型众包形式化企划**的一部分。

<p>
  <img src="docs/assets/lean-learning-meow.png" alt="Lean Learning Meow" width="165">
  <a href="https://chaoli.club/"><img src="docs/assets/chaoli.png" alt="超理论坛" width="235"></a>
</p>
