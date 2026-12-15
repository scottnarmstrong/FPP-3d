# Positive variance for the actual flat value

Theorem `rational_flat_limit` in `Braids/FlatSkeleton.lean`
combines [coercivity](CoerciveField.md),
[attainment](FlatAttainment.md), and the [deterministic
contradiction](FlatRandom.md) for the unit free-endpoint value

$$
V(x)=\min_y D_{0,1}(x,y).
$$

The upper tail at the origin is bounded by the exponential moment
of the point-to-point cost. The entire negative exponential is bounded
by the random pressure sum, by choosing the cell of the minimizing
endpoint. In particular $\mathbb E\exp(|V(0)|)<\infty$.
Stationarity then gives square integrability and positive variance
at every starting point.

All statements concern a critical rational-time limit assuming that
critical records exist. They do not yet exclude such records.
