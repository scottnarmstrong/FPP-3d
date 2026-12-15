# Motion and profile estimates at a mesh

Fix a limit law satisfying `MomentLimit` and an exponent $0<\rho\le 1/3$. Write $h=2^{-n}$, $N=1/h$, $L_h=1+\log N$, and use the gauge $R(h)$ and width $w(h)=\sqrt{hR(h)}$. The declarations in this note are in the namespace `FPP3` in `FPP3/Braids/`.

## A pathwise estimate

On a rational time interval in $[0,1]$, take a minimizing path whose endpoint prices have Lipschitz bound $v$. Assume that each chord of duration at most $s=2^{-k}$ in the region of interest has absolute correction at most $sv^2$, at every mesh level $k\le n$. Then the displacement within time $s$ of either endpoint is at most $4(k+1)sv$. This is `PricedArc.motion` in `ArcMotion.lean`. The hypotheses use just the chord equalities and the comparison with a stationary path.

For the inductive step, extend a chord of duration at most $s/2$ to twice its length. The kinetic energy identity at the midpoint bounds the shorter displacement by half the longer displacement plus $2sv$. If the extension would go past the opposite endpoint, the stationary comparison on the entire path gives the estimate. The two endpoint recursions apply to all minimizing arrivals and departures simultaneously.

`profile_comparison` compares prices at two times at distance at most $s/2$, for spatial separation bounded by $D$. Cut the two paths at a common time, or compare with the initial or terminal price when both times are near a boundary. With $A=4(k+1)sv$ the allowance is

$$
2sv^2 + (D+A)^2/s + v(D+A).
$$

## Uniform control

`dyadic_velocity_power` chooses $v=L_h^\beta w(h)/h$, at least the prescribed steepness $L_h^\alpha$, to obtain the chord bounds simultaneously inside radius $N^4$ with failure below every fixed power of $h$. This uses the gauge ratio estimate with upper exponent one. The logarithmic loss from the displacement recursion can be absorbed in the later powers of $L_h$.

`profile_powers` chooses $\gamma\ge0$ so that with

$$
d_h=L_h^\gamma w(h),\qquad B_h=L_h^{2\gamma+1}R(h),
$$

every free continuation from radius $N$ stays within $d_h/8$ of its entrance for time $2h$. Both arrival and departure prices change by at most $B_h/100$ for time changes at most $2h$ and spatial changes at most $3d_h$, for positions and starting centers of norm at most $2N$. Failure is below $h^M$ for every fixed $M\ge0$ once $n$ is large.

`ProfilePowers.cancellation` now applies the restricted slope estimate of [Gate localization](GateLocalization.md) at every noninitial hat. For any fixed nonnegative integer $m$, each restricted signed mean is bounded in absolute value by $C h^m$ for almost every lag, uniformly over the stated parameters. The next step is to locate the difference between the true and restricted responses in space and lag.
