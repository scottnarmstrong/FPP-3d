# Critical pressure survives weak convergence

Theorem `rational_pressure_limit` in `Braids/PressureSkeleton.lean`
adds the pressure inequality of *Braids* to the rational-time limit.
For any rational time step, any side length $r>0$ and any $R>0$,
write $Y_k$ for the least cost from the cube centered at zero to the
cube centered at $rk$, with both cubes of side $r$. Then

$$
1\le \sum_{k\in\mathbb Z^2}\mathbb E\exp(-R Y_k)<\infty.
$$

Each expectation is finite. The proof applies dominated convergence on
the label set to the [termwise limits](JumpMeanConvergence.md). The same
summable Gaussian bound controls the full sum and its limit. The earlier
finite-scale bound gives a lower bound $\exp(-\delta)$ for any
$\delta>0$. Letting $\delta$ decrease to zero gives the stated result.

This is the pressure estimate with $b_0=1$, obtained from disjoint
white-noise slabs. It does not by itself prove a strict upper bound
for the original fluctuations.
