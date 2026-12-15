# All fixed exponential parameters on chords

Let $Q_j=Q_j(L_j)$ be the [critical scale](CriticalRecords.md).
For every $R>0$ and $0<c\le d<\infty$,
[`canonical_point_moments`](../FPP3/Braids/PointMoments.lean)
gives $K<\infty$ such that eventually, for every pair at
distance in $[c L_j,d L_j]$,
$$
\mathbb E\exp\left(R|T(x,y)-|x-y||/Q_j\right)\le K.
$$
The expectation is proved integrable. The result uses normalized
mean speed and the critical records on the original configuration law.

Choose the number $N$ of slabs so large that
$C_2(d/N)^{3/10}\le1/R$ and $3d\le N$, with $C_2$ from the
[row estimate](CriticalRow.md). For $s=|x-y|/N$ the width bound
and logarithmic comparisons hold eventually, uniformly over the
interval of distances. The random part has scale
$C_2 Q_j(s)\le Q_j/R$. The deterministic allowance can grow with
$N$, which has already been fixed. This proves the point estimate
in the proof of the original-metric lemma of [Braids](../../papers/braids-v1/braids.tex)
and supplies the uniform integrability needed at the crossing.
