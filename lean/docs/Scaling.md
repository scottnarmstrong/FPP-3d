# Scaling limits at real times

[CommonLimits](../FPP3/Scaling/CommonLimits.lean) applies the [growth result](Growth.md) to the smooth isotropic Gaussian model. We divide the density by its time constant, so the passage time $T$ below has time constant one. Write $a(n)=\sqrt{\mathrm{Var}(T(0,ne))}$ and $m(n)=\mathbb E T(0,ne)-n$. At longitudinal scale $n$, put $w_n=\sqrt{na(n)}$. The random function is

$$
D^n_{u,v}(x,y)=
\frac{T((nu,w_n x),(nv,w_n y))-n(v-u)}{a(n)},
\qquad u<v,\quad x,y\in\mathbb R^2.
$$

The formula is implemented in [RealOrigin](../FPP3/Scaling/RealOrigin.lean). The [space of fields](../FPP3/Scaling/RealField.lean) has the topology of uniform convergence on compact subsets of this open domain. In particular, the times and spatial endpoints vary together. Each compact subset stays a positive distance from $u=v$.

## What converges

The [conclusion](../FPP3/Scaling/SpaceTimeLimits.lean) includes tightness of the family of laws over all sufficiently large **real** $n$. Every sequence tending to infinity has a subsequence along which the laws converge. For **every** such limit $D$ write $Z_t=D_{0,t}(0,0)$ and

$$
a_D(t)=\sqrt{\mathrm{Var}(Z_t)},\qquad
m_D(t)=\mathbb E Z_t,\qquad
q_D(t)=\inf\{r>0:\mathbb E\exp(|Z_t|/r)\le2\}.
$$

Along the same subsequence, for each real $t>0$,

$$
\frac{a(tn)}{a(n)}\longrightarrow a_D(t),
\qquad
\frac{m(tn)}{a(n)}\longrightarrow m_D(t).
$$

In particular $a_D(1)=1$. There are universal $c,c_0,c_1,\varepsilon>0$ such that at **all** $0<t\le s$,

$$
\begin{aligned}
0<a_D(t),\qquad
c_0 q_D(t)&\le a_D(t)\le\sqrt{2}\,q_D(t),\\
c_1 a_D(t)&\le\sqrt{2}\,m_D(t),\qquad c_0 m_D(t)\le 2a_D(t),\\
c(s/t)^{50/1099+\varepsilon}&\le a_D(s)/a_D(t)
                  \le c^{-1}(s/t)^{1/3-\varepsilon}.
\end{aligned}
$$

These are the scaling conclusions of [Pulses](../../papers/pulses-v1/pulses.tex#L131-L181), with the improved numerical lower power and the [uniform choice of constants](../../papers/pulses-v1/pulses.tex#L1087-L1092). The proof leaves uniqueness of the limiting law open.

## Why rational-time limits suffice

The first step is to make the earlier compactness argument apply at arbitrary scales. It previously used a record of the exponential moment radius. Its estimates only need an upper bound on that radius at shorter distances. The equality at the record was used separately to normalize a limit.

For any sequence $n\to\infty$ the [variance envelope](../FPP3/Scaling/VarianceEnvelope.lean) supplies the bound

$$
Q(t)\le K a(n)(t/n)^\rho,\qquad 1\le t\le n,
\qquad \rho=1/100,\quad K=(cc_0)^{-1}
$$

after dropping an initial segment. Here $Q$ is the finite-scale exponential radius with a floor of one. Use the lower growth estimate for large $t$. On a bounded range, $Q$ stays bounded and $a(n)/n^\rho$ tends to infinity. The Lean proof also extracts a subsequence $n_j$ on which $Ka(n_j)/n_j^\rho$ is at least a fixed positive multiple of $j+1$. This extra condition allows the estimates at rational times to be used in units of $Ka(n)$. The [change of units](../FPP3/Scaling/RealUnits.lean) adjusts the transverse coordinates at the same time as the costs, preserving the kinetic term.

The main issue is to vary the times continuously. Subtracting $n(v-u)$ makes a direct use of continuity at the original scale too expensive. Instead we bound the cost of access to a time grid from both sides.

1. For a mesh $h=2^{-k}$ in a bounded window, [approximate each endpoint](../FPP3/Scaling/DyadicSites.lean) by a grid point between $5h$ and $7h$ earlier and one between $5h$ and $7h$ later. The spatial error is at most $2h$. Consecutive approximations along a chain to the endpoint have a positive time gap of order $h$.
2. On each [short link](../FPP3/Scaling/SlowChord.lean) the deterministic cost above the longitudinal distance is of order $h$ in scaled units. The [upper tail](../FPP3/Scaling/GridError.lean) and ellipticity below unit physical distance bound the probability that the scaled cost exceeds a constant times $h^{\rho/2}$ by $C h^{12}$. There are at most $C_R h^{-6}$ pairs of sites on adjacent meshes. A [union bound](../FPP3/Scaling/GridUnion.lean) over pairs and finer meshes, followed by a [sum along the chain](../FPP3/Scaling/GridAccess.lean), controls access for every point in the window on the same event.
3. [Enclose any trip between two grid trips](../FPP3/Scaling/GridSandwich.lean). For an upper bound start the grid trip a little later and end it earlier. For a lower bound start earlier and end later. The triangle inequality in each case needs only the upper bound for the access costs.
4. The rational limiting field has a modulus of continuity on compact windows. At a **fixed** mesh, finitely many strict inequalities encode the required [grid control](../FPP3/Scaling/GridControl.lean). Weak convergence transfers this open event to sufficiently late members of the sequence. The two comparisons give [joint control on the full window](../FPP3/Scaling/WindowHigh.lean).

A [subsequence argument](../FPP3/Scaling/UniformWindow.lean) and the elementary estimates on bounded scales make the bounds uniform over a half-line. Applying [Arzelà–Ascoli on increasing windows](../FPP3/Scaling/WindowFamily.lean) yields [tightness](../FPP3/Scaling/AllScalesTight.lean).

## Identifying the statistics

[Restriction to rational times](../FPP3/Scaling/LimitRestriction.lean) identifies each weak limit there with a rescaled law from the rational compactness argument. For a fixed real duration the two-scale comparison gives a uniform exponential moment after rescaling. This proves [convergence of the first two moments](../FPP3/Scaling/WeakMoments.lean) and hence the [profile limits](../FPP3/Scaling/RealProfile.lean). The argument for the [exponential radius](../FPP3/Scaling/LimitRadius.lean) gives bounds directly, without assuming that exponential moments converge at their threshold. The [growth estimates](../FPP3/Scaling/AllTimeGrowth.lean) now pass to every pair of positive times.

The next guides describe [extremal growth and tests at one scale](Indices.md) and [geodesics and midpoint savings](Directed.md).
