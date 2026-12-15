# A deterministic flat infimum would force a deterministic point cost

For the critical limit let $V$ denote the infimum of $D_{0,1}(0,y)$
over all terminal points $y$. Theorem `flat_random` proves that this
infimum cannot be a deterministic finite number. It suffices that it
is a greatest lower bound. No choice or uniqueness of minimizer enters
this argument.

Indeed, if the infimum were $c$, the origin cost would be at least $c$
almost surely. Affine invariance and continuity imply the same for the
correction at all pairs simultaneously. Hence

$$
D_{0,1}(0,y)\ge c+|y|^2/2.
$$

If the origin value exceeded $c$, continuity would leave a strict gap
in a ball about the origin. The quadratic term gives a uniform gap
outside this ball. This contradicts the infimum property, forcing the
origin cost to equal $c$ almost surely, contrary to [unit
nondegeneracy](UnitVariance.md).

Theorem `rational_random_limit` includes the corresponding positive
variance statement for any square-integrable representative of the
flat infimum. This is the deterministic endpoint of the contradiction
in *Braids*.

The [upper proof guide](UpperGuide.md) gives the covariance and cancellation argument.
