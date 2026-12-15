# Negative costs and control across records

At a near-record step the origin moment at parameter two in the new units is at least two. The theorem `record_negative` proves that the rescaled unit cost falls below a fixed negative number with probability bounded below away from zero. Both constants are uniform over the laws in `RecordModel` at a fixed exponent.

The proof takes a weak limit of putative exceptions. A common family of rational-time estimates gives compact sets of fields on which composition passes to the limit. To keep the minimizing midpoint in a common compact set, the proof uses the linear envelope and the kinetic term. Independence on time slabs passes through characteristic functions. The Gaussian bound in `scale_jump_bound` controls the entire series in the pressure inequality, including large jumps. The exponential moment also passes to the limit. A nonnegative unit cost would therefore vanish almost surely by the zero-cost rigidity theorem, contradicting the moment inequality.

Theorem `near_record_variance_lower` converts this negative tail to a lower bound for the variance. To bound the variance from above on longer intervals, `rowPrice` writes the price as the infimum of a sum over independently sampled time slabs. A countable dense family of paths suffices for measurability. A deterministic kinetic estimate confines every path within one unit of the infimum. Replacing a single slab disturbs the costs of such paths by a random amount whose second moment is at most a constant times $(1+\log N)^2$, where $N$ is the number of slabs. Testing paths arbitrarily close to the infimum avoids any measurable choice of minimizer. Efron–Stein gives the variance bound.

Combining the two sides, `MomentLimit.gauge_estimates` gives, for $0<\rho\le 1/3$, $\beta>1/2$ and $0<s\le t\le1$,

$$
(t/s)^\rho R(s)\le R(t)\le C(t/s)^\beta R(s),\qquad
t^\beta/C\le R(t)\le D t^{1/3}.
$$

Here $R$ is the envelope of the origin exponential gauge. A near record is a rational step at which the gauge is at least half the envelope. This formulation allows a supremum over rational durations with no assumption that the supremum is attained.

These bounds concern the limiting rational fields. The contradiction for the strict upper exponent on the original passage times remains to be formalized.
