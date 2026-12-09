
# 五点球面能量的精确可实现域及其最小排除区域

## 摘要

设五个互异点位于单位球面上，点对势为正半轴上的非恒定完全单调函数。利用五点几何分类定理，将全局极小构型归约到有序两深度参数域。本文确定全部可实现参数：非对角部分的外边界由单 Gaussian 势的固定乘积驻点方程及三角双锥等能方程共同确定；边界内部的每个构型均由两个正权 Gaussian 势唯一实现。正方锥参数区间超过非对角部分在对角线上的闭包，形成额外的一维线段。以参数面积衡量排除代价，保留全部正方锥自由度时，最小排除区域是临界 Gaussian 能量的严格次水平集；固定原有正方锥深度上限时，最小面积下确界由另一严格次水平集确定。证明使用正测度积分、固定乘积极小化、指数函数零点计数、谱测度紧性以及有限区间证书。

**关键词：** 球面能量；完全单调函数；全局极小构型；对称性破缺；次水平集；区间算术。

## 1. 定义与主要结果

### 1.1 势函数和几何参数

记单位球面为 $S^2=\{x\in\mathbb R^3:\|x\|=1\}$。对五点构型 $X=\{x_1,\ldots,x_5\}\subset S^2$，定义

$$E_V(X)=\sum_{1\le i<j\le5}V(\|x_i-x_j\|^2).$$

势函数类 $\mathcal C$ 由非恒定函数 $V\in C^\infty((0,\infty))$ 构成，满足 $(-1)^jV^{(j)}(r)\ge0$ 对所有 $r>0,j\in\mathbb N_0$ 成立。令 $f(t)=V(2-2t)$，其中 $t<1$ 为内积变量。Gaussian 势 $f_\lambda(t)=e^{\lambda t}$ 对应平方距离势 $V_\lambda(r)=e^\lambda e^{-\lambda r/2}$，$\lambda>0$。

设

$$\mathcal D=\{(a,b)\in\mathbb R^2:0\le a\le b\le1/2\},\quad S(s)=(s,s),\quad T=(0,1/2).$$

两深度构型为

$$D(a,b)=\{(0,0,1),(\pm\sqrt{1-a^2},0,-a),(0,\pm\sqrt{1-b^2},-b)\}.$$

其中 $S(s)$ 表示正方锥参数，$T$ 表示三角双锥参数。族内能量及对角线能量记为

$$\begin{aligned}P_f(a,b)&=2f(-a)+2f(-b)+4f(ab)+f(2a^2-1)+f(2b^2-1),\\Q_f(s)&=P_f(s,s),\quad P_\lambda=P_{f_\lambda},\quad Q_\lambda=Q_{f_\lambda}.\end{aligned}$$

定义 $\Delta_\lambda(a,b)=P_\lambda(a,b)-P_\lambda(T)$，以及

$$\begin{aligned}D_s(\lambda)&=e^{-\lambda s}-2s(e^{\lambda s^2}+e^{\lambda(2s^2-1)}),\\h_\lambda(x)&=xe^{-\lambda x}-2x^2e^{\lambda(2x^2-1)},\\k_\lambda(x)&=-h_\lambda'(x),\\K_\lambda(a,b)&=\int_0^1 k_\lambda(a+v(b-a))\,dv.\end{aligned}$$

这里 $D_s(\lambda)$ 是标量函数，$D(a,b)$ 是球面构型。$K_\lambda$ 的积分定义同时适用于对角线。

### 1.2 主定理（精确可实现域）

记 $\mathcal R$ 为全部使 $D(a,b)$ 成为某个 $V\in\mathcal C$ 的球面五点全局极小构型的参数 $(a,b)\in\mathcal D$。

令 $(s_*,\lambda_*)$ 和 $(s_\dagger,\lambda_\dagger)$ 分别为下列方程在所给有理矩形内的唯一解：

$$\begin{aligned}D_{s_*}(\lambda_*)&=0,& \Delta_{\lambda_*}(s_*,s_*)&=0,\\k_{\lambda_\dagger}(s_\dagger)&=0,&\Delta_{\lambda_\dagger}(s_\dagger,s_\dagger)&=0.\end{aligned}$$

| 常数 | 有理包围 | 数值近似 |
|---|---|---|
| $s_*$ | $[0.15095585984,0.15095585986]$ | $0.150955859849195$ |
| $\lambda_*$ | $[6.88616081062,6.88616081064]$ | $6.886160810627835$ |
| $s_\dagger$ | $[0.14367432065510,0.14367432065513]$ | $0.143674320655115$ |
| $\lambda_\dagger$ | $[6.9422312794580,6.9422312794585]$ | $6.942231279458249$ |

存在连续函数 $A,\Lambda:[s_\dagger,1/2)\to\mathbb R$，满足 $A(s_\dagger)=s_\dagger$、$\Lambda(s_\dagger)=\lambda_\dagger$；对 $s_\dagger<b<1/2$，有

$$0<A(b)<s_\dagger,\quad A(b)+b<1/2,\quad A(b)b<0.033,$$

$$K_{\Lambda(b)}(A(b),b)=0,\qquad\Delta_{\Lambda(b)}(A(b),b)=0.\tag{1}$$

$\Lambda$ 严格递增，$\lim_{b\uparrow1/2}A(b)=0$，$\lim_{b\uparrow1/2}\Lambda(b)=\lambda_T$ 有限（数值约 $9.2899218505$）。式 (1) 在 $0<a<b,a+b<1/2,a<s_\dagger,ab<0.033,\lambda>0$ 的范围内唯一确定边界根。

精确可实现域为

$$\boxed{\begin{aligned}\mathcal R={}&\{T\}\cup\{S(s):0<s\le s_*\}\\&\cup\{(a,b):0<a<b\le s_\dagger\}\\&\cup\{(a,b):s_\dagger<b<1/2,\ 0<a<A(b)\}.\end{aligned}}\tag{2}$$

全部非对角内部参数由两个正权 Gaussian 势唯一实现。$0<s<s_*$ 的正方锥由单 Gaussian 势唯一实现；$S(s_*)$ 与 $T$ 在 $\lambda_*$ 处共存，实现 $S(s_*)$ 的势为 $f(t)=c_0+c_1e^{\lambda_*t}$，其中 $c_0\ge0,c_1>0$。上述唯一性均指全等类的唯一性。

记非对角实现域闭包为 $C(\mathcal D)=\overline{\mathcal R\cap\{a<b\}}$。由 (2) 直接得到

$$\mathcal R\cap\{a=b\}\setminus C(\mathcal D)=\{S(s):s_\dagger<s\le s_*\}.$$

该线段的深度参数长度为 $s_*-s_\dagger\approx0.00728153919408$，平面欧氏长度为 $\sqrt2(s_*-s_\dagger)$。

### 1.3 推论一（自然消融：保留对角线的最小排除区域）

对任意非空闭集 $\Omega\subset\mathcal D$，定义约束实现域及非对角部分的闭包

$$\mathcal R(\Omega)=\bigcup_{V\in\mathcal C}\operatorname{argmin}_{X\in\Omega} P_f(X),\qquad C(\Omega)=\overline{\mathcal R(\Omega)\cap\{a<b\}}.$$

闭包取于参数平面。消除额外线段的条件为

$$\mathcal R(\Omega)\cap\{a=b\}\subseteq C(\Omega).\tag{L}$$

令 $\kappa(s)$ 为 $k_\lambda(s)=0$ 的唯一正根（$0<s\le0.158$）。令 $(s_b,\lambda_b)$ 为 $\lambda_b=\kappa(s_b)$ 且 $D_{s_b}(\lambda_b)=0$ 的临界解，其中

$$s_b\in[0.15777882923426,0.15777882923428],\quad\lambda_b\in[6.302371340488,6.302371340492].$$

定义

$$H_*=\{X\in\mathcal D:P_{\lambda_b}(X)<Q_{\lambda_b}(s_b)\},\qquad\Omega_*=\mathcal D\setminus H_*.$$

在满足 (L) 且保留 $S([0,s_b])$ 的闭域类别中，$H_*$ 是集合包含意义下的最小删除集，即任意此类 $\Omega$ 均满足 $H_*\subseteq\mathcal D\setminus\Omega$，且 $\Omega_*$ 本身属于此类。$\Omega_*$ 保留整条对角线，正方锥实现区间为

$$\mathcal R(\Omega_*)\cap\{a=b\}=\{S(s):0<s\le s_b\}.$$

以 Lebesgue 面积 $|\cdot|$ 为代价，最小值为 $|H_*|$。严格有理包围为

$$\frac{67519204}{2^{33}}\le |H_*|\le\frac{67637906}{2^{33}}.$$

占原域面积 $|\mathcal D|=1/8$ 的比例约为 $6.29364\%$。

### 1.4 推论二（外端点限制：最小面积下确界）

在满足 (L) 且保留 $S([0,s_*])$ 的闭域类别中，定义

$$H_{s_*}=\{(a,b)\in\mathcal D:ab<s_*^2,\ P_{\kappa(s_*)}(a,b)<Q_{\kappa(s_*)}(s_*)\}.$$

任意此类 $\Omega$ 均满足 $H_{s_*}\subseteq\mathcal D\setminus\Omega$。删除面积的下确界等于 $|H_{s_*}|$，在该闭域类别中不取到。对任意 $\delta>0$，令

$$V_\delta=\{(a,b)\in\mathcal D:a+b>2s_*,\ b-a<\delta\},\qquad\Omega_\delta=\mathcal D\setminus(H_{s_*}\cup V_\delta).$$

$\Omega_\delta$ 满足 (L)，正方锥实现区间恰为原来的 $(0,s_*]$，并且

$$|H_{s_*}|\le|\mathcal D\setminus\Omega_\delta|\le|H_{s_*}|+\delta(1/2-s_*).$$

其严格面积包围为

$$\frac{26247826}{2^{33}}\le |H_{s_*}|\le\frac{26290711}{2^{33}}.$$

占原域面积的比例约为 $2.44636\%$。

两个推论的几何约束均施加在两深度参数域 $\mathcal D$ 内。推论一允许两个端点自由变化；推论二允许排除超过 $s_*$ 的正方锥。条件 (L) 适用于人为边界上的约束极小者。

## 2. 证明路线

1. **必要性。** Bernstein–Widder 表示把完全单调势写成正权 Gaussian 混合。全局极小者满足坐标驻点条件。移位矩约束和两个临界支撑不等式确定粗略深度界。对边界方程的根使用同一个幂级数变号原理：有限个系数决定符号变化次数，解析尾界控制全部高阶系数。边界外的系数单调性给出严格排除，边界等号给出单势谱刚性。
2. **充分性。** 固定乘积 $ab$ 后，单 Gaussian 能量的一元极小者由严格凹性确定。沿乘积方向的单调性确定内部目标的约束全局唯一性。加入高指数正项，精确求解径向和切向驻点方程；紧致性与 Hessian 正定性把约束极小者提升为有限势的唯一全局极小者。由此直接完成单 Gaussian 相变分类。
3. **最小排除区域。** 对角线二阶稳定性确定最大深度 $s_b$。临界 Gaussian 的严格次水平集随深度嵌套；同一有限势实现引理给出两个排除方案的充分性。由不等深极小者逼近正方锥的序列提取极限谱，得到三类积分不等式。两类等能点支撑不等式和统一的严格次水平集传递引理确定必要删除区域。对角线延续与闭域开性论证分别给出两个最优化结果。

证明模块以独立引理连接。有限计算只负责有理区间内的严格符号、压缩映射和覆盖；从这些有限结论到连续参数、全部指数及全部允许势的推论均由解析证明给出。附录给出模块依赖、原文定位与证书验收条件。


## 3. 基础引理与移位矩


### 引理 R01（几何归约与驻点）

令 $f(t)=V(2-2t)$，$t<1$；定义

$$\mathcal D=\{0\le a\le b\le1/2\},\quad T=(0,1/2),\quad S(s)=(s,s),$$

$$D(a,b)=\{(0,0,1),(\pm\sqrt{1-a^2},0,-a),(0,\pm\sqrt{1-b^2},-b)\},$$

$$P_f=2f(-a)+2f(-b)+4f(ab)+f(2a^2-1)+f(2b^2-1).$$

顶点至两组点分别给出两个 $-a$ 与两个 $-b$；两组之间四个内积均为 $ab$；每组内部各有一个内积 $2a^2-1$ 或 $2b^2-1$。十项相加即得该公式。$P_f(T)=6f(0)+3f(-1/2)+f(-1)$。采用已有 `m2` 定理 [1] 的正半轴分类结论：族内极小参数存在，且球面有效构型为全局极小者，当且仅当它与某个族内极小参数对应的构型全等。后续族内极小性与球面极小性的等价均由此获得。对于 $0<a\le b<1/2$，位于 $(-1/2,0)$ 的四个内积恰为 $-a,-a,-b,-b$，故参数在全等意义下可辨识；$T$ 的内积谱含 $-1$ 且无正内积。

Bernstein–Widder 定理 [2] 给出

$$f(t)=\int_{[0,\infty)}e^{\lambda t}d\nu(\lambda),\quad \nu\ge0,\ \nu((0,\infty))>0.$$

若 $V(u)=\int e^{-su}d\mu(s)$，则 $\nu$ 是 $e^{-2s}d\mu(s)$ 在 $\lambda=2s$ 下的推前测度。对每个 $t<1$，可取稍大的 $t'<1$，因 $\lambda^j e^{-\lambda(t'-t)}$ 有界，积分号内各阶微分合法。记 $g=f'$，则 $g,g',g''>0$。计算得

$$\begin{aligned}P_a&=-2g(-a)+4bg(ab)+4ag(2a^2-1),\\
P_{aa}&=2g'(-a)+4b^2g'(ab)+4g(2a^2-1)+16a^2g'(2a^2-1)>0,\\
P_{ab}&=4g(ab)+4abg'(ab)>0.\end{aligned}$$

交换 $a,b$ 得 $P_b,P_{bb}$，后者也严格为正。$P_f(a,b)=P_f(b,a)$，故有序域极小者同时是方形 $[0,1/2]^2$ 的极小者。连续性能量在紧集上取最小值。$P_a(0,b)=2(2b-1)g(0)<0$（$b<1/2$），$P_b(a,1/2)=4ag(a/2)>0$（$a>0$）。$T$ 的两个偏导为零；故每个全局极小者满足 $P_a=P_b=0$。对角线函数 $Q_f(s)=P_f(s,s)$ 严格凸，$Q_f'(0)<0<Q_f'(1/2)$，因而其普通驻点唯一。$\square$


### 引理 R02（Gaussian 核及固定乘积差商）

**依赖：** R01。对于 $\lambda>0$，用 $P_\lambda$ 表示 $f_\lambda(t)=e^{\lambda t}$ 的能量，记

$$\begin{aligned}\Delta_\lambda(a,b)&=P_\lambda(a,b)-P_\lambda(T),\\
h_\lambda(x)&=xe^{-\lambda x}-2x^2e^{\lambda(2x^2-1)},\\
k_\lambda(x)&=-h_\lambda'(x)=(\lambda x-1)e^{-\lambda x}+4x(1+2\lambda x^2)e^{\lambda(2x^2-1)},\\
K_\lambda(a,b)&=\frac{h_\lambda(a)-h_\lambda(b)}{b-a}=\int_0^1 k_\lambda(a+v(b-a))dv.\end{aligned}$$

最后一个公式连续延拓至 $a=b=s$，此时 $K_\lambda(s,s)=k_\lambda(s)$。令 $z=ab,u=a+b$，在 $0<a<b$ 处固定 $z$，有 $da/du=-a/(b-a)$、$db/du=b/(b-a)$。代入偏导公式得

$$\partial_u P_\lambda\big|_z=\frac{-aP_a+bP_b}{b-a}=2\lambda K_\lambda(a,b).\tag{3}$$

故不等深全局极小者满足

$$\int_{(0,\infty)}\lambda K_\lambda(a,b)d\nu(\lambda)=0.\tag{4}$$

同时全局极小性给出 $\int\Delta_\lambda d\nu\le0$。两个积分绝对收敛，因为所有内积至多 $1/4$，导数的积分也有限。常数势（$\lambda=0$）在两式中贡献为零。$\square$


### 引理 R03（移位矩、低阶矩及系数约束）

**依赖：** R01、外部 `m1` 的低阶分支 [1]。令 $n\ge1$，

$$\begin{aligned}M_n(a,b)&=2(1-a)^n+2(1-b)^n+4(1+ab)^n+(2a^2)^n+(2b^2)^n,\\
M_n(T)&=6+3\cdot2^{-n},\qquad d_n(a,b)=M_n(a,b)-M_n(T).\end{aligned}$$

对 $1\le n\le6$，$d_n\ge0$。理由：平方弦长势 $V_n(r^2)=(2-r^2/2)^n$ 在 $(0,4]$ 上完全单调。对 $2\le n\le6$，`m1` 的低阶非仿射分支给出 $T$ 唯一全局极小；$n=1$ 时 $T$ 的质心为零（也可直接算出 $d_1=2(a+b-1/2)^2$）。

展开

$$f(t)=\sum_{n=0}^\infty c_n(1+t)^n,\qquad c_n=\frac{1}{n!}\int \lambda^n e^{-\lambda}d\nu(\lambda).$$

此式在 $-1\le t<1$ 成立，由非负项级数与单调收敛定理得出；每个 $c_n>0$。特别地，能量差为 $\sum_{n\ge1} c_n d_n$，两能量的级数均收敛，差级数绝对收敛。令 $m_n=n!c_n$，Hölder 不等式给出 $m_{n+1}^2\le m_nm_{n+2}$ 及更一般的对数凸性。因此

$$c_7^2\le\tfrac87c_6c_8,$$

$$c_7\le (72/49)^{1/3}c_6^{2/3}c_9^{1/3},\quad c_8\le(81/56)^{1/3}c_6^{1/3}c_9^{2/3}.\tag{5}$$

例如第一条三项插值来自 $m_7\le m_6^{2/3}m_9^{1/3}$ 并除以 $7!$。后两常数均小于 $1.14$，由加权 AM–GM 可分别替换为 $1.14(2c_6+c_9)/3$ 与 $1.14(c_6+2c_9)/3$。$\square$


### 引理 R04（两类零点计数）

**输入：** 整函数 $F(x)=\sum a_nx^n$ 的非零系数序列只有 $r$ 次符号变化。**输出：** 正实零点按重数计不超过 $r$。

证明采用 Rolle 定理归纳。$r=0$ 时各非零项同号。$r>0$ 时，设 $m$ 为第一个符号块的最后一个指数，令 $G=xF'-mF$。其系数 $(n-m)a_n$ 将第一个符号块翻转、删除 $m$ 项，并使其与第二个符号块同号，故符号变化次数至多 $r-1$。又 $G=x^{m+1}(x^{-m}F)'$，所以若 $F$ 有 $l$ 个正实零点（任取有限集合并按重数计），$G$ 至少有 $l-1$ 个。归纳得到 $l\le r$。特别地，若首项系数为正且已知正实双根 $x_0$，在至多两次符号变化的假设下，$F$ 在正半轴非负且仅在 $x_0$ 为零：双根不改变符号，其他零点由计数排除。

同样，$m$ 项不同实指数的非零指数多项式在整个实轴上的零点数按重数计至多 $m-1$。将其除以最低指数对应的指数函数并求导，项数减一，再用 Rolle 定理归纳。
**有符号测度版本。** 设非零有限有符号测度 $\sigma$ 支撑在紧区间内，沿实轴依次分成有限个符号交替的区段，符号变化次数至多 $r$。其 Laplace 变换 $J(\lambda)=\int e^{\lambda x}\,d\sigma(x)$ 在实轴上的零点按重数计至多 $r$。积分核及其各阶导数在任意紧指数区间上有界，故逐阶微分合法。若 $r=0$，积分严格同号。若 $r>0$，在第一、第二符号块之间选分界点 $c$。函数 $e^{-c\lambda}J(\lambda)$ 的导数为 $\int e^{\lambda(x-c)}(x-c)d\sigma(x)$；第一块符号翻转，第二块符号不变，分界点的原子消失，剩余非零块至多有 $r-1$ 次变号。由 Rolle 定理，原函数的任意 $k$ 个计重零点至少产生 $k-1$ 个导数零点。归纳得 $k\le r$。有限原子测度给出指数多项式的同一结论。该证明也适用于有限区间上的常密度与有限原子的组合。

$\square$


### 引理 R14（Taylor 系数及其导数）

**依赖：** R02、R03。定义

$$F_{a,b,\beta}(\lambda)=\Delta_\lambda(a,b)+\beta\lambda K_\lambda(a,b).$$

将其乘以 $e^\lambda$，展开指数并逐项收集系数，得到

$$e^\lambda F_{a,b,\beta}(\lambda)=\sum_{n\ge1}\frac{C_n(a,b,\beta)}{n!}\lambda^n,$$

$$C_n=d_n+\beta n K_n,\quad K_n=\frac{h_n(a)-h_n(b)}{b-a},\quad h_n(x)=x(1-x)^{n-1}-(2x^2)^n.\tag{9}$$

其中 $h_n$ 来自 $e^\lambda\lambda h_\lambda(x)$ 的展开：$\lambda x e^{(1-x)\lambda}-2\lambda x^2 e^{2x^2\lambda}$，注意第二项系数为 $x$ 的偶次幂。公式 (9) 对角线取多项式连续延拓。记

$$u=1-a,\ v=1-b,\ Z=1+ab,\ A_0=2a^2,\ B_0=2b^2,\ d=b-a,\quad S_m(u,v)=\sum_{j=0}^{m-1}u^{m-1-j}v^j$$

（$S_0=0$）。则

$$K_n=aS_{n-1}(u,v)-v^{n-1}+2(a+b)S_n(A_0,B_0).\tag{10}$$

这由 $u-v=d$、$B_0-A_0=2(a+b)d$ 的差商恒等式得到；对角线也有效。对 $a$ 求导可直接微分 (10)。在非对角点另一公式为

$$K_{n,a}=\frac{(1-na)u^{n-2}-4na A_0^{n-1}+K_n}{d},\quad n\ge2.$$

取 $\beta(a)=\beta_0-2(a-a_0)$ 后

$$\frac1n\frac d{da}C_n=-2u^{n-1}+4bZ^{n-1}+4a A_0^{n-1}-2K_n+\beta K_{n,a}.\tag{11}$$

当 $\beta=\beta_0-2(a+b-a_0-b_0)$ 时，两个坐标偏导分别使用 (11) 和交换式。对 $n=1$，$d_1=2(a+b-1/2)^2,K_1=2(a+b)-1$，故 $dC_1/da=2\beta$。取 $a=b=s$，利用 $S_m(x,x)=mx^{m-1}$，得到 $K_1(s,s)=4s-1$ 及 $K_n(s,s)=(ns-1)(1-s)^{n-2}+4ns(2s^2)^{n-1}$（$n\ge2$）。$\square$


## 4. 临界支撑不等式与粗略深度界


### 引理 R05（正方锥临界参数的区间存在性）

**依赖：** R01；计算证书 C1。定义

$$D_s(\lambda)=e^{-s\lambda}-2s[e^{s^2\lambda}+e^{(2s^2-1)\lambda}].$$

$Q_\lambda'(s)=-4\lambda D_s(\lambda)$。临界参数 $(s_*,\lambda_*)$ 在有理矩形

$$s\in[0.15095585984,0.15095585986],\quad \lambda\in[6.88616081062,6.88616081064]$$

内唯一满足 $D_s(\lambda)=0,\Delta_\lambda(s,s)=0$。C1 检查：在每个端点指数，$D_s$ 在两个更窄的深度端点异号；在整个矩形的两个深度端点 $D_s$ 仍异号；$\partial_\lambda\Delta_\lambda(s,s)<0$。由 R01 的严格凸性，驻点深度唯一并连续可微。在驻点分支上 $d\Delta_\lambda(s(\lambda),s(\lambda))/d\lambda=\partial_\lambda\Delta_\lambda$，故能量差严格递减；C1 在两个指数端点验证能量差异号，介值定理给出唯一交点。定义

$$\alpha_* =\frac{\partial_\lambda\Delta_{\lambda_*}(s_*,s_*)}{\lambda_*\partial_\lambda D_{s_*}(\lambda_*)}\in[0.144178459,0.144178463].$$

区间分母不含零，$\alpha_*>0$。$\square$


### 引理 R06（正方锥支撑不等式）

**依赖：** R04、R05、R14；证书 C1。定义 $F_*(\lambda)=\Delta_\lambda(s_*,s_*)-\alpha_*\lambda D_{s_*}(\lambda)$。对于每个 $\lambda>0$，

$$F_*(\lambda)\ge0,\qquad F_*(\lambda)=0\iff\lambda=\lambda_*.$$

证明。写 $s=s_*$。由指数级数，

$$e^\lambda\lambda D_s(\lambda)=\sum_{n\ge1}\frac{n D_n(s)}{n!}\lambda^n,$$

其中

$$D_n(s)=(1-s)^{n-1}-2s[(1+s^2)^{n-1}+(2s^2)^{n-1}].$$

因此 $e^\lambda F_*$ 的第 $n$ 个系数乘以 $n!$ 为 $C_n=d_n(s,s)-\alpha_*nD_n(s)$。C1 在 R05 的有理包围上逐项验证

$$C_1,\ldots,C_5>0,\quad C_6,\ldots,C_{10}<0,\quad C_{11},\ldots,C_{19}>0.$$

对于 $n\ge20$，C1 的两个端点不等式为

$$4(1+s^2)^{20}>6+3\cdot2^{-20},\qquad 2s\left(\frac{1+s^2}{1-s}\right)^{19}>1.$$

第一个不等式随 $n$ 增大保持成立，因为左端严格递增而右端严格递减，故 $d_n>0$。第二个不等式的幂底大于 1，故 $2s(1+s^2)^{n-1}>(1-s)^{n-1}$，从而 $D_n<0$。又 $\alpha_*>0$，得到 $C_n>0$ 对所有 $n\ge20$ 成立。整个系数序列恰有两次符号变化。

R05 的两个根方程给出 $F_*(\lambda_*)=0$；对 $\lambda$ 求导，利用 $D_s(\lambda_*)=0$ 和 $\alpha_*$ 的定义，得到 $F_*'(\lambda_*)=\partial_\lambda\Delta-\alpha_*\lambda_*\partial_\lambda D_s=0$。乘以 $e^\lambda$ 后仍有此双根。R04 使正轴上全部计重零点恰为该双根。首项为正，故双根两侧函数均为正，结论成立。

对 R01 的正测度积分，利用 $Q_f'(s_*)=-4\int\lambda D_{s_*}(\lambda)d\nu$，得到

$$Q_f(s_*)-P_f(T)\ge-\frac{\alpha_*}{4}Q_f'(s_*).\tag{6}$$

积分等号意味着正指数谱集中于 $\lambda_*$。这是因为非负连续被积函数在其余正指数上严格正，零积分使其正值集的测度为零。$\lambda=0$ 的原子对能量差和驻点方程均无贡献。$\square$


### 引理 R07（大深度矩比较）

**依赖：** R03、C1。若 $a\ge0.1509$、$a\le b\le1/2$、$a+b\ge0.3739$，则 $P_f(a,b)>P_f(T)$。

记 $S_0=0.3739$。每个这类点在坐标意义下支配线段 $a'+b'=S_0$ 上的某点 $0.1509\le a'\le S_0/2$：若 $a\le S_0/2$，取 $a'=a,b'=S_0-a$；否则取 $a'=b'=S_0/2$。C1 使用附录 C00 的 Bernstein 多项式系数判据，在整个有理区间 $[0.1509,0.18695]$ 上一次验证以下六个严格不等式

$$2b'(1+a'b')^5>(1-a')^5,\quad 2a'(1+a'b')^5>(1-b')^5,$$

$$d_6>0.020,\quad d_7>-0.003,\quad d_8>0.006,\quad M_9-M_8>0.$$

对 $n\ge6$，两个偏导的正性由

$$\frac1n\partial_a M_n=-2(1-a)^{n-1}+4b(1+ab)^{n-1}+4a(2a^2)^{n-1}$$

及其交换式推出：$2b((1+ab)/(1-a))^{n-1}>1$ 在线段成立，且随着 $a,b,n$ 增大保持成立。$M_n$ 作为实变量 $n\ge1$ 的函数凸（各正底数的指数函数凸，零底数在 $n>0$ 恒为零），故线段上从 $M_9>M_8$ 得到 $n\ge8$ 的矩非减，而 $M_n(T)$ 递减，因而 $d_n>0$；坐标单调性推广至整个区域。由 (5)，

$$0.020c_6-0.003c_7+0.006c_8>0,$$

因为 $0.003\sqrt{8/7}<2\sqrt{0.020\cdot0.006}$，两正项的 AM–GM 严格吸收负项。其余 $d_n$ 非负，故总能量严格高于 $T$。$\square$


### 定理 R08（最大浅层深度）

**依赖：** R01、R06、R07。假设全局极小者满足 $a\ge s_*$。由 $P_a=P_b=0$ 及两个偏导对 $a,b$ 严格递增，$Q_f'(s_*)\le0$；若 $(a,b)\ne(s_*,s_*)$ 则严格小于零。沿非负方向 $(a-s_*,b-s_*)$ 的线段，二阶导数由 $P_{aa},P_{ab},P_{bb}>0$ 得非负，故切线下界为

$$P_f(a,b)\ge Q_f(s_*)+\tfrac12Q_f'(s_*)(a+b-2s_*).$$

与 (6) 合并，

$$P_f(a,b)-P_f(T)\ge Q_f'(s_*)\big[(a+b-2s_*)/2-\alpha_*/4\big].$$

若 $a+b<0.3739$，C1 的有理比较 $0.3739<2s_*+\alpha_*/2$ 使右侧在不同于 $S(s_*)$ 时严格为正；若 $a+b\ge0.3739$，R07 直接排除。故 $a\le s_*$，等号仅在 $S(s_*)$。等号时 $Q_f'=0$ 且 $Q_f(s_*)\le P_f(T)$，(6) 必取等；R06 及正测度积分迫使 $\nu$ 集中于 $\{0,\lambda_*\}$，即 $f=C_0+C_1e^{\lambda_*t}$，$C_1>0,C_0\ge0$。端点的实际实现由 R26 的单 Gaussian 分类给出。$\square$


### 引理 R09（乘积上界）

**依赖：** R03、R08、C1。任一全局极小者满足 $ab<0.033$。

设 $ab\ge z_c=0.033$。则 $a\ge2z_c$ 且 $a\le s_*<0.151$。取 $b'=z_c/a$，$b'\le b$、$b'\ge a$。C1 在整个 $a\in[0.066,0.151]$ 上验证以下六个不等式。将左端减右端依次乘以 $a^5,a^{12},a^{14},a^{16},a^{18},a^{20}$，各式成为多项式，且 Bernstein 系数全部严格正。因 $a>0$，得到

$$2a(1+z_c)^5>(1-b')^5,$$

$$d_6>0.017,\quad d_7>-0.012,\quad d_8>-0.009,\quad d_9>0.026,\quad M_{10}>M_9.$$

用 R07 的偏导公式（交换 $a,b$），所有 $n\ge6$ 的矩随 $b$ 从 $b'$ 增大而严格增加；矩关于阶数的凸性使 $d_n>0$ 对所有 $n\ge9$ 成立。由 (5) 及 AM–GM，

$$0.012c_7+0.009c_8\le1.14\big[(0.012\cdot2/3+0.009/3)c_6+(0.012/3+0.009\cdot2/3)c_9\big]<0.017c_6+0.026c_9.$$

低阶矩非负，因此 $P_f(a,b)>P_f(T)$，矛盾。$\square$


### 引理 R10（不等深临界参数及支撑不等式）

**依赖：** R02、R04、R14、C2。$(s_\dagger,\lambda_\dagger)$ 是下列有理小矩形中的唯一解：

$$k_\lambda(s)=0,\quad\Delta_\lambda(s,s)=0,$$

$$s\in[0.14367432065510,0.14367432065513],\quad\lambda\in[6.9422312794580,6.9422312794585].$$

C2 检查 $k_s>0$、深度端点异号、指数端点沿 $k=0$ 分支的能量差异号及该分支导数 $\partial_\lambda\Delta-\partial_s\Delta\,k_\lambda'/k_s<0$（此处 $k_\lambda'=\partial_\lambda k$）。同 R05 的介值和严格单调论证得到存在唯一性。令

$$\beta_\dagger=-\frac{\partial_\lambda\Delta_{\lambda_\dagger}(s_\dagger,s_\dagger)}{\lambda_\dagger\partial_\lambda k_{\lambda_\dagger}(s_\dagger)}\in[0.197271094034,0.197271094039].$$

令 $F_\dagger(\lambda)=\Delta_\lambda(s_\dagger,s_\dagger)+\beta_\dagger\lambda k_\lambda(s_\dagger)$。由 R14，在 $s=s_\dagger$ 处其移位系数为 $C_n=d_n(s,s)+\beta_\dagger nK_n(s,s)$。差商的对角线值为

$$K_1(s,s)=4s-1,\qquad K_n(s,s)=(ns-1)(1-s)^{n-2}+4ns(2s^2)^{n-1}\quad(n\ge2).$$

C2 在根包围上验证 $C_1,\ldots,C_5>0$、$C_6,\ldots,C_9<0$、$C_{10},\ldots,C_{19}>0$。同时验证 $20s>1$ 及 $4(1+s^2)^{20}>6+3\cdot2^{-20}$。故 $K_n,d_n>0$ 对 $n\ge20$ 成立，全部高阶 $C_n>0$。根方程及 $\beta_\dagger$ 的定义给出 $F_\dagger(\lambda_\dagger)=F_\dagger'(\lambda_\dagger)=0$。依 R04，

$$F_\dagger(\lambda)\ge0\quad(\lambda>0),\qquad F_\dagger(\lambda)=0\iff\lambda=\lambda_\dagger.$$

这与 R06 使用同一零点计数原理。$\square$


### 定理 R11（不等深浅层深度界）

**依赖：** R02、R08–R10、R14；证书 C2。任一不等深全局极小者满足 $a<s_\dagger$。

设 $s_\dagger\le a<b$。R08 和 R09 给出 $a<0.151,b<0.033/s_\dagger<0.23$。令

$$\beta(a,b)=\beta_\dagger-2(a+b-2s_\dagger),\qquad C_n=d_n+\beta nK_n.$$

在矩形 $[s_\dagger,0.151]\times[s_\dagger,0.23]$ 上，$0<\beta\le0.198$。R14 给出两个偏导

$$\frac{1}{n}\partial_a C_n=-2(1-a)^{n-1}+4b(1+ab)^{n-1}+4a(2a^2)^{n-1}-2K_n+\beta K_{n,a},$$

及交换 $a,b$ 后的表达式。$n=1$ 的两个偏导均为 $2\beta>0$。C2 使用多项式差商 (10)，在上述矩形与 $a\le b$ 的交集上验证 $2\le n\le31$ 的两个偏导严格正。

对于 $n\ge32$，令 $Z=1+ab$、$U=\max(1-a,1-b)$、$B_0'=\max(2a^2,2b^2)$。由 (10) 中各幂和的非负系数，

$$K_n\le a(n-1)U^{n-2}+2(a+b)n(B_0')^{n-1},$$

$$K_{n,a}\ge-\frac{a(n-1)(n-2)}2 U^{n-3}.$$

第二式的唯一可能负项来自 $a\partial_a S_{n-1}(1-a,1-b)$；幂和对第一变量的偏导至多 $\sum_{j=1}^{n-2}j U^{n-3}$，其余项非负。于是除以 $Z^{n-1}$ 后，偏导下界为

$$4b-2q^{n-1}-\frac{2a(n-1)}Zq^{n-2}-4(a+b)n r^{n-1}-\frac{\beta a(n-1)(n-2)}{2Z^2}q^{n-3},$$

其中 $q=U/Z,r=B_0'/Z$。矩形内有 $Z\ge1.0206$、$q\le0.84$、$r\le0.104$、$a,b\le0.23$、$a,b\ge0.14367$、$\beta\le0.198$。以这些统一界替换上式，并令 $n=32$，有理检查得到下界大于 $0.3614$。对 $n\ge32$，$\max(0.84,0.104)((32+1)/32)^2<1$，所以各负项的绝对值非增。交换 $a,b$ 的偏导也有同一下界。

综上，沿 $S(s_\dagger)\to(s_\dagger,b)\to(a,b)$ 两段坐标线，所有 $C_n$ 严格增加（至少一段长度为正）。将系数逐项比较并利用绝对收敛，R10 给出

$$\Delta_\lambda(a,b)+\beta(a,b)\lambda K_\lambda(a,b)>0\qquad(\lambda>0).$$

对实现势的谱测度积分，固定乘积驻点条件消去 $K$ 项，得到 $P_f(a,b)>P_f(T)$，与全局极小性矛盾。上述严格支撑不等式同时适用于矩形内任意非对角点，因此在识别边界根时只需代入 $K_\lambda=\Delta_\lambda=0$。$\square$


## 5. 固定乘积下的单 Gaussian 极小化


### 引理 R12（每个乘积的唯一有序极小参数）

**依赖：** R02。对任意 $\lambda>0$，在 $0<x<1/2$ 有 $h_\lambda(x)>0$，因为

$$h_\lambda(x)=xe^{-\lambda x}(1-q_\lambda(x)),\qquad q_\lambda(x)=2x e^{-\lambda(1-x-2x^2)}\in(0,1).$$

记 $H(s)=\log h_\lambda(e^s)$，$s<\log(1/2)$。写为

$$H(s)=s-\lambda e^s+\log(1-q_\lambda(e^s)).$$

$\log(1-q)=-\sum_{j\ge1}q^j/j$。这里 $q_\lambda(e^s)=2e^{-\lambda}\exp(s+\lambda e^s+2\lambda e^{2s})$。其每个正整数次幂的一至三阶导数皆严格正，理由是指数的内部函数的一至三阶导数皆正，链式法则的各项皆正。在紧子区间 $q$ 的上界小于 1，逐阶微分的级数由几何衰减乘以 $j$ 的多项式支配，因而可逐项求导。于是

$$H''(s)<0,\qquad H'''(s)<0.$$

$H(s)\to-\infty$ 于两端（$s\to-\infty$ 和 $s\uparrow\log(1/2)$），故 $h_\lambda$ 有唯一最大点 $x_c(\lambda)\in(0,1/2)$，且在其左侧严格递增、右侧严格递减。

对固定 $0<z<1/4$，令 $s=\frac12\log z$、$a=\sqrt z e^{-v},b=\sqrt z e^v$，$0\le v\le\log(1/(2\sqrt z))$。令

$$D(v)=\frac{H(s+v)-H(s-v)}{2v},\quad D(0)=H'(s).$$

因为 $H'$ 严格凹，积分平均值严格大于两个端点值的平均值；由求导公式

$$D'(v)=\frac{[H'(s+v)+H'(s-v)]/2-D(v)}v<0.$$

当 $b\uparrow1/2$ 时 $D(v)\to-\infty$。又由 (3)，

$$\partial_v P_\lambda=2\lambda[h_\lambda(a)-h_\lambda(b)],$$

其符号与 $-D(v)$ 相同。因此：若 $z\ge x_c^2$，唯一有序纤维极小者为 $a=b=\sqrt z$；若 $0<z<x_c^2$，唯一极小者为 $0<a<b<1/2$，满足 $h_\lambda(a)=h_\lambda(b)$，其中 $a<x_c<b$。$z=1/4$ 只有一个可行点，$z=0$ 时由 R01 的严格单变量凸性得唯一极小者 $T$。

在不等深极小点，$H'(\log a)>0>H'(\log b)$ 且二者和严格负（因为 $H'$ 在 $[\log a,\log b]$ 的平均值为零，端点平均严格小于积分平均）。所以

$$P_{vv}=2\lambda h_\lambda(a)[-H'(\log a)-H'(\log b)]>0.\tag{7}$$

将该分支以 $b\in(x_c,1/2)$ 参数化，$a=a_\lambda(b)$ 由左支唯一决定，$da/db=h'(b)/h'(a)<0$，且

$$\frac{d\log(ab)}{d\log b}=1+\frac{H'(\log b)}{H'(\log a)}<0.\tag{8}$$

故乘积 $z$ 随 $b$ 严格递减，从 $x_c^2$ 连续降至 0；$a$ 同时严格降至 0。$\square$


### 引理 R13（固定构型的唯一软指数）

**依赖：** R02、R04、R12。对 $0<a<b<1/2,a+b<1/2$，方程 $K_\lambda(a,b)=0$ 在 $\lambda>0$ 上恰有一个单根，记为 $\lambda(a,b)$。该根处 $\partial_\lambda K_\lambda>0$；固定 $b$ 时 $\lambda(a,b)$ 严格递减于 $a$。

证明：将 $\lambda$ 解析延拓到全实轴。$K$ 为四项指数多项式，四个指数按增序为 $2a^2-1<2b^2-1<-b<-a$。R04 给出总实零点数至多三。$h_\lambda(x)$ 的唯一负实零点为

$$l_x=\frac{\log(2x)}{(1-2x)(1+x)}<0.$$

$l_a<l_b$：令 $y=2x$，$-\log y/(1-y)=\int_0^1[1-t(1-y)]^{-1}dt$ 随 $y$ 增大严格递减，乘以正的 $(1+x)^{-1}$ 后仍严格递减，故其负值 $l_x$ 递增。于是 $K_{l_b}>0$。最低指数系数为负，故充分负的 $\lambda$ 有 $K<0$；$K_0=2(a+b)-1<0$；最高指数系数为正，故充分大的 $\lambda$ 有 $K>0$。介值定理给出两个不同负根与一个正根，达到总根数界，故三者皆为单根，正根处导数严格正。由 R12，在正根处 $h_\lambda'(a)>0$，于是 $K_a=h_\lambda'(a)/(b-a)>0$。隐函数定理得 $\partial_a\lambda=-K_a/\partial_\lambda K_\lambda<0$。同时固定 $(a,b)$ 的 $K_\lambda$ 在正根前为负、正根后为正。$\square$


## 6. 连续边界及外侧排除


### 引理 R15（边界方程的四个参数区间）

**依赖：** R10、R11、R13、R14；计算证书 C3–C6、C8、C10。存在以下有理参数区间覆盖的临界根，满足 (1)：

| 区段 | 参数及覆盖 | 根变量 | 文件 |
|---|---|---|---|
| 对角线附近 | $w=(b-a)^2/4\in[0,0.0013]$，$b$ 从 $s_\dagger$ 增至约 0.18207 | $m=(a+b)/2,\lambda$ | `five_point_boundary_diagonal_certificate.py` |
| 中段 | $b\in[0.18,0.32]$ | $a,\lambda$ | `five_point_boundary_wide_certificate.py` |
| 上段 | $b\in[0.32,0.35]$ | $a,\lambda$ | `five_point_boundary_upper_certificate.py` |
| 三角双锥附近 | $\delta=1/2-b\in[0,0.15]$，含端点极限 | $r=a/\delta,\lambda$ | `five_point_boundary_tip_certificate.py` |

所有非对角根满足 $0<a<b<1/2$、$a+b<1/2$、$ab<0.033$、$a<s_\dagger$，以及 $\lambda\ge6.9$。根处 $\partial_\lambda K_\lambda>0$ 且

$$\beta_0=-\frac{\partial_\lambda\Delta_\lambda(a,b)}{\lambda\partial_\lambda K_\lambda(a,b)}>0.\tag{12}$$

**区间存在性的一般证明。** 设根方程 $F(x,p)=0$，$x\in\mathbb R^2$，参数 $p$ 位于小区间 $I_p$。选有理中心 $(x_0,p_0)$、有理半宽 $r_i>0$ 和有理近似逆矩阵 $B$。在矩形 $X=x_0+\prod[-r_i,r_i]$ 上，区间包围

$$T=-BF(x_0,p_0)-BF_p(x_0,I_p)(I_p-p_0)+(I-BF_x(X,I_p))(X-x_0).$$

若 $T$ 严格包含于半宽矩形内部，且

$$\max_i\frac{\sum_j r_j\sup|(I-BF_x)_{ij}|}{r_i}<1,$$

则 $x\mapsto x-BF(x,p)$ 将 $X$ 映入内部并在加权最大范数下压缩。Banach 定理给出唯一不动点；$BF_x$ 可逆（距单位矩阵的算子范数小于 1），所以 $B$ 可逆，不动点即方程根。它还位于 $x_0+T$ 内。所有根处 Jacobian 非奇异，隐函数定理给出局部连续可微根。代码中的普通浮点求根仅提供有理中心；存在性与唯一性均由上述区间条件决定。

**根方程的正规化。** 中段与上段直接使用 $(K,\Delta)$，Jacobian 用 R02 逐项求导；如 $K_a=(h'(a)+K)/(b-a)$、$K_b=(-h'(b)-K)/(b-a)$、$\Delta_a=P_a$。

对角线附近令 $a=m-\sqrt w,b=m+\sqrt w,U=m^2+w$，定义

$$C(t)=\sum_{j\ge0}t^j/(2j)!,\quad S(t)=\sum_{j\ge0}t^j/(2j+1)!.$$

则（记 $t=\lambda^2w,q=16\lambda^2m^2w$）

$$\begin{aligned}K&=e^{-\lambda m}[m\lambda S(t)-C(t)]+4m e^{\lambda(2U-1)}[C(q)+2\lambda U S(q)],\\
\Delta&=4e^{-\lambda m}C(t)+4e^{\lambda(m^2-w)}+2e^{\lambda(2U-1)}C(q)-6-3e^{-\lambda/2}-e^{-\lambda}.
\end{aligned}$$

这些公式来自两指数的和与差、$\cosh\sqrt t=C(t),\sinh\sqrt t/\sqrt t=S(t)$，在 $w=0$ 仍成立。证书检查 $m_w>0,\lambda_w>0$。根包围给出 $m\in[0.14,0.15],w\le0.0013$，故 $a>0,a+b<0.3,b<0.187,ab<0.033$。当 $w>0$ 时，如果 $a\ge s_\dagger$，R11 的支撑不等式已对该根成立，与 $\Delta=K=0$ 矛盾。因此 $a<s_\dagger$。$w=0$ 的根由补充 C8 与 R10 的唯一根一致，且 $db/dw=m_w+1/(2\sqrt w)>0$。

端点附近取 $a=r\delta,b=1/2-\delta$，令 $E_j(x)=\sum_{n\ge0}x^n/(n+j)!$（$j=1,2$），即 $E_1=(e^x-1)/x,E_2=(e^x-1-x)/x^2$，零点取连续值。$v_0=\lambda\delta(3-2\delta)$。归一化 $\widetilde K=K/\delta$ 为

$$\widetilde K=\frac{r e^{-\lambda a}-2r^2\delta e^{\lambda(2a^2-1)}-b e^{-\lambda b}[2+2b\lambda(3-2\delta)E_1(-v_0)]}{b-a}.$$

令 $J_1=-\lambda r,J_2=\lambda,J_3=\lambda rb,J_4=2\lambda r^2\delta,J_5=\lambda(-2+2\delta)$，归一化 $\widetilde\Delta=\Delta/\delta^2$ 为

$$\begin{aligned}\widetilde\Delta={}&-4\lambda r+2\lambda r^2e^{-\lambda}+2\lambda e^{-\lambda/2}\\
&+2J_1^2E_2(J_1\delta)+2e^{-\lambda/2}J_2^2E_2(J_2\delta)+4J_3^2E_2(J_3\delta)\\
&+e^{-\lambda}J_4^2E_2(J_4\delta)+e^{-\lambda/2}J_5^2E_2(J_5\delta).
\end{aligned}$$

验证方法：将五类能量差分别写为 $e^{J_i\delta}-1$，用 $e^x-1=x+x^2E_2(x)$，一次项合并恰给前三项。$\widetilde K$ 来自 $h(b)=b e^{-\lambda b}[2\delta+2b v_0E_1(-v_0)]$。以上公式在 $\delta=0$ 解析延拓。C6 验证 $0<r<0.4$，故 $a+b<1/2,a\le0.06,ab<0.03$；并检查 $\lambda_\delta<0$。此处 $\beta_0/\delta=-\widetilde\Delta_\lambda/(\lambda\widetilde K_\lambda)>0$。定义端点指数 $\lambda_T=\lim_{b\uparrow1/2}\Lambda(b)$，即 $\delta=0$ 的正规化根指数，约为 $9.2899218505$。

中段及上段由 C10 在同一根包围上同时验证 C3 或 C4 的全部支撑、外侧排除条件及 几何与导数条件，即 $a<0.143675,ab<0.033,a+b<1/2,\lambda>6.94223127945824$；若 $a\ge s_\dagger$ 且 $b\le0.23$，R11 的支撑不等式排除该根，若 $b>0.23$，乘积界直接给 $a<0.033/0.23<s_\dagger$。C3、C4 的根包围给出 $K_\lambda>0$ 与 $\Delta_a-\Delta_\lambda K_a/K_\lambda>0$，这里 $K_\lambda$ 指对指数的偏导；于是 Jacobian 行列式 $K_a\Delta_\lambda-K_\lambda\Delta_a<0$。C10 检查 $K_b\Delta_a-K_a\Delta_b<0$，隐式求导得 $\lambda_b>0$。端点正规化的对应行列式及分子符号由 C6 检查，因 $b=1/2-\delta$，仍得 $\lambda_b>0$。对角线区由 $\lambda_w>0,b_w>0$ 得同一单调性。非对角区的 $K$ 正根唯一性来自 R13，(12) 的分母严格正。根的全局拼接将在 R18 完成。$\square$


### 引理 R16（边界支撑的有限系数检查与无限尾部）

**依赖：** R04、R14、R15；C3–C6。固定任一非对角候选边界点 $(a_0,b)$ 和根指数 $\lambda_0$，取 (12) 的 $\beta_0$。定义 $F=F_{a_0,b,\beta_0}$，则由方程与导数定义 $F(\lambda_0)=F'(\lambda_0)=0$。

**有限阶检查。** 对角线附近和中段证书验证 $C_1,\ldots,C_5>0$、$C_6,\ldots,C_9<0$，$C_{11},\ldots,C_{47}>0$；$C_{10}$ 任意。上段与端点证书验证 $C_1>0$ 并逐阶记录 $C_2,\ldots,C_{47}$ 允许符号；以动态规划计算所有可能非零符号序列（最后附加正尾部）的最大变化次数，结果至多两次。对可能为零的系数，选择任一允许正负符号所得序列的最大变化次数，是删除该系数所得变化次数的上界，因此该算法有效。端点使用 $C_n/\delta^2$，$\delta>0$ 时符号相同。

**中段及对角线尾部。** 证书验证 $48a_0>1$ 与 $4(1+a_0b)^{48}>6+3\cdot2^{-48}$。若 $n\ge48$，则 $h_n'(x)=(1-nx)(1-x)^{n-2}-4nx(2x^2)^{n-1}<0$ 对 $x\ge a_0$ 成立，故 $K_n>0$；又跨组矩的四项已超过 $M_n(T)$，故 $d_n>0$。因此 $C_n>0$。

**上段及端点尾部。** 令 $\delta=1/2-b$，则 $h_n(a)\ge0$（$2a^2\le a\le1-a$），并有

$$0\le h_n(b)=(b-B_0)v^{n-1}+B_0(v^{n-1}-B_0^{n-1})\le3n\delta v^{n-1}.$$

理由：$b-B_0=2b\delta\le\delta$；$v-B_0=2\delta(1+b)$，幂差至多 $(n-1)(v-B_0)v^{n-2}$，而 $2B_0(1+b)/v\le3$。另外 $2v+B_0\ge3/2$，由凸性 $2v^n+B_0^n\ge3\cdot2^{-n}$。于是

$$C_n\ge G(n)-3\beta_0 n^2\delta v^{n-1}/d,\qquad G(n)=4Z^n+2u^n-6.$$

$G$ 关于实变量 $n$ 凸且 $G(0)=0$，故 $G(n)/n\ge G(48)/48$；$n v^{n-1}$ 对整数 $n\ge48$ 非增，因为 $v\le0.68$ 且 $v(n+1)/n<1$。若在 $n=48$ 验证 $G(48)>3\beta_0\,48^2\delta v^{47}/d$，则所有高阶 $C_n>0$。这正是 C4 尾部检查；C6 将同一不等式除以 $\delta^2$，并以幂差商消去零因子。端点计算式见下。

**端点矩正规化。** 令 $T_n(u,v)=\sum_{j=1}^{n-1}j u^{j-1}v^{n-1-j}$，它满足 $v^n-u^n-nu^{n-1}(v-u)=(v-u)^2T_n(u,v)$。代入 $a=r\delta$ 可得

$$\begin{aligned}d_n/\delta^2={}&-4nr+2n(1/2)^{n-1}+2r^2T_n(1,u)+4r^2b^2T_n(1,Z)\\
&+2T_n(1/2,v)+(2-2\delta)^2T_n(1/2,B_0)+2^n r^{2n}\delta^{2n-2},\\
K_n/\delta={}&\frac{r u^{n-1}-2^n r^{2n}\delta^{2n-1}-2b v^{n-1}-2b^2(3-2\delta)S_{n-1}(v,B_0)}d.
\end{aligned}$$

首式由各底数的一阶展开得到；$2(1-a)^n+4(1+ab)^n-6$ 的一次合并项为 $-4nr\delta^2$，$2v^n+B_0^n-3(1/2)^n$ 的一次合并项为 $2n(1/2)^{n-1}\delta^2$。第二式用 $h_n(b)=2b\delta v^{n-1}+B_0(v-B_0)S_{n-1}(v,B_0)$；其余项直接除以 $\delta$。这些均为正规化多项式或分母 $d>0$ 的差商，故在 $\delta=0$ 仍有效。尾部的 $G(n)/\delta^2=-4nr+2r^2T_n(1,u)+4r^2b^2T_n(1,Z)$。由这些表达式 C6 检查全部有限系数和尾界。

综上，$e^\lambda F$ 的首系数为正，符号变化至多两次且有一个已知正实双根。R04 给出

$$F_{a_0,b,\beta_0}(\lambda)\ge0\quad(\lambda>0),\quad F=0\Longleftrightarrow\lambda=\lambda_0.\tag{13}$$

$\square$


### 引理 R17（边界外系数单调性）

**依赖：** R03、R14–R16；C3–C6。取边界点 $a_0$，设 $\beta(a)=\beta_0-2(a-a_0)$。对角线和中段，证书覆盖 $a_0\le a\le\min\{b,0.143675,0.033/b\}$（对角线证书使用较宽的 $\min\{b,0.143675\}$），并检查 $\beta>0$ 以及 (11) 对 $2\le n<65$ 严格正。上段与端点，令 $a_1=a_0+\beta_0/2$，证书在 $a_0\le a\le a_1$ 检查 $\beta\ge0$、(11) 严格正；端点使用 (11) 除以 $\delta$ 的正规化式。$n=1$ 的导数为 $2\beta$。

下面给出程序中无限阶尾界的推导；令 $N=65$。

**中段尾界。** 在 $Na>1$ 时 $K_n\ge0$（同 R16），且 $K_n\le(a u^{n-1}+B_0^n)/d$，$K_{n,a}\ge(-na u^{n-2}-4na A_0^{n-1})/d$。令 $q=u/Z,r_A=A_0/Z,r_B=B_0/Z$。将 (11) 除以 $Z^{n-1}$、舍去正项，得到下界

$$4b-2q^{n-1}-2(aq^{n-1}+B_0r_B^{n-1})/d-\beta[n a q^{n-1}/u+4na r_A^{n-1}]/d.$$

C3 检查 $\max(q,r_A,r_B)(N+1)/N\le1$，故所有被减的项从 $n=N$ 起非增；检验 $n=N$ 的下界严格正即覆盖全部 $n\ge N$。

**对角线尾界。** 利用 (10)，设 $U=\max(u,v)$、$B=\max(A_0,B_0)$。多项式系数非负给出 $K_n\le a(n-1)U^{n-2}+2(a+b)nB^{n-1}$；由 $\partial_1S_{n-1}\le(n-1)(n-2)U^{n-3}/2$ 得 $K_{n,a}\ge-a(n-1)(n-2)U^{n-3}/2$。除以 $Z^{n-1}$，以 $q=U/Z,r_B=B/Z$，得到

$$4b-2q^{n-1}-2a(n-1)q^{n-2}/Z-4(a+b)n r_B^{n-1}-\beta a(n-1)(n-2)q^{n-3}/(2Z^2).$$

C5 检查 $\max(q,r_B)((N+1)/N)^2\le1$，并在 $N$ 检查此下界严格正，从而全部高阶成立。该公式在 $a=b$ 仍有效。

**上段及端点尾界。** 因 $Z-u=a(1+b)$，幂差公式得

$$-2u^{n-1}+4bZ^{n-1}\ge4b(n-1)a(1+b)u^{n-2}-4\delta u^{n-1}.$$

此外 $K_n\le a u^{n-1}/d$；R16 的 $h_n(b)$ 上界给出 $K_n\ge-3n\delta v^{n-1}/d$。代入 $K_{n,a}$ 的差商公式，得

$$K_{n,a}\ge[-na u^{n-2}-4na A_0^{n-1}-3n\delta v^{n-1}/d]/d.$$

于是 (11) 除以 $na u^{n-2}$ 的下界为

$$4b(1+b)(1-1/n)-(4\delta+2a/d)u/(na)-\beta/d-4\beta A_0(A_0/u)^{n-2}/d-3\beta\delta v(v/u)^{n-2}/(a d^2).$$

由于 $0\le A_0/u,v/u<1$，从 $n=N$ 起该下界非减。C4 验证 $N$ 阶严格正；C6 代入 $a=r\delta,\beta=\widetilde\beta\delta$ 后验证同一正规化界。C6 对有限阶使用

$$\frac{1}{n\delta}\frac{dC_n}{da}=4br(1+b)S_{n-1}(Z,u)-4u^{n-1}+4rA_0^{n-1}-2(K_n/\delta)+(\beta/\delta)K_{n,a}.$$

它由 (11) 与 $Z-u=r\delta(1+b)$ 直接得到，正规化消去端点的共同因子。

**上段及端点超过 $a_1$ 的区域。** 证书在 $a=a_1$ 检查 $d_n>0$（$7\le n<48$）、$G(48)>0$、$2bZ^6>u^6$。因此 $n\ge48$ 的 $d_n>0$ 由 R16 的凸性尾界得到（此时 $\beta=0$）；$2bZ^6>u^6$ 与 R07 的偏导公式使所有 $n\ge7$ 的矩随 $a$ 继续严格增加。对 $n\le6$ 由 R03。端点条件使用除以 $\delta^2$ 的矩、及 $(2bZ^6-u^6)/\delta=2br(1+b)S_6(Z,u)-2u^6$。故 $a\ge a_1$ 的全部点满足 $P_f>P_f(T)$；也有 $\Delta_\lambda>0$ 对所有 $\lambda>0$ 成立。

结论：在各区段证书覆盖的边界外点 $a>a_0$ 上，或者 $F_{a,b,\beta(a)}(\lambda)>0$ 对所有 $\lambda>0$ 成立（逐阶系数单调且至少第二阶严格增加，结合 (13)），或者已经有 $\Delta_\lambda(a,b)>0$。$\square$


### 定理 R18（连续曲线的拼接与唯一性）

**依赖：** R13、R15–R17；C8、C10。对角线区以 $w$ 为参数，C8 逐个检查相邻根包围的公共端点：在该端点独立得到的根包围位于两个相邻区间各自的压缩映射矩形内部。因此两个局部根由矩形内唯一性相等。检查覆盖 169 个 $w$ 小区间，端点 $w=0$ 的根与 R10 的临界小矩形一致，$w=0.0013$ 的 $b>0.18$。由 $m_w>0$，对角线区 $b$ 连续严格增大，故可改用 $b$ 为参数。

其余区段以 $b$（或 $\delta=1/2-b$）为参数。若同一 $b$ 有来自不同区间的两个已认证根 $(a_0,\lambda_0)$ 和 $(a_1,\lambda_1)$，取 $a_0<a_1$。R15 给出两者均在 $a<s_\dagger,ab<0.033$ 内，故 R17 的外侧不等式适用于 $a_1$；在 $\lambda_1$ 处，$\Delta_{\lambda_1}=K_{\lambda_1}=0$，矛盾。于是 $a_0=a_1$，R13 给出指数相等。同一论证连接相邻 $b$ 区间、对角线与中段的重叠部分、中段与上段、上段与端点区。端点的根由正规化方程连续延拓。所得全局曲线 $A(b),\Lambda(b)$ 连续，局部可微且 $\Lambda'(b)>0$，所以严格递增。其两端为 R10 及 R15 的临界参数。对所有 $b>s_\dagger$，$A(b)<s_\dagger$，$A(b)+b<1/2$，$A(b)b<0.033$。$\square$


### 定理 R19（可实现域的外侧排除与边界势的刚性）

**依赖：** R02、R08、R09、R11、R16–R18。若 $0<a<b$ 是全局极小参数，已知 $a<s_\dagger,ab<0.033$。当 $b>s_\dagger$，R17 排除 $a>A(b)$：将严格支撑不等式对 $\nu$ 积分，(4) 消去固定乘积项，或直接使用矩比较，得到 $P_f>P_f(T)$。若 $a=A(b)$，(13) 积分后，因 $P_f\le P_f(T)$ 且 (4) 成立，非负函数的积分必为零。于是 $\nu$ 集中于 $\{0,\Lambda(b)\}$，即势在正比例与常数项意义下为单 Gaussian 势 $e^{\Lambda(b)t}$。边界点能否成为该单 Gaussian 势的全局极小者，由 R23 排除。$\square$


## 7. 约束全局极小者及精确实现


### 引理 R20（固定深层参数时缩放浅层深度严格下降）

**依赖：** R12。固定 $b\in(0,1/2)$，沿 $h_\lambda(a)=h_\lambda(b)$ 的不等深分支，令 $x=\lambda a,y=\lambda b$，且 $\lambda\ge6.9$。则 $dx/d\lambda<0$。定义

$$J_\lambda(x)=\log x-x+\log(1-q),\quad q=\frac{2x}{\lambda}\exp(-\lambda+x+2x^2/\lambda).$$

这正是 $\log(\lambda h_\lambda(x/\lambda))$。驻点条件为 $J_\lambda(x)=J_\lambda(y)$，且 $J_x(x)>0>J_x(y)$。固定 $x$ 时 $q_\lambda<0$，故 $J_\lambda$ 对指数的偏导严格正（以下写 $\partial_\lambda J$）。

**情形 $b\ge0.3$。** 记 $D_b=1-b-2b^2>0,q_b=2b e^{-\lambda D_b}$。对 $J_\lambda(y)$ 取全导数，

$$\frac d{d\lambda}J_\lambda(y)=1/\lambda-b+D_bq_b/(1-q_b).$$

令 $t=\lambda D_b>0$，有 $tq_b/(1-q_b)<t/(e^t-1)<1$，故全导数小于 $2/\lambda-b<0$（$2/6.9<0.3$）。

**情形 $1/4\le b\le0.3$。** $t\ge0.52\lambda\ge3.588,q_b\le0.6e^{-t}$。$t e^{-t}$ 在 $t\ge1$ 递减，所以 $tq_b/(1-q_b)\le0.6\cdot3.588e^{-3.588}/(1-0.6e^{-3.588})<0.1$（例如由 $e^{3.588}>30$）。乘以 $\lambda$ 后全导数小于 $1-6.9/4+0.1<0$。以上两情形用 $J_x(x)x'+\partial_\lambda J(x)=dJ_\lambda(y)/d\lambda<0$ 及 $\partial_\lambda J(x)>0$ 得 $x'<0$。

**情形 $0<b\le1/4$。** 对 $0<u\le y$，$q$ 作为 $u$ 的函数严格凸且递增，故 $J_{xx}(u)\le-1/u^2\le-1/y^2$。从 $\int_x^y J_x(u)du=0$ 与 $J_x(u)\ge J_x(y)+(y-u)/y^2$，得到

$$J_x(y)\le-(y-x)/(2y^2).$$

设 $A=1/u+1+4u/\lambda$，$B=1+1/\lambda+2u^2/\lambda^2$。由 $q_u=qA,q_\lambda=-qB$，

$$J_{x\lambda}=\frac{qAB}{(1-q)^2}+\frac{q(4u/\lambda^2)}{1-q}.$$

在 $u\le\lambda/4$ 时，$q\le0.5e^{-5\lambda/8}$、$qA\le(2+\lambda)e^{-5\lambda/8}/\lambda$、$B<1.271$、$4u/\lambda^2\le1/\lambda$、$1-q>0.993$。因而

$$0<J_{x\lambda}<\frac{e^{-5\lambda/8}}\lambda(4+1.4\lambda)<\frac2{\lambda^2}\le\frac1{2\lambda^2 b}.$$

中间严格不等式等价于 $\lambda(4+1.4\lambda)e^{-5\lambda/8}<2$，其对数导数 $1/\lambda+1.4/(4+1.4\lambda)-5/8<0$；在 $6.9$ 处成立（例如 $e^{4.3125}>72$，由指数 Taylor 正项截至第 10 阶的和可验）。最后对等值方程求导：

$$J_x(x)x'=bJ_x(y)+\int_x^y J_{x\lambda}(u)du< -b(y-x)/(2y^2)+(y-x)/(2\lambda^2b)=0.$$

故 $x'<0$。$\square$


### 引理 R21（径向导数及其严格单调性）

**依赖：** R01、R02、R10、R12、R13、R20。以 $(z,b)=(ab,b)$ 为坐标，令 $G(z,b,\lambda)=P_\lambda(z/b,b)$。定义

$$\rho_\lambda(a,b)=\frac{e^{-\lambda a(1+b)}(1-q_\lambda(a))}{2b},$$

其中 $q_\lambda(a)=2a e^{-\lambda(1-a-2a^2)}$。由 R01 的 $P_a$ 得

$$G_z=P_a/b=4\lambda e^{\lambda ab}(1-\rho_\lambda(a,b)).\tag{14}$$

沿固定 $b$ 的不等深分支，R20 使 $\lambda a$ 随指数严格下降，故 $a$ 也下降；$D(a)=1-a-2a^2$ 随 $a$ 下降而增加，故 $q_\lambda(a)$ 严格下降。因此 $\rho_\lambda$ 随指数严格增加。

对 $0<a<b\le s_\dagger$，唯一软指数 $\lambda(a,b)>\lambda_\dagger$。因为在 $\lambda_\dagger$ 时 $h$ 的最大点由 R10 为 $s_\dagger$，故 $K_{\lambda_\dagger}(a,b)<0$，R13 的根符号给出所需不等式。该软指数处 $a<x_c(\lambda)$，且 $h'_{\lambda}(1/\lambda)<0$（$\lambda>6.9$ 保证 $1/\lambda<1/2$），所以 $\lambda a<1$。由 $a<b\le s_\dagger<0.144$、$\lambda>6.9$，

$$q_\lambda(a)\le0.288e^{-6.9(1-0.144-2(0.144)^2)}<0.002,$$

$$\rho_\lambda(a,b)>\frac{e^{-1.144}(1-0.002)}{0.288}>1.$$

后两个数字比较可用指数 Taylor 包围直接核验（$e^{6.9(1-0.144-2(0.144)^2)}>144$，$e^{1.144}<3.2$ 即足够）。所以所有小深度不等深纤维极小点的径向导数严格为负。$\square$


### 引理 R22（临界边界的径向导数符号）

**依赖：** R12、R13、R17–R21。对 $s_\dagger<b_0<1/2$，记 $a_0=A(b_0),\lambda_0=\Lambda(b_0),z_0=a_0b_0$。沿固定 $\lambda_0$ 的不等深纤维分支，$b'>b_0$ 对应 $a'<a_0$、$z'<z_0$（R12）。$\Lambda(b')>\lambda_0$，所以由 R13，$K_{\lambda_0}(A(b'),b')<0$，即 $h_{\lambda_0}(A(b'))<h_{\lambda_0}(b')$。在 $[a',b']$ 上 $h_{\lambda_0}$ 至少等于端点值（唯一最大点在中间），因此 $A(b')<a'$。又 $a'<s_\dagger,z'<0.033$，由 R17 在 $K=0$ 的纤维极小点得到 $\Delta_{\lambda_0}(a',b')>0$。所以固定指数的纤维最低能量在每个 $0<z'<z_0$ 上严格高于 $T$，而在 $z_0$ 处恰与 $T$ 等能。

设 $m_{\lambda_0}(z)$ 为固定乘积最低能量。在 $0<z<x_c^2$，R12 的非零导数 (8) 给出光滑分支，链式法则和 $G_b=0$ 得 $m'_{\lambda_0}=G_z$。因 $m(z')>m(z_0)$ 对 $z'<z_0$，左导数 $m'(z_0)\le0$，所以由 (14) 得 $\rho_{\lambda_0}(a_0,b_0)\ge1$。此证明使用边界外排除和指数单调性，不依赖单独的端点径向符号证书。$\square$


### 定理 R23（全部内部点的约束全局唯一性；非对角边界的排除）

**依赖：** R12、R13、R17–R22。设 $(a,b)$ 为 (2) 的任一不等深内部参数。它满足 $a+b<1/2$，因此有唯一软指数 $\lambda=\lambda(a,b)$，且是该指数的固定乘积唯一极小点（R12）。若 $b\le s_\dagger$，R21 给出 $\lambda>\lambda_\dagger,G_z<0$。若 $b>s_\dagger$，$a<A(b)$ 及 R13 给出 $\lambda>\Lambda(b)>\lambda_\dagger$；从边界软指数到目标指数沿固定 $b$ 的左分支存在且连续：$K_\lambda(A(b),b)>0$ 在指数较大时成立，而 $K_\lambda(0,b)<0$，所以存在唯一 $a'<A(b)$ 满足 $h_\lambda(a')=h_\lambda(b)$，由 R12 左支唯一性与隐函数定理得到连续分支。R20–R22 的严格单调性给出目标处 $\rho>1$，故 $G_z<0$。

固定目标指数 $\lambda>\lambda_\dagger$，沿所有不等深纤维最低点讨论能量。若 $\lambda<\lambda_T$，存在唯一 $b_0\in(s_\dagger,1/2)$ 使 $\Lambda(b_0)=\lambda$。在临界乘积 $z_0'=A(b_0)b_0$ 以下，R22 给出严格高于 $T$ 的能量；在 $z_0'$ 处与 $T$ 等能。沿乘积增大的方向 $b'<b_0$。若 $b'>s_\dagger$，则 $\lambda>\Lambda(b')$，由 R13 在候选边界处 $K_\lambda(A(b'),b')>0$，故 $h(A(b'))>h(b')$。唯一峰值性质推出纤维极小参数 $a'<A(b')$（它必在 $h=h(b')$ 的两个根之间）；若 $b'\le s_\dagger$，自动属于小深度内部。于是直到目标乘积 $z=ab<x_c^2$ 的整段纤维最低能量导数均严格负。目标内部参数必位于该严格下降段：若 $b>s_\dagger$ 则 $\lambda>\Lambda(b)$ 蕴含 $b<b_0$，若 $b\le s_\dagger$ 同样成立。故目标能量严格低于 $T$ 且是全部 $ab\le z$ 上的唯一最低值。

若 $\lambda\ge\lambda_T$，则对每个 $b'>s_\dagger$ 都有 $\lambda>\Lambda(b')$，同一峰值论证给出 $a'<A(b')$；$b'\le s_\dagger$ 的点仍属内部。于是沿 $0<z'<x_c^2$ 的所有不等深纤维极小点，径向导数严格负。$z'\downarrow0$ 时 $a'\downarrow0,b'\uparrow1/2$，能量连续趋于 $P_\lambda(T)$，故对任意目标 $z$ 均得到严格低于 $T$ 的唯一约束极小值。两种情形中，$z=0$ 的纤维唯一最低点为 $T$，$0<z'\le z$ 的纤维最低点唯一（R12），从而证明整个约束集合的唯一性，而非仅局部最优性。

此外，边界点 $(A(b_0),b_0)$ 对 $\lambda=\Lambda(b_0)$ 不是全局最低点：沿同一纤维最低分支取稍小的 $b'<b_0$，仍有 $b'>s_\dagger$ 且 $a'<b'$。这些点在内部，径向导数严格负，乘积比 $z_0'$ 稍大，故能量严格低于边界值。结合 R19 的谱集中结论，全部非对角边界均不可实现。$\square$


### 引理 R24a（乘积约束的有限 Gaussian 实现）

**输入：** 非空闭域 $\Omega\subseteq\mathcal D$，目标 $X_0=(a_0,b_0)$ 满足 $0<a_0<b_0<1/2$ 且在 $\Omega$ 内有相对于 $\mathcal D$ 的完整邻域。令 $z_0=a_0b_0$，$G(z,b,\lambda)=P_\lambda(z/b,b)$。给定 $\lambda_0>0$，满足以下四项：

1. $X_0$ 是 $P_{\lambda_0}$ 在 $\Omega\cap\{ab\le z_0\}$ 上的唯一极小点；
2. $G_z(z_0,b_0,\lambda_0)<0$；
3. $G_b(z_0,b_0,\lambda_0)=0$，$G_{bb}(z_0,b_0,\lambda_0)>0$；
4. $\partial_\lambda G_b(z_0,b_0,\lambda_0)>0$。

**输出：** 对充分大的有限 $K$，存在 $\lambda_K,w_K>0$，使

$$f_K(t)=e^{\lambda_Kt}+\frac{w_K}{K}e^{K(t-z_0)}$$

以 $X_0$ 为 $\Omega$ 的唯一全局极小者。

**第一步：精确求解两个驻点方程。** 令硬项对应的族内能量为

$$\frac1K e^{-Kz_0}P_K(z/b,b)=\frac4K e^{K(z-z_0)}+E_K(z,b),$$

其中 $E_K$ 是其余六个点对的和。选取目标的紧矩形邻域，使 $0<a=z/b<b<1/2$ 且 $b$ 有正下界；其余六个内积均非正。在该邻域，$E_K$ 及一、二阶偏导均由常数乘以 $(1+K^2)e^{-Kz_0}$ 控制（链式法则的系数由 $b$ 下界控制），故一致趋于零。

在目标点，径向驻点方程给出

$$w=w_K(\lambda)=-\frac{G_z(z_0,b_0,\lambda)}{4+E_{K,z}(z_0,b_0)}.$$

在 $\lambda_0$ 的一个固定小邻域，分子负且分母正，故 $w>0$ 且 $w_K(\lambda)$ 连同一阶指数导数有界。切向方程为

$$G_b(z_0,b_0,\lambda)+w_K(\lambda)E_{K,b}(z_0,b_0)=0.$$

由输入 3、4，$G_b$ 在 $\lambda_0$ 为零，其指数偏导严格正。因此取足够小的指数闭区间，未扰动方程在两端严格异号并有一致正导数；扰动项及其指数导数一致趋零。对充分大 $K$，介值定理和严格单调性给出唯一根 $\lambda_K$，且 $\lambda_K\to\lambda_0$（对任意更小邻域重复异号论证）。取 $w_K=w_K(\lambda_K)$，得

$$w_K\to w_0=-G_z(z_0,b_0,\lambda_0)/4>0.$$

两个参数精确满足目标处的两个驻点方程。这一步只用一元介值定理，不需要把无限指数作为隐函数定理的参数。

**第二步：所有全局极小点集中到目标。** $P_{f_K}$ 在紧致 $\Omega$ 上取得最小值。目标处硬项能量趋于零，软项趋于 $P_{\lambda_0}(a_0,b_0)$。若一列极小点具有收敛子列，极限乘积大于 $z_0$，则跨组项 $4w_K e^{K(ab-z_0)}/K\to\infty$，与目标试探上界矛盾。因此任何聚点满足 $ab\le z_0$。软势能量在紧域上关于 $\lambda_K\to\lambda_0$ 一致收敛，硬势能量非负，故聚点的软能量不大于目标的软能量。假设中的约束唯一性迫使聚点为目标。由紧致性，全部极小点一致集中到目标，因而充分大 $K$ 时均为内部点。

**第三步：压缩径向位置并建立严格凸性。** 任一内部极小点满足

$$0=G_z(z,b,\lambda_K)+4w_K e^{K(z-z_0)}+w_KE_{K,z}(z,b).$$

由集中性和第一步，$e^{K(z-z_0)}\to-G_z(z_0,b_0,\lambda_0)/(4w_0)=1$，故 $K(z-z_0)\to0$，关于全部极小点一致。取固定的小 $\epsilon>0$，全部极小点及目标位于凸矩形 $[z_0-1/K,z_0+1/K]\times[b_0-\epsilon,b_0+\epsilon]$。在该矩形内，软势 $G_{bb}\ge c>0$（由目标处正切向曲率及连续性），$G_{zz},G_{zb}$ 有界；$E_K$ 的 Hessian 一致趋零；硬跨组项径向二阶导数为 $4w_K K e^{K(z-z_0)}\ge c'K$，其混合及切向二阶导数为零。因而 Hessian 两对角线项为正，且行列式严格正（正乘积至少常数倍 $K$，混合项平方有界）。严格凸性使矩形内的驻点唯一。目标本身是驻点，所有全局极小点也在此矩形并为驻点，故目标恰为唯一全局极小点。

两个系数、两个指数均严格为正，所得 $f_K(1-r/2)$ 作为平方弦长 $r$ 的函数完全单调。目标的唯一性是在 $\Omega$ 上的参数唯一性。$\square$


### 引理 R24b（正方锥的有限 Gaussian 实现）

**输入：** 闭域 $\Omega$、$0<s<1/2$，$S(s)$ 的完整相对邻域保留；$z_0=s^2$。在坐标 $(z,v)$ 中，$a=\sqrt z e^{-v},b=\sqrt z e^v$，记 $G=P_{\lambda_0}$。设 $S(s)$ 是 $P_{\lambda_0}$ 在 $\Omega\cap\{ab\le z_0\}$ 上的唯一极小者，且 $G_z(z_0,0)<0,G_{vv}(z_0,0)>0$。

**输出：** 对充分大的有限 $K$，存在正权 $w_K$ 使 $e^{\lambda_0t}+(w_K/K)e^{K(t-z_0)}$ 唯一实现 $S(s)$。

**证明。** 在 $z>0,v$ 接近 0 的矩形上，采用有符号的 $v$，将允许域按 $v\mapsto-v$ 反射。能量关于 $v$ 为偶函数，原有序参数对应 $v\ge0$。目标的完整相对邻域保留，故反射后的目标是普通内部点。硬项仍分解为 $4e^{K(z-z_0)}/K+E_K(z,v)$，其中其余内积均非正。取紧矩形使 $z$ 远离零且 $a,b\in(0,1/2)$；链式法则给出 $E_K$ 的零至二阶导数一致趋零，估计与 R24a 相同。

在目标处取 $w_K=-G_z(z_0,0)/(4+E_{K,z}(z_0,0))$，充分大 $K$ 时为正，并趋于 $-G_z(z_0,0)/4$。径向导数精确为零；由于整个能量关于 $v$ 偶对称，切向导数也为零。

对任一极小者序列，R24a 第二步的紧致性论证只使用硬项非负、目标试探上界和约束唯一性，因此得到全部极小者集中到 $S(s)$。在反射矩形中，任何极小者均满足普通驻点条件。其径向方程使 $K(z-z_0)\to0$，故全部极小者位于 $|z-z_0|\le1/K$ 的窄矩形。其上 $G_{vv}$ 具有统一正下界，混合导数有界，径向二阶导数由 $4w_K K e^{K(z-z_0)}$ 给出正的线性增长下界。行列式严格正，于是严格凸性给出唯一驻点，即目标。反射域和原有序域的唯一性一致。$\square$


### 定理 R24（内部点的双 Gaussian 精确实现）

**依赖：** R12、R13、R23、R24a。取 (2) 的非对角内部参数 $X_0$。R23 给出 $P_{\lambda_0}$ 在 $ab\le z_0$ 上的唯一约束极小点，及 $G_z<0$。R12 的 (7) 给出 $G_{bb}=P_{vv}/b_0^2>0$，因为固定 $z$ 时 $dv/db=1/b$ 且 $P_v=0$。R02 的 (3) 给出 $G_b=2\lambda(b-a)K_\lambda/b$，因此在唯一软指数 $\lambda_0$ 上 $G_b=0$，$\partial_\lambda G_b=2\lambda_0(b_0-a_0)\partial_\lambda K_{\lambda_0}/b_0>0$（R13）。R24a 的四项输入均满足。取 $\Omega=\mathcal D$，得到两个有限正权 Gaussian 项的唯一实现势。R01 的几何分类使族内唯一性提升为球面五点全等类的唯一性。$\square$


### 定理 R26（单 Gaussian 相变）

**依赖：** R01、R05–R08、R12、R19、R23；证书 C1。首先，单 Gaussian 势没有不等深全局极小者：外侧点已被 R19 排除，边界点由 R23 排除，内部点的唯一软指数满足 $G_z<0$（R23），故不是普通驻点。小深度区域同样由 R21 排除径向驻点。于是任意单 Gaussian 势仅比较 $T$ 和普通正方锥驻点。

若 $0<\lambda<\lambda_*$，令

$$B(\lambda)=2s_*[e^{\lambda(s_*+s_*^2)}+e^{\lambda(s_*+2s_*^2-1)}].$$

$B$ 严格凸，$B(0)=4s_*<1$，$B(\lambda_*)=1$，故 $B(\lambda)<1$。于是 $D_{s_*}(\lambda)=e^{-\lambda s_*}(1-B(\lambda))>0$，$Q'_\lambda(s_*)<0$；唯一正方锥驻点深度大于 $s_*$，由 R08 排除。故 $T$ 唯一全局最低。$\lambda=\lambda_*$ 时，R05 给出唯一普通正方锥驻点 $S(s_*)$，其能量与 $T$ 相等。连续性与紧致性保证存在全局极小者；全部候选已经归约为这两个点，故两者恰为全部极小者。

对 $\lambda_*<\lambda\le\lambda_\dagger$，固定试探点 $S(s_*)$。C1 在 $s_*$ 的有理包围及 $\lambda\in[6.88616,6.942232]$ 上一次验证 $\partial_\lambda\Delta_\lambda(s_*,s_*)<0$。由 $\Delta_{\lambda_*}(s_*,s_*)=0$ 和中值定理，$\Delta_\lambda(s_*,s_*)<0$。普通正方锥驻点是对角线严格凸能量的唯一最小点，其能量至多为此试探点能量，故严格低于 $T$。由候选分类得到正方锥唯一全局最低。

对 $\lambda_\dagger<\lambda<\lambda_T$，取 $b_0$ 使 $\Lambda(b_0)=\lambda$，R23 已构造严格低于 $T$ 的纤维极小点（取 $b'<b_0$ 充分接近）。对 $\lambda\ge\lambda_T$，固定指数的左、右分支存在（R12）；取任意 $b>x_c$ 且足够接近 $1/2$，R23 的递降纤维能量严格低于 $T$。故全部 $\lambda>\lambda_\dagger$ 时 $T$ 失去最优性，唯一全局极小者是正方锥驻点。综上

$$\operatorname{argmin}_{\mathcal D}P_\lambda=\begin{cases}\{T\}&0<\lambda<\lambda_*,\\\{T,S(s_*)\}&\lambda=\lambda_*,\\\{S(s(\lambda))\}&\lambda>\lambda_* .\end{cases}$$

$ s(\lambda)$ 连续，因 $Q''>0$ 且驻点内部。驻点方程给出 $2s e^{\lambda(s+s^2)}\le1$，故 $s(\lambda)\to0$（若沿子列 $s\ge\epsilon>0$，左侧趋无穷）。由介值定理，全部 $0<s<s_*$ 在 $\lambda>\lambda_*$ 的驻点分支上取得，且各为唯一全局极小者。$\square$


### 定理 R27（完整可实现域与边界方程唯一性）

**依赖：** R01、R08、R11、R18–R24、R26。R01 排除 $a=0$ 或 $b=1/2$ 的非三角双锥边界；R08 给出对角线必要范围，R26 给出全部对角线及 $T$ 的实现；R11 给出不等深浅层上界，R19 与 R23 排除非对角外边界及其外部，R24 给出整个内部的精确实现。因此 (2) 成立。

此外，方程 (1) 在 $0<a<b,a+b<1/2,a<s_\dagger,ab<0.033$ 的相关参数域内唯一确定 $A(b)$：对于 $a>A(b)$，R17 在 $K=0$ 处强制 $\Delta>0$；对于 $a<A(b)$，R23 在唯一软指数处强制 $\Delta<0$；边界 $a=A(b)$ 恰为等号，指数由 R13 唯一确定。取 $b=s_\dagger$ 且 $a\uparrow b$ 的内部点序列，R24 证明不等深深度上确界确为 $s_\dagger$；固定 $b>s_\dagger$ 时令 $a\uparrow A(b)$ 同理得到每个外边界点的锐性。$\square$


## 8. 正方锥局部稳定性及删除集嵌套


### 引理 E1（临界指数）

令 $u=\lambda s$、$p=1+s$、$q=1/s-1-2s$，定义

$$\widehat K_s(u)=u-1+4s(1+2su)e^{-qu},\qquad \widehat D_s(u)=1-2s(e^{pu}+e^{-qu}).$$

它们分别是 R02 的 $k_\lambda(s)$ 与 R05 的径向驻点核除以 $e^{-\lambda s}$ 后的表达式。对于 $0<s\le0.158$，$\widehat K_s(0)=4s-1<0$，$\widehat K_s(1)>0$，且

$$\partial_{uu}\widehat K_s=4s q\,[q(1+2su)-4s]e^{-qu}>0\quad(u\ge0).$$

故 $\widehat K_s$ 在 $(0,1)$ 有唯一根 $u_c(s)$，根处 $\partial_u\widehat K_s>0$。由于 $\widehat K_s$ 对深度严格递增（此处求导时固定 $u$），隐函数定理给出 $u_c'(s)<0$。记 $\kappa(s)=u_c(s)/s$。

存在唯一 $s_b\in[0.15777882923426,0.15777882923428]$ 使 $\widehat D_{s_b}(u_c(s_b))=0$，且 $\widehat D_s(u_c(s))>0$ 对 $0<s<s_b$ 成立。证明：当 $s\le0.155$，$\widehat K_{0.155}(0.99)<0$，故 $u_c(s)>0.99$，从而 $2s(e^{pu_c}+e^{-qu_c})<0.985856<1$。当 $0.155\le s\le0.158$，根位于 $[0.993,1]$。记 $p=1+s,q=1/s-1-2s,e=e^{-qu},e_p=e^{pu}$。偏导数为

$$\begin{aligned}\widehat K_u&=1+4s[2s-q(1+2su)]e,\\\widehat K_{s,\mathrm{partial}}&=4(1+4su)e+4s(1+2su)(1/s^2+2)ue,\\\widehat D_u&=-2s(pe_p-qe),\\\widehat D_{s,\mathrm{partial}}&=-2(e_p+e)-2s[ue_p+(1/s^2+2)ue].\end{aligned}$$

沿根分支 $u_c'=-\widehat K_{s,\mathrm{partial}}/\widehat K_u$，故全导数为 $\widehat D_{s,\mathrm{partial}}-\widehat D_u\widehat K_{s,\mathrm{partial}}/\widehat K_u$。证书 D1 在该矩形验证此式严格负，并对 $s_b$ 包围的两个端点分别包围 $u_c(s)$，验证 $\widehat D$ 异号。介值定理和严格单调性给出唯一交点。

因此

$$s_b=0.1577788292342675\ldots,\qquad \lambda_b=\kappa(s_b)=6.302371340489782\ldots.$$

正方锥能量 $Q_\lambda(s)=P_\lambda(s,s)$ 满足 $Q'_{\kappa(s)}(s)=-4\kappa(s)e^{-u_c(s)}\widehat D_s(u_c(s))<0$ 对 $s<s_b$ 成立；在 $s_b$ 处等于零。


### 引理 E2（全部完全单调势的稳定性上界）

若保留正方锥的径向扰动及固定乘积的对称性破缺扰动，局部极小者 $S(s)$ 满足

$$\int\lambda e^{-\lambda s} \widehat D_s(\lambda s)d\nu=0,\qquad \int\lambda e^{-\lambda s}\widehat K_s(\lambda s)d\nu\ge0.$$

证明 $s\le s_b$，并证明 $s=s_b$ 时正指数谱只能集中于 $\lambda_b$。

令 $u_b=u_c(s_b)$、$\gamma=-\partial_u\widehat K_{s_b}(u_b)/\partial_u\widehat D_{s_b}(u_b)$，其中 $\gamma\in(0.850,0.851)$。定义

$$F_s(u)=\widehat K_s(u)+\gamma \widehat D_s(u)=u-1+\gamma-2s\gamma e^{pu}+2s(2-\gamma+4su)e^{-qu}.$$

在 $s=s_b$，$F(u_b)=F'(u_b)=0$，$F(0)=(4s_b-1)(1-\gamma)<0$。令 $A=q^2(2-\gamma)-8sq$，$B=4sq^2$。则

$$F''(u)=2se^{-qu}[A+Bu-\gamma p^2 e^{(p+q)u}].$$

区间计算给出 $A>0$、$B-(p+q)A<0$、$F''(u_b)<0$。因而 $(A+Bu)e^{-(p+q)u}$ 在 $[0,\infty)$ 严格递减，$F''$ 至多一次从正号转为负号。$F'$ 在转折前递增、转折后递减；$u_b$ 是严格局部最大点且位于递减段。因此 $F$ 在 $[0,u_b]$ 的最大值取在端点之一，在 $u>u_b$ 时严格下降。故 $F\le0$，唯一零点为 $u_b$。

对于 $s_b<s\le0.185$，仍取上述固定 $\gamma$。先处理 $u\ge0.4$。固定 $u$ 求导得到

$$\partial_s F_s=-2\gamma(1+su)e^{pu}+[2(2-\gamma)+16su+2s(2-\gamma+4su)(1/s^2+2)u]e^{-qu}.$$

利用 $s\in[0.1577,0.185]$ 与 $\gamma\in(0.850,0.851)$，括号内常数项、一次项系数、二次项系数分别不超过 $2.3,18.6,8.6$。例如一次项系数至多 $16(0.185)+2(1/0.1577+2\cdot0.185)(2-0.850)<18.6$；二次项系数为 $8(1+2s^2)<8.6$。故

$$\partial_sF_s\le-2\gamma e^{pu}+(2.3+18.6u+8.6u^2)e^{-qu}<0.$$

最后一步由 $p+q=1/s-s>5.07$：多项式乘以 $e^{-5.07u}$ 在 $u\ge0.4$ 上严格递减（对数导数至多 $2/u-5.07<0$），证书 D1 检查其在 $u=0.4$ 的值小于 $1.7<2\gamma$。因此 $F_s(u)<F_{s_b}(u)\le0$。

再处理 $0\le u\le0.4$。仍令 $A=q^2(2-\gamma)-8sq,B=4sq^2$。D1 在整个 $s\in[0.1577,0.185]$ 上一次验证 $A>0$、

$$A>\gamma p^2,\qquad (A+0.4B)e^{-0.4(p+q)}>\gamma p^2.$$

函数 $\log(A+Bu)-(p+q)u$ 的二阶导数为 $-B^2/(A+Bu)^2<0$，故其区间最小值取于端点。两个端点不等式因此推出 $F_s''(u)>0$ 对整个 $[0,0.4]$ 成立。$F_s(0)=(4s-1)(1-\gamma)<0$；上一步给出 $F_s(0.4)<0$。凸函数不高于端点连线，故 $F_s<0$。这里一个深度区间的端点不等式替代二维深度—指数网格。

对于 $0.185\le s\le0.262$，改取 $\gamma=1$。证明 $\widehat K_s+\widehat D_s<0$ 等价于证明

$$J_s(u)=2s e^{(p+q)u}-u e^{qu}-2s(1+4su)>0\quad(u>0).$$

其常数项为零，一阶系数为 $1-10s^2>0$。对于 $n\ge2$，系数为 $[2s(p+q)^n-nq^{n-1}]/n!$。令 $r=(p+q)/q=(1-s)/(1-2s)$。由 $r'=(1-2s)^{-2}>0$，得 $r\ge1.293$，$2s(p+q)=2(1-s^2)\ge1.862712$。序列 $n/(1.293)^{n-1}$ 从 $n=4$ 后严格递减，前面各项的最大值小于 $1.851$。故全部系数严格正。

当 $s\ge0.262$ 时，固定 $s=0.262$，函数 $2s(e^{pu}+e^{-qu})$ 严格凸。D1 验证其导数在 $u=0.167$ 为负、在 $u=0.169$ 为正，并验证该函数在整个 $[0.167,0.169]$ 上的区间下界大于 1。故全部 $u\ge0$ 上的最小值大于 1。原始径向核 $e^{-\lambda s}-2s(e^{\lambda s^2}+e^{\lambda(2s^2-1)})$ 随 $s$ 严格下降，所以径向驻点条件不成立。

对前述支撑不等式乘以 $\lambda e^{-\lambda s}$ 并积分，即得到 $s>s_b$ 时局部稳定性条件矛盾。$s=s_b$ 时由唯一零点与正测度积分的刚性得到 $f(t)=C_0+C_1e^{\lambda_bt}$，$C_1>0$。区间计算接口为 D1：`deletion/check_stability.py`。


对 $s\in[s_\dagger,s_b]$，定义

$$F(s;X)=P_{\kappa(s)}(X)-Q_{\kappa(s)}(s),\quad H_s=\{X=(a,b)\in\mathcal D:ab<s^2,\ F(s;X)<0\}.$$

$F_s$ 表示保持构型 $X$ 固定时的深度导数。每个 $H_s$ 是 $\mathcal D$ 的相对开集。


### 引理 N1（坐标与微分公式）

**输入：** R01、R02、E1。设

$$z=ab,\quad w=(b-a)^2/4,\quad m=(a+b)/2=\sqrt{z+w},\quad d=s^2-z.$$

令 $G(z,w,\lambda)=P_\lambda(m-\sqrt w,m+\sqrt w)$。由指数和公式得到

$$G(z,w,\lambda)=4e^{-\lambda m}\cosh(\lambda\sqrt w)+4e^{\lambda z}+2e^{\lambda(2z+4w-1)}\cosh(4\lambda m\sqrt w).$$

当 $z>0$ 时，$G$ 在 $w=0$ 附近实解析，因为 $\cosh\sqrt x=\sum_{n\ge0}x^n/(2n)!$。临界方程和 R02 给出 $G_w(s^2,0,\kappa(s))=0$。由 $Q_\lambda(s)=G(s^2,0,\lambda)$ 得 $Q'_\lambda(s)=2sG_z(s^2,0,\lambda)$。

设 $L=-\kappa'(s)>0$，$c=-G_z(s^2,0,\kappa(s))\ge0$。链式法则给出

$$F_s=-L\,[G_\lambda(z,w,\lambda)-G_\lambda(s^2,0,\lambda)]+2sc,\qquad \lambda=\kappa(s).\tag{2.1}$$

若 $d>0$ 且 $b\le s$，R01 的 $P_{aa},P_{bb},P_{ab}>0$ 与 $P_a(s,s)=P_b(s,s)=Q_\lambda'(s)/2\le0$ 给出 $F>0$。具体地，从 $(a,b)$ 沿坐标方向增至 $(s,s)$，每一非平凡线段上相应偏导严格负，故能量严格下降。若 $d>0$，则 $a<s$。所以检验 $d>0,F\le0$ 时仅需处理 $a<s<b\le1/2$。


### 引理 N2（对角线邻域的解析判据）

**输入：** N1。固定 $s$，考虑 $0<d\le0.0003$、$0\le w\le0.0002$。在从 $(s^2,0)$ 到 $(s^2-d,w)$ 的线段上，假设有常数界

$$G_{zz}\ge A>0,\quad G_{zw}\le B,\quad G_{ww}\ge C>0,\quad G_{\lambda z}\le D,\quad G_{\lambda w}\ge E>0,$$

其中 $B>0$。所有导数在固定 $\lambda=\kappa(s)$ 时计算。Taylor 公式的积分余项给出

$$F\ge cd+\tfrac12Ad^2-Bdw+\tfrac12Cw^2.\tag{2.2}$$

若 $F\le0$，则 $w>0$，并由 $c\ge0$ 得 $r=d/w\le R=2B/A$。再将 (2.2) 除以 $d$：

$$c\le Bw-\tfrac12Ad-\tfrac12Cw^2/d.$$

沿同一线段积分 $G_\lambda$ 的一阶导数，得到 $G_\lambda(z,w,\lambda)-G_\lambda(s^2,0,\lambda)\ge-Dd+Ew$。代入 (2.1)，除以 $w>0$，得

$$F_s/w\le-LE+2sB+(LD-sA)r-sC/r.$$

由于 $0<r\le R$，从而

$$F_s/w\le -LE+2sB+\max(0,LD-sA)R-sC/R.\tag{2.3}$$

因此，(2.3) 右侧严格负是整个邻域内 $F\le0\Rightarrow F_s<0$ 的充分条件。此判据避免直接求值四阶小量。


### 引理 N3（邻域区间证书）

**输入：** E1、N2。以有理区间 $[0.14367432,0.15777883]$ 覆盖 $[s_\dagger,s_b]$，按宽度至多 $0.00005$ 等分为 283 段。每个区间 $I=[s_-,s_+]$ 上，令 $u(s)=s\kappa(s)$，$q=1/s-1-2s$，

$$K(s,u)=u-1+4s(1+2su)e^{-qu}.$$

E1 给出 $u'(s)<0$ 和 $K_u>0$ 于根处。分别求两端根的有理包围并检验异号，得到整个 $I$ 的 $u$ 包围和

$$\kappa=u/s,\qquad L=K_s/(sK_u)+u/s^2.$$

在矩形 $z\in I^2-[0,0.0003],\ w\in[0,0.0002]$ 上计算 N2 的五个导数界。详细计算采用 $C_0(x)=\cosh\sqrt x$：若 $J=e^{A_0}C_0(B_0)$，则

$$J_{ij}=e^{A_0}\big[(A_{0,i}A_{0,j}+A_{0,ij})C_0+(A_{0,i}B_{0,j}+A_{0,j}B_{0,i}+B_{0,ij})C_0'+B_{0,i}B_{0,j}C_0''\big].$$

代入 N1 的三项能量公式。对 $0\le x\le1$，$C_0^{(j)}$ 采用 $n=0,\ldots,12$ 对应的导数级数及正余项区间 $[0,10^{-20}]$，$j=0,1,2$；余项由首项和几何级数界定。程序 `check_local.py` 对每段验证 $A,B,C,E>0$ 及 (2.3) 严格负，最大上界小于 $-4.05$。由 N2 得对角线邻域的严格导数结论。


### 引理 N4（其余区域的有限区间覆盖）

**输入：** N1、N3。使用变量 $(s,d,w)$ 的长方体

$$[0.1436743199999999,0.1577788300000001]\times[0,0.025]\times[0,0.0625]$$

的向外二进制包围，覆盖所有待检验点。实际可行条件为 $s\in[s_\dagger,s_b]$、$d>0$、$z=s^2-d\ge0$、$a=m-\sqrt w\ge0$、$s<b=m+\sqrt w\le1/2$。另有 $d\le2s\sqrt w$，因为 $b\ge s$ 且 $z\ge0$。对于每个盒子，先通过这些必要条件排除不相交的盒子；满足 N3 邻域条件的盒子直接通过。

其余盒子计算 $F,F_s$。为避免近对角线的指数差抵消，令 $r=\sqrt w$、$\delta=m-s=(w-d)/(m+s)$。将能量差写为三项之和，每项形如

$$c_0e^{\lambda p}[e^{\lambda q}\cosh(\lambda h)-1],$$

对应的 $(c_0,p,q,h)$ 分别为 $(4,-s,-\delta,r)$、$(4,s^2,-d,0)$、$(2,2s^2-1,4w-2d,4mr)$。利用

$$e^{\lambda q}\cosh(\lambda h)-1=\operatorname{expm1}(\lambda q)+2e^{\lambda q}\sinh^2(\lambda h/2)$$

进行区间求值。对 $\lambda$ 求导得到

$$c_0e^{\lambda p}\big[p(e^{\lambda q}\cosh(\lambda h)-1)+e^{\lambda q}(q\cosh(\lambda h)+h\sinh(\lambda h))\big].$$

求和后以 (2.1) 或 $F_s=-L F_\lambda-Q_\lambda'(s)$ 求固定 $X$ 的深度导数，其中 $F_\lambda$ 表示两个能量的指数偏导之差。

区间下界 $F>0$ 或区间上界 $F_s<0$ 即通过。自然区间不足时，若全盒满足 $z>0,w>0$，还使用中心形式。此时在 $(s,d,w)$ 坐标中的三个导数为

$$\partial_dF=-(P_a+P_b)/(2m),\quad \partial_wF=(P_a+P_b)/(2m)+(P_b-P_a)/(2r),\quad \partial_sF|_{d,w}=F_s+(s/m)(P_a+P_b).$$

用整个盒子的导数包围与中心值计算 Taylor 一阶区间；下界严格正即通过。剩余盒子二分，优先选择最大缩放宽度（$s$ 的宽度乘以 $1/4$，其余保持原宽度）。程序使用二进制端点及逐步 `nextafter` 向外舍入。指数函数采用 $x/16$ 的 24 阶 Taylor 多项式加上绝对余项 $[-2^{-79},2^{-79}]$，随后四次平方；调用范围为 $|x|\le16$，因此 Taylor 余项 $e/25!<2^{-79}$。小参数的 `expm1` 同样用 24 阶 Taylor 和该余项包围。浮点假设为 IEEE 754 binary64 的基本运算、平方根和 `nextafter`，编译禁用 fast-math 与乘加收缩。

`check_outer.cpp` 实际访问 241457 个盒子，其中 4779 个由可行性排除，962 个由 N3 处理，45970 个由自然区间的 $F>0$ 处理，15693 个由 $F_s<0$ 处理，53325 个由中心形式的 $F>0$ 处理；其余为发生二分的父盒。最大二分深度为 43。所有叶盒通过。

结合 N1、N3，得到

$$\boxed{ab<s^2,\ F(s;X)\le0\ \Longrightarrow\ F_s(s;X)<0\qquad(s_\dagger\le s\le s_b).}\tag{2.4}$$


### 定理 N5（包含关系）

**输入：** N4。若 $s_\dagger\le s_1<s_2\le s_b$，$ab<s_1^2$ 且 $F(s_1;X)\le0$，则 $F(s_2;X)<0$。

**证明。** 固定 $X$，在整个 $[s_1,s_2]$ 上 $ab<s^2$ 恒成立。若初值为零，(2.4) 使右侧充分小邻域内的函数值严格负；若初值负，由连续性同样得严格负区间。若此后存在非负值，令 $s'$ 为首次回到零的位置，则左侧值严格负，左导数非负。由于 $F$ 可微，$F_s(s';X)\ge0$，与 (2.4) 矛盾。证毕。

特别地，$H_{s_1}\subseteq H_{s_2}$。若要得到严格包含，可注意 $F(s_\dagger;T)=0$ 且 $ab(T)=0$，由上面的结论 $F(s;T)<0$ 对 $s>s_\dagger$ 成立。对任一 $s>s_\dagger$，沿 $X=(0,b)$ 从 $T$ 连续移至 $b=s$，终点能量差严格正（N1）。介值定理给出 $ab=0,F(s;X)=0$ 的边界点，其在更大的 $s$ 处严格进入次水平集。当 $s_1=s_\dagger$ 时直接取等能点 $T$，同样由严格进入性质得到下一步结论。故 $H_{s_1}\subsetneq H_{s_2}$。而且沿轴 $a=0$，能量随 $b\in(0,1/2)$ 严格下降：$P_b=-2f'(-b)+4bf'(2b^2-1)<0$，因为 $2b^2-1\le-b$。因此可在上述等能点向较小 $b$ 移动一小段，使 $F(s_1;X)>0$ 而 $F(s_2;X)<0$。连续性给出一个具有正面积的相对开邻域包含于 $H_{s_2}\setminus H_{s_1}$。故 $|H_{s_2}|>|H_{s_1}|$。

最重要的强化是：较小深度的等能竞争者同样被最大深度的严格次水平集包含，只要其乘积严格小于该深度的平方。这消除了此前为严格约束唯一性而引入正余量的需要。


## 9. 两种删除方案的统一充分性


### 引理 U1（临界正方锥附近的精确实现）

**依赖：** E1、R02、R12、R13、R24a、R24b。设 $\Omega$ 为非空闭域，$s_\dagger\le s<s_b$，$S(s)$ 的完整相对邻域保留。假设 $S(s)$ 是临界软势 $P_{\kappa(s)}$ 在 $\Omega\cap\{ab\le s^2\}$ 上的唯一极小者。则 $S(s)$ 由有限双 Gaussian 势唯一实现，且对每个充分小的 $v>0$，$X_v=(se^{-v},se^v)$ 也由有限双 Gaussian 势唯一实现。

证明。令 $z_0=s^2$，采用 $(z,v)$ 坐标。E1 给出 $G_z(z_0,0,\kappa(s))<0$。选定小矩形 $U$，使目标邻域完整保留，并使 $G_z<0$ 在该矩形及临界指数的小邻域内统一成立。对任何指数列 $\lambda_j\to\kappa(s)$，能量 $P_{\lambda_j}$ 在紧约束集上一致收敛。若相应约束极小点无法集中到 $S(s)$，可取距目标有正下界的收敛子列。将其极小不等式与试探点 $S(s)$ 的能量比较取极限，所得聚点也是临界约束极小者，与唯一性矛盾。因此指数足够接近临界值时全部约束极小点均进入 $U$ 的较小内部矩形。若其 $z<z_0$，保持 $v$ 不变增大 $z$ 一小段，仍处于 $U\cap\{z\le z_0\}$，严格负的 $G_z$ 使能量下降，矛盾。故所有约束极小点满足 $z=z_0$。

对充分小的 $v>0$，R13 给出 $X_v$ 的唯一软指数 $\lambda_v$。$K_\lambda(se^{-v},se^v)$ 在 $(v,\lambda)=(0,\kappa(s))$ 光滑，且指数偏导为正（E1 的单根条件）。隐函数定理给出 $\lambda_v\to\kappa(s)$；其正根唯一性与 R13 一致。R12 给出该指数在 $z=z_0$ 上的唯一有序极小者 $X_v$。由前段证明，其同时为整个约束域的唯一极小者；其径向导数严格负，固定乘积曲率严格正（R12）。在 $(z,b)$ 坐标中，固定乘积切向导数的指数偏导严格正，公式与 R24 相同。R24a 使 $X_v$ 成为有限双 Gaussian 势在 $\Omega$ 上的唯一极小者。

对于 $S(s)$ 本身，选择略大于 $\kappa(s)$ 的指数 $\lambda$。E1 的 $\widehat K_s$ 根后正号给出 $k_\lambda(s)>0$。R12 因此给出固定乘积上的唯一正方锥极小者；其切向二阶导数 $4\lambda s k_\lambda(s)>0$。同一集中论证使 $S(s)$ 成为约束唯一极小者，径向导数仍严格负。应用 R24b 即得到有限双 Gaussian 势的精确实现。$\square$


### 引理 U2（严格次水平集删除后的内部深度）

**依赖：** R27、N5、U1。设 $t\in(s_\dagger,s_b]$，闭域 $\Omega\subseteq\mathcal D\setminus H_t$，且对于每个 $0<s<t$，$S(s)$ 的完整相对邻域包含于 $\Omega$。则

$$\{S(s):0<s<t\}\subseteq\mathcal R(\Omega)\cap C(\Omega).$$

证明。若 $s<s_\dagger$，主定理提供 $S(s)$ 和趋于该点的非对角唯一极小构型。充分接近时这些点均保留，原势在子集上仍实现原极小者。若 $s_\dagger\le s<t$，对任一 $Y\in\Omega$ 且 $ab(Y)<s^2$，N5 将 $F(s;Y)\le0$ 推为 $F(t;Y)<0$，即 $Y\in H_t$，与保留条件矛盾。故 $F(s;Y)>0$。对于 $ab(Y)=s^2$，R12 给出临界指数的唯一有序极小者 $S(s)$。所以 $S(s)$ 为约束唯一极小者，U1 给出其实际实现及不等深实现者的连续逼近。$\square$


### 定理 N6（推论一的充分性）

**依赖：** E1、E2、R12、U2。令 $H_*,\Omega_*$ 如推论一。

若 $ab\ge s_b^2$，R12 给出 $\lambda_b$ 在固定乘积上的唯一有序极小者为 $S(\sqrt{ab})$。又 $Q_{\lambda_b}'(s_b)=0$、$Q_{\lambda_b}''>0$，故此类点能量至少为 $Q_{\lambda_b}(s_b)$。于是 $H_*=H_{s_b}\subset\{ab<s_b^2\}$。$H_*$ 相对开，补集紧致。对角线能量严格凸且在 $s_b$ 取唯一最低值，故完整对角线保留；$s\ne s_b$ 时能量具有严格正间隙，由连续性得到完整保留邻域。

U2 取 $t=s_b$，给出全部 $0<s<s_b$ 的正方锥及不等深逼近。$S(s_b)$ 由定义中的单 Gaussian 势实现；$C(\Omega_*)$ 闭，令 $s\uparrow s_b$ 得端点也属于该闭包。对 $s>s_b$，完整邻域保留，E2 排除局部极小性。$s=0$ 与 $s=1/2$ 由 R01 的对角线端点导数排除。故 $\mathcal R(\Omega_*)\cap\{a=b\}=\{S(s):0<s\le s_b\}\subset C(\Omega_*)$。$\square$

单势 $P_{\lambda_b}$ 在 $\Omega_*$ 上的全部极小点恰为等能线 $P_{\lambda_b}=Q_{\lambda_b}(s_b)$：补集定义给出能量下界，$S(s_b)$ 达到该下界。


## 10. 不等深逼近序列的谱极限


### 引理 F1（归一化、径向位置及谱紧性）

**输入：** R01。设闭域 $\Omega$ 保留对角线区间 $S([0,L])$，其中 $0<L<1/2$。设 $X_n=(a_n,b_n)\in\mathcal R(\Omega)$，$a_n<b_n$，且 $X_n\to S(t)$，其中 $0<t\le L$，$t_n=\sqrt{a_nb_n}\le L$。取实现势 $f_n$，以正比例缩放使 $f_n'(0)=1$，并记

$$g_n(x)=f_n'(x)=\int_{[0,\infty)}e^{\lambda x}\,d\rho_n(\lambda).$$

其中 $d\rho_n=\lambda\,d\nu_n$，为概率测度。减去常数后能量差的积分核使用 $(e^{\lambda x}-1)/\lambda$，在 $\lambda=0$ 处延拓为 $x$。在 $x\le0$ 有 $0<g_n(x)\le1$。

令 $r_n$ 为 $Q_{f_n}$ 在 $[0,L]$ 上的唯一极小点。由 R01，

$$Q_{f_n}''(s)=4g_n'(-s)+8[g_n(s^2)+g_n(2s^2-1)]+16s^2g_n'(s^2)+32s^2g_n'(2s^2-1)\ge8.$$

当 $s\in[0,L]$ 时，强凸性和区间极小点的一阶条件给出 $Q_{f_n}(s)-Q_{f_n}(r_n)\ge4(s-r_n)^2$。具体地，对 $r_n$ 积分二阶导数，所得一阶项 $Q_{f_n}'(r_n)(s-r_n)\ge0$，该符号在两个区间端点亦成立。

$S(t_n)$ 与 $X_n$ 的正内积项相同，均为 $4f_n(a_nb_n)$，其余内积均非正。由于 $g_n\le1$ 于非正区间，均值定理给出

$$\epsilon_n=Q_{f_n}(t_n)-P_{f_n}(X_n)\longrightarrow0.$$

$X_n$ 为全局极小者，$S(t_n)$ 与 $S(r_n)$ 均保留，所以 $0\le Q_{f_n}(t_n)-Q_{f_n}(r_n)\le\epsilon_n$。由强凸性得 $r_n\to t$。

对充分大的 $n$，$r_n>0$。若 $r_n<L$，则 $Q_{f_n}'(r_n)=0$；若 $r_n=L$，则左侧导数 $Q_{f_n}'(r_n)\le0$。两种情形均给出

$$2r_n g_n(r_n^2)\le g_n(-r_n)-2r_ng_n(2r_n^2-1)\le1.$$

因此有统一的指数矩界 $\int e^{\lambda r_n^2}d\rho_n\le1/(2r_n)$。因 $r_n\to t>0$，对充分大的 $n$，$r_n\ge t/2$，Markov 不等式给出测度尾部上界 $(1/t)e^{-M t^2/4}$ 于 $\lambda>M$。概率测度序列紧，存在弱收敛子列 $\rho_n\rightharpoonup\rho$，其极限仍为概率测度。


### 引理 F2（极限谱的三类不等式）

**输入：** F1、R02。沿上述弱收敛子列，有

$$\int D_t(\lambda)\,d\rho\ge0,\qquad \int k_\lambda(t)\,d\rho\le0.\tag{F5}$$

并且对每个保留构型 $Y=(a,b)\in\Omega$ 且 $ab<t^2$，

$$\int_{[0,\infty)}\frac{Q_\lambda(t)-P_\lambda(Y)}{\lambda}\,d\rho\le0.\tag{F6}$$

被积函数在零指数处取连续延拓。

**径向不等式。** 对每个固定 $M$，利用紧支撑连续截断函数逼近 $e^{\lambda t^2}$，由弱收敛及 $r_n\to t$ 得 $\int e^{\lambda t^2}d\rho\le\liminf g_n(r_n^2)<\infty$。非正且严格远离零的内积处，$e^{\lambda x}$ 及其随位置的有限阶导数一致衰减，故 $g_n(-r_n)\to\int e^{-\lambda t}d\rho$、$g_n(2r_n^2-1)\to\int e^{\lambda(2t^2-1)}d\rho$。将 F1 的径向导数不等式取极限，得到 (F5) 的第一式。

**切向不等式。** 令 $v_n=\tfrac12\log(b_n/a_n)>0$，于是 $a_n=t_ne^{-v_n}$、$b_n=t_ne^{v_n}$，$v_n\to0$。由于同乘积的 $S(t_n)$ 保留，$P_{f_n}(a_n,b_n)-Q_{f_n}(t_n)\le0$。在 $(t_n,v)=(t,0)$ 的固定小邻域内，非交叉的六项内积均严格为负且一致远离零。对这些项，$g_n$ 的各阶导数由 $\sup_{\lambda\ge0}\lambda^j e^{-c\lambda}<\infty$ 统一控制。对不对称变量 Taylor 展开，交换对称性给出一次项为零，R02 给出二次导数 $4t_n\int k_\lambda(t_n)d\rho_n$。三阶余项统一为 $O(v_n^3)$。将能量差除以 $2t_nv_n^2>0$ 并取极限，得到 (F5) 的第二式。此论证使用同乘积的对角线构型作为比较对象，因而同样适用于人为边界上的极小者。

**全局能量不等式。** 对任意 $Y\in\Omega$，有 $Q_{f_n}(r_n)-P_{f_n}(Y)\le\epsilon_n$。若 $ab(Y)<t^2$，充分大的 $n$ 满足 $ab(Y)<r_n^2$。相应积分核绝对值在 $\lambda>M>0$ 上至多为 $20e^{\lambda r_n^2}/\lambda$。F1 的指数矩界将该尾部积分统一控制为 $O(1/M)$。在每个有限指数区间上，积分核连同其零指数连续延拓随 $r_n\to t$ 一致收敛。使用连续截断、弱收敛及尾部界，得到 (F6)。

以下记极限势为

$$\bar f(x)=\int_{[0,\infty)}\frac{e^{\lambda x}-1}{\lambda}\,d\rho\qquad(x\le t^2).$$

它在所列内积范围内有限。对于 $-1\le x\le t^2$，零指数积分核取 $x$，而正指数核的绝对值由 $e^{\lambda t^2}$ 控制（使用 $(e^{\lambda x}-1)/\lambda=\int_0^x e^{\lambda u}du$）。该控制函数可积，故支配收敛定理给出 $\bar f$ 在闭区间 $[-1,t^2]$ 上连续。对任何全段乘积小于 $t^2$ 的水平或垂直线段，$P_{\bar f}$ 严格坐标凸，理由是 R01 对每个正指数的势 $e^{\lambda x}/\lambda$ 给出严格坐标凸性；零指数核 $x$ 同样有 $P_{aa}=P_{bb}=4$。正测度积分保留严格凸性。沿轴 $a=0$，对 $0<b<1/2$ 有 $P_{\bar f,b}<0$，因为逐核的导数为 $-2g(-b)+4b g(2b^2-1)\le-2(1-2b)g(-b)<0$。


## 11. 径向等能支撑不等式与自然消融的最小性


### 引理 F3（径向指数与等能构型的范围）

**输入：** R01、R12、E1。对 $s\in[s_*,s_b]$，令 $\ell(s)$ 为 $D_s(\lambda)=0$ 的唯一正根。将方程除以 $e^{-\lambda s}$，得到

$$2s[e^{\lambda(s+s^2)}+e^{\lambda(s+2s^2-1)}]=1.$$

左侧关于 $\lambda$ 严格凸，零指数值 $4s<1$，且趋向无穷，故正根唯一且简单。在正根处 $\partial_\lambda D_s<0$。由 R01 的严格对角线凸性，在固定正指数下 $\partial_s D_s=-Q_\lambda''/(4\lambda)<0$。隐函数定理给出 $\ell'(s)=-\partial_sD_s/\partial_\lambda D_s<0$。

E1 给出 $D_s(\kappa(s))>0$ 对 $s<s_b$ 成立，且在 $s_b$ 为零。故

$$\ell(s)>\kappa(s)\quad(s<s_b),\qquad \ell(s_b)=\lambda_b.$$

因此 $k_{\ell(s)}(s)>0$ 对 $s<s_b$ 成立，且在 $s_b$ 为零。证明可用 E1 中 $\widehat K_s(u)$ 的唯一正根及其根后正号。由 R12，指数 $\ell(s)$ 的固定乘积极小者在乘积 $z\ge s^2$ 时为正方锥 $S(\sqrt z)$。该势的唯一对角线极小者为 $S(s)$。故若 $Y=(a,b)\ne S(s)$ 满足 $P_{\ell(s)}(Y)\le Q_{\ell(s)}(s)$，则必有 $ab<s^2$。若 $b\le s$，利用 R01 的 $P_{aa},P_{ab},P_{bb}>0$ 和 $P_a(s,s)=P_b(s,s)=0$，沿坐标增加到 $(s,s)$ 的过程中能量严格下降，矛盾。因此

$$0\le a<s<b\le1/2,\qquad ab<s^2.\tag{F7}$$


### 引理 F4（等能点的三个符号及其区间验证）

**输入：** F3、连续参数区间证书。设 $s\in[s_*,s_b]$、$Y$ 满足 (F7) 且 $P_{\ell(s)}(Y)=Q_{\ell(s)}(s)$。记 $q=\ell(s)$，令

$$\Delta(\lambda)=Q_\lambda(s)-P_\lambda(Y),\quad \alpha=\frac{\Delta'(q)}{q\,\partial_\lambda D_s(q)},\quad J(\lambda)=\frac{\Delta(\lambda)}{\lambda}-\alpha D_s(\lambda).$$

此处 $\Delta'$ 为指数导数，$J(0)$ 按解析延拓定义。区间证书验证

$$\alpha>0,\qquad J(0)>0,\qquad J(-1)<0.\tag{F8}$$

**参数包围。** `check_parameters.py` 用径向方程根的异号包围及 $Q_{\ell(s)}(s)-P_{\ell(s)}(T)$ 在两个端点的异号，结合 R05 唯一性得到 $s_*\in[0.15095585984919,0.15095585984920]$。$s_b$ 的包围沿用 E1。

**近对角线证书。** 采用 N1 的对称坐标、能量函数 $G$ 及 N3 的导数计算公式。

当 $0<d\le0.0003$、$0\le w\le0.0002$，在从 $(s^2,0)$ 到 $(s^2-d,w)$ 的线段上，令 $G_{zz}\ge A>0,G_{zw}\le B>0,G_{ww}\ge C>0$。由 $G_z(s^2,0,q)=0$、$G_w(s^2,0,q)\ge0$ 及等能方程，Taylor 下界给出

$$0\ge G_w(s^2,0,q)w+Ad^2/2-Bdw+Cw^2/2.$$

若 $B^2<AC$，右侧严格正，故无待检验点。若 $G_w(s^2,0,q)+(C-B^2/A)w/2>0$，同样排除。其余情况下 $w>0$、$r=d/w$ 满足

$$0<r\le (B+\sqrt{B^2-AC})/A.$$

沿上述线段积分偏导数，以 $A_q,B_q$ 分别表示 $G_{\lambda z},G_{\lambda w}$ 的线段平均值，以 $U_j,W_j$ 表示 $G_z,G_w$ 在指数 $j$ 下的线段平均值。则

$$\alpha/w=(A_qr-B_q)/(qD_s'(q)).$$

令 $M(z,w)=\sum_{i<j} x_i\cdot x_j=2(2\sqrt{z+w}-1/2)^2-5/2$。$M_z=M_w=8-2/\sqrt{z+w}$，令 $M_0$ 为其线段平均值。由积分公式

$$\begin{aligned}J(0)/w&=r[M_0-A_qD_s(0)/(qD_s'(q))]-M_0+B_qD_s(0)/(qD_s'(q)),\\J(-1)/w&=r[-U_{-1}-A_qD_s(-1)/(qD_s'(q))]+W_{-1}+B_qD_s(-1)/(qD_s'(q)).\end{aligned}$$

使用 $s$ 的宽度至多 $0.00005$ 的区间和上述导数包围，`check_local.py` 验证 137 段中 128 段不存在等能点；其余 9 段的 $\alpha/w$ 下界大于 $0.7842$、$J(0)/w$ 下界大于 $0.3496$、$J(-1)/w$ 上界小于 $-2.7514$。

**其余区域证书。** `check_outer.cpp` 用 $(s,d,w)$ 的初始长方体覆盖 $[s_*,s_b]\times[0,0.025]\times[0,0.0625]$。逐盒应用 (F7)、$z=s^2-d\ge0$、$d\le2s\sqrt w$ 等必要条件。对于指数 $q$，采用 $\ell(s)$ 的单调性和两端有理包围。能量差 $F=P_q(Y)-Q_q(s)$ 用对称公式计算，将 $e^{q u}\cosh(q v)-1$ 写为 $\operatorname{expm1}(qu)+2e^{qu}\sinh^2(qv/2)$。其指数偏导通过乘积法则计算。若 $F$ 区间不含零，直接排除；否则计算 $\alpha=-F_\lambda/(q\partial_\lambda D_s(q))$、$J(0)=-8(m-s)(s+m-1/2)-\alpha(1-4s)$、$J(-1)=F|_{\lambda=-1}-\alpha D_s(-1)$，三符号均通过即接受该盒。

在 $z,w>0$ 的盒内同时使用一阶中心形式。令 $r_w=\sqrt w$，$P_a,P_b$ 为普通深度偏导，则

$$F_d=-(P_a+P_b)/(2m),\quad F_w=(P_a+P_b)/(2m)+(P_b-P_a)/(2r_w),\quad F_s=\ell'(s)F_\lambda+(s/m)(P_a+P_b).$$

这里 $Q_q'(s)=0$，$F_s$ 在固定 $(d,w)$ 时计算。中心形式排除不含零的盒，其余盒二分。实际运行共访问 1,248,397 个盒，最大二分深度 43；161,122 个由可行性排除，3,813 个由邻域证书处理，238,356 个由自然区间等能条件排除，43,630 个直接验证三符号，177,278 个由中心形式排除。所有叶盒通过。区间算术及舍入假设见附录 A。


### 引理 F5（径向支撑不等式）

**输入：** F4。对其所列全部等能点，

$$\boxed{\frac{Q_\lambda(s)-P_\lambda(Y)}{\lambda}\ge\alpha D_s(\lambda)\qquad(\lambda\ge0),}\tag{F9}$$

等号恰在 $\lambda=\ell(s)$，零指数取连续延拓。

**证明。** 令 $A_x=2x^2-1$。由 (F7)，

$$A_a<A_s<A_b\le-b<-s<-a\le0\le ab<s^2.$$

利用 $(e^{\lambda v}-e^{\lambda u})/\lambda=\int_u^v e^{\lambda x}dx$，$J$ 是以下紧支撑有符号测度的 Laplace 变换：在区间 $(A_a,A_s)$、$(A_s,A_b)$、$(-b,-s)$、$(-s,-a)$、$(ab,s^2)$ 上分别具有密度 $1,-1,2,-2,4$；另有三个原子 $2s\alpha\delta_{A_s}$、$-\alpha\delta_{-s}$、$2s\alpha\delta_{s^2}$。由于 $\alpha>0$，从左至右的非零符号块为 $+,-,+,-,+$，至多四次符号变化。

由 R04 的有符号测度零点计数，$J$ 的实零点按重数计至多四个。

$J$ 在足够负的指数处严格正：最低支撑点 $A_a$ 右侧存在正密度区间，所有负测度支撑均位于 $A_s>A_a$ 右侧。取 $u\in(A_a,A_s)$，当 $\lambda\to-\infty$ 时，第一正区间积分至少为 $(u-A_a)e^{\lambda u}$，负贡献绝对值至多为总变差常数乘以 $e^{\lambda A_s}$，故正项占优。F4 的 $J(-1)<0<J(0)$ 产生两个不同的负实根。等能条件给出 $J(q)=0$，$\alpha$ 定义给出 $J'(q)=0$，其中 $q>0$。四个计重零点达到上界，故 $q$ 恰为双根且为唯一非负零点。由 $J(0)>0$ 及双根不变号，得 (F9)。证毕。


### 引理 F0（等能点比较向严格次水平集的传递）

**输入：** $0<t<1/2$，指数 $q>0$。设比较区域 $W=\{Y\in\mathcal D:ab(Y)<t^2\}$。假设在 $W$ 上，$P_q(Y)\le Q_q(t)$ 蕴含 $0\le a<t<b\le1/2$；对于 $b>t$，有 $P_q(t^2/b,b)>Q_q(t)$；并且 $P_q(0,t)>Q_q(t)$。设连续函数 $L(Y)$ 定义于 $ab\le t^2$，在 $W$ 的各坐标线段上严格凸，且 $b\mapsto L(0,b)$ 在 $0\le b\le1/2$ 严格递减。记 $c=L(S(t))$，假设所有 $Y\in W$ 满足 $P_q(Y)=Q_q(t)$ 时都有 $L(Y)\le c$。

**输出：** 每个 $Y\in W$ 满足 $P_q(Y)<Q_q(t)$ 时都有 $L(Y)<c$。若等能点的输入为严格不等式，则整个非正次水平集（位于 $W$ 内）均有 $L(Y)<c$。

**证明。** 固定 $b>t$，考虑严格凸函数 $p(a)=P_q(a,b)-Q_q(t)$，定义域 $0\le a\le t^2/b$。假设 $p(a)<0$。因右端 $p(t^2/b)>0$，连续性及凸性使严格负值集成为一个区间，右端 $a_+<t^2/b$，且 $p(a_+)=0$。左端记为 $a_-\ge0$。若 $a_->0$ 或 $p(0)=0$，则 $p(a_-)=0$，输入给出 $L(a_-,b),L(a_+,b)\le c$。由严格凸性，对两端之间任何点 $(a,b)$，$L(a,b)<c$。

若左端为 0 且 $p(0)<0$，利用 $P_q(0,t)>Q_q(t)$ 与 $P_q(0,b)<Q_q(t)$，介值定理在 $t<b_0<b$ 上给出 $P_q(0,b_0)=Q_q(t)$。它的乘积为零，等能比较适用，得 $L(0,b_0)\le c$。轴上严格递减给出 $L(0,b)<L(0,b_0)\le c$。于是左端本身严格低于 $c$，所有内部负值点再由严格凸性得结论。若输入对等能点严格，等能点本身也有输出中的严格不等式。$\square$


### 引理 F6（极限正方锥的 Gaussian 唯一实现）

**输入：** F0、F1–F5。设 $\Omega$ 保留 $S([0,s_b])$，$t\in[s_*,s_b)$，且 $S(t)\in C(\Omega)$。则 $S(t)$ 是单 Gaussian 势 $e^{\ell(t)x}$ 在 $\Omega$ 上的唯一全局极小者。

取趋近 $S(t)$ 的不等深极小者序列。因 $t<s_b$，充分大的 $n$ 满足 $t_n\le s_b$。由 F1、F2 得极限谱 $\rho$。F3 给出 $k_{\ell(t)}(t)>0$，而 $\int k_\lambda(t)d\rho\le0$，故 $\rho\ne\delta_{\ell(t)}$。

设 $Y\ne S(t)$ 为径向 Gaussian 势的等能点，即 $P_{\ell(t)}(Y)=Q_{\ell(t)}(t)$。F3 给出 $ab(Y)<t^2$。F5 及 (F5) 得

$$Q_{\bar f}(t)-P_{\bar f}(Y)=\int J(\lambda)d\rho+\alpha\int D_t(\lambda)d\rho>0.$$

严格性来自 $J\ge0$ 且唯一零点为 $\ell(t)$、$\rho\ne\delta_{\ell(t)}$。因此此等能点一旦保留就与 (F6) 矛盾。

将 F0 应用于 $q=\ell(t)$、$L=P_{\bar f}$、$c=Q_{\bar f}(t)$。F3 给出几何范围以及固定乘积右端的严格能量比较；在 $(0,t)$ 与 $(t,t)$ 之间沿 $a$ 增大，偏导严格负（R01 与径向驻点），故 $P_q(0,t)>Q_q(t)$。F2 提供 $L$ 的严格坐标凸性、轴单调性；上段给出等能点的严格不等式。由 F0，所有乘积小于 $t^2$ 且 Gaussian 能量非正差的竞争者均满足 $P_{\bar f}(Y)<Q_{\bar f}(t)$，与 F2 的 (F6) 矛盾。因此它们均不在 $\Omega$。乘积至少 $t^2$ 的点由 F3 的比较排除。$S(t)$ 是 $P_{\ell(t)}$ 在 $\Omega$ 上的唯一极小者。$\square$


### 引理 F7（Gaussian 极小者的局部延伸）

**输入：** F6。若 $t\in[s_*,s_b)$ 且 $S(t)\in C(\Omega)$，则存在 $\varepsilon>0$，使每个 $s\in[t-\varepsilon,t+\varepsilon]\cap[s_*,s_b)$ 的 $S(s)$ 都是 $e^{\ell(s)x}$ 在 $\Omega$ 上的唯一全局极小者。

在坐标 $(r,v)$ 中令 $(a,b)=(re^{-v},re^v)$，并允许 $v$ 带符号。径向 Gaussian 势在 $(t,0)$ 处的 Hessian 的径向元素为 $Q_{\ell(t)}''(t)>0$，切向元素为 $4\ell(t)t k_{\ell(t)}(t)>0$，混合元素由交换对称性为零。故 Hessian 正定。取该点周围一个足够小的矩形，使指数在 $\ell(t)$ 的一个小邻域内时，矩形上的 Hessian 一致正定。$\ell(s)$ 连续，$S(s)$ 在矩形内为驻点，严格凸性给出矩形内唯一极小者。F6 和 $\Omega$ 紧致使矩形较小内部的补集具有严格全局能量间隙；由能量关于指数和位置的连续性，该间隙在足够小的指数变化下保持。因此所有全局极小者位于矩形内。$S(s)$ 已保留，遂为全局唯一极小者。证毕。


### 定理 F8（推论一）

**输入：** F6、F7、R26、N6。令

$$I=[s_*,s_b),\qquad C_0=\{s\in I:S(s)\in C(\Omega)\}.$$

$C_0$ 是 $I$ 中的相对闭集，因为 $C(\Omega)$ 为闭集且 $S$ 连续。R26 给出 $S(s_*)$ 在原域 $\mathcal D$ 上可实现，故在包含该点的 $\Omega$ 上继续可实现。条件 (L) 给出 $s_*\in C_0$。F6、F7 表明每个 $t\in C_0$ 的一个相对邻域内的正方锥均可实现；应用 (L) 得该邻域包含在 $C_0$ 中，故 $C_0$ 亦相对开。由区间连通性，$C_0=I$。

F6 于是表明对每个 $s\in I$、每个 $X\in\Omega$，$P_{\ell(s)}(X)\ge Q_{\ell(s)}(s)$。令 $s\uparrow s_b$，用 $\ell(s)\to\lambda_b$ 及连续性得到 $P_{\lambda_b}(X)\ge Q_{\lambda_b}(s_b)$，从而 $S(s_b)$ 也由 $e^{\lambda_b x}$ 实现，且 $H_*\subseteq\mathcal D\setminus\Omega$。N6 给出 $\Omega_*$ 满足 (L) 且保留全部对角线。故 $H_*$ 是集合包含最小删除集。

因此推论一的自由端点必然达到 $s_b$，并且 $H_*$ 是集合包含意义下的最小删除集。$\square$


## 12. 外端点限制下的面积下确界


### 引理 F9（软势等能点的系数证书）

**输入：** R01、R02、R04、R12、E1、`check_parameters.py`、`check_original_only.cpp`。固定 $s=s_*$、$l=\kappa(s)$。对于满足 $ab<s^2$ 且 $P_l(Y)=Q_l(s)$ 的构型 $Y\ne S(s)$，有 $0\le a<s<b\le1/2$。证明同 F3 的坐标单调性，此时 $P_a(s,s)=P_b(s,s)<0$，所以 $b\le s$ 亦被排除。定义

$$\Delta(\lambda)=Q_\lambda(s)-P_\lambda(Y),\qquad \beta=-\frac{\Delta'(l)}{l\partial_\lambda k_l(s)}.$$

E1 给出分母严格正。验证 $\beta>0$ 以及

$$\boxed{\frac{\Delta(\lambda)}{\lambda}+\beta k_\lambda(s)\ge0\qquad(\lambda\ge0),}\tag{F10}$$

等号仅在 $\lambda=l$，零指数按连续性延拓。

**系数。** 将 $\Delta(\lambda)+\beta\lambda k_\lambda(s)$ 乘以 $e^\lambda$，展开为 $\sum_{n\ge1}C_n\lambda^n/n!$。令

$$\begin{aligned}d_n={}&4(1-s)^n+4(1+s^2)^n+2(2s^2)^n\\&-2(1-a)^n-2(1-b)^n-4(1+ab)^n-(2a^2)^n-(2b^2)^n,\\K_1={}&4s-1,\\K_n={}&(ns-1)(1-s)^{n-2}+4ns(2s^2)^{n-1}\quad(n\ge2).
\end{aligned}$$

直接收集指数幂级数项得 $C_n=d_n+\beta nK_n$。特别地 $d_1=2(2s-1/2)^2-2(a+b-1/2)^2$。区间证书验证

$$\beta>0,\quad ab<0.015,\quad C_1,\ldots,C_4>0,\quad C_5,\ldots,C_9<0,\quad C_{10},\ldots,C_{79}>0.\tag{F11}$$

对 $n\ge80$，由 $ab<0.015$ 和各负项基底至多为 1（交叉项除外），

$$d_n\ge4[(1+s^2)^n-(1.015)^n]-6\ge4[(1+s^2)^{80}-(1.015)^{80}]-6>5.0977.$$

此处两个底数均大于 1 且 $1+s^2>1.015$，所以两指数幂之差随整数 $n$ 递增；最后一式由 `check_parameters.py` 验证。$K_n>0$ 对 $n\ge80$ 成立，故 $C_n>0$。系数序列恰有两次符号变化。等能条件及 $k_l(s)=0$ 给出正根 $l$，$\beta$ 定义使其为双根。R04 的幂级数零点计数给出正轴上仅此双根，且首项正，故正轴非负。$C_1>0$ 给出除以 $\lambda$ 后的零指数处严格正。得到 (F10)。

**有限证书。** `check_parameters.py` 给出 $s_*$ 的上述窄包围及 $l\in[6.59852651946710,6.59852651946757]$。近对角线取 $d\le0.0003,w\le0.0002$；$G_w(s^2,0,l)=0$、$c=-G_z(s^2,0,l)>0$。与 F4 相同的二阶 Taylor 下界为 $cd+Ad^2/2-Bdw+Cw^2/2$。区间计算验证 $A,B,C>0$、$c-B(0.0002)>1.4115$，故该邻域中无 $d>0$ 的等能点。其余区域使用 $(a,b)$ 区间盒覆盖 $[0,s]\times[s,1/2]$。每盒先排除不可行点，再用自然区间或一阶中心形式排除不满足等能方程的盒；否则验证 $\beta$ 及 (F11)。幂次用逐次区间乘法计算。实际运行访问 22,237 个盒，最大深度 29，5,695 个接受盒通过系数检查，最小严格系数余量大于 $1.04\times10^{-6}$；$\beta$ 下界大于 0.1200，$ab$ 上界小于 0.014841。全部叶盒通过。


### 引理 F10（必须删除的软势严格次水平集）

**输入：** F1、F2、F9、R26。设 $\Omega$ 保留全部原正方锥 $S([0,s_*])$ 且满足 (L)。取 $s_n\uparrow s_*$、$s_n<s_*$。由 R26，$S(s_n)$ 在 $\Omega$ 上可实现；由 (L)，可选取不等深极小者 $X_n$ 使 $\|X_n-S(s_n)\|<\min\{1/n,(s_*-s_n)/2\}$。因此 $X_n\to S(s_*)$，且 $\sqrt{a_nb_n}<s_*$。应用 F1、F2（取 $L=t=s_*$）得到极限谱及 (F5)、(F6)。

设 $Y$ 为乘积小于 $s_*^2$ 的临界软势等能点。F9 和 $\int k_\lambda(s_*)d\rho\le0$ 得

$$Q_{\bar f}(s_*)-P_{\bar f}(Y)\ge-\beta\int k_\lambda(s_*)d\rho\ge0.$$

对 $q=\kappa(s_*)$、$t=s_*$ 使用 F0。F9 给出竞争者范围，R12 给出固定乘积右端的严格能量比较。E1 给出 $Q_q'(s_*)<0$，故 R01 的坐标单调性推出 $P_q(0,s_*)>Q_q(s_*)$。F2 给出极限势的坐标严格凸性与轴单调性。上式是 F0 的等能点输入，故对 $Y\in H_{s_*}$ 有 $P_{\bar f}(Y)<Q_{\bar f}(s_*)$。由 F2 的 (F6)，此类构型均须删除，从而 $H_{s_*}\subseteq\mathcal D\setminus\Omega$。$\square$


### 定理 F11（推论二）

**输入：** F10、N5、U2、F8。令 $\Omega_\delta=\mathcal D\setminus(H_{s_*}\cup V_\delta)$，其中 $V_\delta$ 如推论二。删除集相对开，故 $\Omega_\delta$ 闭。对 $0<s\le s_*$，$S(s)$ 不属于 $V_\delta$；当 $s<s_*$ 时，由 $Q'_{\kappa(s_*)}(s_*)<0$ 与严格凸性得 $P_{\kappa(s_*)}(s,s)>Q_{\kappa(s_*)}(s_*)$，所以不属于 $H_{s_*}$，且完整小邻域保留。端点 $S(s_*)$ 同样保留。所有 $s>s_*$ 的正方锥均被 $V_\delta$ 排除。因此可实现正方锥恰为原来的 $0<s\le s_*$，因为它们的原有实现势仍有效。

U2 取 $t=s_*$，给出全部 $0<s<s_*$ 的正方锥及其不等深逼近者。令 $s\uparrow s_*$，由 $C(\Omega_\delta)$ 闭得到端点逼近。原有实现势仍实现 $S(s_*)$。故 (L) 成立。

采用坐标 $m=(a+b)/2$、$v=(b-a)/2$（此处 $v$ 为半深度差），Jacobian 绝对值为 2。$V_\delta$ 包含于 $s_*<m\le1/2$、$0\le v<\delta/2$，故 $|V_\delta|\le\delta(1/2-s_*)$。结合 F10 的下界，令 $\delta\downarrow0$ 得面积下确界等于 $|H_{s_*}|$。

若某个闭保留域达到此下确界，由 F10 已有 $H_{s_*}\subset\mathcal D\setminus\Omega$，故额外删除部分的面积为零。对于任何 $s>s_*$，$S(s)$ 的乘积 $s^2>s_*^2$，存在一个与 $H_{s_*}$ 不交的相对开邻域。若该点被删除，删除集相对开，故其与该邻域的交具有严格正面积，矛盾。因此全部更深正方锥仍保留，特别是保留 $S([0,s_b])$。F8 迫使删除集包含 $H_*$。由 N5 的严格面积递增，$|H_*|>|H_{s_*}|$，矛盾。下确界不取到。证毕。



## 附录 A. 数值证书的独立验收接口

所有有限小数均为有理数；定理中的常数由根方程和唯一性定义。数值区间只用于存在性、严格符号及面积包围。

### C00（区间运算与有限覆盖）

**输入：** 有理端点区间及由基本四则运算、整数幂、指数函数构成的表达式。

**输出：** 包含真实表达式所有取值的闭区间。

C1 使用 `Fraction` 精确有理运算，其指数函数的包围采用如下公式。设 $|x|\le32$，$y=x/32$。Taylor 定理及 $e<3$ 给出

$$\left|e^y-\sum_{j=0}^{24}\frac{y^j}{j!}\right|\le\frac{3|y|^{25}}{25!}.$$

将两端分别按 $10^{-30}$ 向下、向上舍入。下界严格正，连续平方五次并在每一步向外舍入，便得到 $e^x$ 的包围。指数函数的单调性将端点包围推广至任意输入区间。

主定理边界弧程序使用尺度 $S=10^{24}$。整数对 $(l,u)$ 表示 $[l/S,u/S]$。加法为整数端点相加，取负为 $(-u,-l)$；乘法令 $m,M$ 为四个端点整数乘积的最小值、最大值，输出 $(\lfloor m/S\rfloor,\lceil M/S\rceil)$；倒数在 $lu>0$ 时输出 $(\lfloor S^2/u\rfloor,\lceil S^2/l\rceil)$。整数幂根据奇偶性计算端点；偶次幂的区间跨零时下界为零。每项正确性分别来自实数序的运算规则及地板、天花板函数的定义。

指数端点采用精度 40 的 `Decimal.exp` 的正确舍入性质，取 `next_minus` 与 `next_plus` 后再向外舍入到固定点网格。形式化时可以将该接口替换为 C1 的有理 Taylor 公式（或增大 Taylor 阶数和缩小网格以满足相同严格不等式）。默认运行采用 Python Decimal 的指数正确舍入约定 [3]。程序另提供 `EXACT_TAYLOR=1`：对 $|x|\le32$，以区间 Horner 法计算 $x/32$ 的 28 阶 Taylor 多项式，将误差 $3/29!<10^{-24}$ 作为一个固定点单位向外加入，再连续平方五次。此路径已用于对角线临界支撑、矩与偏导检查及稳定性上界的本轮复核。四张边界根图的完整复核记录采用默认路径。SciPy 的近似根只用于产生有理中心和近似逆矩阵；根的存在、唯一性和参数覆盖由 R15 的压缩判据确定。

端点正规化中的辅助函数为

$$E_j(x)=\sum_{n\ge0}\frac{x^n}{(n+j)!}=\frac1{(j-1)!}\int_0^1(1-t)^{j-1}e^{tx}\,dt,\quad j\in\{1,2\}.$$

积分恒等式由逐项积分和 Beta 积分 $\int_0^1 t^n(1-t)^{j-1}dt=n!(j-1)!/(n+j)!$ 得到。各阶导数严格正，故端点计算得到区间包围。对于 $|x|<10^{-3}$，取 $k=0,1$ 的导数级数截至 $n=12$，第十三项绝对值至多 $(13+k)!10^{-39}/(13!(13+k+j)!)$，后续相邻项绝对值之比小于 $10^{-3}$。尾部绝对值小于 $10^{-24}$，对应代码 `I.raw(-1,1)`。其他端点使用 $E_1=(e^x-1)/x,E_2=(E_1-1)/x,E_1'=(e^x-E_1)/x,E_2'=(E_1'-E_2)/x$。

对角线正规化中的 $C(t)=\sum_{n\ge0}t^n/(2n)!$ 与 $S(t)=\sum_{n\ge0}t^n/(2n+1)!$，在 $0\le t\le1/2$ 上同样计算截至 $n=12$ 的级数及一阶导数。对 $j,k\in\{0,1\}$，第十三项绝对值至多

$$\frac{(13+k)!}{13!(2(13+k)+j)!}\,2^{-13}.$$

后续相邻项比至多 $1/100$；该尾界小于 $10^{-24}$。系数非负使函数及导数单调。平方根包围使用整数平方根：若 $x\in[l/S,u/S]$ 且 $l\ge0$，则包围端点为 $\lfloor\sqrt{lS}\rfloor/S$ 和 $(\lfloor\sqrt{uS}\rfloor+1)/S$。

自动微分 `AD` 的值域与三个偏导域使用同一种区间运算。常数偏导取零，坐标偏导取相应单位向量；加法、乘法、除法、幂及指数使用逐项链式法则。由表达式结构归纳得到每个偏导包围的正确性。

区间覆盖以递归二分实现。每次以有理中点将闭区间分成两个共享端点的闭区间，其并集为父区间。矩形仅沿一个坐标二分。接受叶必须满足相应证书谓词；不相交于有序域的叶直接排除。有限运行正常结束、待处理列表为空时，接受叶和已排除叶覆盖初始区间。边界弧程序还逐项验证排序后的端点连续相接。


### C00b（多项式整区间正性与系数变号）

设 $p(x)=\sum_{j=0}^d c_jx^j$ 为有理系数多项式，待证区间为 $[L,U]$。令 $x=L+(U-L)t$，$t\in[0,1]$。二项式展开得到 $p(L+(U-L)t)=\sum_{j=0}^d e_jt^j$，其中

$$e_j=(U-L)^j\sum_{k=j}^d c_k\binom{k}{j}L^{k-j}.$$

利用恒等式

$$t^j=\sum_{k=j}^d\frac{\binom{k}{j}}{\binom{d}{j}}\binom{d}{k}t^k(1-t)^{d-k},$$

得到 Bernstein 基展开 $p=\sum_{k=0}^d b_k\binom{d}{k}t^k(1-t)^{d-k}$，其中 $b_k=\sum_{j\le k}e_j\binom{k}{j}/\binom{d}{j}$。上述恒等式由 $\binom{d}{k}\binom{k}{j}=\binom{d}{j}\binom{d-j}{k-j}$ 与二项式定理得到。基函数均非负，和为 1。因此只需验证每个 $b_k>0$，即可推出整区间 $p>0$。本次 12 个矩多项式均在各自整个区间一次通过。多项式展开与系数计算采用精确有理数；Lean 验收时以恒等式和逐个有理系数为输入。

对于区间系数的符号变化，维护两个整数状态 $v_+,v_-$，分别表示非零末符号为正或负的最大变号数。读入一个新系数，在其区间允许的符号 $s$ 上置 $v_s'=\max_p(v_p+\mathbf1_{p\ne s})$。全零系数跳过；包含零时允许取相应非零符号所得到的最大值仍是实际变号数的上界，因为在相邻两符号之间插入符号不会减少变号数。最后附加解析正尾部的正号。有限状态归纳证明程序计数的正确性。

### C00c（对称能量与一阶中心形式）

删除定理中共有的能量差正规化见 N1、N4。所有局部二阶导数通过链式法则从同一个 $G(z,w,\lambda)$ 计算。设 $I$ 为凸矩形、$x_0\in I$。对可微函数 $F$，

$$F(x)=F(x_0)+\int_0^1\nabla F(x_0+t(x-x_0))\cdot(x-x_0)\,dt.$$

若每个偏导在 $I$ 上由区间 $D_i$ 包围，则 $F(I)\subseteq F(x_0)+\sum_iD_i(I_i-x_{0,i})$。这就是外部证书使用的一阶中心形式；计算无需选择特定中值点。二阶 Taylor 判据中的线段平均值同样直接被全盒导数区间包围。

C++ 实现采用 IEEE 754 binary64、`nextafter` 的向外舍入和有界 Taylor 多项式。对 $|x|\le16$，令 $y=x/16$，由 Taylor 余项及 $e<3$ 得 $|e^y-\sum_{j=0}^{24}y^j/j!|\le3/25!<2^{-79}$。四次平方得到 $e^x$。小参数的 $\operatorname{expm1}$ 直接对去掉常数项的多项式使用同一余项。基本二分端点用二进制有理数表示。编译选项禁止快速数学优化及乘加收缩。Python 局部检查使用有向区间算术，$\cosh\sqrt x$ 的零至二阶导数的尾部界见 N3。向 Lean 移植时统一把区间端点作为有理数或二进制有理数，使用 C00 的运算正确性及上述多项式余项定理；原 C++ 运行日志仅作为有限计算的复核记录。


### A.1 主定理证书

| 编号 | 程序（相对于证书包） | 验收输入和输出 |
|---|---|---|
| C1 | `main/check_square.py`、`main/check_moments_and_derivatives.py` | R05 的临界根；R06 的 19 阶符号及 20 阶尾界；R08 的标量比较；R07、R09 的 12 个 Bernstein 多项式；R26 的固定试探点指数导数 |
| C2 | `main/check_diagonal.py`、`main/check_moments_and_derivatives.py` | R10 的临界根、19 阶系数及 20 阶尾界；R11 的 2–31 阶偏导和 32 阶尾界 |
| C3 | `main/verify_middle_joint.py`（wide） | $b\in[0.18,0.32]$，压缩根、有限系数、尾部与外侧导数、指数单调性共同通过 |
| C4 | `main/verify_middle_joint.py`（upper） | $b\in[0.32,0.35]$，同一根上的上段系数、分段对偶、矩单调性 |
| C5 | `main/verify_diagonal_gluing.py` 调用 diagonal | $w\in[0,0.0013]$，正规化根、单调性、有限系数及尾部 |
| C6 | `main/five_point_boundary_tip_certificate.py` | $\delta\in[0,0.15]$，正规化根、有限系数、尾界和外侧导数 |
| C8 | `main/verify_diagonal_gluing.py` | 对角线全部区间的公共端点根、初始根与末端覆盖 |
| C10 | `main/verify_middle_joint.py` | C3、C4 和指数单调性的联合验收；复用相同根包围 |

C3、C4、C10 使用同一遍联合检查；C5、C8 使用同一遍对角线检查。根包围的数学契约为 R15 的压缩映射条件；每个根盒同时提供 R16、R17 的有限不等式。跨区间根的相等性由 R18 导出。C1、C2 的新检查已在本次改写中重新运行。原连续边界程序保留已完成的四张根图及其复核日志。

### A.2 两个推论的证书

| 编号 | 程序 | 验收输出 |
|---|---|---|
| D1 | `deletion/check_stability.py` | E1 临界根、E2 端点刚性、整个小指数区间的凸性和大指数解析尾界 |
| D2 | `deletion/nesting/check_local.py` | N2 的五个导数和严格负判据 |
| D3 | `deletion/nesting/check_outer.cpp` | N4 远离退化点的连续三变量覆盖 |
| D4 | `deletion/free_endpoint/check_parameters.py` | $s_*$ 窄包围、$\kappa(s_*)$ 包围、F9 的局部排除和尾界 |
| D5 | `deletion/free_endpoint/check_local.py` | F4 近对角线三个符号 |
| D6 | `deletion/free_endpoint/check_outer.cpp` | F4 其余区域三个符号 |
| D7 | `deletion/free_endpoint/check_original_only.cpp` | F9 等能点的系数符号和 $ab<0.015$ |
| D8 | `deletion/check_area.cpp`（`stable`、`original` 两模式） | 两个次水平集的精确有理面积包围 |

D2、D5 共用对称能量二阶导数程序；D3、D6、D7、D8 共用区间算术。D3 和 D6 的连续覆盖分别对应不同的量化命题，接受条件分别为 $F>0$ 或 $F_s<0$，以及 $F\ne0$ 或三项严格符号。D7 的有限幂系数与 F9 的解析尾界结合。D8 仅影响数值面积报告；最小性的解析证明不依赖面积小数。

### A.3 面积的整数累计

全方形 $[0,1/2]^2$ 的面积为 $1/4$，交换对称性使每个次水平集在有序域上的面积为全方形面积的一半。将方形四叉树二分至深度 $d=15$。深度 $j$ 的方格的贡献相当于 $4^{d-j}$ 个最细方格；有序域的每个最细方格权重为 $2^{-(2d+3)}$。确定内部方格累计整数 $I$，未确定方格累计整数 $U$；确定外部方格贡献为零。故面积包围为 $I/2^{2d+3}\le |H|\le(I+U)/2^{2d+3}$。确定内部的条件为严格负的能量差上界；原最大深度模式另外检验乘积上界严格小于 $s_*^2$。确定外部的条件为能量差下界非负或乘积下界至少为临界平方。自然区间判别不足时使用 C00c 的中心形式。未判定方格全部计入上界。

原面积证书的精确累计结果如下：

| 区域 | 深度 | 下界分子（分母 $2^{33}$） | 上界分子 |
|---|---:|---:|---:|
| $H_*$ | 15 | 67519204 | 67637906 |
| $H_{s_*}$ | 15 | 26247826 | 26290711 |

所以删除比例分别包围于 $[6.28821\%,6.29928\%]$ 和 $[2.444519\%,2.448514\%]$。比例端点取向外舍入。精确结论是上表的有理数区间。


## 附录 B. Lean 形式化模块与原文定位

以下表格给出直接输入及可独立验收的输出。原稿简称：R《实现域论文_证明与形式化拆解.md》；E《五点实现域_经济删除方案.md》；N《五点实现域_单势最小删除定理.md》；F《五点实现域_自由端点与最小删除定理.md》。数值模块 C、D 的接口见附录 A。

| 模块 | 直接依赖 | 引理输出 | 原稿位置 |
|---|---|---|---|
| R01 | 外部 m2；Bernstein–Widder | 几何归约、偏导、普通驻点 | R01 |
| R02 | R01 | 固定乘积差商与积分驻点 | R02 |
| R03 | R01；外部 m1 | 低阶矩及谱系数插值 | R03 |
| R04 | Rolle 定理 | 幂级数、有限有符号测度零点数 | R04 |
| R14 | R02,R03 | 移位系数、无奇异差商及导数 | R14 |
| R05 | R01,C1 | 正方锥临界根与 α | R05 |
| R06 | R04,R05,R14,C1 | 正方锥支撑、谱刚性 | R06（本次改证） |
| R07 | R03,C1 | 大深度严格矩比较 | R07（本次改证） |
| R08 | R01,R06,R07 | 最大浅层深度及端点谱刚性 | R08 |
| R09 | R03,R08,C1 | 乘积上界 | R09（本次改证） |
| R10 | R02,R04,R14,C2 | 对角临界软势根、支撑 | R10（本次改证） |
| R11 | R02,R08–R10,R14,C2 | 不等深浅层界 | R11（本次改证） |
| R12 | R02 | 每条乘积曲线的唯一极小者 | R12 |
| R13 | R02,R04,R12 | 软指数单根及单调性 | R13 |
| R15 | R10,R11,R13,R14,C3–C6,C8,C10 | 四张局部根图与指数方向 | R15 |
| R16 | R04,R14,R15,C3–C6 | 边界支撑及谱刚性 | R16 |
| R17 | R03,R14–R16,C3–C6 | 边界外严格支撑 | R17 |
| R18 | R13,R15–R17,C8,C10 | 拼接连续唯一曲线 | R18 |
| R19 | R02,R08,R09,R11,R16–R18 | 外侧排除与边界谱刚性 | R19 |
| R20 | R12 | 固定 b 的缩放深度导数 | R20 |
| R21 | R01,R02,R10,R12,R13,R20 | 径向导数与小深度符号 | R21 |
| R22 | R12,R13,R17–R21 | 边界径向导数非正 | R22 |
| R23 | R12,R13,R17–R22 | 内部约束唯一、边界不可实现 | R23 |
| R24a | R01；四项局部/全局假设 | 任意紧域的非对角双势构造 | R24 |
| R24b | R01,R24a 的集中及刚度论证 | 对角线双势构造 | E4；N6 第四步 |
| R24 | R12,R13,R23,R24a | 原实现域充分性 | R24 |
| R26 | R01,R05–R08,R12,R19,R23,C1 | 单 Gaussian 相变和对角线实现 | R26（本次改证）；原 R25 由解析候选分类取代 |
| R27 | R01,R08,R11,R18–R24,R26 | 主定理 | R27 |
| E1 | R01,R02,D1 | 临界软指数与最大稳定深度根 | E1 |
| E2 | E1,D1 | 二阶稳定性深度上界与谱刚性 | E2（本次改证） |
| N1 | R01,R02,E1 | 对称坐标导数、可行参数约化 | N1 |
| N2 | N1 | 近退化点五导数判据 | N2 |
| N3 | N2,E1,D2 | 局部严格导数符号 | N3 |
| N4 | N1,N3,D3 | 全部连续区域严格符号 | N4 |
| N5 | N4 | 严格嵌套及严格面积递增 | N5 |
| U1 | E1,R02,R12,R13,R24a,R24b | 同乘积不等深实现及正方锥实现 | E4；N6 第三、四步 |
| U2 | R27,N5,U1 | 两个删除方案的统一内部逼近 | N6；F11 |
| N6 | E1,E2,R12,U2 | 自然删除充分性 | N6 |
| F1 | R01 | 归一化概率谱紧性 | F1 |
| F2 | F1,R02 | 极限谱三个积分条件、严格坐标凸性 | F2 |
| F3 | R01,R12,E1 | 径向指数及等能点几何范围 | F3 |
| F4 | F3,N1,N3 的微分公式,D4,D5,D6 | 三个严格符号 | F4 |
| F5 | F4,R04 | 径向支撑不等式 | F5 |
| F0 | R01；严格凸性输入 | 严格次水平集传递 | F6；F10 |
| F6 | F0,F1–F5 | 极限正方锥 Gaussian 唯一实现 | F6 |
| F7 | F6 | 径向稳定极小者局部延伸 | F7 |
| F8 | F6,F7,R26,N6 | 推论一最小性 | F8 |
| F9 | R01,R02,R04,R12,E1,D4,D7 | 原最大深度的软势支撑 | F9 |
| F10 | F0,F1,F2,F9,R26 | 原最大深度必要删除集 | F10 |
| F11 | F10,N5,U2,F8 | 推论二面积下确界及不取到 | F11 |



### B.1 基础库的细分验收

为避免同一计算在多个模块中形式化，先建立以下基础接口。每条接口的输出为命题或带证明的数据结构，后续模块仅调用其结论。

| 接口 | 输入 | 输出与证明方法 |
|---|---|---|
| I01 | $0\le a\le b\le1/2$ | 十个点对的内积多重集；由坐标乘积计算 |
| I02 | $V\in\mathcal C$ | Bernstein–Widder 测度、正指数质量、$t<1$ 时指数矩及逐阶微分 |
| I03 | I01、I02 | 偏导、严格坐标凸性、对称域驻点、轴上严格单调 |
| I04 | 有限非负谱、整数 $n$ | 移位矩展开、单调收敛、Hölder 与加权 AM–GM |
| I05 | 幂和 $S_m,T_m$ | 两类差商恒等式及偏导；展开或自然数归纳 |
| I06 | 有限变号的整函数/紧支撑测度 | R04 零点数上界；Rolle 归纳 |
| I07 | 有理区间 | 四则、整数幂、平方根、指数/辅助函数 Taylor 包围 |
| I08 | 有理多项式及区间 | Bernstein 系数正性推出整区间严格正 |
| I09 | 矩形、参数区间、有理逆矩阵近似 | R15 的压缩根存在唯一性、根包围及 Jacobian 可逆 |
| I10 | 有限二分树和叶谓词 | 初始盒被叶覆盖；逐叶不等式蕴含全域命题 |
| I11 | 光滑函数与凸矩形 | C00c 一阶中心形式、N2 与 F4 的二阶积分余项 |
| I12 | 紧域及连续能量族 | 一致收敛下的极小点集中；唯一极小值的紧集外严格间隙 |
| I13 | 概率测度及统一指数矩 | 紧性、弱收敛子列、截断积分的尾部估计 |
| I14 | 四叉树深度和叶分类 | 精确有理面积区间 |

I01–I06 服务于解析主线；I07–I11 为数值证书提供统一可靠性定理；I12、I13 分别用于有限势构造和必要删除集的谱极限；I14 仅用于报告数值面积。I07 以真实值属于有理区间作为语义。浮点求根及近似逆矩阵的结果只承担见证搜索功能，验收命题由有理端点比较确定。

### B.2 验收顺序与量词

1. 建立 I01–I06；接入外部五点分类 `m2` 和低阶矩 `m1`。完成 R01–R04、R14、R12、R13。
2. 建立 I07–I11；验收 C1、C2。完成 R05–R11。随后使用四张局部根图的区间证书，完成 R15–R19。
3. 建立 R20–R23。接入 I12 后，先验收一般紧域有限势引理 R24a、R24b，再验收 R24、R26 和 R27。单 Gaussian 相变证明在边界排除之后执行，消除原先对全域 Gaussian 驻点筛选的依赖。
4. 验收 D1，完成 E1、E2；验收 D2、D3，完成 N1–N5。由 U1、U2、N6 得到两个排除方案共用的充分性。
5. 建立 I13，完成 F1、F2。验收 D4–D6 后完成 F3–F5；F0 只使用一般严格坐标凸性。完成 F6、F7、F8，即推论一。
6. 验收 D7，完成 F9、F10、F11，即推论二。最后使用 I14、D8 给出两个面积的有理包围。

所有势函数的谱测度为非负测度且正指数部分非零。原点 $S(0)$ 属于闭几何域。非对角实现者的驻点条件只在原无约束域或完整目标邻域内使用；F1、F2 对人为边界极小者使用能量比较代替驻点条件。所有谱极限的能量核在零指数处连续延拓；极限谱允许在零指数处有原子。对角线差商以积分或多项式延拓定义，端点 $b=1/2$ 的证书采用正规化方程。根的有限小数包围与精确定义分离。集合包含结论的证明先于面积数值报告。

### B.3 本次证明的实质化简与核验记录

| 原有任务 | 改写后的任务 | 核验 |
|---|---|---|
| 两个临界支撑函数分别在指数轴作密集网格、导数及尾部检查 | 同一幂级数变号引理，各验收 19 个系数及一个无限尾部 | 新程序本次通过 |
| 线段及双曲线各划分 2048 段 | 12 个多项式的整区间 Bernstein 系数严格正 | 新程序本次通过 |
| 浅层深度界 5115 个三维区间盒 | 2–31 阶多项式偏导的 55 个二维盒，加统一尾界 | 新程序本次通过 |
| 临界 Gaussian 共相点全域驻点排除；临界指数条带 25 段的驻点筛选 | 在 R19、R23 之后进行 Gaussian 候选分类，并仅使用固定试探点的一次区间指数导数比较 | 新导数检查本次通过；两次构型筛选从依赖中移除 |
| 稳定性上界的小指数矩形 2240 个检查 | 对整个深度区间验证两个端点凸性不等式，解析单调性处理大指数 | D1 本次通过，使用一个深度区间 |
| 原实现域、删除域各自重复有限势构造 | R24a、R24b 为一般紧域引理；U1、U2 共享两种删除方案的证明 | 解析重组 |
| 两类等能点必要删除证明重复水平截面论证 | F0 的统一严格次水平集传递 | 解析重组 |
| 先构造带正余量的连续并集，再作嵌套 | 直接使用严格嵌套 N5 和单一严格次水平集 | 保留原嵌套证书 |
| 指定端点最小性、自由端点最小性分别证明 | 仅采用 F8 的自由端点结论 | 解析重组 |

原四张边界根图、退化点附近的正规化导数检查以及三个较大的连续参数覆盖保持原证明范围。C++ 区间运算和中心能量差由两个共享头文件统一，D2、D5 共用二阶导数代码，D8 合并为一个程序的两种模式。新旧日志按来源分别标注：本轮重跑 C1、C2、D1、D4，额外重跑固定点 Taylor 路径的三个检查；重构后的四个 C++ 程序通过编译，面积的两个模式通过深度 8 的检查。完整大规模覆盖和深度 15 面积包围使用此前实际运行的存档日志。本稿的解析推导尚未经过 Lean 内核验收。外部五点分类是一个明确的文献/代码依赖，本次核对其公开定理陈述，未独立编译完整外部项目。数值证书的数学正确性以向外区间运算和相应有限覆盖的正确性为基础；正式发布前应按 I07–I11 逐个形式化验收。

## 参考文献及原始资料

[1] FivePointMonotone 项目，`FivePointMonotone.Solutions.Main.m1`、`m2`，及 `FivePointMonotone.Main.HighClassification`、`PositiveHalfLineClassification`。公开仓库：https://github.com/Phat-137/Schwartz-5PointEnergyDLC 。定理陈述：https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/main/FivePointMonotone/TaskStatements/Main.lean ；证明入口：https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/main/FivePointMonotone/Solutions/Main/M1.lean 和 https://github.com/Phat-137/Schwartz-5PointEnergyDLC/blob/main/FivePointMonotone/Solutions/Main/M2.lean 。

[2] R. L. Schilling, R. Song, Z. Vondraček, *Bernstein Functions: Theory and Applications*, 2nd ed., De Gruyter, 2012, Theorem 1.4. DOI: https://doi.org/10.1515/9783110269338 。

[3] Python 标准库文档，`decimal`，`Decimal.exp` 的正确舍入约定：https://docs.python.org/3/library/decimal.html#decimal.Decimal.exp 。

原始研究资料：《五点构型推广与相变.md》《实现域论文_证明与形式化拆解.md》《五点实现域_经济删除方案.md》《五点实现域_单势最小删除定理.md》《五点实现域_自由端点与最小删除定理.md》及相应计算证书。附录 B 保留各稿引理编号以便逐项追踪。
