# Gaussian coordinates and the denominator

These modules address the Gaussian observation in lines 277–296 and 326–345 of [Prism v1](../../papers/prism-v1/prism.tex) and the denominator estimate in the comparison proof.

## Coordinates

For a finite family $U$ of orthonormal smooth test functions, `noise_factor_law` identifies the joint law of the complementary distribution and the evaluations. It is the product of the law of the complement and independent standard Gaussians. The proof uses the joint Gaussian process on all evaluations, including the projected test functions. Zero covariance with each evaluation on the complement gives independence of the full distribution-valued datum. The complementary distribution and the vector reconstruct the original noise pointwise.

In each coordinate the map in `normalPair` is

$$
(x,z)\longmapsto (a x+b z,b x-a z),\qquad a^2+b^2=1.
$$

The map preserves the joint Gaussian law, by characteristic functions. The coefficients can vary across coordinates. Applied to white noise and a separate standard Gaussian vector, this gives the measure-preserving involution `noiseObservation`. Its first output is again white noise. Its second is independent of the first and standard Gaussian. At remaining variance $p$, choose $a=\sqrt{1-p}$ and $b=\sqrt p$. The first observed coordinate is standardized. Multiplying it by $a$ gives the conditional mean of the input coordinate. Fully observed coordinates use $(1,0)$.

Apply the same involution to the first output together with a fresh independent vector. The resulting configuration, `refreshNoise`, has the correct unconditional law. The definition of `freshAverage` integrates out exactly that fresh vector. Its measurability on an observed region only requires the directions being changed to be supported inside the region.

## Denominator

The cutoff used here maximizes $v(x+1)-v^2/4-3/4$ over $0\le v\le1$. It is continuously differentiable with Lipschitz derivative, constant below $-1$ and equal to $x$ above $-1/2$. The proofs use the two tangent inequalities of `cut_tangent`. The positive floor is a separate parameter.

With a fixed label, `freshAverage_small` bounds the probability of a fresh mean below $t$ and original weight at least $c$ by $t/c$. The involution reduces this to Markov's inequality in a single fiber. The conditional cap on the selected position still applies with independent auxiliary randomness by `extended_mass_bound`. Summing the resulting bounds over the label list proves `fresh_denominator`.

The application `trip_denominator` takes the medium assumptions, countable path choice and scale hypotheses of `typical_records`. It allows any orthonormal family with the changed directions supported in the corresponding past. When the original residual on a regular crossing is at most one, the weight is at least $1/2$. The list has size at most $nB^{800}$ and the cap is $B^{80}/n$. Taking $t=B^{-960}$ gives a probability at most $B^{-50}$ averaged over the middle planes, including the exceptional crossings.

These results apply at a single observation level at a time. They leave the simultaneous coupling across variance levels, the field and path derivative estimates, and the rest of the comparison and multiscale arguments open.
