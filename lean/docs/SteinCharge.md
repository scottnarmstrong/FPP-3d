# A centered cosine interpolation

Put $u=1/T$, $0\le t\le u$, and $w_t=\exp((t^2-u^2)v/2)$.
For a first Gaussian projection $A=g\cdot\zeta$ of variance $v$,
consider
$$
B_t(x)=w_t\sin(tx)-tw_0x,\qquad J_t(x)=w_t\cos(tx)-w_0.
$$
The flow starts at zero. At $t=u$ its product with $-2T$ gives the
cosine loss derivative up to a linear term, which vanishes when
paired with the orthogonal remainder. Differentiating gives
$\partial_t B_t=xJ_t-v\partial_xJ_t$.

The Gaussian characteristic function centers $J_t(A)$.
This test is even. It pairs to zero with every affine form and
with any function independent of the strip. Consequently the
paired price can be replaced by its orthogonal remainder even
after translating the fresh variable along a strip coordinate.
This exact translation identity is `normalStein_remainder`.

Write $D$ for the scaled observation derivatives of the slope.
The test satisfies
$$
\mathbb E J_t(A)^2\le C u^4 v^2,\qquad
\mathbb E|\partial_g J_t(A)[d]|^2\le C u^4 v |d|^2
$$
with the variance also differentiated in the second inequality.
Taking $d=(Dg)g$, Cauchy–Schwarz bounds the two terms arising in
weighted integration by parts by
$$
C_K u^2
\big((\delta g)^2+|V|^2+\|Dg\|_{\rm HS}^2+\mathbb E N^2\big)
$$
whenever $v\le K$. This is `normalStein_charge`.

The next step is to differentiate the translated integral and
combine this estimate with [weighted divergence](WeightedDivergence.md).
