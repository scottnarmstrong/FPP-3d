# Nonlinear test transfer

The gap compares a test on the innovation from the true field with its
expectation on an independent Gaussian innovation at the same observed
state. The record in both terms is the true crossing record.

For nested age windows $J_\ell$ let $V_\ell(F)$ denote the variance left
after revealing the coordinates in $J_\ell$ with residual variance
$2^{-\ell-1}$. With $a=15/16$, the charge in `testEnergy` is

$$
\mathbb E F^2+\sum_{\ell\ge0}a^{-\ell}V_\ell(F).
$$

`nested_gap` bounds the absolute gap against a single likelihood $q$ by
its weighted information divided by $\theta$, plus $2\theta$ times this
charge times $\mathbb E q$. The initial projection also uses the Gaussian
Bernstein estimate. Consequently the allowed tilt depends on the
Lipschitz constant of $F$. It can increase as the amplitude decreases.

`recordGap_sum_decay` sums these bounds for a finite set of plane, scale
and row triples. Write $V$ for the number of plane-scale pairs. Suppose
the total weighted information is at most $44800000 V Z$, the Lipschitz
constant is at most $\rho\sqrt L$, and outside $J_\ell$ it is at most
$\rho\sqrt{2^{-\ell}L}$. Suppose also that the fresh second moment sums
to at most $V\rho^2 E$ and the residual variances to at most
$V\rho^2 E a^{2\ell}$. Then the absolute gaps sum to at most

$$
V(44800000+34E)\rho\sqrt Z
$$

as soon as $(\pi/2)^2\,24LZ\le 1/12$. The proof uses
$\theta=\sqrt Z/\rho$. `recordGap_column_decay` takes $\rho=1$
and verifies the information budget on a full column using the
information per dyadic scale.

These statements are conditional estimates. Applying them to the
nonlinear cosine difference requires its fresh variance and spatial
bounds. The linear part of the cosine remains a separate problem.
