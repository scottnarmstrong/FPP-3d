# Finite Gaussian interpolation for the drift calculation

The correlation identity below replaces the continuous-time calculation. It needs no stochastic integration and avoids differentiating first passage times.

Fix a bounded measurable function $q$ and a bounded Lipschitz function $F$ of a standard normal vector in a finite-dimensional space. Let

$$
C(t)=\mathbb E\,[q(X) F(tX+\sqrt{1-t^2}\,Y)],\qquad 0\le t\le1,
$$

with $X,Y$ independent. Thus $C(1)-C(0)$ is the likelihood discrepancy. For a common normal $Z$ write $F_Z(v)=F(\sqrt t Z+\sqrt{1-t}\,v)$, and define $q_Z$ similarly. Write $a(H)=\mathbb E_v [v H(v)]$. Theorem `normalCorrelation_hasDerivAt` proves

$$
C'(t)=\frac{1}{1-t}\mathbb E_Z[a(q_Z)\cdot a(F_Z)],\qquad 0\le t<1.
$$

Here is the finite-dimensional proof. Take $Z,U,V$ independent standard normal vectors. Set $b=\sqrt{1-t}$ and $|h|<1-t$. The pair

$$
\sqrt t Z + b U,\qquad
\sqrt t Z+(h/b) U+\sqrt{b^2-(h/b)^2}\,V
$$

is standard Gaussian with cross-covariance $(t+h)I$. In `third_normal_preserving` this identity is obtained by two explicit orthogonal rotations.

For fixed $t<1$, replacing the final coefficient by $b$ costs $O(h^2)$ in expectation. Now the second input gives $F_Z(V+h U/(1-t))$. The [finite-slope estimate](FiniteSlope.md) controls the expectation in $V$ up to an error bounded by $C_t h^2|U|^2$. The estimate extends from shifts of norm at most one to all shifts by the Lipschitz and first coefficient bounds. Multiplying by $q_Z(U)$ and integrating gives the stated derivative. The dimension can enter the quadratic error, which disappears in the derivative.

The constant in that error is uniform over measurable families with the same bounds and dimension. Consequently `correlationMean_hasDerivAt` differentiates averages with arbitrary measured parameters, and `continuous_correlationMean` includes the endpoint $t=1$.

For a signed sum of finitely many such correlations, apply the ordinary mean value theorem after setting $t=1-r^4$. Theorem `quartic_sum_value` gives one $0<r<1$ for the whole sum with

$$
\sum_i(C_i(1)-C_i(0))=4r^3\sum_i C_i'(1-r^4).
$$

This lets one use a common finer variance $s=r^4p$ throughout each array. The cubic factor cancels the strongest singularity in the comparison between conditional slopes and actual marks. The identity itself holds for either sign of each summand.
