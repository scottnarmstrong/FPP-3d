# A covariance drop forced by failure of the upper bound

Theorem `continuum_critical_covariance` starts with a white-noise
convolution density, radial compactly supported kernel and continuous
response bounded above and away from zero. Suppose every upper bound
with exponent strictly below $1/3$ fails. Then there exists a
rational-time limiting field with the properties in `CriticalLimit`.
Along every unit direction $e$ there are finite positive separations
$s<t$ at which

$$
\operatorname{Cov}(V(0),V(te))
<
\operatorname{Cov}(V(0),V(se)).
$$

The proof combines the [record construction](CriticalRecords.md),
[spatial mixing](SpatialMixing.md), [continuity and positivity at
zero](FlatCovariance.md) and [decay at infinity](FlatDecay.md).

The remaining contradiction needs to preclude this covariance drop,
using further properties of the actual limit, including comparisons
at fixed spatial separation. The structural list in `CriticalLimit`
does not assert such comparisons.
