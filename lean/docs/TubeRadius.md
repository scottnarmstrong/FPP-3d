# Uniform confinement of one-optimal intermediate points

[`tube_radius`](../FPP3/Braids/TubeRadius.lean) takes the extended profile bound on $[1,L]$,
a separation $n\le r\le 2n$, and two rectangular endpoint boxes
of radius at most $w$, with $w^2\le\Lambda n q$ and $q=A n^\chi$.
The theorem states the explicit size restrictions on $L$, $n$, $w$ and
$W=\sqrt{nq}$.

A single nonnegative random variable $U$ on exponential scale $Cq$ controls
all pairs of endpoints $u,v$ and every intermediate point $z$ with
$T(u,z)+T(z,v)\le T(u,v)+1$. In the affine isometric frame of the box
centers, $\|z_\perp\|^2\le n U$. This pointwise formulation avoids
an event indexed by paths.

The outer trees bound the cost from each box to its anchor. Adding the
uniform middle-leg bound cancels both longitudinal projections and costs
at most $4\Lambda q$ in angle. Ellipticity places every admissible
intermediate point inside the region of the curvature estimate. Comparing
the route through that point to the route through the endpoint boxes
gives the claimed bound after absorbing a deterministic multiple of $q$
into the exponential scale.
