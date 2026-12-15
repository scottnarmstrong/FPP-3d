# Path displacement in a regular bin

Theorems `FreeNear.local_position`, `Arrives.local_position` and `Departs.local_position` prove the position estimate in the second part of the local bounds lemma in §7 of *Braids*. The comparison applies to both directions of travel, all rational times, and any fixed nonnegative slack $K$ in local price units. Theorems `FreeNear.compact_window` and `FreeNear.boundary_window` give two-sided action bounds and a common square-root modulus up to a time boundary.

The proof directly controls the supremum of the displacement divided by

$$
 T(s)=H+\max(B,s)^{0.83}
$$

where the prescribed point has norm at most $H$ and lies at a time of absolute value at most $B$. Here $H,B\ge1$ and $s$ denotes distance in time from the prescribed point. If a trajectory obeys a trial bound $M T(s)$, every price error over the twice-longer interval costs at most $C M T(s)^2$ after multiplication by $s$. This is where the spatial hundredth power and the time exponent $0.58$ of [LocalCorrection](LocalCorrection.md) enter.

When the interval can be doubled, compare with its chord and use the exact kinetic excess at the midpoint. When it cannot, use the stationary competitor and the small Lipschitz bound at the boundary. In either case the residual $d$ satisfies

$$
 2\mathrm{dist}(w(0),w(s)) \le 2^{0.83} M T(s)+d,
 \qquad d^2\le C M T(s)^2,
$$

with the prescribed point written as time zero. Since $2^{0.83}<2$, `path_maximal` absorbs this inequality into a uniform bound. An initial finite supremum follows from the linear envelope. The argument uses no choice of an attaining time and no restriction to a dyadic mesh.

The local slope hypothesis follows uniformly over all $0<r\le h^\beta$ with fixed $\beta>0$ from `mesh_local_slope`. The two-way action identity is `localTrack_action_iff`. The upper exponent still requires the later counting and exchange arguments.
