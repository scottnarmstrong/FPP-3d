# What the growth indices measure

Let $a(n)$ be the square root of the passage-time variance and let $\mathcal L$ be the collection of [scaling limits](Scaling.md) for a fixed model in time-constant-one units. The [lower and upper indices](../FPP3/Indices/LogProfile.lean) describe the slowest and fastest sustained growth between large distances. They are

$$
\begin{aligned}
\kappa_-&=\sup\{b:\exists c>0,\ \exists M,\ \forall n\ge m\ge M,\
 a(n)\ge c(n/m)^b a(m)\},\\
\kappa_+&=\inf\{b:\exists C>0,\ \exists M,\ \forall n\ge m\ge M,\
 a(n)\le C(n/m)^b a(m)\}.
\end{aligned}
$$

The [growth bounds](Growth.md) give $50/1099+\varepsilon\le\kappa_-\le\kappa_+\le1/3-\varepsilon$. Equality of the two indices implies convergence of $\log a(n)/\log n$. In general, control of this quotient alone gives less information about ratios on shorter intervals.

## Two extremal laws

For either $\kappa\in\{\kappa_-,\kappa_+\}$ there exists a law $D\in\mathcal L$ such that

$$
\frac{\log a_D(t)}{\log t},\qquad
\frac{\log m_D(t)}{\log t},\qquad
\frac{\log q_D(t)}{\log t}
\quad\longrightarrow\quad\kappa
$$

both as $t\downarrow0$ and as $t\to\infty$. The same law works at both ends. See [the conclusion](../FPP3/Indices/SelectedLaws.lean) and [the six limits](../FPP3/Indices/FieldExponent.lean). The endpoints are the [minimum and maximum](../FPP3/Indices/LimitRange.lean) among the long-time fluctuation exponents of limit laws for which that exponent exists. Thus [agreement among those laws](../FPP3/Indices/Squeeze.lean) already forces equality of the indices and an exponent for the original metric.

This is the selection problem in [Pulses](../../papers/pulses-v1/pulses.tex#L169-L181). [Orbits](../../papers/orbits-v1/orbits.tex#L284-L305) uses invariant measures and ergodic averages. The Lean proof uses a finite covering argument on the logarithmic scale.

For the upper index take $G(x)=\log a(\exp x)$ and $F(x)=G(x)-\kappa_+x$. For the lower index negate $G$ and use the upper slope $-\kappa_-$. For every $\delta>0$ the centered function satisfies

$$
F(y)-F(x)\le\delta(y-x)+C_\delta
$$

for all sufficiently late $x\le y$. Sharpness gives [arbitrarily long intervals](../FPP3/Indices/CentralInterval.lean) $[u,v]$ arbitrarily far out with $F(v)-F(u)\ge-\delta(v-u)$.

Fix $\eta_i=2^{-i}$ and $\delta_i=\eta_i^2/48$. Take the first $k$ tolerances at once and an interval long enough that $C_i=C_{\delta_i}\le\delta_i(v-u)$ for each of them. We want a point $p$ well inside the interval such that for every $i<k$ and $y\in[u,v]$,

$$
|F(y)-F(p)|\le \eta_i(|y-p|+1)+C_i.
$$

Put $H(x)=F(x)-\delta_i x$. Increases of $H$ on any subinterval are at most $C_i$. A failure to the right forces a drop greater than $C_i+\eta_i(y-p+1)$. Consider candidate origins spaced one unit apart. Starting at the first bad origin, charge the interval up to its witness for all candidate origins it contains, then continue past it. The drop pays $\eta_i$ per candidate and covers a possible increase $C_i$ in the preceding gap. [Summing](../FPP3/Indices/CountDrops.lean) costs at most

$$
C_i+H(u)-H(v)\le3\delta_i(v-u).
$$

Reflection and a sign change treat the other direction. The [combined count](../FPP3/Indices/BadOrigin.lean) is at most $\eta_i(v-u)/8$. Summing in $i$ leaves at least [one good origin in the middle third](../FPP3/Indices/CommonOrigin.lean).

Take these origins with their margins tending to infinity. Along a convergent sequence of rescaled fields, pass the inequality to each fixed shift $\log t$. The [resulting bound](../FPP3/Indices/BothEnds.lean) on $|\log a_D(t)-\kappa\log t|$ has arbitrarily small slope in $|\log t|$. [Comparability](../FPP3/Indices/Comparable.lean) gives the other four limits.

## Strict tests at finite times

Use either $B_D(t)=a_D(t)$ or $B_D(t)=m_D(t)/m_D(1)$. The proof gives the same [tests for fluctuations](../FPP3/Indices/PowerTests.lean) and [for the mean correction](../FPP3/Indices/BiasRatios.lean).

$$
\begin{aligned}
b<\kappa_- &\iff \exists t>1,\ \forall D\in\mathcal L,\quad B_D(t)>t^b,\\
\kappa_+<b &\iff \exists t>1,\ \forall D\in\mathcal L,\quad B_D(t)<t^b.
\end{aligned}
$$

The time may be different in the two tests. For example, an upper bound with an intermediate exponent absorbs its multiplicative constant at a single sufficiently large $t$. For the converse one needs a sharp witness. A [second selection argument](../FPP3/Indices/ForwardCenters.lean) gives a law with $B_D(t)\ge t^{\kappa_+}$ for **all** $t\ge1$. To get this law, subtract a slope just below the upper index and choose an approximate minimum on an interval of large increase. The upper growth bound leaves a long interval to the right of that minimum. On passing to a limit [the additive error disappears](../FPP3/Indices/ProfileSupport.lean). The lower witness works with the inequality reversed. The witnesses for different tests can be different laws.

Two consequences are useful for identifying an exponent.

* A [single mean ratio](../FPP3/Indices/FixedRatio.lean) shared by every limit at one fixed $t>1$ would determine both indices.
* In the [dyadic tests](../FPP3/Indices/DyadicBias.lean), each law may have its own $t=2^j$ with $j\ge1$. The sharp witnesses still prove the converse. This gives a [criterion using midpoint savings](Directed.md).

Both are conditional tests. We have yet to show that they select a common exponent for this model.
