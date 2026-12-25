# Track 319 · The information in a switch and the cost of a deterministic sequence of switches

**The equality of exponents remains open.** The shortest new criterion is (49). It asks for the sign of one expected minimum over a fixed finite set of sites on the original metric. The proofs are conditional on the directed field estimates specified below. They have no formal verification.

* The switching price at one tilt is a metric on the normalized laws. One harmonic functional recovers the harmonic functional at **every smaller tilt** by a positive integral of the overlap of two lists of offers. Taking the tilt to zero recovers the ordinary stationary height, hence the whole directed law. Equation (19b) bounds how far two laws can separate under zoom, using finitely many shrinking offer lists.
* At large tilt the switching price has a different use. Its growth, to **bounded additive error**, is measured either by two equal offers at tilt one or by the inverse of the agreement experiment in a single ordinary observation per law. A deterministic alternating trip attains the full leading switching reward at sufficiently high tilt. I calculate its log moment at every fixed multiple of the relevant tilt and its ordinary cost. There is a transition in the formula for the log moment.
* At tilt one a deterministic schedule of $\sqrt N$ switches inside a vanishing interval recovers the inverse-index gap from the log moment excess divided by $\tfrac12\log N$, via the rate in (32c). For distinct extremal powers, on **every sufficiently fine fixed mesh** even isolated single steps of the rougher law yield a positive coefficient of $\sqrt N$. These schedules use shorter runs than the unit steps of `switchcost.tex`.
* If the indices differ, a vanishing-duration trip can have ordinary point cost below $-1$ with probability tending to one while the sum of all the slab standard deviations goes to zero. The laws can pass **any prescribed finite comparison to arbitrarily small absolute tolerance**, including the tests in `sensitivity.tex`, and have arbitrarily small switching price at tilt one. Sections 6 and 7 give two experiments on **one Gaussian white noise**. In the second, the last negative sign of the fixed finite test recovers $1-k_-/k_+$.

## 1. Units and input results

I distinguish the question's $\kappa_-,\kappa_+$, the lower and upper limits of $\log a(n)/\log n$, from the uniform growth indices $k_-,k_+$ called $\kappa_-,\kappa_+$ in the checkout. The latter are the best lower and upper powers for $a(N)/a(n)$ uniformly for $N\ge n\gg1$. Thus
$$
 k_-\le\kappa_-\le\kappa_+\le k_+ .
$$
Most of the reductions test the stronger equality $k_-=k_+$. Equations (30c) and (30d) test the pointwise equality directly. In (30d) the only data beyond the original scale units are finitely many bounded expectations of one or two microscopic point costs per step at each fixed resolution.

Use the limit family of the single metric in the question, initially in standard deviation units. Write
$$
 q_D(t)=\sqrt{\mathrm{Var}(D_{0,t}(0,0))},\quad
 W_D(t)^2=tq_D(t),\quad K_t(x,y)=|x-y|^2/(2t).
$$
The axial pressure is $p_D(\lambda)=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{-\lambda D_{0,t}(0,0)}$. The normalized field $D^{[s]}$ uses time, space and cost units $s,W_D(s),q_D(s)$. We use
$$
 c(t/u)^\rho\le q_D(t)/q_D(u)\le C(t/u)^\sigma
 \quad(0<t\le u),\qquad 0<\sigma\le\rho<1/3,\qquad
 p_{D^{[s]}}(z)=s p_D(z/q_D(s)).
 \tag{1}
$$
Fixed bounded changes of cost unit, with the corresponding square root change of space unit, are allowed. The pressure-one normalization is such a change. The cost field has independent successive layers, composition by minimization, time reversal, isotropy and invariance of $D-K$ under affine changes of moving frame. Confined actions in spatially separated tubes are independent. We use compactness, local convergence at positive time gaps, the simultaneous correction bound of `secants.tex` §1 and the extremal-law assertion of `pinning.tex` §5. In particular there are laws with $q_D(s)=s^{k_\pm+o(1)}$ at zero, and (1) holds with any slightly widened uniform indices. Files named without a directory below are in `research/gaussian-bounds/`.

Here are the harmonic inputs from `harmonic.tex` §§1–3, `sensitivity.tex` §2, `switchcost.tex` §2 and `sides.tex` §1. An offer list $f$ gives prices $f_i$ at points $x_i$. Let $T_t f(y)=\inf_x(f(x)+D_{0,t}(x,y))$ and let $\star$ be a single zero price at zero. At each tilt $\lambda>0$ the prediction is
$$
 R_{D,\lambda}(f)
 =\lim_{t\to\infty}
 \frac{\mathbb E\int e^{-\lambda T_t f(y)}\,dy}
      {\mathbb E\int e^{-\lambda T_t\star(y)}\,dy}
 =\mathbb E\max_i e^{-\lambda(f_i+H_{D,\lambda}(x_i))}.
 \tag{2}
$$
Here $H_{D,\lambda}$ is the continuous incoming height anchored at zero. When $D,\lambda$ are understood, put $U=e^{-\lambda H}$. Then $\mathbb E U(x)=1$, and for any nonnegative measurable homogeneous function $J$ of degree one,
$$
 \mathbb E J(U(y+\cdot))=\mathbb E J(U),\qquad
 \mathbb E J(e^{-\lambda T_t H})=e^{tp_D(\lambda)}\mathbb E J(U).
 \tag{3}
$$
In the second identity the layer is independent. These are the translation and evolution identities applied to a test of the ratios to the weight at zero. On weights $w=e^{-\lambda f}$ the functional $R$ is comparable to
$\mathcal H(w)=\sum_{i\in\mathbb Z^2}\sup_{i+[-1/2,1/2]^2}|w|$, uniformly on compact positive tilt intervals in normalized units. It is harmonic after the pressure compensation $e^{-t p_D(\lambda)}$.

Use $\gamma_\lambda(D,E)$ for half the oscillation of $\log(R_{E,\lambda}/R_{D,\lambda})$ on the finite lists. Rational data suffice by continuity. For unequal pressures the compensation for each layer uses **its own** pressure. At tilt one on the pressure-normalized family $\gamma_1$ is precisely the price in `switchcost.tex`. The proof below does not assume the sparse policy theorem at any other normalization.

## 2. A single tilt identifies the law

**Theorem 1.** On the pressure-normalized family $\gamma_1$ is a metric inducing the topology of convergence of laws. The same holds in standard deviation units. More explicitly the following two operations recover the law.

1. For $0<a<1$, put $b=1-a$, $U=e^{-H_{D,1}}$, fix a transverse unit vector $e$ and set
$$
 m=-\lim_{r\to\infty}r^{-1}\log\mathbb E U(re)^b,\qquad
 J_r=\{z:|z-re|\le\sqrt r\},\qquad
 N_r=\int_{J_r}e^{m e\cdot z}\mathbb E U(z)^b\,dz .
$$
Then
$$
 R_{D,a}(f)=
 \lim_{r\to\infty}\frac{1}{N_r}
 \int_{J_r} e^{m e\cdot z}
 \mathbb E\left[U(z)^b
     \max_i\{e^{-a f_i-m e\cdot x_i}U(x_i)^a\}\right]dz.
 \tag{4}
$$
2. On each compact spatial set $H_{D,a}$ tends in law as $a\downarrow0$ to the ordinary stationary height $H_{D,0}$ of slope zero. The conclusion also holds along $D_j\to D$, $a_j\downarrow0$.

For example, (4) uses only values of $R_{D,1}$ on lists with at most one more offer than $f$. Indeed, putting $M=\max_i e^{-f_i-(m/a)e\cdot x_i}U(x_i)$, we have
$$
 \mathbb E M^a U(z)^b=ab\int_0^\infty
 t^{-1-b}\big(\mathbb E M+t-\mathbb E\max(M,tU(z))\big)\,dt .
 \tag{5}
$$
Split the integral of $\min(M,tU(z))$ at $M/U(z)$. The same identity with $M=1$ gives $m$ and $N_r$. All subtractions inside the integral leave a nonnegative integrand.

### 2.1. Proof of the change of tilt

Here we use the sharp negative-moment asymptotic from `sides.tex`, Theorem 1, and the integrated contraction from `papers/wedges-v1/wedges.tex` §4 as stated in `notes/push/modes/flat.md` §2. The argument adapts the distant observation in `papers/palm-v1/palm.tex` §§3–4 to a pair of positive fractional powers. It is important that the original input is itself exponentially biased.

Write $M_b(z)=\mathbb E U(z)^b$. The asymptotic gives
$$
 M_b(z)\asymp (1+|z|)^{-1/2}e^{-m|z|},\qquad
 m^2=2ab\big(p_D(1)-p_D(a)-p_D(b)\big)>0 .
 \tag{6}
$$
In particular $N_r\asymp\sqrt r$, since $|z|-e\cdot z=O(1)$ on $J_r$. For $\psi_r(z)=e^{m e\cdot z}\mathbf1_{J_r}(z)$, replacing $J_r$ by $J_r-y$ changes its weighted mass against $M_b$ by $o(N_r)$ uniformly for bounded $y$, even with the absolute difference of the indicators. The symmetric difference has area $O_y(\sqrt r)$ and the weighted density is $O(r^{-1/2})$ there. Also
$$
 \frac{e^{-m e\cdot y}}{N_r}\int\psi_r(z)M_b(z-y)\,dz
 \le C(1+|y|)^{1/2}.
 \tag{7}
$$
For $|y|\le r/2$ use $|z-y|\gtrsim r$ for large $r$. Otherwise use the area of $J_r$ and discard the polynomial decay in (6).

Denote the quotient in (4) by $B_r(f)$. For a fixed offset $x$,
$\mathbb E U(x)^a U(z)^b=M_b(z-x)$ by (3). Thus all the bounded-translation error statements just made remain valid for the numerator by the sum bound on its maximum.

Fix $t\ge1$ and let $V=e^{-T_t H_{D,1}}$. Apply (3) to the product in (4), shifting the first group to $y+x_i$ and changing variables at $z$. The total degree is one. Uniformly for $y$ in any fixed bounded set,
$$
 B_r(f)=\frac{e^{-tp_D(1)}}{N_r}\int\psi_r(z)
 \mathbb E\left[V(z)^b\max_i e^{-a f_i-m e\cdot(y+x_i)}V(y+x_i)^a\right]dz+o(1).
 \tag{8}
$$

We may replace $V(z)$ by $V^+(z)$ made with the same $U$ and an independent time layer. Here are details of the error estimate. At a single destination $w$ retain only starts within $d/8$ of it and paths in the disk of radius $d/3$ there. The expected discarded weight in $V(w)$ is at most $C_t e^{-c_t d^2}$ for large $d$. For distant starts sum the unit-cell kernel estimate
$$
 \mathbb E\sup_{x\in C_i,y\in C_j} e^{-\lambda D_{0,t}(x,y)-tp_D(\lambda)}
 \le C t^{-1}e^{-c|i-j|^2/t},\qquad t\ge1
 \tag{9}
$$
against $\mathbb E\sup_{C_i}U\le C$ from (2)–(3), with $C_i=i+[-1/2,1/2]^2$. For the other discarded paths split at the first exit. The time-window bound of `papers/bridges-v1/bridges.tex` and `papers/palm-v1/palm.tex` §4 bounds the expected supremum of $e^{-2D}$ on subintervals of $[0,t]$ between two unit cells at distance $l$ by $C_t e^{-c_t l^2}$. Apply Cauchy–Schwarz to the two pieces and sum over the polynomial number of starting and exit cells. The input is independent of the layer. This proves the discarded-weight estimate. Equation (9) is the cell estimate of Wedges §2.

Take $d=|y-z|$ with fixed offsets and $d$ large. The retained data near the two groups are independent conditional on $U$. For the discarded terms use $|s^\alpha-t^\alpha|\le |s-t|^\alpha$ for $0<\alpha<1$ and Hölder with exponents $1/a,1/b$. First moments of the full weights are $e^{tp_D(1)}$. Hence the replacement costs at most $C_{t,f}e^{-c_t d^2}$ before the spatial exponential factors. This proves the assertion in (8) and also gives a bound for unbounded $y$ below.

Set $v=me/a$, $w(x)=e^{-m e\cdot x}U(x)^a$, and let $K_t^a$ denote the max kernel with factor $\exp(-aD_{0,t}-t p_D(a))$. Conditional on $U$,
$$
 e^{-m e\cdot y}V(y)^a
 \ \overset{\rm law}{=}\ e^{t(p_D(a)+a|v|^2/2)}(K_t^a w)(y+tv)
 \tag{10}
$$
jointly in $y$, by completing the kinetic square and shearing the layer. Define a positive functional on functions of $w$ by
$$
 \mathcal L_r G=\frac{e^{t(p_D(a)+a|v|^2/2-p_D(1))}}{N_r}
 \int\psi_r(z)\mathbb E\left[G(w)\mathbb E[V^+(z)^b\mid U]\right]dz .
$$
Since $t$ is fixed, (8)–(10), with $y+tv$ renamed $y$, give
$$
 B_r(f)=\mathcal L_r\left(\mathbb E_K\max_i e^{-a f_i}(K_t^a w)(y+x_i)\right)+o(1).
 \tag{11}
$$
For the single offer $\star$, $B_r(\star)=1$. Testing the kernel at a maximizer of $w$ in $C_i$ and using the point lower bound in Wedges, $\mathbb E_K(K_t^a w)(i)\ge c\,\sup_{C_i}w/t$. Consequently
$$
 \limsup_{r\to\infty}\mathcal L_r(\sup_{C_i}w)\le Ct,
 \qquad
 \mathcal L_r(\sup_{C_i}w)\le C_t e^{C_t|i|}.
 \tag{12}
$$
The first constant is independent of $i,t$. For the second, before the independent replacement use (7) for $\star$. The integrated replacement error is bounded by the integral of
$C_t\exp(m e\cdot(z-y)-c_t|z-y|^2)/N_r$ over $J_r$ when the groups are separated. For bounded separation use the first moments and bounded exponential factor. The shift $tv$ changes constants only. This proves the second bound.

For completeness let $w_L$ be the product with a continuous cutoff on $[-L-1,L+1]^2$ equal to one on $Q_L=[-L,L]^2$ and between zero and one. Put
$$
 G_t^f(u)=\int\mathbb E_K\max_i e^{-a f_i}(K_t^a u)(y+x_i)\,dy .
$$
Average (11) over $Q_L$, truncate the input and extend the output integral. By (9), (12),
$$
 \limsup_r\left|B_r(f)-\frac{\mathcal L_r G_t^f(w_L)}{|Q_L|}\right|
 \le C_f\,t(1+t)/L .
 \tag{13}
$$
Indeed for a start and end cell difference $j$ there are at most $C_f L(1+|j|)^2$ pairs across the boundary, including the fixed offsets and unit enlargement. After taking the upper limit each costs at most $C_f e^{-c|j|^2/t}$. The second bound in (12) supplies summable domination at fixed $t,L$.

The contraction input in the notation just used is
$$
 |G_t^f(u)-R_{D,a}(f)G_t^\star(u)|
 \le C_f e^{-ct}\left(\mathcal H(u)+\sqrt{\mathcal H(u)\mathcal B(u)}\right),\qquad
 \mathcal B(u)=\left(\sum_i\sqrt{\sup_{C_i}u}\right)^2 .
 \tag{14}
$$
This is the integrated two-input estimate of `flat.md` §2 with the second input a finite weighted list. The proof applies directly since the maximum is Lipschitz with constant bounded by the sum of its weights. Its limiting value for the point input is (2) by reversal. For $w_L$ the square root in (14) is at most $CL\mathcal H(w_L)$ and $\limsup_r\mathcal L_r\mathcal H(w_L)\le Ct L^2$. Apply (13) also to $\star$. We get
$$
 \limsup_r|B_r(f)-R_{D,a}(f)|
 \le C_f\big(t(1+t)/L+tL e^{-ct}\big).
$$
Take $L=t^4$ and then $t\to\infty$. This proves (4).


### 2.2. Removing the tilt

Here is a useful estimate that also controls the price of two offers. For any $S>0$, set
$$
 B_S=\sup_x\exp\{-a H_{D,a}(x)-a|x|^2/(2S)\}\ge1 .
$$
Use a maximizing position for $B_S$ to test an independent layer ending at zero. By (3), shear and independence,
$$
 1\le \mathbb E B_S
 \le \frac{\exp(S p_D(a))}{\mathbb E\exp(-aD_{0,S}(0,0))}
 \le 1+C a q_D(S)\qquad (a q_D(S)\le c).
 \tag{15}
$$
Indeed $S p_D(a)=p_{D^{[S]}}(a q_D(S))\le C a q_D(S)$ by convexity and compactness, and Jensen bounds the denominator from below using the mean estimate. The maximum exists by the lower bound on $H_{D,a}$.

Let $D_j\to D$ and $a_j\downarrow0$. Fix a compact destination disk containing zero. Use $S$ large and fixed, then $j$ large. With probability at least $1-C/M$ the input satisfies
$$
 H_{D_j,a_j}(x)\ge -|x|^2/(16S)-M q_{D_j}(8S)\qquad\text{for all }x
 \tag{16}
$$
by (15) at $8S$. Evolve over time $S$. With arbitrarily high probability all starts minimizing at any destination in the disk lie within $C_M W_{D_j}(S)$ of zero, with $C_M$ independent of large $S$. In fact the simultaneous correction estimate in the $S$ units bounds the correction by $q_{D_j}(S)$ times a tight coefficient times a power of $1+\log(2+|x|/W_{D_j}(S))$. The positive kinetic quadratic left after (16) dominates this bound. Compare to the trial at zero.

The new profile, anchored at zero and biased by
$\exp(-a_j T_S H_{D_j,a_j}(0)-S p_{D_j}(a_j))$, has the law of $H_{D_j,a_j}$ by (3). At fixed $S$ this density tends to one in $L^1$. It has mean one and is bounded below by the analogous point weight, which tends to one in probability. Use the bounded negative part of the density minus one.

For starts restricted as above, the discrepancy between the new anchored profile and the point-start anchored profile is at most
$$
 \sup_{|x|\le C_M W_{D_j}(S),\ y\text{ in disk}}
 \big| D_{j,-S,0}(x,y)-D_{j,-S,0}(x,0)
             -D_{j,-S,0}(0,y)+D_{j,-S,0}(0,0)\big|.
$$
Here $D_j$ denotes a sample in the new layer. This bound follows by testing the minimizing starts for the two destinations against one another. At fixed $S$ pass to $D$ by compact convergence, with a factor two enlargement of the starting disk. By the stabilization theorem of `papers/rays-v1/rays.tex`, Theorem A, the displayed discrepancy for $D$ vanishes almost surely for all sufficiently large $S$, since $W_D(S)/S\to0$. The point-start difference then equals the stationary height on the disk. First choose $M$ and the correction cutoff for the desired error probability, then $S$, then $j$. This proves assertion 2.

### 2.3. Identification and continuity

If $\gamma_1(D,E)=0$, then $R_{D,1}=R_{E,1}$ since both are one on $\star$. Formulas (4) and (5) give equality for all smaller tilts. At any such tilt write $s>0$ for the weight of an offer at the origin. With additional weights $w_i$ at $x_i$, the right derivative of the prediction with respect to $s$ is
$$
 \mathbb P\{w_i e^{-aH_{D,a}(x_i)}\le s\text{ for every }i\}.
$$
The difference quotients are bounded by one. Thus the incoming height laws agree, and §2.2 gives identical ordinary stationary heights. Theorem C of `papers/palm-v1/palm.tex` now gives $D=E$ in standard deviation units.

Here is the detail for pressure units, since the last theorem is stated in standard deviation units. Write $D=S_c D_0$ where $(S_c D_0)(x,y)=cD_0(x/\sqrt c,y/\sqrt c)$ at each time pair and $q_{D_0}(1)=1$. The inverse construction of Palm §§2–5, up to and including recovery of the relative point profile, is covariant under $S_c$. Explicitly the stationary height changes to $cH_0(\cdot/\sqrt c)$, the pressure to $p_0(c\lambda)$ and the spatial log moment rate to $F_0(c\lambda)/\sqrt c$. That construction reads $p'$ from $F$ by $2p'=(F'-F/\lambda)^2$, then the marked endpoint ratios at tilt $\lambda$ by the distant spatial average of Palm §4. In the latter average the Gaussian localization can have any fixed coefficient strictly larger than $F$ in front of $|z-Re|^2/(2R)$, by the shift and tail bounds there. Under spatial rescaling by $\sqrt c$ this coefficient and $F$ are both multiplied by $\sqrt c$. The endpoint ratios are therefore those at tilt $c\lambda$ and displacements divided by $\sqrt c$. In the last observation of Palm §5 the center $\sqrt{2p'(\lambda)}\,e$ is multiplied by $\sqrt c$ relative to tilt $c\lambda$ in $D_0$. Division of negative log ratios by $\lambda$ multiplies costs by $c$, the kinetic subtraction scales identically and removal of affine functions commutes with the change of units modulo affine functions. Thus the recovered relative single-source profile is in the given units. The final removal of the unknown linear part uses sublinear growth of the correction along the coordinate axes and works in these units too.

That profile already fixes $c$. Indeed the variance of the difference of the two corrected costs at $0$ and $ne$ tends to $2c^2$ by decorrelation of the point corrections, as in `papers/slice-v1/slice.tex` §2. Briefly, cut off an initial time $\delta$ and start each remaining trip on its own chord. In the chord frame the $L^2$ error tends to zero as $\delta\downarrow0$ by continuity and the moment bounds, uniformly in $n$. At fixed $\delta$, bounded tubes about the chords on the remaining interval are separated for large $n$. Truncate the costs and use confinement and spatial independence, then remove the truncations. This proves the covariance limit. After undoing the common $S_c$, the inverse theorem applies. This verifies the unit change without presupposing that equality of pressures fixes the point variance.

Symmetry and the triangle inequality follow from oscillation. To verify continuity uniformly over lists, use the incoming measure $\Pi_D$ of `sensitivity.tex` §2 at tilt one on profiles $u$ normalized by $\mathcal H(u)=1$ modulo integer translations. Equations (2) and the marked sampling formula give, for list weights $w$,
$$
 R_{D,1}(w)=
 \frac{\int\!\int\sup_x w(x)u(z+x)\,dz\,d\Pi_D(u)}
      {\int\!\int u(z)\,dz\,d\Pi_D(u)} .
$$
For $\mathcal H(w)=1$ the inner numerator is bounded by four and is $4$-Lipschitz in $u$ in the quotient norm. Sum the products of the cell suprema, each integrated over a difference of two unit squares. The same proof applies to the absolute difference. Weak continuity of the finite measures, tightness along converging sequences and a finite uniform approximation of this bounded Lipschitz class on compact sets give convergence uniformly in $w$. The denominator is continuous and positive, and $R$ is bounded below on this normalization. This proves continuity of $\gamma_1$. Compactness gives continuity of the inverse. In particular every test in `sensitivity.tex` is uniformly continuous for this metric. This completes Theorem 1.

For independent draws, positive probability of zero price is now exactly the existence of a common atom, by integrating the mass of singletons. This is a stronger requirement than agreement of one exponent in the absence of a uniqueness theorem.

## 3. Two equal offers, agreement, and the price at high tilt

Put
$$
 d_D(r)=R_{D,1}(\{(0,0),(re,0)\})-1
       =\mathbb E(1-e^{-H_{D,1}(re)})_+ .
$$
The second equality uses $\mathbb E e^{-H_{D,1}(re)}=1$.

**Theorem 2.** Uniformly for small $s$,
$$
             d_D(W_D(s))\asymp q_D(s).
 \tag{17}
$$
For $\epsilon\downarrow0$ let $s_D$ be any solution of $q_D(s_D)=\epsilon$, and $r_D$ the first radius with $d_D(r_D)=\epsilon$. For every fixed $a>0$,
$$
\begin{aligned}
 2\gamma_{a/\epsilon}(D,E)
 &=|\log(s_E/s_D)|+O_a(1)\\
 &=2|\log(r_E/r_D)|+O_a(1)\\
 &=|\log(p_D(1/\epsilon)/p_E(1/\epsilon))|+O_a(1).
\end{aligned}
\tag{18}
$$
Under the inputs of `strongtail.tex`, in standard deviation units this is also
$$
                 |\log(b_D/b_E)|+O_a(1)
 \tag{19}
$$
almost surely for all sufficiently small $\epsilon$, with $b_D$ read from a single ordinary observation as specified below. Bounded errors in (18)–(19) do not depend on the separation of the two scales.

**Proof.** By (15) at tilt one and $S=s$,
$\mathbb E\max(1,U(W_D(s)e))\le e^{q_D(s)/2}(1+Cq_D(s))$. This proves the upper bound. In the rescaled law $G=D^{[s]}$, the variable $H_{D,1}(W_D(s)e)$ has law $q_D(s) H_{G,q_D(s)}(e)$ by changing units in (2) and taking the derivatives just used. Along a subsequence $G\to G_*$ the height on the right before multiplication converges to $H_{G_*,0}(e)$ by §2.2.

This last variable has a positive chance to be strictly positive. Its law is symmetric by stationary increments and reflection. If it were zero almost surely, isotropy and stationary increments would give zero increments on a countable dense collection of unit segments, hence all unit segments by continuity. In the plane every displacement of length at most two is a sum of two unit vectors. The stationary height would be flat. By stationarity under evolution the field $y\mapsto\inf_x G_{*,0,1}(x,y)$ would be constant in space almost surely. Its values at far-separated sites decorrelate for bounded tests by approximation in fixed tubes and independence. A spatially constant field with this property is deterministic. Its value is finite by confinement and bounded above by a point cost with unbounded negative support, a contradiction. Testing a fixed positive interval of heights along the subsequence now proves the uniform lower bound by compactness.

No monotonicity of $d_D$ is needed. It is continuous, vanishes at zero and (17) guarantees a crossing by a uniformly small radius for small $\epsilon$. Choose $t$ with $W_D(t)=r_D$. Then $q_D(t)\asymp\epsilon$ and (1) gives $t\asymp s_D$. In particular $r_D^2\asymp\epsilon s_D$. The pressure comparison follows from (1) at $1/\epsilon$.

For the first line of (18), in original coordinates the two weight norms comparable to the predictions at tilt $a/\epsilon$ are sums of cell suprema with respective side lengths $\sqrt{\epsilon s_D}$ and $\sqrt{\epsilon s_E}$. This follows by scaling to $D^{[s_D]},E^{[s_E]}$ at tilt $a$. If $s_D\le s_E$, the first sum is at most $C(s_E/s_D)$ times the second and at least a constant times the second. Equal weights on a mesh of the smaller size in a square of the larger size attain the upper ratio up to constants. A singleton has ratio one. The dimension two gives precisely the first line of (18). Approximation by rational lists preserves the bounds.

For (19) let $\mathscr R_D(F;b)$ be the conditional agreement fraction of `strongtail.tex` at tilt one, integer noise $b$ and duration $\lceil e^{b^3}\rceil$, between spatial origins. In that construction, given the ordinary field $F$, draw two independent hidden fields by the time mass transition $P_b$ reweighted by the exponential of minus the hidden point cost and normalized to a probability. The statistic is the conditional expected fraction of time their optimizers coincide. With $L=\log(1/\epsilon)$ put
$$
 b_D=\min\{b\in\mathbb N:b\ge L,\ -\log\mathscr R_D(F;b)\ge\epsilon^{-3}\}.
$$
By `interior.tex`, Theorem 1, and `strongtail.tex`, Theorem 1, almost surely for all large integers $b$,
$$
 -\log\mathscr R_D(F;b)\asymp q_D(h_b)^{-3},\qquad
                   2b h_b=q_D(h_b)^2 .
$$
Indeed the threshold $4\pi/Q_D(2b)$ grows at most as $C b^{3\rho/(1-2\rho)}=o(b^3)$. By (1), $h/q_D(h)^2$ increases between scales within power bounds of exponents $1-2\rho,1-2\sigma>0$. Comparing to $s_D$ therefore places the first crossing between two constant multiples of $\epsilon^2/s_D$. More explicitly, below a sufficiently small multiple $q_D(h_b)/\epsilon$ is as large as required, above a sufficiently large multiple it is as small as required. The starting cutoff $L$ is negligible by (1). This proves (19) without monotonicity of the observed agreement. The two observations need no particular coupling. $\square$


### 3.1. A bound on separation under zoom

The first variation at a collapsing list contains more than the comparison (17). For $s\le1$ let $d=q_D(s)$, $w=W_D(s)$, and for a list $f=\{(x_i,f_i)\}$ containing the zero offer at zero write
$$
          f[s,D]=\{(w x_i,d f_i)\}.
$$

**Corollary 2a.** As $s\downarrow0$ one has
$$
   \frac{R_{D,1}(f[s,D])-1}{d}
        =\mathbb E\max_i(-f_i-H_{D^{[s]},0}(x_i))+o(1).
 \tag{19a}
$$
This holds uniformly over $D$ and lists in a fixed bounded set of positions and prices, of arbitrary finite cardinality. In particular the factor in (17) after division by $q_D(s)$ is
$\tfrac12\mathbb E|H_{D^{[s]},0}(e)|+o(1)$.

For every $\delta>0$ there is $c_\delta>0$ such that for every $0<s\le1$,
$$
 \left|\log\frac{q_E(s)}{q_D(s)}\right|
     +\gamma_1(D^{[s]},E^{[s]})\ \ge\ \delta
 \quad\Longrightarrow\quad
 \gamma_1(D,E)\ge c_\delta\max(q_D(s),q_E(s)).
 \tag{19b}
$$
For all sufficiently small $s$, the right side is witnessed up to a constant by a **fixed finite family** of lists $f[s,D]$ after naming the law with larger standard deviation $D$. The unscaled lists can be rational.

**Proof.** In the $s$ units put $F=D^{[s]}$, $a=d$. The left side of (19a) equals $\mathbb E(e^{aY}-1)/a$, where $Y=\max_i(-f_i-H_{F,a}(x_i))\ge0$. If all positions and prices have norm at most $K$, let $M=K+K^2/(2S)$ for $0<S<1$. Then
$$
 0\le \frac{e^{aY}-e^{a\min(Y,M)}}a
       \le e^{aM}(B_S-1)/a
$$
using (15) for $F$. For fixed $S$ the upper limit of the expected error as $a\to0$ is at most $C S^\sigma$. This is where taking $S$ small is useful. For the truncated quantity use §2.2 and bounded convergence in law. The same truncation controls the ordinary-height tail by first passing to the limit with an additional finite cutoff, then increasing that cutoff. Ordinary heights vary continuously in law with the field, either by the same stabilization argument or by choosing a vanishing tilt along each field and applying §2.2. These arguments apply also to convergent compact sets of offers in the Hausdorff distance, since the maximum of a continuous function on such sets converges under local uniform convergence. Compactness of the space of nonempty closed subsets of the bounded closed box gives the claimed uniformity. This proves (19a) and the equal-offer assertion by symmetry. The proof works in any fixed bounded change of cost units bounded away from zero.

To prove (19b) name the larger standard deviation $d=q_D(s)$. If $s$ stays away from zero the conclusion follows from Theorem 1 and compactness. Suppose $s\to0$ and all fixed rational test differences on $f[s,D]$ are $o(d)$. This follows in particular if $\gamma_1(D,E)=o(d)$, since the singleton ratio is one and (19a) bounds the predictions for $D$. Pass to a subsequence with $q_E(s)/d\to c\in[0,1]$.

If $c=0$, take the second equal offer at $we_1$ and choose $u$ with $W_E(u)=w$. Then $u/s\to\infty$ by (1), so $q_E(u)=ds/u=o(d)$. This contradicts (17). If $c>0$, pass to limits $F,G$ of $D^{[s]},E^{[s]}$. In the common units $s,w,d$ the second law tends to $S_cG$ in the notation of §2.3. Apply (19a) in these common units. The expectations of the anchored maxima on the right agree for $F,S_cG$ for every rational list. Replacing all nonanchor prices by $f_i+t$ gives $\mathbb E(X-t)_+$ with $X=\max_i(-f_i-H(x_i))$ over those offers. Its right derivative is $-\mathbb P(X>t)$. Continuity in $t$, followed by variation of the individual prices, gives the entire joint law of the heights on rational points. Thus $F=S_c G$ by §2.3. The two standard deviations at time one force $c=1$, and Theorem 1 gives convergence of the rescaled distance to zero.

For the finite assertion enumerate the rational lists containing the anchor. If there is no finite family, positive constant and upper cutoff on $s$ detecting the left side of (19b), choose examples with $s<1/j$ and differences below $d/j$ on the first $j$ lists. The preceding argument gives a contradiction. A difference of order $d$ on one of these lists gives the price bound since $R_{D,1}=1+O(d)$ there and the log ratio has oscillation at least its absolute value on this list. $\square$

In particular for $D,E$ satisfying the small tolerance comparison (33) below, an order-one separation at cost resolution $\epsilon$ requires a switching price at least of order $\epsilon$ if that separation is measured at a common time with larger standard deviation $\epsilon$. This direction of control permits separation at sufficiently small resolutions.

## 4. A deterministic alternating trip

Take $0<\epsilon<e^{-2}$, $T=\log(1/\epsilon)$, and choose $s_D,s_E$ as in Theorem 2. Interchange the names so that $s_D\le s_E$. Write
$$
 R=s_E/s_D,\qquad \eta=\log R/T,\qquad
 F=D^{[s_D]},\quad G=E^{[s_E]},\qquad v=I_F^{-1}(\eta),
 \tag{20}
$$
where $I_F$ is the Legendre dual of $p_F$ on $[0,\infty)$ and $I_F^{-1}(0)=0$. Both $\eta$ and $v$ are uniformly bounded by (1) and the pressure bounds. Fix $c_0>0$ and use
$$
 n=\left\lfloor\frac{c_0}{\epsilon T}\right\rfloor .
$$
Start and end at zero. Use $n$ copies of the following fixed block, always with independent layers and with all intermediate positions optimized jointly,
$$
       E\ (Ts_E/2),\qquad D\ (Ts_D),\qquad E\ (Ts_E/2).
 \tag{21}
$$
Let $Z$ be the resulting minimum. Consecutive $E$ pieces may be merged. There are $2n$ changes. Throughout this section the laws may vary with $\epsilon$.

**Theorem 3.** For every fixed $a>0$,
$$
 \frac{1}{nT}\log\mathbb E e^{-a Z/\epsilon}
 =p_G(a)+
 \begin{cases}
     a v,&a\le I_F'(v),\\
     p_F(a)+\eta,&a\ge I_F'(v)
 \end{cases}
 +O_a(\log T/T).
 \tag{22}
$$
Here $I_F'(0)=0$. For every fixed $1\le p<\infty$,
$$
                 \|Z+c_0v\|_{L^p}=o(1).
 \tag{23}
$$
All errors are uniform in the laws and the hitting times. The total duration is $o(1)$ and the sum of the separate axial standard deviations is $O_{c_0}(T^{\rho-1})$. For every sufficiently large **fixed** $a$, subtracting the individual pure pressures gives
$$
 \log\mathbb E e^{-aZ/\epsilon}
       - nT\big(p_F(a)+p_G(a)\big)
 =2n\gamma_{a/\epsilon}(D,E)+O_a(n\log T).
 \tag{24}
$$
In particular when $\eta$ is bounded below by a positive constant, the deterministic trip earns the full leading reward allowed by the harmonic switching bound. The early choice of the layer and the prescribed point endpoint in (21) cost nothing at this order.

### 4.1. Upper bound on the moment

Use cost unit $\epsilon$ and space unit $\sqrt{\epsilon s_D}$. A middle slab has kernel $F_{0,T}(x,y)$. An exterior slab of native length $l=T/2$ or $T$ has kernel $G_{0,l}(x/\sqrt R,y/\sqrt R)$. Native length means duration in that law's chosen time unit. Write $Y=-Z/\epsilon$. Partition the common space into squares $C_i^R$ of side $\sqrt R$ centered at $\sqrt R\,i$, $i\in\mathbb Z^2$. For a slab $B$ form the nonnegative matrix
$$
 M_B(a)_{ij}=\mathbb E\sup_{x\in C_i^R,\ y\in C_j^R}e^{-a B(x,y)} .
$$
Summing over the cell sequences and using independence bounds $\mathbb E e^{aY}$ by the product of the maximum row sums. This relaxation keeps the two endpoint cells of each layer and drops the requirement of identical positions inside each shared cell. By (9) the row bound for an exterior layer is $C_a e^{l p_G(a)}$.

For a middle slab let $\lambda\ge a$ in a fixed compact positive interval. Cover its starting square by at most $CR$ unit cells. For each of these, sum (9) over all unit end cells meeting the target square. Their distance from the starting cell is at least $(\sqrt R(|i-j|-3)-3)_+$. The Gaussian sum absorbs the factor $1/T$ and retains half the Gaussian decay. Thus
$$
 M_F(a)_{ij}
 \le M_F(\lambda)_{ij}^{a/\lambda}
 \le \left(C R e^{T p_F(\lambda)}
       e^{-cR(|i-j|-6)_+^2/T}\right)^{a/\lambda}.
 \tag{25}
$$
Summing costs at most another $C_a(1+T)$ factor for the indicated range of $\lambda$. This proves
$$
 \frac{\log\mathbb E e^{aY}}{nT}
 \le p_G(a)+\frac{a}{\lambda}(p_F(\lambda)+\eta)
                 +O_a(\log T/T).
 \tag{26}
$$
The minimum uses $\lambda=\max(a,I_F'(v))$. Indeed the derivative of $(p_F(\lambda)+\eta)/\lambda$ has sign equal to that of $\lambda p_F'(\lambda)-p_F(\lambda)-\eta$. The chosen $\lambda$ stays in the required compact interval by the uniform pressure estimates. This proves the claimed upper bound.

### 4.2. Lower bound on the moment

We use the point estimates of Wedges, Theorem A. For $r$ in a compact subinterval of $(0,\infty)$,
$$
 \mathbb P\{F_{0,T}(0,0)\le-Tr\}\asymp T^{-3/2}e^{-T I_F(r)},
 \qquad
 \mathbb E e^{-aG_{0,l}(x,y)}
 \asymp l^{-1}e^{l p_G(a)-a|x-y|^2/(2l)} .
 \tag{27}
$$
The first lower bound still holds with paths restricted to a disk of radius $C_*T$ about the point. In fact a path leaving the disk while achieving that price has a cut on its boundary. The two pieces have total displacement at least $2C_*T$. The extension estimate of Bridges §2, equation for two space-time windows, bounds the expected supremum of $e^{-2D}$ from a unit spatial cell to another at distance $d$, for endpoint times in prescribed unit time windows in $[0,T]$, by $C\exp(CT-c d^2/(T+C))$. Cover the boundary and cut time by polynomially many windows. Cauchy–Schwarz on the two pieces and Markov's inequality give a bound $C(1+T)^C\exp(CT-c C_*^2T)$ for this event. Take $C_*$ large compared with the compact range of rates in (27).

In each middle slab use test points in a fixed disk of radius $\sqrt R$ about zero, at mutual distances greater than $2C_*T+1$. We can use at least $c\max(1,R/T^2)$ such points. At each point request the confined crossing from it to itself of cost at most $-Tr$. By spatial independence the chance of at least one success is at least
$$
             \exp\{-T(I_F(r)-\eta)_+-C\log T\}.
 \tag{28}
$$
This follows from $1-(1-p)^N\ge(1-e^{-1})\min(1,Np)$. Choose the first success in each middle slab. Given these choices the $G$ pieces can connect zero to the chosen point and back to zero in each block. This is a legitimate trial in the original optimization. The two connecting displacements have length at most one in $G$ units and these layers are independent of all choices. Use (27) for both halves, multiply and take logarithms. We obtain
$$
 \frac{\log\mathbb E e^{aY}}{nT}
 \ge p_G(a)+a r-(I_F(r)-\eta)_+-O_a(\log T/T).
 \tag{29}
$$
Take $r=\max(v,p_F'(a))$, which lies in a fixed compact positive interval. The result is the upper value of (26), proving (22). The proof accommodates arbitrarily small $\eta$, including $R=1$.

### 4.3. Ordinary cost and the switching bound

We first bound the probability of $Y/(nT)>v+\delta$ for fixed $\delta>0$. Uniformly for the normalized laws, $p_F(a)/a$ and $p_G(a)/a$ tend to zero with $a$ by (1) and pressure scaling. In the first branch of (22) the middle contribution divided by $a$ equals $v$. In the second it is at most $p_F'(a)$, which tends uniformly to zero by the convex bound $p_F'(a)\le p_F(2a)/a$. Choose $a$ small and fixed and apply Markov's inequality. This gives convergence to zero, with exponential bounds in $nT$ and uniform integrability of every fixed power of the positive part.

For the other direction, if $v\ge\delta$, apply the confined tests with $r=v-\delta/2$. The gap $\eta-I_F(r)$ is bounded below by a positive constant depending on $\delta$ by strict convexity and uniformity on compact positive arguments. The failure probability in a slab is at most $\exp(-\exp(c_\delta T))$ for large $T$, by the packing proof of (28). Since $n\le c_0 e^T$, all succeed with probability tending to one. The total absolute connector cost divided by $nT$ tends to zero in every fixed moment on this event. Indeed conditional on the choices, each connector has norm at most $C_p(T^\rho+1)$ by shear and (1). When $v<\delta$, simply use zero at every interface. The norm of the resulting trial cost divided by $nT$ is $O_p(T^{\rho-1})$. This last trial also controls the negative part of $Y/(nT)$ in all cases. These estimates prove $Y/(nT)-v\to0$ in every fixed moment. Since $\epsilon nT\to c_0$, (23) follows.

For the duration, $s_D,s_E\le C\epsilon^{1/\rho}$ by (1). Therefore $nT(s_D+s_E)\le C c_0\epsilon^{1/\rho-1}$. Each pure slab has standard deviation at most $C\epsilon T^\rho$. The same bounds hold if adjacent halves of $E$ are merged.

For (24) take $a$ above the uniform upper bound for $I_F'(v)$ and use (18). To see the matching upper bound directly, take any trip starting and ending in $E$ with at most $2n$ switches, whose layer choices and durations are specified before the corresponding draws. Multiply its terminal weight by the compensation $\exp(-\sum_j l_j p_{D_j}(a/\epsilon))$ using actual durations $l_j$. The successive ratios of compensated harmonic weights using the current law on both sides have conditional mean one. Their product telescopes except for the changes of law. Across each pair of changes the two ratios multiply to at most $\exp(2\gamma_{a/\epsilon})$. The terminal point weight is bounded by the terminal harmonic weight. This gives the upper bound $\exp(2n\gamma_{a/\epsilon})$ on the expected compensated weight for any fixed finite number of steps. For (21) the compensation is deterministic and is exactly the one in (24). This proves Theorem 3.


## 5. The same difference from distant offers and from the two-layer experiment

### 5.1. A signed identity using only two equal offers

Now use pressure-one units. Put
$$
 C_D(r)=2-R_{D,1}(\{(0,0),(re,0)\}),\quad
 m_D=-\lim_{r\to\infty}\frac{\log C_D(r)}r,\quad
 \ell_D=-\log(1/2-m_D^2).
$$
For $j\ge0$ let $D_j$ be the field in time unit $1/p_D(2^j)$, cost unit $2^{-j}$ and the corresponding space unit. It is pressure normalized. This is the backward change of scale by a factor two in **cost**.

**Corollary 4.** For every $N$,
$$
 \log\frac{p_D(2^N)}{p_E(2^N)}
        =\sum_{j=1}^N(\ell_{D_j}-\ell_{E_j}).
 \tag{30}
$$
In particular for laws with small-time powers $k_D<k_E$, at a positive lower density of these scales the two equal offers give **strictly larger** harmonic weight for $D_j$ than $E_j$ at every sufficiently large separation. One threshold works throughout that set of scales, with no stationarity assumption.

**Proof.** By (2), $C_D(r)=\mathbb E\min(1,e^{-H(re)})$. Under the probability with density proportional to $e^{-H(re)/2}$ one has $H(re)/r\to0$ in probability. Indeed (6) gives the exponential rates for the two neighboring moment parameters and the rate function $b\mapsto-\sqrt{2b(1-b)(1-p_D(b)-p_D(1-b))}$ has derivative zero at $1/2$ by symmetry. Exponential Markov bounds with small fixed positive and negative changes of parameter prove the claim. In this probability the remaining factor $e^{-|H(re)|/2}$ has expectation with logarithm $o(r)$, by restriction to $|H(re)|\le\delta r$ and then $\delta\downarrow0$. Thus $m_D^2=1/2-p_D(1/2)$. The identity follows by telescoping $p_{D_j}(1/2)=p_D(2^{j-1})/p_D(2^j)$.

Under the power hypothesis the left side divided by $N$ tends to $b=(\log 2)(1/k_D-1/k_E)$ by (1). The summands are uniformly bounded. On a set of lower density at least $c b$, one has $\ell_{D_j}-\ell_{E_j}\ge b/2$. There $m_{D_j}-m_{E_j}\ge c b$ since $\ell$ has bounded derivative as a function of $m$ on the compact range. The uniform estimate (30a) proved next gives $C_{D_j}(r)\le e^{-c' b r} C_{E_j}(r)$ at every $r\ge C(1+b^{-1}\log(2+b^{-1}))$. This proves the claimed order. At the first integer above the threshold, the harmonic weight difference and hence $\gamma_1$ are at least $c\exp(-C(1+b^{-1}\log(2+b^{-1})))$, again by (30a). $\square$

Consequently it suffices to obtain the opposite weak order along arbitrarily large separations at all but a zero-density set of the cost scales of one extremal pair. There is no need to compare arbitrary charges, prove identification of the two laws, or differentiate an estimated tail. Formula (30) specifies which direction matters. Its absolute value is $2\gamma_{2^N}(D,E)+O(1)$.

### 5.1a. The pointwise exponents from one sequence of two-offer tests

There is a direct version for the $\kappa_\pm$ in the question. It avoids substituting uniform indices for pointwise exponents. First, uniformly in pressure-one units and $r\ge2$,
$$
     \left|-\log C_D(r)-m_D r\right|\le C\log(2+r).
 \tag{30a}
$$
In this subsection $m_D$ is the spatial rate of §5.1. For the upper bound on $C_D(r)$ use $C_D(r)\le\mathbb E U(re)^{1/2}$ and the covariance series estimate of `sides.tex` §2, with both sets singletons and both powers $1/2$. In detail that estimate bounds the moment by
$$
 C\sum_{j\ge0}(1+j)^{-1}
           \exp\left(-j d-\frac{r^2}{8(j+C)}\right),
 \qquad d=1-2p_D(1/2).
$$
The constants here are uniform. The series estimate uses the unit-window bounds at fixed tilts, disjoint occurrence, the normalized cell sum equal to one, and the mass and integral bounds on $\Pi_D$ of §2.3. Also $d$ is bounded away from zero by compactness and strict convexity. Up to $j=K r$ complete the square in the exponent using $2\sqrt{d/8}=m_D$, and beyond this cutoff use the geometric tail with $K$ large.

For the other direction the incoming profile supplies a common start of weight one. Take the destinations $\pm re/2$ and evolve for time $t$. By (3), testing this start and using positive association in the fresh field gives
$$
 C_D(r)\ \ge\ e^{-t-r^2/(8t)}
            \mathbb E\min(e^{-X},e^{-X'}),
$$
where $X,X'$ are **independent** copies of the axial cost at $t$. Indeed integrate simultaneous exceedance probabilities of the two weights. The lower product bound follows by association of the Gaussian metric's monotone costs, passed to directed limits as in `sides.tex`. The kinetic terms agree. Set $u=p_D'(1/2)$ and require both point costs to be at most $-tu$. Equation (27) gives
$$
 \mathbb E\min(e^{-X},e^{-X'})
       \ge c t^{-3} e^{t(u-2I_D(u))}
       = c t^{-3} e^{2t p_D(1/2)} .
$$
Choose $t=r/\sqrt{8d}$ for large $r$. Compactness and positivity handle bounded $r$. This proves (30a) without requiring uniform asymptotics for the leading coefficient of (6).

Consequently, for all sufficiently large integers $r$ the statistic
$$
  L_r(D)=-\log\left(\tfrac12-
               \left(\frac{\log C_D(r)}r\right)^2\right)
$$
is well defined and differs from $\ell_D$ by $O(\log r/r)$ uniformly. The margin inside the logarithm follows from $\inf_D p_D(1/2)>0$. For instance this gives the quantitative modulus
$$
    |\ell_D-\ell_E|\le C\frac{\log\log(1/\gamma)}{\log(1/\gamma)},
      \qquad 0<\gamma=\gamma_1(D,E)\ll1 .
 \tag{30b}
$$
Indeed $|C_D(r)-C_E(r)|\le C\gamma$ by the singleton normalization. Take $r$ the integer part of a sufficiently small fixed multiple of $\log(1/\gamma)$. By (30a) both overlaps exceed $\sqrt\gamma$ for small $\gamma$, giving (30b).

**Corollary 4a.** The following procedure uses one original microscopic model. At distance $e^x$ choose a standard deviation normalized limit law $G_x$ at distance $o(1)$ from the law of the microscopic rescaled field as $x\to\infty$, in any metric for local weak convergence at positive time gaps. Such choices exist by relative compactness and the definition of the limit set. For example take a nearest member of that compact set. Let $D(x)$ be its pressure-one normalization. Starting at any sufficiently large $x_0$, take
$$
        D_j=D(x_j),\qquad x_{j+1}=x_j+\ell_{D_j}.
$$
Here the sequence runs **forward** in scale. For a bounded real sequence $y_J$ write $\mathrm{osc}_\infty y=\limsup y_J-\liminf y_J$. Then
$$
 \boxed{\displaystyle
 (\log 2)\left(\frac1{\kappa_-}-\frac1{\kappa_+}\right)
   =\mathrm{osc}_\infty\!\left(\frac1J\sum_{j<J}\ell_{D_j}\right)
   =\lim_{r\to\infty}\mathrm{osc}_\infty\!
                 \left(\frac1J\sum_{j<J}L_r(D_j)\right).}
 \tag{30c}
$$
The error at finite $r$ in the second equality is at most $C\log r/r$. Thus it suffices to prove convergence of the averages for an unbounded sequence of single equal-offer separations. The choice of the approximating laws is immaterial to the formula.

**Proof.** Write $c(G)=1/p_G^{-1}(1)$ and $y(x)=\log a(e^x)+\log c(G_x)$. The corrections $\log c(G_x)$ are bounded. For any sequence $x\to\infty$ with $G_x\to G$ and $t_x\to t\in(0,\infty)$, local convergence and convergence of second moments give
$$
 \frac{a(t_x e^x)}{a(e^x)}\longrightarrow q_G(t),
 \qquad G_{x+\log t_x}\longrightarrow G^{[t]} .
$$
The second assertion uses the same microscopic metric viewed in the new units. Thus
$$
 e^{y(x+\log t_x)-y(x)}
 \ \longrightarrow\ \frac{q_G(t)c(G^{[t]})}{c(G)}
                     =\frac{1}{c(G)p_G^{-1}(1/t)} .
$$
For $t_x=\exp(\ell_{D(x)})$, one has $t=1/p_G(1/(2c(G)))$ by continuity, so the limit equals two. Since $\ell$ is bounded above and bounded away from zero, compactness yields $y(x_j)=j\log2+o(j)$. On every interval $[x_j,x_{j+1}]$ the oscillation of $\log a(e^x)$ is bounded by the growth bounds. These intervals exhaust the tail and have bounded lengths. The pointwise upper and lower limits of $\log a(e^x)/x$ are therefore those of $j\log2/x_j$, also when restricted to integer distances. Telescoping the definition of $x_j$ gives the first equality of (30c). The uniform estimate (30a) gives the second. $\square$

The recursion requires the limiting rate $\ell$, which can itself be read from the two-offer tests by §5.1. One may also take steps $L_{r_j}(D_j)$ for any prescribed integers $r_j\to\infty$ starting sufficiently large. The proof is unchanged because the step errors tend uniformly to zero. Formula (30c) makes no assertion that these averages converge.

**A version using only finite microscopic measurements.** For each sufficiently large fixed integer $r$ one can use a fixed finite collection of bounded expectations in the original metric, in addition to the given units $a(n),w(n)$. This avoids the selection of $G_x$. There is a statistic $\widehat L_r(x)$ from those expectations such that, if $x_{j+1}=x_j+\widehat L_r(x_j)$, then
$$
 \left|(\log 2)\left(\frac1{\kappa_-}-\frac1{\kappa_+}\right)
   -\mathrm{osc}_\infty\!\left(\frac1J\sum_{j<J}\widehat L_r(x_j)\right)\right|
                 \le C\frac{\log r}{r}.
 \tag{30d}
$$
This gives a sufficient criterion involving just one deterministic sequence per fixed resolution, with no law comparison.

Here are construction details. In the following choices all approximation tolerances may depend on $r$ and the compact family. First approximate $b=1/c(G)$ on the standard deviation normalized family by a finite positive grid on an interval strictly bracketing the possible $b$. Choose the grid point whose estimate of $p_G$ is nearest to one. Estimate the pressures on this grid by
$$
            S^{-1}\log\mathbb E\min(B,e^{-u G_{0,S}(0,0)})
$$
at grid points $u$. By (27) choose $S$ sufficiently large and then $B$ sufficiently large using (27) at twice each tilt for the truncation. Compactness, strict increase and continuity of pressure guarantee any prescribed accuracy for $b$ with fine enough grid and small enough estimation errors. This remains true for all sufficiently late microscopic fields relative to their $G_x$, since each bounded expectation is continuous at the limits. Use a fixed rule for ties.

For each grid value $u$, in the field $uG(x/\sqrt u,y/\sqrt u)$ at each time pair, estimate the ratio (2) at tilt one for the equal offers at $0,re$. The ratio depends continuously on $G,u$ by (14), or by §2.3. More explicitly use a sufficiently large fixed time $S'$ in (2), uniformly by (14) and reversal. Restrict the integral to a large box by (9), clip the two integrands at a large fixed bound by the second moment estimate at tilt two, then replace the integrals by finite Riemann sums. In these approximations one can make the absolute errors arbitrarily small at fixed $S'$ and the denominator stays bounded below. Uniformity of the last approximation follows from local tightness and boundedness after clipping. All terms now involve finitely many bounded continuous functions of one or two point costs. Apply these same prescriptions to the actual rescaled microscopic field at $e^x$, with its axial length subtracted. These finite expectations differ from their $G_x$ values by $o(1)$ as $x\to\infty$, by the subsequence criterion.

Use the resulting two-offer ratio in $L_r$. The minimum of the exact overlap on the compact family is positive for fixed $r$ and the logarithms have strictly positive arguments. Thus the grid and the estimates can be chosen to give $|\widehat L_r(x)-L_r(D(x))|\le1/r$ for all sufficiently large $x$. To cover early scales, assign a fixed positive default if the logarithms are undefined and clip the output to a fixed compact positive interval containing all exact $\ell$ in its interior.

Finally for $t$ in a fixed compact positive interval the change of $y$ in the proof of (30c) is, uniformly,
$$
  y(x+\log t)-y(x)
           =-\log\!\big(c(G_x)p_{G_x}^{-1}(1/t)\big)+o(1).
$$
The main term is uniformly Lipschitz in $\log t$ since the pressures have derivatives bounded away from zero on the relevant compact tilt interval. Thus along the new recursion each increment is $\log2+O(\log r/r)+o(1)$, where the last error tends to zero as $j\to\infty$ at fixed $r$. Summing gives $\log a(e^{x_J})=J(\log2+O(\log r/r)+o(1))$. Since $x_J/J$ stays in a compact positive interval, taking reciprocals and using the bounded mesh in log distance proves (30d). The constants and finite grids are existential. This construction needs no passage from convergence in law to convergence of unbounded microscopic Laplace transforms.

### 5.2. Comparison with the ordinary two-layer saving

Return to standard deviation units and (20). Use the exact experiments $A_h,B_h$ of `twolayers.tex` with exterior $E$, filling $D$ and
$$
 h=T s_D,\quad L_h=\log(1/h),\qquad \theta=1+L_h^{-1/2}.
$$
Thus the trip is from zero to zero in time two, with its middle interval of length $h$ removed. $A_h$ is expected cost with kinetic filling minus expected cost with random filling. $B_h$ is the latter expectation minus the expected cost with the better of two independent fillings and the same exterior. Using the notation of (19) and (21), one has
$$
\begin{aligned}
 \frac{(\log 2)(\theta A_h-A_{\theta h})}{(\theta-1)T B_h}
 &= I_F\big((-\mathbb E Z/c_0)_+\big)+o(1)\\
 &=\frac{2\gamma_{a/\epsilon}(D,E)}T+o(1)\\
 &=\frac{|\log b_D-\log b_E|}T+o(1)
 =\eta+o(1).
\end{aligned}
\tag{31}
$$
The deterministic errors are uniform. The observation statement is almost sure for fixed original laws. On a sequence of different law pairs and integer $T$ it holds almost surely as well by the uniform summable failure bound of `strongtail.tex` summed first over integers $b\ge T$ and then over $T$.

To check the first equality, let $H\ge h$ be the first time with $q_E(H)=\max(q_E(h),q_D(h))$. The estimates before the final supremum in `twolayers.tex` §3 give the left side of (31) equal to $\log(H/h)/T+o(1)$, since $L_h\asymp T$. We have
$$
                 \log(H/h)=\log(s_E/s_D)+O(\log T).
$$
Indeed when $q_D(h)>q_E(h)$, $q_E(H)/q_E(s_E)=q_D(h)/\epsilon$ is between $cT^\sigma$ and $CT^\rho$. Thus $H/s_E$ is between fixed powers of $T$ by (1). Otherwise $q_E(h)\ge cT^\sigma\epsilon$ implies $s_E\le C h$ for large $T$ and $H=h$. The conclusion now follows from (18), (19), (23) and uniform continuity of the rates on bounded velocity intervals. At zero, uniform continuity follows also from convexity, $I_F(0)=0$ and the uniform bound at one.

In particular for the extremal pair with the lower power inside,
$$
 \lim_{\epsilon\downarrow0} I_F\big((-\mathbb E Z/c_0)_+\big)
 =\lim_{\epsilon\downarrow0}\frac{2\gamma_{1/\epsilon}(D,E)}{T}
 =\frac1{k_-}-\frac1{k_+}.
 \tag{32}
$$
The same limit holds taking the supremum over all pairs. Indeed the uniform bounds with slightly widened indices give the upper bound on $\log(s_E/s_D)/T$ and the extremal pair gives the lower bound. The factor between (32) and $1-k_-/k_+$ in `twolayers.tex` is explained by $L_h/T\to1/k_-$.

### 5.3. A deterministic test at tilt one with a single short run

Use pressure-one units for both laws in this subsection. Keep (20) and let $C(y)$ be the minimum for just **one** block (21) from zero to $y$, with no constraints at the two internal joins. Its duration is $\Delta=T(s_D+s_E)$. Write
$$
 g=\log\mathbb E e^{-C(0)}-\Delta .
$$

**Corollary 4b.** The log gain for this block at tilt one satisfies
$$
       \frac{g}{\epsilon T}=v+o(1),\qquad
       I_F\big((g/(\epsilon T))_+\big)=\eta+o(1).
 \tag{32a}
$$
In particular the supremum of the last rate over pairs tends to $1/k_--1/k_+$. The single number $g$ is a sharp lower bound for insertion into *any independent exterior* with a common joining point. More precisely, for nonnegative weights $u,w$ at the two faces, independent of the block, one has conditionally on those weights
$$
 \mathbb E\left[\sup_{x,y}u(x)e^{-C(x,y)-\Delta}w(y)\mid u,w\right]
                 \ \ge\ e^g \sup_x u(x)w(x),
 \tag{32b}
$$
where $C(x,y)$ uses start $x$ instead of zero. It suffices to take finite offers or continuous weights with finite suprema. Equality holds for single offers both at zero. Thus one may test the index gap by the best constant in a one-sided comparison with the identity operation, using two changes of law. No adaptive choice enters this comparison.

For a trip from zero with free endpoint take $m=\lfloor e^T\rfloor$ consecutive blocks followed by pure $E$ up to time $N=4m^2$. The starting and ending laws are $E$. There are exactly $\sqrt N$ deterministic changes, all by time $m\Delta=o(1)$. Write $\widehat Z_N$ for its cost. Then
$$
 \frac{\log\mathbb E e^{-\widehat Z_N}-N}{T}=v+o(1).
 \tag{32c}
$$
The errors in (32a) and (32c) are uniform. In particular uniform equality of the indices is equivalent to an $o(\log N)$ excess in (32c) uniformly over the pairs. The time mesh here can shrink.

There is also a **fixed mesh** consequence. If the two small-time powers are $k_D<k_E$, then on every sufficiently fine mesh $1/b$, $b$ an integer, one step of $D$ per excursion suffices. For all sufficiently large integers $N$ one can prescribe $\lfloor(\sqrt N)/2\rfloor$ such excursions, starting and ending the trip in $E$, with the lengths of all the $E$ runs tending to infinity. The log moment at tilt one is at least
$$
                      N+c(D,E,b)\sqrt N-O(1),\qquad c(D,E,b)>0 .
 \tag{32d}
$$
In particular the sparse-switch upper bound on **every fixed rational refinement** for a common positive proportion of extremal pairs would suffice even if imposed only on deterministic schedules with isolated single steps of the inserted law. This statement concerns refinements of the unit mesh in `switchcost.tex`. The length of a $D$ run in (32d) can be much smaller than one.

**Proof.** The bounds of §§4.1–4.3 for $Y/(nT)$ hold for one block, and also for $n=m$. The matrix bound permits a free final endpoint since the final row sum already includes every end cell. For the ordinary lower bound the possible union of $m$ failure events still has probability tending to zero. Thus $-\mathbb E C(0)/(\epsilon T)=v+o(1)$, giving the lower bound on $g$ by Jensen since $\Delta=o(\epsilon T)$. For the reverse bound use any fixed small $a>0$, then $\epsilon<a$. Concavity of $x^{\epsilon/a}$ and (26) give
$$
 \frac{\log\mathbb E e^{-C(0)}}{\epsilon T}
 \le \frac{p_G(a)}a+\inf_{\lambda\ge a}
          \frac{p_F(\lambda)+\eta}{\lambda}
          +O_a(\log T/T).
$$
The right side is at most $v+p_G(a)/a+p_F'(a)+O_a(\log T/T)$ by §4.3. Send $T$ to infinity and then $a$ to zero. The same proof gives the upper bound with $C(0)$ replaced by the free minimum for $m$ blocks and the denominator multiplied by $m$. This proves (32a) by uniform continuity of the rates. For (32b) simply test $y=x$ at any fixed $x$, take expectation using translation invariance and then take the supremum. Continuous weights permit a countable dense set.

Here are the needed free-end bounds. For $t\ge1$ put $u_t(y)=e^{-E_{0,t}(0,y)-t}$. Uniformly,
$$
                     c\le \mathbb E\sup_y u_t(y)\le C .
$$
The upper bound follows from (9). For the lower bound, (27) gives $\mathbb E\int u_t\ge c$ by integrating the Gaussian factor. Wedges §3, the drift bound for $\mathcal B$ on a point input, gives $\mathbb E\mathcal B(u_t)\le C$. Now $\int u_t\le\mathcal H(u_t)\le\sqrt{\mathcal B(u_t)\sup u_t}$ and Cauchy–Schwarz gives the result.

Remove $m$ independent copies of the block from a deterministic schedule, leaving a pure $E$ trip of time $N-m\Delta\ge1$. Conditional on this trip's layers choose an optimizing path for it and insert the blocks from each prescribed joining position back to the same position. By (32b) or direct independence this gives a compensated expected weight at least $c e^{mg}$. The argument also works with approximate optimizers chosen from a countable set. For the consecutive schedule of (32c) this proves the required lower bound.

To prove its upper bound write $C_m(y)$ for the cost of the consecutive blocks and $d=m\Delta$. By (9), conditional on the blocks, the expected compensated weight after the remaining $E$ layer is at most $C e^{-d}\mathcal H(e^{-C_m})$. For $i\in\mathbb Z^2$, joint shear by velocity $i/d$ in every slab yields, as processes in $z$,
$$
       C_m(i+z)\ \overset{\rm law}{=}\ C_m(z)+|i|^2/(2d)+i\cdot z/d .
$$
Indeed the kinetic cross terms telescope for every choice of intermediate positions. For $|i|\ge4$ the two added terms sum to at least $|i|^2/(4d)$ on $C_0$. Summing this Gaussian bound and treating the finitely many other cells by the free maximum gives
$$
       \mathbb E\mathcal H(e^{-C_m})\le C\mathbb E\sup_y e^{-C_m(y)}
          \qquad(d\le1).
$$
Use the free version of (26) as above, with $m\epsilon\to1$. This proves (32c).

Finally for any sufficiently small $h>0$ one may choose $s_D\to0$ solving
$h=s_D\log(1/q_D(s_D))$ by continuity and (1). Set $\epsilon=q_D(s_D)$ and take $s_E$ as before. Under the strict power ordering, $s_D<s_E$ and $\eta\to 1/k_D-1/k_E>0$. Hence $g>0$ for all such choices at small $h$. Set $h=1/b$. Place the $D$ runs of this length at evenly spaced mesh positions, rounding their starting times down to the mesh. For large $N$ each has room for the two adjacent $E$ pieces of (21). The artificial cuts inside the $E$ runs need not be mesh times, by independent composition. Removing the blocks as above gives (32d), for instance with $c(D,E,b)=g/2$. For a positive-measure family of strict extremal pairs a single integer $b$ works on a positive-measure subset by countability, using the measurable gains for these prescribed schedules. $\square$

## 6. Locality in the space of laws and a microscopic lower bound

**Theorem 5.** Let $\delta>0$ be arbitrarily small. Restrict pairs in (21) by
$$
 \gamma_1(\bar D,\bar E)<\delta,\qquad
 |F^{\bar D}_1(P)-F^{\bar E}_1(P)|<\delta\quad(P\in\mathcal P),
 \tag{33}
$$
where bars denote pressure normalization and $\mathcal P$ is any fixed finite list of `sensitivity.tex` tests. Such a test is the expected minimum over the specified pairs of offers at the two ends of a unit layer, also allowing a deterministic cap. If $k_-<k_+$, there exist a **fixed pair** satisfying (33), a fixed finite $c_0$ and integers $T_i\to\infty$ with
$$
                       \mathbb P(Z<-1)\longrightarrow1 .
 \tag{34}
$$
For every large integer $T$ one can obtain the same bound, with error tending uniformly to zero, by choosing from finitely many such pairs. If $k_-=k_+$ then for every fixed $c_0$ the costs tend to zero in every fixed moment uniformly over all pairs.

**Proof.** Here the common microscopic origin matters. The standard deviation normalized limit set is connected. In fact the original field viewed at real distance $n$ varies continuously in law on compact sets at positive time gaps, by continuity of passage times, $a(n)$ and the spatial units. Its relatively compact tails have nested compact connected closures. Their intersection is the family. To see the connectedness assertion directly, a separation of the intersection by disjoint open neighborhoods would eventually cover a whole compact tail closure by nested compactness, contradicting connectedness of this closure. The same family is obtained using integer distances by the convergence of scale ratios for multipliers tending to one and field tightness.

Take fixed extreme laws in standard deviation units. By continuity of the change of units, Theorem 1 and continuity of the finite tests, they are joined by a finite chain $D^0,\ldots,D^J$ whose neighboring pairs satisfy (33). Indeed the set reachable by finite steps in this open symmetric relation containing the diagonal and its complement are both open. Use the same choice of hitting time for each vertex wherever it occurs. For every sufficiently large $T$,
$$
 \sum_{i=1}^J |\log(s_{D^i}/s_{D^{i-1}})|
 \ge \tfrac12 T(1/k_- -1/k_+).
$$
One edge has $\eta\ge(1/k_- -1/k_+)/(2J)$. Consequently $v$ on this edge is bounded away from zero uniformly. Choose $c_0$ so $c_0v\ge2$ there. Equation (23) proves the varying-pair assertion. A subsequence fixes the edge and its orientation. Conversely the uniform upper bound in (32) makes $v=o(1)$ uniformly in the equal-index case. $\square$

The tolerance in (33) is fixed before $T\to\infty$. This result makes no assertion that a large effect survives a tolerance exponentially small in $T$. In particular the elementary harmonic upper bound at tilt one still allows (34), since $n$ grows like $e^T/T$.


### 6.1. Three consecutive trips on the original metric

There is a shorter test for the obstruction in (34). It uses **the same physical positions at the joins**, only three passage times per offer, and one unmodified realization of $\sigma(f*\mathcal W)$. It does not need independence across the joins. Normalize the time constant to one, write $\tau$ for passage time and $w(M)=\sqrt{M a(M)}$.

Fix an integer $T\ge2$ and $\epsilon=e^{-T}$. Take two large distances $M_1,M_2$, with $M_1\le M_2$, $w(M_1)\le w(M_2)$ and $a(M_1)\le a(M_2)$. For each $i$ take any $l_i\in(0,M_i)$ satisfying
$$
          a(l_i)=\epsilon a(M_i),\qquad s_i=l_i/M_i .
$$
These distances exist by continuity. Require $s_1\le s_2$. The set of choices is nonempty since equal distances are allowed. Use the actual distances
$$
       d=T l_1,\qquad g=T l_2/2,
$$
and the following finite set of transverse sites,
$$
 \mathcal X=\{T^2 w(l_1)j:j\in\mathbb Z^2,\quad
                               T^2 |j|\le \sqrt{s_2/s_1}\}.
 \tag{35}
$$
Use longitudinal coordinates $0,g,g+d,2g+d$. For $x\in\mathcal X$ define
$$
\begin{aligned}
 P(x)&=\tau((0,0),(g,x))+\tau((g+d,x),(2g+d,0))-2g,\\
 Q(x)&=\tau((g,x),(g+d,x))-d,\\
 J&=\frac1T \min_{x\in\mathcal X}
             \left(\frac{P(x)}{a(l_2)}+\frac{Q(x)}{a(l_1)}\right).
\end{aligned}
\tag{36}
$$
The minimum uses ordinary unrestricted passage times. Paths need not stay on their side of a cut. Define $b(z)=\min(1,(-z)_+)$ and
$$
 \mathcal J_T=\lim_{N\to\infty}
    \sup_{\text{choices above with } M_2\ge M_1\ge N}\mathbb E b(J).
 \tag{37}
$$
This limit exists by monotonicity in $N$.

**Theorem 6.** Under the inputs of Theorem 3 and the one-model scaling and index correspondence,
$$
       k_-=k_+ \quad\Longleftrightarrow\quad
       \liminf_{T\to\infty}\mathcal J_T=0 .
 \tag{38}
$$
In the equal case $\mathcal J_T\to0$. In the unequal case one can impose $M_2/M_1\to\infty$ in the inner limit and still get a uniform positive lower bound for all large $T$. One may also require the two normalized field laws at $M_1,M_2$ to be arbitrarily close in any **fixed** finite list of continuous bounded observations, with the tolerance fixed before $T\to\infty$.

**Proof.** Two facts eliminate the need for any independence in the longitudinal direction. First, all offers in (35) have $|x|\le w(l_2)$ since
$$
 w(l_1)\sqrt{s_2/s_1}=w(l_2)\,w(M_1)/w(M_2).
$$
Second, changing the first summand in a minimum by at most $u$ at every offer changes its value by at most $u$. In particular
$$
 \left|J-\frac{\min_{\mathcal X}Q(x)}{T a(l_1)}\right|
       \le \frac{\sup_{|x|\le w(l_2)}|P(x)|}{T a(l_2)}.
 \tag{39}
$$
At fixed $T$, as both large distances tend to infinity so do both $l_i$ by the absolute growth bounds. On subsequences the two outer fields, each viewed at $l_2$, converge marginally to directed fields. This uses stationarity for the shifted origins and local uniform convergence. The two suprema of the individual absolute corrections divided by $a(l_2)$ are thus bounded in the limit in $L^1$ by $C(1+T^\rho)$, using (1) and the simultaneous correction estimate in units of $T/2$. Here the kinetic cost to any site in the unit disk is at most $1/T$. For (39) one only needs the expectation of the right side clipped at one, so convergence of unbounded microscopic moments is unnecessary. The error in (37) from dropping $P$ is at most $C T^{\rho-1}$.

Pass along subsequences with limits $D,E$ at $M_1,M_2$ and $s_1\to s_D,\ s_2\to s_E$. For fixed $T$ the power bounds keep these ratios in a compact subset of $(0,1]$. Convergence of second moments gives $q_D(s_D)=q_E(s_E)=\epsilon$. The field at $l_1$ converges in law to $F=D^{[s_D]}$. The middle costs in (39), divided by $a(l_1)$, therefore converge jointly to the point costs $F_{0,T}(T^2 j,T^2 j)$ in the indicated grid. The set of labels can be made constant by a further subsequence since $T$ is fixed. At a boundary tie the limiting grid may contain only some boundary labels. Its cardinality is still between $c\max(1,R/T^4)$ and $C\max(1,R/T^4)$, with $R=s_E/s_D$.

For this grid,
$$
 -\frac1T\min_j F_{0,T}(T^2j,T^2j) - I_F^{-1}(\log R/T)
                         \ \longrightarrow\ 0
 \quad\text{in probability uniformly as }T\to\infty .
 \tag{40}
$$
In fact put $v=I_F^{-1}(\log R/T)$. For exceeding $v+\delta$ use the union bound and (27), with $I_F(v+\delta)-I_F(v)$ bounded below. For falling below $v-\delta$ when $v\ge\delta$ use the independent confined trials of §4.2 at $v-\delta/2$, now separated by $T^2>2C_*T+1$. When $v<\delta$ the point at zero alone has cost $o_{\mathbb P}(T)$, so the lower deviation by $2\delta$ is excluded. This proves (40). By boundedness and Lipschitz continuity of $b$, the limiting expectation in (37) differs from $\min(1,v)$ by $o(1)$ uniformly, for the corresponding subsequential parameters. More precisely this holds for every subsequential value, so it applies also to sequences approaching the supremum.

Under uniform equality $\log R=o(T)$ uniformly, as in (32), proving the upper assertion. For distinct indices take $D,E$ with respective small-time powers $k_-,k_+$. At each fixed $T$ take $M_1$ along a sequence giving $D$, and $M_2$ along a sequence giving $E$ as much larger as desired. The three order restrictions on $M_i,w(M_i),a(M_i)$ hold eventually by the growth bounds. For all large $T$ every pair of limiting hitting times has $s_D<s_E$ with $\log R/T$ bounded below, so one obtains admissible microscopic choices after passage sufficiently far along the sequences. This gives the lower assertion. With additional finite proximity conditions use the finite chain of Theorem 5, taking its steps strictly inside the required tolerances. An edge and its orientation can be chosen separately at each $T$. The possible choices of a hitting time in one law differ only by a bounded factor from (1), which cannot remove a positive lower bound on $\log R/T$ for large $T$. Choose $M_2$ much larger after orienting that edge. This completes the proof. $\square$

### 6.2. The remaining estimate

One can shorten (38) to a one-sided comparison in the **middle coefficient only**. In the notation above put
$$
 J(t)=\frac{1}{T a(l_2)}\min_{x\in\mathcal X}\big(P(x)+tQ(x)\big),
 \qquad t_*=a(l_2)/a(l_1)\ge1 .
$$
The homogeneous value obeys
$$
 J(1)\ge
 \frac{\tau((0,0),(2g+d,0))-(2g+d)}{T a(l_2)} .
$$
Here $l_1\le l_2$ because $s_1\le s_2$ and $M_1\le M_2$. Thus the mean negative part on the right is $O(T^{\rho-1})$ uniformly in the inner limit by the original growth and mean bounds. The zero-site trial bounds the mean positive part of $J(1)$ by the same quantity, by subadditivity of absolute values and $a(l_1)\le a(l_2)$. In fact the two-sided bound $\mathbb E|J(1)|\le C T^{\rho-1}$ follows just from these comparisons.

Consequently the single missing inequality in this reduction is
$$
 \boxed{\displaystyle
 \liminf_{T\to\infty}\lim_{N\to\infty}
 \sup_{\text{choices in (35)–(37)}}
 \mathbb E\min\{1,(J(1)-J(t_*))_+\}=0 .}
 \tag{41}
$$
The equivalence follows from the one-Lipschitz bound and $J(t_*)=J$. For each fixed $K$ the contribution with $t_*\le K$ already vanishes. Indeed then $a(M_2)/a(M_1)\le K$, so $M_2/M_1$ and hence $s_2/s_1\le l_2/l_1$ are bounded by (1) and its microscopic version. Only the site zero remains for large $T$.

The open part involves unbounded changes of the middle coefficient. At a prescribed site the cost change after division by $T a(l_2)$ has mean absolute value $O(T^{\rho-1})$, even there. The site in the minimum can depend on the entire field. Equation (39) shows precisely why correlation across the cuts alone cannot control this selection. The finite range gives independent fast trials in the middle once the admissible transverse region is sufficiently wide. I have no estimate excluding that growth of the region in one smooth isotropic model. In particular neither (24) nor the metric property of $\gamma_1$ supplies the requested tilt-one sparse-switch upper bound.


## 7. A fixed finite set of sites suffices

The preceding construction measures the fast rate $I_F$ as well as the gap. If only the gap is wanted, the number of sites and the number of runs can **both** be fixed independently of the gap, the laws and the resolution. Here is a second reduction with that property. It also gives a simpler proof of a quantitative version of (32d).

**Theorem 7.** There is a finite set $\Xi\subset\mathbb Z^2$ containing zero and an integer $A_0\ge1$ with the following properties. Use either standard deviation or pressure-one units. For $0<h<1/A_0$ and integers $A_0\le A\le 1/h$, set $z_i=W_D(h)i$, $i\in\Xi$. Use independent layers, the outer two of law $E$ and the middle one of law $D$. Define
$$
 U_{D,E}(h,A)=\mathbb E\min_{i,j\in\Xi}
 \{E^-_{0,Ah}(0,z_i)+D_{0,h}(z_i,z_j)+E^+_{0,Ah}(z_j,0)\}.
 \tag{42}
$$
This uses the same fixed set of offers on both faces in the middle law's own units. Given the exterior it is an uncapped finite price test. There exist constants $c,C>0$ such that
$$
 \begin{array}{ll}
 q_E(Ah)\le c q_D(h) &\Longrightarrow U_{D,E}(h,A)\le -q_D(h),\\
 q_E(Ah)\ge C q_D(h) &\Longrightarrow U_{D,E}(h,A)\ge c q_E(Ah).
 \end{array}
 \tag{43}
$$
Let $A_*(h;D,E)$ be the largest allowed integer with $U_{D,E}(h,A)<0$, or one if there is none. For $q_E(s)=q_D(h)$,
$$
 A_*(h;D,E)\asymp\max(1,s/h),\qquad
 \lim_{h\downarrow0}\sup_{D,E}\frac{\log A_*(h;D,E)}{\log(1/h)}
                       =1-\frac{k_-}{k_+}.
 \tag{44}
$$
Thus the same number as in the two-duration difference in `twolayers.tex` is given by the last negative sign of (42). This test uses no pressure derivative, conditional extreme value theorem or estimate of small differences of expectations.

**Proof.** Write $F=D^{[h]}$. Choose $\Xi$ so that
$$
        \sup_F \mathbb E\min_{i\in\Xi} F_{0,1}(i,i)\le -4 .
 \tag{45}
$$
To justify the uniform choice, for each fixed $F$ the probability of a point cost below $-6$ is positive by the negative support bound. For some finite tube radius the confined cost has positive probability of the same event, by confinement. Along an infinite sequence of sufficiently separated integer sites these trials are independent. In increasing finite integer squares the probability of a success tends to one. The positive part of the minimum is bounded by the positive part at zero, which is integrable. Thus the expectation is eventually below $-4$. For each finite square this expectation is continuous in the normalized law by moment bounds. The strict inequalities give a nested open cover of the compact family. Choose one square working throughout. This establishes (45) using only integer sites.

Put $d=q_D(h)$ and $e=q_E(Ah)$. Use the site realizing (45) on the diagonal of (42). The exterior is independent and each axial mean at duration $Ah$ is at most $C_1 e$. The two kinetic terms together cost at most $d\max_{i\in\Xi}|i|^2/A$. Therefore
$$
 U_{D,E}(h,A)\le -4d+2C_1 e +d\max_{i\in\Xi}|i|^2/A .
$$
Choose $A_0$ large and $c$ small. For the other direction, the minimum of all the middle costs has expectation at least $-C_\Xi d$ by the point bounds and nonnegative kinetics. In units of $W_E(Ah)$ the exterior sites have norms at most
$\max_{i\in\Xi}|i|\sqrt{d/(Ae)}$. When $e/d$ is sufficiently large, the mean minimum of each family of exterior costs is at least $c_1 e$. Indeed the normalized mean at zero is uniformly positive by mean and standard deviation comparability. Along any sequence of sites tending to zero, compact convergence and uniform integrability of this finite list preserve this bound with half the constant. Sum the three separate minima for the lower bound. This proves (43).

By (1), $s\to0$ uniformly with $h$. If $Ah$ exceeds a sufficiently large multiple of $s$ then (43) gives a positive sign. If $Ah$ is at most a sufficiently small multiple it gives a negative sign. Rounding down such a multiple of $s/h$ when it is at least $2A_0$ proves the first assertion in (44), including the bounded case by the convention $A_*\ge1$. With slightly widened indices $\sigma<k_-\le k_+<\rho$, we have $s\le C h^{\sigma/\rho}$. The pair of opposite extremal powers gives $s=h^{k_-/k_++o(1)}$. This proves (44). $\square$

In pressure-one units take $A=A_0$ and $h=1/b$. When $q_D(h)/q_E(h)$ exceeds a fixed constant, (43) gives a gain in (32b) for this block of at least
$$
                    q_D(h)-(2A_0+1)h\ \ge\ q_D(h)/2
$$
for all sufficiently small $h$, by Jensen and (1). In this argument the two internal sites at each insertion can even be restricted to the translated finite list. Thus the coefficient of $\sqrt N$ in (32d) can be taken to be $q_D(1/b)/4$. In particular absence of gain for this **one pattern** on all sufficiently fine meshes, uniformly for pairs in a fixed neighborhood of the diagonal, would force bounded ratios of standard deviations throughout the family at all small times. Indeed the estimate bounds both ratios on each neighboring pair. A finite cover by smaller neighborhoods and a finite chain between their centers give a uniform bound on the number of steps by compactness and connectedness. The integer reciprocal times suffice by (1). This conclusion would give more than equality of powers.

### 7.1. The finite-site experiment on one white noise

Use the original $\tau$ with time constant one. Keep $\Xi$ from (45). For fixed $h,A$, choose $M_2\ge M_1$ and put
$$
          d=h M_1,\qquad g=Ah M_2,\qquad x_i=w(d)i .
$$
Take **one** ordinary realization. Denote the two exterior sums minus their axial lengths and the middle price minus its axial length by
$$
\begin{aligned}
 P_{ij}&=\tau((0,0),(g,x_i))+\tau((g+d,x_j),(2g+d,0))-2g,\\
 Q_{ij}&=\tau((g,x_i),(g+d,x_j))-d,\\
 U^{\rm mic}(h,A;M_1,M_2)
 &=\mathbb E\min_{i,j\in\Xi}\left(\frac{P_{ij}}{a(M_2)}
                                      +\frac{Q_{ij}}{a(M_1)}\right).
\end{aligned}
\tag{46}
$$
This time use
$$
 U^{\rm mic}_*(h,A)=\lim_{N\to\infty}
      \inf_{M_1\ge N,\ M_2\ge N M_1} U^{\rm mic}(h,A;M_1,M_2).
$$
Define $A^{\rm mic}_*(h)$ by the last negative sign of $U^{\rm mic}_*(h,A)$ with the conventions of (44). Then
$$
       \lim_{h\downarrow0}\frac{\log A^{\rm mic}_*(h)}{\log(1/h)}
                          =1-k_-/k_+ .
 \tag{47}
$$
In fact, writing $m_E(t)=\mathbb E E_{0,t}(0,0)$ and
$\beta_F=-\mathbb E\min_{i,j\in\Xi}F_{0,1}(i,j)$, one has the exact formula
$$
 U^{\rm mic}_*(h,A)=
 \inf_{D,E}\left(2m_E(Ah)-q_D(h)\beta_{D^{[h]}}\right)
 \quad\text{in standard deviation units}.
 \tag{48}
$$

To prove this, take a subsequence giving laws $D,E$ at the two scales. The diameter of the finite set of transverse sites divided by $w(M_2)$ tends to zero by the growth bounds. Marginal convergence of each outer layer and uniform integrability at this fixed list imply
$$
          \mathbb E\max_{i,j}|P_{ij}-P_{00}|/a(M_2)\to0 .
$$
For uniform integrability one can also use isotropy at each of these finitely many displacements. The actual length differs from the axial length by $O_{h,A,\Xi}(a(M_2))$ and the mean and standard deviation bounds apply at the actual length. The identical argument gives uniform integrability for the middle list at scale $M_1$. Removing the common additive term $P_{00}$ from the minimum leaves just the middle price list, with $w(d)/w(M_1)\to W_D(h)$. Its expectation after normalization tends to $-q_D(h)\beta_{D^{[h]}}$. This proves the claimed limit along the subsequence, irrespective of how the three prices are coupled across slabs. Every pair of limits is realized with $M_2/M_1\to\infty$ by choosing the second distance sufficiently far out after the first. Subsequence compactness for near-minimizers now proves (48). By (45) and the finite-list moment bound $4\le\beta_F\le C_\Xi$. Since $m_E\asymp q_E$, the comparison and rounding proof of (44) gives (47).

In particular one can state the missing sign inequality with a prescribed duration and no maximization over $A$. For arbitrarily small fixed $\delta>0$ it would suffice that
$$
 \boxed{\quad U^{\rm mic}_*(h,\lceil h^{-\delta}\rceil)\ \ge\ 0
                   \quad\text{along some sequence } h\downarrow0 .\quad}
 \tag{49}
$$
Uniform equality implies eventual strict positivity for every $0<\delta<1$, by the widened power bounds. If the indices differ, the extremal pair gives eventual strict negativity for every $0<\delta<1-k_-/k_+$. This follows directly by comparing $q_E(Ah)$ with $q_D(h)$ in (48).

The finite list in (49) survives completely arbitrary dependence across the two cuts. The physical positions are shared and the two price coefficients differ. The ordinary triangle inequality applies at equal coefficients as in §6.2. I cannot transfer its sign to (49). In particular (48) shows that the obstruction remains even with no optimization of the exterior at leading order. The deterministic positive gains above use short runs and supply no upper bound for the adaptive unit-step policies of `switchcost.tex`.
