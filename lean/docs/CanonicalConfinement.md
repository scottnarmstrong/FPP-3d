# Gaussian confinement at arbitrary fixed length ratios

[`canonical_confinement`](../FPP3/Braids/CanonicalConfinement.lean) applies to the actual white-noise density in
three dimensions along the sequence supplied by
`continuum_critical_records`. For fixed $d,K>0$ the theorem gives
$C>0$ valid for each $c>0$ and all sufficiently late records.
The threshold for the record index may depend on $c$.

Take $cL\le n\le dL$, $n\le r\le 2n$, and two rectangular boxes centered
at distance $r$ in an arbitrary affine isometric frame, each of radius
at most $K W_n$. For every $H\ge0$, the outer measure of configurations
admitting endpoints $u,v$ in those boxes and a point $z$ with
$T(u,z)+T(z,v)\le T(u,v)+1$ and transverse distance at least $H W_n$
from the central line is at most $2\exp(-H^2/C)$.

`critical_relative_width` checks the smallness conditions uniformly over
the full interval of lengths. `canonical_tubes` gives the simultaneous
exponential bound on the squared radius. `tube_tail` dominates the failure
set by a single scalar tail event, so the estimate does not need a
measurability assertion about a union over all triples of points.
