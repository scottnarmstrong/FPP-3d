# Summing the Gaussian correction

Take two consecutive normalized increments $M_2,M_3$ on disjoint
strips, each of radius $r$. Their parent at radius $2r$ is exactly
$(M_2+M_3)/\sqrt2$. Write $v$ for the squared norm of the vector of
first Gaussian coefficients on the increment's own strip.

The earlier increment uses none of the coordinates on the later strip.
On the earlier strip the first coefficients of the later increment
are those of its conditional mean. Indeed the Gaussian splice retains
those coordinates, so multiplication by a retained coordinate commutes
with averaging the others. The exponential price identity bounds this
conditional mean by $C\sqrt{pr}/Q$. Bessel's inequality bounds the
sum of squares of the unwanted coefficients by $C^2pr/Q^2$.

Consequently, when $\sqrt{pr}\le Q$,

$$
v_{\rm parent}\le\frac{v_2+v_3}{2}+C'\frac{\sqrt{pr}}Q.
$$

The correction $G_T$ is nondecreasing, convex and $1$-Lipschitz
on the nonnegative axis. The inequality survives replacement of
each squared norm by its correction. The sum of the width errors is
bounded by a constant times the terminal ratio. Summing through the
rows leaves a first-row term of order $T^{-2}$ and a nonpositive
terminal term.

`subpower_signed_correction` proves a vanishing normalized upper
bound in the order of limits $n\to\infty$ followed by $T\to\infty$.
Subtracting the correction from each
[fresh deficit](FreshObstruction.md) gives
`continuum_subpower_corrected_cosine`. A failure of the lower power
would require the resulting signed sum to stay positive on the
scale of the number of plane-scale pairs.

The remaining analytic task is to control the centered nonlinear
contribution to the fresh deficit.
