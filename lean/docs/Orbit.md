# Tests for the fluctuation exponent

For the [isotropic continuum model](../README.md#model) put $m(n)=\mathbb E T(0,ne)$ and $a(n)=\sqrt{\mathrm{Var}(T(0,ne))}$. A promising observable uses just the mean times to two distances,

$$
b(n)=2m(n)-m(2n).
$$

Forcing a trip of length $2n$ to pass through its midpoint increases the expected time by $b(n)$. Every linear term in $m$ cancels. In particular we need no estimate of the time constant to define $b$.

The [comparison proof](../FPP3/Orbit/Comparison.lean) gives $b(n)\asymp a(n)$ for all sufficiently large real $n$. An upper bound follows from the mean correction estimate. A vanishing lower ratio would give a subsequential directed limit with zero expected saving, excluded by [strict positivity](../FPP3/Directed/MeanSaving.lean).

## Existence at a fixed origin of scales

For any real $\chi$, the [ordinary exponent test](../FPP3/Orbit/OrdinaryExponent.lean) proves

$$
\lim_{n\to\infty}\frac{\log a(n)}{\log n}=\chi
\quad\Longleftrightarrow\quad
\lim_{k\to\infty}\frac{1}{k}\sum_{j=0}^{k-1}
\log_2\frac{b(2^{j+1})}{b(2^j)}=\chi .
$$

Use zero for any initial summand with a nonpositive argument of either logarithm in the difference. The sum then telescopes up to an additive constant. The comparison at two distances controls the passage from dyadic to real distances. One direction on the right suffices for every direction on the left.

A [sufficient condition](../FPP3/Orbit/RatioExponent.lean) is convergence of $b(tn)/b(n)$ for one fixed $t>1$ as real $n$ tends to infinity. Its limit $R$ is positive and $\chi=\log R/\log t$. For $t=2$, the proposed value $7/29$ would require $R^{29}=128$. The [two examples](../../checks/lean/UseOrbit.lean) make the hypotheses explicit. Neither convergence nor the equation for $R$ is known.

## Uniformity over starting scales

Write $\ell,h$ for the [sharp lower and upper indices](Indices.md) of $a$. They control growth from every sufficiently large starting scale. Proving $\ell=h$ would imply an ordinary exponent. The converse need not hold for general growth functions.

Take a [subsequential field](Scaling.md) $D$ with mean $m_D(t)=\mathbb E D_{0,t}(0,0)$ and saving $B(t)=2m_D(t)-m_D(2t)$. The [sheet](../FPP3/Orbit/UnitSheet.lean) at duration $t$ is the random function

$$
K_t(x,y)=\frac{D_{0,t}(\sqrt{tB(t)}\,x,\sqrt{tB(t)}\,y)-D_{0,t}(0,0)}{B(t)} .
$$

The subtraction is sample by sample. The parabolic cost remains in $K_t$. Denote by $Q$ its law. We call such laws reachable, allowing every subsequential field of this model. Rescaling the field lets us take $t=1$.

Given independent $K_1',K_2'$ of law $Q$, let $L(x,y)=\inf_z(K_1'(x,z)+K_2'(z,y))$. Set

$$
G(Q)=-\mathbb E L(0,0),\qquad J(Q)=\mathrm{Law}(L-L(0,0)),\qquad r(Q)=G(J(Q)).
$$

Computing $r$ uses four independent copies of the original sheet. The [doubling rule](../FPP3/Orbit/UnitZoom.lean) gives

$$
G(Q)=1,\qquad r(Q)=B(2t)/B(t),\qquad
TQ=\mathrm{Law}\left(\frac{L(\sqrt{2r(Q)}\,\cdot,\sqrt{2r(Q)}\,\cdot)-L(0,0)}{r(Q)}\right).
$$

Here $TQ$ is the law at duration $2t$. The rule uses only $Q$. It preserves reachability and every reachable law [has a predecessor](../FPP3/Orbit/Ancestors.lean). These statements use the [composition and independence properties](Directed.md) and rescaling of limits along the original distances. Convergence of the whole family of fields would [imply self-similarity](../FPP3/Orbit/SelfSimilar.lean). The doubling rule holds without assuming that convergence.

## A comparison of two laws

Put $S_Q(j)=\sum_{i=0}^{j-1}\log_2 r(T^iQ)$. The [extremal laws](../FPP3/Orbit/SheetExtremes.lean) $Q_-,Q_+$ can be chosen once so that for every positive integer $j$,

$$
S_{Q_-}(j)\le j\ell \le jh\le S_{Q_+}(j).
$$

For each $\delta>0$ the [pair test](../FPP3/Orbit/PairCriterion.lean) proves

$$
h-\ell<\delta \quad\Longleftrightarrow\quad
\text{for each ordered pair } Q,R \text{ there exists }j\ge1
\text{ with } S_Q(j)-S_R(j)<j\delta.
$$

All laws here are reachable. The length $j$ can depend on the pair. One direction follows by bounding long intervals using the sharp indices. In the other direction the single pair $Q_+,Q_-$ would violate the test at every length if $h-\ell\ge\delta$. A comparison for every $\delta>0$ would force a common power even if the sheet laws themselves remained different.

## Corrections that telescope

If a bounded function $\phi$ on the reachable laws satisfies

$$
p\le \log_2 r(Q)+\phi(TQ)-\phi(Q)\le q,
$$

then $p\le\ell\le h\le q$. Conversely, strict bounds on the indices give a correction. For a common sufficiently large $k$, take $\phi(Q)=k^{-1}\sum_{i=0}^{k-1} S_Q(i)$. The corrected step equals $S_Q(k)/k$. This is the familiar use of a coboundary in [ergodic optimization](https://arxiv.org/abs/1712.02307). Here the [finite sum proof](../FPP3/Orbit/CommonWindow.lean) requires no invariant measure.

* The [numerical test](../FPP3/Orbit/AdjustedRatio.lean) would put both indices strictly between $0.240$ and $0.242$ if $1.1810\le r(Q)2^{\phi(TQ)-\phi(Q)}\le1.1826$ everywhere. These inequalities are open.
* For integers $p,q\ge0$, $s>0$, the [continuum theorem](../FPP3/Orbit/ContinuumTest.lean) characterizes $p/s<\ell\le h<q/s$. There must be a positive integer $k$ and bounded nonnegative integer labels $I$ such that, setting $i=I(Q)$ and $j=I(TQ)$, every step satisfies

$$
2^{pk+i+1}\le r(Q)^{sk}2^j,\qquad r(Q)^{sk}2^{j+1}\le 2^{qk+i}.
$$

Rounding a bounded correction gives the labels. Dividing each label by $sk$ gives a correction in the reverse direction, with a margin of $1/(sk)$. The label set is finite. Identifying which labels and transitions occur still requires estimates on all reachable laws.

## Two possible experiments with the inequalities

**Truncating the optimization.** For a field in the original limit units, the expected saving from freeing all interior joins over two unit slabs is $X=B(1)$ and over four it is $Y=2B(1)+B(2)$. Replace each supremum by a maximum over the beginning of a dense list of trial joins and clip the gain between zero and a finite ceiling. The [common grid argument](../FPP3/Orbit/GridBracket.lean) gives expected values $U,W$ within $\varepsilon$ from below, uniformly over limits of this fixed model. Thus for $l,u\ge0$,

$$
(2+l)(U+\varepsilon)\le W,\qquad W+\varepsilon\le (2+u)U
\quad\Longrightarrow\quad l\le r(Q)\le u .
$$

The proof provides neither a numerical grid size nor error bounds for estimating the expectations from samples.

**Testing consecutive ratios.** For $x=r(Q)$ and $y=r(TQ)$, the [turning test](../FPP3/Orbit/TurningTest.lean) equates a bound $l\le r\le u$ on all reachable laws with the two implications

$$
y<l\ \Longrightarrow\ x<y,\qquad y>u\ \Longrightarrow\ x>y .
$$

A minimum or maximum outside the interval would contradict the corresponding inequality applied to a predecessor. The range is [compact](../FPP3/Orbit/CompactRatios.lean). Testing $y$ takes eight original sheets. At $l=u=2^{7/29}$ the [conditional theorem](../FPP3/Orbit/EightSheets.lean) gives the proposed exponent. This test would force a constant ratio on every reachable law, a stronger requirement than the ordinary exponent criterion.

See the manuscripts [Sheets](../../papers/sheets-v1/sheets.pdf) and [Orbits](../../papers/orbits-v1/orbits.pdf) for related arguments. The Lean results concern the definitions linked above. They leave the exponent and universality across models open.
