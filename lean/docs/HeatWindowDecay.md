# Summing smoothed energies at dyadic residual variances

Fix a Lipschitz observable $F$ of standard normals. Write $T(s)$ for its mean conditional variance given $z$ in the representation $X=\sqrt{1-s}\,z+\sqrt s\,x$, and write

$$
g_{1-s}(z)=s^{-1/2}\mathbb E_x\,x F(X).
$$

For $0<s\le p\le1$ with $s<1$, theorem `heatTail_step` gives

$$
T(p)-T(s)\le(\pi/2)^2(p-s)\mathbb E|g_{1-s}|^2 .
$$

Indeed the difference is the mean conditional variance of the finer heat average given the coarser observation. The gradient of this average in the intermediate Gaussian variables is $\sqrt{p-s}\,g_{1-s}$. This follows from the quadratic error estimate for Gaussian translations. Apply Gaussian Poincaré to this average. In particular only the **dyadic** remaining variances are needed in the [change of law](WindowHeatTransfer.md).

If we observe the coordinates of a subset $A$ only, down to variance $p\le s$, the mean remaining variance is bounded by

$$
T(s)+(\pi/2)^2\mathbb E |(g_{1-s})_{A^c}|^2 .
$$

This is `heatTail_spatial`. Conditioning less in time down to variance $s$ gives an upper bound, then Poincaré in the omitted coordinates gives the second term.

The theorems `heatWindow_uniform`, `heatWindow_variance` and `heatWindow_spatial` apply to any finite family of windows, with an additional finite measure for the coarse data. Denote the sum of integrals over these windows by $\mathcal S$. Assume that each observable depends on the relevant coordinates through age $b\in[r,4r]$, and that for each age level $m$ and each $h\ge1$,

$$
\mathcal S\,\mathbb E |(g_{1-2^{-h}})_{J_m}|^2
  \le M(1+m+h)^2 2^{(h-m)/2}.
$$

Here the $J_m$ are the disjoint age strips, with all ages in $[r,b)$ grouped into the first block unless it is the last one. The profile on the right is bounded by $128^4 M(8/11)^m(16/11)^h$. Therefore $\mathcal S T(2^{-h})\le C M(8/11)^h$, including at $h=0$. Observing only the blocks through level $\ell$ down to variance $2^{-\ell-1}$ leaves mean remaining variance at most $C M (15/16)^{2\ell}$ in sum. For the latter bound take $h=\lfloor\ell/2\rfloor+1$ and use the estimate for omitted coordinates.

The statement is conditional on the displayed energy profile. Its verification for the nonlinear price increment is a separate argument.
