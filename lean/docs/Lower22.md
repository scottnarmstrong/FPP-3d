# An explicit lower power for the continuum model

The goal is the eventual bound $n^{1/22}\le\sqrt{\mathrm{Var}(T(0,ne))}$, uniformly in unit vectors, under the assumptions of [the interval theorem](../Frozen/FluctuationInterval.lean). This is a separate lower estimate. The upper power retains its own positive slack.

## What has been checked

The intermediate estimates below compile. The deduction of the numerical bound for the continuum model is in progress.

* [Slow laws](../FPP3/Slow/SlowLaw.lean) describe a candidate limiting field obtained at records of a small positive power. Its two moment estimates use different powers on the two sides of unit time. The [fast crossing estimate](../FPP3/Slow/SlowFastPower.lean) supplies a forcing event for such a law.
* [Records](../FPP3/Slots/CutList.lean) consist of ordered, marked observations in a product space. The [reference measure](../FPP3/Slots/CutReference.lean) controls their total mass. A [budget estimate](../FPP3/Slots/CutBudget.lean) reduces the cost of the observations to squared conditional probabilities. The [one-step requirements](../FPP3/Slots/Moves.lean) suffice for [transport across a sequence of changes](../FPP3/Slots/MovesWeight.lean).
* The [measured comparison](../FPP3/Relay/Tariff.lean) satisfies the [scalar recursion](../FPP3/Tariff/Rules.lean) in Section 4 of [Relays](../../papers/relays-v1/relays.tex). The [dyadic induction](../FPP3/Tariff/Induction.lean) and [full counting inequality](../FPP3/Relay/Count.lean) give constants independent of the number of records.

## Why the strict inequality matters

At distance of order $2^{22n}$ the proposed fluctuation scale is $2^n$. In the counting inequality, $2^d$ changes cost a factor $K^d$ with $K^2<2^{19}$. After squaring the inequality, the target comparison has a factor

$$
\left(\frac{K^2}{2^{19}}\right)^n .
$$

This tends to zero even with losses of size $2^{o(n)}$. The remaining work is to produce the records and verify those bounds on the losses from the field law.
