# Differentiating the observed Stein potential

Write $Y$ for the later normalized price and $Z$ for the earlier
one. Along direction $i$ the observed translation $R_i(h)$ satisfies
$$
Y(R_i(h)w,x)=Y(w,x+he_i).
$$
The earlier price is independent of the strip. Let $g(w)$ be the
first coefficient vector of $Y$ restricted to the strip and put
$N(w,x)=Y(w,x)-Z(w,x)-g(w)\cdot x$.

Write $J(g,x)$ for the [centered Stein kernel](SteinCharge.md).
The observed potential is $H(w)=\mathbb E_x[J(g(w),x)N(w,x)]$.
Because the kernel annihilates both affine forms and functions
independent of the strip, it satisfies the exact identity
$$
H(R_i(h)w)=
\mathbb E_x[J(g(R_i(h)w),x)\,N(w,x+he_i)].
$$
This is the useful point of replacing the price by the remainder
before taking any derivatives. The remainder on the right has
fixed observed state. Moving its spatial translation into the
kernel and the Gaussian density avoids differentiating any price.

After differentiating and summing against $g_i$,
`steinPotential_sum` gives
$$
g\cdot DH=\mathbb E_x[(\partial_t B_t)N]
+\mathbb E_x[(\partial_gJ)[(Dg)g]N].
$$
The proof checks domination using uniform Gaussian moment envelopes
for both the translated kernels and the likelihood derivatives.
`steinPotential_charge` bounds the difference between the density
times the first term on the right and the mean-zero expression
from [weighted integration by parts](WeightedDivergence.md).

It remains to integrate this bound, apply it to the interpolated
prices, and sum over the actual record experiment.
