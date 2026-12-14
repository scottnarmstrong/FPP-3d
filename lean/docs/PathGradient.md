# Gradient estimates along a fixed path

This is the continuum argument at the displays labelled `derivatives` and `gradientlower` in [Prism v1](../../papers/prism-v1/prism.tex).

## Smooth directions

The distribution-valued white noise in the formal model acts on smooth compactly supported tests. We replace cube indicators by translates of a nonnegative smooth test of unit spatial energy. The translates are centered on the finite cubic grid of mesh $s$ and have support radius $s/4$. Thus they are orthonormal, and the sum of all the tests at any point is at most the height $H$ of one. The mesh can depend on the convolution kernel and remains fixed as the trip length grows.

Write $a_i(x)=\int f(x-y)U_i(y)\,dy$. The sum of the $a_i(x)$ is bounded by $H\int f$. By Bessel's inequality the sum of their squares is bounded by $\int f^2$. Both estimates are independent of the box size. A coefficient is zero if its center has distance greater than two from $x$.

## Upper estimates

For a path $\gamma$ spending at most $K$ units of length in each radius-two ball, `arc_fieldShift_square` gives

$$
\int_\gamma \left(\sum_i v_i a_i(x)\right)^2\,ds
\le K\left(\int f^2\right)\sum_i v_i^2.
$$

At each point apply Cauchy–Schwarz only to coordinates with nearby centers. Bessel bounds the sum of the squared coefficients. Integration then costs one ball occupancy per coordinate.

The gradient vector in `pathGradient` has components $\int_\gamma \sigma'(f*W)a_i\,ds$. The identity with the Fréchet derivative is `pathCost_hasFDerivAt`. The two-sided estimate `pathCost_taylor` bounds the quadratic remainder by $D K(\int f^2)\sum_i v_i^2$ for a uniform second derivative bound $D$. This form of the second-order estimate suffices for comparison by a displacement.

If the relevant radius-two balls lie in a region with at most $R$ units of path length, `pathCost_lipschitz_sq` and `pathGradient_sq` give squared Lipschitz and gradient bounds $R D^2 K\int f^2$ for a first derivative bound $D$. The arrival cone supplies $R=5Lu$ at ages at most $u$, for $u\ge W$ and cone slope $L$. The result for the chosen prefix, set to zero outside a measurable set of regular crossings, is `prefix_gradient_upper`.

## Lower estimate

The kernel need only be positive on a patch about some $z$. Choose $s$ small enough that this patch contains the ball of radius $4s$ about $z$. For each $x$ with enough room in the box choose a grid point near $x-z$. Throughout the radius-$s$ ball about $x$ its coefficient is at least the minimum on the patch times the common integral of a test.

At a prefix ending at level $t$, an arc of length $r/16$ about a visit to level $t-3r/2$ lies strictly inside the desired strip, with room for the neighboring cells. The separated samples from the occupation argument give at least $\lceil\beta r\rceil$ good unit neighborhoods. Each contributes a fixed positive absolute derivative to a different coordinate. Both signs of the response derivative are covered. Revisits contribute with the same sign.

For $r\ge r_0$, `prefix_gradient_lower` gives

$$
\sum_{5r/4\le t-\operatorname{depth}(i)<7r/4}
   |\partial_i \operatorname{cost}(\gamma_{\le t})|^2 \ge A r
$$

for every prefix of every within-one near minimizer from $0$ to $y$, simultaneously for $2r\le t\le y_1$. The excluded event is measurable with probability at most

$$
\left\lceil 3\left(1+\frac{b\|y\|+1}{a}\right)\right\rceil^3
  2^{-\lceil\beta r\rceil}.
$$

The formal result includes the choice of grid scales and the finite-box margin. These gradient estimates concern fixed curves. They leave the prediction comparison and the ensuing multiscale argument open.
