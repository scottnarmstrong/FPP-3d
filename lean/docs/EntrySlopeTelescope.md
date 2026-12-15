# Summing the leading cosine through earlier observations

The difference between actual and fresh expectations is affine in
the test. This allows comparison at two Gaussian noise levels without
comparing random labels at those levels.

Consider first a single record atom. Let $G_p(H)$ denote the innovation
gap for that atom, averaged over the observed state at residual variance
$p$. Write $P_t$ for smoothing in the innovation argument with Gaussian
correlation $\sqrt t$. If $B$ sends the finer observed state to the law
of the coarser one, then `half_bridge_average` proves

$$
G_p(P_{1/2} H)=G_{p/2}(BH).
$$

The identity follows by rotating the independent residuals, then
exchanging the observed state and auxiliary Gaussian variable with a
measure-preserving involution. Applying it to the smoothed cosine of a
linear functional and summing over record atoms gives
`entrySlopeGap_older`. A halving of $t$ accompanies each doubling
of $p$. In the array the step takes $(i,k,j)$ to $(i,k-1,j+1)$.
The radius stays fixed as long as $k$ remains above the first depth.

Suppose the slope fields are measurable in their plane data, have
squared norm at most $K$ and are supported inside every relevant
window. Suppose also that on each shifted array the total weighted
information is at most $VZ$ and the mean square change in slope for
one step sums to at most $VE$. Here $V$ counts plane-scale pairs.
At step $d$ the [comparison estimate](EntryComparisonSum.md) costs

$$
V(1+34CE)\sqrt Z\, 2^{-d/2},
\qquad C=16(\pi/2)^2(T^2+K).
$$

For the last step we compare with zero, charging $(J+1)K$ for
the mean square difference. When the number of row steps $J$ is
at most the scale count, truncating at one sixteenth of the scale
count bounds $(J+1)2^{-d/2}$ by $128$. Under the smallness condition
on $Z$ from the comparison estimate, `entrySlopeGap_telescope`
bounds the initial sum of absolute gaps by

$$
V\sqrt Z\,\bigl(128(1+34CK)+8(1+34CE)\bigr).
$$

This proves the summation for arbitrary slopes satisfying the stated
conditions. The estimates for the actual projected path gradients
and the passage from these gradients to the linear part of the price
require separate proofs.
