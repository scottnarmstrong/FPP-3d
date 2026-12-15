# Rectangular suprema with all fixed exponential parameters

[`original_box_moments`](../FPP3/Braids/OriginalMoments.lean)
gives the uniform version of the [point estimate](PointMoments.md).
Fix $R>0$, a compact interval $[c,d]$ of positive radii and a finite
width coefficient $\Lambda$. Write $L=L_j$ and $Q=Q_j(L_j)$.
There are $N\ge1$ and $K<\infty$ such that eventually
$$
\mathbb E\exp\left(\frac{R}{Q}
\sup_{u\in B,\ v\in B'}|T(u,v)-|u-v||\right)\le K.
$$
This holds for all rectangular boxes at center distances in
$[cL,dL]$, of diameter at most $L/(8N)$ and within
$\sqrt{\Lambda LQ}$ of the line of centers. The supremum is
measurable up to completion and the exponential is integrable.

The short connections have length $L/N$. In
[`shifted_tree`](../FPP3/Braids/ShiftedTree.lean) only the random
errors have to be small in exponential norm. The deterministic
transverse correction can grow linearly in $N$, which is fixed
before $j$ tends to infinity. The connection errors, two point
errors and projection cost then yield the result.
