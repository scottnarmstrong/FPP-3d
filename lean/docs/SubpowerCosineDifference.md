# Transfer of the nonlinear part of the cosine

Let $M$ be the normalized price increment, $A$ its orthogonal linear
part on the active strip, $N=M-A$ and $\psi_T(x)=2T^2(1-\cos(x/T))$.
The test in `entryCosineDifference` is

$$
F=\psi_T(M)-\psi_T(A).
$$

`subpower_cosine_difference` proves that for every fixed $T>0$ the sum
of the absolute actual versus fresh expectation gaps for $F$, divided
by the number of plane-scale pairs, tends to zero along any subpower
sequence. The sum includes all rows up to and including the last row,
and the estimate holds uniformly for the integer age parameters
$1\le v\le r\le 4$.

The key estimate is a comparison of conditional variances. Write
$g(a,n)=\psi_T(a+n)-\psi_T(a)$. A trigonometric identity gives

$$
|g(a,n)-g(b,m)|^2
  \le 8T^2(n-m)^2 + 8m^2(a-b)^2.
$$

On a Gaussian fiber we use $b=\mathbb E A$ and $m=\mathbb E N$.
At window level $\ell$ the active strip is already visible. Thus
the remaining conditional variance of $A$ is at most a fixed multiple
of $2^{-\ell}$. Integrating the comparison bounds the residual variance
of $F$ by $8T^2$ times that of $N$ plus a fixed multiple of
$2^{-\ell}\mathbb E N^2$. The heat and second-moment estimates for $N$
give the two budgets needed for the [nonlinear transfer](RecordTestRate.md).

This proves the nonlinear difference estimate. Transfer of the
leading cosine $\psi_T(A)$ remains separate.
