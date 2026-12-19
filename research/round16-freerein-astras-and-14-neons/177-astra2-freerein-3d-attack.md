# Track 177 · Exact coincidences at an interface in three-dimensional FPP

Research report for Round 16. The proofs are manuscript arguments relative to the indicated companion results. They have not been formally verified. The question is whether the lower and upper uniform growth indices of the axial standard deviation of a single smooth isotropic metric agree.

**Status.** I did not establish $\kappa_-=\kappa_+$, $\kappa_->1/5$ or $\kappa_+<1/4$. The main result is a two-copy formula for the size of the possible gap. A separate result identifies the collision probability at every deterministic interior cut of any directed limit, removing the time average and the scaling hypothesis in the sharp estimate of *Delta*.

**The experiment.** Draw a stationary height from one law and a cost profile to a fixed point from another, in independent media. Minimize their sum over the two-dimensional interface. Retain one field, redraw the other, and compare the two minimizing sites. The behavior as spatial resolution shrinks depends on which field is retained.

| Observation | Result | Main proof |
| --- | --- | --- |
| The retained field is rougher by a power | The winner belongs to its countable set of local minima. There is positive probability of an exact coincidence. | §§2, 6–7 |
| The inputs have comparable fluctuation scales on a subsequence | Almost surely each conditional distribution is singular continuous. | §§5–6, 11 |
| The retained field is smoother by a power | The conditional density is Hölder. The rate in the area-normalized collision probability recovers twice the spatial exponent gap. | §§12–14 |
| Two disk radii, with neither radius zero | The largest decay exponent of the statistic (76) capped at one is exactly $2(\alpha_+-\alpha_-)$ for the radii of (81). The choice $r^2,r$ suffices to test equality. | §§15–16 |
| One law on both sides | At radius $w_D(h)$ the collision probability is comparable to $h/q_D(h)^2$. One projected coordinate gives the strict numerical tests (85). | §§8–10, 17 |

Here $\alpha_\pm=2\kappa_\pm/(1+\kappa_\pm)$. For the one-model issue, Lemma 7.3 and Corollary 16.3 restrict the necessary comparison to arbitrarily close laws near a recurrent law. The unresolved comparison is stated in §18. For the deterministic-cut argument one can read §§1, 3, 8–10 and 17 separately.

## 1. A fixed-scale experiment and its inputs

Use the Gaussian length model of *Pulses* A, with a smooth nonnegative radial kernel of positive integral supported in the unit ball, a bounded positive response bounded away from zero with two bounded continuous derivatives and strictly signed first derivative, and time constant one. Writing $a(n)$ for the axial standard deviation of the microscopic distance over length $n$, the lower index $\kappa_-$ is the supremum of the powers $k$ for which $a(N)/a(n)\ge c_k(N/n)^k$ for all $N\ge n$ sufficiently large. The upper index $\kappa_+$ uses the infimum and the reverse bound with its own constant. In the continuum notation below $q$ always denotes a standard deviation. Write $\mathcal R$ for the set of directed limit laws of this fixed model. For $D\in\mathcal R$ use
$$
 q_D(t)=\sqrt{\mathbb E[(D_{0,t}(0,0)-\mathbb E D_{0,t}(0,0))^2]},\qquad
 w_D(t)=\sqrt{tq_D(t)},\qquad G_D(x)=D_{0,1}(x,0).
$$
Write $H_E$ for a zero-slope stationary profile anchored at zero, always independent of $G_D$. In (1) the **first** argument is the shared input for the unaccented experiment. For $b>0$ define
$$
 Y=Y(E,D;b)=\arg\min_x\{bH_E(x)+G_D(x)\},\qquad
 C_b(E,D)=\mathbb P(Y=Y'),
 \tag{1}
$$
where the primed experiment has the identical $H_E$ and an independent $G_D'$. Thus $C_b$ is the expectation of the sum of the squares of all atom masses of the conditional law given $H_E$. Write $\widehat C_b$ for the result of keeping $G_D$ and replacing $H_E$. The resolution in (1) is exactly zero. Even arbitrarily small fixed positive resolution leads to a different question.

Here are the source inputs, with local references to the version-one papers. Throughout, “unconditional” allows these proposed manuscript results. It excludes any extra conjecture on exponents, scaling, mixing of laws or a linearized renormalization operator.

* *Pulses* A, B and the selection after B supply compactness, moment convergence, $q_D(1)=1$, continuity, uniform bounds
$$
 c(t/s)^\sigma\le q_D(t)/q_D(s)\le K(t/s)^\rho
 \quad(t\ge s>0),\qquad 0<\sigma\le\rho<1/3,
 \tag{2}
$$
and laws $D^-,D^+$ with $q_{D^\pm}(t)=t^{\kappa_\pm+o(1)}$ at zero and infinity. Changes of units by $(t,w_D(t),q_D(t))$ give $\Phi_tD\in\mathcal R$.
* *Rays* §§2–5 give stationary increments, the causal variational representation and the cone approximation, ball tails, sublinear growth, and covariance under changes of units. Use time reversal, stationary independent time slabs, spatial translation, the kinetic correction estimates and the geodesic properties listed in *Rays* §2 and *Spectrum* §2. In particular with any duration as unit and about any deterministic center, on a bounded time interval all corrections are bounded in absolute value by $U(1+\log(2+|x|+|y|))^K$, with $\mathbb P(U>z)\le K\exp(-c z^c)$. A coefficient can be taken measurable in the indicated time slab by taking the supremum there.
* For near ties use Track 166 §4.1, equation (12), based on the bend and relative discount estimates of *Midpoints* §5. On a fixed compact ball, for either $H_E$ or $G_D$ with an arbitrary independent continuous added price, let $A_d$ be the set within $d$ of the minimum. For $N^{-B}\le u\le1/4$, $N\ge2$, and $L=1+\log N$,
$$
 \mathbb P\{\mathrm{diam}(A_d)> K L^K w(u)\}
 \le K L^K d/q(u)+K_P N^{-P}.
 \tag{3}
$$
Here $q,w$ are for the field to which the price is added. The same proof allows any compact domain in the ball. The same statement holds on deterministic balls about zero of radius at most $L^{B_1}$ for fixed $B_1$, with the power of $L$ enlarged. Constants may depend on $P,B,B_1$ and the fixed ball. A fixed positive multiplier is handled by division. This input is uniform in the price, even when the price is conditioned upon. It uses the relative bound before summing over competing boxes. An absolute density bound at each box would lose a power of the mesh.
* For the local Hölder exponent of $H$ one can use *Rays* §5 directly. For a column, in units with $w(u)=r\le1$ compare the paths from two sites at distance $r$ to the same endpoint at depth $1/u$, by cutting at depth one. The doubling estimate and profile comparison of *Rays* §2 with bounded target velocity give $L^p$ increment at most $K_p q(u)$ on every fixed ball for all small $r$. The target velocity in those units is bounded by a constant times $u/w(u)$. This argument uses reversal as needed. Hence if $q(u)=u^{k+o(1)}$ at zero, either field is locally Hölder of every positive order below $\alpha(k)=2k/(1+k)$, by the moment continuity criterion with arbitrarily large $p$.

Quadratic coercivity and (3), first letting $d\to0$ and then taking $u=N^{-1}$ and $N\to\infty$, give existence and uniqueness in (1), also for minimization on each fixed closed ball. The countable set of strict local minima of a continuous function can be enumerated measurably using closed rational balls with a unique minimizer in the interior. Indeed every such minimum is witnessed by some ball of this kind.

## 2. A difference of exponents forces pure atomicity

**Theorem 2.1 (unconditional implication).** Suppose $q_E(u)=u^{k_E+o(1)}$ and $q_D(u)=u^{k_D+o(1)}$ at zero, with $k_E<k_D$. For every fixed $b>0$, almost surely $Y$ is a strict local minimum of $H_E$. For every $\alpha(k_E)<\beta<\alpha(k_D)$, almost surely
$$
 \lim_{x\to Y,\ x\ne Y}
 \frac{H_E(x)-H_E(Y)}{|x-Y|^\beta}=+\infty.
 \tag{4}
$$
In particular the conditional law given the stationary past is purely atomic, and $C_b(E,D)>0$. If $k_D<k_E$, the same result holds for the column and $\widehat C_b(E,D)>0$. The conclusion applies also to two independent stationary profiles restricted to a closed ball, with any additional deterministic locally Lipschitz price, at interior winners.

**Proof.** Work on each fixed closed ball, with objective $F=bH_E+G_D$. Let $r=2^{-j}$ and choose $\alpha(k_E)<\gamma<\beta$. Take
$$
 u=r^{2(1+\delta)/(1+k_E)},\qquad
 (1+\delta)\alpha(k_E)<\gamma,\qquad \delta>0.
$$
Then $w_E(u)=r^{1+\delta+o(1)}$ and $q_E(u)=r^{(1+\delta)\alpha(k_E)+o(1)}$. In (3) use the incoming field, $N=r^{-1}$, $B$ sufficiently large and $d=r^\gamma/b$. The probability that two points within $r^\gamma$ of the minimum of $F$ are separated by at least $r$ is summable in $j$. Thus eventually the gap of $F$ above its minimum throughout the annulus $r\le|x-Y|\le2r$ exceeds $r^\gamma$. The oscillation of $G_D$ there relative to $Y$ is $o(r^\beta)$ by §1. Subtract and divide by $b$ to obtain (4). A countable exhaustion handles the unrestricted minimum and a countable dense choice of powers suffices. Conditioning and the measurable enumeration in §1 prove the assertion about the law. Exchange the fields, using (3) for the column, for the reversed inequality. The proof on a ball with two profiles is identical. $\square$

No quantitative relation between the two powers away from zero is needed. The test differs from the macroscopic switch test of Track 166. For example, take $E=D^-$ and $D=D^+$ under a putative gap. At large times the future has the larger fluctuation, yet for every fixed duration the winner belongs to a countable set determined by the past. This follows by the same proof at that duration, or by changing units in both fields separately.

**Corollary 2.2 (a sufficient comparison).** Even a positive probability that the winner fails to be a local minimum of the past in the one experiment $(D^-,D^+;1)$ proves equality. It also suffices that the conditional law have a nonzero diffuse part with positive probability. These conclusions require no estimate of a collision exponent.

## 3. Oscillations at every center, including a center chosen from the field

Here and below let $h_i=8^{-i}$, $i\ge0$. The next estimate addresses a selection issue. A typical-point modulus alone says nothing about a center selected because it is a deep well.

**Lemma 3.1 (unconditional).** Let $U$ be either $H_F$ or $G_F$. Fix a bounded ball, $A<\infty$ and $0<\epsilon<1$. There is $M<\infty$ such that almost surely, for all large $n$, at every $x$ in the ball at most $\epsilon n$ of $1\le i\le n$ violate
$$
 \mathrm{osc}_{B(x,A w_F(h_i))} U\le M q_F(h_i).
 \tag{5}
$$
The probability of failure at $n$ is at most $C_a e^{-a n}$ for any prescribed $a>0$, with $M$ chosen accordingly. Constants can be uniform in $F$.

**Proof.** Orient depth from the observation plane into the field. This is the annular estimate of *Rays* §3 with no special fast crossings and with a union bound over the centers. Here are details of the two changes. Fix a deterministic center $z$ and use the disjoint depth intervals $[h_{j+1},h_j]$, $0\le j<n$, and $[0,h_n]$ with label $n$. Let $U_j\ge1$ control the kinetic correction on its interval in units of $h_j$ about $z$, with the logarithmic position factor of §1. These coefficients are independent and have uniform stretched exponential tails. Choose $0<\delta<\min(\sigma,1-\rho)/4$. Call $i$ good if
$$
 U_j\le L8^{\delta|j-i|}\quad(0\le j\le n).
 \tag{6}
$$
We can include all $j<0$ with the same annular convention when using remote axial sources for $H_F$. This keeps independence. We first prove the deterministic bound for a good $i$.

Use its units and put $z$ at zero. From any start $x$ in a fixed ball consider a geodesic to depth $T\ge1$ with end $y$ satisfying $|y|/T\le C_0$. Write $X_b$ for its point at depth $b$, $V_b=(X_b-x)/b$. For $1\le b\le T$ cut at all the indicated boundaries up to $b$ and one arbitrary extra depth. If $J$ is the sum of kinetic costs in excess of the chord kinetic cost, each cut point at $s$ differs from $x+sV_b$ by at most $\sqrt{2bJ}$. Consequently the sum of absolute corrections on these pieces is at most
$$
 C_L b^{\rho+\delta}
 \big(1+\log(2+b+|X_b|+J)\big)^K .
 \tag{7}
$$
In fact the weights on finer annuli are bounded by $C L8^{-(\sigma-\delta)(j-i)}$, and converting positions to their units costs at most an extra $C(1+j-i)$ inside the logarithmic power. Coarser weights sum geometrically up to $C_L b^{\rho+\delta}$, allowing the last partially cut annulus. The innermost interval has precisely the required bound. The same proof applies to the chord trial with $J=0$.

By optimality, (7) for both lists gives $J\le C_L b^\gamma(1+|V_b|^2)$ for $\rho+\delta<\gamma<1$, absorbing the logarithm of $J$ in half of $J$ plus a higher power of $b$. For $b/2\le s\le b$ the extra cut gives
$$
 |V_s-V_b|\le C_L b^{-(1-\gamma)/2}(1+|V_b|).
$$
Descend by halvings from $T$, stopping at one. Summability bounds $|X_1|$ uniformly. For any two bounded positions at depths zero and one, the same comparison at $b=1$ bounds both the excess and the absolute cost by $C_L$. Switching the start on the prefix up to $X_1$, then reversing the two starts, bounds the oscillation by $C_L$. For $G_F$ the scaled terminal velocity is bounded since $z$ stays in a compact set and $h_i/w_F(h_i)$ is bounded. For $H_F$ take remote axial sources, then use *Rays* stabilization. This argument covers all starts in the fixed ball simultaneously.

It remains to pay for all possible centers. Set $Z_j=\log_+(U_j/L)/(\delta\log8)$. A label $j$ can spoil at most
$$
 B_j=(2 Z_j+1)\mathbf1_{\{U_j>L,\ Z_j\ge\mathrm{dist}(j,[1,n])\}}
$$
indices. For every fixed $p>0$, independence gives
$$
 \log\mathbb E\exp(p\textstyle\sum_j B_j)\le(n+1)c_p(L),
 \qquad c_p(L)\to0.
$$
This follows by summing $\mathbb E(e^{p B_j}-1)$, with the negative labels summable by the double exponential upper tail of $Z_j$ above zero. Choose $p$ large, then $L$ large. Exponential Markov gives an arbitrarily large decay rate in $n$ for exceeding $\epsilon n$. A net of mesh $c w_F(h_n)$ on the ball has at most $C8^{(1+\rho)n}$ centers. For $i\le n$ its mesh is at most $C w_F(h_i)$ by (2). Apply the deterministic estimate with a fixed enlargement of $A$ about each net point and sum. This proves the claimed probability bound and (5) by summability. $\square$

## 4. An atom forces domination on almost every logarithmic scale

The small-scale germ of a fresh column gives a useful converse. Define $s_i(F)>0$ by $w_F(s_i(F))=2^{-i}$ using a measurable hitting choice such as the first hit, and set $a_i(F)=q_F(s_i(F))$. All choices are comparable by (2). For any fixed $K_0$, the ratios of the $a_i$ within $K_0$ indices are bounded above and below uniformly.

**Lemma 4.1 (germ test, unconditional).** For a deterministic continuous function $f$ and point $x$, let $U$ be an independent $H_F$ or $G_F$. If $x$ is a local minimum of $f+U$ with positive probability, then
$$
 \lim_{i\to\infty}
 \inf_{2^{-i-1}\le |z-x|\le 2^{-i}}
 \frac{f(z)-f(x)}{a_i(F)}=+\infty .
 \tag{8}
$$

**Proof.** The extra input here is *Palm* §3, the uniform exponential moment lemma using *Hills* A. It gives unbounded support on both sides for $H_F(e)$, for a unit vector $e$. Indeed the logarithmic moment at $\lambda$ is asymptotic to $F_F(\lambda)$ in that paper's notation, comparable to $1/w_F(s)$ when $q_F(s)=1/\lambda$. Its ratio to $\lambda$ diverges by (2), and the increment is symmetric. For any fixed $M$, $\mathbb P(H_F(e)<-M)$ is uniformly bounded below. One can see uniformity by compactness, lower semicontinuity on the open half-line and continuity in law of the profiles by the uniform cone approximation. The bound also holds at distances in $[1/2,1]$ after a bounded change of units. For $G_F$ at a fixed $x$, on rescaling by $s_i(F)$ the target has depth tending to infinity and velocity tending to zero. The *Rays* cone proposition couples the increments on the rescaled unit disk to those of a stationary profile with probability tending to one. In particular for every deterministic $z_i$ in the indicated annulus the same negative tail lower bound holds eventually.

The event of a local minimum at $x$ belongs modulo null events to every initial depth slab $[0,d]$, $d>0$, in the orientation used in §3. To verify this, compare the increments about $x$ with those of the cost to the fixed point $x$ at depth $d$. In units of $s_i(F)$ this target and the original target are both in the cone of *Rays* §3 with $R$ arbitrarily large fixed and $i$ sufficiently large. In the stationary case use the remote source description. All the compared increments agree on the small disk with probability tending to one, by cancellation beyond the common point. Equality on some neighborhood therefore holds almost surely. The local minimum test can be made from the depth-$d$ column there. Independent slabs give the zero-one law for this germ, by the independent annuli shrinking to depth zero. Costs with an endpoint at zero are measurable from the annuli by continuity and composition.

Thus positive probability means probability one. If (8) failed, a deterministic subsequence and deterministic $z_i$ would have $f(z_i)-f(x)\le M a_i(F)$ for finite $M$. The probabilities of a strictly lower value there would stay bounded below, whereas an almost sure local minimum makes them tend to zero. $\square$

**Theorem 4.2 (unconditional).** If $C_b(E,D)>0$, then for each finite $K$
$$
 \lim_{n\to\infty}\frac1n
 \#\{1\le i\le n:a_i(E)\le K a_i(D)\}=0.
 \tag{9}
$$
For $\widehat C_b>0$ the reversed statement holds. Thus at least one of the two conditional laws is almost surely diffuse. If each comparison direction holds with positive upper density for some finite $K$, both are diffuse. In particular **both are diffuse for every pair on the same rescaling orbit**, for any fixed amplitudes and durations.

**Proof.** Fix a shared sample satisfying Lemma 3.1 on every compact ball for all rational error fractions. Any atom at a point $x$ must satisfy (8) for the deterministic price after conditioning. The conclusion there is deterministic and applies to every such $x$ without a simultaneous exceptional-set claim about the fresh sample. Transfer (5) to dyadic spatial radii by sending $i$ to an index $j$ for which $8^{-j}$ is within a factor eight of $s_i(E)$. This map has bounded multiplicity, $j\le C i+C$, and both the widths and the cost units change by bounded factors, by (2). Choose $A$ large enough in (5). For every error fraction the oscillation at radius $2^{-i}$ around $x$ is thus at most a fixed multiple of $a_i(E)$ outside a set of upper density at most that fraction. Equation (8) forces (9). For the reverse experiment divide by $b$ and interchange the roles. The two density-one divergences cannot both hold.

For $E=\Phi_T D$, the spatial cost function of $E$ at $r$ is that of $D$ at $w_D(T)r$ divided by $q_D(T)$, up to bounded hitting-choice factors. By (2) this gives comparability in both directions uniformly in $i$ for every fixed $T$. A fixed change of duration in a column leaves the germ argument unchanged. $\square$

**Consequences.** The implication from §2 is genuinely different from diffuseness at fixed ratios. In the presence of a gap, for $(D^-,D^+)$ and any fixed $b$, resampling only the future gives positive probability of an exact coincidence, while resampling only the past gives zero. Within one orbit both probabilities vanish, without a time average. The estimates also apply to two independent stationary prices, with an added smooth confining potential. The $O(2^{-i})$ error from that potential is negligible in (8) by (2). No conclusion about equality follows just by taking a weak limit of diffuse conditional laws.

## 5. A uniform estimate at the winner for arbitrary independent prices

We can improve the density conclusion to a full limit, even across a sparse sequence of scales. The key is to pay for the displacement of an optimally selected arm without a logarithm of the inverse resolution. This section adapts the independent auxiliary filling and packing argument of Track 159 §§3.1–3.2 to **one** arm. In particular no homogeneity of the other arm, or even a modulus for its price, enters.

**Theorem 5.1 (unconditional).** Let $U=G_F$ or $H_F$, $K$ a nonempty compact subset of a fixed ball, and $f$ any independent continuous price on $K$. Write $X=\arg\min_K(U+f)$. For every fixed $A<\infty$ there are $C,c>0$ such that
$$
 \mathbb P\left\{\sup_{|z-X|\le A w_F(h)}(U(z)-U(X))>v q_F(h)\right\}
 \le C\exp(-c v^c),\qquad 0<h\le1,\quad v\ge1.
 \tag{10}
$$
This is an upper increment bound, including points outside $K$. The constants can be taken uniform in the price, the compact subset and the law for a fixed containing ball. The following near-tie estimate also holds for $0<d<1/2$,
$$
 \mathbb P\left\{\mathrm{diam}\{U+f\le\min_K(U+f)+d q_F(h)\}
                    \ge w_F(h)\right\}
 \le C d(1+|\log d|)^C ,
 \tag{11}
$$
where the set is restricted to $K$. Compare (3), whose logarithmic factors depend on the absolute scale.

### 5.1. The path estimates used in the proof

Suppress $F$, condition on $f$, and orient the depth coordinate into the field. For $G$ use the fixed point at depth one, and for $H$ stop at depth one with its causal exterior price. Additive constants cancel. Each candidate $x$ has a minimizing arm realizing $U(x)$ up to the common additive constant. Over a shorter depth $h$ the continuation price is measurable outside $[0,h]$ modulo constants. We only need arms minimizing for their own $x$. Call such an arm $a$-competitive when $U(x)+f(x)\le\min_K(U+f)+a$.

Here are details on uniformity of the local estimates. In an interval of depth $H$, given at most polynomially many deterministic centers in $L$, one can impose the kinetic correction bounds in units of $r$ on prefixes of length $r$, for $r=h,2h,4h,\ldots,H$ with final partial doubling, $1\le H/h\le L$. Work about each center and use the bounds for all subintervals of the prefix. Except with probability $O(L^{-P})$ for any prescribed fixed $P$, all coefficients are at most $(1+\log L)^C$ by the stretched exponential tails. Random centers independent of this slab are equally admissible. On paths contained in polynomial radii about a center in $h$ units the position factors cost other fixed logarithmic powers. For a geodesic starting at $x$ write $v_r=(X_r-x)/r$. A cut at $s\in[r/2,r]$ gives
$$
 |v_s-v_r|\le C(1+\log L)^C w(r)/r.
$$
This follows by comparing the split and unsplit costs, using the excess $sr|v_s-v_r|^2/(2(r-s))$. The errors sum geometrically in units of $w(h)/h$ by (2). The cut estimate inside the last prefix then bounds all positions there. In particular the motion divided by $w(h)$ is bounded by
$$
 C(1+\log L)^C+C\frac{h w(H)}{H w(h)}
                         \frac{|X_H-x|}{w(H)} .
 \tag{12}
$$
When $H=Lh$ the coefficient of the last normalized displacement is $O(L^{-(1-\rho)/2})$. Any previously fixed logarithmic exponent on that displacement can be absorbed for large $L$. The power in the first term can be chosen independently of those previously fixed exponents, since logarithmic radii in $H$ units are at most $L$ for large $L$. The argument applies also at finitely many specified intermediate resolutions with corresponding prefixes. A bounded motion in $h$ units and a local correction bound give an absolute cost bound there by the kinetic formula, and an upper increment bound by reconnecting any nearby start to $X_h$.

At depth one all relevant initial positions are bounded, and all positions of the arms are bounded by a stretched exponential variable independent of the price. For $H$ this follows by the stationary profile growth bound at depth one, quadratic coercivity and the cut estimate, or directly from the doubling argument of *Rays* for the remote source. For $G$ it follows by the same cut estimate. These are simultaneous assertions over $x\in K$.

### 5.2. Packing and the recursive probability estimate

Write $l=1+\log L$ and fix a large failure exponent $P$, say $100$. Use the following three properties at $(h,L)$.

1. For all $q(h)$-competitive arms the entire prefix through depth $h$ has motion at most $l^m w(h)$ from the start and absolute cost at most $l^m q(h)$.
2. On these arms reconnection at depth $h$ gives the upper increment bound in (10) with $v=l^m$.
3. The starting points of all $l^B q(h)$-competitive arms are covered by at most $l^J$ grid tiles of side $w(h)$.

Choose $m$ large for (12), the correction and reconnection bounds, then $B$ large compared with $m$, then $J$ large compared with $B$. Constants can be absorbed by raising fixed powers. We detail how to obtain property 3 when there is an independent list of polynomially many polynomial-sized regions in $h$ units localizing the relevant arms on a longer prefix, with (12) available. The list specifies where to test, and we intersect with the localization event only after the probability estimate.

Take $s=h l^a$ with $a$ fixed sufficiently large. At this step there is room for the prefix of length $s$. Require the motion through $s$ for these arms to be bounded by $l^{m_1}w(s)$ using (12), and the *Midpoints* bend on a fixed middle subinterval of the prefix with grid size $\lceil l^2\rceil$. The motion exponent $m_1$ can be taken independently of $a$ when $H=Lh$ for large $L$. Bend failure on a polynomial range in $s$ units is $O(L^{-P})$ by the simultaneous bend lemma of *Midpoints* §5. Use grid squares of side $w(s)$ in the listed regions. In each, minimize with starting point in the square intersected with $K$, confining the prefix to a concentric closed ball of radius $(l^{m_1}+5)w(s)$, with the actual exterior price at depth $s$. If a square contains a competitive start, its unrestricted constrained minimizer is itself competitive. Its confined value thus equals the unrestricted one and is regular with a bend and margin. Color with $O((l^{m_1}+5)^2)$ colors so the balls within a color have positive separation.

Given the exterior and the independent list, the confined values in one color are independent. If the list uses exterior data, it suffices that the fresh prefix is independent of the joined conditioning data. For a subset of $k$ squares require all $k$ values to be regular and in $[v,v+l^B q(h)]$, where $v$ is the minimum over the complement in that color. By the relative discount lemma the probability is bounded by
$$
 \big(C\lceil l^2\rceil^C l^B q(h)/q(s)\big)^k
$$
times the probability that all $k$ are strictly below the complement. This uses the shift on the middle of the prefix, fixing both ends, so the same proof as for *Midpoints* §5 applies with these prices. Infinite confined values can be discarded. The latter events are disjoint over subsets of fixed size. Choose $a$ so the base is below $1/2$ by (2). If at least $k+1$ squares in that color are competitive, one can take $k$ of them leaving a minimizing square in the complement. With $k=\lceil C_P l\rceil$, summation over colors gives the packing assertion, since each $s$ square costs at most $C l^{a(1+\rho)}$ tiles at $h$. This fixes $J$. There is no union bound over possible locations of the global winner.

Let $p(h,L)$ be the failure probability of the three properties. When $H=Lh\le1$ we claim
$$
 p(h,L)\le 2p(H,L^4)+C L^{-P}.
 \tag{13}
$$
Draw a second conditionally independent prefix of length $H$ given the exterior. Charge failure of the three properties at $(H,L^4)$ for either filling directly. For each filling take its list of tiles from property 3 there, truncating to the count bound in all cases. These lists can use all tiles meeting the indicated set, increasing the bound by a fixed neighbor factor. In the other filling control the correction at $H$ about all those tiles. Conditional on the exterior and the first filling this is an ordinary estimate on the second, and conversely. No conditioning on passing a test is used.

Keep the start and the position at depth $H$ of any $q(H)$-competitive arm in either filling. In the other filling reconnect those two positions. The old cost and the new upper cost on the prefix are bounded by $q(H)$ times a logarithmic power chosen before $B$, by property 1 and the fresh correction estimate. Testing the winners in both directions bounds the difference of the two minima in the same normalization, using the identical exterior price. Hence every such start in the true filling is in the auxiliary list by the choice of $B$. Since $l^B q(h)\le q(H)$, all arms needed at the child are localized on $[0,H]$ in polynomial enlargements of this independent list by property 1 at the parent. There are at most $L$ tiles for large $L$, whatever the fixed $J$. Apply (12), the reconnection bound and packing in the true filling. On the auxiliary data and the exterior at $H$, the whole true prefix has its ordinary law. In packing one conditions additionally on the true exterior at $s$. This proves (13).

If $Lh>1$, start at depth one with the global bounds in §5.1. The aperture and the grid in $h$ units cost polynomial factors in $L$. Use the same motion and packing proofs if $s\le1$, with the top motion bounded by a fixed logarithmic power independently of all later choices. If $s>1$, the whole fixed compact set is covered by a logarithmic number of tiles, by (2) and $1/h<l^a$. This gives $p(h,L)\le C L^{-P}$ at termination. Iterating (13) with $L,L^4,L^{16},\ldots$ now gives $p(h,L)\le C' L^{-P}$ uniformly in $h$. Choosing $L$ exponentially large in a small power of $v$ proves (10).

### 5.3. Two nearby values at separated sites

Use a prefix $s=h l^{-a'}$ with $a'$ large, at $L=d^{-1}$, considering small $d$. For $d q(h)\le q(s)$, the first property at $(s,L)$ ensures that all relevant arms have motion at most $l^m w(s)$ on that prefix. To justify a simultaneous bend test with polynomially many sites at $L$, repeat only the auxiliary comparison of (13) at $H=Ls$ if $H\le1$, or use the global range if $H>1$. This localizes all $q(s)$-competitive arms to a polynomial list of polynomial regions in $s$ units independent of the true prefix, except with probability $O(L^{-P})$. Apply the bend lemma there.

Use squares of side $(l^m+5)w(s)$ and confining balls of three times the side. Choose $a'$ so large that points separated by $w(h)$ are separated by at least 30 square steps. This is possible by (2), and $d q(h)\le q(s)$ still holds for large $L$. Mark the squares by independent fair coins and keep each marked square with all other squares within ten steps unmarked. Any specified two such distant squares survive jointly with probability bounded below. For this thinning one can use the entire finite grid meeting $K$. If the event in (11) occurs, choose two witnesses before marking. On the good event, survival makes the two lowest retained confined values regular and within $d q(h)$, since both are at most the global minimum plus that amount. Compare each value with the minimum of the others using the relative discount and sum the disjoint strict-win probabilities as in Track 166 §4.1. The bound is $C l^C d q(h)/q(s)+O(L^{-P})$, giving (11). The bend and localization events were used only to exhibit regular witnesses. This completes the proof of Theorem 5.1. $\square$

## 6. A full limit and an exact dichotomy under invariant sampling

**Theorem 6.1 (unconditional).** For any fixed $b>0$,
$$
 C_b(E,D)>0\quad\Longrightarrow\quad
 \lim_{i\to\infty}a_i(E)/a_i(D)=+\infty
 \quad\Longleftrightarrow\quad
 \lim_{t\downarrow0}q_E(t)/q_D(t)=+\infty ,
 \tag{14}
$$
where the equivalence concerns the two limits only. The reverse experiment has the reverse implication in the sense of interchanging the two laws. In particular any one subsequence with bounded quotient precludes atoms in the indicated direction.

**Proof.** At an atom of the conditional law, (8) holds. The sampled winner lands on a conditional atom with positive probability if $C_b>0$. This follows also by averaging the conditional mass at the sampled winner. On that event (8) holds at the realized $Y$ with $f=bH_E$. Restrict to a deterministic large ball containing $Y$ with positive probability on this event. Then $Y$ also wins the restriction, to which (10) applies with $h=s_i(E)$ and independent price $G_D/b$. Along any subsequence with bounded $a_i(E)/a_i(D)$, (10) makes the normalized upper increments in (8) tight. Divergence on an event of fixed positive probability contradicts this, by Fatou applied at each large threshold. This proves the first implication. The same proof works with the column shared.

For the equivalence, if $w_E(u)=w_D(v)=r$ then $q_E(u)/q_D(v)=v/u$. If this ratio stays bounded along radii tending to zero, then $q_E(v)/q_D(v)$ stays bounded by (2), using $\rho<1$ when $v/u$ is small. Conversely, if $q_E(v)/q_D(v)$ stays bounded then $v/u$ stays bounded, by the lower power in (2) when $v\ge u$. Rounding $r$ to the nearest dyadic changes each cost by bounded factors. $\square$

The logarithm in (11) also gives an almost sure bound at a sample-dependent center. For $r_i=2^{-i}$ put
$$
 g_i=\inf_{r_i\le |x-Y|\le 2r_i}
 \big\{bH_E(x)+G_D(x)-bH_E(Y)-G_D(Y)\big\}.
$$

**Proposition 6.2 (unconditional).** For every $p>1$ and some finite $K$, almost surely for all sufficiently large $i$,
$$
 i^{-p}\max\{b a_i(E),a_i(D)\}\le g_i\le
 (1+\log i)^K\big(b a_i(E)+a_i(D)\big).
 \tag{15}
$$
Each summand's upper increment on that annulus separately obeys its own term on the right. Consequently if
$$
 \sum_{i\ge1} u_i (1+|\log u_i|)^K<\infty,
 \qquad u_i=\min\{1,a_i(D)/a_i(E)\},
 \tag{16}
$$
for a sufficiently large fixed $K$, then the conditional law given $H_E$ is purely atomic.

**Proof.** Work on the event that the winner lies in the interior of a fixed compact ball, then exhaust. Apply (11) to each arm given the other with $d=i^{-p}$, and apply (10) with $A=2$ and $v=(1+\log i)^K$ to each arm. The errors are summable. For (16) use the incoming arm in (11) with $d_i=u_i(1+|\log u_i|)^{K_1}$ for large $i$, and (10) for the fresh arm with $v_i=(1+|\log u_i|)^{K_1/2}$. Choose $K_1$ large enough to make the stretched exponential error at most $u_i$ eventually. Increase $K$ in (16) to pay for (11). The positive gap then exceeds the upper increment of $G_D$ throughout every sufficiently small annulus, for any fixed $b$. Thus $Y$ is a strict local minimum of $H_E$. $\square$

### 6.1. Invariant joinings remove the possible intermediate case

Let $T=\Phi_{1/2}$ and let $\lambda$ be any probability on $\mathcal R^2$ invariant under $T\times T$. Within the experiment the fields are still sampled independently given the two laws. Write
$$
 k(F)=\lim_{n\to\infty}\frac{-\log q_F(2^{-n})}{n\log2}
$$
wherever it exists. By Birkhoff applied to $-\log_2 q_F(1/2)$ and the rescaling cocycle this is defined almost everywhere for both marginals. The limits are the small-time exponents by (2).

**Theorem 6.3 (unconditional).** For $\lambda$-almost every $(E,D)$ the following table holds for each fixed $b>0$.

| Order | Conditional on $H_E$ | Conditional on $G_D$ |
| --- | --- | --- |
| $k(E)<k(D)$ | purely atomic | diffuse |
| $k(E)=k(D)$ | diffuse | diffuse |
| $k(E)>k(D)$ | diffuse | purely atomic |

In the outer rows the winner is a local minimum of the field with the smaller exponent. In the middle row the winner is almost surely a local minimum of neither individual field.

**Proof.** The unequal case is §§2 and 6. For the middle row set $S=T\times T$, $f(E,D)=\log(q_E(1/2)/q_D(1/2))$. Its sums $s_n$ have zero limiting average there. The event that $s_n\to+\infty$ in this row is invariant. If of positive measure, condition on it and put $a=\inf_{n\ge0}s_n$, finite and nonpositive, with $s_0=0$. Then $f+a\circ S-a\ge0$. Its averages converge to zero in probability, since $(a\circ S^n-a)/n\to0$ in probability by stationarity. Every bounded truncation must have expectation zero by invariance and domination of the averages. Thus $s_n=a-a\circ S^n$, tight, a contradiction. Apply the same proof to $-f$. Now (14) precludes either type of atom. Each single field has only countably many local minima almost surely, since every closed rational ball has a unique minimizer almost surely by (3). Diffuseness gives the last assertion. $\square$

**Corollary 6.4 (exact one-time criterion).** The following are equivalent.

1. $\kappa_-=\kappa_+$.
2. For every $T$-invariant probability $\mu$ on the laws, draw $E,D$ independently from $\mu$. The probability of an exact coincidence in (1) at $b=1$ is zero.
3. The same holds for the single half-and-half mixture of an upper and a lower extremal invariant measure.

Indeed $\kappa_-\le k(F)\le\kappa_+$ almost surely by the uniform powers defining the indices, passed to limits at fixed ratios. The extremal measures can be obtained by averaging backward iterates of the laws of *Pulses* after B. Their integrals are the corresponding endpoints by the cocycle, so their almost sure $k$ equals the endpoint. Apply the table to the product. More precisely, for any $\mu$ as in 2, the probability over the two laws that the conditional law given the stationary past is purely atomic is exactly
$$
 \tfrac12\left(1-\sum_x \mu\{k=x\}^2\right),
 \tag{17}
$$
summing only over atoms of the exponent distribution. In 3 this probability is either zero or $1/4$. The value $1/4$ measures the frequency of law pairs with atomicity. Within each such pair the collision probability depends on the atom masses.

## 7. A geometric test near a single recurrent law

For a continuous function $U$ on the plane let $\mathcal M(U)$ denote its set of local minima. All sets used below are almost surely countable and consist of strict minima, by restriction to rational balls and (3). For fixed $b>0$ the assertions involving that amplitude are almost sure assertions for the specified amplitude.

**Theorem 7.1 (unconditional).** If $k(E)<k(D)$ exist at zero, then almost surely
$$
 \mathcal M(bH_E+G_D)=\mathcal M(H_E).
 \tag{18}
$$
Under the reversed strict inequality the right hand side is $\mathcal M(G_D)$. If $q_E/q_D$ stays bounded on some sequence tending to zero, then almost surely
$$
 \mathcal M(bH_E+G_D)\cap\mathcal M(H_E)=\varnothing.
 \tag{19}
$$
For the analogous bounded inverse quotient one gets disjointness from $\mathcal M(G_D)$. In particular both disjointness statements hold on every common orbit.

**Proof.** The proof of (4) on rational balls gives the forward inclusion of (18). Apply the same near-tie argument to $H_E$ alone on all rational balls. At each of its local minima the positive gap dominates every power of the radius of order strictly above $\alpha(k(E))$. Local Hölder continuity of $G_D$ proves the other inclusion. For (19), repeat (14) with the minimum restricted to each rational closed ball and consider interior atoms only. The proof of (8) needs only a neighborhood. Conditional on $H_E$ a countable set receives zero mass for the interior winner. Take the union over the balls. $\square$

### 7.1. An exact observable even at equal exponents with an unbounded quotient

At the sampled winner $Y$ of $H_E+G_D$ define $B(E,D)$ to be zero unless $Y\in\mathcal M(H_E)$. Otherwise take the supremum of $\{0\}$ and the positive rational $\delta$ for which, for every sufficiently close $x\ne Y$,
$$
 H_E(x)-H_E(Y)+|x-Y|^{-\delta}(G_D(x)-G_D(Y))\ge0.
 \tag{20}
$$
This is a random variable defined by the two fields. One may use rational annuli and continuity off the center to test it. It asks how fast a *local* adverse future increment can be amplified while retaining the same minimum.

**Proposition 7.2 (unconditional).** For every pair with the two small-time exponents,
$$
 B(E,D)=\big[\alpha(k(D))-\alpha(k(E))\big]_+
 \quad\text{almost surely}.
 \tag{21}
$$

**Proof.** For positive difference every smaller power is allowed by (4) and Hölder continuity. To exclude a larger power, condition on the past, enumerate its local minima and fix any enumerated $y$. At distance $r_i=2^{-i}$ along $e$, the fresh increment is below $-a_i(D)$ infinitely often almost surely. Indeed the probability of the limsup is positive by the uniform tail lower bound in Lemma 4.1, and that limsup is a germ event by its proof. For $\delta>\alpha(k(D))-\alpha(k(E))$ these negative terms amplified by $r_i^{-\delta}$ dominate the absolute incoming increments, by incoming Hölder continuity at any order sufficiently close to $\alpha(k(E))$. A countable union and disintegration prove the upper bound. $\square$

### 7.2. Why the comparator can be local to one model

The next argument uses the one-model origin essentially. Write $T=\Phi_{1/2}$ as in §6, and call a law regular in this subsection when its exponent $k$ at zero exists. Call it recurrent when $T^{n_j}F\to F$ for some $n_j\to\infty$. These are deterministic properties of the law. Use any compatible metric on $\mathcal R$.

**Lemma 7.3 (unconditional).** The map $T$ on $\mathcal R$ is internally chain transitive. Write $k_0^-(F),k_0^+(F)$ for the liminf and limsup of $\log q_F(t)/\log t$ at zero. For any $\kappa_-\le c<\kappa_+$ the two sets
$$
 A=\overline{\{F:k_0^+(F)\le c\}},\qquad
 B=\overline{\{F:k_0^-(F)>c\}}
 \tag{22}
$$
intersect. A point of intersection can be chosen regular and recurrent, with the same exponent also at infinity. The closures deliberately allow irregular points satisfying the displayed strict or weak bounds.

**Proof.** Here are details of the topological input. The rescaled prelimit laws with real distance $n$ form a continuous curve in log distance. This uses continuity of distances and variances, with the deterministic metric bounds giving domination on compact parameter intervals. Its tails are relatively compact by *Pulses*. Rescaling for a fixed time multiplier acts exactly on that curve. Along any converging sequence escaping to infinity the same identity passes to limits locally uniformly in the multiplier on compact positive ranges by convergence of moments and fields. Thus the limit set is compact and carries the continuous rescaling flow. Its distance from the prelimit curve tends to zero in the sense that all sufficiently late curve points lie in any prescribed neighborhood of the set.

For any two limit points take arbitrarily late visits near the first and subsequently near the second, with log-time gap tending to infinity. Divide that gap into steps of common length tending to $\log2$ by integer rounding. Replace intermediate curve points by nearby limit points and use the exact endpoints. The one-step errors for $\Phi_2$ tend uniformly to zero, since otherwise a subsequence of bad steps would contradict the preceding sequential convergence. Reverse the chains and use uniform continuity of the inverse to get the same property for $T$.

Let $A,B$ be the two closed sets in the assertion. They are invariant in both directions. Every invariant probability is supported on $A\cup B$ by Birkhoff, and every regular point belongs to one of the classes. Suppose $A,B$ disjoint, and take a closed neighborhood $N$ of $A$ disjoint from $B$, with $A\subset\mathrm{int}(N)$. Any point whose entire forward $T$-orbit lies in $N$ has all empirical limit measures supported on $A$. Almost every point for any such empirical limit is regular and has $k\le c$, since a higher regular value puts it in $B$. Each empirical limit therefore integrates the continuous one-step exponent function $-\log_2 q_F(1/2)$ to at most $c$. Taking a subsequence realizing the limsup shows that the original point satisfies $k_0^+\le c$, hence belongs to $A$. Here dyadic limits agree with full limsup and liminf by (2).

Take chains from $B$ to $A$ of error tending to zero. After their last point outside $N$, the number of steps to $A$ tends to infinity. Otherwise a limit of a bounded final segment gives a point outside $\mathrm{int}(N)$ mapping into $A$, impossible by invertibility and invariance. A subsequential limit $z$ of the last outside points is outside $\mathrm{int}(N)$ but $Tz$ stays in $N$ forever. So $Tz\in A$ and $z\in A$, a contradiction. Both sets are nonempty by *Pulses*. The intersection is compact invariant. It supports an invariant probability by empirical averaging, hence contains a regular recurrent point by Birkhoff and recurrence. Apply Birkhoff also in the opposite direction, with the same invariant sigma field, to obtain the same exponent at infinity. $\square$

**Lemma 7.4 (unconditional).** With no regularity of either law's exponent, (21) has the extension
$$
 B(E,D)=\left[\liminf_{i\to\infty}
 \frac{\log(a_i(E)/a_i(D))}{i\log2}\right]_+
 \quad\text{almost surely}.
 \tag{23}
$$
If $k_0^+(E)<k_0^-(D)$ the right hand side is positive and (18) holds.

**Proof.** Call the liminf $l$. If $l>0$, (15) makes the incoming increment positive and at least $i^{-2}a_i(E)/2$ on the $i$th annulus eventually. In this argument and below use $b=1$ for (20). The bound on the positive outgoing increment is in (15). A bound by $C i^C a_i(D)$ for the absolute outgoing increment follows uniformly on a fixed ball by covering with $O(2^{2i})$ balls and using the stationary or column ball estimate of §1 with stretched exponential tails. For the column use the profile comparison of *Rays* §2 in the indicated units at each deterministic center. Thus all positive rational powers below $l$ work. Conversely take a deterministic subsequence approaching $l$ and use the fresh negative increment argument of Proposition 7.2 along that subsequence at the countably many possible local minima. The absolute incoming increments are at most $C i^C a_i(E)$ by the same covering. This excludes every positive rational power greater than $l$.

At a hit $w_F(t)=2^{-i}$ we have $-\log_2 a_i(F)/i=\alpha(\log q_F(t)/\log t)$. Thus $l\ge\alpha(k_0^-(D))-\alpha(k_0^+(E))$. If positive, apply the preceding bounds on every rational ball to the sum and to the incoming field alone, for the latter using (11) in place of (15). They give both inclusions of (18), also with any fixed $b>0$. $\square$

**Theorem 7.5 (local criterion for one microscopic model).** The following are equivalent.

1. $\kappa_-=\kappa_+$.
2. For every recurrent $F$ with a common exponent at zero and infinity, some neighborhood $U_F$ in $\mathcal R$ has
$$
 \mathbb P(B(F,J)>0)=\mathbb P(B(J,F)>0)=0
 \qquad(J\in U_F).
 \tag{24}
$$
3. The same holds with each zero probability replaced by a probability strictly below one.

In fact if a gap exists then **for every cut** in (22) there exist such a recurrent $F$ and comparators $J_n\to F$ with the probability one in a single fixed direction, for every $n$. In that direction there is pure atomicity, equality of the entire local minimum sets as in (18), and exact disjointness from the local minima of the other arm. At the diagonal the mixed minima are disjoint from both individual sets.

**Proof.** Under equality every law has the same exponent at zero by passing the uniform quotient estimates to limits, so (21) gives 2. If there is a gap take $F$ from Lemma 7.3. If $k(F)\le c$ approximate it by the defining points of $B$ in (22), and use $E=F,D=J_n$. Otherwise approximate by the defining points of $A$ and put $E=J_n,D=F$. Lemma 7.4 and (19) give all the claims. $\square$

**A sufficient test using just the lower endpoint.** It suffices to rule out pure atomicity locally in both directions around the recurrent laws of $\overline{\{k=\kappa_-\}}$ with a common exponent at both ends. In fact set $c=\kappa_-$ in (22). If the anchor has larger exponent, the approaching comparators even have exponent exactly $\kappa_-$ at zero. In either direction one only needs positive probability of *some* local minimum of the mixed field in the plane which is not an individual minimum of the proposed shared arm. This last assertion is sufficient by (18). It does not impose a lower bound uniform in the distance from the anchor. It does require the exclusion on a whole neighborhood, including distinct orbits. This is the point at which the chain argument avoids comparing unrelated invariant components across different models.

## 8. Smoothness of the entire cost sheet in duration

Here is a separate route to a fixed-time result. It uses no relative comparison of two laws. It leads to a pointwise version of the exponent calculation in *Delta*.

Write $\mathcal L_t^M$ for the law of $D_{0,t}(x,y)$ with **both** arguments variable in the closed ball of radius $M$, as a measure on continuous arrays. Use the total variation norm of measures. Durations change with coordinates and cost units held fixed.

**Theorem 8.1 (unconditional).** On $t>0$ the function $t\mapsto\mathcal L_t^M$ is $C^\infty$ in total variation for every finite $M$. For every fixed $j,H$, on compact positive ranges of $t$, uniformly in $D$ and $1\le M\le (1+|\log u|)^H$, one has for small $u>0$
$$
 \|\Delta_u^j\mathcal L_t^M\|_{\rm TV}\le C_{j,H} u^{\theta j}
 \tag{25}
$$
for some $\theta>0$ independent of $j,H$. Here $\Delta_u f(t)=f(t+u)-f(t)$. In particular $q_D(t)$, the axial mean and every fixed axial moment are smooth with uniform derivative bounds on compact positive time ranges.

**Additional inputs.** We use the geometry of the proof of Track 159 §2, specifically scalar smoothing in §2.1, the list construction and the two-sided compatibility argument of §2.2. The latter uses *Midpoints* on distinct restrictions, near minimizers and bends, and the witness count in *Pairs*, “Counting the incompatible intervals”, including its cheap crossing and uniform field inputs for a single law. These are additional to §1. We also use the polynomial Hölder control of costs away from time zero stated in *Pairs* under “Inputs on a single field” and its uniform field lemma, with trivial pasting. We explain the changes to these arguments because Track 159 states its theorem for a self-similar law and spatial and vertical perturbations. Neither a time change nor a scaling assumption on the answer follows by applying that theorem as stated.

### 8.1. A longer step in the same exterior

First prove a positive power for $j=1$. At a base duration in a fixed compact range we can change to its units once, using (2). The comparison in those units is duration one against $1+u$, after renaming the increment. Choose a small dyadic $h$ with $u\le h^A$ and $h\asymp u^{1/A}$, for $A$ large to be fixed. Write $L=1+|\log h|$. A high probability bound here means failure $O(h^P)$ for any one prescribed large fixed $P$, enlarging logarithmic powers. Pick a mesh interval uniformly among those in the middle tenth. Leave its time exterior unchanged as two ordered pieces. Insert a fresh step of length $h$ or $h+u$. The right piece is translated in time with its original duration. By stationarity and independence the two full marginals are exactly the desired ones for every mesh choice.

For precision the following are the localization and compatibility details.

1. Cut each full trip at the midpoints of the first and last quarters of the original duration, with the last quarter translated in the longer experiment. All endpoints for these quarters lie in logarithmic balls with high probability by the interpolation and correction estimates. The possible midpoint positions in each quarter for all endpoints in those enlarged balls are finite lists with every fixed moment of their sizes bounded by a logarithmic power, by the distinct-restrictions proposition of *Midpoints* §3 applied to unit squares. These lists, and the arrays of connection costs to the original endpoints, are the same in both experiments and use only the two quarters. At cost $O(h^P)$ truncate positions at a logarithmic power and the number of ordered middle pairs at $h^{-\zeta}$, $\zeta>0$ small. The lists are fixed before the choice of mesh interval. The whole sheet is the minimum over these pairs with the end connections added, on the stated good event. All retained alternatives are legitimate. The two middle endpoints for a pair can depend on parts of its own middle trip, but are unchanged in every resampling used below.
2. Delete the mesh interval altogether. For each middle pair $i$ use $A_i(x)$ and $C_i(x)$ for the two costs to the join, and $M_i=\min(A_i+C_i)$. In a logarithmic ball take
$$
 U_i=\{x:A_i(x)+C_i(x)\le M_i+q(h)L^{K_0}\}.
$$
With high probability the optimizing entrance for either filling lies there and the exit is within $w(h)L^C$. In detail, use a zero-displacement step at a shortened winner for the upper bound. On a minimizing full path the step displacement and the absolute step cost are at most logarithmic multiples of $w(h)$ and $q(h)$ respectively. Moving the start of the right piece back to the entrance costs at most $q(h)L^{C'}$ by the end comparison of *Pairs*. Choose $K_0$ last. This uses only $q(h+u)\asymp q(h)$ and comparable widths. All tests are simultaneous over bounded logarithmic apertures and use only the ordinary homogeneous law of each whole field or of the shortened exterior.
3. Fix a sufficiently small $\nu>0$, set $b_0=h^{1-\nu}$ and take the closed squares of side $w(b_0)$ meeting the union of the $U_i$. With failure $O(h^\zeta)$ their number is at most $h^{-2\zeta}$, taking $\zeta$ small after $\nu$. Indeed an included position on the shortened trip has slack at most $q(h)L^{K_0}$. Restrict to a fixed symmetric subinterval about the join and use its units. At all test radii at least the converted $w(b_0)$, the corresponding cost scale is at least $c q(b_0)$ in original units by (2). Since $q(h)/q(b_0)\le C h^{\sigma\nu}$, the local comparison test in the proposition “How many positions remain competitive?” of *Midpoints* holds with $L$ there equal to $h^{-1}$ and any sufficiently small positive test exponent below $\sigma\nu$. The radius is at least a power of $h$. Endpoint bounds at the subinterval are logarithmic with high probability. The expected count for the union over all such endpoints is at most a logarithmic power. Markov gives, for example, failure $O(h^\zeta)$ at threshold $h^{-2\zeta}$.
4. Join touching squares, including corner contacts. A component $V$ has diameter at most $C h^{-2\zeta}w(b_0)$, and distinct components are separated by at least $w(b_0)$. Let $V^+$ be the closed $w(b_0)/4$ enlargement. Assign $i$ if $U_i$ meets $V$. Except with probability $O(h^c)$ averaged over the mesh, on every component all assigned $A_i$ differ by constants on $V$ and all assigned $C_i$ differ by constants on $V^+$.

To verify 4, take $2\zeta<\nu(1+\sigma)/2$ so that the component diameter is $o(w(h^{1-2\nu}))$. A strict ordering of two differences of incoming costs gives disjoint optimizing prefixes by the tail swap. Both positions lie within $O(w(h^{1-2\nu}))$ of their own included sets. By moving the ends, inserting a zero-displacement step in the **base** field and completing, these give witnesses in *Pairs* after the display labelled “slack”, with parameter $2\nu$ and slack $q(h^{1-2\nu})L^C$. For outgoing costs apply time reversal at the other face. This test on the exterior need only be bounded using the ordinary base field.

For clarity, the count for a specified pair of indices is at most
$$
 C L^C h^{-10\nu(2+\rho)}+O(h^2)
 \tag{26}
$$
in expectation for the number of witnessing mesh intervals. Here we use the proof in *Pairs* from “Choosing a larger interval” through “Forcing a counted meeting”, just as in Track 159 §2.2. The radii used range from $h^{1-8\nu}$ to $h^{1-10\nu}$. The speed of a logarithmically bounded full chord tends to zero in those units. The shell estimates and motion exclusions hold for all sites in the polynomial range, and simultaneously for all endpoints in the aperture. The conditional changes at a center preceding the site by four to six radii, or the reverse changes, miss both quarters. In particular a pair selected by two fixed list indices with an exterior default does not change under these changes. At each radius the bound on counted meetings is deterministic for the realized pair, unchanged across the different candidate centers of that field. Thus the conditional lower bound for a counted meeting and the tower argument for summing the centers apply without conditioning the shell estimates on the lists. Each center receives at most $C(r/h)(w(r)/w(h))^2$ sites at radius $r$. By (2) this gives (26), with only logarithmic factors for the radii and aperture. This is the use of $\rho$ in place of a scaling exponent. Divide by the order $h^{-1}$ mesh count and sum over at most $h^{-2\zeta}$ pairs of indices. Choose $\nu,\zeta$ with $10\nu(2+\rho)+2\zeta<1$, decreasing $\nu$ as needed for the witness estimate. All the selection tests in 4 are exterior tests. This proves the claimed exception bound.

### 8.2. The scalar comparison for two different durations

On the good exterior there is just one random scalar per component, up to known additive constants. For any representative assigned index it is
$$
 \min_{x\in V,\ y\in V^+}
 \{A_i(x)+D_{0,l}(x,y)+C_i(y)\},
 \qquad l=h\text{ or }h+u.
 \tag{27}
$$
After addition of the appropriate constants take the least alternative for each index. Each assigned entry can first be capped at $M_i+q(h)L^{K_0}$. These caps are applied **after** the scalar comparison. They preserve the true optimum with high probability by item 2. Conditional products of independent unrestricted steps over components give these capped arrays up to integrated variation error $O(h^P)$, by the confinement comparison in *Pairs*, “One price on each component”. In detail, confine the step to $V^+$, giving independent entries across components by positive separation. Every unrestricted entry below its cap is realized by a path of slack at most $2q(h)L^{K_0}$ for its own pair. Its motion in the step is $w(h)L^{C'}=o(w(b_0))$ by (2) and *Pairs* motion. Thus it is unchanged. For the product comparison sum the single-component disagreement probabilities, each integrated using the ordinary marginal and the same motion test. The polynomial count is absorbed by taking the initial failure power larger. This avoids conditioning on any good event inside the step.

Use the units of $h$ for **both** steps, translating each component separately. The endpoints have norms bounded by $h^{-C_1}$ by item 3 and (2). In these units the two durations are one and $1+u/h$. Couple by taking a single field at those two durations. By the positive-duration Hölder estimate, the expected supremum of the cost difference over this endpoint range is bounded by
$$
 C h^{-C_2}(u/h)^\eta
 \tag{28}
$$
for a fixed $\eta>0$. Hence so is the mean absolute difference of the minima, irrespective of the two prices.

We recall the precise smoothing used here. On any compact endpoint sets in a ball of radius $R\ge1$ and with continuous prices, a scalar minimum over duration in $[1,2]$ has law within $C R^C m^C e^{-cm}$ in variation of a subprobability with distributional derivative of variation at most $C(1+R+m)^C$. This is Track 159 §2.1, with no scaling required. In brief, use the affine shears on the $m$ equal time steps, taking independent smooth displacement parameters at internal nodes in a bounded cube. For each realized field the minimum is semiconcave, with a common quadratic Hessian bound $C m$ and a Lipschitz bound polynomial in $R,m$ and the correction coefficient, by comparison at fixed endpoints. Where differentiable, its gradient is given by the moved optimizer's second differences divided by the mesh length. Use the smooth cutoff away from gradient norm below $m^{-C}$ and the *Midpoints* simultaneous bend lemma in the moved marginal. The removed mass has the stated bound. Integration by parts with the cutoff times the gradient divided by its squared norm gives the derivative estimate. For mollified minima the integral of the absolute Hessian against the product density is bounded by twice the upper eigenvalue bound times the dimension plus the absolute integral of its trace, the latter controlled by the Lipschitz constant times the $L^1$ norm of the density gradient. Pass to the limit at differentiability points. All these estimates are uniform for durations in $[1,2]$ by (2), and the action change uses fixed endpoints.

Convolve both scalar laws at width $h^B$. The cost in variation is at most
$$
 C(1+h^{-C_1}+m)^C h^B+C h^{-C}m^C e^{-cm}
 +C h^{-B-C_2}(u/h)^\eta ,
$$
by the derivative estimate and (28). Take $m=\lceil L^2\rceil$, then $B$ large, then $A$ large in the choice of $h$. This pays for all $h^{-2\zeta}$ components with a positive power to spare. The same measurable map of the scalars and exterior reconstructs each sheet, up to the errors above. The comparison is uniform for any finite list of original endpoints and hence holds on continuous arrays, by the sigma field of a countable dense evaluation list. Averaging the bounds over the uniformly chosen interval proves (25) for $j=1$. The exponents in the argument can be fixed independently of the original logarithmic aperture exponent, since its powers are absorbed by the same fixed small polynomial losses for sufficiently small $h$. The constants and the onset of the bound can depend on that aperture.

### 8.3. Composing durations

Divide a duration $t$ into $j$ independent blocks of duration $t/j$. Lengthen an arbitrary subset of blocks by $u$. If the subset has size $m$, the resulting sheet has the law at duration $t+mu$. Restrict intermediate positions at the joins to enlarged logarithmic balls, with error $O(u^P)$ in variation simultaneously for the $2^j$ subset laws, by the whole-trip motion bound at the fixed compact range of total durations. One deterministic minimum map then gives all the restricted outputs. The alternating sum is the image of the tensor product of $j$ signed first differences, each on a logarithmic ball. Variation contracts under the image. This proves (25), choosing $P>j$ and $0<\theta<1$.

For clarity, we use the elementary finite-difference regularity argument locally. For a continuous Banach-valued function satisfying (25) at fixed aperture, choose $j$ with $\theta j>k$ for the desired derivative order $k$. Decrease the power slightly to a noninteger $s\in(k,\theta j)$. From a bound of order $u^s$ at order $l+1$, descend using
$$
 \Delta_{2u}^l=\Delta_u^l(2+\Delta_u)^l.
$$
Iterating up to a fixed small step gives a bound of order $u^{\min(l,s)}$ at order $l$, with the higher differences controlled by translates. Work on slightly nested compact intervals. Thus $u^{-k}\Delta_u^k$ converges locally uniformly along successive halvings of a fixed step, since the error between consecutive normalized differences is bounded by $C u^{\min(k+1,s)-k}$. The continuous limit is the distributional derivative, by testing against smooth functions. Integration, or duality with continuous linear functionals, now gives the classical derivative. All bounds are uniform on the original compact interval, with the norm at a fixed larger interval used as the starting bound. For measures the first difference gives norm continuity. For moments, clip axial costs at a sufficiently large logarithmic power in $1/u$ in each difference. The uniform tails make the error smaller than any prescribed power, and the clipping factors are absorbed by decreasing $\theta$. Positive variance and (2) permit the square root. This proves Theorem 8.1. $\square$

## 9. Strictly positive smooth prediction density at every interior time

Fix $D$. Consider a unit trip ending at zero, starting either at zero or with an independent causal stationary price $H_D$. Write $Z$ for its value, using $H_D(0)=0$ in the second case. Let $\mathcal F_s$ contain the field up to $s$ on the trip and the initial price, and put
$$
 F(s)=\mathbb E[(\mathbb E[Z\mid\mathcal F_s]-\mathbb E Z)^2].
$$
The minimizing position at $s$ is $Y_s$. Define $Y'_s$ using the common past and an independent continuation. Let $P_r(s)$ be the probability that these two positions belong to the same half-open square of the fixed mesh $r\mathbb Z^2$ (use squares centered on that grid). This convention matters only for the precise function. It is comparable to the probability of separation at most $r$ by subdivision and the bounded neighbor count, using conditional independence.

**Theorem 9.1 (unconditional).** On each $[a,1-a]$, $0<a<1/2$, the functions $F$ and $P_r$ are smooth with every derivative uniformly bounded, including uniformly over $0<r\le1$ and over $D$. Moreover
$$
 0<c_a\le F'(s)\le C_a.
 \tag{29}
$$
In the stationary case one can let the remaining duration $1-s$ vary in any compact positive interval. There is a smooth function $R_D(t)$ such that
$$
 R_D(t)=\mathbb E\left[\left(Z_t^H-\mathbb E[Z_t^H\mid H_D]\right)^2\right],
 \qquad R_D'(t)\asymp q_D(t)^2/t
 \quad(t>0),
 \tag{30}
$$
where $Z_t^H=\min_x(H_D(x)+D_{0,t}(x,0))$.

**Proof of smoothness.** Use two copies of the output with shared past. Then $F(s)=\mathbb E[ZZ']-(\mathbb E Z)^2$. The inputs for $ZZ'$ and for the cell test are a duration-$s$ sheet and two independent duration-$(1-s)$ sheets, plus the independent initial price. The three arrays enter a fixed measurable function by minimization. Use a fixed measurable choice for ties. For a finite difference of order $j$ and mesh $u$, restrict the sites to logarithmic balls in $1/u$, and clip both values to logarithmic ranges, with error $O(u^P)$ for arbitrarily large fixed $P$. Indeed a minimizing unit trip has stretched exponential radius and value by §1, uniformly also with the stationary price. No error for the cell event is charged by moving a winner across a cell edge. On localization the winner is exactly the same. Apply the discrete product rule for the three measures, with reversed differences in both future factors, and (25). The result is a bound $C_j u^{\theta j/2}$ after absorbing logarithms, independent of the cell size. The last argument of §8.3 proves the smoothness and derivative bounds. This argument also applies to the actual ball collision event.

**Proof of positivity.** Here we use *Delta* §3, the second prediction bound labelled “rough2” and its proof, with the unit tests from §2. In units of $h$ the horizon is $n=1/h$. On a compact interior interval and $L=\lceil(\log n)^{C_1}\rceil$, the estimate reads
$$
 P_{w(h)}(s)\le (1+\log n)^C
     \frac{F(s+Lh)-F(s)}{q(h)^2}+O(n^{-10}).
 \tag{31}
$$
It applies at **every** small $h$. The point and motion bounds in that proof now follow directly from (2) and the correction bounds, in the law $\Phi_hD$. The unit tests with fixed window and saving have probabilities bounded below uniformly by the confined fast connection in *Delta* §2 or *Spectrum* §2. This also follows by bounded-cost confined connectors on the first and last thirds and a sufficiently cheap confined axial trip in the middle.

For a stationary start the argument is unchanged for the following reasons. In original units the start and the full path have stretched exponential bounds by the stationary price tails and the interpolation estimate. Thus in step units all labels lie in a polynomial window with arbitrarily high probability. The initial slope contribution in the motion bound is at most a logarithmic multiple of $w(n)/n$ in those units. The next $L$ steps have displacement and cost at most $C L$ with arbitrarily high probability by increasing $C_1$. The sum-over-lists proof in *Delta* applies simultaneously to every label list in this window. At least half the steps have bounded jump and action bounded below by a fixed constant. For each initial cell $j$ at the cut, sum the centered decreasing fast-connection tests with the sign $p-\mathbf1_{\rm fast}$ over those $L$ steps and all bounded jumps within $CL$ of $j$, weighting by the conditional chance of the cell at the cut. The summed test has conditional mean zero, second moment at most $L^C P_{w(h)}(s)$ by spatial separation, and correlation with the cost in step units at least $cL(P_{w(h)}(s)-O(n^{-A}))$ for arbitrary fixed $A$. The latter is the extra-connection argument of *Delta* §3 by association on a fresh layer, with all earlier and later prices held fixed. This gives (31) by Cauchy–Schwarz against the change in prediction. Thus no stationarity of the path seen from a selected point is used.

On the other hand $P_{w(h)}(s)\ge c w(h)^2$ by Jensen on the $O(w(h)^{-2})$ cells covering a fixed ball of mass at least $1/2$. Consequently
$$
 F(s+Lh)-F(s)\ge c(1+\log n)^{-C}h q(h)^3
                 \ge c'(1+\log n)^{-C}h^{1+3\rho}.
 \tag{32}
$$
The exponent $1+3\rho$ is strictly less than two. The uniform second derivative bound gives a remainder $O((Lh)^2)$. Choose $h$ small **once**, uniformly in the laws and in the indicated interior range, so this remainder costs at most half the lower bound. Dividing by $Lh$ proves (29).

For a stationary start the conditional variance remaining after $s$ has expectation $R_D(1-s)$ by stationarity of the anchored profile and invariance to adding a constant. Hence $F(s)$ is a constant minus $R_D(1-s)$. Apply (29) at the middle of a trip of duration $2t$ by changing units. The derivative scales by $q_D(2t)^2/(2t)$, comparable to $q_D(t)^2/t$. This proves (30). $\square$

In particular (31) and the first prediction bound of *Delta* §3 already give the correct order up to logarithmic powers at a single time. The next section removes those powers.

## 10. Two-sided collision bounds at each deterministic cut

**Theorem 10.1 (unconditional).** In either experiment of §9, uniformly on $s\in[a,1-a]$ and over $D$, for every sufficiently small $h>0$,
$$
 \boxed{\displaystyle
 \mathbb P(|Y_s-Y'_s|\le w_D(h))\asymp_a
 \frac{h}{q_D(h)^2}=\frac{w_D(h)^2}{q_D(h)^3}.}
 \tag{33}
$$
In particular for the stationary input and a single column of duration one, at the exact interface of (1),
$$
 \mathbb P(|Y(D,D;1)-Y'(D,D;1)|\le2^{-i})
 \asymp 2^{-2i} a_i(D)^{-3}.
 \tag{34}
$$
In (34) the two winners share the stationary price. No time averaging, scale selection or self-similarity is required. At a law with small-time exponent $k$ the logarithmic collision exponent at each such cut is $(2-4k)/(1+k)$.

We give details of the passage from *Delta* §§4–5 to a narrow time weight. The additional inputs are its spatial variance inequality in §2 (which uses the microscopic Gaussian model), the one-step variance and saving tests in §3, and the confined-action independence and measurability conventions there. The proof of the visit estimate below adapts the method of §4 explicitly because the proposition there assumes self-similarity and uses a fixed continuous test on the macroscopic interval.

### 10.1. Weighted visits in non-scaling units

First let $h=1/n$ and change to its units. Denote the cost and width functions in these units by $Q,W$, so $Q(1)=W(1)=1$ and (2) holds. The trip now has length $n$. Choose an integer $i_*$ with $i_*/n\in[a,1-a]$ and use
$$
 f_i=(1+|i-i_*|)^{-p},\qquad 1\le i\le n,
$$
for a sufficiently large fixed $p$. Below, $p$ can be increased before choosing the rare-event exponents. Write $\mathcal F_i$ for the past through step $i$ and $Z^{(n)}=Z/q_D(h)$ in the changed units. Write $P_i=P_{w_D(h)}(i/n)$ for the squared conditional mass sum on unit cells in these units.

For a visit $H_{ij}$ to the closed radius-two ball about $j\in\mathbb Z^2$ during $[i-1,i]$, define
$$
 L_{ij}=1+\sup_{i-1\le t\le i}|Y_t-j|
       +(-D_i(x,y))_+ +(D_i^j(x,y))_+ ,
$$
now writing $Y$ in step coordinates, $x=Y_{i-1},y=Y_i$. Here $D_i$ is the step cost and $D_i^j$ a conditional redraw given its avoided actions outside the open radius-two ball. Include the redraw in $\mathcal G_{ij}=\mathcal F_i\vee\sigma(D_i^j)$, sampling it independently of later times. Set
$$
 V_i=\sum_j\mathbb E[\mathbb P(H_{ij}\mid\mathcal F_i)^2],\quad
 W_i^*=\sum_j\mathbb E[(\mathbb E[L_{ij}\mathbf1_{H_{ij}}\mid\mathcal G_{ij}])^2].
$$
Use a subscript $f$ for the weighted sum over $i$. We need
$$
 W_f^*\le C_p V_f+O(n^{-5}).
 \tag{35}
$$

The uncontrolled second and fourth moments of $\sum_j L_{ij}\mathbf1_{H_{ij}}$ are bounded by some fixed polynomial in $n$. Indeed the entire path has a stretched exponential position bound in the original units. The step corrections on each ball have the logarithmic position dependence from §1, also for the redraws by their marginal laws, increasing the logarithmic powers to handle all labels. Only polynomially many labels in the random radius can be hit and the kinetic terms are at most polynomial. Thus steps with $i/n\notin[a/2,1-a/2]$ cost $O(n^{-6})$ in $W_f^*$ for $p$ sufficiently large. We retain all steps in $V_f$.

For an interior visit, test lengths $S=1,2,4,\ldots$ through the largest power of two at most $a n/4$. Call $S$ good if
$$
 \sup_{0\le u\le S}|Y_{i-1+u}-j|\le D_* W(S),\qquad
 \mathcal A(Y;[i-1,i-1+S])\ge-D_* Q(S).
 \tag{36}
$$
Here $\mathcal A$ is action. For any prescribed $A$ choose $D_*$ sufficiently large. The chance of some visit with no good length is $O_A(n^{-A})$. Moreover the event $E_{ijSB}$ of a hit, first good length $S$, and $L_{ij}>B$, $B$ dyadic at least one, has the following covering. Put $R=C_*(S+B)^3$, $C_*$ large after $D_*$. One event uses only old actions in the closed ball of radius $R/2$ during the length $S$, the other uses only the new step data in that ball. Each has probability at most $C_A(S+B)^{-A}$.

Here is the proof of these two facts including the needed change from exact powers. For a test segment of length $M=2^m$ beginning at the start of the step, split off $[0,1]$ and use successive doubling annuli out to $M$, centered at $j$ in space. As in (6), except with probability $O_{A'}(M^{-A'})$ for any prescribed $A'$, some $r=2^k$, $0\le k\le m/2$, has all annular coefficients bounded by $L_0 2^{\delta|l-k|}$ at index $l$, with $L_0$ large enough. This is the independent exponential-moment count of §3 with base two, since failure spoils at least half the indices. Work in units of $r$ with center zero. Assume the segment is minimizing, starts at $x$, visits the radius-two ball in the original step, and ends at $z$ with
$$
 |z|\le C_0 M^\epsilon W(M)/W(r)
$$
in the new units. Choose $\epsilon<(1-\rho)/4$. Then $|z|/(M/r)$ is bounded for large $M$, in fact it tends to zero by (2). The bound on how large $M$ must be may depend on $C_0$.

For a prefix of length $b\in[1,M/r]$ in these units, (7) holds with $|x|$ added inside the logarithm. The proof uses only the annular bounds, allowing a single extra cut, and a chord trial. Thus the kinetic excess satisfies
$$
 J_b\le C b^\gamma(1+|x|+|V_b|^2)
$$
for $\rho+\delta<\gamma<1$. Descent by halvings bounds
$$
 |V_1|\le C(1+\sqrt{|x|}+|x|/(M/r)).
$$
The extra cut at the visit on the first step, which is within the unit prefix, now gives $|x|\le C(1+\sqrt{|x|}+|x|/(M/r))$ by the excess estimate and $W(r)\ge c$. Thus $|x|$ is bounded for large $M$. Applying the extra cut throughout the unit prefix and using (7) gives (36) at $r$, with constants independent of $C_0$ once $M$ is sufficiently large. This argument replaces the fixed-exponent propagation lemma of *Delta*. In particular no one-step upper bound strictly below one on $W(2l)/(2W(l))$ is assumed.

Use the largest allowed $M\asymp_a n$ first. The terminal bound just used holds at all visited labels with arbitrarily high probability by global localization, and those labels are in a deterministic polynomial window on the same event. Take $A'$ large enough to pay for that window. This proves the no-good-length assertion. For the covering when $B\le C_{D_*} S^4$, use as old event the existence of a confined minimizer between some endpoints in the window in (36) with a visit and first good length $S$. Confined and unrestricted minimization for all such endpoints agree with failure at most $C\exp(-c(R/W(S))^c)$ by the cut estimate. On agreement use the preceding propagation with $M=S$, $C_0=D_*$, to get an earlier good length for large $S$ except with probability $O_{A'}(S^{-A'})$. Choose $A'>4A$ before $D_*$, absorbing bounded lengths in the constant. When $B>C_{D_*}S^4$ the window bounds the position term and the step kinetic cost by less than $B/8$ each for a large enough constant. Use the events of an old confined cost below $-B/4$ or a new confined cost above $B/4$ between some window endpoints on the step. Their tails follow from the correction and confinement estimates in §1. These are precisely the two types of local certificates needed.

### 10.2. Conditional estimate with a narrow time weight

For fixed $S,B$ let $U_{ij}$ be a visit during the length $S$ to the open radius-$R$ ball, and $b_{ij}=\mathbb P(U_{ij}\mid\mathcal H_{ij})$ where $\mathcal H_{ij}$ contains the past through $i-1$ and the old step actions outside that ball. The conditioning argument of *Delta* §4 gives
$$
 \mathbb E[\mathbb P(E_{ijSB}\mid\mathcal G_{ij})^2]
 \le C_A(S+B)^{-A}\mathbb E b_{ij}^2 .
 \tag{37}
$$
In detail, condition on the full time and spatial exterior of the radius-$R$ cylinder of duration $S$. If a witness of (36) has positive conditional probability, the conditional probability of $U_{ij}$ is at least a fixed $p_*>0$. With that probability there is a simultaneous cheaper crossing of the window between the two faces, using the inner ball. This follows by the fast connection of §9 in $S$ units, since the width and saving in (36) are $D_*$ in those units. An avoiding route keeps its former cost and cannot win. Given $\mathcal G_{ij}$ and the full exterior, the old local certificate has probability bounded by its average over future inner data given the old inner step, and the new certificate is already known. The sum $e$ of those two bounds has $\mathbb E[e^2\mid\mathcal H_{ij}]\le C_A(S+B)^{-A}$ by separation for each marginal. The new marginal has the same exterior outside $R$ as the old one. The conditional event probability vanishes wherever the witness has zero conditional probability given the exterior. Thus it is bounded by $e$ times the exterior conditional probability of $U_{ij}$ divided by $p_*$. Integrating back to $\mathcal G_{ij}$ gives $e b_{ij}/p_*$ by time independence, proving (37).

Cover $U_{ij}$ by hits at the next $S$ steps and labels within $R+3$. There are at most $m_0=C S(1+R)^2$ possibilities. Conditional Jensen, Cauchy–Schwarz and the multiplicity bound give
$$
 \sum_{i,j}f_i\mathbb E b_{ij}^2
 \le m_0^2(1+S)^p V_f,
$$
summing only over the interior steps on the left. Indeed $f_i\le(1+S)^p f_{i+k}$ for $0\le k<S$. This polynomial cost is the change from the continuous macroscopic tests of *Delta*. Take square roots in (37) in the weighted array norm, multiply by $2B$ for the bin $B<L_{ij}\le2B$, and sum over dyadic $S,B$. The coefficients are summable for $A$ large after $p$. The no-good-length contribution is negligible by the polynomial moment bound and Cauchy–Schwarz, after increasing $A$. This proves (35).

### 10.3. Removing the time weight

Set
$$
 B_f=\sum_{i=1}^n f_i
 \frac{F(i/n)-F((i-1)/n)}{q_D(h)^2},
 \quad P_f=\sum_i f_i P_i,\quad P_f^-=\sum_i f_i P_{i-1}.
$$
By (29), the interior term at $i_*$ and summability give
$$
 B_f\asymp_a h/q_D(h)^2.
 \tag{38}
$$
Far terms use monotonicity and the uniform total variance bound with weights $O(n^{-p})$. The uniform first derivative of the cell probability in §9 gives
$$
 P_f=\left(\sum_i f_i\right)P_{i_*}+O_a(h),\qquad
 P_f^-=P_f+O_a(h).
 \tag{39}
$$
Indeed in the interior the error is bounded by $C h\sum_i f_i(1+|i-i_*|)$, and the remaining weights total $O_a(n^{1-p})$. The constants are independent of the mesh in the spatial event.

Here are the comparisons from *Delta* §§3 and 5 in this notation. The spatial variance inequality on each step applied to the conditional prediction gives $B_f\le 2W_f^*$. On a miss keep the old path, on a hit reconnect between the two step endpoints, and condition the positive increase on $\mathcal G_{ij}$. This gives the bound by $L_{ij}$ used above. A hit with $L_{ij}\le K$ puts the exit within $K+2$ of the center. The finite neighbor count and the complement estimate give
$$
 P_f\le V_f\le C_K P_f+2 K^{-2} W_f^*.
$$
Choosing $K$ large after (35) proves $W_f^*\le C P_f+O(n^{-5})$ and $B_f\le C P_f+O(n^{-5})$.

In the other direction, at step $i$ use the test
$$
 X_i=\sum_j p_j(i-1)(1-\mathbf1_{E_{ij}}/p_0)
$$
where $p_j(i-1)$ is the conditional entrance cell mass given the past, and $E_{ij}$ is the confined fast connection of probability $p_0$ across the ball of radius $K+2$ with cost at most $-K-1$ on this step. Its variance is at most $C_K P_{i-1}$ by separation. The extra-connection test counts an improvement of one for an entrance in that cell when $L_{ij}\le K$, and has nonnegative contribution on every other alternative in the offer comparison. More explicitly the offer saves at least one whenever the old jump and action pass those bounds, irrespective of the redraw, and its saving is always nonnegative. The loss of counts from $L_{ij}>K$ is bounded using $L_{ij}\mathbf1_{H_{ij}}/K$. By conditional Jensen from $\mathcal G_{ij}$ to the past and weighted Cauchy–Schwarz this yields
$$
 P_f^-\le (C_K B_f P_f^-)^{1/2}
                +K^{-1}(P_f^- W_f^*)^{1/2}.
 \tag{40}
$$
In the first term use that $X_i$ has zero conditional mean at the entrance and is known at the exit. These arguments allow any independent starting price with the asserted localization and moments. They use the actual stationary price here.

Finally $h=o(B_f)$ uniformly by (2) and (38). Hence $P_f^-\sim P_f$ by (39) and the already established lower bound. Increase the cutoff in (40) after fixing the bound on $W_f^*/P_f$. Absorption gives $P_f\asymp B_f$. Equations (38)–(39) prove (33) at the grid point. A nearest grid point and the same uniform derivative bound handle every interior cut. Given any small $h$, $1/n$ comparable to it has comparable width and cost by (2). The ball event at comparable radii is comparable by conditional independence, subdivision and the neighbor bound. This proves (33) for all $h$. For (34) use the center of a duration-two trip with stationary start. The profile at the center, modulo constants, has exactly the stationary law and is independent of the two future columns. Rescaling and (2) give (34). $\square$

**Corollary 10.2.** In every directed limit of this model the largest point in the time spectrum of a prescribed unit cost has a smooth strictly positive density on $(0,1)$, bounded above and away from zero on compact subintervals. So does the smallest point by reversal.

**Proof.** Use the time spectral measure of the centered cost from *Spectrum* §2 divided by its variance. The mass carried on subsets of $[0,s]$ is the squared projection norm on the past, divided by the variance. This is $F(s)/F(1)$ for a point start since $F(0)=0$. This fact follows first on finite partitions from the orthogonal decomposition and then by approximation, using the no-prescribed-time observation of *Spectrum*. Apply (29). $\square$

## 11. Singularity of the conditional distribution, including on the diagonal

Diffuseness alone allows a density. The following argument rules out even a nonzero absolutely continuous component whenever the shared arm is competitive along a subsequence. It uses (10) in a different way.

**Theorem 11.1 (unconditional).** Write the objective as $U+V$, where $U$ is the shared arm and $V$ the independent redrawn arm, in either order in (1). Include fixed positive multipliers in the notation for the two arms. We can always divide the objective by the column multiplier so the quadratic is $|x|^2/2$. This common division preserves all ratios and the winner. Write $a_i^U,a_i^V$ for their spatial cost units including those multipliers. If
$$
 \limsup_{i\to\infty}a_i^U/a_i^V>0 ,
 \tag{41}
$$
then almost surely the conditional law of $Y$ given $U$ is singular with respect to planar area. If the two units are comparable on some sequence going to zero, **both conditional laws are singular continuous**. This applies in particular on every common orbit, at any fixed positive amplitudes. It also applies almost surely in the middle row of Theorem 6.3. The proof there excludes divergence of the time log quotient to either infinity. By the equivalence of limits in (14) the spatial log quotient likewise diverges to neither infinity. Its bounded increments by (2) then force a bounded subsequence.

**Proof.** Give the shared field its full underlying sample $\omega$ and let $P$ denote its law. The conditional kernel depends only on $U$. If it has an absolutely continuous part of positive mean mass, there is a positive-probability event $A$ of the pair $(\omega,Y)$ on which its restricted joint law has density $g(\omega,x)\le K$ with respect to $P(d\omega)\,dx$, supported on $|x|\le K$. This follows by Lebesgue decomposition of the joint measure, truncation and disintegration. One can first take the event on $(U,Y)$ and lift it to the full field.

Replace the depth-$l$ slab adjacent to the cut in the shared field by an independent copy. Use the same remaining field and the same $V$. Write $U',Y',A'$ for the corresponding variables. We will compare the two values at the same spatial point via
$$
 J_l(x)=U(x)-U'(x)
$$
with a **common** additive normalization. For a stationary price use the same anchored price at depth $l$ and retain both resulting heights without reanchoring at the cut. In particular $J_l$ changes sign under the swap. Write $q_U(l)$ for the cost unit of that slab including its multiplier and $w_U(l)$ for its original width. We need three facts.

* Uniformly for $|x|\le K$, $\mathbb E |J_l(x)|^2\le C_K q_U(l)^2$. For stationarity use the temporal increment bound of *Rays* §5 on both fillings. For a column, keep the old optimizer at depth $l$ and reconnect in the other filling to bound a positive increase, and reverse. The depth-$l$ position relative to $x$ has a stretched exponential bound in units $w_U(l)$ by the doubling estimate in *Rays* §2 at unit depth in that frame. The far terminal velocity there is bounded. The logarithmic correction estimate controls both costs, with the same kinetic term. This proves the moment bound.
* $\mathbb P(A\triangle A')\to0$. One may use the representation of $A$ on $(U,Y)$. The two anchored profiles approach each other locally uniformly in probability by the point estimate and tightness, and the winners approach each other in probability by localization and uniqueness. Any bounded measurable test of this pair is approximable in $L^1$ under the common law by bounded continuous tests. This proves the assertion even though the set defining $A$ can be irregular.
* $\mathbb E[\mathbf1_A J_l(Y)]=o(q_U(l))$. Indeed, integrate out $V$ and then the independent redraw. In the integral against $P(d\omega)\,dx$ the factor $g(\omega,x)$ can be approximated in $L^2$ by a function of $x$ and the field at depths at least $d$ for small **fixed** $d>0$. These increasing sigma fields generate the original field by continuity, composition and causality. For $l<d$ the replacement has mean zero difference against that approximant by exchangeability. The uniform second moment bounds the approximation error after division by $q_U(l)$. This proves the claim. It also gives $\mathbb E[\mathbf1_A J_l(Y)^2]\le C_K q_U(l)^2$ directly by bounded density.

Optimality with $V$ unchanged gives the pointwise inequality
$$
 0\le (U'+V)(Y)-(U'+V)(Y')\le J_l(Y')-J_l(Y).
 \tag{42}
$$
The expectation of the right side on $A\cap A'$ is $o(q_U(l))$ by the three facts, Cauchy–Schwarz and exchangeability. We will produce a contradictory lower bound for the left side.

Take the sequence from (41), $r=2^{-i}=w_U(h)$, $q_U(h)=a_i^U$. By (10) applied to $V$ with independent price $U$, for a sufficiently large fixed $M$,
$$
 \mathbb P\big(A,\ V(Y+r e)-V(Y)\le M q_U(h)\big)
 \ge \mathbb P(A)/2 .
 \tag{43}
$$
Here $e$ is fixed, and on $A$ we may use the restricted winner on a fixed larger ball. Put $l=Lh$ for a large fixed $L$. Extend the fresh slab independently beyond depth $l$ to construct an independent zero-slope stationary profile $U^*$ with the shared field's multiplier. This auxiliary profile is independent of all original data and $V$. At $Y$ the probability of
$$
 U^*(Y+r e)-U^*(Y)<-(M+1)q_U(h)
$$
given the original data is at least $p_M>0$ uniformly by Lemma 4.1's tail input. The increments of $U^*$ and $U'$ at these two sites agree on $A$ except with probability as small as desired for large $L$ and then large $i$. To see this, integrate the failure indicator over the auxiliary randomness, original $\omega$ and $x$ with weight $g(\omega,x)$. This is legitimate because the failure uses only those data. Bound the weight by $K$ on the fixed ball. At deterministic $x$ the redrawn field has its usual marginal. In units of $h$, apply the cone of *Rays* §3 with $R=L/8$ to the two continuations of the identical first $L$ units. The finite target, if present, has velocity tending uniformly to zero on the fixed original ball. Remote zero-slope targets are allowed for the stationary profiles. The common point and its initial costs depend on the shared prefix for the purpose of comparing increments. More explicitly, on the cone event for the redrawn field, compare its increments to those of the prefix trip to the point above $x$ at depth $L$ and do the same separately for the auxiliary field. The latter prefix costs are identical. The integrated error is at most $C_K L^{-c}$. No conditional cone estimate at a selected location is assumed.

Choose $L$ so the error is below $p_M\mathbb P(A)/8$. By (43) and $\mathbb P(A\triangle A')=o(1)$, on $A\cap A'$ with probability bounded below the new objective improves by at least $q_U(h)$ on moving from $Y$ to $Y+r e$. By (2) this is at least $c_L q_U(l)$. This contradicts (42) in expectation and proves singularity. For the last assertion use (14) for the two directions. $\square$

On the diagonal this proves singular continuity by a local argument. The collision estimate (33) alone only bounds a second moment of conditional masses and would not exclude a diffuse absolutely continuous contribution.

## 12. A bounded Hölder density on the other side of a gap

The other conditional law in the unequal rows of Theorem 6.3 admits a much more precise description. We need a local, relative version of the competition inequality. An absolute estimate followed by a union over all possible locations would be too expensive.

**Theorem 12.1 (unconditional).** Suppose $k_0^+(E)<k_0^-(D)$, with the notation of (22). Given $G_D$, the conditional law of $Y(E,D;b)$ has a bounded Hölder continuous density on the plane. For some positive Hölder order the norm has moments of every finite order. If $k_0^+(D)<k_0^-(E)$ the same result holds given $H_E$. Constants and order may depend on the pair, including how late the power separation starts.

**Proof.** In both cases write the objective as $U+f$. The fresh $U$ is either the stationary height with its multiplier or the stationary column correction $G_D(x)-|x|^2/2$. The remaining price $f$ always includes the quadratic. Stationarity of the correction as a process in $x$ follows from the affine shift fixing the final point. The height is stationary modulo a common constant. Denote by $w,q$ the width and cost of the fresh law, with fixed multipliers absorbed in constants.

Choose $\beta_0<\beta<1$ strictly between the upper spatial power of the fresh field and the lower spatial power of the shared field. Then for small $t$,
$$
 q(t)\ge c w(t)^{\beta_0}.
$$
Condition on $f$. There is $K\ge1$ with moments of every order, depending only on the shared field, such that
$$
 f(x)\ge |x|^2/4-K,\qquad |f(0)|\le K,\qquad
 |f(x+z)-f(x)|\le K(1+|x|)^m|z|^\beta\quad (|z|\le1)
 \tag{44}
$$
for a fixed $m$. The local estimate follows by the increment moments of §1 at a slightly higher exponent and dyadic chaining in unit balls. For column corrections use spatial stationarity after subtracting the quadratic. Sum the local constants with polynomial weights over integer centers, using arbitrarily high moments. For the lower bound the stationary height has a sublinear growth bound with all moments by (2) and the stationary ball tails, using a dyadic exhaustion. The correction grows at most logarithmically up to the random coefficient. These observations also give the corresponding bounds on $U$ needed for coercivity.

Let $X_z$ minimize $U(y)+f(y+z)$ using the **same** $U$ for all comparisons, with $X=X_0$, and let $\mu$ be the law of $X$ under the conditioning. For each fixed $z$,
$$
 X_z+z\ \stackrel{\rm law}{=}\ X.
 \tag{45}
$$
All probabilities until the end of the proof are over the fresh field. Write $p_r(x)=\mu(B(x,r))$. We will prove that for some $d,\eta>0$, all small $r\le c(1+K)^{-C}$ and $|z|\le r^{1-d}$,
$$
 p_r(x)\le p_{r+r^{1+d}}(x+z)+C r^\eta p_{2r}(x)+C r^8
 \quad\text{for all }x.
 \tag{46}
$$
The power eight can be replaced by any larger fixed power.

### 12.1. A relative cost for moving a selected point

Choose $d>0$ so small that $(1+2d)\beta_0<(1-d)\beta$. Take a step $t$ with $w(t)=r^{1+2d}$. For a small $\epsilon>0$ use the deterministic ball $B(0,r^{-\epsilon})$. Except with probability $O(r^P)$, both $X$ and $X_z$ are in this ball for all shifts considered, by (44), the growth estimates on $U$ and the cutoff on $r$ in terms of $K$. Throughout the ball the change in price is bounded by
$$
 \Delta=C r^{(1-d)\beta-(m+1)\epsilon},
$$
taking $K\le r^{-\epsilon}$ and adjusting the fixed constants. Choose $\epsilon$ small enough to have $\Delta/q(t)\le C r^{2\eta}$ for some $\eta>0$. Thus $X_z$ is within $2\Delta$ of the old optimum in value. In the case of the column correction the subtraction of the quadratic is part of the unshifted price in the path minimization.

Use the depth-$t$ layer of $U$. On the entire deterministic ball the optimizing arm to every site has motion at most $w(t)(1+|\log r|)^{C'}$ in the layer, with failure $O(r^P)$. This is the unit-net and doubling argument used for (3). For clarity the ball in step units has polynomial size, so take the simultaneous motion bound from *Rays* §2 on a unit cover. In the column case even at the edge the target speed in these units is bounded, since $r^{-\epsilon}t/w(t)\to0$ by (2) after decreasing $\epsilon$. The simultaneous bend test with grid $\lceil(1+|\log r|)^2\rceil$ also holds there with that failure bound. Enlarge constants to put the motion below $s/10$, where $s=w(t)(1+|\log r|)^{C''}$, $s=o(r^{1+d})$.

Tile by squares of side $s$. For each square $Q$ meeting $B(x,r)$ in the deterministic ball let $v_Q$ be the best old value starting in the square intersected with that deterministic ball, with the step confined to the closed radius-$3s$ ball about its center $c_Q$. Let $u_Q$ be the best old value among starts in the deterministic ball **outside** radius $7s$ of $c_Q$, requiring the step to avoid the open radius-$4s$ ball about $c_Q$. Use the actual time exterior and any common additive normalization based on that exterior. For the stationary height this means anchoring at depth $t$, retaining the common offset in both minima. Given that exterior the two confined problems use independent actions.

If $X\in Q$ and $|X-X_z|> r^{1+d}$, the good event implies
$$
 u_Q-2\Delta\le v_Q\le u_Q,\qquad v_Q\text{ regular}.
$$
Indeed $X$ realizes the first minimum and the old arm from $X_z$ is admissible in the second. Apply the relative discount of *Midpoints* §5 conditionally with $u_Q$ fixed. The unconditional bound is
$$
 C(1+|\log r|)^C\frac{\Delta}{q(t)}
 \mathbb P(v_Q<u_Q-2\Delta,\ u_Q<\infty).
 \tag{47}
$$
The regularity includes the bend and the margin for the first minimum. On the good event a strict win in the last probability requires $X\in B(c_Q,7s)$, since an actual winner farther away has an admissible exterior arm. Those enlarged squares have bounded overlap, and for the tested $Q$ they are contained in $B(x,2r)$ for small $r$. Summing (47) therefore costs at most $C r^\eta p_{2r}(x)+O(r^8)$, taking $P$ large to absorb the polynomial number of tests. This is the relative estimate. On the complementary small-displacement event use (45), proving (46).

### 12.2. From the relative estimate to a density

Let $M(r)=\sup_x p_r(x)/(\pi r^2)$ and $R=r^{1-d}$. Average (46) in $z$ over the radius-$R$ disk. The first term contributes at most
$$
 \frac{(r+r^{1+d})^2}{R^2}p_{R+r+r^{1+d}}(x).
$$
Consequently with $d'=\min(d,\eta)$ and $r$ sufficiently small,
$$
 M(r)\le (1+C r^{d'})\sup_{v\ge2r}M(v)+C r^6 .
 \tag{48}
$$
Iterate over dyadic bands below $r_0=c(1+K)^{-C}$, decreasing $r_0$ to ensure $R\ge2r$. Above $r_0$ use $M\le1/(\pi r_0^2)$. The product of the factors in (48) is bounded by a constant and the errors are summable. Thus $\sup M\le C(1+K)^C$, which gives an area density with this essential bound by covering or differentiation.

Now the mass of the extra annulus in (46) is at most $C(1+K)^C r^{2+d}$. Use the reverse shift too, obtaining
$$
 \left|\frac{p_r(x)}{\pi r^2}-\frac{p_r(x+z)}{\pi r^2}\right|
 \le C(1+K)^C r^{d'}\qquad (|z|\le r^{1-d}).
 \tag{49}
$$
Write $m_r=p_r/(\pi r^2)$, $k_r$ for the uniform disk kernel. The two averages $m_r*k_{r/2}=m_{r/2}*k_r$ are identical. By (49) each differs from its unaveraged function by $O((1+K)^C r^{d'})$ for small $r$. Summing on dyadic radii gives a uniform limit representing the density. Taking $r$ comparable to the separation in (49) proves a Hölder bound of order $d'$ with norm at most $C(1+K)^C$, increasing the exponent of $1+K$ for separations above the cutoff. This proves the theorem. $\square$

**Corollary 12.2.** In the case of Theorem 12.1, keeping the smoother field and resampling the rougher one, if the conditional density is $p$ then
$$
 \lim_{r\downarrow0}\frac{\mathbb P(|Y-Y'|\le r)}{\pi r^2}
 =\mathbb E\int_{\mathbb R^2} p(x)^2\,dx\in(0,\infty).
 \tag{50}
$$
This follows by averaging the conditional mass of the ball about the first winner, using the integrable supremum bound. For the other direction the probability tends to a strictly positive constant by §2 or Lemma 7.4. At equality of units on the diagonal its order is (34).

## 13. Converse by moving the winner while fixing its first layer

The converse uses only a mean translation estimate in area norm. It also distinguishes a genuine power gap from an arbitrarily slow divergence of the ratio. Keep the notation $U$ for the shared arm, $V$ for the other, including their positive multipliers. Each can occupy either role in (1). Write $\mu_U$ for the law of the winner given the shared field. Let $\tau_z$ translate a measure by $z$.

**Theorem 13.1 (unconditional).** The following are equivalent for any fixed pair and fixed positive amplitudes.

1. For some $\gamma>0$ the spatial units satisfy $a_i^U/a_i^V\le C 2^{-\gamma i}$ for all $i$.
2. The conditional law $\mu_U$ has a bounded density, Hölder of some fixed positive order, with the norm having moments of every finite order.
3. For some $\gamma'>0$,
$$
 \mathbb E\|\tau_z\mu_U-\mu_U\|_{\rm TV}\le C |z|^{\gamma'}
 \qquad(0<|z|\le1).
 \tag{51}
$$

The main new implication is $3\Rightarrow1$. For $1\Rightarrow2$ the proof of §12 works with relative powers. We first specify that change. For either arm write $a(r)$ for its cost at a width hit of $r$. From (2) there are $C,\lambda>0$ such that
$$
 C^{-1}(R/r)^\lambda\le a(R)/a(r)\le C(R/r)^{1-\lambda}
 \quad(0<r\le R).
 \tag{52}
$$
This follows by solving for the time ratio using $w^2=tq$ and allowing a bounded factor at unordered hits. In (44) on logarithmic or polynomial windows one can use, for the shared part at distances at most $R\le1$, the bound
$$
 K(1+|x|)^m (1+|\log R|)^m a^U(R).
$$
Indeed use the uniform ball estimate in units of each dyadic width, summing the stretched exponential tails over all its grid sites with polynomial position weights and logarithmic scale weights. For the stationary column correction use its stationarity. The quadratic contributes $O((1+|x|)R)$, admissible by (52). The resulting $K$ has all moments. In §12.1 the ratio of the price change to the fresh step unit is thus at most
$$
 C r^{-(m+1)\epsilon}(1+|\log r|)^m
 \frac{a^U(r^{1-d})}{a^V(r^{1+2d})}
 \le C r^{\gamma-3d-(m+1)\epsilon}(1+|\log r|)^m.
$$
Choose $d$, then $\epsilon$, sufficiently small. The entire proof of (46)–(49) now applies. To see $2\Rightarrow3$, integrate the Hölder bound on a ball of radius $|z|^{-\epsilon}$ and bound the expected exterior mass by the unconditional stretched exponential tail of the winner. Choose $\epsilon$ smaller than half the Hölder order.

### 13.1. A power saving in the resampling cost under (51)

Condition (51) implies absolute continuity almost surely by averaging translations over disks shrinking to zero and taking a summable subsequence. By (41),
$$
 a_i^U/a_i^V\longrightarrow0 .
 \tag{53}
$$
At $r=2^{-i}$ take a redraw of the shared field of width $r/4$, in the sense of §11. Denote the corresponding depth by $l$, the cost unit by $A=q_U(l)\asymp a_i^U$, and set $J=U-U'$ with the common normalization. Let $X,X'$ be the coupled winners with identical $V$. Put $B=a_i^V$. The units $A,B$ are between fixed positive powers of $r$ up to constants. Under (51) there is $\tau>0$ with
$$
 \mathbb E\big[(U'+V)(X)-\min(U'+V)\big]\le C A r^\tau .
 \tag{54}
$$

Here are details. On a ball of radius $(1+|\log r|)^C$, $\sup |J|$ is at most $A(1+|\log r|)^{C'}$ except with probability $O(r^P)$, for arbitrary prescribed $P$. For a stationary height, use temporal increments and spatial ball bounds on a mesh of width $r/4$. For a column, reconnect at depth $l$ with the simultaneous motion bound of §12.1 and step corrections. Enlarge the ball to include both winners with the same reliability. The exceptional $L^1$ errors in testing $J$ at either winner can be made $O(r^P)$ for any prescribed power by starting with higher reliability. Indeed at each site and throughout the plane the ordinary growth estimates give at most polynomial growth with coefficients having all moments for both fields. The common offsets in the stationary case use the temporal increments at the origin.

Consequently $\mathbb E(1\wedge |X-X'|)\le C r^{c_1}$ for some $c_1>0$. To see this, both are near winners in the original problem within $A(1+|\log r|)^{C'}$. Apply (3) at duration $u=r^e$ with $e>0$ sufficiently small so $q_U(u)$ exceeds this slack by a power. Use $N=1/r$ and the logarithmic ball version of Track 166 (12), also valid for the column. This proves the claim without any independence between the old and new winner. For a smooth compactly supported probability kernel of radius $\delta$, the variation distance of the two convolved conditional laws is at most $C\delta^{-1}$ times the conditional expectation of $1\wedge |X-X'|$ given both shared samples, because the fresh $V$ is independent of them. The expected cost of removing each convolution is at most $C\delta^{\gamma'}$ by (51). Taking $\delta=r^{c_1/2}$ gives
$$
 \mathbb E\|\mu_U-\mu_{U'}\|_{\rm TV}\le C r^{c_2}.
$$
By (42) the expected loss in (54) is bounded by the expectation of $\int J\,d(\mu_{U'}-\mu_U)$. Restrict $J$ to the high probability ball and bound it there as above, paying the exceptional errors at the actual winners. This gives (54).

### 13.2. A path of fresh fields

Suppose 1 fails. By (53) there is a deterministic sequence $r=2^{-i}\downarrow0$ with
$$
 A/B\to0,\qquad A/B=r^{o(1)}.
 \tag{55}
$$
Use depth coordinates in the fresh field, starting at the competition plane. Write $h$ for the depth with fresh width $r$, $B=q_V(h)$ including the multiplier. Our next construction produces a list of winners $X_j$, $0\le j\le N$, with $N=\lceil r^{-b_0}\rceil$, $b_0>0$ small. All $X_j$ use the same $U$ and each fresh field has the correct marginal. We use $L=1+|\log r|$.

First translate the stationary part of $V$ by $r e$, a fixed direction, at the observation plane. For a height this is a constant translation through all depths. For a column use the affine displacement $r e(1-t)$ at depth $t$ through depth one, applied to the kinetic correction. The resulting fresh price $V^{\rm tr}(x)$ is $V(x+r e)$ up to a common constant for heights and a deterministic affine kinetic adjustment for columns. On compact sets the latter adjustment has size $O(r)$. Let $X^{\rm tr}$ be the new winner. Then
$$
 |X^{\rm tr}+r e-X|=o_{\mathbb P}(r).
 \tag{56}
$$
Indeed the old objective at $X^{\rm tr}+r e$ is within
$$
 U(X-r e)-U(X)+U(X^{\rm tr}+r e)-U(X^{\rm tr})
     +O(r(1+|X|+|X^{\rm tr}|))
$$
of its minimum, as an upper bound by testing $X-r e$ in the translated problem. Both upper increments are tight in units $a_i^U$ by (10), first on fixed balls with large radii and then by localization. Each winner separately has the correct marginal. By (55) and (52) this slack is $o_{\mathbb P}(B)$. For any fixed distance fraction use (11) for $V$ with width that fraction times $r$, and compare the units by (52). This proves (56). The lack of an absolute-scale logarithm in (11) is important for arbitrarily slow convergence in (53).

Now modify the displacement to be zero through depth $s=h L^{-K}$ and linear from zero at $s$ to its original value at $2s$, keeping the old displacement from there on. Call this piecewise affine function $v$. The field for $X_j$ uses displacement $jv/N$ on the corrections. Equivalently a path in the base field is translated by $-jv/N$ with its kinetic action adjusted. The law is unchanged by the independent-slab affine symmetry. For a stationary height the displacement is constant at all later depths, compatible with the zero-slope remote-source construction. No right endpoint moves in the column case. At the start every one of these displacements is zero. In particular $X_0=X$.

For $K$ fixed sufficiently large,
$$
 \mathbb P(|X_N-X|>r/2)\longrightarrow1 .
 \tag{57}
$$
The fields for $X_N$ and $X^{\rm tr}$ have identical continuation prices at depth $2s$ modulo constants. On each fixed spatial ball compare their values with common normalization by reconnecting through that depth from the same start. The difference is at most $C q_V(2s)L^{C'}$ with probability tending to one, simultaneously in the start. In each marginal the displacement of the arm on that prefix is at most $w_V(2s)L^{C'}$, by the unit-cover argument of §12.1, and both correction estimates hold on the union of these ranges. Only marginal estimates are used for this coupling. The logarithmic exponent can be fixed before $K$, since $h L^{-K}$ is between two fixed powers of $r$ for all sufficiently small $r$. By (2) choose $K$ to make the value difference $o(B)$. Another use of (11) on fixed balls gives $|X_N-X^{\rm tr}|=o_{\mathbb P}(r)$, proving (57).

### 13.3. Few distinct starts before the first exit

Write $V_j$ for the fresh prices just constructed, $F_j=U+V_j$. Put $m=\min\{j:|X_j-X_0|>r/2\}$, using $m=N$ if no such exit occurs. With probability tending to one we have the following estimates.

* For every $j<N$,
$$
 F_{j+1}(X_j)-F_{j+1}(X_{j+1})\le C L^C B/N,\qquad
 F_j(X_{j+1})-F_j(X_j)\le C L^C B/N .
 \tag{58}
$$
* For any fixed $\epsilon>0$ the number of distinct $X_j$ up to and including $m$ is at most $1+r^{-\epsilon}$.

For (58) take the optimal fresh arm for either adjacent problem and move it to the other by the difference displacement. The start is fixed. On $[s,2s]$ the velocity change is at most $C r/(sN)$, and the old endpoint displacement there is at most $w_V(s)L^C$. By the kinetic change formula of *Braids*, the absolute increase up to common constants is at most a fixed multiple of
$$
 \frac{r w_V(s)L^C}{sN}+\frac{r^2}{s N^2}
 \le C L^{C'} B/N .
$$
For a column the remaining interval has velocity change at most $C r/N$ and endpoint displacement at most $L^C$, giving the same bound. For a stationary price the remaining translation is constant, so its continuation cost is preserved up to a common constant. Compare in both directions. All required motion and position estimates hold simultaneously by polynomial union over the $N+1$ ordinary marginals, and over the spatial nets on a logarithmic ball. One can choose compatible continuations by optimizing the two parts at depth $2s$.

For the count, the fresh field on $[0,s]$ is identical throughout the list. Up to but excluding the first exit all starting points are in a disk of radius $r/2$ about $X_0$, and their positions at $s$ are at distance at most $w_V(s)L^C$ from their starts, with high probability. In $s$ units the disk and its enlargement have only logarithmic radii. Apply the distinct-restrictions proposition of *Midpoints* §3 in this common layer, using units of $s/2$. Simultaneously for all possible disk centers in a logarithmic ball in original units, there are at most $r^{-\epsilon}$ distinct positions at $s/2$ on the indicated geodesics. Indeed, cover possible centers by a grid at resolution $w_V(s)$ of polynomial size in $1/r$, sum the moment bounds over the logarithmic number of unit square pairs at each center, and use an arbitrarily high fixed moment. If two starts in the list use the same midpoint, their priced prefixes through that midpoint can be exchanged. Each minimizes for that midpoint with the identical initial $U$, and their common value gives optimality after the swap. Uniqueness of the starting point in every one of the finitely many original problems forces the starts to be identical. Include at most one more position for the exit. This proves the count without an independence claim at the random center.

### 13.4. The contradiction from a single conditional density

Recall that $U'$ is resampled on a shared-arm layer of width $r/4$, independently of all the fresh fields. Let $e_j=(U'+V_j)(X_j)-\min(U'+V_j)$. By (54) and a union bound, for $0<b_0<\tau/4$, with probability tending to one
$$
 \max_{j\le N}e_j\le A r^{\tau/2}.
$$
For an edge from $X_j$ to $X_{j+1}$, the two near-optimality inequalities with $U'$ and (58) imply
$$
 |J(X_j)-J(X_{j+1})|\le A r^{\tau/2}+C L^C B/N.
$$
For instance, test $X_{j+1}$ in the $j$th problem with $U'$ to get the upper bound on $J(X_{j+1})-J(X_j)$, then reverse at $j+1$. The vertices up to $m$ form a connected graph under consecutive edges. Follow a simple path from $X_0$ to $X_m$, which has at most $r^{-\epsilon}$ edges. Choose $\epsilon<b_0/2$. By (55), for some $c>0$ we obtain
$$
 \mathbb P\big(|X_m-X_0|>r/2,\quad
                 |J(X_m)-J(X_0)|\le A r^c\big)\longrightarrow1 .
 \tag{59}
$$

The final additional input is *Rays* §6, the conditional density proposition for both stationary and finite-source profiles. Given the earlier field at depth $l$ and beyond, and all values of the redrawn price outside distance $r/4$ of a deterministic $x$, the density at $x$ in common normalization has supremum times $A$ with a uniform stretched exponential tail. In the finite-source case use the translated affine frame with the same observed center, and in either case use the subtraction at depth $l$ of that proposition. The offset is known from the earlier field. Multipliers merely change the cost unit.

Condition additionally on the original replaced slab and the fresh field, independent of the new slab given the earlier data. These determine $X_0,X_m$ and $U$, but do not change the conditional distribution of the new slab. On the separation event $U'(X_m)$ is available in the exterior values around $X_0$. Thus the price at $X_0$ is being predicted in an interval of length $2 A r^c$. We spell out the exceptional-set issue for that center. Given the entire old shared field the distribution of $X_0$ has density by (51). Hence its joint law with the old field is absolutely continuous relative to old-field law times area. Truncate to a fixed ball and a bounded joint density at arbitrarily small probability loss. Given the old field and $X_0$, the new slab is still independent with its ordinary law. The event that the exterior conditional density norm at $X_0$ exceeds $r^{-c/2}/A$ then has probability tending to zero, by integrating the deterministic-center bound against the truncated density. The conditional kernel can be chosen measurably in the center by translating the observations to a fixed disk and disintegrating on the product with the center. Equivalently first take a deterministic integration over area on the fixed ball. Outside this exception the conditional probability of (59) is at most $2 r^{c/2}$. Removing the truncation contradicts (59). This completes the proof of Theorem 13.1. $\square$

**Why the fixed initial piece matters.** A translation of the full fresh profile would move all starts by approximately the translation distance. The power bound on the number of distinct starts would then have no justification. The taper near zero keeps the first part identical, and the count uses only that part. Conversely, counting without the displacement in (57) could allow a single unchanging optimizer.

## 14. Reading the exponent gap from one two-copy probability

We can remove both the random function in (20) and the continuum of translation tests in (51). In fact a single sequence of ordinary probabilities recovers the *size* of the positive part of the gap.

With the convention of §13 let $X,\widetilde X$ have the same shared $U$ and independent fresh arms $V,\widetilde V$. Define
$$
 K(R)=\frac{\mathbb P(|X-\widetilde X|\le R)}{\pi R^2},\qquad
 d=\liminf_{i\to\infty}\frac{\log(a_i^V/a_i^U)}{i\log2}.
 \tag{60}
$$
Define $\mathcal D(U,V)$ as the supremum of zero and the numbers $\theta>0$ such that for some finite $L_*$,
$$
 |K(2^{-i})-L_*|\le C 2^{-2\theta i}\qquad(i\ge1).
 \tag{61}
$$
Here $U,V$ in the functional designate the laws with their roles and amplitudes specified.

**Theorem 14.1 (unconditional).** For every fixed pair,
$$
 \boxed{\mathcal D(U,V)=[d]_+.}
 \tag{62}
$$
When $d>0$, $L_*=\mathbb E\int p^2$ for the conditional density $p$, and
$$
 0<L_*-K(R),\qquad
 \liminf_{R\downarrow0}\frac{\log(L_*-K(R))}{\log R}=2d .
 \tag{63}
$$
If the liminf in (60) is a limit, so is the one in (63). In particular when both exponents exist and $k(U)>k(V)$ the deficit is
$$
 L_*-K(R)=R^{2(\alpha(k(U))-\alpha(k(V)))+o(1)}.
 \tag{64}
$$
The value in (62) is unchanged if the left side in (61) is replaced by $|K(2^{-i})-K(2^{-i-1})|$ and $L_*$ omitted. This last assertion follows by telescoping the geometric bound and by the triangle inequality.

### 14.1. From collision probabilities to translations

Write $k_R$ for the uniform disk kernel as in §12. Boundedness along even a subsequence of $K(R)$ tending to small radii implies the existence of $p$ with $\mathbb E\int p^2<\infty$. Indeed
$$
 \mathbb E\|\mu_U*k_{R/2}\|_2^2\le4 K(R)
$$
by the intersection area bound. Pass to a weak subsequential limit in $L^2$ of shared sample times area. Tests by a bounded measurable function of the sample times a compactly supported continuous spatial function identify the resulting density. A countable determining class suffices. Conversely in this case
$$
 L_*-K(R)=\frac{1}{2\pi R^2}\int_{|z|\le R}
      \mathbb E\|p-\tau_zp\|_2^2\,dz,\qquad
 L_*=\mathbb E\int p^2 .
 \tag{65}
$$
Expand the square and use conditional independence. This proves convergence by translation continuity, and strict positivity since a probability density cannot be invariant under a nonzero translation.

If (61) holds, (65) gives $\mathbb E\|p-\tau_z p\|_2^2\le C R^{2\theta}$ for every $|z|\le R/2$ at the tested radii. To see it, split the translation at $y$, square and integrate over the intersection of the disks of radius $R$ about $0,z$, of area at least $c R^2$. Localize to the disk of radius $R^{-\epsilon}$ in the spatial integral for the $L^1$ norm. Cauchy–Schwarz costs $O(R^{-\epsilon})$, and the expected $L^1$ tail is smaller than every power by localization of $X$. Taking $\epsilon<\theta$ and a comparable dyadic radius gives (51), hence $d>0$ by Theorem 13.1. This settles (62) when $d\le0$.

### 14.2. The full range of Hölder orders

Suppose $d>0$. We first improve the order in Theorem 13.1 to **every** $0<\theta<d$. We already know the essential supremum bound (48). Fix $\theta<\theta_1<d$, so $a^U(v)\le C v^{\theta_1}a^V(v)$ by (52). Use $f$ for the shared price including the quadratic, and use the fresh stationary part for the other price as in (45). For $|z|\le r$ we claim
$$
 \mathbb P(X\in B(x,r),\ X_z\ne X\mid f)
 \le C r^\theta p_{2r}(x)+C r^8
 \quad\big(r\le c(1+K_0)^{-C}\big),
 \tag{66}
$$
where $K_0$ is the random growth and increment coefficient from §13, enlarged to include (44)'s coercivity estimate. Here and below $p_r(x)$ denotes conditional disk mass, distinct from the area density $p(x)$.

Group all displacements at least $r$ in one test at $v=r$. For the rest take the shells $v\le |X_z-X|<2v$, $v=r2^{-j}$, $j\ge1$. In each test work on the deterministic ball of radius $v^{-\epsilon}$ with $K_0\le r^{-\epsilon}$. Failure of localization costs $O(v^P)$ conditionally as in §12, for arbitrarily large $P$. The slack of $X_z$ in the original problem is at most
$$
 f(X+z)-f(X)+f(X_z)-f(X_z+z).
$$
For the first test use the two increments of length at most $r$. For the remaining tests group instead the terms at $X,X_z$ and those at $X+z,X_z+z$. Thus in every test the slack is bounded by
$$
 \Delta_v=C v^{-(m+1)\epsilon}(1+|\log v|)^m a^U(v).
$$
Use a fresh step of width $v(1+|\log v|)^{-M}$ with $M$ so large that the enlarged squares of §12.1 have radius below $v/20$. The motion and bend bounds there apply on the indicated polynomial ball with cost $O(v^P)$. The logarithmic powers in the motion bounds may be chosen before $M$, since for small $v$ all these widths lie between $v^2$ and $v$. By (52) the price ratio in (47), including the logarithmic factor, is at most
$$
 C v^{\theta_1-(m+1)\epsilon}(1+|\log v|)^{C_M}
 \le C v^\theta
$$
for sufficiently small $\epsilon$. Apply (47) with slack $\Delta_v$ and sum over squares meeting $B(x,r)$, using bounded overlap inside $B(x,2r)$. This costs $C v^\theta p_{2r}(x)+O(v^8)$ after increasing $P$. The tests cover every nonzero displacement and sum to (66).

By (45) the mass of the event $X\in B(x,r),X_z=X$ is bounded by $p_r(x+z)$. Apply (66) in both directions and use (48). This gives (49) with exponent $\theta$ for $|z|\le r$ and a polynomial in $1+K_0$ as coefficient. Two such translations cover $|z|\le2r$, sufficient for the averaging argument after (49). This proves the claimed Hölder orders with every finite moment of the norm. In particular
$$
 L_*-K(R)\le C_\theta R^{2\theta}\qquad(0<\theta<d).
 \tag{67}
$$
For this last estimate use a slightly larger Hölder order on a disk of logarithmic radius and bound the expected exterior squared mass by Cauchy–Schwarz, the supremum moment and the stretched exponential tail of $X$.

### 14.3. A lower bound on the loss from a redraw

Keep $d>0$, $r=2^{-i}$ and use $A,B,U',J,X,X'$ from §13.1. In particular $A/B\to0$, possibly as a power. Set
$$
 e=(U'+V)(X)-\min(U'+V).
$$
For each $\epsilon>0$ and all sufficiently small $r$,
$$
 \mathbb E e\ge A(A/B)r^\epsilon,\qquad
 \mathbb E\|\mu_U-\mu_{U'}\|_{\rm TV}\ge (A/B)r^\epsilon .
 \tag{68}
$$
The second bound follows from the first with a smaller exponent, by (42) and the localization of $J$ in §13.1. Namely the expected upper bound in (42) is at most
$$
 C A(1+|\log r|)^C \mathbb E\|\mu_U-\mu_{U'}\|_{\rm TV}+O(r^P)
$$
for arbitrary $P$. The units and their ratios are bounded between powers by (52).

For the first bound argue by contradiction along a sequence violating it. Repeat §§13.2–13.4 with
$$
 b_0=\epsilon/4,\qquad N=\left\lceil (B/A) r^{-b_0}\right\rceil .
$$
This remains polynomial in $1/r$. The proof of (56)–(57) uses only $A/B\to0$. The motion, adjacent cost and distinct-start bounds still hold, with adjusted logarithmic constants. The union bound now gives
$$
 \mathbb P(\max_{j\le N}e_j>A r^{\epsilon/2})
 \le C r^{\epsilon/2-b_0}\to0 .
$$
The adjacent cost in (58) is at most $C(1+|\log r|)^C A r^{b_0}$. Take the exponent in the count of distinct starts smaller than $b_0/2$. Again (59) follows for some $c>0$, contradicting the same exterior conditional density estimate, since here we even have a bounded conditional density with integrable supremum. This proves (68).

### 14.4. Smoothing removes the detectable change

For $r\le R\le r^{1/2}$ we have
$$
 \mathbb E\|(\mu_U-\mu_{U'})*k_R\|_1
 \le C(1+|\log r|)^C A/a^V(R)+O(r^2).
 \tag{69}
$$
Indeed, the identical-fresh-arm coupling bounds the left side by $C\mathbb E\min(1,|X-X'|/R)$ by the symmetric difference area of disks. For $r^4\le v\le R$, the near-tie estimate (3) applied to the **fresh** arm gives
$$
 \mathbb P(|X-X'|\ge v)
 \le C(1+|\log r|)^C A/a^V(v)+O(r^P).
$$
Here work on a logarithmic ball as in §13.1, so that both winners have old slack at most $C A(1+|\log r|)^C$ with the desired reliability. Use a fresh width $v(1+|\log r|)^{-M}$ to put the diameter threshold strictly below $v$, and (52) for the cost. The durations lie above a fixed power of $r$ by (2). The bound needs no independence of the second site from the old sample. Integrate over $0<v<R$ and divide by $R$, using the trivial bound below $r^4$ and $a^V(R)/a^V(v)\le C(R/v)^{1-\lambda}$ for the rest. This proves (69). The range of the integration below $r$ matters when $A/B$ is very small.

Fix $0<\delta<1/2$ and let $R$ be within a factor two of $r^{1-\delta}$. By (52) the leading term in (69) is at most
$$
 C(1+|\log r|)^C (A/B)r^{\lambda\delta}.
$$
Choose $0<\epsilon<\lambda\delta/2$, decreasing $\lambda$ if necessary. Comparison with (68) and the triangle inequality, using the identical marginal laws, gives
$$
 \mathbb E\|p-p*k_R\|_1\ge c(A/B)r^\epsilon .
$$
On the other hand, by (65) and Jensen the expected squared $L^2$ norm of this difference is at most $2(L_*-K(R))$. Cauchy–Schwarz on a logarithmic ball and the unconditional tail outside give
$$
 c(A/B)r^\epsilon
 \le C(1+|\log r|)^C\sqrt{L_*-K(R)}+O(r^P).
$$
Consequently, for all sufficiently small dyadic $r$ and the whole indicated range of $R$,
$$
 L_*-K(R)\ge (A/B)^2 r^{3\epsilon}.
 \tag{70}
$$
Along a sequence giving the liminf in (60), taking dyadic $R$ in this range bounds the liminf of the logarithmic deficit exponent above by $(2d+3\epsilon)/(1-\delta)$. Let $\delta$ decrease to zero and use (67). If the quotient exponent has a limit, every small $R$ admits a corresponding dyadic $r$ and the same argument bounds the limsup. This proves (62)–(64). $\square$

The computation also determines the supremum of the powers in (51), with zero adjoined, to be $[d]_+$. For $d>0$ the lower bound on that supremum follows from §14.2 by localization. The upper bound follows from the lower estimate on $\mathbb E\|p-p*k_R\|_1$ just obtained, since (51) upper bounds it by $C R^{\gamma'}$. For $d\le0$ use Theorem 13.1.

## 15. A uniform lower bound at a single redraw scale

There is a way to make the test finite in resolution. Two changes are needed. First the conditional density test at a random center can be used without knowing whether the winner has a density. Second one must handle a shared arm that remains competitive, even if it is much rougher. In this case one can insert a single cheap connection in a redraw near the old winner.

In §§15–16 the constants are uniform in the pair, with amplitudes in a fixed compact subset of $(0,\infty)$. As in §13, at $r=2^{-i}$ redraw the layer of the shared arm with width $r/4$, and use $A,B,e$ of §14.3. We write $a^U(r)$ and $a^V(r)$ with the amplitude included, keeping the original widths. By (52), $A\asymp a^U(r)$ and $B=a^V(r)$.

**Theorem 15.1 (unconditional).** For every $\epsilon>0$ and all sufficiently small $r$,
$$
 \mathbb E e\ \ge\ A r^\epsilon \min(1,A/B).
 \tag{71}
$$
In the range $A/B\ge c_0>0$ the lower bound improves to $c A$ with $c>0$ depending on $c_0$. No exponent, absolute continuity or ordering on neighboring scales is assumed.

### 15.1. When the ratio tends to zero

On any sequence of pairs and shrinking $r$ with $A/B\to0$, use the argument of §14.3. The only place where a density of $\mu_U$ was used is the last step of §13.4. Replace it as follows.

If (59) holds, restrict $X_0$ to a logarithmic ball, and approximate it by a nearest lattice site $x$ on a mesh $r^m$ for a large fixed $m$. The local modulus from §13, uniform over the laws with uniform moments of its coefficient, implies
$$
 |J(x)-J(X_0)|\le A r^c
$$
except with probability tending to zero. This uses (52) with $m$ sufficiently large. Constants in the normalization of $J$ cancel. The exit $X_m$ of §13.3, denoted here by $X_{\rm out}$ to avoid conflict with the mesh exponent, is at distance greater than $r/4$ from $x$ on the separation event.

Apply the conditional density proposition of *Rays* §6 at all the deterministic lattice sites in the ball. The probability of any exceptional norm exceeding $r^{-c/2}/A$ tends to zero by the stretched exponential tail and the polynomial cardinality. At each site condition on the earlier field, the old replaced layer, the whole fresh sample and the redrawn prices exterior to its disk. The site selection and $X_{\rm out}$ are determined by the first three data alone. On selection of this site and separation, $U'(X_{\rm out})$ is known. The conditional probability of the required interval for $U'(x)$ on the good density event is at most $4r^{c/2}$. Multiply by the indicator of site selection and sum. There is no mesh factor multiplying $4r^{c/2}$ because exactly one site is selected. This contradicts (59). All the other estimates of §§13.2–13.4 and 14.3 are uniform along the sequence by (2), (10)–(11) and the uniform moments in *Midpoints*. This proves (71) along such sequences.

### 15.2. The continuation at a selected point

Suppose now $A/B\ge c_0$. Use the units of the replaced layer, including the multiplier in the cost unit, with spatial origin the old winner $X$. Write $l$ for the layer depth, $w=w_U(l)=r/4$. The new layer is independent of the old data and in this translated frame has the ordinary law of $\Phi_l F$, where $F$ generates the shared arm, reversing time when needed. After division by $A$, remove $U(X)$ from the old and new shared prices and $V(X)$ from the fresh price. Write $P(y)$ for the continuation at unit depth in that common normalization and $D^{\rm old},D^{\rm new}$ for the two unit layers. Thus
$$
 \inf_y\{D^{\rm old}_{0,1}(0,y)+P(y)\}=0,\qquad
 v(y)=\frac{V(X+wy)-V(X)}{A}.
$$
For a stationary arm the continuation uses the causal normalization of §11.

For a fixed unit vector $z$, with probability at least $1/2$ over the old data, there are deterministic bounds, with $C$ depending on $c_0$,
$$
 v(z)\le C,\qquad
 \exists y_0,\ |y_0|\le C,\quad P(y_0)\le C,\qquad
 P(y)\ge -C-|y|^2/32\quad\text{for all }y.
 \tag{72}
$$
We give details because a continuation sampled at a minimizing site is biased.

First restrict $X$ to a large fixed ball and use the winner on that ball. The event that the restriction changes $X$ can have arbitrarily small probability. The motion and absolute cost estimates of §5.2, property 1, applied to the old arm give the assertion on $y_0$. They also allow us to use, with arbitrarily high fixed probability,
$$
 D^{\rm old}_{0,1}(y,y)\le C(1+\log(2+|y|))^C
 \quad\text{for all }y.
 \tag{73}
$$
In detail fix $L$ large and use the comparison in (13) with $h=l$, $H=Ll$. For small $r$ this has $H<1$. Except with probability $O(L^{-P_0})$ for a fixed large $P_0$, the winner is in the auxiliary list of at most $(1+4\log L)^J$ tiles of side $w_U(H)$. Conditional on the auxiliary filling, the exterior at $H$ and the independent price, the old prefix is fresh. Apply the correction bound about every listed center to the old layer of length $l$, with the full logarithmic position weights. The shift from a listed center to the winner costs at most $C w_U(H)/w$ in these units, a fixed constant once $L$ is chosen. This proves (73) by choosing the tail cutoff after $L$.

By (10) applied separately to $V$ and (52), on the same type of event we have
$$
 v(y)\le C+|y|^2/64\quad\text{for all }y .
 \tag{74}
$$
Indeed use radii $2^j w$ up to a fixed small radius in the original coordinates and tail cutoffs $C_1(1+j)^{C_2}$ in (10). Their failure probabilities sum to as little as desired. The resulting upper bounds are at most $C(1+j)^{C_2}2^{(1-\lambda)j}$ since $B/A$ is bounded. Beyond that range the global growth bound for $V$ and the bounded original $X$ give $C(1+w^2|y|^2)/A$, with high fixed probability. This is $o(1)|y|^2$ there by (52). Only upper increments are needed. Old optimality tested with the start at $y$ and a zero-displacement first step gives
$$
 0\le v(y)+D^{\rm old}_{0,1}(y,y)+P(y).
$$
Combining (73)–(74), absorbing the logarithm and enlarging $C$, proves (72).

### 15.3. A cheap connection away from the winner

Given any continuation satisfying (72), take a short layer $[0,\delta]$ in the new unit field. With conditional probability at least $1/2$ over $[\delta,1]$, for a deterministic $C'$ independent of $\delta<1/2$,
$$
 g(y)=\inf_p\{D^{\rm new}_{\delta,1}(y,p)+P(p)\}
 \ \ge -C'-|y|^2/8,\qquad g(z)\le C'.
 \tag{75}
$$
This follows by the correction bound, absorbing logarithms in a small quadratic, using $|p|^2\le2|p-y|^2+2|y|^2$ and testing $y_0$ for the upper bound.

We need the following special case of the prescribed minima argument of *Pairs* §4. With probability bounded below over $[0,\delta]$, the new shared price at zero is at least $-C''$ and its price at $z$ is at most $C'-M$, for $M$ an arbitrarily large fixed number chosen after $C''$. We include the details for the negative quadratic in (75). In this paragraph write $q_\delta,w_\delta$ for the normalized unit field's scales. Use $H=M/q_\delta$ and choose $\delta$ small after $M$. Require a trip from $z$ to $z$ with cost at most $-M$ in radius $H w_\delta/4$. The cheap-trip and tail comparison in *Pairs*, “Inputs on a single field”, give probability at least $p(H)/2$, with $p(H)$ the axial lower tail in the $\delta$ units. Also require the lower bound on corrections in radius $3H w_\delta$ about $z$ on every subinterval for paths confined there. In original unit costs the lower error is at most $M+C q_\delta(1+\log H)^C$. Failure costs $o(p(H))$ uniformly. For all pieces avoiding the open radius $H w_\delta$ ball require the exterior lower bound of *Pairs* at the display “smallcost”, with error at endpoints $u,y$ bounded by
$$
 C q_\delta(1+|\log\delta|+\log(2+|u|+|y|))^C.
$$
This last test has probability at least $3/4$ independently of the confined trip by spatial separation. Thus the joint probability is bounded below for the fixed $\delta,M$ by the uniform lower tail in the same paper and (2).

The upper bound at $z$ follows by concatenation. For a path starting at zero that misses the ball, the kinetic lower bound plus (75) gives at least $-C''$ uniformly, for $C''$ depending only on $C'$ and the exterior cutoff. For a visit the first approach costs at least $1/(8\delta)-o(1)$ since $H w_\delta\to0$. From each hit of the inner closed ball until a subsequent exit to radius $3H w_\delta$ the cost is at least $2H^2 q_\delta-M-o(1)$, by the inner bound. A final incomplete visit costs at least $-M-o(1)$. Between visits the exterior loss is $o(1)$ per piece. There are finitely many completed exits for each path by continuity. The last exterior part starting at a bounded point together with $g$ costs at least a fixed negative constant by the same quadratic estimate as on a miss. If the trip ends in the ball of radius $3H w_\delta$, use (75) directly there. This proves the claimed lower bound by taking $\delta$ small. The errors tending to zero here are uniform at fixed $M$ by (2).

Choose $M>C'+C''+C+1$. The new objective gains at least one unit in moving from zero to $z$, with conditional probability uniformly bounded below on (72). Undoing normalization yields $\mathbb E e\ge c A$. Every sequence of ratios has a subsequence tending to zero or bounded away from zero, so §15.1 and this estimate prove the uniform assertion (71). $\square$

## 16. A finite-resolution two-copy criterion with uniform quantifiers

At resolution $r$ test two disk radii $r^M$ and $r$, $M>1$. With the same two independent-future or independent-past winners as in §14 put
$$
 \begin{split}
 \mathcal E_M(r;U,V)&=\mathbb E\|\,\mu_U*(k_{r^M}-k_r)\,\|_2^2\\
 &=\mathbb E\big[((k_{r^M}-k_r)*(k_{r^M}-k_r))(X-\widetilde X)\big].
 \end{split}
 \tag{76}
$$
The second line is a bounded continuous test of two winners at each fixed $r$. It involves only three explicit disk intersection areas with weights. In particular it does not use a density limit, a conditional density estimate from data or an exact coincidence event. It is continuous in the two laws at fixed $r$, by the cone approximation for profiles, localization and uniqueness. The minimum over a compact set of pairs is attained.

Write $m_r=\min(1,a^U(r)/a^V(r))$ in this section. Take $0<\lambda<1/2$ in (52).

**Theorem 16.1 (unconditional).** For fixed $M>1+2/\lambda$ and every $\epsilon>0$, uniformly in both laws at all sufficiently small dyadic $r$,
$$
 \mathcal E_M(r;U,V)\ \ge\ r^\epsilon m_r^2 .
 \tag{77}
$$
For any fixed $M>1$ this conclusion still holds along any sequence with $m_r=r^{o(1)}$. If the quotient exponent in (60) has a positive limit $d$, for $M>1+2/\lambda$ one has
$$
 \mathcal E_M(r;U,V)=r^{2d+o(1)} .
 \tag{78}
$$

**Proof.** We first prove the bound for $L^1$ in place of squared $L^2$, with $m_r$ in place of $m_r^2$. Take a dyadic $t$ within a factor two of $r^{1+\delta}$ for small fixed $\delta>0$, $1+\delta<M$. The letter $t$ denotes a spatial radius here. Use the redraw of §15 at radius $t$, and write $A,B$ for its units there. With $\nu=\mu_U-\mu_{U'}$, the uniform localization of §13.1 and (42) give
$$
 \mathbb E e\le
 C A (1+|\log r|)^C \mathbb E\|\nu*k_{r^M}\|_1
 + C (1+|\log r|)^C a^U(r^M)+O(r^P).
 \tag{79}
$$
Indeed, in testing $J$ at the two winners, first average $J$ on disks of radius $r^M$. The cost of this replacement is bounded by the local modulus used in §13, also for the redrawn field, on the logarithmic ball. One can truncate $J$ to that ball enlarged by one and clip it to $C A(1+|\log r|)^C$ before averaging. The exceptional errors at the two winners and their unit neighborhoods are $O(r^P)$ by the growth moments, localization and the uniform correction estimates of §13.1 with a larger failure power. Interchanging the spatial integrals now yields (79).

By (52),
$$
 a^U(r^M)/A\le C r^{\lambda(M-1-\delta)},\qquad
 m_t\ge c r^\delta m_r,\qquad m_t\ge c t .
$$
For $M>1+2/\lambda$ the first error ratio is smaller than $m_t$ by a power if $\delta$ is small enough. If $m_r=r^{o(1)}$, the same follows for any $M>1$ by choosing $\delta$ small enough in terms of $M,\lambda$. From (71) and (79), for arbitrarily small fixed $\eta>0$ we get
$$
 \mathbb E\|\nu*k_{r^M}\|_1\ge m_t r^\eta
$$
for sufficiently small $r$, using a smaller exponent in (71).

At the coarser radius the same redraw is barely seen. In (69) one can use **either** arm for the near-tie estimate, choosing the one with larger unit at $t$. This works for arbitrary pairs, since the argument used only (3), the common normalization and the unit bounds. Thus
$$
 \mathbb E\|\nu*k_r\|_1
 \le C(1+|\log r|)^C m_t r^{\lambda\delta}+O(r^2).
$$
Here integrals of the displacement tail can again start at $t^4$, and $\delta<1/2$. Choose $\eta<\lambda\delta/2$. Subtract, use the triangle inequality and equal marginals of the two shared samples. This gives
$$
 \mathbb E\|\mu_U*(k_{r^M}-k_r)\|_1\ge c m_r r^{\delta+\eta}.
 \tag{80}
$$
The expected exterior $L^1$ mass outside a logarithmic ball is $O(r^P)$ by localization. Cauchy–Schwarz on the ball gives (77) on choosing $\delta$ and then $\eta$ sufficiently small. For (78) the opposite estimate follows directly by (65)–(67) and the triangle inequality, comparing both disk smoothings to $p$. $\square$

**Theorem 16.2 (one-model formula).** Let $U=H_E$, $V=G_D$, with amplitude one. Set
$$
 e_M(r)=\min\left\{1,\ \min_{E,D\in\mathcal R}\mathcal E_M(r;H_E,G_D)\right\},
 \qquad \alpha_\pm=\alpha(\kappa_\pm).
$$
For $M>1+2/\lambda$,
$$
 \boxed{\displaystyle
 \lim_{i\to\infty}\frac{-\log e_M(2^{-i})}{2i\log2}
     =\alpha_+-\alpha_- .}
 \tag{81}
$$
For **every** $M>1$, including $M=2$, the following are equivalent.

1. $\kappa_-=\kappa_+$.
2. For each $\epsilon>0$, for all sufficiently large $i$, $e_M(2^{-i})\ge2^{-\epsilon i}$.
3. For each $\epsilon>0$ there are arbitrarily large $i$ with $e_M(2^{-i})\ge2^{-\epsilon i}$.

**Proof.** By the definitions of the uniform indices, for any small $\zeta>0$ one may pass the bounds with time powers $\kappa_- -\zeta$ and $\kappa_++\zeta$ to all limits at fixed ratios with constants independent of the laws. Converting widths gives
$$
 m_r\ge c_\zeta r^{\alpha(\kappa_++\zeta)-\alpha(\kappa_- -\zeta)}.
$$
This proves the upper bound on the exponent in (81) and, under equality, assertion 2 even for $M$ arbitrarily close to one, by application to a sequence of minimizing pairs. In a gap take $E=D^+,D=D^-$ and apply (67) with any $\theta<\alpha_+-\alpha_-$. It bounds the energy above by $C_\theta r^{2\theta}$ for every $M>1$. This excludes 3 and supplies the reverse exponent inequality in (81) in the gap case.

The cap at one gives the reverse exponent inequality at equality. It matters because the diagonal energy itself may grow as a power. This proves the formula. $\square$

**Corollary 16.3 (local version).** Fix any $M>1$. Equality is equivalent to the following requirement. At each regular recurrent $F$ with the same exponent at infinity in the closure of the laws with $k_0=\kappa_-$, take some neighborhood $\mathcal N_F$ in the one-model limit set. For every $J\in\mathcal N_F$ and for each of the two assignments
$$
 (U,V)=(H_F,G_J),\qquad (U,V)=(H_J,G_F),
$$
require that for each $\epsilon>0$ the energy (76) at $r=2^{-i}$ be at least $2^{-\epsilon i}$ for arbitrarily large $i$. The subsequence may depend on all the choices, including $\epsilon$.

Indeed equality gives the uniform bound of Theorem 16.2. If there is a gap use the last paragraph of §7.2. For every neighborhood of the resulting $F$ there is $J$ with strictly separated small-time powers in one order. Share the smoother law as a height and use the rougher as a column. Then $d>0$ and (67) gives a power upper bound at **all** small radii. This proves the equivalence. Alternatively require just that (61) fail for every $\theta>0$ in both assignments, by (62). It is possible to keep a single mixed sum $H_F+G_J$ and exchange which of its two arms is shared, with the same proof.

## 17. One projected coordinate and the numerical thresholds

Here we use the deterministic-cut theorem of §§8–10. One transverse coordinate already detects both numerical targets in the question. We give strict tests that also handle limits with logarithmic corrections at a critical power.

Fix a deterministic unit vector $e$ in the plane. In the stationary diagonal experiment $Y=Y(D,D;1)$ write
$$
 \phi_D(u)=\mathbb E[\exp(iu e\cdot Y)\mid H_D],\qquad
 I_D(N)=\int_0^N\mathbb E|\phi_D(u)|^2\,du .
 \tag{82}
$$
This is again a two-copy test using just the characteristic function of the scalar difference $e\cdot(Y-Y')$. Put $a_D(r)=q_D(h)$ at a width hit $w_D(h)=r$. Define
$$
 S_D(N)=\int_0^N u\,\mathbb E|\phi_D(u)|^2\,du .
$$

**Theorem 17.1 (unconditional).** Uniformly in $D$ and $N\ge2$,
$$
 S_D(N)\asymp a_D(1/N)^{-3},\qquad
 \int_{N/L}^N \mathbb E|\phi_D(u)|^2\,du
 \asymp \frac{1}{N a_D(1/N)^3}
 \tag{83}
$$
for some fixed large $L$. Consequently
$$
 I_D(2^n)\asymp 1+\sum_{j=1}^n\frac{2^{-j}}{a_j(D)^3}.
 \tag{84}
$$
For the finitely many coarse scales constants can be adjusted as needed. The same results hold at any prescribed interior cut of the point-to-point experiment, uniformly on compact interior ranges.

**Proof.** Rotation invariance and conditional independence identify $2\pi S_D(N)$ with the integral over the frequency disk of radius $N$ of the characteristic function of $Y-Y'$. The integrand is nonnegative. For a lower bound integrate it against the convolution of the two indicators of the frequency disk of radius $N/2$, divided by the area of that disk. The weight is between zero and one and supported in the radius-$N$ disk. Its inverse Fourier transform is a nonnegative constant multiple of the squared modulus of the transform of the indicator, divided by the area. It is at least $cN^2$ on the spatial disk of radius $c/N$ by taking real parts inside the indicator integral. Thus the desired lower bound follows by (34) and (52).

For the upper bound majorize the frequency indicator by $C\exp(-|\xi|^2/N^2)$. The spatial kernel is $C'N^2\exp(-cN^2|x|^2)$. Its expectation is at most $C N^2\mathbb P(|Y-Y'|\le 1/N)$ by summing annuli. Indeed conditional independence and subdivision into squares give at most quadratic growth of the ball probability under enlargement, by the bounded number of neighbors and $2uv\le u^2+v^2$. This proves the first assertion. The same argument for $N$ in a bounded interval uses the uniform position tails and the elementary lower disk probability from Jensen.

By (52) we can take $L$ so large that $S_D(N/L)\le S_D(N)/2$ for all large $N$. To include $2\le N$ in the bounded range use $S_D(v)\le v^2/2$ for $v<2$, increasing $L$ if necessary and using the first estimate when $N/L\ge2$. On this band $u\asymp_L N$, proving (83). For (84) sum the upper bounds on successive dyadic bands, and for the lower bound sum (83) using bounded overlap. The initial interval contributes order one by uniform moment bounds. For point starts use (33) and isotropy. $\square$

**Corollary 17.2 (sharp strict tests, unconditional equivalences).** For the same fixed coordinate and cut,
$$
 \begin{aligned}
 \kappa_->1/5
 &\ \Longleftrightarrow\
 \text{for every }D,\quad
      \limsup_{N\to\infty} I_D(N)/\log N=+\infty,\\
 \kappa_+<1/4
 &\ \Longleftrightarrow\
 \text{for every }D,\quad
      \liminf_{N\to\infty} I_D(N)/N^{1/5}=0 .
 \end{aligned}
 \tag{85}
$$
In the respective forward directions the estimates improve by uniform powers. In the first line it would be insufficient simply to replace the right side by divergence of $I_D(N)$ in an argument using (84) alone. At a pure critical power (84) gives logarithmic divergence.

**Proof.** The spatial powers corresponding to $1/5,1/4$ are $1/3,2/5$. For a strict lower bound on $\kappa_-$ the uniform estimates give $a_j(D)\le C2^{-j(1/3+c)}$ for some $c>0$. For a strict upper bound on $\kappa_+$ they give $a_j(D)\ge c2^{-j(2/5-c')}$ for some $c'>0$. Apply (84).

For the converses here is a compactness argument at the exact threshold $b$. If $\kappa_-\le b$ there is a law with $2^{nb}q_D(2^{-n})\ge1$ simultaneously for every $n\ge1$. Otherwise the open sets for strict failure at some $n$ cover the compact set. A finite subcover gives a common length bound and a common factor strictly below one at some length for each starting law, by continuity of the minimum over the finite lengths. Iterate the successful lengths under $T$ using the cocycle. The remaining bounded length costs a bounded factor. This gives uniform exponential decay, contradicting the exponent at zero of $D^-$. Reversing the inequalities gives a law with $2^{nb}q_D(2^{-n})\le1$ for every $n$ when $\kappa_+\ge b$. Rounding times by (2) and converting widths, these two laws respectively have $a_j(D)\ge c2^{-j\alpha(b)}$ and $a_j(D)\le C2^{-j\alpha(b)}$. Now (84) gives $I_D(N)\le C\log N$ for the first contact at $1/5$, and $I_D(N)\ge c N^{1/5}$ for the second at $1/4$. This proves (85). $\square$

If $k$ exists at zero, (83) gives the single-band power $3\alpha(k)-1$. By Plancherel, finiteness of $I_D(\infty)$ is equivalent to existence of a density $p_e$ for the **one-dimensional** conditional projection with $\mathbb E\int_{\mathbb R}|p_e(x)|^2\,dx<\infty$. In particular at $k<1/5$ the projection has such a density even though the full conditional measure is singular by §11. At $k>1/5$ this finite expected norm is impossible. The latter conclusion by itself does not imply singularity of the projection. No inequality on the right of (85) is proved here for all laws.

## 18. What still has to be proved

There is a large difference between the proven diagonal estimate and the remaining local question. In fact for each $M>1$,
$$
 \mathcal E_M(r;H_F,G_F)\asymp a_F(r^M)^{-3}
 \quad(r\downarrow0)
 \tag{86}
$$
uniformly in $F$. To see this, $\mathbb E\|\mu*k_s\|_2^2$ is between constant multiples of $s^{-2}$ times the ball collision probabilities at $s$ and $2s$, respectively, by the intersection area bounds. By (34) it is comparable to $a_F(s)^{-3}$. Now (52) makes the $L^2$ norm on sample times area at $s=r$ negligible relative to that at $s=r^M$. Apply the direct and reverse triangle inequalities. For a common orbit at a fixed dilation factor, (77) at least prevents power decay even for $M=2$.

**The unresolved implication.** Set $M=2$. At each anchor of Corollary 16.3 one needs a neighborhood such that for each fixed neighbor, in both assignments, for every $\epsilon>0$ the energy is at least $r^\epsilon$ along some sequence of dyadic radii tending to zero. A sufficient condition is positive limsup of the energy for each such pair, with no uniform lower constant. This is a question about two redraws of the same mixed problem. It does not require the profiles from the two laws to be coupled or ordered.

Here is precisely why continuity at fixed resolution does not finish the argument. Under a gap, for some regular recurrent $F$ there would be $J_n\to F$ with the smoother arm shared in one fixed assignment. For each fixed $n$, (67) gives convergence of the energy to zero by a power which can depend on $n$. For each fixed $r$, the energy instead converges as $n\to\infty$ to the diagonal value (86). Thus along this array the two iterated limits are $0$ and $+\infty$. The proof of (77) loses exactly the small unit ratio when the retained arm is smoother. On annuli on which this ratio is a small power, the taper in §13 must be divided into correspondingly more steps to detect a switch. Neither the diagonal lower bound nor chain transitivity controls the range over which two neighboring laws continue to have comparable units. Excluding this array at the one-model anchors is the missing step.

### Proof dependencies and limits of the conclusions

* Sections 2–7 use the fixed-model compactness, power and extremal laws in *Pulses*, stationary and cone estimates of *Rays*, the exponential moment in *Palm* §3 using *Hills*, the independent slab, affine and confined-action properties, and *Midpoints* §5 for the bend and relative discount. The compact-domain estimate (3) is Track 166 §4.1. The packing proof in §5 adapts Track 159 §§3.1–3.2. The topological argument uses only the one-model curve and ordinary compact dynamical systems arguments.
* Sections 11–16 additionally use the prediction density of *Rays* §6, the distinct restrictions of *Midpoints* §3 and the kinetic change under piecewise affine shifts as in *Braids*. The competitive case of §15 also uses the cheap trip and the one-site construction from *Pairs* §4. The proof of (81) and the equality criterion with $M=2$ are independent of the duration smoothness proof and of the spatial variance inequality of *Delta*.
* The deterministic-cut conclusion (33), the Fourier estimates (83) and the diagonal bound (86) use the separate argument of §§8–10. The step requiring the most geometric input is the passage from one scalar in Track 159 §2 to a changing duration on the whole sheet in §8. It uses *Pairs* §§4–7, in particular the count for a fixed pair whose endpoints are unchanged under the interior modifications, and *Midpoints* §§3 and 5. The visit estimates in §§9–10 use *Delta* §§2–5, including its limit from microscopic Gaussian resampling and association. The estimates with a narrow time weight and the non-scaling propagation argument are given here. Corollary 10.2 uses the time spectral representation in *Spectrum*.
* The conclusions concern laws of continuum limits of the specified smooth metric. The comparison of all pairs is within one limit set. The exact power formulas need no assumption of a unique limit or of self-similarity. The companion manuscripts are taken as inputs, with no independent verification of their complete proofs. No estimate here determines the numerical value of a fluctuation exponent or proves that its two indices agree.
