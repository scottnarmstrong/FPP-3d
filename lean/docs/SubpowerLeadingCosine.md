# The linear part of the cosine comparison

Let $M$ be the price increment across an age strip, normalized by the
square root of radius times residual variance. Let $g$ be its vector
of first Gaussian coefficients restricted to the strip. We compare
$\psi_T(g\cdot X)$ under the actual and fresh experiments.

On this strip the starting price does not use any of the innovation
coordinates. Hence each coefficient equals the corresponding first
coefficient of the final price. At the initial observation the two
noise levels coincide and the radius normalizations agree. The
auxiliary Gaussian variable in the slope experiment disappears.
This gives a pointwise inequality between the squared distance to
the [projected prefix mark](PrefixMarkCosine.md) and the existing
slope error. The latter uses a possibly larger set of coordinates.

After integration and summation, the initial slope estimate from
the [heat argument](SubpowerHeat.md) bounds this distance by a
model-dependent multiple of the number $V$ of plane-scale pairs.
The [cosine comparison](EntryComparisonSum.md) now applies once
at the original observation. The remaining term is precisely the
prefix-mark cosine, already bounded by the observation telescope.

For fixed $T>0$, `subpower_leading_cosine` proves that on every
subpower sequence the sum of absolute transfer errors divided by
$V$ tends to zero, uniformly over integer age multipliers between
one and four. The proof uses the actual Gaussian medium and the
measurable near minimizers on the first axis.

The [cosine difference](SubpowerCosineDifference.md) treats the
complementary nonlinear contribution to the transfer error. These
transfer estimates alone do not control the signed sum of fresh
cosine defects.
