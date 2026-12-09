# 五点完全单调势的有限相共存形式化指南

设五个互异点位于单位球面，平方弦长势 $V$ 在正半轴完全单调且非恒定，令内积势 $f(t)=V(2-2t)$。本后续给出固定势的非空有限性、任意有限相的精确共存、目标深度的联合实现，以及共存权重附近的相对能量解析坐标。

`FivePointMonotone.PhaseDiagram.Phases.MainResult` 固定四项结论。正式出口将已有 DLC 定理和各任务定理代入 `assembleSpec`。原分类命题为 `FivePointMonotone.Main.PositiveHalfLineClassification`，闭合证明为 `FivePointMonotone.Solutions.Main.m2`。对任意 `Foundation.PositiveHalfline V`，旧定理给出 `Main.HighClassification (pullbackPotential V)`，即两深度极小参数存在、极小参数满足 `BoundaryShapes`，以及任意 `Valid` 构型全局极小当且仅当它与一个极小深度构型全等。 [DLC 已实现的 M-2](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/1768f358abda9f80e2e53729275e7fa3d5044e60/FivePointMonotone/Solutions/Main/M2.lean)

## 公共表示与验收

- `DepthPair` 为 $\mathbb R^2$。复用 `Foundation.depthEnergy`、`FivePointMonotone.DepthDomain` 及 `depthConfig`。`MinimizesOn` 把集合成员资格和逐点能量比较放在同一命题中。`RegionalMinimizers` 给出全部两深度全局极小者的双向刻画。
- `Index n = Fin (n+1)`。论文用 $k=n+1$ 个区域，幂指数中的 $i$ 对应 `i.val+1`。`Weights n = Fin n → ℝ` 的第 `j` 个坐标对应 $c_{j+2}$，首权重固定为 1。相邻两个区域是 `j.castSucc` 和 `j.succ`。$k=1$ 对应零维单点盒。
- `Representatives V X` 要求每个代表是 DLC 中的全局极小构型、不同指标的代表互不全等、每个全局极小构型与其中一个代表全等。全等关系的对称和传递性随即给出代表唯一。`ExactPhases V k` 量化这个有限代表系。
- `PositiveHessian` 是 Hessian 二次型在 $\mathbb R^2$ 每个非零方向上的严格正性。能量函数的光滑性给出混合偏导对称。
- 固定题面位于 `FivePointMonotone/TaskStatements/PhaseDiagram/Phases.lean`。各任务把题面中写出的数学假设作为普通入参，证明文件实现完整类型。任务卡的直接依赖用于阅读和组装。单项验收按卡片命令核对当前定理类型和传递公理。

## 固定势的非空有限性

<a id="n01"></a>

### N01 两深度参数的全等辨识

该任务证明两个后续共用的 `PhaseDiagram.DepthIdentifiability`。由 `f7.congruent_iff` 取得保持 Gram 矩阵的置换。比较 $i\ne j$ 的内积值集，置换保持非对角条件。在 $0<a\le b<1/2$ 内，五类内积为 $-a,-b,ab,2a^2-1,2b^2-1$。用 `fin_cases` 展开点编号，再用平方根平方恒等式处理两组同层底点。$(-1/2,0)$ 内的值集恰为 $\{-a,-b\}$，由最大值、最小值恢复 $a,b$，等深情形也适用。$(0,1/2)$ 的非对角内积均不为正，正深度两组底点间的 $ab$ 严格为正，这就完成不同形状分支的比较。直接用值集的双向包含即可，精确的点对数已由基础恒等式提供。

<a id="n02"></a>

### N02 半轴完全单调势的解析性

对 $t<1$，用 `f10.strictDerivatives` 和 `deriv_affine_pullback` 将 $\mathrm{deriv}^{[m]}f(t)$ 化成 $2^m(-1)^m \mathrm{deriv}^{[m]}V(2-2t)$，取 $m=1,2,3$。迭代导数通过 `Function.iterate_succ_apply'` 与题面的嵌套导数对齐。

对任意 $t_0<1$ 取 $B>2-2t_0$。令 $U(z)=V(B-Bz)$、$z_0=(B-2+2t_0)/B\in(0,1)$。沿用 `F10.lean` 的任意尺度构造验证 `WeakAnalytic U`，在 0 处应用 `f9.atCenter` 得到 $z\in[0,1)$ 的幂级数。取 $z_0<\rho<1$，用在 $\rho$ 的收敛约束 `FormalMultilinearSeries.ofScalars` 的半径。级数之和在包含 $z_0$ 的开球内解析，在 $z_0$ 的邻域与 $U$ 相等，复合仿射函数后得到 $f$ 在 $t_0$ 解析。这个做法复用已有 F9/F10。原稿使用的积分路线来自 Bernstein–Widder 定理。 [Mathlib 标量幂级数](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Analytic/OfScalars.lean) · [Bernstein Functions，定理 1.4](https://doi.org/10.1515/9783110269338)

<a id="n03"></a>

### N03 逐坐标极小曲线

先以 `HasDerivAt` 求能量五项的偏导，再用 `.deriv` 取等式。正方形 $[0,1/2]^2$ 上两个纯二阶偏导严格正，且 $P_{ab}=4f'(ab)+4abf''(ab)>0$。由交换两深度保持能量，可复用 `MirrorClass.square` 将三角域的极小性传到正方形。用 $P_a(0,b)=2(2b-1)f'(0)$、$P_b(a,1/2)=4af'(a/2)$ 处理边界，剩余角点 $(0,1/2)$ 两个偏导皆为零。对角线在正方形内部的点服从普通驻点条件。

对角线导数严格递增，在 $0$、$1/2$ 的值分别为 $-4f'(0)$、$4f'(1/4)$，唯一零点为 $s\in(0,1/2)$。对 $a\in[0,s]$，同样用两端符号及 $P_{bb}>0$ 得唯一根 $B(a)$。由 $P_{ab}>0$ 比较两个不同 $a$ 的根，得到严格递减、$B(0)=1/2$、$B(s)=s$，进而 $B(a)\ge s\ge a$。若三角域极小参数满足 $a>s$，则 $b\ge a>s$，沿两方向比较 $P_a(a,b)>P_a(s,s)=0$，与驻点条件矛盾。全局极小参数因此位于根曲线上；用三角域上的极小值存在性核对一元极小性的反向蕴含。

<a id="n04"></a>

### N04 极小曲线的解析延拓

令 $g=f'$。将稿里的 $b\uparrow1$ 比较换成统一的正号截面。设
$$
\rho=\frac{g(-1/2)+g(0)}{2g(1/2)},\qquad b_*=\max\left(\frac78,\frac{1+\rho}{2}\right)<1.
$$
当 $-1/2\le a\le0$，由 $-b_*\le-1/2$、$ab_*\le0$、$2b_*^2-1\ge1/2$，得 $P_b(a,b_*)\ge-2g(-1/2)-2g(0)+4b_*g(1/2)>0$。当 $0\le a\le s$，由 $P_b(a,1/2)\ge0$ 与严格递增性得到同一正号。全段下端 $P_b(a,0)<0$，故存在唯一根 $0<B(a)<b_*$。

对 $F(a,b)=(a,P_b(a,b))$，其导数为对角元 $1,P_{bb}$ 的下三角矩阵。以可逆导数得到局部开部分同胚，应用 `OpenPartialHomeomorph.analyticAt_symm`，将逆与 $a\mapsto(a,0)$ 复合以取得解析根。根的唯一性使局部分支在重叠处一致。两个端点的分支也延伸到外侧，所以获得包含 $[-1/2,s]$ 的开区间。链式法则消掉 $P_b B'$，在 $a=-1/2$ 利用 $g$ 的凸性和递增性得到 $H'(-1/2)\le-4(1-B(-1/2))g(0)<0$。 [Mathlib 多元解析局部逆](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/FDeriv/Analytic.lean)

<a id="n05"></a>

### N05 固定势的极小全等类有限

族内极小参数为 $(a,B(a))$，其中 $a$ 是紧区间 $[0,s]$ 上 $H(a)-m=0$ 的零点。若零点集无限，由紧致性获得区间内的聚点。应用 `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`，把相等性传播到 N04 的连通开区间，继而推出 $H'(-1/2)=0$，与 N04 矛盾。DLC 的分类命题给出参数集非空和边界形状。枚举有限非空参数集，再用 `f1.depthValid` 及分类当且仅当得到有限代表系，N01 给出两两非全等。需要全等关系的对称、传递时，在 `f7.congruent_iff` 中取置换逆及复合。 [Mathlib 实解析零点恒等定理](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Analytic/IsolatedZeros.lean)

## 有限相的显式构造

<a id="n06"></a>

### N06 统一尺度与指数估计

固定 $R=e^r,Q=8k+4$ 和 $M=R^Q,\mathsf L_i=\alpha_iR^{4i},\mathsf H_i=\beta_iR^{Q-4i+1}$。由指数级数得到 $5/2<e<3$。锁定版 Mathlib 的 `Real.pow_div_factorial_le_exp` 允许对两个尺度常数直接比较正项。由 $4000^6>22!$ 和 $r\ge4000$，有 $e^r\ge r^{22}/22!>r^{16}$。又有 $r/8-4\ge r/16$，且 $e^{r/16}\ge(r/16)^2/2=r^2/512>r$，取对数得 $\log r+4<r/8$。误差 $\mathcal D=r^4/R,\mathcal E=r^3/R^2,\delta=r^3/R$ 统一从 $R>r^{16}$ 导出。正文需要的倒数、整数幂及有理参数比较先整理成局部引理。 [Mathlib 指数级数界](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Exponential.lean)

用 `omega` 处理整数幂差和 `Fin` 指标，用 `pow_add` 把三个指数列的基准差转换成倍率，最后乘尺度因子界。高侧指数抑制用 $\log t-tx\le t-tr/2\le-4r$；对实际指数 $\lambda$ 使用 $\log\lambda\le\lambda/4$。低能点保留 $4e^{Mab}$，从 $P\le10W$ 得 $Mab\le r$；由 $a^2\le ab$ 得浅深度界。

解析证明覆盖任意有限相数。最简显式尺度取 $r=\max(4000,3(k+1))$，在 Lean 内始终用符号幂。参考稿附录 A.4 给出全部重复使用的有理比较。此分支的数值搜索清单为空。

<a id="n07"></a>

### N07 分离区域上的能量比较

1. `region` 以 $R^{-4i-1}\le b\le R^{-4i+2}$ 截取三角域。用相邻区域端点间的幂差证明两两不交。每区取 $a=0$ 与任一允许的 $b$ 证明非空，再对连续能量使用紧集极小值。
2. 代入试探点 $(r/\mathsf H_i,r/\mathsf L_i)$。按十个点对类型拆分指数和，常量项合为 `level`，其余匹配项、跨层误差和远端指数误差总计至多 $\mathcal D$。在下界方向，对三类小指数项用 $e^{-u}\ge1-u$ 保留常量部分并扣减 $\mathcal E$，另保留两个匹配项和 $4(e^{Mab}-1)$。
3. 将区域外 $b$ 分为首间隙、相邻区域间的间隙及尾间隙。用 `Finset.min'` 或 `Finset.max'` 找到跨过 $b$ 的首个相邻区间。按原稿的点对贡献表，每个间隙内的常量项比相邻区域的 `level` 多 2，统一扣减至多 $\delta$。由对应区域的上界得到严格更小的能量。只在 $P\le10W$ 的分支应用乘积界。

<a id="n08"></a>

### N08 缩放驻点定位

写 $x=\mathsf H_i a,y=\mathsf L_i b$。比较上下界后逐一控制三个非负余项，得到 $r/2\le x,y\le4r^3$。将 $y$ 与区域端面处的两个值比较，再用 $a/b\le32r^2/R^5<1$，得到严格内部性和 $0<a<b<1/2$。普通局部极小性给出两个偏导为零。

计算缩放梯度。跨组项公共因子 $S=\sum_\lambda w_\lambda(\lambda/M)e^{\lambda ab}$ 满足 $1\le S\le2$，匹配项分别是 $-2c_i e^{-x}$、$-2e^{-y}$，各自余项绝对误差不超过 $10r/R^4$。将驻点方程改写为原稿 (17)，修正因子落在 $[1/2,3]$。先推出 $x,y<r$，再以 $x/r,y/r\in[1/2,1]$ 把对数参数夹在 $[1/32,9]$。由 $e^4>32$ 得 `located`。

<a id="n09"></a>

### N09 区域内的唯一非退化极小点

缩放闭矩形 $C_r=[r-\log r-4,r-\log r+4]^2$ 的原坐标像位于区域内部。算出两个 Hessian 对角元至少为 $(9/5)e^{-4}r/R$，混合元绝对值至多 $64/R$。用 $2|uv|\le u^2+v^2$ 得到正定性；可逆对角线缩放将正定性传到原坐标。两个不同极小点之间的线段留在同一矩形，沿线二阶导数严格为正，从而中点能量严格降低。取唯一极小点形成 `p`，由区域不交得到注入性。任意全局极小由区域外排除和区域内唯一性得为 $p_i$，反向用区域内比较与区域外严格比较核对全集等价。

<a id="n10"></a>

### N10 相邻能量差的有限增量估计

对第 $i$ 区的极小点分 $j=i,j<i,j>i$ 三类估计第 $j$ 个高指数的贡献 $U_j$。常量是 $4+2\mathbf1_{j>i}$，绝对误差至多 $\delta$。在同一点处，权重改变引起的能量增量精确等于权重差和高指数贡献的内积；旧、新权重下的两个极小点分别给出最低能量增量的上、下界。使用 $\sum|d_j-c_j|\le n\|d-c\|_\infty$。相邻区域的常量系数之差仅有第 $i+1$ 个位置为 2，由三角不等式得到题面中的 $2n\delta$ 界。

<a id="n11"></a>

### N11 唯一调平权重与迭代收敛

用 N10 的有限增量界证明 `balanceMap` 的压缩常数为 $q=n\delta<1/4$。在全 1 权重处，各区域的 `level` 相同，最低值估计给出映射中心偏移不超过 $\mathcal D$；再加 $q/10$ 后仍小于盒半宽 $1/10$，所以映入盒内部。用闭盒子类型上的压缩映射得到唯一不动点、固定点条件和先验迭代误差界。零维盒用唯一函数和坐标全称式直接处理。 [Mathlib 压缩映射](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Topology/MetricSpace/Contracting.lean)

<a id="n12"></a>

### N12 任意有限相数的精确构造

对任意尺度与盒内权重，以 N09 为每个区域选取唯一极小点形成 `RegionFamily`。N11 的不动点使相邻最低值之差全为零，用相邻指标归纳得到全部相等。直接逐项求导证明 Gaussian 混合势完全单调且严格递减，核对 `pullbackPotential (gaussian s c) = mixture s c`。沿用 DLC 分类将两深度结果提升为所有有效球面构型，再用 N01 及区域极小点注入性核对代表系。N08 提供深度范围、缩放位置，N09 提供非退化性。

若另一个权重给出恰 $k$ 个全等类，其代表通过分类落在 $k$ 个区域极小点中。两两非全等使代表到区域指标的映射单射，有限同基数得满射，故所有区域极小点都达到同一全局最小值。由 N11 唯一性判定权重相同。此论证使用 N01 与分类预设，固定势有限性的 N05 是另一条证明链。

## 联合实现与局部结构

<a id="n13t"></a>

### N13T 有限维闭盒的端面零点定理

对闭盒 $B=\prod_i[l_i,u_i]$，将 $x+G(x)$ 按坐标截断到 $B$ 构造连续自映射。由 Brouwer 取得不动点。内点的截断保持原数值；两个端面处，不动点条件与题设的弱符号给出相反的两个弱不等式。逐坐标得到 $G_i=0$。`Fin 0` 的共同零点直接由唯一函数得到。

一般有限维的 Brouwer 拓扑步骤在此任务完成。可参考 MIT 许可的外部 Lean 证明 `fixed_point_unit_cube`，再以仿射坐标变换把单位闭盒运输到 $B$。引用外部实现时保留许可证，在 DLC 的锁定工具链上重编并单独核对传递公理。仓库内证明的另一条路线是立方体 Sperner 网格、近似不动点及紧集极限。 [Lean 官方 Brouwer 题面](https://lean-lang.org/eval/problems/brouwer_fixed_point/) · [外部 Lean 证明及许可证](https://github.com/harfe/fixed-point-theorems-lean4/tree/93a3eed3364281a9dbf9652bb52356a8db65057c) · [Lyu 与 Li 的 Lean 组合证明](https://arxiv.org/abs/2607.05987)

<a id="n13"></a>

### N13 目标深度的精确联合实现

固定 $r,k$，将所有 $\alpha_i,\beta_i$ 视为 $[1/2,2]^{2k}$ 上的参数。各 `region` 与这些因子无关。在参数序列收敛时，用紧性从极小点任意子列抽收敛子列，由极小性不等式过极限和极小点唯一性识别极限。这样同时得到唯一极小点和最低值的联合连续性。统一压缩率 $q$ 给出两组参数的固定点距离上界为同一点处映射值的距离除以 $1-q$，故调平权重连续。

将目标归一化后都落在 $[3/4,5/4]$。由缩放定位得到 $7/(8\beta_i)<H_i a_i/r<9/(8\beta_i)$，深坐标的对应尺度为 $\alpha_i$。以所得值减目标值构造连续映射，浅深度方程配对 $\beta_i$，深深度方程配对 $\alpha_i$。在尺度 1/2、2 的端面严格异号，代入 N13T 同时实现任意指定目标。N12 的唯一性将这些目标识别为同一个共存势的全部极小点。

<a id="n14"></a>

### N14 相对能量的解析坐标与余维

1. 区域极小点为内部驻点且 Hessian 正定。对 $(c,a,b)\mapsto(c,P_a,P_b)$ 应用解析局部逆定理。导数的两个对角块为恒等和可逆 Hessian，固定梯度为零得到解析分支。用紧区域上唯一极小点的连续性将实际分支落入同一局部邻域，从而识别两条分支。
2. 对 $m_i(c)=P_c(p_i(c))$ 使用链式法则，驻点条件使深度导数项为零，剩下 $U_j(p_i(c))$。相邻差的导数因而为 $2I+E$，且 $\|E\|_\infty\le2n\delta<1/2$。由零核和有限同维性得到导数的连续线性等价，取 `HasStrictFDerivAt.toOpenPartialHomeomorph` 与实解析局部逆，缩小开集至权重盒内部。
3. `relativeToLast` 以相邻能量差的后缀和得到相对最后区域的能量，逆映射是相邻作差。选指定非空相集合 $I$ 的基准 $i_0$。对 $I\setminus\{i_0\}$ 的每个 $i$，同能量等式的左端是 $e_i-e_{i_0}$；在相对最后区域的坐标中以单位向量验证这些线性形式独立，再传回相邻差坐标。对其余区域给出严格能量差，精确刻画指定共同最低集合。若 $I$ 含最后区域，令 $I$ 上相对能量为零、其余为小正数；否则令 $I$ 上为同一小负数、其余为零。连续局部逆将这些点拉回等能权重的任意邻域。零维权重空间的单相情况同样满足余维零。

<a id="na"></a>

### NA 主定理组装

`assembleSpec` 接收准确的旧分类命题及各任务固定题面。按 N05、N12、N13 与 N14 填充 `MainResult.finite`、`coexistence`、`jointRealization` 与 `localCoordinates`。`FivePointMonotone.Solutions.PhaseDiagram.N.na` 验收这一步纯组合。正式出口在全部任务交付之后传入 `FivePointMonotone.Solutions.Main.m2` 及各题面证明。

## 先决定理与资料

- 几何契约沿用 `f1 : Foundation.CoreIdentities`、`f7 : Foundation.GramCongruence` 与 `MirrorClass.square`。分析契约沿用 `f9 : Foundation.FiniteTaylorExpansion`、`f10 : Foundation.HalflineStrictTaylor` 与 `deriv_affine_pullback`。
- 旧分类原命题是 `∀ V, Foundation.PositiveHalfline V → Main.HighClassification (pullbackPotential V)`，闭合定理为 `FivePointMonotone.Solutions.Main.m2`。 [DLC 分类题面](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/1768f358abda9f80e2e53729275e7fa3d5044e60/FivePointMonotone/TaskStatements/Main.lean) · [M-2 证明](https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/1768f358abda9f80e2e53729275e7fa3d5044e60/FivePointMonotone/Solutions/Main/M2.lean)
- 原稿《五点球面能量的任意有限相共存与联合构造》给出定理 A、推论 B/C、公式 (1)–(24) 和附录。锁定的 Mathlib 源码、外部拓扑实现和论文出处以各任务链接为准。
