# Delayed weights and the strict upper exponent

The argument of [SiteDecisions](SiteDecisions.md) leads to a short alternative to selecting the first successful renewal. Everything after the conditional comparisons can be done on the original probability space.

## A delayed recurrence

Let $f$ be the signed contribution of a site and $g$ its mass, with $|f|\le g$. Average the two conditional weights over the $N$ bands of each row. Give unused rows weight zero. Write $P_j,Q_j\in[0,1]$ for the resulting swap and copy weights. If $0\le w\le c$ is a measurable function of the weights at rows strictly before $j-d$, the two estimates are

$$
\left|\int fwP_j\right|\le ce,
\qquad
\int gwQ_j\le\int gwP_j+ce.
$$

The row separation $d$ is fixed. Off a set of $g$-mass at most $e$, on $\{g>0\}$ we have $\sum_{j=0}^n Q_j\ge \rho n$. This follows from the positive density of rows with an available band. The factor $1/N$ enters the value of $\rho$.

Choose $a=1/(4(d+1))$. For $0<\theta\le1$ define $W_0=V_0=1$, and use $j^-=\max(j-d,0)$ in the updates

$$
W_{j+1}=W_j-aW_{j^-}P_j,
\qquad
V_{j+1}=V_j-aV_{j^-}(P_j-\theta Q_j).
$$

Both multipliers $W_{j^-},V_{j^-}$ only use the allowed earlier weights. This is the reason for the delay.

A sequence starting at $F_0\ge0$ stays nonnegative if $F_{j+1}\ge F_j-aF_{j^-}$ whenever $F_{j^-}\ge0$. Indeed, induction gives $F_{j+1}\ge(1-2a)F_j\ge0$. The preceding $d$ such inequalities give $F_j\ge(1-2a)^d F_{j^-}\ge F_{j^-}/2$, as needed in the inductive step. Thus $0\le W_j\le1$ and $0\le V_j\le(1+\theta)^j$.

## The exponential comparison

Put $c=a\theta/2$ and $R_j=\exp(c\sum_{i<j}Q_i)$. The exponent changes by at most $1/2$ from $j^-$ to $j+1$. The tangent inequality for the exponential gives $R_{j+1}\le2R_{j^-}$ and

$$
R_{j+1}-R_j\le cQ_jR_{j+1}\le a\theta Q_jR_{j^-}.
$$

Since $W$ decreases and $R$ increases, $U_j=W_jR_j$ satisfies

$$
U_{j+1}\le U_j-aU_{j^-}(P_j-\theta Q_j).
$$

The positivity argument applied to $V-U$ gives $W_jR_j\le V_j$ for every $j$. On the good set this absorbs an exponential factor into the signed residual.

The two weighted comparisons now telescope. The first bounds $|\int f|$ by $|\int fW_{n+1}|+(n+1)e$. The second bounds $\int gV_{n+1}$ by $\int g+(n+1)(1+\theta)^{n+1}e$. For $n\ge1$, combining these inequalities yields

$$
\left|\int f\right|
\le \exp(-a\theta\rho n/2)\int g
  +(2n+3)\exp(2\theta n)e.
$$

The deterministic steps are in [DelayStep](../FPP3/Braids/DelayStep.lean), [DelayReward](../FPP3/Braids/DelayReward.lean) and [DelayTilt](../FPP3/Braids/DelayTilt.lean). The integral estimate is [TrialSeries.cancel](../FPP3/Braids/DelayedCancellation.lean).

## Back to passage times

[MeshTrials.cancel](../FPP3/Braids/MeshTrialSum.lean) sums the bounds over the sites. Choose $\theta$ small relative to the positive power gained on the occupied error, then choose the fine-scale loss smaller than the two residual gains. [ProfilePowers.signed_small](../FPP3/Braids/ProfileCancellation.lean) contradicts the eventual positive signed derivative at the critical limiting law. [MomentLimit.impossible](../FPP3/Braids/NoCriticalLaw.lean) and [continuum_fluctuation_upper](../FPP3/Braids/ContinuumUpper.lean) then give the strict upper power for the original continuum model.

Only the strict inequality of exponents is asserted. The estimate provides neither a numerical exponent nor existence of a limiting fluctuation exponent.
