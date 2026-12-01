# SU(2) 与 SO(3) 的同态构造（定义速览）

> 完整的正向构造与良定性/同态性推导见 [[Group/1. Foundations/SU(2) and SO(3)]]。

1. **向量空间同构 $h$**（将三维实向量编码为 $2\times 2$ 无迹厄米矩阵空间 $\mathscr{H}$）：
   $$
   h:\mathbb{R}^{3}\to\mathscr{H},\qquad h(\vec{x})=\vec{x}\cdot \boldsymbol{\sigma} = x_{i}\sigma^{i}=\begin{pmatrix}
   x_{3} & x_{1}-\mathrm{i}x_{2} \\
   x_{1}+\mathrm{i}x_{2} & -x_{3}
   \end{pmatrix}
   $$
   满足 $\det\bigl(h(\vec{x})\bigr) = -\|\vec{x}\|^2$。

2. **$\mathscr{H}$ 上的酉共轭自同构 $C_u$**：
   $$
   C_{u}: \mathscr{H}\to \mathscr{H}, \qquad C_{u}(m)=umu^{\dagger}\qquad (u\in SU(2))
   $$

3. **群同态 $R: SU(2) \to SO(3)$**：
   $$
   R(u) := h^{-1} \circ C_{u} \circ h
   $$
   等价地，由下式对所有 $\vec{x}\in\mathbb{R}^3$ 唯一确定：
   $$
   u(\vec{x}\cdot\boldsymbol{\sigma})u^\dagger = \bigl(R(u)\vec{x}\bigr)\cdot\boldsymbol{\sigma}
   $$

## SU(2)  的参数化方法

1. 标准参数化
$$
u = \begin{pmatrix}
z & -\overline{w} \\
w & \overline{z}
\end{pmatrix},\quad \lvert z \rvert ^{2}+\lvert w \rvert ^{2}=1
$$
2. 欧拉角参数化（讲义统一采用 $z\text{-}y\text{-}z$ 约定）
$$
\begin{align}
u(\alpha,\beta,\gamma) & = \mathrm{e}^{ -\mathrm{i}\alpha\sigma_{3}/2 }\mathrm{e}^{ -\mathrm{i}\beta\sigma_{2}/2 }\mathrm{e}^{ -\mathrm{i}\gamma\sigma_{3}/2 }  \\
 & =\begin{pmatrix}
 \mathrm{e}^{-\mathrm{i}(\alpha+\gamma)/2}\cos\frac{\beta}{2} & -\mathrm{e}^{-\mathrm{i}(\alpha-\gamma)/2}\sin\frac{\beta}{2} \\
 \mathrm{e}^{\mathrm{i}(\alpha-\gamma)/2}\sin\frac{\beta}{2} & \mathrm{e}^{\mathrm{i}(\alpha+\gamma)/2}\cos\frac{\beta}{2}
 \end{pmatrix}
\end{align}
$$
   - 参数范围：$\alpha\in[0,2\pi),\;\beta\in[0,\pi],\;\gamma\in[0,4\pi)$。其中 $\gamma\mapsto\gamma+2\pi$ 使 $u\mapsto -u$，对应同一个空间转动 $R(u)=R_{3}(\alpha)R_{2}(\beta)R_{3}(\gamma)\in SO(3)$（故 $SO(3)$ 中 $\gamma\in[0,2\pi)$）。
   - 另注：部分教材（如 Moore 讲义）采用 $z\text{-}x\text{-}z$ 欧拉角，将中间因子换为 $\mathrm{e}^{-\mathrm{i}\beta\sigma_{1}/2}$。

3. 轴角参数化（Axis-Angle）
$$
\begin{align}
u(\hat{n},\theta) & = \mathrm{e}^{-\mathrm{i}\frac{\theta}{2}\hat{n}\cdot\boldsymbol{\sigma}} = \cos\frac{\theta}{2}\,I - \mathrm{i}\sin\frac{\theta}{2}\,(\hat{n}\cdot\boldsymbol{\sigma}) \\
 & = \begin{pmatrix}
 \cos\frac{\theta}{2}-\mathrm{i}n_{3}\sin\frac{\theta}{2} & (-n_{2}-\mathrm{i}n_{1})\sin\frac{\theta}{2} \\
 (n_{2}-\mathrm{i}n_{1})\sin\frac{\theta}{2} & \cos\frac{\theta}{2}+\mathrm{i}n_{3}\sin\frac{\theta}{2}
 \end{pmatrix}
\end{align}
$$
   - 参数范围：单位转轴 $\hat{n}\in S^{2}$，转角 $\theta\in[0,2\pi]$（$\theta=0$ 为 $I$，$\theta=2\pi$ 为 $-I$）；$R\bigl(u(\hat{n},\theta)\bigr)$ 为绕 $\hat{n}$ 旋转 $\theta$ 的三维转动。
   - 共轭类性质（讲义 §4.4）：$g\,u(\hat{n},\theta)\,g^{-1} = u\bigl(R(g)\hat{n},\theta\bigr)$，因此 $SU(2)$ 的共轭类仅由 $\theta$（等价地由 $\operatorname{Tr} u = 2\cos\frac{\theta}{2}$）唯一确定。