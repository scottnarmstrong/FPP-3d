# Product moments under weak convergence with fixed marginals

Theorem `pair_weak_limit` treats probability laws on a common space
with two continuous coordinate maps $p,q$. Suppose both marginal laws
are the same fixed measure $Q$, including in the weak limit. Then for
each $f\in L^2(Q)$ the product moments

$$
\mathbb E\,[f(p)f(q)]
$$

converge along the sequence.

The proof first tests the weak convergence on products of bounded
continuous functions. To remove boundedness and continuity, pullback
along either coordinate is an isometry of $L^2(Q)$ into the common
probability space for the given coupling. Thus replacing $f$ by $g$
changes the integral by at most
$\|f-g\|_2(\|f\|_2+\|g\|_2)$, independently of the coupling.
Density completes the argument. This permits testing the
[spatial mixing limit](SpatialMixing.md) on the actual flat price.
