# Conditional gradients of actual cone prices

The theorem `fine_gradient` is the one-window comparison in the proof of the gradient estimate in *Prism*. It applies to the actual regional crossing record and the prefix of a measured near minimizer.

Let $t$ be the later plane, $h$ the age of the cut, $r$ the row radius, $R=2^{-m}r$, $p=2^{-k}$ the coarse hidden variance and $s=\rho p$ the finer variance. A block $J$ lies strictly after the cut and inside the last $4R$ depth units, up to the fixed upper buffer. Use the prefix gradient divided by $\sqrt R$ as the marked vector.

Given a fine observed state and an independent auxiliary Gaussian, obtain the preceding state and intermediate innovation by reversing one Gaussian step. With a fresh terminal innovation $x$, let $F(x)$ be the cone price, divided by $\sqrt{Rs}$, at the center which uses the earlier state on older cells and the finer state in the exposed window. Write $g=\mathbb E_x F(x)x$ and $W$ for the conditional mark. The expectation of their squared mismatch on $J$ is the sum of likelihood-weighted expectations over the records. Theorem `fine_gradient` gives

$$
\frac{\eta}{2}\,\mathbb E\sum_{i\in J}(g_i-W_i)^2
\le
\frac{\mathbb E\,\mathrm{regret}+\mathbb E\,\mathrm{contactError}}{\sqrt{Rs}}
+\mathbb E\,\mathrm{cutFraction}^2
+\frac{1}{\theta}\sum_d \mathbb E\, D_d .
$$

Here $D_d$ is the [weighted information](DisplacementGap.md) for record atom $d$. Both $\eta$ and $\theta$ are fixed positive constants depending on the strip-energy and curvature bounds.

The identification with the original contact inequality uses only finite-dimensional Gaussian rotations. In the standard coordinates for the two increments, write $y$ for the first innovation and $x$ for the second. Combining them gives

$$
z=\sqrt{(p-s)/p}\,y + \sqrt{s/p}\,x .
$$

Reversing the full observation using $z$ gives the original medium pointwise and has the correct joint law with its auxiliary Gaussian. Under the displacement $v$ in $x$, the shift in the original medium is $\sqrt s\,v$ on the tested cells. These statements are proved by `coarseObservation_original`, `coarseObservation_preserving` and `unitFinePrice_difference`.

The one-sided contact bound now controls the [signed test](SlopeComparison.md). The curvature term is absorbed using $s\le R$. The fraction term is bounded by the square of the fraction plus $4E|v|^2$, where $E$ is strip energy at unit length. The resulting signed charge retains the earlier price minus the later price. This proof includes $s=p<1$.

The bound is local to one window. Summation over the full array and the argument controlling total regret are separate steps.
