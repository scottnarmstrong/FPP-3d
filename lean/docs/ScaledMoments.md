# Uniform cell moments after changing units

Theorems `uniform_cell_moment` and `normalized_cell_moment` hold for all laws satisfying `ScaledModel ν ρ`, with $0<\rho\le 1$. For a rational time step of duration $s$, center the cost at the kinetic term and divide the correction by $s^\rho$. Its maximum absolute value over endpoints in two balls of radius $s^{(1+\rho)/2}$ has uniformly bounded exponential moments of every positive order, for all $0<s\le t$ with $t$ fixed. The centers are arbitrary. All the upper bounds are uniform over the laws in this class.

The argument starts with one exponential parameter and short steps. In `ball_connection_tail`, a sequence of finer nets connects the center to any point in a ball, with successive steps taking geometrically decreasing amounts of time. The allowance for the last, unresolved displacement vanishes by short-time continuity. In `scaled_cell_tail`, adding such connections on both ends of a chord, or cutting out room for them, compares its cost with costs at fixed points. Affine symmetry moves both centers at once.

For higher moments, `double_cell_bound` splits a step in half. For the upper tail it suffices to use midpoint zero when both centers are zero. For the lower tail one must allow the minimizing midpoint to range over the plane. A quadratic penalty for moving this midpoint yields a summable Gaussian weight over the midpoint cells. The two child costs for each cell use disjoint time interiors, so their exponential moments multiply. Subdividing until the first exponential parameter suffices, then doubling back, gives the bound at any fixed order. A finite cover enlarges the endpoint balls.

Finally, `ScaledModel.shrink` proves that the hypotheses persist under a further change of units by any positive rational time factor at most one. Applying the unit-time estimate after this change removes the lower cutoff on $s$. Separately, `uniform_interpolation` gives a simultaneous rational-time estimate throughout a unit interval, with an exponential tail for its random bound.

These estimates concern the rescaled rational fields.

The [upper proof guide](UpperGuide.md) explains the return to the original metric.
