# Cone prices under nested observations

Theorem `projected_dyadic_information` identifies the entropy of an observed Gaussian vector with the quantity in [the information rectangle](Rectangle.md). For a time interval from $p$ to $s$, the observed coefficient on the retained coordinates is $\sqrt{1-s/p}$. It vanishes on the other coordinates. The projection of the likelihood is first an ordinary Gaussian average on all coordinates and then an average over the omitted coordinates. The two-stage bridge identity gives the claimed equality, for every initial configuration.

Suppose $F$ has squared Lipschitz bound $L$ and the smaller bound $R$ when the coordinates in $S$ stay fixed. Given the observations on $S$ with remaining variance $\rho$, the fresh conditional variance of $F$ is bounded by

$$
(\pi/2)^2\,2(L\rho+R).
$$

Split a displacement into the part on $S$ and its complement, then apply Gaussian Poincaré. The same Lipschitz estimate applies to a finer projection as a function of its newly exposed coordinates. These facts are proved in `ProjectionLip` and `ProjectionTelescope`.

For a cone prediction, keep the older coordinates and their smoothing amplitudes fixed. The terminal input in the active window has variance $s$. At level $m$ put $u=2^{-m}r$. The youngest physical block still has $u\ge B^{500}$, by `blockRadius_lower`. Before reaching it, the unobserved coordinates that affect the window are younger than $u$. After reaching it the prediction depends only on retained coordinates. Thus the squared Lipschitz bounds are $L=E(4r)s$ and $R=E(u)s$, where the strip energy $E$ is linear in length.

The theorem `windowSchedule_variation` gives the following variance bound after observing ages through level $m+\ell$ with remaining variance fraction $2^{-m-\ell-1}$.

$$
V_\ell\le 6(\pi/2)^2 E(u)s 2^{-\ell}.
$$

The result holds for every fixed initial configuration and smoothing amplitudes. The module `WindowMidpoint` gives the midpoint and directional inequalities used to pass from this bound for values to displacement tests.
