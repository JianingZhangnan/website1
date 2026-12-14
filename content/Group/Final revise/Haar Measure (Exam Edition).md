# Haar 测度讲义（考试版）

> **使用说明**：本讲义严格对标课程讲义 [GT-ch08.pdf](../Lecture%20notes/GT-ch08.pdf)（§8.1）与作业 [hw07.pdf](../homework/source/hw07.pdf)（Problem 26），跳过测度论中存在性与唯一性的严格构造，做到**考试层面的完全自包含**——所有用到的前置公式（雅可比换元、泡利矩阵与欧拉角、内积与特征标判据、常用积分小抄）全部内嵌，只看这一篇即可直接刷题和上考场。

---

## 零、前置工具箱（考场自包含小抄）

1. **多元换元与雅可比矩阵**：  
   对坐标变换 $y = F(x)$，其中 $x = (x_1, \dots, x_d)$、$y = (y_1, \dots, y_d) \in \mathbb{R}^d$，**雅可比矩阵** $J_F(x)$ 是由各分量偏导排成的 $d \times d$ 矩阵（行对应新坐标分量，列对应旧坐标分量）：
   $$J_F(x) = \frac{\partial(y_1, \dots, y_d)}{\partial(x_1, \dots, x_d)} = \begin{pmatrix} \dfrac{\partial y_1}{\partial x_1} & \cdots & \dfrac{\partial y_1}{\partial x_d} \\ \vdots & \ddots & \vdots \\ \dfrac{\partial y_d}{\partial x_1} & \cdots & \dfrac{\partial y_d}{\partial x_d} \end{pmatrix}.$$
   换元公式为：
   $$\int f(y)\,dy = \int f(F(x))\,|\det J_F(x)|\,dx.$$
2. **泡利矩阵与 $SU(2)$ 指数公式**：
   $$\sigma_1 = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}, \quad \sigma_2 = \begin{pmatrix} 0 & -i \\ i & 0 \end{pmatrix}, \quad \sigma_3 = \begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}, \qquad e^{-i\theta\sigma_k/2} = \cos\frac{\theta}{2}\,I - i\sin\frac{\theta}{2}\,\sigma_k.$$
3. **$SO(3)$ 基本旋转矩阵**：
   $$R_z(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{pmatrix}, \qquad R_y(\theta) = \begin{pmatrix} \cos\theta & 0 & \sin\theta \\ 0 & 1 & 0 \\ -\sin\theta & 0 & \cos\theta \end{pmatrix}.$$
4. **考试高频积分速查**（做 $U(1), SU(2), SO(3)$ 积分几乎全靠这 4 条）：
   * 指数正交：$\displaystyle\frac{1}{2\pi}\int_0^{2\pi} e^{ik\theta}\,d\theta = \delta_{k,0}$（$k \in \mathbb{Z}$）。
   * 三角平均（对任意常数 $\phi$）：$\displaystyle\frac{1}{2\pi}\int_0^{2\pi}\cos(\theta+\phi)\,d\theta = 0$，$\displaystyle\frac{1}{2\pi}\int_0^{2\pi}\cos^2(\theta+\phi)\,d\theta = \frac{1}{2}$。
   * 球面换元（令 $t = \cos\beta \in [-1, 1]$，$dt = -\sin\beta\,d\beta$）：
     $$\frac{1}{2}\int_0^\pi g(\cos\beta)\,\sin\beta\,d\beta = \frac{1}{2}\int_{-1}^1 g(t)\,dt.$$
   * 常用特值：$\displaystyle\int_0^\pi \sin\beta\,d\beta = 2$，$\displaystyle\frac{1}{2}\int_{-1}^1 t^{2k}\,dt = \frac{1}{2k+1}$，奇次幂积分为 $0$。

---

## 一、核心考点速览

### 考点 1：定义、紧性与三大不变性

#### 1. 什么是 Haar 测度？
把它当成**有限群平均 $\frac{1}{|G|}\sum_{g\in G} f(g)$ 在连续群上的推广**，其中 $f: G \to \mathbb{C}$（或 $\mathbb{R}$）是定义在群 $G$ 上的函数（例如特征标 $\chi(g)$、表示矩阵元 $D_{ij}(g)$；若 $f$ 取矩阵/算符值，则理解为逐元素积分）。
* **左 Haar 测度**：群 $G$ 上的正测度 $\mu$，满足对任意 $h \in G$ 和（连续紧支）函数 $f: G \to \mathbb{C}$：
  $$\int_G f(hg)\,d\mu(g) = \int_G f(g)\,d\mu(g).$$
* **右 Haar 测度**：满足 $\int_G f(gh)\,d\mu(g) = \int_G f(g)\,d\mu(g)$。
* 在局部坐标 $q = (q_1, \dots, q_d)$ 下，Haar 测度写成带正权重（密度）的积分微元：
  $$d\mu(g) = w(q)\,dq_1 \cdots dq_d.$$

#### 2. 紧群（Compactness）的判据与常见清单
* **矩阵群的紧性判据（Heine–Borel）**：$G \subset M_n(\mathbb{C})$ 是紧群 $\iff$ **闭且有界**。
  * **闭（Closed）**：群中收敛矩阵序列的极限仍在群中（如 $U_k^\dagger U_k = I \Rightarrow U^\dagger U = I$）。
  * **有界（Bounded）**：存在常数 $M$ 使群中所有矩阵的每个元素都满足 $|A_{ij}| \le M$（如酉矩阵每列模长为 $1$，故 $|U_{ij}| \le 1$）。
* **必背对照表**：

| 紧李群（Compact，总体积有限，可归一化） | 非紧李群（Noncompact，总体积 $\infty$，不能归一化） |
| :--- | :--- |
| $U(1) \cong SO(2)$ | $(\mathbb{R}, +)$ |
| $SO(3)$ | $(\mathbb{R}_{>0}, \times),\; \mathbb{C}^\times$ |
| $O(n),\; SO(n)$ | $GL(n, \mathbb{R}),\; GL(n, \mathbb{C})$ |
| $U(n),\; SU(n)$ | $SL(n, \mathbb{R})\; (n \ge 2)$，仿射群、海森堡群 |

#### 3. 紧群 Haar 测度的三大不变性（Theorem 8.5）
> **定理（不用证存在唯一性，直接用）**：每个有限群和矩阵李群都有在差一个正常数倍意义下唯一的左 Haar 测度。当 $G$ **紧**时，总体积 $0 < \mu(G) < \infty$，可归一化为 $\int_G 1\,dg = 1$（以后紧群的归一化 Haar 测度简记为 $dg$）。

紧群的归一化 Haar 测度**同时满足三大不变性**：
$$\int_G f(hg)\,dg = \int_G f(gh)\,dg = \int_G f(g^{-1})\,dg = \int_G f(g)\,dg.$$

> **易错点**：非紧群的左 Haar 测度和右 Haar 测度**不一定相同**（见例 4、题 4）。

---

### 考点 2：用雅可比行列式求 Haar 测度密度（高频计算）

在做具体计算时，我们把抽象群上的积分转化为 $\mathbb{R}^d$ 上的普通多重积分，先明确三个记号的含义：
* **用实坐标 $x \in \mathbb{R}^d$ 参数化群 $G$**：意思是用 $d$ 个实数 $x = (x_1, \dots, x_d) \in U \subseteq \mathbb{R}^d$ 给群中每个元素唯一“编号”，记该群元素为 $g(x) \in G$，并记单位元 $e \in G$ 对应的坐标为 $x_e \in U$。
  * *例*：对 $G = \mathbb{C}^\times$，用 2 个实数 $x = (x_1, x_2) \in \mathbb{R}^2 \setminus \{(0,0)\}$ 表示群元 $g(x) = x_1 + ix_2$，单位元坐标 $x_e = (1, 0)$；对仿射群，用 $(a, b)$ 表示矩阵 $\begin{pmatrix} a & b \\ 0 & 1 \end{pmatrix}$，单位元坐标 $x_e = (1, 0)$。
* **密度函数 $w(x)$ 是什么对象**：$w: U \to \mathbb{R}_{>0}$ 是一个**正实值标量函数**（每个坐标点 $x$ 对应一个**正实数**，类似极坐标 $r\,dr\,d\theta$ 里的 $r$ 或球坐标里的 $\sin\beta$）。Haar 测度在实坐标下写作 $d\mu(x) = w(x)\,dx$（其中 $dx = dx_1\cdots dx_d$ 是 $d$ 维欧氏体积微元），即 $\int_G f(g)\,d\mu(g) = \int_U f(g(x))\,w(x)\,dx$。
* **坐标下的左乘映射 $L_a$（及 $a$ 是什么对象）**：固定一个群元素 $g(a) \in G$，其中 **$a \in U \subseteq \mathbb{R}^d$ 是这个固定群元素的实坐标**。用 $g(a)$ 左乘任意群元素 $g(x) \in G$，得到新群元素 $g(a)\cdot g(x) = g(y) \in G$，对应的坐标变换 $y = L_a(x)$（映射 $L_a: U \to U \subseteq \mathbb{R}^d$）就称为坐标下的**左乘映射**。由于 $g(a)\cdot e = g(a)$，恒有 $L_a(x_e) = a$。

#### 万能公式（两步秒杀 + 2 行推导）
1. 固定群元坐标 $a \in U$，写出坐标下的**左乘映射** $y = L_a(x)$，计算它的 $d \times d$ 实雅可比矩阵 $J_{L_a}(x) = \dfrac{\partial y}{\partial x}$ 及其行列式的绝对值 $|\det J_{L_a}(x)|$。
2. **推导（忘公式时现场 2 行推出）**：在 $\int_U f(g(y))\,w(y)\,dy$ 中做多元换元 $y = L_a(x)$，得 $dy = |\det J_{L_a}(x)|\,dx$，于是
   $$\int_U f(g(y))\,w(y)\,dy = \int_U f\big(g(L_a(x))\big)\,w(L_a(x))\,|\det J_{L_a}(x)|\,dx = \int_U f\big(g(a)\,g(x)\big)\,w(L_a(x))\,|\det J_{L_a}(x)|\,dx.$$
   要使它对任意 $f$ 都等于 $\int_U f\big(g(a)\,g(x)\big)\,w(x)\,dx$（左不变性），被积权重必须逐点相等：
   $$w(L_a(x))\,|\det J_{L_a}(x)| = w(x).$$
   **取 $x = x_e$**（单位元坐标，此时 $L_a(x_e) = a$），立刻解出任意坐标 $a$ 处的密度函数（差一个整体正常数 $w_L(x_e) > 0$）：
   $$\boxed{w_L(a) = \frac{w_L(x_e)}{|\det J_{L_a}(x_e)|}}$$
3. 同理，对由 $g(x)\cdot g(a) = g(R_a(x))$ 定义的坐标**右乘映射** $R_a: U \to U$（满足 $R_a(x_e) = a$），右不变测度密度为：
   $$\boxed{w_R(a) = \frac{w_R(x_e)}{|\det J_{R_a}(x_e)|}}$$

#### 速查表
| 群 $G$ | 左 Haar 测度 | 右 Haar 测度 |
| :--- | :--- | :--- |
| $(\mathbb{R}, +)$ | $dx$ | $dx$ |
| $(\mathbb{R}_{>0}, \times)$ | $\dfrac{dx}{x}$ | $\dfrac{dx}{x}$ |
| $(\mathbb{C}^\times, \times)$ | $\dfrac{d^2z}{|z|^2}$ | $\dfrac{d^2z}{|z|^2}$ |
| $GL(n, \mathbb{R})$ | $\dfrac{dA}{|\det A|^n}$ | $\dfrac{dA}{|\det A|^n}$ |
| 仿射群 $\begin{pmatrix} a & b \\ 0 & 1 \end{pmatrix}$ ($a>0$) | $\dfrac{da\,db}{a^2}$ | $\dfrac{da\,db}{a}$ |

---

### 考点 3：$U(1)$、$SU(2)$、$SO(3)$ 的显式归一化 Haar 测度与商空间积分

1. **$U(1) \cong SO(2)$**：参数 $z = e^{i\theta}$，$\theta \in [0, 2\pi)$，
   $$d\mu(\theta) = \frac{d\theta}{2\pi}.$$

2. **$SU(2)$**（讲义统一采用 $z\text{-}y\text{-}z$ 欧拉角约定）：
   $$u(\alpha,\beta,\gamma) = e^{-i\alpha\sigma_3/2}\,e^{-i\beta\sigma_2/2}\,e^{-i\gamma\sigma_3/2} = \begin{pmatrix} e^{-i(\alpha+\gamma)/2}\cos\frac{\beta}{2} & -e^{-i(\alpha-\gamma)/2}\sin\frac{\beta}{2} \\ e^{i(\alpha-\gamma)/2}\sin\frac{\beta}{2} & e^{i(\alpha+\gamma)/2}\cos\frac{\beta}{2} \end{pmatrix}.$$
   * 参数范围：$\alpha \in [0, 2\pi),\; \beta \in [0, \pi],\; \gamma \in [0, 4\pi)$（注意 $\gamma$ 到 $4\pi$！）。
   * 归一化 Haar 测度：
     $$\boxed{du = \frac{\sin\beta}{16\pi^2}\,d\alpha\,d\beta\,d\gamma}$$
   * **推导来源（防备考推导）**：令 $u$ 第一行为 $(a, b)$，度规 $ds^2 = |da|^2 + |db|^2 = \frac{1}{2}\operatorname{Tr}(du^\dagger du) = \frac{1}{4}(d\beta^2 + d\alpha^2 + d\gamma^2 + 2\cos\beta\,d\alpha\,d\gamma)$，度规矩阵行列式 $\det M = \frac{\sin^2\beta}{64}$，故体积元 $\sqrt{\det M}\,d\alpha d\beta d\gamma = \frac{\sin\beta}{8}d\alpha d\beta d\gamma$；积分得 $S^3$ 体积 $2\pi^2$，归一化后得 $\frac{\sin\beta}{16\pi^2}d\alpha d\beta d\gamma$。

3. **$SO(3) \cong SU(2)/\{\pm I\}$**：
   * 参数范围：$\alpha \in [0, 2\pi),\; \beta \in [0, \pi],\; \gamma \in [0, 2\pi)$（$\gamma$ 增加 $2\pi$ 时 $u \mapsto -u$，对应同一个旋转 $R$）。
   * 归一化 Haar 测度：
     $$\boxed{dR = \frac{\sin\beta}{8\pi^2}\,d\alpha\,d\beta\,d\gamma}$$
   * **记忆法**：球面面积元 $\sin\beta\,d\beta\,d\alpha$（积分 $4\pi$）乘自转角 $d\gamma$（积分 $2\pi$），总归一化因子 $4\pi \times 2\pi = 8\pi^2$。

4. **商空间 $G/H$ 积分（特别是 $S^2 \cong SO(3)/SO(2)$）**：
   $$\int_G f(g)\,dg = \int_{G/H}\left(\int_H f(gh)\,dh\right)d(gH).$$
   * **实战技巧**：若被积函数只依赖旋转后北极的方向 $Re_3$（与绕 $z$ 轴的首次旋转 $\gamma$ 无关），直接把 $\gamma$ 积掉得 $2\pi$，积分立刻化为**单位球面 $S^2$ 上的均匀平均**：
     $$\int_{SO(3)} F(Re_3)\,dR = \frac{1}{4\pi}\int_0^{2\pi}d\alpha\int_0^\pi F(\sin\beta\cos\alpha,\sin\beta\sin\alpha,\cos\beta)\,\sin\beta\,d\beta.$$

---

### 考点 4：Haar 测度在表示论中的应用

> **自包含概念回顾**：
> * **埃尔米特内积** $\langle v, w\rangle$：满足共轭对称 $\langle v, w\rangle = \overline{\langle w, v\rangle}$、对一侧线性（对另一侧共轭线性）及正定性（$v \neq 0 \Rightarrow \langle v, v\rangle > 0$）。
> * **酉化（Unitarizable）**：存在一个 $G$-不变内积 $\langle \rho(g)v, \rho(g)w\rangle_G = \langle v, w\rangle_G$（等价于存在可逆矩阵 $S$ 使所有 $S\rho(g)S^{-1}$ 都是酉矩阵；因为酉矩阵必可对角化，所以**可酉化 $\Rightarrow$ 每个 $\rho(g)$ 都可对角化**）。
> * **特征标与不可约判据**：$\chi(g) = \operatorname{Tr}(\rho(g))$；对紧群，两个不可约特征标正交归一，且表示 $(V, \rho)$ 不可约 $\iff \int_G |\chi(g)|^2\,dg = 1$。

1. **紧群表示的酉化（Theorem 8.9）**：任取 $V$ 上一个埃尔米特内积 $\langle\cdot,\cdot\rangle_0$，通过 Haar 平均构造 $G$-不变内积：
   $$\langle v, w\rangle_G = \int_G \langle \rho(g)v, \rho(g)w\rangle_0\,dg.$$
   用右不变性验证 $\langle \rho(h)v, \rho(h)w\rangle_G = \langle v, w\rangle_G$；正定性来自紧集上正连续函数有正最小值 $m > 0$。
2. **不变子空间投影 & 交织算符构造**：
   * $P = \int_G \rho(g)\,dg$ 是到不变子空间 $V^G = \{v \in V : \rho(g)v = v,\;\forall g\in G\}$ 的投影算符（$P^2 = P$，$\rho(h)P = P\rho(h) = P$）。
   * $S = \int_G \rho_2(g)A\rho_1(g)^{-1}\,dg$ 必为交织算符（$\rho_2(h)S = S\rho_1(h)$）。
3. **与特征标正交性（Ch.9）的衔接**：$\langle \chi_1, \chi_2\rangle = \int_G \overline{\chi_1(g)}\chi_2(g)\,dg$。

---

## 二、精讲例题（6 道，覆盖全部核心考点）

### 例 1（有限群 Haar 测度）
设 $G$ 是有限群，证明任何满足左不变性的归一化权函数 $w: G \to \mathbb{R}_{>0}$（$\sum_{g \in G} w(g) = 1$）必为 $w(g) = \frac{1}{|G|}$。

**解**：  
由左不变性，对任意函数 $f$ 与任意 $h \in G$，令 $k = hg$（即 $g = h^{-1}k$）：
$$\sum_{g \in G} w(g)f(g) = \sum_{g \in G} w(g)f(hg) = \sum_{k \in G} w(h^{-1}k)f(k).$$
对固定 $k_0 \in G$，取示性函数 $f(k) = \delta_{k, k_0}$，得 $w(k_0) = w(h^{-1}k_0)$。令 $h = k_0$ 即得 $w(k_0) = w(e)$，故所有权重相等。由归一化条件 $\sum_{g \in G} w(g) = |G|w(e) = 1$，得 $w(g) = \frac{1}{|G|}$。 $\square$

---

### 例 2（紧性判据）
证明 $U(n)$ 是紧群，而 $SL(n, \mathbb{R})$（$n \ge 2$）是非紧群。

**解**：
* **$U(n)$ 紧**：
  1. **闭性**：设 $U_k \in U(n)$ 逐元素收敛于矩阵 $U$。矩阵乘法和共轭转置对元素连续，故
     $$U^\dagger U = \lim_{k\to\infty} (U_k^\dagger U_k) = I,$$
     从而 $U \in U(n)$，闭性得证。
  2. **有界性**：$U^\dagger U = I$ 的第 $j$ 个对角元给出 $\sum_{i=1}^n |U_{ij}|^2 = 1$，故对所有 $i, j$ 均有 $|U_{ij}| \le 1$，有界性得证。  
  由 Heine–Borel 定理，$U(n)$ 是紧群。
* **$SL(n, \mathbb{R})$（$n \ge 2$）非紧**：  
  考虑矩阵族 $A(t) = \operatorname{diag}(t, t^{-1}, 1, \dots, 1)$（$t > 0$）。显然 $\det A(t) = 1$，故 $A(t) \in SL(n, \mathbb{R})$；但当 $t \to +\infty$ 时，左上角元素 $t \to \infty$，无界，因此 $SL(n, \mathbb{R})$ 非紧。 $\square$

---

### 例 3（雅可比求复数乘法群 Haar 测度 — 对标 HW07 Problem 26(1)）
设 $G = \mathbb{C}^\times = \mathbb{C}\setminus\{0\}$（乘法群），记 $d^2z = d(\operatorname{Re} z)\,d(\operatorname{Im} z)$。求左乘 $z \mapsto az$（$a \in G$）的实雅可比行列式，并求出形如 $w(|z|)d^2z$ 的 Haar 测度（精确到整体常数）。

**解**：  
记 $z = x + iy$，$a = u + iv$（$x, y, u, v \in \mathbb{R}$）。则
$$az = (ux - vy) + i(vx + uy).$$
左乘映射 $L_a: (x, y) \mapsto (ux - vy,\; vx + uy)$ 的实雅可比矩阵为
$$J_{L_a}(x, y) = \begin{pmatrix} u & -v \\ v & u \end{pmatrix},$$
其行列式为
$$\det J_{L_a} = u^2 + v^2 = |a|^2 > 0.$$
由左不变条件 $w(|az|)\,|\det J_{L_a}| = w(|z|)$，得
$$w(|a|\cdot |z|)\,|a|^2 = w(|z|).$$
取 $z = 1$，得 $w(|a|) = \dfrac{w(1)}{|a|^2}$。因此 Haar 测度为（$C > 0$ 为任意常数）：
$$d\mu(z) = C\,\frac{d^2z}{|z|^2}.$$

---

### 例 4（左、右 Haar 测度不同的经典反例）
考虑一维仿射群
$$G = \left\{g(a, b) = \begin{pmatrix} a & b \\ 0 & 1 \end{pmatrix} : a > 0,\; b \in \mathbb{R}\right\}.$$
分别求出 $G$ 的左 Haar 测度与右 Haar 测度，并说明二者不同。

**解**：  
乘法法则为 $g(a_1, b_1)g(a_2, b_2) = g(a_1a_2,\; a_1b_2 + b_1)$，单位元为 $(1, 0)$。
1. **左 Haar 测度**：固定 $(a, b)$，左乘映射 $L_{(a,b)}(x, y) = (ax,\; ay + b)$。其雅可比矩阵为
   $$J_{L_{(a,b)}} = \begin{pmatrix} a & 0 \\ 0 & a \end{pmatrix}, \qquad \det J_{L_{(a,b)}} = a^2.$$
   由 $w_L(a, b) = w_L(1, 0)/|\det J_{L_{(a,b)}}|$，得左 Haar 测度：
   $$d\mu_L(a, b) = \frac{da\,db}{a^2}.$$
2. **右 Haar 测度**：固定 $(a, b)$，右乘映射 $R_{(a,b)}(x, y) = (xa,\; xb + y)$。其雅可比矩阵为
   $$J_{R_{(a,b)}} = \begin{pmatrix} a & 0 \\ b & 1 \end{pmatrix}, \qquad \det J_{R_{(a,b)}} = a.$$
   故右 Haar 测度为：
   $$d\mu_R(a, b) = \frac{da\,db}{a}.$$

显然 $d\mu_L$ 与 $d\mu_R$ 不成常数倍关系，故 $G$ 的左、右 Haar 测度不同（这也从侧面说明 $G$ 必非紧）。

---

### 例 5（$SO(3)$ 欧拉角积分与概率 — 对标 HW07 Problem 26(2)）
设 $R \in SO(3)$ 服从归一化 Haar 测度，$e_3 = (0, 0, 1)^T$。
1. 求概率 $\mathbb{P}((Re_3)\cdot e_3 \ge c)$（$-1 \le c \le 1$）；
2. 求期望 $\mathbb{E}\big[((Re_3)\cdot e_3)^2\big]$。

**解**：  
在 $z\text{-}y\text{-}z$ 欧拉角下，$R = R_z(\alpha)R_y(\beta)R_z(\gamma)$。因为 $R_z(\gamma)e_3 = e_3$，且 $R_y(\beta)e_3 = (\sin\beta, 0, \cos\beta)^T$，再作用 $R_z(\alpha)$ 不改变第 3 分量，所以
$$(Re_3)\cdot e_3 = \cos\beta.$$
使用归一化 Haar 测度 $dR = \dfrac{\sin\beta}{8\pi^2}\,d\alpha\,d\beta\,d\gamma$（$\alpha, \gamma \in [0, 2\pi)$，$\beta \in [0, \pi]$）：

1. 条件 $\cos\beta \ge c$ 对应 $\beta \in [0, \arccos c]$，故
   $$\mathbb{P}((Re_3)\cdot e_3 \ge c) = \frac{1}{8\pi^2}\int_0^{2\pi}d\alpha\int_0^{2\pi}d\gamma\int_0^{\arccos c}\sin\beta\,d\beta = \frac{1}{2}\big[-\cos\beta\big]_0^{\arccos c} = \frac{1 - c}{2}.$$
   （直观理解：随机旋转把北极均匀洒在球面上，$\cos\beta$ 在 $[-1, 1]$ 上均匀分布！）
2. 期望为
   $$\mathbb{E}[\cos^2\beta] = \frac{1}{2}\int_0^\pi \cos^2\beta\,\sin\beta\,d\beta = \frac{1}{2}\int_{-1}^1 t^2\,dt = \frac{1}{3}.$$

---

### 例 6（紧群表示酉化定理 + 非紧反例）
1. 证明：紧群 $G$ 的任意连续有限维复表示 $(V, \rho)$ 都可以酉化（存在 $G$-不变埃尔米特内积）。
2. 举一个非紧群表示不能酉化的反例，并证明它不能酉化。

**解**：
1. 在 $V$ 上任取一个埃尔米特内积 $\langle\cdot, \cdot\rangle_0$，利用 $G$ 的归一化 Haar 测度定义
   $$\langle v, w\rangle_G = \int_G \langle \rho(g)v, \rho(g)w\rangle_0\,dg.$$
   * **埃尔米特内积**：共轭对称性与线性性由积分的线性性直接继承；对任意 $v \neq 0$，函数 $g \mapsto \langle \rho(g)v, \rho(g)v\rangle_0$ 在紧群 $G$ 上连续且处处严格大于 $0$，故有正最小值 $m > 0$，从而 $\langle v, v\rangle_G \ge m \int_G dg = m > 0$（正定）。
   * **$G$-不变性**：对任意 $h \in G$，利用右不变性（令 $g' = gh$）：
     $$\langle \rho(h)v, \rho(h)w\rangle_G = \int_G \langle \rho(gh)v, \rho(gh)w\rangle_0\,dg = \int_G \langle \rho(g')v, \rho(g')w\rangle_0\,dg' = \langle v, w\rangle_G.$$
   在此内积的一组标准正交基下，所有 $\rho(g)$ 均为酉矩阵。 $\square$

2. **反例**：取非紧群 $G = (\mathbb{R}, +)$ 及二维表示 $\rho(t) = \begin{pmatrix} 1 & t \\ 0 & 1 \end{pmatrix}$。  
   若它可酉化，则每个 $\rho(t)$ 都相似于酉矩阵，因而**可对角化**。但 $\rho(1) = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ 仅有唯一特征值 $1$ 且不是单位矩阵，不可对角化，矛盾。故 $\rho$ 不能酉化。 $\square$

---

## 三、精选习题（8 道，与例题完全不重复，共 14 题）

> 建议先遮住解答独立做一遍，做完对照下方参考答案。

### 习题 1（三大不变性的短证明）
假设已知紧群 $G$ 存在唯一的归一化左 Haar 测度 $\mu$（$\mu(G) = 1$）。请仅用左不变性与唯一性，证明 $\mu$ 自动满足：
1. 右不变性：$\mu(Ah) = \mu(A)$；
2. 求逆不变性：$\mu(A^{-1}) = \mu(A)$。

### 习题 2（正实数乘法群）
求 $G = (\mathbb{R}_{>0}, \times)$ 的左 Haar 测度，并直接验证它同时满足右不变性和求逆不变性（即 $f(x^{-1})$ 的积分不变）。

### 习题 3（一般线性群 $GL(n, \mathbb{R})$）
记 $dA = \prod_{i,j=1}^n dA_{ij}$ 为 $n \times n$ 实矩阵空间上的普通勒贝格测度。求 $GL(n, \mathbb{R})$ 的左 Haar 测度和右 Haar 测度。

### 习题 4（$2 \times 2$ 上三角群）
求群 $B = \left\{\begin{pmatrix} x & y \\ 0 & z \end{pmatrix} : x > 0,\; z > 0,\; y \in \mathbb{R}\right\}$ 的左 Haar 测度与右 Haar 测度。

### 习题 5（三维实海森堡群）
求三维实海森堡群
$$H_3 = \left\{\begin{pmatrix} 1 & x & z \\ 0 & 1 & y \\ 0 & 0 & 1 \end{pmatrix} : x, y, z \in \mathbb{R}\right\}$$
的左 Haar 测度与右 Haar 测度。由此说明：非紧群的左、右 Haar 测度也可能相等。

### 习题 6（$U(1)$ 积分与特征标正交性）
利用 $U(1)$ 的归一化 Haar 测度 $d\mu(\theta) = \frac{d\theta}{2\pi}$，计算积分
$$I_{m,n} = \int_{U(1)} z^m \bar{z}^n\,d\mu(z) \qquad (m, n \in \mathbb{Z}),$$
并据此计算函数 $f(z) = (z + 2\bar{z})^2$ 在 $U(1)$ 上的平均值 $\int_{U(1)} |f(z)|^2\,d\mu(z)$。

### 习题 7（$SU(2)$ 矩阵元积分 — 对标 Peter–Weyl / Schur 正交关系）
用 $SU(2)$ 的归一化 Haar 测度 $du = \frac{\sin\beta}{16\pi^2}\,d\alpha\,d\beta\,d\gamma$，直接计算下面两个积分：
1. $\displaystyle\int_{SU(2)} |u_{11}|^2\,du$；
2. $\displaystyle\int_{SU(2)} u_{11}\bar{u}_{12}\,du$。

### 习题 8（$SO(3)$ 特征标积分与不可约性检验）
已知 $SO(3)$ 在 $z\text{-}y\text{-}z$ 欧拉角下旋转矩阵的迹为
$$\operatorname{Tr}(R) = \cos\beta + (1 + \cos\beta)\cos(\alpha + \gamma).$$
利用归一化 Haar 测度 $dR = \frac{\sin\beta}{8\pi^2}\,d\alpha\,d\beta\,d\gamma$ 直接计算：
1. $\displaystyle\int_{SO(3)} \operatorname{Tr}(R)\,dR$；
2. $\displaystyle\int_{SO(3)} \big(\operatorname{Tr}(R)\big)^2\,dR$。
（并说明第 2 问的结果如何验证 $SO(3)$ 的三维定义表示是不可约的。）

---

## 四、习题参考解答

### 习题 1 解答
1. **右不变性**：固定 $h \in G$，定义新测度 $\nu_h(A) = \mu(Ah)$。对任意 $k \in G$，由结合律和 $\mu$ 的左不变性：
   $$\nu_h(kA) = \mu(k(Ah)) = \mu(Ah) = \nu_h(A), \qquad \nu_h(G) = \mu(Gh) = \mu(G) = 1.$$
   故 $\nu_h$ 也是归一化左 Haar 测度。由唯一性得 $\nu_h = \mu$，即 $\mu(Ah) = \mu(A)$。
2. **求逆不变性**：定义新测度 $\nu(A) = \mu(A^{-1})$。利用 $(kA)^{-1} = A^{-1}k^{-1}$ 及刚刚证得的右不变性：
   $$\nu(kA) = \mu(A^{-1}k^{-1}) = \mu(A^{-1}) = \nu(A), \qquad \nu(G) = \mu(G^{-1}) = \mu(G) = 1.$$
   由唯一性再次得 $\nu = \mu$，即 $\mu(A^{-1}) = \mu(A)$。 $\square$

---

### 习题 2 解答
左乘 $L_a(x) = ax$ 的导数（1 维雅可比）为 $a > 0$，故 $w_L(a) = w_L(1)/a$，取 $w_L(1) = 1$ 得
$$d\mu(x) = \frac{dx}{x}.$$
* **右不变**：群交换，显然右不变。
* **求逆不变**：令 $y = x^{-1}$（$x = y^{-1}$，$dx = -y^{-2}dy$），则
  $$\int_0^\infty f(x^{-1})\,\frac{dx}{x} = \int_\infty^0 f(y)\,\frac{-y^{-2}\,dy}{y^{-1}} = \int_0^\infty f(y)\,\frac{dy}{y}.$$

---

### 习题 3 解答
固定 $A \in GL(n, \mathbb{R})$，将 $X \in GL(n, \mathbb{R})$ 按**列向量**排成 $X = (x_1, \dots, x_n)$。
* **左乘** $L_A(X) = AX = (Ax_1, \dots, Ax_n)$：这是对 $n$ 个列向量各自独立左乘 $A$ 的线性变换，因此其在 $\mathbb{R}^{n^2}$ 上的雅可比矩阵是分块对角阵 $\operatorname{diag}(A, A, \dots, A)$（共 $n$ 个 $A$），故
  $$|\det J_{L_A}| = |\det A|^n \implies d\mu_L(A) = \frac{dA}{|\det A|^n}.$$
* **右乘** $R_A(X) = XA$：按**行向量**排布，$XA$ 对 $n$ 个行向量各自独立右乘 $A$（等价于列向量左乘 $A^T$），雅可比行列式同样为 $|\det A^T|^n = |\det A|^n$，故右 Haar 测度同样是 $\dfrac{dA}{|\det A|^n}$。

---

### 习题 4 解答
乘法：$\begin{pmatrix} a & b \\ 0 & c \end{pmatrix}\begin{pmatrix} x & y \\ 0 & z \end{pmatrix} = \begin{pmatrix} ax & ay + bz \\ 0 & cz \end{pmatrix}$，单位元 $(1, 0, 1)$。
* **左乘** $L_{(a,b,c)}(x, y, z) = (ax,\; ay + bz,\; cz)$，雅可比矩阵：
  $$J_L = \begin{pmatrix} a & 0 & 0 \\ 0 & a & b \\ 0 & 0 & c \end{pmatrix}, \quad \det J_L = a^2 c \implies d\mu_L(x, y, z) = \frac{dx\,dy\,dz}{x^2 z}.$$
* **右乘** $R_{(a,b,c)}(x, y, z) = (xa,\; xb + yc,\; zc)$，雅可比矩阵：
  $$J_R = \begin{pmatrix} a & 0 & 0 \\ b & c & 0 \\ 0 & 0 & c \end{pmatrix}, \quad \det J_R = a c^2 \implies d\mu_R(x, y, z) = \frac{dx\,dy\,dz}{x z^2}.$$

---

### 习题 5 解答
记群元素为 $(x, y, z)$，矩阵乘法给出 $(a, b, c)\cdot(x, y, z) = (a + x,\; b + y,\; c + z + ay)$。
* **左乘** $L_{(a,b,c)}(x, y, z) = (a + x,\; b + y,\; c + z + ay)$，雅可比矩阵：
  $$J_L = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & a & 1 \end{pmatrix}, \quad \det J_L = 1 \implies d\mu_L = dx\,dy\,dz.$$
* **右乘** $R_{(a,b,c)}(x, y, z) = (x + a,\; y + b,\; z + c + xb)$，雅可比矩阵：
  $$J_R = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ b & 0 & 1 \end{pmatrix}, \quad \det J_R = 1 \implies d\mu_R = dx\,dy\,dz.$$
两者完全相等，均为普通勒贝格测度 $dx\,dy\,dz$。

---

### 习题 6 解答
1. $z = e^{i\theta}$，故
   $$I_{m,n} = \frac{1}{2\pi}\int_0^{2\pi} e^{i(m-n)\theta}\,d\theta = \delta_{m,n} = \begin{cases} 1, & m = n, \\ 0, & m \neq n. \end{cases}$$
   （这正是 $U(1)$ 不可约特征标 $\chi_m(z) = z^m$ 的正交关系。）
2. 展开 $f(z) = z^2 + 4 + 4\bar{z}^2$，由上面 $z^2, 1, \bar{z}^2$ 两两正交且模长为 $1$，直接得：
   $$\int_{U(1)} |f(z)|^2\,d\mu(z) = |1|^2 + |4|^2 + |4|^2 = 1 + 16 + 16 = 33.$$

---

### 习题 7 解答
由欧拉角公式，$u_{11} = e^{-i(\alpha+\gamma)/2}\cos\frac{\beta}{2}$，$u_{12} = -e^{-i(\alpha-\gamma)/2}\sin\frac{\beta}{2}$。
1. $|u_{11}|^2 = \cos^2\frac{\beta}{2} = \frac{1+\cos\beta}{2}$，与 $\alpha, \gamma$ 无关：
   $$\int_{SU(2)} |u_{11}|^2\,du = \frac{1}{16\pi^2}(2\pi)(4\pi)\int_0^\pi \frac{1+\cos\beta}{2}\sin\beta\,d\beta = \frac{1}{4}\left[-\cos\beta + \frac{\sin^2\beta}{2}\right]_0^\pi = \frac{1}{2}.$$
   （恰好等于 Schur/Peter–Weyl 正交关系给出的 $\frac{1}{\dim V} = \frac{1}{2}$！）
2. $u_{11}\bar{u}_{12} = -e^{-i\gamma}\cos\frac{\beta}{2}\sin\frac{\beta}{2}$。对 $\gamma \in [0, 4\pi)$ 积分：
   $$\int_0^{4\pi} e^{-i\gamma}\,d\gamma = 0 \implies \int_{SU(2)} u_{11}\bar{u}_{12}\,du = 0.$$

---

### 习题 8 解答
设 $s = \alpha + \gamma$。由于 $\alpha, \gamma \in [0, 2\pi)$，对任意固定 $\alpha$，有
$$\frac{1}{2\pi}\int_0^{2\pi}\cos(\alpha + \gamma)\,d\gamma = 0, \qquad \frac{1}{2\pi}\int_0^{2\pi}\cos^2(\alpha + \gamma)\,d\gamma = \frac{1}{2}.$$
1. 积分第一问：
   $$\int_{SO(3)} \operatorname{Tr}(R)\,dR = \frac{1}{2}\int_0^\pi \cos\beta\,\sin\beta\,d\beta + 0 = 0.$$
2. 展开 $\big(\operatorname{Tr}(R)\big)^2 = \cos^2\beta + 2\cos\beta(1+\cos\beta)\cos(\alpha+\gamma) + (1+\cos\beta)^2\cos^2(\alpha+\gamma)$。先对 $\alpha, \gamma$ 平均，交叉项为 $0$，$\cos^2(\alpha+\gamma)$ 平均为 $\frac{1}{2}$，剩下：
   $$\int_{SO(3)} \big(\operatorname{Tr}(R)\big)^2\,dR = \frac{1}{2}\int_0^\pi \left[\cos^2\beta + \frac{1}{2}(1+\cos\beta)^2\right]\sin\beta\,d\beta.$$
   令 $t = \cos\beta \in [-1, 1]$：
   $$= \frac{1}{2}\int_{-1}^1 \left(t^2 + \frac{1 + 2t + t^2}{2}\right)dt = \frac{1}{2}\int_{-1}^1 \left(\frac{3}{2}t^2 + t + \frac{1}{2}\right)dt = \frac{1}{2}\left(1 + 0 + 1\right) = 1.$$
**意义**：$\|\chi\|^2 = \int_{SO(3)} |\operatorname{Tr}(R)|^2\,dR = 1$，由特征标不可约判据可知，$SO(3)$ 的三维定义表示是**不可约表示**。
