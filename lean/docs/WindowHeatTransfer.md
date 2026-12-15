# Transfer of squared heat gradients

The proof of the estimate on $q_{J,s}$ in *Prism* changes the law of intermediate observations on successively younger blocks. The Lean proof uses the [Gaussian projection inequality](NormalProjection.md) and avoids the construction of transport kernels.

For a Lipschitz observable $F$ of standard normals and $0\le t<1$, put

$$
g_t(z)=\frac{1}{\sqrt{1-t}}\,\mathbb E_x\,x F(\sqrt t z+\sqrt{1-t}x).
$$

For a coordinate block $J$ let $H(z)=|g_t(z)_J|$. Theorem `windowHeat_transfer` takes $t=1-\rho$ and $2^{-m}\le\rho\le1$. Write $q$ for the likelihood of an atom of the terminal record given the coarse state and innovation. Let $q_t(z)=\mathbb E_x q(\sqrt t z+\sqrt{1-t}x)$ and $\bar q=\mathbb E q$. Suppose $F$ has a squared Lipschitz bound $R$ in the coordinates of $J$, and a squared bound $\rho E2^{-\ell}$ outside the window through age level $m+\ell$, where $E\ge(\pi/2)^2R$. Then

$$
\bar q\,\mathbb E H^2
  \le 2\mathbb E q_t H^2
   +\frac{2}{\theta}
    \left(D_0+\sum_{\ell\ge0}(15/16)^\ell D_{\ell+1}\right).
$$

Here $\theta>0$ depends only on $E$. Each $D_\ell$ is the usual window information through age level $m+\ell$ and down to residual variance $p2^{-m-\ell-1}$, with $p$ the initial hidden variance. These observations contain the spatial projection of the intermediate input at variance $p\rho$. The same [weighted rectangle bound](DisplacementGap.md) therefore applies as for displacements.

Indeed Bessel's inequality gives $H^2\le E$ and squared Lipschitz bound $E2^{-\ell}$ for $H$ outside the observed window. By Gaussian Poincaré applied to the square, the remaining variance of $H^2$ after revealing this window is at most $8(\pi/2)^2 E2^{-\ell}\mathbb E H^2$. The new projection increments of $H^2$ also have squared Lipschitz bounds of order $E^2 2^{-\ell}$. Apply the variance-sensitive exponential inequality with tilt $\theta(16/15)^\ell$. The sum of the variance costs is at most $\bar q\,\mathbb E H^2/2$ for the choice of $\theta$ in `squareTilt_exists`. Moving that term to the left proves the bound.

The theorem applies to each fixed coarse state. The estimate of the actual weighted heat energy, integration over states and summation over all blocks are separate steps.
