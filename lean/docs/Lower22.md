# An explicit lower power for the continuum model

The goal is the eventual bound $n^{1/22}\le\sqrt{\mathrm{Var}(T(0,ne))}$, uniformly in unit vectors, under the assumptions of [the interval theorem](../Frozen/FluctuationInterval.lean). This is a separate lower estimate. The upper power retains its own positive slack.

## What has been checked

The [target](../Frozen/LowerOneTwentySecond.lean) is frozen with a provisional proof. Production modules have no access to the target or its designated provider. The following deductions compile independently.

* [Failure of the lower estimate](../FPP3/Slow/ContinuumSlow.lean), together with the existing positive power, produces a [slow law](../FPP3/Slow/SlowLaw.lean) at records of a small positive power. Its two moment estimates use different powers on the two sides of unit time. The [fast crossing estimate](../FPP3/Slow/SlowFastPower.lean) supplies a forcing event for such a law.
* [Finite paths](../FPP3/Slots/Track.lean) have a [measurable minimizing choice](../FPP3/Slots/WinnerMeas.lean). Two paths satisfying the local exchange inequalities [agree up to the marked step](../FPP3/Slots/Prefix.lean). A [maximal local saving](../FPP3/Slots/Gain.lean) preserves the chosen path.
* The deterministic [guard geometry](../FPP3/Portal/Exchange.lean) proves both price comparisons by exchanging paths at contacts. The [spatial grid](../FPP3/Marks/Grid.lean) has a bounded number of nearby centers and admits [uniform counting over possible itineraries](../FPP3/Marks/Frequent.lean).
* [Window allocation](../FPP3/Windows/Allocation.lean) chooses a fixed subset of slots for controls. The other slots serve as tests. The [first marked controls](../FPP3/Slots/Earlier.lean) give ordered records. A [change at a test](../FPP3/Slots/Lift.lean) can be carried across every continuation that retains a later record.
* [Records](../FPP3/Slots/CutList.lean) consist of ordered, marked observations in a product space. The [reference measure](../FPP3/Slots/CutReference.lean) controls their total mass. A [budget estimate](../FPP3/Slots/CutBudget.lean) reduces the cost of the observations to squared conditional probabilities. The [one-step requirements](../FPP3/Slots/Moves.lean) suffice for [transport across a sequence of changes](../FPP3/Slots/MovesWeight.lean).
* The [measured comparison](../FPP3/Relay/Tariff.lean) satisfies the [scalar recursion](../FPP3/Tariff/Rules.lean) in Section 4 of [Relays](../../papers/relays-v1/relays.tex). The [dyadic induction](../FPP3/Tariff/Induction.lean) and [full counting inequality](../FPP3/Relay/Count.lean) give constants independent of the number of records.
* A [prediction bound](../FPP3/Prediction/Budget.lean) controls the total squared conditional probabilities by the second moment of a scalar observation, assuming that each marker has an appropriate later test.
* [Scale selection](../FPP3/Scale/Parameters.lean) and the [numerical contradiction](../FPP3/Scale/Contradiction.lean) give explicit tolerances for the size of the reference measure, the budget and the fraction of marked steps.
* The [abstract contradiction for rows](../FPP3/Scale/Finish.lean) discards the positions of largest reference mass and applies the count to the rest.
* [A common finite grid](../FPP3/Track/SlotGrid.lean) captures the optimum with high probability. The [law of the restricted fields](../FPP3/Track/BlocksLaw.lean) allows the use of independent blocks.
* [Three successive local changes](../FPP3/Pass/Triple.lean) prepare a marked step. Compact [sets of successful pairs](../FPP3/Slots/Chain.lean) keep the marks measurable. The [covering argument](../FPP3/Slots/Reach.lean) gives enough marks in one separated class.
* The [cost of one change](../FPP3/Slots/Capacity.lean) and [predictable score test](../FPP3/Slots/Test.lean) supply the two estimates for the [marked row contradiction](../FPP3/Scale/Marked.lean). The [single-scale obstruction](../FPP3/Slots/Obstruction.lean) then [excludes the slow law](../FPP3/Slots/Exclusion.lean).

## Why the strict inequality matters

At distance of order $2^{22n}$ the proposed fluctuation scale is $2^n$. In the counting inequality, $2^d$ changes cost a factor $K^d$ with $K^2<2^{19}$. After squaring the inequality, the target comparison has a factor

$$
\left(\frac{K^2}{2^{19}}\right)^n .
$$

The proof takes an auxiliary index $r$ and chooses $n/r$ to be a sufficiently large fixed integer. This absorbs every required fixed power of $2^r$. The width of each block is polynomial in the crossing height, so the [regularity error](../FPP3/Slots/PortalProbability.lean) remains small enough after counting the possible locations.
