# 群表示、不可约分解与特征标理论（自包含考试版）

> **使用说明**：本讲义整合课程讲义 [GT-ch07.pdf](../Lecture%20notes/GT-ch07.pdf)（§7.2–7.5）、[GT-ch08.pdf](../Lecture%20notes/GT-ch08.pdf)（§8.1, 8.3–8.4）与 [GT-ch09.pdf](../Lecture%20notes/GT-ch09.pdf)（§9.1–9.6），按**从零搭建、绝不跳步**的认知逻辑重新编排。
> * **自包含**：第零章一次性把前置名词讲透，正文不出现未定义概念；
> * **体例统一**：全篇严格按 **定义 $\to$ 例子 $\to$ 定理 $\to$ 重要定理给出可默写证明** 展开；
> * **明确黑盒**：只对泛函分析/测度论等考试不考的硬核证明打上【黑盒】标签，其余高频定理全部给出完整、精炼的证明；
> * **直通考场**：文末完整演练了作业 HW4–HW8 与去年期末真题（$A_4$ 特征标表、$SO(3)\downarrow D_3$ 分解与电偶极选择定则）。

---

## 零、前置工具箱（零黑箱概念字典）

阅读正文前，先确认以下 6 个基础概念与记号（后面全程沿用）：

1. **复内积与幺正算符（物理惯例）**：
   复向量空间 $V$ 上的内积 $\langle u, v\rangle \in \mathbb{C}$ 满足：对**第一变元共轭线性**、对**第二变元线性**（$\langle au, bv\rangle = \bar{a}b\langle u,v\rangle$）、共轭对称（$\langle u,v\rangle = \overline{\langle v,u\rangle}$）和正定性（$\langle v,v\rangle > 0$ 对 $v\neq 0$）。
   * 线性算符 $U: V\to V$ 称为**幺正的（unitary）**，如果 $\langle Uu, Uv\rangle = \langle u, v\rangle$（$\forall u,v\in V$）。在标准正交基下，其矩阵满足 $U^\dagger U = \mathbf{1}$（即 $U^{-1} = U^\dagger = \overline{U}^T$）。
2. **矩阵的迹（Trace）与相似不变性**：
   对 $n\times n$ 矩阵 $A$，$\operatorname{Tr} A = \sum_{i=1}^n A_{ii}$。核心性质：
   $$\operatorname{Tr}(AB) = \operatorname{Tr}(BA) \implies \operatorname{Tr}(S^{-1}AS) = \operatorname{Tr} A.$$
   因此线性算符的迹与基的选取无关。
3. **群同态与第一同构定理**：
   映射 $\varphi: G\to H$ 若满足 $\varphi(g_1g_2)=\varphi(g_1)\varphi(g_2)$，称为**群同态**；其**核** $\ker\varphi = \{g\in G : \varphi(g)=e_H\}$ 必为 $G$ 的正规子群，且有 $G/\ker\varphi \cong \operatorname{im}\varphi$。
4. **共轭类与类函数**：
   * 群 $G$ 中两元素 $g, g'$ 若存在 $h\in G$ 使 $g' = hgh^{-1}$，则称它们**共轭**；与 $g$ 共轭的全体元素构成一个**共轭类（conjugacy class）**。有限群 $G$ 可无交地划分为若干共轭类 $C_1, C_2, \dots, C_r$（习惯取 $C_1 = \{e\}$），记大小 $c_a = |C_a|$，则 $\sum_{a=1}^r c_a = |G|$。
   * 定义在 $G$ 上的函数 $f: G\to\mathbb{C}$ 若在每个共轭类上取常值，即
     $$f(hgh^{-1}) = f(g) \qquad (\forall g,h\in G),$$
     则称 $f$ 为**类函数（class function）**。
5. **群平均的统一记号（对接 Haar 测度）**：
   对有限群 $G$ 或紧李群 $G$（如 $U(1), SU(2), SO(3)$），统一用 $\int_G f(g)\,dg$ 表示**归一化群平均**：
   $$\int_G f(g)\,dg := \begin{cases} \dfrac{1}{|G|}\displaystyle\sum_{g\in G} f(g), & G \text{ 为有限群}, \\[8pt] \text{归一化 Haar 积分（详见 } \text{Haar Measure (Exam Edition).md}\text{）}, & G \text{ 为紧群}. \end{cases}$$
   > **【黑盒】紧群群平均的四大性质**（有限群时由重排求和立得，紧群时直接引用 Haar 测度存在唯一性定理）：
   > $$\int_G 1\,dg = 1, \qquad \int_G f(hg)\,dg = \int_G f(gh)\,dg = \int_G f(g^{-1})\,dg = \int_G f(g)\,dg.$$
6. **全文默认约定**：除非特别说明，向量空间 $V$ 均为**有限维复向量空间**，紧李群的表示均默认连续。

---

## 一、线性表示、等价性与交织算符（对应 §7.2）

### 1.1 线性表示与矩阵表示

**定义 1.1（线性表示、忠实表示、幺正表示）**
设 $G$ 为群，$V$ 为（复或实）有限维向量空间，$GL(V)$ 为 $V$ 上全体可逆线性变换构成的群。
1. $G$ 在 $V$ 上的**线性表示（linear representation）**是一个群同态
   $$\rho : G \longrightarrow GL(V), \qquad \text{即 } \rho(g_1 g_2) = \rho(g_1)\rho(g_2)\quad (\forall g_1,g_2\in G).$$
   记作 $(V,\rho)$，$V$ 称为表示空间，$\dim V$ 称为表示的**维数**。由同态自动有 $\rho(e)=\mathbf{1}_V$ 与 $\rho(g^{-1})=\rho(g)^{-1}$。
2. 若 $\rho$ 是单射，即 $\ker\rho = \{g\in G : \rho(g)=\mathbf{1}_V\} = \{e\}$，则称该表示是**忠实的（faithful）**（能区分群中每一个元素）。
3. 若 $V$ 带有复内积，且每个 $\rho(g)$ 都是幺正算符（$\langle \rho(g)u, \rho(g)v\rangle = \langle u, v\rangle$），则称 $(V,\rho)$ 为**幺正表示（unitary representation）**。

**定义 1.2（矩阵表示与基变换）**
选定 $V$ 的一组有序基 $b = (\mathbf{e}_1,\dots,\mathbf{e}_n)$，$\rho(g)$ 在该基下的**表示矩阵** $D_b(g)\in GL(n,\mathbb{C})$ 由
$$\rho(g)\mathbf{e}_j = \sum_{i=1}^n D_b(g)_{ij}\,\mathbf{e}_i$$
定义（即第 $j$ 列是 $\rho(g)\mathbf{e}_j$ 的坐标）。它满足 $D_b(g_1g_2) = D_b(g_1)D_b(g_2)$ 与 $D_b(e) = \mathbf{1}_n$。
若换成新基 $\mathbf{e}'_j = \sum_i S_{ij}\mathbf{e}_i$（$S\in GL(n,\mathbb{C})$），则所有群元的表示矩阵被**同一个**可逆矩阵 $S$ 做相似变换：
$$D_{b'}(g) = S^{-1} D_b(g) S \qquad (\forall g\in G).$$

**例 1.1（循环群 $C_N$ 的一维表示与忠实/幺正判定，对标 HW5 P21）**
设 $C_N = \langle r \mid r^N = e\rangle$。一维复表示由非零复数 $z=\rho(r)$ 决定，必须满足 $z^N = 1$，故恰有 $N$ 个一维表示：
$$\rho_m(r^\ell) = e^{-2\pi i m\ell/N}, \qquad m = 0,1,\dots,N-1.$$
* **幺正性**：对所有 $m$ 均有 $|\rho_m(r^\ell)| = 1$，故全部幺正。
* **核与忠实性**：$e^{-2\pi i m\ell/N} = 1 \iff N \mid m\ell \iff \dfrac{N}{d}\mid \ell$，其中 $d = \gcd(m,N)$。故 $\ker\rho_m = \langle r^{N/d}\rangle$（阶为 $d$），**忠实 $\iff \gcd(m,N)=1$**。
* 特别地，$m=0$ 时 $\rho_0(g)\equiv 1$ 称为**一维平凡表示**（对任意群都存在）。

---

### 1.2 交织算符与表示等价

**定义 1.3（交织算符与等价表示）**
设 $(V_1,\rho_1)$ 与 $(V_2,\rho_2)$ 是同一个群 $G$ 的两个表示。
1. 线性映射 $A: V_1\to V_2$ 称为**交织算符（intertwiner）**，如果它与群作用可交换：
   $$A\rho_1(g) = \rho_2(g)A \qquad (\forall g\in G).$$
   全体交织算符构成线性空间，记为 $\operatorname{Hom}_G(V_1, V_2)$。当 $V_1=V_2=V$ 时记为 $\operatorname{End}_G(V)$。
   > **物理直觉**：与对称群对易的哈密顿量（$[H,\rho(g)]=0$）正是 $\operatorname{End}_G(V)$ 中的元素！
2. 若存在**可逆**交织算符 $A: V_1\to V_2$（等价于在矩阵形式下存在同一个可逆矩阵 $S$ 使 $D_2(g) = S D_1(g) S^{-1}$ 对一切 $g\in G$ 成立），则称两表示**等价（同构）**，记作 $V_1 \cong V_2$ 或 $\rho_1 \sim \rho_2$。

**例 1.2（判等价与否决等价的两个标准招数，对标 HW4 P19–20）**
* **证等价（构造 $S$）**：$SU(2)$ 的定义表示 $\rho(u)=u=\begin{pmatrix}\alpha&-\bar{\beta}\\\beta&\bar{\alpha}\end{pmatrix}$ 与其逐元素复共轭表示 $\bar{\rho}(u)=\bar{u}$ 等价。取 $S=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$，直接验证 $SuS^{-1}=\bar{u}$ 对所有 $u\in SU(2)$ 成立。
* **证不等价（拿中心元反证）**：对 $SU(N)$（$N\ge 3$），$\rho(u)=u$ 与 $\bar{\rho}(u)=\bar{u}$ **不等价**。因为取中心元 $u = \omega \mathbf{1}_N \in Z(SU(N))$（$\omega = e^{2\pi i/N}\notin\mathbb{R}$），若存在 $S$ 使 $S(\omega\mathbf{1}_N)S^{-1}=\bar{\omega}\mathbf{1}_N$，左边仍为 $\omega\mathbf{1}_N$，导出 $\omega = \bar{\omega}$，矛盾！（以后学完特征标后，也可以直接比 $\chi(g)$：等价表示必有相同特征标。）

---

## 二、常见表示积木与新表示的六种构造（对应 §7.3–7.4）

### 2.1 三类最常用的基础表示

1. **定义表示（Defining representation）**：矩阵群 $G\subset GL(n,\kappa)$ 直接用矩阵乘法作用在 $\kappa^n$ 上：$\rho(g)v = gv$（必忠实）。例如 $SO(3)$ 作用在 $\mathbb{R}^3$，$SU(2)$ 作用在 $\mathbb{C}^2$。
2. **置换表示（Permutation representation）**：设群 $G$ 作用在有限集 $X$ 上。以符号 $\{\mathbf{e}_x : x\in X\}$ 为标准正交基张成向量空间 $V_X$（维数 $|X|$），定义
   $$\rho_X(g)\mathbf{e}_x = \mathbf{e}_{g\cdot x}$$
   并线性延拓。矩阵每行每列恰有一个 $1$、其余为 $0$，自动是幺正表示。
   * **等价的函数空间写法**：在 $X$ 上的复函数空间 $\{f: X\to\mathbb{C}\}$ 上，作用为 $(\rho_X(g)f)(x) = f(g^{-1}\cdot x)$（取 $g^{-1}$ 保证左作用复合顺序）。
3. **左正则表示（Left regular representation）**：对有限群 $G$，取 $X=G$ 并让 $G$ 以左乘作用在自己身上，在基 $\{\mathbf{e}_h : h\in G\}$ 上定义
   $$L(g)\mathbf{e}_h = \mathbf{e}_{gh}$$
   （维数为 $|G|$，必然忠实）。函数空间写法为 $(L(g)f)(x) = f(g^{-1}x)$。
   > **例 2.1（$S_3$ 的 3 维置换表示）**：$S_3$ 置换 $\mathbb{C}^3$ 的基向量 $(\mathbf{e}_1,\mathbf{e}_2,\mathbf{e}_3)$，例如 $\rho((1\,2))\mathbf{e}_1=\mathbf{e}_2$。向量 $\mathbf{e}_1+\mathbf{e}_2+\mathbf{e}_3$ 在所有置换下不变，张成 1 维平凡子空间；其正交补 $V_{\mathrm{std}} = \{(v_1,v_2,v_3)^T : v_1+v_2+v_3=0\}$ 是 2 维不变子空间。

*(注：讲义 §7.3.1 的周期跃迁链/紧束缚模型本质上是“利用平移群 $C_N$ 的傅里叶基把哈密顿量块对角化”，做题看懂作业 HW5 P23 即可，这里不再展开。)*

---

### 2.2 构造新表示的六种标准运算

设 $(V,\rho_V)$ 与 $(W,\rho_W)$ 是群 $G$ 的表示，基分别为 $(\mathbf{e}_i)_{i=1}^n$ 与 $(\mathbf{f}_a)_{a=1}^m$。做题时，**不用深究泛性质/商空间等抽象构造**，直接抓住下面这六张“作用规则 + 矩阵怎么写”：

1. **直和表示（Direct sum，$V\oplus W$）**
   * **空间与维数**：有序对 $(v,w)$，维数 $\dim(V\oplus W) = n + m$。
   * **群作用**：$(\rho_V\oplus\rho_W)(g)(v,w) = (\rho_V(g)v,\; \rho_W(g)w)$。
   * **矩阵形式**：在拼接基 $(\mathbf{e}_1,\dots,\mathbf{e}_n,\mathbf{f}_1,\dots,\mathbf{f}_m)$ 下为**块对角矩阵**：
     $$D_{V\oplus W}(g) = \begin{pmatrix} D_V(g) & 0 \\ 0 & D_W(g) \end{pmatrix}.$$

2. **张量积表示（Tensor product，$V\otimes W$）**
   * **空间与维数**：把形式符号 $\mathbf{e}_i\otimes\mathbf{f}_a$ 当作一组基张成向量空间，满足双线性：$(c_1v_1+c_2v_2)\otimes w = c_1(v_1\otimes w)+c_2(v_2\otimes w)$（对第二因子同理），维数 $\dim(V\otimes W) = n\cdot m$。若 $V,W$ 有内积，则定义 $\langle v_1\otimes w_1, v_2\otimes w_2\rangle = \langle v_1,v_2\rangle\langle w_1,w_2\rangle$。
   * **群作用**（两边各作用各的）：
     $$(\rho_V\otimes\rho_W)(g)(v\otimes w) = \big(\rho_V(g)v\big)\otimes\big(\rho_W(g)w\big).$$
   * **矩阵形式**：按字典序排基时为**克罗内克积（Kronecker product）** $D_V(g)\otimes D_W(g)$，矩阵元为 $D_{V\otimes W}(g)_{(i,a),(j,b)} = D_V(g)_{ij}\,D_W(g)_{ab}$。

3. **限制表示（Restriction，$\rho|_L$）**
   * 若 $L \subset G$ 是子群，把群元限制在 $L$ 内即得 $L$ 的表示 $\rho|_L(\ell) := \rho(\ell)$（空间和矩阵完全不变，只是对称性变小了）。
   * **物理意义**：外场或晶格导致**对称性破缺**（如球对称 $SO(3)$ 降到点群 $D_3$），原来的不可约表示限制到子群后往往变成可约的，导致能级劈裂。

4. **对偶表示（Dual，$V^\vee$）与共轭表示（Conjugate，$\overline{V}$）**
   * **对偶表示**：$V^\vee = \operatorname{Hom}_{\mathbb{C}}(V,\mathbb{C})$ 是 $V$ 上全体线性泛函 $\ell: V\to\mathbb{C}$ 构成的空间，对偶基 $(\mathbf{e}^i)$ 满足 $\mathbf{e}^i(\mathbf{e}_j)=\delta^i_j$。群作用定义为
     $$(\rho^\vee(g)\ell)(v) = \ell\big(\rho(g^{-1})v\big).$$
     在对应对偶基下，表示矩阵是**逆转置**：
     $$D_{V^\vee}(g) = D_V(g^{-1})^T = \big(D_V(g)^{-1}\big)^T.$$
   * **共轭表示**：在共轭空间 $\overline{V}$ 上，表示矩阵就是**逐元素复共轭**：
     $$D_{\overline{V}}(g) = \overline{D_V(g)}.$$
   * **定理 2.1（幺正表示下对偶与共轭等价）**：若 $(V,\rho)$ 是幺正表示，在标准正交基下有 $D_V(g^{-1}) = D_V(g)^\dagger = \overline{D_V(g)}^T$，两边取转置立得
     $$D_{V^\vee}(g) = D_V(g^{-1})^T = \overline{D_V(g)} = D_{\overline{V}}(g).$$
     因此对有限群/紧群的幺正表示，**对偶表示与共轭表示完全等价**（矩阵相同）。

5. **算符空间上的诱导表示与不变张量**
   * 线性映射空间 $\operatorname{Hom}(V,W)$ 同构于 $W\otimes V^\vee$（映射 $w\otimes\ell \mapsto (x\mapsto \ell(x)w)$），其上自然的群作用是**共轭作用**：
     $$(g\cdot A) := \rho_W(g)\,A\,\rho_V(g)^{-1}.$$
   * **定义 2.2（不变子空间 $V^G$）**：表示 $(V,\rho)$ 中全体在群作用下不动的向量构成不变子空间 $V^G := \{v\in V : \rho(g)v = v,\; \forall g\in G\}$（在张量积中称为**不变张量**）。
   * **重要对应（对标 HW6 P24）**：在 $\operatorname{Hom}(V,W)$ 上，$g\cdot A = A \iff \rho_W(g)A = A\rho_V(g)$，故
     $$(W\otimes V^\vee)^G \cong \operatorname{Hom}_G(V,W), \qquad (V\otimes V^\vee)^G \cong \operatorname{End}_G(V).$$

6. **对称平方（$\operatorname{Sym}^2 V$）与外平方（$\bigwedge^2 V$）**
   在 $V\otimes V$ 上定义**交换算符** $\tau(v\otimes w) = w\otimes v$（满足 $\tau^2 = \mathbf{1}$ 且与群作用 $\rho(g)\otimes\rho(g)$ 对易）。利用投影算符 $\Pi_\pm = \frac{1}{2}(\mathbf{1}\pm\tau)$，可将 $V\otimes V$ 拆成两个 $G$-不变子空间的直和：
   $$V\otimes V = \operatorname{Sym}^2 V \oplus \bigwedge\nolimits^2 V,$$
   其中：
   * **对称平方** $\operatorname{Sym}^2 V = \{t\in V\otimes V : \tau t = t\}$，由对称张量 $\mathbf{e}_i\otimes\mathbf{e}_i$ 和 $\frac{1}{\sqrt{2}}(\mathbf{e}_i\otimes\mathbf{e}_j + \mathbf{e}_j\otimes\mathbf{e}_i)$（$i<j$）张成，维数 $\dfrac{n(n+1)}{2}$；
   * **外平方（反对称平方）** $\bigwedge^2 V = \{t\in V\otimes V : \tau t = -t\}$，由反对称张量 $\frac{1}{\sqrt{2}}(\mathbf{e}_i\otimes\mathbf{e}_j - \mathbf{e}_j\otimes\mathbf{e}_i)$（$i<j$）张成，维数 $\dfrac{n(n-1)}{2}$。

   > **例 2.2（2 维空间拆解，对标 HW6 P25）**：若 $\dim V = 2$（基为 $\mathbf{e}_1,\mathbf{e}_2$），则 $V\otimes V$（4 维）拆成：
   > * 3 维的 $\operatorname{Sym}^2 V$：标准正交基为 $\mathbf{e}_1\otimes\mathbf{e}_1,\;\mathbf{e}_2\otimes\mathbf{e}_2,\;\frac{1}{\sqrt{2}}(\mathbf{e}_1\otimes\mathbf{e}_2+\mathbf{e}_2\otimes\mathbf{e}_1)$（或取 $u_0=\frac{\mathbf{e}_1\otimes\mathbf{e}_1+\mathbf{e}_2\otimes\mathbf{e}_2}{\sqrt{2}},\; u_1=\frac{\mathbf{e}_1\otimes\mathbf{e}_1-\mathbf{e}_2\otimes\mathbf{e}_2}{\sqrt{2}},\; u_2=\frac{\mathbf{e}_1\otimes\mathbf{e}_2+\mathbf{e}_2\otimes\mathbf{e}_1}{\sqrt{2}}$）；
   > * 1 维的 $\bigwedge^2 V$：基为 $a = \frac{1}{\sqrt{2}}(\mathbf{e}_1\otimes\mathbf{e}_2-\mathbf{e}_2\otimes\mathbf{e}_1)$，注意 $\bigwedge^2 V$ 上 $\rho(g)$ 恰好乘以 $\det D_V(g)$！

---

## 三、不可约表示与完全可约性（对应 §8.1, §8.3–8.4）

### 3.1 不变子空间与不可约表示

**定义 3.1（不变子空间与不可约表示）**
设 $(V,\rho)$ 是群 $G$ 的表示。
1. 子空间 $W\subseteq V$ 称为 **$G$-不变子空间**，如果对所有 $g\in G$ 都有 $\rho(g)W \subseteq W$（由 $\rho(g^{-1})W\subseteq W$ 立刻加强为 $\rho(g)W = W$）。把 $\rho(g)$ 限制到 $W$ 上就得到一个子表示 $(W,\rho|_W)$。
2. 非零表示 $(V,\rho)$ 称为**不可约表示（irreducible representation，简称 irrep）**，如果它的不变子空间**只有 $\{0\}$ 和 $V$ 自己**。
3. 若存在非零真不变子空间 $W$（$0 < \dim W < \dim V$），则称 $(V,\rho)$ 是**可约的（reducible）**。

**例 3.1（四个经典判例）**
1. **任何 1 维表示都不可约**：因为 1 维空间不存在非零真子空间。
2. **可约示例**：$SO(2)$ 绕 $z$ 轴旋转作用在 $\mathbb{R}^3$ 上，矩阵 $\operatorname{diag}(R_2(\theta), 1)$ 保持 $xy$ 平面和 $z$ 轴各自不变，故可约。
3. **不可约示例（$SU(2)$ 在 $\mathbb{C}^2$ 上，对标 HW8 P29(1)）**：对 2 维表示，可约等价于存在 1 维不变子空间（即全体矩阵的公共特征直线）。对角矩阵 $\operatorname{diag}(i,-i)\in SU(2)$ 只有两条特征直线 $\mathbb{C}\mathbf{e}_1,\mathbb{C}\mathbf{e}_2$；但 $\begin{pmatrix}0&-1\\1&0\end{pmatrix}\in SU(2)$ 交换这两条直线，故无 1 维不变子空间 $\implies$ **不可约**。
4. **反例警示（实域与复域的区别）**：$SO(2)$ 作用在 $\mathbb{R}^2$ 上（旋转矩阵 $R_2(\theta)$）在实数域 $\mathbb{R}$ 上不可约（旋转无实特征值），但在复数域 $\mathbb{C}^2$ 上可约（特征向量为 $(1,\pm i)^T$，拆成两个 1 维复表示 $e^{\mp i\theta}$）。因此**后面定理必须强调在复数域 $\mathbb{C}$ 上**！

---

### 3.2 Weyl 幺正化定理与完全可约性（Maschke 定理）

为什么我们可以把有限群/紧群的任意表示拆成“不可约积木的直和”？全靠下面两步接力。

**定理 3.2（Weyl 幺正化定理 / Theorem 8.2 & 8.9）**
设 $G$ 是**有限群**或**紧李群**，$(V,\rho)$ 是 $G$ 的任意有限维（连续）复表示。则 $V$ 上存在一个 $G$-不变复内积 $\langle\cdot,\cdot\rangle_G$，使 $(V,\rho)$ 成为**幺正表示**（等价地，存在可逆矩阵 $S$ 使所有 $SD(g)S^{-1}$ 都是幺正矩阵）。

> **证明（重要，必会）**：
> 在 $V$ 上任取一个普通复内积 $\langle\cdot,\cdot\rangle_0$，对其做归一化群平均，定义新内积：
> $$\langle u, v\rangle_G := \int_G \langle \rho(g)u,\, \rho(g)v\rangle_0\,dg \qquad \Big(\text{有限群即 } \frac{1}{|G|}\sum_{g\in G}\langle \rho(g)u, \rho(g)v\rangle_0\Big).$$
> 1. **验证是内积**：半双线性与共轭对称由积分/求和的线性性直接继承；对任意 $v\neq 0$，$\rho(g)v\neq 0$，故 $\langle\rho(g)v,\rho(g)v\rangle_0 > 0$（对紧群连续且严格正），从而 $\langle v,v\rangle_G > 0$，满足正定性。
> 2. **验证 $G$-不变性**：对任意 $h\in G$，利用群平均的右不变性（令 $g' = gh$）：
>    $$\langle \rho(h)u, \rho(h)v\rangle_G = \int_G \langle \rho(g)\rho(h)u, \rho(g)\rho(h)v\rangle_0\,dg = \int_G \langle \rho(gh)u, \rho(gh)v\rangle_0\,dg = \int_G \langle \rho(g')u, \rho(g')v\rangle_0\,dg' = \langle u,v\rangle_G.$$
> 故 $\rho$ 在内积 $\langle\cdot,\cdot\rangle_G$ 下是幺正表示。$\blacksquare$

> **反例警示（为什么必须要求有限或紧？）**：非紧群 $(\mathbb{R},+)$ 的剪切表示 $\rho(x)=\begin{pmatrix}1&x\\0&1\end{pmatrix}$ 保留 1 维子空间 $\mathbb{C}\mathbf{e}_1$（故可约），但找不到与之互补的另一个不变子空间（无法块对角化），也不能幺正化（因为 $\rho(x)$ 无界）。

**定理 3.3（完全可约性定理 / Maschke 定理 / Theorem 8.24）**
设 $G$ 是有限群或紧群，$(V,\rho)$ 是 $G$ 的任意有限维复表示。则 $V$ 可分解为有限个不可约不变子空间的直和：
$$V = V_1 \oplus V_2 \oplus \cdots \oplus V_k.$$

> **证明（重要，必会）**：
> 先由定理 3.2 给 $V$ 装上 $G$-不变内积，使 $(V,\rho)$ 成为幺正表示。
> **关键引理（正交补仍不变）**：若 $W\subseteq V$ 是 $G$-不变子空间，则其正交补 $W^\perp = \{u\in V : \langle w, u\rangle = 0,\;\forall w\in W\}$ 也是 $G$-不变子空间。
> *引理证明*：任取 $u\in W^\perp,\; g\in G$。对任意 $w\in W$，因为 $\rho(g^{-1})w \in W$，由幺正性得
> $$\langle w, \rho(g)u\rangle = \langle \rho(g^{-1})w,\, u\rangle = 0 \implies \rho(g)u \in W^\perp.$$
> **对 $\dim V$ 数学归纳**：
> * $\dim V = 1$ 时 $V$ 本身不可约，结论成立。
> * 设维数小于 $n$ 时结论成立，现设 $\dim V = n$。若 $V$ 不可约则已完成；若 $V$ 可约，则存在非零真不变子空间 $W$（$0 < \dim W < n$）。由引理，$W^\perp$ 也是不变子空间且 $V = W \oplus W^\perp$，满足 $0 < \dim W, \dim W^\perp < n$。对 $W$ 和 $W^\perp$ 分别用归纳假设，即得 $V$ 是不可约不变子空间的直和。$\blacksquare$

**定义 3.4（重数与同型分量）**
将上述直和分解中彼此等价（同构）的不可约表示归为一类。记 $G$ 的两两不等价不可约表示为 $\{V_\mu\}$（维数记为 $d_\mu = \dim V_\mu$），则任意有限维表示可写成
$$V \cong \bigoplus_\mu m_\mu V_\mu \qquad \text{（其中 } m_\mu V_\mu := \underbrace{V_\mu \oplus \cdots \oplus V_\mu}_{m_\mu \text{ 个}} \cong \mathbb{C}^{m_\mu}\otimes V_\mu\text{）}.$$
非负整数 $m_\mu$ 称为 $V_\mu$ 在 $V$ 中的**重数（multiplicity）**；所有等价于 $V_\mu$ 的子空间张成的总空间 $V^{[\mu]} \cong \mathbb{C}^{m_\mu}\otimes V_\mu$ 称为**同型分量（isotypic component）**。

> **重要区别**：具体的不可约子空间拆分 $V = V_1\oplus\cdots\oplus V_k$ 在有重数 $m_\mu \ge 2$ 时不唯一（就像 2 维平面里随便转正交轴），但**重数 $m_\mu$ 和同型分量 $V^{[\mu]}$ 是绝对唯一的**（将由第 5 章特征标公式严格确立）。

---

## 四、Schur 引理与大正交定理（对应 §9.1–9.2）

### 4.1 Schur 引理（全书最核心的桥梁）

**定理 4.1（Schur 引理 I & II / Lemma 9.1–9.2）**
设 $(V,\rho_V)$ 与 $(W,\rho_W)$ 是群 $G$ 的有限维**复不可约表示**，$A\in\operatorname{Hom}_G(V,W)$ 是交织算符（即 $A\rho_V(g) = \rho_W(g)A,\; \forall g\in G$）。
1. **（Schur 引理 I）**：$A$ 要么是零映射（$A = 0$），要么是同构（可逆）。特别地，若 $V$ 与 $W$ **不等价**，则必有 $A = 0$（即 $\operatorname{Hom}_G(V,W)=\{0\}$）。
2. **（Schur 引理 II）**：若 $V = W$（$A\in\operatorname{End}_G(V)$），则必存在常数 $\lambda\in\mathbb{C}$ 使得
   $$A = \lambda\,\mathbf{1}_V$$
   （即 $\operatorname{End}_G(V) = \mathbb{C}\mathbf{1}_V$）。

> **证明（极其重要，必背！）**：
> **先证 I**：验证 $\ker A \subseteq V$ 和 $\operatorname{im} A \subseteq W$ 都是不变子空间：
> * 若 $v\in\ker A$，则 $A(\rho_V(g)v) = \rho_W(g)(Av) = 0 \implies \rho_V(g)v\in\ker A$；
> * 若 $w = Av \in \operatorname{im} A$，则 $\rho_W(g)w = \rho_W(g)Av = A(\rho_V(g)v) \in \operatorname{im} A$。
>
> 因为 $V$ 不可约，$\ker A$ 只能是 $\{0\}$ 或 $V$：
> * 若 $\ker A = V$，则 $A = 0$；
> * 若 $\ker A = \{0\}$，则 $A$ 单射，从而 $\operatorname{im} A \neq \{0\}$。又 $W$ 不可约，故必有 $\operatorname{im} A = W$（$A$ 满射），因此 $A$ 是双射（同构）。若 $V\not\cong W$，同构不可能存在，故必 $A = 0$。
>
> **再证 II**：因为基域是代数闭域 $\mathbb{C}$ 且 $V$ 有限维，线性算符 $A: V\to V$ 至少存在一个特征值 $\lambda\in\mathbb{C}$。考虑新算符 $B = A - \lambda\mathbf{1}_V$：
> * 显然 $B\rho_V(g) = \rho_V(g)B$，故 $B\in\operatorname{End}_G(V)$ 仍是交织算符；
> * 因为 $\lambda$ 是特征值，$\ker B \neq \{0\}$，所以 $B$ 不可逆。
>
> 由 Schur 引理 I，不可逆的交织算符必为零，故 $B = 0$，即 $A = \lambda\mathbf{1}_V$。$\blacksquare$

**推论 4.2（阿贝尔群的复不可约表示全是 1 维的）**
若 $G$ 是阿贝尔群，则 $G$ 的每个有限维复不可约表示 $(V,\rho)$ 必满足 $\dim V = 1$。

> **证明（3 行必会）**：
> 固定任意 $h\in G$。因为 $G$ 阿贝尔，对所有 $g\in G$ 有 $\rho(h)\rho(g) = \rho(hg) = \rho(gh) = \rho(g)\rho(h)$，故 $\rho(h)\in\operatorname{End}_G(V)$ 是交织算符。由 Schur 引理 II，每个 $\rho(h) = \lambda(h)\mathbf{1}_V$ 都是标量矩阵。于是 $V$ 的**任意一条 1 维直线**都是 $G$-不变子空间；又 $V$ 不可约，故 $\dim V = 1$。$\blacksquare$

**物理推论（对称性保护能级简并 / Proposition 9.4）**
设哈密顿量 $H$ 与对称群 $G$ 对易（$H\in\operatorname{End}_G(V)$），并将态空间分解为 $V \cong \bigoplus_\mu (\mathbb{C}^{m_\mu}\otimes V_\mu)$。
* 由 Schur 引理 I：不同不可约表示之间 $H$ 的矩阵元**严格为零**（$\langle\psi_\nu, H\psi_\mu\rangle = 0,\; \nu\neq\mu$）；
* 由 Schur 引理 II：在单个无重数（$m_\mu=1$）的不可约子空间 $V_\mu$ 上，$H|_{V_\mu} = E_\mu\mathbf{1}_{d_\mu}$，因此该能级**必然具有 $d_\mu$ 重简并**；当 $m_\mu\ge 2$ 时，$H|_{V^{[\mu]}} = M_\mu \otimes \mathbf{1}_{d_\mu}$（其中 $M_\mu$ 是 $m_\mu\times m_\mu$ 厄米矩阵），把 $M_\mu$ 对角化得到 $m_\mu$ 个能级，每个仍保持 $d_\mu$ 重简并！

---

### 4.2 矩阵元大正交定理与 Peter–Weyl 定理

设 $\{V_\mu\}$ 为有限群或紧群 $G$ 的两两不等价不可约幺正表示的代表元，各自选定标准正交基，记其幺正表示矩阵为 $D^\mu(g)$（维数 $d_\mu$）。

**定理 4.3（矩阵元大正交定理 / Theorem 9.8，对标 HW8 P28(1)）**
对任意不可约表示指标 $\mu,\nu$ 与矩阵指标 $i,j\in\{1,\dots,d_\mu\},\; k,\ell\in\{1,\dots,d_\nu\}$，有
$$\int_G \overline{D^\mu_{ij}(g)}\, D^\nu_{k\ell}(g)\,dg = \frac{\delta_{\mu\nu}\,\delta_{ik}\,\delta_{j\ell}}{d_\mu}.$$
（有限群时即 $\dfrac{1}{|G|}\displaystyle\sum_{g\in G} \overline{D^\mu_{ij}(g)}\, D^\nu_{k\ell}(g) = \dfrac{\delta_{\mu\nu}\,\delta_{ik}\,\delta_{j\ell}}{d_\mu}$。）

> **证明（重要，必会！与 HW8 P28(1) 完全一致）**：
> 任取线性映射 $B: V_\mu\to V_\nu$，用群平均构造新映射：
> $$\widetilde{B} := \int_G \rho_\nu(g)\,B\,\rho_\mu(g)^{-1}\,dg.$$
> 1. **证明 $\widetilde{B}$ 是交织算符**：对任意 $h\in G$，利用群平均左不变性（令 $g'=hg$，则 $g=h^{-1}g'$）：
>    $$\rho_\nu(h)\widetilde{B} = \int_G \rho_\nu(hg)B\rho_\mu(g)^{-1}\,dg = \int_G \rho_\nu(g')B\rho_\mu(h^{-1}g')^{-1}\,dg' = \int_G \rho_\nu(g')B\rho_\mu(g')^{-1}\rho_\mu(h)\,dg' = \widetilde{B}\rho_\mu(h).$$
> 2. **套用 Schur 引理**：
>    * 若 $\mu\neq\nu$（不等价），由 Schur 引理 I 得 $\widetilde{B} = 0$。
>    * 若 $\mu=\nu$，由 Schur 引理 II 得 $\widetilde{B} = c\,\mathbf{1}_{V_\mu}$。两边取迹并利用 $\operatorname{Tr}(\rho_\mu(g)B\rho_\mu(g)^{-1})=\operatorname{Tr} B$ 与 $\int_G dg = 1$：
>      $$c\,d_\mu = \operatorname{Tr}\widetilde{B} = \int_G \operatorname{Tr} B\,dg = \operatorname{Tr} B \implies c = \frac{\operatorname{Tr} B}{d_\mu}.$$
>    合并两种情形：
>    $$\widetilde{B} = \delta_{\mu\nu}\,\frac{\operatorname{Tr} B}{d_\mu}\,\mathbf{1}_{V_\mu}.$$
> 3. **挑特殊矩阵 $B$ 读出矩阵元**：在标准正交基下 $D^\mu(g)^{-1} = D^\mu(g)^\dagger$，故 $(D^\mu(g)^{-1})_{qi} = \overline{D^\mu_{iq}(g)}$。取 $B$ 为仅在 $(\ell, j)$ 位置为 $1$、其余为 $0$ 的矩阵（$B_{pq} = \delta_{p\ell}\delta_{qj}$，注意 $\operatorname{Tr} B = \delta_{j\ell}$）。比较等式两边的 $(k,i)$ 元：
>    * 左边：$\widetilde{B}_{ki} = \int_G \sum_{p,q} D^\nu_{kp}(g)\delta_{p\ell}\delta_{qj}\overline{D^\mu_{iq}(g)}\,dg = \int_G \overline{D^\mu_{ij}(g)}\,D^\nu_{k\ell}(g)\,dg$；
>    * 右边：$\delta_{\mu\nu}\,\dfrac{\delta_{j\ell}}{d_\mu}\,\delta_{ki} = \dfrac{\delta_{\mu\nu}\,\delta_{ik}\,\delta_{j\ell}}{d_\mu}$。证毕！$\blacksquare$

**定理 4.4（Peter–Weyl 完备性定理与正则表示分解 / Theorem 9.11 & Corollary 9.14）**
> **【黑盒】**（紧群情形的完备性证明依赖泛函分析的紧算符谱定理，考试不考，直接记结论；有限群的维数平方和公式将在第 5 章由特征标再给一个 3 行超短证明！）
1. 对紧群（含有限群）$G$，全体归一化的不可约矩阵元函数 $\big\{\sqrt{d_\mu}\,D^\mu_{ij}(g)\big\}$ 构成 $L^2(G)$ 的一组**完备标准正交基**。
2. 对有限群 $G$，$\dim L^2(G) = |G|$，数一数基函数总个数（每个 $V_\mu$ 贡献 $d_\mu^2$ 个矩阵元）立刻得到**维数平方和公式**：
   $$\sum_\mu d_\mu^2 = |G|.$$
   且左正则表示 $L$ 分解为每个不可约表示恰好出现 $d_\mu$ 次：
   $$L \cong \bigoplus_\mu d_\mu V_\mu.$$

---

## 五、特征标理论与特征标表（对应 §7.5 + §9.3）

表示矩阵依赖于基的选取，而取迹把基的依赖彻底消掉了——这就是**特征标**，也是整个表示论计算最顺手的工具。

### 5.1 特征标的定义与六大基本恒等式

**定义 5.1（特征标 / Character）**
有限维表示 $(V,\rho)$ 的**特征标**是群上的复值函数
$$\chi_V : G \longrightarrow \mathbb{C}, \qquad \chi_V(g) := \operatorname{Tr}\rho(g) = \operatorname{Tr} D_V(g).$$

**定理 5.2（特征标的六大基本恒等式 / 命题 7.38）**
等价表示具有相同的特征标，且特征标满足以下全部性质：
1. **类函数性**：$\chi_V(hgh^{-1}) = \chi_V(g)$（$\forall g,h\in G$）；
2. **维数**：$\chi_V(e) = \dim V$；
3. **直和与张量积**：$\chi_{V\oplus W}(g) = \chi_V(g) + \chi_W(g)$，$\chi_{V\otimes W}(g) = \chi_V(g)\chi_W(g)$；
4. **对偶与共轭**：$\chi_{V^\vee}(g) = \chi_V(g^{-1})$，$\chi_{\overline{V}}(g) = \overline{\chi_V(g)}$；
5. **幺正表示（对有限群/紧群总成立）**：$\chi_V(g^{-1}) = \overline{\chi_V(g)}$；
6. **对称平方与外平方**：
   $$\chi_{\operatorname{Sym}^2 V}(g) = \frac{\chi_V(g)^2 + \chi_V(g^2)}{2}, \qquad \chi_{\bigwedge^2 V}(g) = \frac{\chi_V(g)^2 - \chi_V(g^2)}{2}.$$

> **关键证明（1–5 显然，重点记第 6 条的 4 行推导！）**：
> 1–5 分别由迹的相似不变性、$\operatorname{Tr}\mathbf{1}_n=n$、块对角矩阵迹相加、克罗内克积迹相乘 $\operatorname{Tr}(A\otimes B)=\operatorname{Tr}A\operatorname{Tr}B$、转置不改变迹、幺正矩阵 $D(g^{-1})=D(g)^\dagger$ 立得。
> **证第 6 条**：利用投影算符 $\Pi_\pm = \frac{1}{2}(\mathbf{1}\pm\tau)$，有 $\chi_{\operatorname{Sym}^2/\bigwedge^2}(g) = \operatorname{Tr}_{V\otimes V}\big((D(g)\otimes D(g))\Pi_\pm\big) = \frac{1}{2}\big[\operatorname{Tr}(D\otimes D) \pm \operatorname{Tr}((D\otimes D)\tau)\big]$。
> 算第二项的迹：在基 $\mathbf{e}_i\otimes\mathbf{e}_j$ 下，$(D\otimes D)\tau(\mathbf{e}_i\otimes\mathbf{e}_j) = D\mathbf{e}_j\otimes D\mathbf{e}_i = \sum_{a,b} D_{aj}D_{bi}\,\mathbf{e}_a\otimes\mathbf{e}_b$，取对角元（令 $a=i, b=j$）再求和：
> $$\operatorname{Tr}\big((D(g)\otimes D(g))\tau\big) = \sum_{i,j} D_{ij}(g)D_{ji}(g) = \sum_i (D(g)^2)_{ii} = \operatorname{Tr}\big(D(g^2)\big) = \chi_V(g^2).$$
> 代入即得结论！$\blacksquare$

**必背的两个特征标速算公式**：
* **置换表示特征标 = 不动点数**：置换矩阵的对角元 $D_{xx}(g)=1 \iff g\cdot x = x$，故
  $$\chi_X(g) = |\operatorname{Fix}_X(g)| = |\{x\in X : g\cdot x = x\}|.$$
* **左正则表示特征标**：左乘 $g\neq e$ 没有任何不动点（$gh=h\implies g=e$），故
  $$\chi_{\mathrm{reg}}(g) = \begin{cases} |G|, & g = e, \\ 0, & g \neq e. \end{cases}$$

---

### 5.2 特征标正交性、重数公式与完备性

**定义 5.3（特征标 / 类函数的内积）**
在群上函数空间定义内积：
$$\langle f_1, f_2\rangle := \int_G \overline{f_1(g)}\,f_2(g)\,dg.$$
当 $G$ 是有限群（共轭类为 $C_1,\dots,C_r$，大小 $c_a=|C_a|$）且 $f_1,f_2$ 是类函数时，可按共轭类合并求和：
$$\langle f_1, f_2\rangle = \frac{1}{|G|}\sum_{g\in G} \overline{f_1(g)}\,f_2(g) = \frac{1}{|G|}\sum_{a=1}^r c_a\,\overline{f_1(C_a)}\,f_2(C_a).$$

**定理 5.4（特征标第一正交关系 / 行正交 / Theorem 9.19，对标 HW8 P28(2)）**
有限群或紧群两两不等价的不可约表示特征标 $\{\chi_\mu\}$ 构成标准正交集：
$$\langle \chi_\mu, \chi_\nu\rangle = \int_G \overline{\chi_\mu(g)}\,\chi_\nu(g)\,dg = \delta_{\mu\nu}.$$
对有限群，写开就是特征标表的**行正交关系**：
$$\frac{1}{|G|}\sum_{a=1}^r c_a\,\overline{\chi_\mu(C_a)}\,\chi_\nu(C_a) = \delta_{\mu\nu}.$$

> **证明（重要，3 行必背！）**：
> 展开迹并直接套用大正交定理（定理 4.3）：
> $$\langle\chi_\mu,\chi_\nu\rangle = \sum_{i=1}^{d_\mu}\sum_{k=1}^{d_\nu}\int_G \overline{D^\mu_{ii}(g)}\,D^\nu_{kk}(g)\,dg = \sum_{i=1}^{d_\mu}\sum_{k=1}^{d_\nu}\frac{\delta_{\mu\nu}\,\delta_{ik}\,\delta_{ik}}{d_\mu} = \delta_{\mu\nu}\sum_{i=1}^{d_\mu}\frac{1}{d_\mu} = \delta_{\mu\nu}.\quad \blacksquare$$

**推论 5.5（三大考场神器：重数公式、等价判据、不可约判据 / Corollary 9.20）**
设 $V$ 为有限群或紧群的有限维复表示，分解为 $V \cong \bigoplus_\mu m_\mu V_\mu$。则：
1. **重数公式**：$m_\mu = \langle \chi_\mu, \chi_V\rangle = \int_G \overline{\chi_\mu(g)}\,\chi_V(g)\,dg$；
2. **等价判据**：两有限维复表示 $V \cong W \iff \chi_V = \chi_W$（特征标完全决定表示！）；
3. **不可约判据**：$\langle\chi_V, \chi_V\rangle = \sum_\mu m_\mu^2$，故非零表示 $V$ **不可约 $\iff \langle\chi_V, \chi_V\rangle = 1$**。

> **证明（4 行必背！）**：
> 1. 由完全可约性及直和性质，$\chi_V = \sum_\nu m_\nu \chi_\nu$。与 $\chi_\mu$ 做内积，由行正交得 $\langle\chi_\mu,\chi_V\rangle = \sum_\nu m_\nu \delta_{\mu\nu} = m_\mu$。
> 2. 重数 $m_\mu$ 唯一决定 $V$（差同构），而 $m_\mu$ 完全由 $\chi_V$ 决定，故 $\chi_V = \chi_W \iff V\cong W$。
> 3. $\langle\chi_V,\chi_V\rangle = \langle\sum_\mu m_\mu\chi_\mu, \sum_\nu m_\nu\chi_\nu\rangle = \sum_\mu m_\mu^2$。因为 $m_\mu$ 为非负整数，平方和等于 $1$ 当且仅当恰有一个 $m_{\mu_0}=1$ 其余全为 $0$，即 $V\cong V_{\mu_0}$ 不可约。$\blacksquare$

> **立得副产品（3 秒再证正则表示分解与 $\sum d_\mu^2 = |G|$）**：
> 对有限群左正则表示，$m_\mu = \langle\chi_\mu,\chi_{\mathrm{reg}}\rangle = \frac{1}{|G|}\overline{\chi_\mu(e)}\cdot |G| = d_\mu$！从而 $L\cong\bigoplus_\mu d_\mu V_\mu$，两边取维数（即在 $g=e$ 处取值）立刻得到 $|G| = \sum_\mu d_\mu^2$！

**定理 5.6（特征标完备性与不可约表示个数定理 / Theorem 9.21）**
不可约特征标 $\{\chi_\mu\}$ 构成全体类函数空间 $L^2(G)_{\mathrm{class}}$ 的完备标准正交基。
**特别地，对有限群 $G$：不等价不可约表示的个数 = 共轭类的个数 $r$**（因此特征标表永远是一个 **$r\times r$ 的方阵**！）。

> **证明（有限群情形，干净利落；紧群逼近部分【黑盒】）**：
> 1. 固定不可约表示 $V_\mu$ 和 $x\in G$，定义共轭平均算符 $T_x := \frac{1}{|G|}\sum_{h\in G}\rho_\mu(h)^{-1}\rho_\mu(x)\rho_\mu(h)$。容易验证对任意 $k\in G$ 有 $T_x\rho_\mu(k)=\rho_\mu(k)T_x$，由 Schur 引理 II 及取迹得 $T_x = \frac{\chi_\mu(x)}{d_\mu}\mathbf{1}_{V_\mu}$。
> 2. 对任意函数 $f$ 定义共轭平均 $(\mathcal{C}f)(x) := \frac{1}{|G|}\sum_{h\in G} f(h^{-1}xh)$。读取上式的 $(i,j)$ 矩阵元即得 $\mathcal{C}D^\mu_{ij} = \frac{\delta_{ij}}{d_\mu}\chi_\mu$。
> 3. 有限群时由 Peter–Weyl，任意函数 $f$ 是 $D^\mu_{ij}$ 的线性组合；若 $f$ 是类函数，则 $\mathcal{C}f = f$，两边作用 $\mathcal{C}$ 立刻把 $f$ 写成 $\chi_\mu$ 的线性组合！故 $\{\chi_\mu\}$ 张成整个类函数空间。
> 4. 类函数空间以各共轭类的示性函数 $\mathbf{1}_{C_1},\dots,\mathbf{1}_{C_r}$ 为基，维数为 $r$；而标准正交基 $\{\chi_\mu\}$ 的个数必等于空间维数，故不可约表示个数 $= r$。$\blacksquare$

**定理 5.7（列正交关系 / 第二正交关系 / Proposition 9.22）**
有限群特征标表的任意两列满足：
$$\sum_{\mu=1}^r \overline{\chi_\mu(C_a)}\,\chi_\mu(C_b) = \frac{|G|}{c_a}\,\delta_{ab}.$$
特别地，取 $a=b=1$（$C_1=\{e\},\; c_1=1$）再次恢复 $\sum_\mu d_\mu^2 = |G|$；取 $b=1,\; a\neq 1$ 得 $\sum_\mu d_\mu \chi_\mu(C_a) = 0$（**算表最后一行时极好用！**）。

> **证明（2 行秒杀！）**：
> 构造 $r\times r$ 矩阵 $U$，令 $U_{\mu a} := \sqrt{\dfrac{c_a}{|G|}}\,\chi_\mu(C_a)$。由行正交关系（定理 5.4），$U$ 的行向量两两标准正交，即 $UU^\dagger = \mathbf{1}_r$，因此 $U$ 是**酉矩阵**！从而 $U^\dagger U = \mathbf{1}_r$（列也标准正交）：
> $$\sum_{\mu=1}^r \overline{U_{\mu a}}\,U_{\mu b} = \frac{\sqrt{c_a c_b}}{|G|}\sum_{\mu=1}^r \overline{\chi_\mu(C_a)}\,\chi_\mu(C_b) = \delta_{ab}.$$
> 两边同乘 $\dfrac{|G|}{\sqrt{c_a c_b}}$ 即得结论。$\blacksquare$

**定理 5.8（全部 1 维表示与阿贝尔化 / Proposition 9.23）**
设 $[G,G]$ 是 $G$ 的所有换位子 $xyx^{-1}y^{-1}$ 生成的子群（换位子群，$[G,G]\triangleleft G$）。则 $G$ 的所有 1 维复表示都唯一地通过阿贝尔商群 $G/[G,G]$ 分解（先映到商群，再做商群的 1 维表示），且
$$G \text{ 的 1 维复表示个数} = |G/[G,G]|.$$
> **实用技巧**：若已知正规子群 $N\triangleleft G$ 使商群 $G/N$ 阿贝尔，则 $G/N$ 的每一个 1 维表示拉回（$\tilde{\rho}(g) := \rho(gN)$）都直接给出 $G$ 的一个 1 维表示！

> **证明**：
> 任意 1 维表示 $\rho: G\to\mathbb{C}^\times$ 的目标群 $\mathbb{C}^\times$ 阿贝尔，故 $\rho(xyx^{-1}y^{-1}) = \rho(x)\rho(y)\rho(x)^{-1}\rho(y)^{-1} = 1$，从而 $[G,G]\subseteq\ker\rho$，所以 $\rho$ 唯一诱导商群 $G/[G,G]$ 的 1 维表示。反之，商群的任意 1 维表示与自然投影 $G\to G/[G,G]$ 复合即得 $G$ 的 1 维表示。因为 $G/[G,G]$ 是有限阿贝尔群，由推论 4.2 和 $\sum d_\mu^2 = |G/[G,G]|$ 知其恰有 $|G/[G,G]|$ 个 1 维表示。$\blacksquare$

---

### 5.3 手算有限群特征标表的“五步万能法”与真题实战

写一个有限群 $G$ 的特征标表，严格按这 5 步走，百发百中：
1. **列共轭类**：找出所有共轭类 $C_1,\dots,C_r$ 及其大小 $c_a$（检查 $\sum c_a = |G|$）$\implies$ 确定表是 $r\times r$。
2. **找全部 1 维表示**：利用正规子群构造阿贝尔商群 $G/N$（或直接把群生成关系代入 1 维乘法求解），把 1 维行全填上。
3. **定剩余维数**：解正整数方程 $\sum_{\mu=1}^r d_\mu^2 = |G|$（辅助性质：对有限群，还有 $d_\mu \mid |G|$【黑盒】）。
4. **填剩余行**：
   * 若只剩 1 行：直接用与第一列 $\{e\}$ 的**列正交** $\sum_\mu d_\mu \chi_\mu(C_a) = 0$ 一秒解出！
   * 若剩多行：用已知的小维数几何/置换表示（减掉平凡表示）、张量积 $\chi_1\chi_2$ 或外平方/对称平方凑出新特征标，再用**行正交**与 $\langle\chi,\chi\rangle=1$ 验证。
5. **自检**：验一遍行正交（每行范数平方为 $1$）和列正交。

**例 5.1（$S_3 \cong D_3$ 的特征标表）**
$|S_3|=6$，共轭类：$e$（$c_1=1$），$2$ 个 3-轮换 $(1\,2\,3)$ / $2C_3$（$c_2=2$），$3$ 个对换 $(1\,2)$ / $3C_2'$（$c_3=3$），共 $r=3$ 类。
1. 1 维表示：平凡表示 $A_1=(1,1,1)$，符号表示 $A_2=(1,1,-1)$（来自 $S_3/A_3\cong\mathbb{Z}_2$）。
2. 剩 1 个不可约表示 $E$：$1^2+1^2+d_E^2=6 \implies d_E=2$。
3. 列正交求 $E$：$1\cdot 1+1\cdot 1+2\chi_E(C_2)=0 \implies \chi_E(C_2)=-1$；$1\cdot 1 + 1\cdot(-1) + 2\chi_E(C_3)=0 \implies \chi_E(C_3)=0$。

| $S_3 \cong D_3$ | $E$ / $e$ ($1$) | $2C_3$ / $(1\,2\,3)$ ($2$) | $3C_2'$ / $(1\,2)$ ($3$) |
| :--- | :---: | :---: | :---: |
| $A_1$（平凡） | $1$ | $1$ | $1$ |
| $A_2$（符号） | $1$ | $1$ | $-1$ |
| $E$（标准 2 维） | $2$ | $-1$ | $0$ |

**例 5.2（完整演练 2025–2026 期末真题第三题：$A_4$ 的特征标表与置换表示分解）**
1. **阶与元素**：$|A_4| = 4!/2 = 12$，包含：单位元 $e$（1 个）；双对换 $(12)(34),(13)(24),(14)(23)$（3 个）；3-轮换共 8 个：$(123),(132),(124),(142),(134),(143),(234),(243)$。
2. **判断 $(123)$ 与 $(132)$ 在 $A_4$ 中是否共轭**：**不共轭**。理由：在 $S_4$ 中把 $(123)$ 共轭成 $(132)$ 的置换必含形如 $(23)$ 的奇置换（$(23)(123)(23)^{-1}=(132)$），而 $(123)$ 在 $S_4$ 中的中心化子就是偶置换子群 $\langle(123)\rangle$，故所有满足 $\sigma(123)\sigma^{-1}=(132)$ 的置换 $\sigma\in (23)\langle(123)\rangle$ 全是奇置换，不在 $A_4$ 中。
3. **全部共轭类（$r=4$）**：
   * $C_1 = \{e\}$（$c_1=1$）；
   * $C_2 = \{(12)(34),(13)(24),(14)(23)\}$（$c_2=3$）；
   * $C_3 = \{(123),(142),(134),(243)\}$（$c_3=4$，由轨道-稳定子定理 $|A_4|/|\langle(123)\rangle|=12/3=4$）；
   * $C_4 = \{(132),(124),(143),(234)\}$（$c_4=4$）。
4. **构造 3 个一维表示**：$H = C_1\cup C_2 \triangleleft A_4$（阶 4），商群 $A_4/H \cong C_3$（阶 3，生成元为 $(123)H$，$(132)H = (123)^2 H$）。取 $\omega = e^{2\pi i/3}$（满足 $1+\omega+\omega^2=0,\; \bar{\omega}=\omega^2$），把 $C_3$ 的 3 个一维表示拉回即得 $A_4$ 全部 3 个一维表示 $A, E_1, E_2$。
5. **求剩余不可约表示 $T$ 与完整特征标表**：
   还剩 $4-3=1$ 个不可约表示 $T$，由 $1^2+1^2+1^2+d_T^2 = 12 \implies d_T = 3$。
   用与第一列的列正交 $\sum_\mu d_\mu\chi_\mu(C_a)=0$：
   * $C_2$ 列：$1+1+1+3\chi_T(C_2) = 0 \implies \chi_T(C_2) = -1$；
   * $C_3$ 列：$1+\omega+\omega^2+3\chi_T(C_3) = 0 \implies \chi_T(C_3) = 0$；
   * $C_4$ 列：$1+\omega^2+\omega+3\chi_T(C_4) = 0 \implies \chi_T(C_4) = 0$。

   | $A_4$ | $e$ ($1$) | $(12)(34)$ ($3$) | $(123)$ ($4$) | $(132)$ ($4$) |
   | :--- | :---: | :---: | :---: | :---: |
   | $A$ | $1$ | $1$ | $1$ | $1$ |
   | $E_1$ | $1$ | $1$ | $\omega$ | $\omega^2$ |
   | $E_2$ | $1$ | $1$ | $\omega^2$ | $\omega$ |
   | $T$ | $3$ | $-1$ | $0$ | $0$ |

6. **分解 4 顶点自然置换表示 $D$**：
   用“不动点数”速算特征标：$\chi_D = (4, 0, 1, 1)$。套重数公式：
   * $m_A = \frac{1}{12}(1\cdot 4 + 3\cdot 0 + 4\cdot 1 + 4\cdot 1) = 1$；
   * $m_{E_1} = \frac{1}{12}(4 + 0 + 4\omega^2 + 4\omega) = 0$，同理 $m_{E_2} = 0$；
   * $m_T = \frac{1}{12}(1\cdot 3\cdot 4 + 3\cdot(-1)\cdot 0 + 0 + 0) = 1$。
   故 $D \cong A \oplus T$（检验：$(1,1,1,1)+(3,-1,0,0)=(4,0,1,1)$，完全吻合！）。

---

## 六、不可约分解的实操工具与物理应用（对应 §9.4–9.6）

### 6.1 投影算符（把不可约子空间里的具体向量算出来）

特征标内积只告诉你**重数 $m_\mu$**；若想在空间 $V$ 中真正**把同型分量 $V^{[\mu]}$ 投影出来**，就用投影算符：

**定理 6.1（特征标投影算符 / Equation 9.19）**
对有限群或紧群的幺正表示 $(V,\rho)$，定义
$$P_\mu := d_\mu \int_G \overline{\chi_\mu(g)}\,\rho(g)\,dg \qquad \Big(\text{有限群即 } P_\mu = \frac{d_\mu}{|G|}\sum_{g\in G}\overline{\chi_\mu(g)}\,\rho(g)\Big).$$
则 $P_\mu$ 恰好是 $V$ 到同型分量 $V^{[\mu]}$ 上的正交投影算符，满足：
$$P_\mu P_\nu = \delta_{\mu\nu} P_\mu, \qquad P_\mu^\dagger = P_\mu, \qquad \sum_\mu P_\mu = \mathbf{1}_V, \qquad \operatorname{Tr} P_\mu = d_\mu m_\mu = \dim V^{[\mu]}.$$

> **核心思路（简证）**：只需检验 $P_\mu$ 在每个不可约分块 $V_\nu$ 上的作用。取迹前先看矩阵元版 $P^\mu_{ij} := d_\mu\int_G \overline{D^\mu_{ij}(g)}\rho(g)\,dg$，由大正交定理它在 $V_\nu$ 上的 $(a,b)$ 元等于 $\delta_{\mu\nu}\delta_{ia}\delta_{jb}$（即 $\nu=\mu$ 时为矩阵单位 $E_{ij}$，否则为 $0$）。对 $i=j$ 求和得 $P_\mu = \sum_i P^\mu_{ii}$，因此在 $V_\nu$ 上 $P_\mu|_{V_\nu} = \delta_{\mu\nu}\mathbf{1}_{V_\nu}$！$\blacksquare$

> **特例**：对平凡表示 $\chi_1 \equiv 1$，$P_1 = \int_G \rho(g)\,dg$ 直接把任意向量投影到不变子空间 $V^G$ 上。

---

### 6.2 张量积分解、限制分支与 $SO(3)$ 特征标

1. **张量积分解**：直接逐类相乘得 $\chi_{V\otimes W}(C_a) = \chi_V(C_a)\chi_W(C_a)$，再用重数公式 $m_\mu = \langle\chi_\mu, \chi_V\chi_W\rangle$ 查表分解。
   * *例*：在 $D_3$ 中，$\chi_{E\otimes E} = (2,-1,0)^2 = (4,1,0) = (1,1,1)+(1,1,-1)+(2,-1,0)$，故 $E\otimes E \cong A_1 \oplus A_2 \oplus E$。
2. **限制分支（对称性破缺）**：把大群 $G$ 的表示特征标直接限制到子群 $L\subset G$ 的各共轭类上，再与子群 $L$ 的特征标做内积。
3. **【必背】$SO(3)$ 角动量 $L$（维数 $2L+1$）的特征标公式**：
   在 $SO(3)$ 中，所有转角为 $\theta$ 的旋转彼此共轭（与转轴无关！）。绕 $z$ 轴转 $\theta$ 的特征值为 $e^{im\theta}$（$m=-L,\dots,L$），等比数列求和得：
   $$\chi^{(L)}(\theta) = \sum_{m=-L}^L e^{im\theta} = \frac{\sin\big((L+\frac{1}{2})\theta\big)}{\sin(\theta/2)}.$$
   考场最常用的三个特值：
   $$\chi^{(L)}(0) = 2L+1, \qquad \chi^{(L)}(\pi) = (-1)^L, \qquad \chi^{(L)}\!\left(\frac{2\pi}{3}\right) = \begin{cases} 1, & L\equiv 0\pmod 3, \\ 0, & L\equiv 1\pmod 3, \\ -1, & L\equiv 2\pmod 3. \end{cases}$$

---

### 6.3 算符选择定则（Operator Selection Rule / Theorem 9.38）

在量子力学跃迁问题中，初态属于不可约表示 $V_i$，末态属于不可约表示 $V_f$，跃迁算符（如电偶极算符 $\vec{r}=(x,y,z)$）按表示 $R$ 变换（即 $\rho_f(g)O_a\rho_i(g)^{-1} = \sum_b O_b D^R_{ba}(g)$）。

**定理 6.2（算符选择定则 / Theorem 9.38）**
对称性允许非零跃迁矩阵元 $\langle\psi_f, O_a\psi_i\rangle \neq 0$ 的**必要条件**是：$V_f$ 出现在张量积 $R\otimes V_i$ 的不可约分解中。精确地说，独立非零耦合结构的个数等于 $V_f$ 在 $R\otimes V_i$ 中的重数：
$$n_{fi} = \langle \chi_f,\, \chi_R \chi_i\rangle = \int_G \overline{\chi_f(g)}\,\chi_R(g)\,\chi_i(g)\,dg.$$
**若 $n_{fi} = 0$（等价于 $V_f \not\subset R\otimes V_i$，也等价于 $R\otimes V_i\otimes V_f^\vee$ 中不含平凡表示），则一切跃迁矩阵元 $\langle\psi_f, O_a\psi_i\rangle$ 严格为零（跃迁禁戒）！**

> **证明（4 行极简证明，结合了交织算符与 Schur 引理）**：
> 给定按 $R$ 变换的算符组 $(O_1,\dots,O_r)$（对应 $R$ 的基 $t_1,\dots,t_r$），构造线性映射 $A: R\otimes V_i \to V_f$，令 $A(t_a\otimes v) := O_a v$。算符的变换律 $\rho_f(g)O_a\rho_i(g)^{-1} = \sum_b O_b D^R_{ba}(g)$ 恰好等价于 $A(\rho_R(g)t_a \otimes \rho_i(g)v) = \rho_f(g)A(t_a\otimes v)$，即 **$A \in \operatorname{Hom}_G(R\otimes V_i, V_f)$ 是交织算符**！
> 将 $R\otimes V_i$ 完全约化为 $\bigoplus_\lambda m_\lambda V_\lambda$。由 Schur 引理 I & II，每个与 $V_f$ 同构的分量贡献 1 个独立标量自由度，其余分量必映为 $0$，故 $\dim\operatorname{Hom}_G(R\otimes V_i, V_f) = m_f = \langle\chi_f,\chi_R\chi_i\rangle = n_{fi}$。若 $n_{fi}=0$，则必有 $A=0$，即一切 $O_a v = 0$，跃迁严格禁戒。$\blacksquare$

**例 6.1（完整演练 2025–2026 期末真题第四题：$SO(3)\downarrow D_3$ 与电偶极跃迁）**
已知 $D_3$ 特征标表（见例 5.1）：$A_1=(1,1,1)$、$A_2=(1,1,-1)$、$E=(2,-1,0)$，共轭类顺序为 $E$（$c_1=1,\theta=0$）、$2C_3$（$c_2=2,\theta=\frac{2\pi}{3}$）、$3C_2'$（$c_3=3,\theta=\pi$）。

1. **计算 $L=1,2$ 在 $D_3$ 上的特征标并分解**：
   由 $\chi^{(L)}(\theta)=\dfrac{\sin((L+\frac{1}{2})\theta)}{\sin(\theta/2)}$：
   * **$L=1$**：$\chi^{(1)}(E)=3,\; \chi^{(1)}(C_3)=0,\; \chi^{(1)}(C_2')=-1$，即 $\chi^{(1)} = (3,0,-1)$。
     套重数公式：$m_{A_1} = \frac{1}{6}(3+0-3)=0$，$m_{A_2}=\frac{1}{6}(3+0+3)=1$，$m_E=\frac{1}{6}(6+0+0)=1$。
     故
     $$D^{(1)}\big|_{D_3} \cong A_2 \oplus E.$$
     *(具体分量归属：主轴 $z$ 在 $C_3$ 下不变、在垂直二重轴 $C_2'$ 下反号 $z\to -z$，故 $z$ 按 $A_2$ 变换；平面分量 $(x,y)$ 按 $E$ 变换。)*
   * **$L=2$**：$\chi^{(2)}(E)=5,\; \chi^{(2)}(C_3)=-1,\; \chi^{(2)}(C_2')=+1$，即 $\chi^{(2)} = (5,-1,1)$。
     套重数公式：$m_{A_1}=\frac{1}{6}(5-2+3)=1$，$m_{A_2}=\frac{1}{6}(5-2-3)=0$，$m_E=\frac{1}{6}(10+2+0)=2$。
     故
     $$D^{(2)}\big|_{D_3} \cong A_1 \oplus 2E.$$

2. **电偶极跃迁偏振判断**：
   * 由 $L=2$ 分解 $A_1\oplus 2E$ 知，$L=2$ 中**唯一的非简并能级**对应 $V_i = A_1$。
   * 跃迁算子 $\vec{r}$ 按 $L=1 = A_2\oplus E$ 变换：
     * **$z$ 轴偏振光**对应算符 $z$，按 $R_z = A_2$ 变换 $\implies R_z\otimes V_i = A_2\otimes A_1 = A_2$；
     * **$xy$ 平面偏振光**对应算符 $(x,y)$，按 $R_{xy} = E$ 变换 $\implies R_{xy}\otimes V_i = E\otimes A_1 = E$。
   * 若考虑 $L=2$ 劈裂能级（含 $A_1, E$，**不含 $A_2$**）之间的跃迁：
     * $z$ 偏振要求的末态对称性 $A_2$ 在 $L=2$ 中不存在，故 **$z$ 轴偏振光跃迁禁戒**；
     * $xy$ 偏振要求的末态对称性 $E$ 恰好存在于 $L=2$ 中，故 **$xy$ 平面偏振光可能引起跃迁**（跃迁到 $L=2$ 的 $E$ 二重简并能级）。

---

## 七、考场一页纸速查卡

### 核心公式速查

| 主题 | 必背公式 |
| :--- | :--- |
| 交织算符 & 等价 | $A\rho_1(g)=\rho_2(g)A$；$D_2(g)=SD_1(g)S^{-1}$ |
| 对偶 / 共轭 | $D_{V^\vee}(g)=D_V(g^{-1})^T$，$D_{\overline{V}}(g)=\overline{D_V(g)}$（幺正时相等） |
| 对称 / 外平方特征标 | $\chi_{\operatorname{Sym}^2 V}(g)=\dfrac{\chi_V(g)^2+\chi_V(g^2)}{2}$，$\chi_{\bigwedge^2 V}(g)=\dfrac{\chi_V(g)^2-\chi_V(g^2)}{2}$ |
| 置换 / 正则特征标 | $\chi_X(g)=|\operatorname{Fix}_X(g)|$；$\chi_{\mathrm{reg}}(g)=|G|\delta_{g,e}$ |
| 大正交定理 | $\displaystyle\int_G \overline{D^\mu_{ij}(g)}D^\nu_{k\ell}(g)\,dg = \frac{\delta_{\mu\nu}\delta_{ik}\delta_{j\ell}}{d_\mu}$ |
| 行正交 & 列正交 | $\dfrac{1}{|G|}\sum_a c_a\overline{\chi_\mu(C_a)}\chi_\nu(C_a)=\delta_{\mu\nu}$；$\sum_\mu \overline{\chi_\mu(C_a)}\chi_\mu(C_b)=\dfrac{|G|}{c_a}\delta_{ab}$ |
| 维度平方和 & 个数 | $\sum_{\mu=1}^r d_\mu^2 = |G|$；不可约表示数 $=$ 共轭类数 $r$；1 维表示数 $= |G/[G,G]|$ |
| 重数 & 不可约判据 | $m_\mu = \langle\chi_\mu,\chi_V\rangle$；$V$ 不可约 $\iff \langle\chi_V,\chi_V\rangle = 1$ |
| 投影算符 | $P_\mu = d_\mu\displaystyle\int_G \overline{\chi_\mu(g)}\rho(g)\,dg$ |
| $SO(3)$ 特征标 | $\chi^{(L)}(\theta)=\dfrac{\sin((L+\frac{1}{2})\theta)}{\sin(\theta/2)}$（$\theta=0\to 2L+1$，$\theta=\pi\to (-1)^L$） |
| 算符选择定则 | $n_{fi} = \langle\chi_f,\chi_R\chi_i\rangle = 0 \implies \langle\psi_f,O_a\psi_i\rangle = 0$（禁戒） |

### 复习边界清单

* **【必背证明】**（全部 3–8 行，高频考证）：Weyl 幺正化定理、Maschke 完全可约定理（正交补引理）、Schur 引理 I & II、阿贝尔群 irrep 全 1 维、大正交定理（HW8 P28）、特征标行/列正交与重数公式、$\chi_{\operatorname{Sym}^2/\bigwedge^2}$ 推导、算符选择定则。
* **【直接黑盒】**（记结论即可，不背证明）：紧群 Haar 测度的存在唯一性、Peter–Weyl 完备性定理在一般紧群上的紧算符谱理论证明、$d_\mu \mid |G|$ 的代数整数证明。
