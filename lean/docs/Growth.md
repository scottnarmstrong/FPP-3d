# Comparing fluctuations at two distances

Write $a(t)=\sqrt{\mathrm{Var}(T(0,te))}$ for a unit vector $e$ in the smooth isotropic Gaussian model. [Isotropy](../FPP3/Slow/ContinuumSlow.lean) makes $a$ independent of $e$. The result compares any two sufficiently large **real** distances. There are $c,\varepsilon>0$ such that in every model there is an $M\ge1$ for which $n\ge m\ge M$ implies $a(m)>0$ and

$$
c\left(\frac nm\right)^{25/549+\varepsilon}
\le \frac{a(n)}{a(m)}
\le c^{-1}\left(\frac nm\right)^{1/3-\varepsilon}.
$$

The stronger theorem [`FPP3.sharper_growth`](../FPP3/Growth/CommonAxis.lean) applies the axis result twice. The [frozen result](../Frozen/FluctuationGrowth.lean) keeps its original $50/1099$ statement via the [weaker corollary](../Proofs/FluctuationGrowth.lean). The two directions can differ. The [example](../../checks/lean/UseSharper.lean) fixes one reference distance and absorbs both multiplicative constants to give absolute bounds with a common, smaller gain in the powers.

The [axis proof](../FPP3/Growth/CommonAxis.lean) chooses both constants before introducing the noise law, kernel or response. The distance $M$ can depend on all three. This distinction matters. Multiplying the density by a positive constant changes the size of every fluctuation and leaves the quotient unchanged.

[Relays](../../papers/relays-v1/relays.tex#L73-L91) gives the counting method for the lower bound. Its [numerical calculation](../../papers/relays-v1/relays.tex#L566-L580) gives $40000/879999$. The [488-row calculation](Sharper.md) uses different weights and gives $25/549$, which exceeds $1/22$ by $1/12078$. The strict improvement over $25/549$ comes from comparison on a bounded range of distances. The proof gives no useful numerical value for the further gain $\varepsilon$.

## Records of the moment radius

Normalize the time constant to one and use $T_t=T(0,te)$. In these units define

$$
Q(t)=\inf\{s\ge 1\mid \mathbb E\exp(|T_t-t|/s)\le 2\},
\qquad R_\theta(t)=Q(t)/t^\theta .
$$

The radius [controls fluctuations](../FPP3/Slow/AxisRadius.lean) by $a(t)\le\sqrt 2 Q(t)$. A $\theta$-record $u$ maximizes $R_\theta$ on $[1,u]$. An $\alpha$-record is also a $\rho$-record when $\rho\le\alpha$. The [absolute lower bound](Lower22.md) supplies $R_\rho(t)\to\infty$ for the fixed power $\rho=1/100$.

Around a sequence of $\rho$-records with heights tending to infinity, measure time in units of $u$ and passage error in units of $Q(u)$. A [subsequence](../FPP3/Slow/SlowLimit.lean) gives a law of a random field on rational time intervals. The record property controls the past, meaning durations at most one. For a chord from the origin to the origin in the transverse coordinates, write $Z(s)$ for the limiting error at duration $s$. Then $\mathbb E\exp(|Z(s)|/s^\rho)\le 2$ for $0<s\le1$, with equality at one. The [full list of properties](../FPP3/Slow/SlowLaw.lean) also includes composition, symmetries, independence and a comparison for two separated paths.

## Looking forward gives the lower power

Put $b=25/549$. The [count of path changes](Lower22.md#the-exponent-calculation) rules out a bound $\mathbb E\exp(|Z(s)|/(2s^b))\le 2$ at all durations $s\ge1$. The key point for growth is that the contradiction only uses a [fixed finite window](../FPP3/Slots/Exclusion.lean) $[1,T]$. The fast crossing height can be chosen in a common bounded interval. This bounds the number and width of all time blocks and the duration of every auxiliary test, uniformly over the limiting laws.

Consequently, from each sufficiently high $\rho$-record $u$ there is some $v\in[u,Tu]$ with $R_b(v)>2R_b(u)$. Otherwise a sequence of failures would [pass to a limit](../FPP3/Growth/RecordGain.lean) with the forbidden bound on that window.

Choose $\alpha>b$ so that $T^{\alpha-b}\le4/3$. It is the **increase** in the power that enters this condition. The gain for $R_\alpha$ is now greater than $3/2$. Maximize $R_\alpha$ on $[u,Tu]$. The maximizer lies after $u$ because of this gain. It also maximizes $R_\rho(t)=t^{\alpha-\rho}R_\alpha(t)$ up to that point on the same interval. Since $u$ was a $\rho$-record, this gives a new high $\rho$-record on the entire past. [Repeating the argument](../FPP3/Growth/IncreasePower.lean) gives a gain greater than $9/4$, hence greater than two, within a factor $D=T^2$ of the original distance.

This makes $R_\alpha$ unbounded. For large $n$, a maximizer $u$ of $R_\alpha$ on $[1,n]$ must satisfy $u\le n<Du$. Otherwise the next doubling would precede $n$. We need fluctuations of order $Q(u)$ at $n$ itself.

* For any fixed $H$, a [lower-tail bound](../FPP3/Growth/RecordTail.lean) gives a common positive probability $p$ of saving at least $H Q(u)$ on the first leg along a subsequence of high records.
* For $n-u\ge 1$, maximality gives $Q(n-u)\le D^\alpha Q(u)$. The [exponential moment bound](../FPP3/Slow/FillingMass.lean) gives probability at least $1/2$ of an excess at most $D^\alpha\log(4)Q(u)$ on the remaining leg. For a leg shorter than one, the model's density bound is absorbed by taking the record sufficiently high.
* Set $H=1+\max(1,D^\alpha\log 4)$. Positive association gives probability at least $p/2$ of saving $Q(u)$ over the full distance. Since $\mathbb E T_n\ge n$, this gives [variance at least](../FPP3/Slow/FillingCost.lean) $pQ(u)^2/2$.

Applying these facts to any sequence of failures proves the [uniform lower comparison](../FPP3/Growth/LowerComparison.lean) for all sufficiently large $n$,

$$
a(n)\ge c_0 n^\alpha\max_{1\le t\le n}R_\alpha(t),
\qquad c_0=\sqrt{p/2}\,D^{-\alpha}.
$$

At $t=m$ this proves the required lower bound. At $t=n$ it also gives $c_0 Q(n)\le a(n)$. This latter fact helps with the upper power.

## Looking back gives the upper power

There are $\beta<1/3$ and $L>1$, independent of the model, for which the estimate $\mathbb E\exp(|Z(s)|/s^\beta)\le2$ cannot hold throughout $[1/L,1]$. The [past window argument](../FPP3/Growth/PastWindow.lean) is a compactness proof. If the estimate could hold on ever larger windows for powers tending to $1/3$, a weak limit would satisfy it with power $1/3$ on $(0,1]$. The [critical cell estimate](../FPP3/Growth/CriticalCells.lean) would then give a law excluded by the [upper power proof](UpperGuide.md).

Here the weak limit is a limit of laws that are themselves obtained by taking limits at records. Several properties require care.

1. [Uniform exponential moments](../FPP3/Growth/OriginMoments.lean) on compact time intervals allow passage to limits of expectations. Continuity in the Laplace parameter recovers the endpoint when the powers vary.
2. Fill each pair of successive mesh nodes by [a minimizing path](../FPP3/Growth/MeshLift.lean). The action equals the mesh cost. A [uniform modulus of continuity](../FPP3/Growth/MeshTube.lean) on a set of high probability keeps the filled paths in separated tubes. The [path comparison](../FPP3/Growth/ComparisonClosure.lean) follows by testing open and closed mesh events, then passing from finite to countable families.
3. For independence, the [clipped minimum](../FPP3/Growth/TubeInfo.lean) over a mesh agrees with a spatially measurable function on a set of high probability. The resulting [local approximations](../FPP3/Growth/SpatialClosure.lean) preserve independence in separated regions. To obtain [mixing of all finite orders](../FPP3/Growth/Mixing.lean), approximate observations by functions of growing, disjoint balls. Stationarity controls the approximation errors even for moving centers.

Now let $u$ be a sufficiently high $\rho$-record. For any $n\ge u$, a maximizer of $R_\beta$ on $[u,n]$ is itself a $\rho$-record, since $\beta\ge3/10>\rho$. If it were at $v\ge Lu$, then $R_\beta(t)\le R_\beta(v)$ throughout $[v/L,v]$. A sequence of such records would [contradict](../FPP3/Growth/UpperPeak.lean) the past window estimate. Thus every such maximum occurs before $Lu$.

Choose a fixed rational $k>L$. The exponential moment at duration $k$ gives [a uniform bound](../FPP3/Growth/RecordJump.lean) $Q(ku)\le Z_0 Q(u)$ at high records. Indeed, at a sufficiently small fixed positive Laplace parameter the moment is strictly below two in every limiting law. A sequence of violations would give a limit with moment at least two at that parameter. The lower comparison at $ku$ now gives, for $u\le t\le Lu$,

$$
c_0 Q(t)\le c_0(ku/t)^\alpha Q(t)\le a(ku)
\le \sqrt2 Q(ku)\le \sqrt2 Z_0 Q(u).
$$

This controls the height of the maximum of $R_\beta$ after $u$.

For arbitrary large $m$, choose $u$ maximizing $R_\rho$ on $[1,m]$. The lower comparison and $R_\rho(m)\le R_\rho(u)$ give

$$
c_0(m/u)^\alpha Q(u)\le a(m)
\le \sqrt2 (m/u)^\rho Q(u).
$$

Since $\alpha>\rho$, the ratio $m/u$ is bounded independently of the model. The [bound from the record](../FPP3/Growth/UpperFromRecords.lean) therefore yields $a(n)\le C(n/m)^\beta a(m)$ for $n\ge m$. Finally choose $\varepsilon=\min(\alpha-b,1/3-\beta)$ and reduce the common multiplier $c$ if necessary. Undoing the normalization leaves the quotient unchanged.

## The error in the mean

The same argument also gives the [mean comparison in Pulses](../../papers/pulses-v1/pulses.tex#L131-L149). Here is a direct proof from the growth estimates. Continue to work with time constant one. For every sufficiently large $t$, put $X=T_t-t$, $m=\mathbb E X$ and $Q=Q(t)$. We have

$$
c_0 Q\le a(t)\le\sqrt2 Q,\qquad c_1 Q\le m\le 2Q
$$

for universal $c_0,c_1>0$. The upper bound on the mean follows by integrating $X/Q\le\exp(|X|/Q)$. Eventually $Q>1$ by the lower power, so the cutoff at one has no effect on the exponential norm.

For the other direction, compare one trip with a concatenation of $k$ translates. For $R\ge Q(kt)$, the triangle inequality and [positive association](../FPP3/Growth/TripLaplace.lean) give

$$
\left(\mathbb E\exp(-X/R)\right)^k
\le \mathbb E\exp((kt-T_{kt})/R)\le 2 .
$$

Indeed each exponential is a decreasing function of the density. The [layer cake formula](../FPP3/Growth/LayerProduct.lean) converts association of events to an inequality for their product. [Iteration and Bernoulli's inequality](../FPP3/Growth/RepeatedTrip.lean) give $\mathbb E\exp(-X/R)\le1+1/k$.

For $x\le 2R$, square the tangent bound $\exp(-x/(2R))\ge 1-x/(2R)$. For $x>2R$, use $x^2/4\le x^3/R$ and bound the cube using the exponential series. In both cases,

$$
R^2+x^2/4
\le R^2\exp(-x/R)+Rx+(6Q^3/R)\exp(|x|/Q).
$$

[Integrating](../FPP3/Growth/LaplaceRemainder.lean) yields

$$
a(t)^2/4\le R^2/k+Rm+12Q^3/R.
$$

By the upper growth bound and the comparison of $a$ with $Q$, we have $Q(kt)\le D k^{1/3}Q$ with $D\ge1$ independent of the metric. Choose $k=l^3$ and $R=DlQ$. The first and last terms on the right are bounded by $(D^2+12/D)Q^2/l$. A [single sufficiently large integer](../FPP3/Growth/BiasScale.lean) $l$ makes this at most $c_0^2 Q^2/8$. Thus $m\ge c_0^2 Q/(8Dl)$. The [formal comparison](../FPP3/Growth/MeanComparison.lean) uses just the one multiple $k$.

## What remains open

These estimates bound the lower and upper limits of $\log a(n)/\log n$. Whether those limits agree is open. The next steps are [joint compactness](Scaling.md), [tests for the two growth indices](Indices.md), and [paths and midpoint savings](Directed.md).
