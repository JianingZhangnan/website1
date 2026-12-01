# Fourier Series



# Fourier Transform
傅里叶变换:
$$
X(j\omega )=\mathcal{F}[x(t)](\omega ) := \int_{-\infty}^{+\infty} x(t)\mathrm{e}^{ -j\omega t } \, \mathrm{d}t 
$$
逆变换：
$$
x(t) = \mathcal{F}^{-1}[X(j\omega )] = \dfrac{1}{2\pi }\int_{-\infty}^{+\infty} X(j\omega ) \mathrm{e}^{ j\omega t } \, \mathrm{d}t 
$$
条件：
$$
\int_{-\infty}^{+\infty} \lvert x(t) \rvert  \, \mathrm{d}t < \infty  
$$
连续两次变换：
$$
\mathcal{F}[\mathcal{F}[x(t)]](t) = 2\pi x(-t)
$$

## 需要记住的FT

冲激函数的傅里叶变换：
$$
\mathcal{F}[\delta(t)] = \int_{-\infty}^{+\infty} \delta(t)\mathrm{e}^{ -j\omega t } \, \mathrm{d}t  = 1
$$
$$
\mathcal{F}[1] = \int_{-\infty}^{+\infty} \mathrm{e}^{ -j\omega t } \, \mathrm{d}t = 2\pi \delta(\omega )
$$
平移之后：

符号函数的傅里叶变换
$$
\mathcal{F}[\mathrm{sgn}(t)] = \dfrac{2}{j\omega }
$$
$$
\mathcal{F}\left[ \dfrac{1}{t} \right] = j\pi \,\mathrm{sgn}(-t)=-j\pi\,\mathrm{sgn}(t)
$$

阶跃函数的傅里叶变换：
$$
\mathcal{F}[u(t)] =  \pi\delta(\omega)+\dfrac{1}{j\omega }
$$

