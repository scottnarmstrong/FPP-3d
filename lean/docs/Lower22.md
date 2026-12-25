# How a count of path changes gives the lower power

For the smooth isotropic Gaussian metric in dimension three, write $a(t)=\sqrt{\mathrm{Var}(T(0,te))}$ for a unit vector $e$. The [public theorem](../Frozen/LowerOneTwentySecond.lean) gives $a(t)\ge t^{1/22}$ for every sufficiently large real $t$. One threshold works in every direction. We give the argument with $b=25/549>1/22$, using the improved weights. The [growth estimate](Growth.md) uses the same count a second time to compare arbitrary pairs of distances.

The [proof](../Proofs/LowerOneTwentySecond.lean) is a contradiction. Failure at arbitrarily large distances gives a sequence with $a(t)\le t^{1/22}\le t^b$. The [reduction](../FPP3/Slow/ContinuumSlow.lean) only needs $a(t)\le t^b$ to obtain a limit in which passage times grow too slowly. In that limit many local changes can drive an ordinary passage time far into its lower tail. The difficulty is that many different inputs might give the same output. A count of these coincidences gives the contradiction.

## From passage times to a limiting law

[Transfer of the law and isotropy](../FPP3/Slow/ContinuumSlow.lean) reduce the problem to a fixed axis. Normalize the time constant to one. For axial passage time $T_t$, use the [moment radius](../FPP3/Slow/MomentRadius.lean)

$$
D(t)=\inf\{s\ge 1\mid \mathbb E\exp(|T_t-t|/s)\le 2\}.
$$

Let $\varepsilon_0>0$ be the exponent from the [positive lower bound](../FPP3/Prism/ContinuumLower.lean) and put $\rho=\min(\varepsilon_0/2,1/100)$. Then $D(t)/t^\rho$ tends to infinity. The lower cutoff at one in $D$ is inactive at the large records used in the proof.

The [record argument](../FPP3/Slow/NormalizedSlow.lean) gives more than an exceptional sequence of distances. For arbitrarily large $A$ it produces a [record](../FPP3/Slow/PowerRecords.lean) $u$ of $D(t)/t^\rho$ on $[1,u]$ for which

$$
\frac{D(u)}{u^\rho}\ge A,\qquad
\frac{D(t)}{t^b}\le 2\frac{D(u)}{u^b}\quad (u\le t\le Au).
$$

[Passing to a subsequence](../FPP3/Slow/LongLaw.lean) gives [one limiting law](../FPP3/Slow/SlowLimit.lean) with control in both time ranges. For positive rational durations $t$ in the new units, the [exponential moment bounds](../FPP3/Slow/SlowLaw.lean) have scale $t^\rho$ before unit time and $2t^b$ after unit time. The same law supplies the [fast crossings](../FPP3/Slow/SlowFastPower.lean) needed for local changes.

## How to change the path and count the inputs

1. **Find a finite set of competitors.** The [grid estimate](../FPP3/Track/SlotGrid.lean) controls the optimum and all near minimizers with high probability. The [block law](../FPP3/Track/BlocksLaw.lean) allows independent time intervals. On the finite grid one can [choose a measurable minimizer](../FPP3/Slots/WinnerMeas.lean).
2. **Mark places where a change is possible.** [Exchanges at contacts](../FPP3/Portal/Exchange.lean) give the cost comparisons needed for [three successive local changes](../FPP3/Pass/Triple.lean). Compact [sets of successful pairs](../FPP3/Slots/Chain.lean) keep these events measurable. A [covering argument](../FPP3/Slots/Reach.lean) finds enough marked steps at spatially separated centers.
3. **Keep a record of what survives.** [Allocate windows](../FPP3/Windows/Allocation.lean) with distinct places for controls and tests. The first marked control in a window records the past and a label. The [prefix comparison](../FPP3/Slots/Prefix.lean) recovers [earlier records](../FPP3/Slots/Earlier.lean). An [earlier change](../FPP3/Slots/Lift.lean) works for every eligible continuation with the same later record. This gives [transport through repeated changes](../FPP3/Slots/MovesWeight.lean).
4. **Bound the frequency of coincidences.** The [reference measure](../FPP3/Slots/CutReference.lean) bounds the mass needed to represent a record. The [sum of squared densities](../FPP3/Slots/CutBudget.lean) reduces to squared conditional probabilities. Each square measures the chance that two independent continuations of a common past both give the specified mark. A [score test](../FPP3/Slots/Test.lean) with weights determined by the past and a [prediction inequality](../FPP3/Prediction/Budget.lean) bound the sum by the second moment of a clipped passage time.
5. **Count the changes.** The [one-change bound](../FPP3/Slots/Capacity.lean) starts a [recursion on intervals](../FPP3/Relay/Tariff.lean). As in [Relays, §3](../../papers/relays-v1/relays.tex#L246-L409), two different tests on the right interval control how much mass can be passed to the left and how often the resulting outputs overlap. The [dyadic induction](../FPP3/Tariff/Induction.lean) yields the [count used below](../FPP3/Relay/Count.lean).

## The exponent calculation

Use integers $j,r$ and write $M=2^{\lfloor549j/25\rfloor}$, $A=2^j$ and $Q=2^r$. Since $M^b\le A$, the limiting law bounds the exponential moment scale over time $M$ by $2A$. The [choice of parameters](../FPP3/Scale/Parameters.lean) allows $j/r$ to be a sufficiently large fixed integer. The [regularity error](../FPP3/Slots/PortalProbability.lean) is small enough for all the local tests.

The [marked steps](../FPP3/Scale/Marked.lean) provide an input event of probability $u\ge Q^{-20}$. After $2^{j+r+2}$ changes, the optimum must lie below $-QA$, an event of probability $v\le 1/M$. [Discarding the largest reference masses](../FPP3/Scale/Finish.lean) leaves $N$ positions, reference mass at most $H$ per position and a sum of squares $B$ satisfying

$$
N\ge M/Q^{42},\qquad H\le Q^{50}MA,\qquad B\le Q^{200}A^2.
$$

The count, with constants $P,C$ independent of $j,r$, gives

$$
u\le Pv+C\,64^{30r}K^{j+r+2}\frac{\sqrt{HB}}{N}.
$$

The [integer tests](../FPP3/Tariff/Grid.lean) and [488 checked subdivisions](../FPP3/Tariff/Data.lean) allow the [factor](../FPP3/Tariff/Prices.lean) $K=10^9/1400500$ with $K^{50}<2^{474}$. The [integer verifier](../../checks/tariff.py) reads all prices, costs and subdivisions directly from the Lean source. The [earlier calculation](../../checks/reweight.py) remains available for the original 185 weights. The kernel checks the resulting inequalities directly.

The first term in the estimate of $u$ is less than $u/2$. Square the remaining inequality and use $M/A^3=2^{\lfloor474j/25\rfloor}$ to obtain

$$
2^{\lfloor474j/25\rfloor}\le 4C^2 Q^{734}K^{2(j+r+2)}.
$$

Rounding down loses at most a factor of two. Raising both sides to the twenty-fifth power leaves a geometric gain of $2^{474}/K^{50}>1$ for each increment of $j$. For $j/r$ large the [geometric comparison](../FPP3/Scale/Gap.lean) reverses the displayed inequality. This is the [numerical contradiction](../FPP3/Scale/Contradiction.lean). The [grid obstruction](../FPP3/Slots/Obstruction.lean) and [exclusion of the limiting law](../FPP3/Slots/Exclusion.lean) put all the estimates at the same scale.

## Scope

This proof uses a dyadic count and the original positive lower power. It proves the eventual lower bound with coefficient one. The [two-scale argument](Growth.md) also uses the finite duration of the largest test. The existence of a single fluctuation exponent remains open. The [example](../../checks/lean/UseLower22.lean) combines the two public theorems and specializes them to an explicit kernel and response.
