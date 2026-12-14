# Finite slopes on a coordinate block

Here is a short replacement for the differentiation of a single directional quotient in the displacement estimate of *Prism*. The argument also gives the linear lower test needed for the subsequent gradient comparison.

Let $X$ be standard Gaussian, write $\Delta_v F(x)=F(x+v)-F(x)$ and take $v$ supported on a prescribed block. Assume a Lipschitz bound $\sqrt R$ in the block and a midpoint upper bound

$$
F(x+v)+F(x-v)\le2F(x)+2K|v|^2.
$$

Put $G_i=E[X_iF(X)]$. Gaussian translation with density $Z_v=\exp(v\cdot X-|v|^2/2)$ gives

$$
E(Z_v-1-v\cdot X)^2=\exp(|v|^2)-1-|v|^2.
$$

For $|v|\le1$ this is at most $|v|^4$. The remainder has mean zero and depends only on the block. Subtract the fresh block mean of $F$, apply Cauchy–Schwarz and use Gaussian Poincaré on that block. With $\kappa=\pi/2$ this gives

$$
|E\Delta_v F-G\cdot v|\le\kappa\sqrt R\, |v|^2.
$$

The same argument with the linear term as test gives $|G_{\rm block}|^2\le\kappa^2R$.

For $0\le\alpha\le1$, set $D=\alpha\Delta_v F-\Delta_{\alpha v}F$. Subtract $K|v|^2t^2$ from $F(x+tv)$ to obtain a continuous midpoint-concave function $g$ of $t$. Its chord deficit on $[0,1]$ is everywhere at most half its maximum, since every point is the midpoint of one endpoint and a point of the interval. The maximum is therefore nonpositive. This proves $D\le\alpha K|v|^2$ pointwise.

The two linear terms in $ED$ cancel. The preceding Gaussian estimate gives $ED\ge-2\alpha\kappa\sqrt R |v|^2$. Combining the one-sided pointwise bound with the signed lower bound yields

$$
E|D|\le2\alpha(K+\kappa\sqrt R)|v|^2.
$$

This argument applies at every fixed shift and does not require differentiability along the segment. The Lean results are `normalVector_local_linear`, `concave_chord_zero_one`, `forwardDifference_chord` and `windowPrice_chord`. The last theorem has the actual cone-price parameters, including arbitrary fixed older smoothing coefficients. The summed displacement estimate also requires control of the projection errors.
