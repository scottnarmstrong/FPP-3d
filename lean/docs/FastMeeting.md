# Forcing two unusually fast paths to meet

Theorem `fast_meeting_bound` works uniformly in near-record units. Given $0<\rho\le 1/3$, sufficiently small $\varepsilon>0$, $0<\zeta\le1/2$ and any $\delta>0$, choose a level $H$ as large as desired in a range uniform over the laws and records. Write $p$ for the unit probability of a cost at most $-H$ from zero to zero.

* The probability of a zero-to-zero path on a unit interval, confined to the ball of radius $H/8$ with cost at most $-H$, is at least $(1-\delta)p$.
* Except on a set of outer probability at most $\delta p$, every correction and every sum of two consecutive corrections with endpoints bounded by $3H$ exceeds $-(1+\zeta)H$. On the same event, any two paths in that ball with action minus their endpoint kinetic costs at most $-(1-\varepsilon)H$ meet. They may use different subintervals.

The intervals have rational endpoints. Paths are represented at rational times, and meeting means intersection of their closed space-time graphs. Theorems `trackGraph_extension` and `trackGraph_unique` show that each bounded finite-action path extends continuously and has only one position at each real time on its graph.

The proof first uses affine invariance, time independence and an independent extension of bounded price to compare fixed chords and adjacent pairs to the unit price. It then builds a polynomial-size net. A single representative is chosen from each occupied cell of the admissible parameter set, preserving adjacency exactly. A quantitative modulus, obtained from the dyadic estimates and confinement of minimizing paths, bounds the loss by a fixed number even for arbitrarily short chords.

The selected levels give exponential gains that absorb the net size. For the meeting assertion, the disjoint-occurrence bound squares the one-path probability. This comparison is transported to record units directly on trajectories by changing both the spatial scale and the time budget. For the confined crossing, a rational first-exit estimate finds an intermediate position whose kinetic penalty would violate the two-chord bound.

The theorem is a step toward the strict upper exponent. It does not settle the stability and cancellation arguments.
