# Changing the slope of a smoothed cosine

Define a smoothed version of the linear cosine by

$$
P_t(g,x)=\mathbb E_y\psi_T
  \left(g\cdot(\sqrt t\,x+\sqrt{1-t}\,y)\right), \qquad 0<t\le1.
$$

At each observed state take a slope $g$ and a second slope $h(z)$
depending on an auxiliary standard Gaussian $z$. Both are supported
in the visible part of every age window, with squared norm at most
$K$. The comparison test is $P_t(g,x)-\mathbb E_zP_t(h(z),x)$,
centered in $x$.

The proof of `smoothedCosine_sub_variation` first fixes the auxiliary
smoothing variable $y$ and applies the two-variable bound from the
[nonlinear cosine argument](SubpowerCosineDifference.md). Convexity
of residual variance under averaging then gives the following bound
at residual variance $s$ for the comparison test.

$$
16(\pi/2)^2(T^2+K) t s\,\mathbb E_z |g-h(z)|^2 .
$$

Taking $s=1$ also gives the second moment. The squared Lipschitz bound
is $16T^2Kt$. Hence `entryComparison_sum` controls the sum of absolute
actual versus fresh gaps by

$$
V(1+34\cdot16(\pi/2)^2(T^2+K)E)\sqrt{Z}\sqrt{t}
$$

when the selected squared slope differences sum to at most $VE$, the
weighted information to at most $VZ$, and $Z$ is sufficiently small.
Here $V$ is the number of plane-scale pairs.

The factor $\sqrt t$ will be summable as $t$ runs through inverse
powers of two. This estimate itself allows arbitrary regional slopes.
The bridge identity, sufficient control of the chosen slopes and the
summation over observation levels are separate steps.
