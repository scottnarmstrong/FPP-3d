# What the price outside a narrow sector predicts about a geodesic

**Round 20 · Track 260 · Three-dimensional first-passage percolation**

**Research status.** This is an AI-written research manuscript under construction. The proofs below use the specified continuum results of the companion manuscripts and earlier tracks. They have not been formally checked or independently refereed. The numerical inequality $\kappa_->1/5$ remains open.

## Abstract

Fix a small square $R$ in the middle plane of a trip. Let $f_R$ be the chance of crossing in $R$ given the incoming price. Delete from that price a family of arbitrarily narrow disks, one per scale in a logarithmic interval, all on the same side of $R$ and far from $R$ in units of its diameter. Let $g_R$ be the best mean-square prediction of $f_R$ from the remainder. We prove, for $r=2^{-n}$ the side of $R$,
$$
 \sum_R\mathbb E g_R^2\ \le\ C r^\epsilon \sum_R\mathbb E f_R^2 .
 \tag{1}
$$
This holds for the stationary height and for a point source. It holds even if the remaining observations include the past action outside small space-time boxes inside the indicated spatial disks. In a projected cut with one extra transverse coordinate, deleting balls of the same diameter at almost any fixed lift of the plane retains a fraction tending to one of the squared norm. This distinction uses minimization over the complete state at the cut.

The proof represents the unmodified metric law by independent binary choices of local decreases. Many choices leave a specified list of winners unchanged. Reversing some of those choices increases the chance of a new win by a factor exponential in the number reversed. The change in the law of the choices costs only second order in the reversal probability. Among the consequences is the uniform strict inequality
$$
 \mathbb E\sum_R f_R^{3/2}
 \ \le\ C r^\epsilon \left(\mathbb E\sum_R f_R^2\right)^{1/2}.
 \tag{2}
$$
Thus the ordinary winner and the collision select exponentially different conditional masses even without contact at a proposed exponent. We also obtain a geometric conclusion for the **single unit axial cost**. At the last spectral time, and separately at almost every canonically marked time, the spectrum visits off-center boxes in every direction on a positive fraction of scales in each fixed logarithmic window. These are assertions about the location of spectral points on the two sides of a time cut. They do not exclude an exceptional pair with a common spatial position.

## 1. Statement and numerical consequences

### 1.1. Framework

We use the fixed smooth isotropic Gaussian length model of *Pulses* A, time constant one, and its compact family $\mathcal R$ of normalized directed limits. The lower growth index $\kappa_-$ is the supremum of $k$ for which the ratio of axial standard deviations at $N$ and $n$ is at least $c_k(N/n)^k$ for all sufficiently large $N\ge n$. In a limit write
$$
 q(t)^2=\mathbb E(D_{0,t}(0,0)-\mathbb E D_{0,t}(0,0))^2,\quad
 w(t)=\sqrt{tq(t)},\quad b(t)=t/q(t)^2 .
$$
Here $q(1)=1$ and, for $0<u\le t$,
$$
 c(t/u)^\sigma\le q(t)/q(u)\le C(t/u)^\rho,\qquad
 0<\sigma\le\rho<1/3 .
 \tag{3}
$$
Use $a(r)=q(t)$ at a hit $w(t)=r$. Choices are equivalent within constant factors. Units at depth $t$ divide time, space and cost by $t,w(t),q(t)$ and preserve the family. We never assume a scaling fixed point.

Put the cut at zero. Write $A$ for either $D_{-1,0}(0,\cdot)$ or the stationary causal height $H_D$ of slope zero, and $B=D_{0,1}(\cdot,0)$. The arms are independent. Write
$$
 Y=Y(A,B)=\mathop{\rm argmin}_{x\in\mathbb R^2}(A(x)+B(x)),\qquad
 f_R(A)=\mathbb P_B(Y\in R),\qquad
 M_s(n)=\sum_{R\in\mathcal D_n}\mathbb E f_R^s,\qquad P_n=M_2(n).
$$
Here $\mathcal D_n$ is the half-open square grid of side $r=2^{-n}$. The minimizer is unique almost surely. Adding constants to either arm is immaterial. The conditional law of $Y$ is denoted by $\mu$. We also use the point experiment with either duration in a fixed compact subset of $(0,\infty)$ and bounded deterministic endpoints. Constants can be uniform in these parameters. For (1) and (2) they may depend on the indicated fixed geometric parameters.

The inputs from Track 177, Theorem 10.1, are
$$
 P_n\asymp r^2/a(r)^3,\qquad P_n\asymp b(h)\quad (r\asymp w(h)).
 \tag{4}
$$
They apply at each interior cut. A translation and affine shear reduce nonaxial point trips to axial ones, with a possible translation of the grid. A bounded change in grid size or origin is harmless by bounded overlap and Cauchy–Schwarz. The same argument compares same-cell probability and the collision in a ball of comparable radius. We write
$$
 d(k)=\frac{2-4k}{1+k},\qquad
 \underline D^{\rm ann}_s=\liminf_n\frac{-\log_2 M_s(n)}{n(s-1)}\quad(s>1).
$$
All powers in the paper refer to width unless explicitly stated otherwise.

### 1.2. The deleted observations

Choose $0<\beta<\gamma<1$, a unit vector $e$, and $0<\xi<1/20$. Set
$$
 s_j=8^{-j},\quad w_j=w(s_j),\quad q_j=q(s_j),\qquad
 J_n=\{j\ge1:r^\gamma\le w_j\le r^\beta\}.
 \tag{5}
$$
By (3), $c n\le |J_n|\le C n$ for large $n$. Indeed the first crossings of the two width thresholds have bounded overshoot on a log scale, and a linear number of steps between slightly recessed thresholds stay in the window by (3). Let $S\subset J_n$ be any deterministic set of at least $\delta n$ indices for fixed $\delta>0$. It can depend on the square. For center $z=z_R$ put
$$
 x_j=z+w_j e,\qquad U_R=\bigcup_{j\in S} B(x_j,\xi w_j),\qquad
 K_R=\bigcup_{j\in S} [\tau s_j,2\tau s_j]\times\overline B(x_j,\xi w_j).
 \tag{6}
$$
Depth in the incoming arm is positive going **backwards** from the cut. For the action statement choose $\tau=8^{-k}/2$ sufficiently small and fixed. In particular the interval for $j$ lies in annulus $j+k$. We can take $\tau$ arbitrarily small along this sequence after fixing the other parameters.

The information $\mathcal O_R$ consists of the increments of $A$ on $U_R^c$ and the incoming action observations in the open complement of $K_R$. We use compactly contained tubes as in Track 192. For the stationary case one can include the entire earlier history beyond the depth of these boxes. Observing just the increments defines $\mathcal O_R^{\rm price}$. Increments always mean all pair differences on the observed set. This convention avoids revealing an extra height inside a deleted disk through the choice of anchor.

**Theorem 1 (loss of squared prediction).** With $g_R=\mathbb E[f_R\mid\mathcal O_R]$,
$$
 E_n=\sum_R\mathbb E g_R^2\le C\,2^{-c n}P_n .
 \tag{7}
$$
The same upper bound holds for every smaller collection of observations. If that collection includes $\mathcal O_R^{\rm price}$, then
$$
 E_n\ \ge\ c\, (r/r^\beta)^4 P_n .
 \tag{8}
$$
In (7) the square used for testing the winner may have center at distance $o(r^\gamma)$ from the center used in (6), and side between $r$ and $n^C r$. More precisely the proof supplies a per-test bound $C2^{-c n}\mathbb E f_R^2+O_K(e^{-Kn})$ in any fixed polynomial window. The exceptional exponent $K$ can be prescribed before choosing $\tau$ and $c$. The more general form uses the actual test in $f_R$ and the same window (5).

Here $E_n$ measures the best prediction separately at each possible center. The $g_R$ need not sum to one on a realization. Equivalently $\mathbb E g_R^2$ is the probability of two wins in $R$ with independent continuations and with the two incoming arms drawn independently conditional on $\mathcal O_R$.

**Theorem 2 (strict separation of moments).** For fixed integer $m\ge1$ and real $u>0$ there is $c=c(m,u)>0$ such that
$$
 M_{m+u}(n)\le C2^{-c n}\sqrt{M_m(n)M_{m+2u}(n)} .
 \tag{9}
$$
In particular (2) holds. There are $\eta,c>0$ such that for $d_n=-n^{-1}\log_2 P_n$ the ordinary and collision laws $\nu_1,\nu_2$ satisfy
$$
 \begin{split}
 \nu_1\{f_R>2^{-n(d_n+\eta)}\}&\le C2^{-cn},\\
 \nu_2\{f_R<2^{-n(d_n-\eta)}\}&\le C2^{-cn}.
 \end{split}
 \tag{10}
$$
The law $\nu_s$ on the price and the cell has density $f_R^s/M_s$ relative to price law times counting measure. The cells supporting almost all collisions have exponentially small total ordinary mass in expectation. No hypothesis that $d_n$ is close to or below one enters it.

**Proof of (10) from (9).** The affinity of the two laws equals $M_{3/2}/\sqrt{P_n}$. Markov's inequality for $\sqrt{f_R/P_n}$ under $\nu_1$ and for its reciprocal under $\nu_2$ proves (10) with any sufficiently small $\eta$. $\square$

### 1.3. Two exact lower-bound tests

**Corollary 3.** In either cut experiment the following conditions are equivalent.

1. $\kappa_->1/5$.
2. For every $D$ there is a fixed $1<s<2$ such that $\underline D^{\rm ann}_s\le1$.
3. For every $D$ there is a window $0<\beta<\gamma<1$ in which $\liminf_n -n^{-1}\log_2 E_n\le1$, using just the exterior price and $S=J_n$. One may fix the direction and the relative radius beforehand, and require $\beta>9/10$.

**Proof.** If the first condition holds, (3) can use a lower growth power above $1/5$. Hence $a(r)\le Cr^{1/3+c}$ and $P_n\ge c' r^{1-\epsilon}$. Since $f_R\le1$, $M_s\ge P_n$ for $s<2$. Choose $s-1>1-\epsilon$. For the third condition apply (8) with $4(1-\beta)<\epsilon$.

If the first condition fails, Track 177, Corollary 17.2, supplies a law with $q(2^{-j})\ge2^{-j/5}$ for every positive $j$. Thus $a(r)\ge c r^{1/3}$ and $P_n\le Cr$. The gain in (7) excludes the third condition at this law. Log convexity between orders one and $3/2$, and between $3/2$ and two, using (2), gives
$$
 M_s \le C_s\,2^{-2c n\min(s-1,2-s)} P_n^{s-1}
 \qquad(1<s<2)
 \tag{11}
$$
with $c$ from (2). This excludes the second condition. $\square$

The strict gain matters at equality in both tests. For example, an exterior predictor of energy $r^{1+o(1)}$ would suffice. From localization and Jensen one always has $E_n\ge c r^2$, which with (7) gives $P_n\ge c' r^{2-c}$ and $\kappa_-\ge c/(6-c)$ by applying (4) at the lower extremizer of *Pulses*. The proof of (7) uses the positive power in (3). This last deduction supplies no verified improvement on the numerical content of *Pulses*.

The single-cost consequences are stated and proved in §§7–8. The proof of the moment and prediction estimates occupies §§2–5. Section 6 gives the contrasting projection estimate.


## 2. Local decreases in one arm

This section specifies the inputs to the probabilistic argument. We use the annular regularity and local change arguments of Track 223, Lemmas 4–5 and §5.1–2. We give the details needed for variable windows, stationary incoming prices, and a binary representation of the original law. Only the single-change version of its spatial comparison is needed.

### 2.1. Good indices

Work at a deterministic $z$ of norm at most $n^b$ for a fixed $b$. At index $j$ use coordinates centered at $z$ and units $s_j,w_j,q_j$. For an arm $V$ put $V_j(x)=(V(z+w_jx)-V(z))/q_j$. Use independent annular correction coefficients $L_i\ge1$ on depths $[s_{i+1},s_i]$. They control, in the units at $i$, every subinterval correction above or below kinetic cost by
$$
 L_i\, l^\sigma(1+|\log l|+\log(2+|x|+|y|))^C
$$
for duration $l$ and endpoints $x,y$. They have uniform stretched exponential tails by *Pairs*, “Action and local estimates”, or *Midpoints* §2. Use a partial annulus at a fixed terminal depth as necessary, with bounded changes of units. For $H_D$ include negative indices back to infinite depth. The bound is measurable using only the annulus. Take the maximum for a fixed finite number of arms. Fix $0<\nu<\min(\sigma,1-\rho)/4$. The regularity test at $j$ is
$$
 L_i\le L\,8^{\nu|i-j|}\quad\text{for all }i.
 \tag{12}
$$

**Lemma 4.** For any $\epsilon,K>0$ the constant $L$ can be chosen so that at most $\epsilon n$ indices in $J_n$ fail (12), except on probability $C_K e^{-Kn}$. At a passing index there are fixed $C,\zeta>0$ such that

* $V_j$ is bounded and $\zeta$-Hölder with constant $C$ on the disk of radius four.
* On the first unit of depth the absolute correction on an interval of length $l$ is bounded by $C l^\zeta(1+\log(2+|x|+|y|))^C$.
* For every fixed $D_0$ a path to the specified source with slack at most $D_0$ in these units satisfies
$$
 |X_v-x|\le C_{D_0}\sqrt v(1+|x|),\qquad 0\le v\le1,
 \tag{13}
$$
where $x$ is its start at the cut. For a stationary price the assertion about paths is used at remote axial sources, uniformly in their depth.

**Proof.** Write $Z_i=\log_+(L_i/L)/(\nu\log8)$. An index $i$ with $L_i>L$ can spoil at most $1+2\lceil Z_i\rceil$ tests, and none at distance greater than $Z_i$. At each fixed exponential parameter $p>0$, independence bounds the log moment generating function of the sum of these counts, restricted to indices reaching the interval of tests, by $(n+1)c_p(L)$ with $c_p(L)\to0$. Indeed at distance $d$ the sum over integer bins $l\ge d-1$, $l\ge0$, is bounded by a constant times $\sum_l e^{p(3+2l)}\exp(-c L^c8^{c\nu l})$. This also covers infinitely many remote indices. Choose $p$ and then $L$.

For the deterministic conclusions split a path at annulus boundaries. On a segment of length $l$ with kinetic excess $J$ over its chord, the intermediate positions are within $\sqrt{2lJ}$ of the chord. In $j$ units the finer weights decay at least as $8^{-(\sigma-\nu)(i-j)}$. A piece in annulus $i\ge j$ gains a factor at most $C\min(1,(8^{i-j}l)^{\sigma/2})$ after absorbing its duration logarithm. Converting position logarithms adds at most $C(1+|i-j|)$ inside the power. The resulting sum is bounded by $C l^{\zeta_0}(1+\log(2+|x|+|y|+J))^C$ for some $\zeta_0>0$. Use the chord list above and absorb the $J$ term against the excess below. Infinite subdivisions at zero can be obtained by taking the endpoint down to zero in the positive-duration cost. This proves the correction assertion.

On a prefix of length $a\ge1$ the coarser weights instead sum to $C a^{\rho+\nu}$ up to logarithms. For a path of slack at most $D_0$ compare with the chord list, allowing an extra cut in the prefix. Absorption gives
$$
 J\le C_{D_0}a^{\rho'}(1+|x|^2+|v_a|^2),\qquad
 v_a=(X_a-x)/a,\quad \rho+\nu<\rho'<1 .
$$
Thus $|v_u-v_a|\le C_{D_0}a^{-(1-\rho')/2}(1+|x|+|v_a|)$ for $a/2\le u\le a$. At the terminal depth the velocity is bounded by $C(1+|x|)$ since $s_j(1+|z|)/w_j$ is bounded throughout (5). Descending by halvings bounds $|X_1|$ by $C_{D_0}(1+|x|)$. At length one, bounding the kinetic sum with an extra cut gives (13). Reconnect a start moved by distance $d\le1$ at depth $d$. For bounded starts the kinetic change is $O(\sqrt d)$ and the corrections are $O(d^\zeta)$ after decreasing $\zeta$. Reverse the comparison and chain on the disk. For stationary increments take the remote limit using *Rays*, the cone proposition and the stabilization proof following it. $\square$

For the moment theorem we need to preserve several existing wins. The next assertion concerns the actual unaltered arms. The case of no prescribed partner in (7) needs no gap estimate.

**Lemma 5.** Let $B_1,\ldots,B_m$ be fresh independent point arms, $m$ fixed. For any $\epsilon,K>0$ there is $c_0>0$ such that, except on probability $C_K e^{-Kn}$, all but $\epsilon n$ indices in $J_n$ pass (12) and satisfy
$$
 |A_j(e)+(B_l)_j(e)|\ge c_0\quad(1\le l\le m).
 \tag{14}
$$
If the respective winners are in $R$ all these gaps are positive for large $n$.

**Proof.** We recall the argument to specify the conditioning. Condition on $A$ and run the test in one point arm $B_l$. At each regular index take depths $[\lambda,2\lambda]$ in its units, $\lambda$ small and fixed. By (13) geodesics from $e$ stay within $1/32$ of $e$ there, and geodesics from zero avoid the disk of radius $1/6$ about $e$. On a sufficiently spaced list of regular indices the geodesic from each tested point avoids the other open disks in their respective intervals. For a smaller-scale start use (13) at the larger scale. For a larger-scale start use (13) at its own scale at the smaller time. The geometric bounds in (3) make both estimates uniform. Require a bend on an interior subinterval of the tested crossing. The simultaneous bend estimate of *Midpoints* §5 in the short units makes its failure probability as small as desired by increasing a fixed grid parameter. These failures are controlled by independent slab events, so the probability of a fixed positive fraction of failures has arbitrarily large exponential rate.

For a prescribed spaced list condition on the time complement and on actions avoiding each open disk of radius $1/6$ during its interval. Compute the center cost by avoiding all those disks. Compute each tested cost using confinement in its own closed disk of radius $1/8$ during its interval and avoiding the other disks in their intervals. On the regular witnesses these are the actual values. Given the exterior the confined data are independent, with their ordinary laws, by separation. The center cost is fixed. The bend discount estimate of *Midpoints*, “The cost of a bend”, bounds the probability of a regular value in an interval of length $2c_0 q_j$ by $C_\lambda c_0$, allowing dependence on the fixed grid parameter. The price from the exterior enters only through the two endpoints. The triangular displacement fixes them, so the proof also applies to the constrained infima here. We have imposed regularity on the witness, without conditioning the law on that regularity. Multiply the bounds and sum over at most $m 2^{|J_n|}$ lists. A positive fraction of failures supplies a spaced list of length at least $c n$ for one partner. Choose $c_0$ last. Finally, the oscillation between $z$ and a winner in $R$ is $o(q_j)$ by Lemma 4, uniformly on the regular indices. $\square$

### 2.2. A change localized on the observation plane

Fix a discount $d>0$ in $j$ units. Set $v=q(\tau s_j)/q_j$, $l=w(\tau s_j)/w_j=\sqrt{\tau v}$ and $H=d/v$. In the short interval $[\tau,2\tau]$ use the event of an axial trip at $e$ of cost at most $-d$ confined to radius $Hl/4$ about $e$. By *Pairs*, “Short fast trips”, it has probability at least $p(H)/2$, where $p$ is the axial lower tail in the short units. For fixed small $\tau$ this is uniformly positive by the fixed-saving bound and (3). By *Braids*, “Lowering costs locally”, couple an ordinary arm to the law conditioned on the event, changing just this slab. All costs decrease weakly and the actions avoiding the open ball of radius $Hl$ on the interval agree. In this application the positive association input is the one for the limits of *Pulses*. The proof orders the dense cost evaluations by association, then uses separation and equality in law of the ordered exterior action sublevels to keep those sublevels fixed. This is the use of that coupling in Track 223 §5.1.

Call the output successful if, in addition, all subinterval corrections with endpoints in that ball are at least
$$
 -d-C v(1+\log H)^C .
 \tag{15}
$$
The second part of the same *Pairs* lemma gives failure probability $o(1)$ in the coupled law as $\tau\downarrow0$. This is uniform for each fixed finite menu of positive discounts. The output law is dominated by $C_\tau$ times the original. These facts apply also to the whole annulus containing the change. We will use
$$
 Hl=d\sqrt{\tau/v}\longrightarrow0,\qquad
 v(1+\log H)^C\longrightarrow0 .
$$

**Lemma 6.** Suppose the old arm passes (12) at $j$. For any fixed $\omega,\epsilon'>0$ with $\omega<1/10$, for sufficiently small $\tau$ a successful change gives an old and a new price $V,\widetilde V$ satisfying, up to a common choice of additive levels,
$$
 \begin{split}
 0\le V-\widetilde V&\le(d+\epsilon')q_j,\\
 V-\widetilde V&=0\quad\text{off }B(x_j,\omega w_j),\\
 V(x_j)-\widetilde V(x_j)&\ge(d-\epsilon')q_j .
 \end{split}
 \tag{16}
$$
It suffices to have regularity on the side without the discount. The modification of the action is confined to the indicated time slab and spatial ball in (6) if $Hl<\xi$.

**Proof.** In $j$ units follow the new optimizer. If it visits the modification ball, restore its segment between first and last contacts by an old geodesic. The kinetic terms cancel and (15) and Lemma 4 bound the increase by $d+o(1)$. Contacts can be taken with the closed ball, and one contact needs no replacement. The restored path passes through a contact point and has bounded old slack. If there is a strict change, (13) therefore gives
$$
 |x-e|\le Hl+C_d\sqrt{2\tau}(1+|x|)
$$
for its start. This forces $|x-e|<\omega$. At $e$ take an old optimizer from depth $a=\sqrt\tau$ onwards, precede it by a connection from $e$ to $e$ on $[0,\tau]$, the fast crossing, and a connection to $X_a$ over $[2\tau,a]$. The kinetic increase is at most $C\tau/a$ by (13) and all the compared old short corrections are $o(1)$. This proves (16). For the stationary arm apply the argument at every sufficiently remote axial source and take differences from $z$ before stabilization on each compact. Both fields have stabilization by absolute continuity of the changed law. The conclusions hold on the entire plane by exhaustion. $\square$

## 3. Independent binary choices in an ordinary arm

We now build a representation in which the **output is exactly the original law**. The first purpose is to condition on all the price increments outside $U_R$ without paying a density cost for each remaining choice. The second is to preserve any fixed finite number of old winners when proving (9).

### 3.1. Splitting a slab law

Let $P$ be the law of the whole annulus $i=j+k$ in the incoming arm. The coupling in §2.2, including unchanged parts of the annulus, gives a subprobability $\lambda$ on pairs $(a_0,a_1)$ by keeping successes. Its first marginal is at most $P$ and its second at most $C_\tau P$. We can also require the coefficient $L_i$ of each option to be at most a fixed $M$, losing arbitrarily little mass by choosing $M$ after $\tau$. For prescribed small $\epsilon_0>0$ take $\tau$ small and then $M$ large so the remaining mass is at least $1-\epsilon_0$ uniformly.

Choose $0<p<1/2$ sufficiently small that
$$
 (1-\epsilon_0)(1-p+pC_\tau)\le1 .
$$
With subprobability $(1-\epsilon_0)\lambda$ take the pair and an independent Bernoulli bit of parameter $p$, and output the option it selects. Fill in the nonnegative remainder
$$
 P-(1-\epsilon_0)((1-p)\lambda_0+p\lambda_1)
$$
by an inactive identical pair. Give this pair a dummy independent bit. Thus a pair is inactive with probability at most $2\epsilon_0$, the zeroth option has marginal at most $2P$, and the selected option has law $P$. The bits are independent of all pairs. Make these constructions independently for every $j\in S$, using ordinary data on the other annuli. Different $j$ use different annuli. The selected field has the ordinary incoming law. All finite bit assignments have positive conditional probability. In particular full-measure facts such as stabilization or uniqueness for independent continuous experiments can be imposed simultaneously over the finitely many assignments at the given $n$.

### 3.2. Many choices stay available after conditioning

Fix the rate $K$ of a desired absolute exceptional probability and $m\ge0$ partner arms. For $m\ge1$ let $E$ denote the event that the $m$ winners with the selected incoming arm all lie in $R$. For $m=0$ take $E$ certain. In the statements involving $R$ we allow the small changes of location and size specified after Theorem 1.

**Lemma 7 (conditional product).** There is a fixed finite number $b_0$ of residue classes of indices, with the following construction for each class. After revealing all pairs, the other classes' bits and the partners, one can leave unrevealed a set $T$ of bits in this class and reveal all its remaining bits. Given the revealed data, the bits in $T$ are independent Bernoulli variables of parameter $p$. On this product space,

1. $E$ and $\mathcal O_R$ are unchanged by every choice of the free bits.
2. Each single switch from zero to one satisfies (16) with a fixed discount $d$, tolerance at most $\min(d/16,1/2)$ and a disk strictly inside its deleted disk. The disks in this class are disjoint. At a free coordinate set to zero the incoming arm passes (12) in every assignment of the other free bits.
3. Except for an event of probability $C_K e^{-Kn}$, on $E$ at least one of the classes gives $|T|\ge c_* n$.

The assertion in part 3 is a union over classes. It makes no claim that the choice of the largest class preserves a product law.

**Proof.** First take $L$ in Lemma 4, and for $m>0$ take the gap $c_0$ in Lemma 5. Reserve fewer than $\delta n/8$ failures for each test, increasing their error rates in advance. Use $d=c_0/8$ for $m>0$ and $d=1$ for $m=0$. Choose $\omega<\xi$ so the oscillation of any regular pair objective in the disk about $e$ is below $c_0/8$ in its units for $m>0$. Choose $\epsilon_0$ small enough for a binomial estimate with at most $\delta n/8$ inactive sites and exceptional rate $K$. Apply §3.1 and Lemma 6 with those tolerances. Increase $b_0>2k+2$ until the spatial disks in each class are disjoint by (3), and
$$
 M\le L 8^{\nu(b_0-k)}.
 \tag{17}
$$

In a fixed class call an active index eligible if it passes (12) with its own option set to zero, **for every assignment** of other bits of this class, and the partners are regular there. This is measurable without the bits of the class. By (17), other active pairs in the same class always meet their part of this test. Simultaneously for all classes, all but at most $\delta n/4$ indices pass the regularity requirements with the stated accuracy. Indeed use (12) with the maximum of the actually selected and zeroth coefficients and the partners' coefficients, increasing $L$ at the start if needed. These maxima are independent across annuli with a uniform stretched exponential bound, since the zeroth marginal is at most twice the ordinary law. Other same-class options are covered by (17), even when their first coefficients alone would give no useful bound for the second. This order of choice avoids requiring $L$ or the gap to be adjusted after the small probability $p$ is known.

Freeze the ineligible bits. At each eligible index (16) now holds for a single flip regardless of other choices. In particular the prices at $z$ and throughout $R$ agree up to constants under all eligible flips. On each eligible disk the price relative to $z$ is affected only by its own bit. For $m=0$ use all eligible bits. Otherwise keep as free only those eligible bits for which every pair gap at the center $x_j$, with this bit zero, is at least $c_0 q_j/2$ relative to $z$. This is a test with no eligible bits exposed. Freeze the other bits. Each free disk has objective strictly above the value at $z$ for each of the $m$ partners in either state, by the oscillation and discount bounds. Hence no winner is changed by a free flip. The exterior price increments and all indicated action observations are unchanged by (16) and the ordered coupling. For the latter, cut a path at the boundaries of the modified time interval and use equality of the avoided actions.

On $E$ the actual gaps passing (14) are positive. Returning an eligible bit to zero can only increase the gap there. Thus all eligible sites passing (14) are free, and a fixed fraction of the $|S|\ge\delta n$ indices are available across the classes, off the stated exceptions. In this counting use the same realized assignment for the selected field in every class. At least one class has the claimed size. Each class separately was constructed without selecting by its free bits. $\square$


## 4. Increasing the conditional mass

This is the step that turns the local changes into a lower bound for collisions. In a product of Lemma 7, write $a$ for a bit assignment, $A^a$ for its price, and $F(a)=f_R(A^a)$. The draw used to compute $F$ is fresh, independent of all the partners in $E$. Changing a one to a zero raises the incoming price off the winning region, keeping the price on $R$ unchanged. Thus $F$ cannot decrease. We require a multiplicative improvement, including when $F$ is exponentially small.

**Lemma 8 (one reversal).** Fix $\lambda_*>0$ and $K_1<\infty$. Uniformly on the products in Lemma 7, if $F(a)\ge e^{-K_1 n}$ and at least $\lambda_* n$ free bits are one, then for at least half the ones
$$
 F(a^{j0})\ge(1+c_1)F(a)
 \tag{18}
$$
for a constant $c_1>0$. Here $a^{j0}$ sets bit $j$ to zero.

**Proof.** Denote the fresh point arm by $B'$. Except with probability $O(e^{-(K_1+2)n})$ it is regular at all but $\lambda_* n/16$ indices, by Lemma 4 with a new large constant. At a one-bit $j$ the raised arm $A^{a^{j0}}$ is regular by Lemma 7. Let $G$ denote the gap of $A^a+B'$ at $x_j$ relative to $z$ in $j$ units. On a win in $R$ with $B'$ regular at $j$,
$$
 -o(1)\le G\le C_1,\qquad
 (A^{a^{j0}})_j(e)+B'_j(e)\ge G+15d/16 .
 \tag{19}
$$
Indeed $A^a$ and the raised arm coincide up to constants near $z$. The bound on their difference at $x_j$ is (16). The error in (19) is uniform by the relative distance of $R$ from the change disk and the Hölder bound.

Lower the **fresh** arm at $x_j$, choosing a discount within $d/32$ of $G+d/2$ from a fixed finite positive menu. Use Lemma 6 with tolerance $d/32$ and a disk so small that the old raised objective $A^{a^{j0}}+B'$ varies by at most $d q_j/16$ on it. Use a new short duration, chosen after $C_1$ and the fresh regularity constant. For every menu item the old slab has conditional success probability at least $1/2$ except on an event of arbitrarily small probability, by (15) and Markov. Testing availability for the entire menu costs a fixed finite union. These availability tests use independent slabs as $j$ varies. We can make more than $\lambda_* n/16$ failures cost $O(e^{-(K_1+2)n})$ by decreasing this new duration. This choice has no effect on the parameter $p$ of the incoming bits.

After a successful fresh change, $A^{a^{j0}}+\widetilde B'$ still wins in $R$. In the modification disk its value stays strictly above the value at $z$ by (19), and elsewhere the raised arm only helps the old win. In contrast $A^a+\widetilde B'$ is strictly below its minimum over $R$ at $x_j$, since the new gap there is at most $-7d/16$ and the variation from $z$ to $R$ is $o(1)$. This produces a new win disjoint from the original winning event for $A^a$. For each fixed $j$, let $h_j$ be the original fresh probability of a win with regularity and availability there. The success probability, finite menu and output density bound in §2.2 give
$$
 F(a^{j0})-F(a)\ge c_2 h_j.
$$
This compares measures on fresh arms. In particular no independence after conditioning on a win has been used. Summing the failures of regularity and availability over the ones gives
$$
 \sum_{j:a_j=1}\big(F(a)-h_j\big)
 \le (\lambda_* n/8) F(a)+ C n e^{-(K_1+2)n},
$$
where only free indices are counted. At least half the ones have $h_j\ge F(a)/2$ for large $n$. This proves (18). $\square$

The order of choices is important. The constant $c_1$ can be very small as a function of $\lambda_*$. In the next step $\lambda_*$ will be fixed by the original density of ones. It does not go to zero with the probability of reversing a one.

**Lemma 9 (thinning).** For fixed $u>0$ and $K_2<\infty$, on each product with $N=|T|\ge c_* n$,
$$
 \mathbb E_p F^u\le C e^{-c n}(\mathbb E_p F^{2u})^{1/2}
                  + e^{-K_2 n}.
 \tag{20}
$$

**Proof.** At least $pN/2$ ones occur except with probability $e^{-c n}$, which contributes at most $e^{-c n/2}(\mathbb E_p F^{2u})^{1/2}$. The assignments with $F<e^{-K_1 n}$ cost at most $e^{-K_2 n}$ for $u K_1\ge K_2$. Set $\lambda_*=p c_*/4$ in Lemma 8 once and for all.

Independently erase each one with probability $v\in(0,1/8)$, chosen below. Given the starting assignment in the remaining set, with probability at least $1-C e^{-c v n}$ the number erased is between $vpN/4$ and half the original ones. Given the number, use a uniform random ordering of the ones and erase that many from the front. During these erasures $F$ never decreases and there are at least $\lambda_*n$ ones before each step. The conditional probability of (18) at each step is at least $1/2$. By the elementary binomial lower-tail bound for adapted trials with this conditional lower bound, at least a quarter of the erasures give (18) except on probability $C e^{-c v n}$. The bound follows also by multiplying the conditional estimates for the exponential of minus the number of successes. For the thinned assignment $a'$ this gives
$$
 F(a')^u\ge e^{c_3 v n} F(a)^u
$$
with probability at least $1/2$ for large $n$, with $c_3>0$ independent of $v$. Average first over the erasures and then over the initial assignments. The resulting bound on the remaining contribution is $2e^{-c_3 v n}\mathbb E_{p(1-v)}F^u$. The density of the new product law relative to the old has squared norm
$$
 \left(1+\frac{p v^2}{1-p}\right)^N .
$$
Since $N\le C n$, Cauchy–Schwarz costs at most $\exp(C_p v^2 n)$. Now take $v$ small enough that $C_p v<c_3/2$. This proves (20). $\square$

## 5. From local gains to prediction and collisions

### 5.1. A weighted inequality

Here is a common form of the two conclusions. Write $W\in[0,1]$ for any weight unchanged on the free products, for example any $\mathcal O_R$-measurable weight, possibly also depending on the $m$ partner arms. For any prescribed $K$ we have
$$
 \mathbb E[{\bf1}_E W F^u]
 \le C e^{-c n}
       \sqrt{\mathbb E[{\bf1}_E W^2]\ \mathbb E[{\bf1}_E F^{2u}]}
       +C_K e^{-Kn}.
 \tag{21}
$$
The expectations here use the ordinary selected field, with $F=f_R(A)$. To prove it, discard the exception of Lemma 7 and upper-bound the remaining nonnegative integral by the sum over all classes with at least $c_*n$ free bits. For each class this size condition, $E$, and $W$ are measurable before exposing the free bits. Apply (20), then Cauchy–Schwarz over the revealed data. Each resulting squared integral is bounded by the unrestricted one in (21). The fixed number of classes is absorbed in $C$. Null sets for exterior observations can be treated by taking measurable versions on the encoded data.

With $m=0,u=1,W=g_R$, the left side equals $\mathbb E g_R^2$. Absorb the square root on the right by $2ab\le a^2+b^2$ to obtain the per-test estimate of Theorem 1. Sum inside a ball of radius $n^b$ and bound the exterior by the ordinary winner tail since $\mathbb E g_R^2\le\mathbb E f_R$. The number of interior squares is $O(n^{2b}4^n)$, and $P_n\ge c r^2$ by Jensen and localization. Choose $K$ sufficiently large. This proves (7).

With $m\ge1,W=1$, integrate over the $m$ partner arms. The three terms with indicators of $E$ in (21) give respectively the moments of orders $m+u,m,m+2u$ for the square. Sum using Cauchy–Schwarz. Localization gives $M_l\ge c_l r^{2(l-1)}$ for fixed $l\ge1$ by Jensen in a fixed ball. Thus all absolute errors are absorbed for sufficiently large $K,b$. This proves (9).

### 5.2. The cost of losing a short range of scales

For (8) use the exterior price and $W_0=r^\beta$. For each $R$, let $h_R$ be the probability over $B$ that minimization on $U_R^c$ wins in $R$. On ties use a measurable choice. The restricted cost is coercive. By uniqueness of the full winner and $R\cap U_R=\varnothing$,
$$
 f_R\le h_R\le \mu(B(z,3 W_0))
$$
for large $n$. Indeed the restricted winner agrees with the full one unless the latter is in the omitted set. The test $h_R$ is observed. Two independent draws from $\mu$ can lie in the same indicated disk for at most $C(W_0/r)^2$ possible grid centers and must then be within $6W_0$. Consequently
$$
 \begin{split}
 P_n^2
 &\le \left(\sum_R\mathbb E f_R h_R\right)^2
 \le E_n \sum_R\mathbb E h_R^2\\
 &\le C E_n(W_0/r)^2\,\mathbb P(|Y-Y'|\le6W_0)
 \le C E_n(W_0/r)^4 P_n .
 \end{split}
$$
In the last inequality condition on $\mu$, sum over neighbors of a fine square, and use $2ab\le a^2+b^2$. This proves (8). It also explains why using the full price throughout the inner disk of radius much greater than $r$ does not prevent (7).

### 5.3. What kinds of valleys can contribute?

Theorem 2 gives the strictly positive difference of exponential rates in (10). There is also a lower limit on the cost of making a single cell extremely heavy. For clarity, the following observation uses the additional input of Track 223, Theorem 14, for the price in question. For every fixed $K$ there is $a_K>0$ such that
$$
 \mathbb P\{\sup_R f_R>2^{-a_K n}\}\le C_K2^{-Kn}.
 \tag{22}
$$
Indeed outside its exceptional set every heavy branch in the polynomial window has all four child fractions at least $\lambda>0$ at half or more of its levels. Its terminal mass is at most $(1-3\lambda)^{n/2}$. Choose the light-cell cutoff smaller, and handle mass outside the window by Markov and the position tail. This is the maximum-mass consequence already used in Track 223, Corollary 33.

In particular the proposal of a cell of mass $r^{o(1)}$ on an event of probability at least $r^{1-\varepsilon}$ conflicts with that input, even if the cell is selected after seeing the price. On the other hand (10) shows that the part carrying almost all of $P_n$ has mass per cell **larger** than $P_n$ by a power, under its own weighting. For example, with $K>4$ and $a_K$ decreased if necessary, the band
$$
 P_n\,2^{\eta n}\le f_R\le 2^{-a_K n}
$$
carries a fraction $1-O(2^{-c n})$ of $P_n$. Its expected total ordinary mass is $O(2^{-c n})$. This quantifies the rare-cell requirement without specifying a tail shape for $H_D$.

### 5.4. A conditional bound for a known partner

For use with marked times we need a second estimate. Let $\mathcal V$ consist of the past observations off $K_R$ and the **whole** fresh arm $B$. Here the cut can be at any interior time, and the boxes can be placed as in (6). Then
$$
 \mathbb E\left[\mathbb P(Y\in R\mid\mathcal V)^2\right]
 \le C e^{-c n}\mathbb P(Y\in R)+C_K e^{-Kn}.
 \tag{23}
$$
The choice of sufficiently small $\tau$ is allowed to be different from (7). The radius and the direction are arbitrary as in (6).

**Proof.** Repeat the binary construction for $m=0$, including $B$ in the regularity test and the revealed data. Use a **large** fixed discount $d>4C+4$ where $C$ bounds both regular increments at $e$. Require $B$ regular at every eligible coordinate. No gap test is used. On any eligible bit set to one the objective at $x_j$ is below the value at $z$ by at least $q_j$, by (16) with tolerance less than one. The objective varies by $o(q_j)$ between $z$ and the test region in the state with bit zero, and this difference is unchanged by the flip. Thus a win requires all eligible bits zero. On each product with $N\ge c_* n$ free bits the conditional probability of a win is at most $(1-p)^N$. With $W=\mathbb P(Y\in R\mid\mathcal V)$, unchanged by these bits, bound the conditional integral of $W{\bf1}_{Y\in R}$ by
$$
 (1-p)^{N/2} W\,\mathbb P(Y\in R\mid\text{revealed data})^{1/2}.
$$
Sum the class estimates as in (21), absorbing the square root. This proves (23). $\square$

The known-partner estimate alone would give a bound relative to the first moment of $f_R$. The reversal argument was needed to obtain a gain relative to its much smaller second moment.

### 5.5. Information lost at an ordinary winner

The same argument detects the missing data before weighting by a collision. The two probability densities $f_R$ and $g_R$ relative to incoming law times counting measure satisfy
$$
 \sum_R\mathbb E\sqrt{f_R g_R}\le C e^{-c n},
 \qquad
 \sum_R\mathbb E f_R\log\frac{f_R}{g_R}\ge 2cn-O(1).
 \tag{23a}
$$
In the second formula the logarithm is evaluated under the ordinary winner law. The first follows by (21) with $m=0,u=1/2,W=\sqrt{g_R}$ and $\mathbb E g_R=\mathbb E f_R$. The contributions outside the polynomial window are at most the ordinary position tail by Cauchy–Schwarz. Jensen for the square root of the reverse likelihood ratio proves the second. In particular the ratio $f_R/g_R$ is at least $e^{cn}$ except with exponentially small ordinary probability after decreasing $c$. The observations are allowed to depend on the *candidate* square, so the divergence in (23a) compares joint laws of price and cell. No common observation sigma field across all squares is required.

For the trivial observations $g_R=\mathbb E f_R$, (23a) gives a positive linear lower bound for the mutual information between the retained price and the winning square. One also has
$$
 \mathbb E\sum_R\sqrt{f_R}\le C2^{(1-c')n}
 \quad\text{for some }c'>0 .
 \tag{23b}
$$
Use (21) with $W=1,m=0,u=1/2$ and sum $\sqrt{\mathbb E f_R}$ over the polynomial window by Cauchy–Schwarz. Outside it use Jensen on each square and sum in unit annuli by Cauchy–Schwarz, using at most $C(l+1)4^n$ squares in annulus $l$ and the stretched exponential position tail. The same proof works in Proposition 13. By concavity of the logarithm, the expected conditional Shannon entropy in bits is at most twice the base-two logarithm of the left side of (23b). Thus its rate lies strictly below two, while Track 223, Theorem 31, puts its lower rate strictly above one. The two strict statements still allow the second moment to have exponent one.

## 6. A quantitative comparison with a cylindrical projection

There are two logically different operations in the projection test. One can hide balls of small Euclidean diameter in the true state space. Or one can hide entire fibers over disks of the displayed plane. The second operation removes a cylinder of unbounded diameter in a model with a hidden coordinate. The proof of (7) uses the first operation. Here we show rigorously why the distinction matters.

Let $A,B$ be independent prices on $\mathbb R^3$ with a unique minimizer $X$ of their sum, with continuous coercive objective. Let $\pi$ project onto the first two coordinates. Set $f_R=\mathbb P_B(\pi X\in R)$, $P=\sum_R\mathbb E f_R^2$. Write $\lambda_A$ for the conditional law of $X$. Choose any lift $(z,t)$ of each planar cell center, using a common real $t$. Hide any open sets $U_{R,t}$ contained in
$$
 \{x:|\pi x-z|\le C W_0,\ |x_3-t|\le C W_0\},\qquad W_0=r^\beta ,
$$
including unions like (6) in three-dimensional balls. Let $g_{R,t}$ predict $f_R$ from the remaining price increments, and set $E(t)=\sum_R\mathbb E g_{R,t}^2$. Take measurably varying holes, for example translates of the fixed finite unions.

**Theorem 10 (hidden coordinate).** For any interval $I$ of length one,
$$
 \int_I (P-E(t))\,dt
 \le C W_0(W_0/r)^4 P .
 \tag{24}
$$
Thus for $\beta>4/5$, at almost every fixed height $t$, $E(t)/P\to1$ along dyadic scales, at an exponential rate in $n$. The same holds with any additional information about the incoming medium.

**Proof.** Use as a predictor the chance of a projected win in $R$ after minimizing over $U_{R,t}^c$. Its pointwise absolute error is at most $\lambda_A(U_{R,t})$, since only full winners in the omitted set can have changed. By the orthogonal projection identity,
$$
 P-E(t)\le\sum_R\mathbb E\lambda_A(U_{R,t})^2 .
$$
For each pair of conditional draws the integral over admissible heights is at most $C W_0$. The count of admissible centers is at most $C(W_0/r)^2$, and the two projections must be within $2CW_0$. The same neighbor bound as in §5.2 proves (24). For any $0<\theta<5\beta-4$ the integrated relative deficits multiplied by $2^{\theta n}$ are summable. Use Tonelli and exhaust the line by unit intervals. $\square$

There is also a first-moment check on (23a). The restricted predictor differs from $f_R$ in $L^1$ by at most $\mathbb E\lambda_A(U_{R,t})$. Its distance to the conditional expectation $g_{R,t}$ is at most the same quantity by contraction. Integrating the resulting triangle inequality and counting single points gives
$$
 \int_I\sum_R\mathbb E|f_R-g_{R,t}|\,dt\le C W_0(W_0/r)^2 .
$$
For $\beta>2/3$ the affinity therefore tends to one for almost every fixed lift, since the total variation bounds one minus the affinity. This is the opposite limit to (23a) in the genuine cut.

This countercheck does not use a value for the exponent in $3+1$ dimensions. It applies to the projected pair of genuine three-dimensional prices in Track 213 whenever that experiment exists. In particular one cannot reproduce the argument by picking one representative point of the hidden fiber above each planar cell and changing the price in small balls there. For a full three-dimensional winning cube a local proof could again work, with $r^3$ as the volume benchmark. Its projection has to sum over the hidden coordinate **before squaring**. For cylindrical omissions (24) makes no assertion. Nor does it identify a price on a slice with the price for a projected minimizer. This is the precise extent of the separation from the cylindrical example.


## 7. Geometry of the single-cost spectrum at its last time

Let $Z=D_{0,1}(0,0)-\mathbb E D_{0,1}(0,0)$ and let $\Gamma=\Gamma_D^Z$ have the normalized joint spectral law of Track 192, Theorems 13 and 16. For a general vector $V$ write $\nu_V$ for its unnormalized squared spectral measure, including any mass at the empty set. The projection of observing actions in an open spacetime set $O$ is multiplication by $\mathbf1_{\{\Gamma\subset O\}}$. The time projection is denoted by $\mathcal S$. Deterministic time cuts are absent and tensor factorizations across them hold. In particular avoidance of a closed set inside one time factor acts on that factor alone.

Use (5) with $r=2^{-n}$. For a spacetime point $(t,x)$ let
$$
 \mathcal B_j(t,x)=
 \{(u,y):\ \tau s_j/4\le t-u\le4\tau s_j,\quad
                       |y-x-w_j e|\le 3\xi w_j\}.
 \tag{25}
$$

**Theorem 11 (backward visits at a last time).** Fix a compact interior time range and the parameters in (5), $e,\xi$ as before. One can take arbitrarily small fixed $\tau>0$ along the sequence in §1.2 so that, almost surely, if $t=\max\mathcal S$ is in that range, every $x\in\Gamma_t$ satisfies
$$
 \#\{j\in J_n:\Gamma\cap\mathcal B_j(t,x)\ne\varnothing\}
             \ge c n
 \quad\text{for all sufficiently large }n .
 \tag{26}
$$
At every time of $\mathcal S$ with an open time gap immediately to its right, (26) holds with some $c>0$ and arbitrarily small choices of $\tau$, now allowed to depend on the point. The reversed statement holds at the opposite endpoints. At each such endpoint in the indicated direction of approach there are points of $\Gamma$ approaching through every open spatial cone with
$$
 \limsup \frac{|y-x|}{w(|u-t|)}=+\infty .
 \tag{27}
$$

The gain needed here is relative to $h$, the probability scale for the **last** time by Track 177, Corollary 10.2. This is much smaller than the probability scale $q(h)^2$ of merely hitting the slab.

### 7.1. A conditional localization estimate

Fix an interior compact time range and a dyadic $I=[t_0,t_0+h]$ in it. Write $A$ for the incoming column to $t_0$, $\mathcal L$ for the field on $I$, and $B$ for the whole outgoing column, including $\mathcal L$. Use $r=2^{-n}\asymp w(h)$. Then $n\asymp\log(1/h)$ and $h/s_j\to0$ uniformly on $J_n$ by (3). Below $n^C$ denotes a fixed polynomial whose exponent can increase.

For any cell $R$ centered at $z$ in a fixed polynomial window there is a disk $R^+=B(z,n^C r)$ such that
$$
 \mathbb P\{\text{the geodesic meets } I\times\overline R
                            \mid A,\mathcal L\}
 \le 2 f_{R^+}(A)+e_R(A,\mathcal L),\qquad
 \|e_R\|_2\le C_K e^{-Kn}.
 \tag{28}
$$
Here $f_{R^+}$ uses a completely fresh continuation from $t_0$. The estimate remains valid when conditioning on the whole past in place of its column. We give details because replacing a known layer by an independent one inside a conditional probability requires a relative comparison.

Replace $\mathcal L$ by an independent copy, keeping the continuation beyond $I$ fixed. Denote the new column by $\bar B$. On the meeting event the old start at $t_0$ is within $n^{C_1}r$ of $z$, with arbitrarily high exponential accuracy by *Midpoints* §2, “Bounds on motion”. Both full winners lie in a polynomial window with that accuracy. Uniformly for every start in this window and for $z$ there,
$$
 |B(x)-\bar B(x)|\le n^{C_2}q(h)
$$
outside the same type of error. Indeed use the old geodesic from $x$ to the fixed destination and reconnect to its position at the end of $I$ in the new field. Its first displacement is at most $n^{C_3}w(h)$, and the short corrections in both fields satisfy the global estimate. Reverse the comparison. Likewise the oscillations of $A$ and $B$ from the old start to $z$ are bounded by $n^{C_4}q(h)$ by reconnecting over depth $h$ on either side. Consequently, on a meeting, except for these errors,
$$
 (A+\bar B)(z)\le\inf_x(A+\bar B)(x)+n^{C_5}q(h).
 \tag{29}
$$
After integrating over the new layer and the continuation, the probability of (29) depends only on $A$.

Here is the relative comparison at (29), as in Track 223, equation (11). Use depth $u=n^a h$ in $\bar B$, radius $L=n^b w(u)$, and write $\Delta=n^{C_5}q(h)$. With arbitrarily high exponential accuracy all geodesics from starts in the polynomial window move less than $L/4$ on this depth. The minimizing segment from $z$ has a bend on an interior subinterval with mesh parameter $\lceil n^2\rceil$ in these units. The first conclusion uses the motion bound and the second the simultaneous bend lemma, on a polynomial endpoint window in the local units. Choose $b$ large. The polynomial in the discount bound below is independent of the later choice of $a$ since $u\ge h$ and the motion and correction bounds are simultaneous over those depths.

Let $V$ be the best value starting at $z$, confined on the short layer to $\overline B(z,2L)$, with the true continuation. Let $U$ be the best value starting outside $B(z,5L)$ and avoiding $B(z,3L)$ throughout the short layer. If the full new winner is outside $B(z,6L)$ and (29) holds then $U\le V\le U+\Delta$ with a regular witness. Given the time exterior and the data for $U$, apply the relative discount bound of *Midpoints* §5 to $V$ with upper endpoint $U+\Delta$ and width $2\Delta$. The displacement fixes the prescribed start and the other endpoint. This costs at most
$$
 C n^{C_6}\frac{\Delta}{q(u)}
       \mathbb P_{\bar B}(V<U-\Delta,\ U<\infty\mid A)
$$
after integration. For large $a$ the coefficient is at most one by (3). On the motion event that strict win forces the full new winner into $B(z,6L)$. Add the probability that it was already nearby. All failure probabilities, including an outlying full winner, can be kept as conditional expectations of indicators with arbitrarily small unconditional exponential probability. Their $L^2$ norms are small by contraction. This proves (28), since $L/r$ is polynomial. The argument for the disk on the right of (28) can instead use a containing square.

### 7.2. The loss of a spectral projection

Use closed past boxes as in (6) at cut $t_0$ and center $z$, and denote their union by $K_R$. Write $\mathcal A^-$ for the past action observations off $K_R$ and $P^-$ for their conditional expectation on the past factor. Denote the event of no spectral points later than $t_0+h$ by $C_I$. Then
$$
 \nu_Z\big(C_I,\ \Gamma\cap(I\times\overline R)\ne\varnothing,\
                  \Gamma\cap K_R=\varnothing\big)
 \le C n^C q(h)^2
       \big\|\mathbb E[f_{R^+}(A)\mid\mathcal A^-]\big\|_2^2
       +C_K e^{-Kn}.
 \tag{30}
$$

To see this, integrate out the field after $I$ and apply $P^-$, obtaining a function of $\mathcal A^-$ and $\mathcal L$. In the layer let $P^0$ observe the open complement of $I\times\overline R$ relative to that layer. The left side of (30) is the squared norm after applying $1-P^0$, by the joint resolution and time factorization. It is half the mean squared difference on two layer draws conditionally independent given these avoided observations. Lift the difference by using a common full past and a common continuation beyond $I$, and then integrating them conditional on the observed past and the two layers.

For these lifted costs the difference vanishes if both geodesics miss the closed obstacle. Each such path has its layer action preserved, so it is a trial in the other field. A compact path missing the closed obstacle has positive distance from it on the layer, and actions up to deterministic time boundaries are recovered by restriction. In all cases the cost difference is at most $n^C q(h)$ except on errors with arbitrarily small $L^2$ norm. This follows by reconnecting the two endpoints of the old geodesic on the layer and reversing, using motion and the correction bound in both marginal fields. Fourth moments handle the exceptional events. The conditional absolute difference is therefore bounded by $n^C q(h)$ times the sum of the two conditional meeting probabilities plus the controlled error. Apply (28) in each marginal, integrating over the unobserved past. Both main terms become the same $\mathbb E[f_{R^+}\mid\mathcal A^-]$, since the layers are independent of the past. Squaring proves (30).

**Summation.** Use a fixed $S\subset J_n$ of size at least $|J_n|/4$, with the same indices for all $R$. Apply (7) in per-test form to (30), then sum over cells in the polynomial window. For enlarged squares,
$$
 \sum_R\mathbb E f_{R^+}^2\le C n^C P_n
$$
by the neighbor argument of §5.2. Only a vanishing relative diameter in Lemmas 5–8 is required for the fixed polynomial enlargement. Thus (4) gives
$$
 \sum_R\nu_Z\big(C_I,\ \Gamma\cap(I\times\overline R)\ne\varnothing,\
                      \Gamma\cap K_R=\varnothing\big)
 \le C e^{-cn} q(h)^2 b(h)= C e^{-cn}h .
 \tag{31}
$$
Here the sum stays inside the polynomial window. The spectral compact set is bounded almost surely, so such windows eventually contain every relevant point. The identity $q(h)^2 b(h)=h$ pays for the union over time cells. A power gain relative to $q(h)^2$ alone would not have justified that union.

Choose $S$ by including each index independently with probability $1/2$. For any given spectral set and cell, if the number of hit past boxes among all $J_n$ is at most $c'n$, the probability of missing them all and having $|S|\ge |J_n|/4$ is at least $2^{-c'n-1}$ for small enough $c'$ and large $n$. Condition on excluding the hits and use the binomial tail on the remaining indices. Average (31) and take $c'$ small compared to $c$. The left side with the avoidance condition replaced by at most $c'n$ hits is therefore $O(h e^{-c'' n})$.

Sum over the at most $1/h$ intervals and then over $n$, taking for each $n$ a dyadic $h$ comparable to a hit of $w(h)=2^{-n}$ by (3). At $t=\max\mathcal S$, the cell containing it satisfies $C_I$ and every square containing a point of its fiber is hit in that layer. For $x\in\overline R$ and $t\in I$ the boxes tested relative to $(t_0,z)$ lie in (25) for large $n$, since $h/s_j\to0$ and $r/w_j\to0$. Borel–Cantelli proves (26). The last time lies in $(0,1)$ almost surely since $Z$ is centered and deterministic times are absent. One can exhaust the interior by compact subintervals.

### 7.3. Endpoints of gaps

For completeness the last-time proof transfers to the whole spectral resolution of any fixed dyadic interval. Use a total family of bounded Lipschitz cylinder functions of finitely many prescribed point costs in that interval. Away from their finitely many time endpoints the active trips are uniformly interior on each compact subrange. The absolute difference in the proof of (30) is bounded by the Lipschitz constant times the sum of the corresponding trip differences. Inactive trips have zero difference. Use (28) for each active trip, then (7) for its own incoming price and the same boxes, and the finite-sum square bound. Extra independent past pieces do not change the conditional expectation of that trip's prediction. This gives (31) for each cylinder with constants allowed to depend on the cylinder and compact time range.

For the transfer state the property as existence of a positive fraction and a sufficiently small $\tau$ from a countable sequence, with any requested upper bound on $\tau$. The spectral projection of failure is zero on a countable total family, hence zero. Deterministic trip endpoints in that family are absent. Use the tensor resolution for the restriction of $\Gamma$ to each dyadic interval. Every time with a right gap is the last time in a sufficiently small such interval containing it in its interior, apart from the null dyadic boundaries. This proves the assertion simultaneously. Time reversal gives the other direction. Finally use countably many cones and windows, narrowing the aperture when necessary. In (25) the displacement has norm at least $(1-3\xi) w_j$, whereas $w(|u-t|)\le C(4\tau)^{(1+\sigma)/2}w_j$. Taking $\tau$ arbitrarily small proves (27). $\square$


## 8. Geometry seen by the canonical time measure

Write $\mathfrak m$ for the diffuse time measure of *Content*. By *Overlaps*, the fiber consists of one point $x_\Gamma(t)$ at $\mathfrak m$-almost every time. Write $\mathfrak m^\Gamma(dt,dx)=\mathfrak m(dt)\delta_{x_\Gamma(t)}(dx)$. We now use this marked measure, including the zero-perturbation case of the overlap identity. Its mean for the unit axial cost is $dt$ times the law of the geodesic location at $t$.

**Theorem 12 (visits from a marked point).** For $\nu_Z$-almost every $\Gamma$, at $\mathfrak m$-almost every $t$, (26) and its forward version hold at $x_\Gamma(t)$, with arbitrarily small choices of $\tau$ and positive constants in each compact interior time range. In particular (27) holds in both time directions and in every spatial cone. One may require the conclusions simultaneously for every window $0<\beta<\gamma<1$ by using countably many recessed rational windows.

The proof needs an inequality for resampling outside a small time interval. The fields in that inequality need not be coupled by a homogeneous Ornstein–Uhlenbeck perturbation.

### 8.1. A projected overlap bound

Let $I$ be an interior dyadic time cell and $K$ a closed union of finitely many boxes strictly before $I$. Draw two fields using identical data on $I$ and identical later data, and drawing the past before $I$ independently twice conditional on its actions off $K$. Write $X,X'$ for the two axial geodesics. For a closed spatial square $R_0$,
$$
 \int {\bf1}_{\{\Gamma\cap K=\varnothing\}}\,
                \mathfrak m^\Gamma(I\times R_0)\,d\nu_Z
 \ \le\ \int_I\mathbb P\{X(t)=X'(t)\in R_0\}\,dt .
 \tag{32}
$$

**Proof.** Denote the past conditional expectation, extended by the identity on the rest, by $P$. The left side is the nonnegative quadratic form with spectral multiplier $\mathfrak m^\Gamma(I\times R_0)$ evaluated on $PZ$. Indeed $P$ is precisely spectral avoidance of $K$. This multiplier acts on the factor for $I$ alone. The count approximation and restriction property in *Content* give this for time, and the spatial mark on the interior of $I$ uses just the restriction there by *Overlaps*. Endpoints are null. Consequently the form on $PZ$ is the integral of the layer forms with the time exterior held fixed. One can first truncate the multiplier and prove the identity on simple tensors, then use monotone convergence. This form is lower semicontinuous in $L^2$ by the same truncation.

Approximate the axial cost by cutting at the ends of $I$ and using finite grids of pairs $(a,b)$ of endpoints in increasing balls, including zero and becoming dense. The price of a pair consists of the two exterior point costs. In place of the minimum of the priced layer costs $v_i$ use $-\epsilon\log\sum_i e^{-v_i/\epsilon}$ with $\epsilon\log(\#\text{pairs})\to0$. Subtract the same deterministic centering constant. The approximations converge in $L^2$ by composition, continuity, the true minimum below and the zero-pair trial above, allowing the vanishing soft minimum error. Each is a smooth cylinder in the layer with first derivatives given by nonnegative weights summing to one. The second derivatives are bounded for each finite approximation. Applying $P$ averages the exterior prices **inside the smooth functional**, in the sense of conditional expectation of that functional. Its derivatives in the layer variables are the conditional averages of the weights.

Apply the $u=0$ identity in *Overlaps* to this averaged function on the layer in the original units. The identity for spatial Borel tests follows by equality of the finite measures. Expanding the derivative product is equivalent to drawing the two pasts conditionally independently and, in their common layer, drawing two endpoint pairs independently with the respective smooth weights. The integrand is the probability that the selected layer geodesics are equal at time $t$ and in $R_0$. This computation is valid with the common future held fixed. It uses no differentiation of minimizing endpoints.

In either realization, the probability of choosing a pair with excess more than any fixed $\delta>0$ over the grid minimum is at most $(\#\text{pairs})e^{-\delta/\epsilon}$. Concatenating the selected geodesics with the exterior minimizers thus gives almost minimizing full paths in probability. Compact action sublevels and uniqueness imply convergence in probability in the uniform topology to the respective full geodesics. The condition of equality at a given time in a closed square is closed. Hence the limsup of the integrated probabilities is at most the right side of (32), for instance by also drawing a uniform time in $I$. Lower semicontinuity on the spectral side proves (32). Equality in this limit is unnecessary. $\square$

### 8.2. Proof of Theorem 12

For the grid and time cells of §7 take past boxes centered at $(t_0,z)$ as in (6), enlarging the depth interval to $[\tau s_j/2,3\tau s_j]$. Write $K$ for their union over a deterministic $S$ of size at least $|J_n|/4$. For each $t\in I$ all the original boxes placed relative to $(t,z)$ are contained in this enlarged union for large $n$. The union remains strictly before $I$.

In the coupling in (32), at the cut $t$ the two pasts are independent draws conditional on the past off $K$, and the whole arm after $t$ is common. This follows by time factorization, since the intervening part of the layer from $t_0$ to $t$ is observed in full. Thus the chance that the two positions belong to a common specified square is the squared norm of the conditional probability of that square given the past off $K$ and the whole partner. It is bounded above by (23) by inclusion of observations. We may enlarge $\overline R$ slightly in applying (23), or use the absence of boundary mass from *Midpoints* C. Sum over the squares of the polynomial window in (32). The ordinary hit probabilities sum to at most a constant at each $t$. We obtain
$$
 \sum_R\int {\bf1}_{\{\Gamma\cap K_R^{\rm enlarged}=\varnothing\}}\,
        \mathfrak m^\Gamma(I\times\overline R)\,d\nu_Z
           \le C h e^{-c n}.
 \tag{33}
$$
This time the factor $h$ comes from the time integral itself. The random-subset argument after (31) applies to this finite marked measure. Sum over the time cells and over $n$. At any marked point inside $I\times\overline R$ the enlarged boxes are contained in (25) for large $n$. Borel–Cantelli for $\nu_Z(d\Gamma)\mathfrak m^\Gamma(dt,dx)$ and then Fubini prove the assertion. This measure has total mass one by the overlap formula for the axial cost. Reverse time for the forward statement. $\square$

### 8.3. What the mark cannot detect about returns

There is a useful check on the quantifier in Theorem 12. For the zero upper box dimension compact displacement set $C_0$ used in Track 192, §17, almost surely the $\mathfrak m$-mass of times participating in a $C_0$-return is zero **throughout** the range of (3). Here is a proof independent of the cone conclusion.

Take separated dyadic time intervals $I_1,I_2$. On product spectral vectors for these intervals the two samples are independent. For a smooth cost cylinder in the first factor, its mean spatial mark on $I_1$ is absolutely continuous with respect to area. Use *Overlaps* at zero, bound the absolute derivative products and discard the equality indicator, then use the interior point densities of *Midpoints* and integrate in time. For a smooth cost cylinder in the second factor its spatial spectral set $Y_2$ almost surely satisfies $|Y_2\pm C_0|=0$. Indeed the layer covering estimate in Track 192, proof of Theorem 16, covers each occupied layer at resolution $h$ by polynomially many disks of radius $(1+|\log h|)^C w(h)$ eventually almost surely. The expected number of occupied layers is $O(1/b(h))$ by the one-layer bound of *Spectrum* or Track 192 (59) on interior pieces. Work first on closed subintervals away from the finite trip endpoints. Markov and Borel–Cantelli allow a loss $h^{-\epsilon}$ along dyadic scales. The resulting area after adding $C_0$ is bounded by
$$
 h^{-\epsilon-o(1)}\,w(h)^2/b(h)
 = h^{-\epsilon-o(1)}q(h)^3\longrightarrow0
$$
for $0<\epsilon<3\sigma$. Exhaust the interior pieces, using absence of the deterministic endpoints. Independence therefore makes the first mark of $Y_2\pm C_0$ zero. The vanishing event transfers by tensor density, applied to the spectral projection where the marked mass is positive. Add the time exterior as a third factor and take a countable union of interval pairs.

Thus even a conclusion excluding returns at almost every marked point leaves the precise exceptional set on which returns can occur. The same issue would arise under a tilt by a strictly positive function of the total mass of $\mathfrak m$. In particular the factor $e^{-u\mathfrak m([0,1])}$ at finite $u$ in *Overlaps* does not settle it.


## 9. The Gaussian benchmark and the other adversarial models

### 9.1. A static theorem at roughness one third

The distinction between projection and minimization is already present in a Gaussian experiment. Here is a check that also gives a rigorous result about that benchmark.

**Proposition 13.** Let $A,B$ be independent isotropic fractional Brownian fields in the plane with exponent $\alpha=1/3$, normalized by $\mathbb E(A(x)-A(y))^2=|x-y|^{2\alpha}$. Add $c|x|^2$ to the sum with fixed $c>0$. Use $w_j=2^{-j}$ and $q_j=w_j^\alpha$ in the spatial tests. Then (7) for the exterior price, (8), (9) and (10) hold. There is no invocation of (4) in this assertion.

**Proof.** We supply the replacements for the dynamic inputs. The elementary covariance identity for this field gives the anchored spectral representation with density $C_\alpha |p|^{-2-2\alpha}$. Indeed the integral of $|e^{ip\cdot x}-1|^2$ against that weight is finite, positive for $x\ne0$, and proportional to $|x|^{2\alpha}$ by rotation and dilation. Polarize and realize the field using a real Gaussian isometry on the corresponding Hilbert space, with the usual conjugate symmetry. The following two consequences will be useful.

First, the rescaled increments at $z$ on the disk of radius four have bounded $\zeta$-Hölder norms for all but $\epsilon n$ of the tests, with failure probability $C_K e^{-Kn}$ for any fixed $\epsilon,K>0$ and suitable bound, where $0<\zeta<\alpha$. Here is a direct tail argument. On the fixed square $[-4,4]^2$ test adjacent grid differences at mesh $2^{-l}$ for every $l\ge0$. At each $j$ divide the physical difference by $(w_j2^{-l})^\alpha$. For a fixed $l$ and one arbitrary edge at each of a list of distinct indices, the covariance matrix has bounded row sums independently of the edge choices. Indeed the covariance of increments of lengths $a,b$ is bounded by $C\min(a,b)^{2\alpha}$ by the $2\alpha$-Hölder bound on $|x|^{2\alpha}$. After normalization the bound is $C2^{-\alpha|j-j'|}$. For $k$ chosen edges the chance that every standardized difference exceeds $T$ in absolute value is at most $2^k e^{-c k T^2}$, by taking a signed sum for each choice of signs.

If more than $\epsilon n$ indices have a violating edge for $T_l=L2^{(\alpha-\zeta)l}$, some $l$ has at least $\epsilon' n/(1+l)^2$ such indices, for suitably small $\epsilon'$. Sum over index sets and at most $C4^l$ choices of edge per index. The resulting bound is at most
$$
 \sum_{l\ge0}\exp\left(C n-c\epsilon' n L^2
                  2^{2(\alpha-\zeta)l}/(1+l)^2\right)
$$
for $L$ large, which has the required rate. Dyadic chaining gives the asserted Hölder norm since the increments vanish at the center. The quadratic term has negligible variation in the normalized units on the polynomial window. The same edge estimates on a single unit square and Gaussian tails at integer points give stretched exponential localization of the winner by comparison with the quadratic. Uniqueness follows by separating any two disjoint rational closed disks with positive separation by a smooth plateau equal to one on one and zero on the other. The plateau modulo constants is a Gaussian shift direction by the spectral formula below. Condition on the orthogonal complement of this direction. Equality of the two minima specifies one value of a continuous normal variable. A countable union suffices.

Second, fix a smooth nonnegative bump $\psi$ of maximum one at zero, supported in $B(0,\omega)$ with $\omega<\xi$. The deterministic functions
$$
 h_j(x)=w_j^\alpha\psi((x-x_j)/w_j)
$$
can be included, modulo constants, with a fixed positive amplitude in an independent Gaussian component of the arm. Their shift inner product is a constant times
$$
 \int \widehat h_j(p)\overline{\widehat h_k(p)} |p|^{2+2\alpha}\,dp.
$$
This follows by representing the linear functional of the Gaussian isometry producing the shift, using Fourier inversion with the constant term subtracted. If $w_j\le w_k$, using the Fourier bound $Cw_j^{2+\alpha}$ and integrating the rapid decay of the other transform gives an absolute bound $C_\psi(w_j/w_k)^{2+\alpha}$. The Gram matrix has bounded row sums. Thus for small fixed $b_*>0$ the field decomposes in law as
$$
 A_{\rm rest} + b_*\sum_{j\in S} N_j(h_j-h_j(0)),
 \tag{34}
$$
where $N_j$ are independent standard normals independent of the residual field. Indeed the row bound makes the indicated sum of rank-one covariance forms at most the original covariance for every finite list of evaluations. The positive residual covariance defines a Gaussian field, continuous by the same increment bound. The disks are disjoint. Conditional on the residual field, the standardized gaps at the centers contain independent normal variables of variance $b_*^2$. For the gap estimate (14) use a preliminary bump of fixed radius smaller than $1/20$ in a fresh partner, independent of the later choice of the switching radius. Conditioning also on $A$ gives a bound $(C c_0)^k$ for $k$ prescribed small gaps. The same subset argument as in Lemma 5 applies.

Now split the standard normal law in (34) using the pairs $(N,N-d/b_*)$ restricted to $|N|\le M$. The first marginal is dominated by the standard normal law, and the second by a finite multiple because the input lies in a fixed bounded interval. Choose $M$ so the mass is arbitrarily close to one and use precisely the mixture in §3.1. Switching a bit changes the relative price only on the indicated disk, with exact discount $d q_j$ at its center. For $m>0$ first choose the regularity and gap constants with a preliminary gap test as above, then $d=c_0/8$ and $\omega$ small enough for the oscillation comparison. All eligibility tests can be read with that bit zero, independently of other bits, since changes on other disks leave the increments from $z$ on this disk unchanged. More explicitly, on the zero option require bounded normalized center value and a bounded $\zeta$-Hölder constant on this disk, with the bound enlarged by $d\|\psi\|_{C^\zeta}$ from the original test. Require each zero-option gap to be at least $c_0/2$ and the zero-option objective throughout the disk to exceed its value at $z$ by at least $c_0/3$ in normalized units. On an actual win the regular indices with (14) pass these tests, since moving to zero only increases the objective on the disk. When $m=0$ only the value and Hölder tests are needed. Include the same regularity between $z$ and the test square, which is unchanged by all switches. Thus the product assertion of Lemma 7 holds with one class.

For (19) and the fresh change, choose a smaller bump in $B'$ after the regularity constants are fixed. Use (34) anew for that draw. With arbitrarily high exponential accuracy all but the prescribed small fraction of its coefficients lie in a fixed large bounded interval, by the binomial bound. On this interval subtracting a fixed amount from one coefficient has bounded output density. This applies to every item of the finite menu. It gives the same multiplicative gain in Lemma 8, since the fresh spatial change is an exact smooth bump. Lemma 9 and §5.1–2 finish the proof. $\square$

The reported finite-grid slopes near $0.93$ in Track 240 §4 are consistent with Proposition 13. The proposition gives no analytic sign of $D_2^{\rm ann}-1$ for that field. In the static experiment there is neither an axial fluctuation index related by (4) nor a marked spacetime spectrum of a directed metric. The Gaussian decomposition (34) used positivity of a residual **Gaussian covariance**. An identical norm for deterministic shifts of a non-Gaussian law would not give this decomposition.

### 9.2. Dimension, temporal noise and the zero-power boundary

The following distinctions apply separately to the prediction results, the moment results and the two spectral theorems.

* **An extra transverse coordinate.** For the projected winner Theorem 10 proves failure of (7) with small-diameter deletions on a fixed lift, at almost every lift. This also pinpoints the problem in (19). At a projected win the objective at $(z,t)$ on that lift can be macroscopically above the optimum. The estimate $G\ge-o(1)$ relative to that center and the comparison of the center with the winning region are then unavailable. A fully three-dimensional version of the binary argument for genuine cubes would use three-dimensional probabilities. Strict separation of orders and the visit conclusions alone are compatible with a putative $\kappa(3)\simeq0.186$. Projecting visits from the true random spatial mark could preserve conical visits. We use no claim that the cone conclusion by itself separates dimensions. A two-dimensional slice of both prices restores planar minimization but need not have the dynamical collision identity of the original trip.
* **Edwards–Wilkinson and the two-dimensional Gaussian free field.** At zero power the lower exponent $\sigma$ in (3) is unavailable. The fine annular weights in Lemma 4 need not be summable, and $v=q(\tau s_j)/q_j$ need not approach zero in §2.2. The continuum planar free field also lacks the continuous point values used in the minimization, the gap comparison and the Gaussian edge estimates. A fixed smoothing changes the arbitrarily fine scale experiment. Neither the moment proof nor the spectral proof takes this limit.
* **Riesz-Drift.** The spatial covariance $|x-y|^{-\gamma_0}$ couples disjoint regions. The confinement event in §2.2 has no supplied independence from the avoided action data, and the product of confined tests in Lemma 5 is unjustified. A spatially correlated Gaussian *driving noise* does not imply a decomposition (34) for the minimized price. The joint projection and marked overlap inputs are not consequences of this drift model.
* **Pareto-Drift.** Spatial independence of the Poisson environment does not give the second assertion of *Pairs*, “Short fast trips”. With a power tail, an additional fixed fractional saving can retain a positive fraction of the probability of the original fast event. One cannot infer (15) with conditional error $o(1)$ from such a tail. This identifies a missing estimate in the binary proof, without asserting that all alternative couplings fail. Moreover the classical Poisson resolution on spacetime has finite configurations in each chaos and its squared spectral measure is a mixture over finite orders. A nonempty finite configuration cannot satisfy the positive-frequency statement (26) at its last time. The diffuse canonical measure and (4) used here have no such Poisson justification.

For comparison, a power law $q(h)=h^k$ gives spatial exponent $\alpha=2k/(1+k)$ and collision exponent $2-3\alpha$. The comparison $2(2-3\alpha)=d_\perp$ yields $(4-d_\perp)/(8+d_\perp)$. In three transverse dimensions this threshold is $1/11$. The estimate $0.186$ is used only as a stress test. It is not a theorem about that model.

## 10. What remains at one fifth

### 10.1. Growth, returns and the radial sign

For the strict lower test it is important to use the displacement set $C_0=e K^{(0)}$, where only the square-indexed binary digits of $K^{(0)}\subset[0,1]$ are free. Track 192, Theorems 28 and 30, and the single-cost upgrade of Track 222, Theorem 2.3, distinguish
$$
 \exists (s,x),(t,y)\in\Gamma,\quad s<t,\quad y-x\in C_0
$$
from ordinary equality $x=y$. The former has zero probability for the single axial cost in **every** law exactly when $\kappa_->1/5$, using the earlier tracks' inputs. Ordinary equality is already absent under their bounded one-fifth contact hypothesis $\liminf_{h\downarrow0}q(h)/h^{1/5}<\infty$. The adverse law selected in Corollary 3 has a lower bound on that quotient. It need not have a bounded subsequence. Neither type of contact is automatically an exactly scaling law.

At an exactly scaling law the radial variogram $V(r)=\mathbb E(H_D(re)-H_D(0))^2=C r^{2\alpha}$ satisfies in the plane
$$
 \Delta_4 V(r)=\frac1r\frac{d}{dr}\big(r V'(r)^3\big)
           =(2\alpha C)^3(6\alpha-2)r^{6\alpha-4}.
$$
Thus the strict sign agrees with $k>1/5$ in that case. For varying units the sign of a pointwise derivative requires more information. In particular (4) compares scales, and differentiating a two-sided comparison is invalid. The same caution applies to replacing the normalized source of Track 214, equation (1.9), by a lower bound on a norm of a score. Its source is a signed correlation. In *Velocity* the comparison of the nonlinear and linear temporal estimates has dimensional factor $w^{2-d_\perp}/q^2$. For $d_\perp=2$ this goes to infinity already for every $\sigma>0$ in (3). For $d_\perp=3$ it is $1/(w q^2)$ and also goes to infinity. The power of $w$ changes but the divergence does not reverse there. The strict information inequality $IV>1$ supplies no value for the normalized signed source. We do not obtain its required bound $2/3$.

The full-plane shift dichotomy of *Translations*, the score estimates of *Scores* and their varying-unit extensions in *Frequencies* distinguish equivalent shifts from singular ones. Absolute continuity by itself has no quantitative cost for simultaneously imposing a prescribed number of discounts. Sections 2–4 instead use the bounded density cost of one fixed short crossing and the second-order cost of biasing its binary representation. The clock transformation in *Clocks* assumes exact scaling and controls particular time variations of the action. Its weighted Poincaré inequality gives no estimate here for the squared exterior predictor at a moving cut. The random shear dichotomy of *Shearlaw* concerns the spectral measure class under a change of frame. An almost sure assertion in one such frame at marked points is still subject to the exceptional-set obstruction in §8.3.

### 10.2. A concrete unsolved inequality

A remaining sufficient inequality can be stated without spectral language. At every adverse contact law of Corollary 3, find a fixed late window, for example $9/10<\beta<\gamma<1$, and exterior-price statistics $T_R$ with
$$
 \liminf_n\frac{-1}{n}\log_2
 \frac{\big|\mathbb E\, T_{Q_n(Y)}\big|^2}
      {\sum_R\mathbb E |T_R|^2}\ \le\ 1 .
 \tag{35}
$$
Here $Q_n(Y)$ is the cell of $Y$, and each $T_R$ observes only the retained price outside the disks in (6) for the candidate $R$. Require positive finite denominator. Cauchy–Schwarz bounds the quotient by the exterior version of $E_n$, attained by $T_R=g_R$. Thus (7) would contradict $P_n\le Cr$ even at equality in (35). The deterministic comparison in §5.2 gives only $c(r/r^\beta)^4 P_n$. It loses a fixed power in each fixed window. Shrinking the window after taking a limit does not remedy this, since the exponent in (7) can shrink too.

In terms of the two collision laws, (9) proves a strictly positive rate gap throughout the family. It gives no numerical lower bound on that gap sufficient to overwhelm the excess of the ordinary conditional dimension over one from Track 223. The split between the two laws is a source of gain whose magnitude remains undetermined. The variational fast-ray cost of Track 227 and the asymmetric large-deviation comparisons of *Hills* and Track 220 do not compute the reciprocal probabilities in (18) for the moderate discounts used here. That is why no tail asymptotic has been substituted for $c_1$.

### 10.3. Dependencies and checks

| Conclusion | Inputs used beyond elementary estimates | Scope |
|---|---|---|
| (7), (8) | *Pulses* bounds and association, *Midpoints* action and motion bounds, *Braids* lowering, *Pairs* short fast trips, *Rays* stabilization for stationary heights, the annular method of Tracks 177 and 223 | Genuine cut, no exact scaling |
| (9)–(11) | Above plus the bend and relative discount argument for (14) | Fixed integer number of partners, any fixed positive moment increment |
| Corollary 3 | (4) and contact selection from Track 177 | Strict tests over the whole family |
| (22) | Track 223, Theorem 14 | Imported maximum-mass consequence |
| (24) | Uniqueness and conditional independence of the fresh draws | Arbitrary hidden-coordinate cut |
| (26) at gap endpoints | (7), *Midpoints* relative discount, Track 177 (33), Track 192 joint resolution | Single axial cost, then tensor density |
| (26) at marked times | (23), Track 192, *Content* and *Overlaps* | Almost every point of the canonical mark |
| Proposition 13 | Explicit Gaussian representation and the thinning argument | Static fractional Brownian prices only |

The earlier numerical reports and the companion papers' internal reviews are background. No numerical experiment is used as a proof step. The new arguments are the binary representation with free choices, the gain from erasing a positive fraction of ones at second-order change-of-law cost, and the two transfers to the spectrum. In auditing them the particularly sensitive steps are (17), which keeps unexposed alternatives from invalidating regularity, (19), where the newly drawn arm is changed, (28), where the short known layer is integrated out by a relative estimate, and (32), where the inequality direction is determined by lower semicontinuity and the closed coincidence condition. Neither a proof of (35) nor a strict numerical improvement of the lower index is claimed.


### Source guide

The internal citations refer to the supplied manuscripts, with their original theorem numbers. In the campaign library the foundational texts used here are the v1 versions of *Pulses*, *Braids*, *Midpoints*, *Pairs*, *Rays*, *Delta* and *Spectrum*. The relevant part of *Hills* is its fast-trip variational theory. The concentration in (15) is specifically the short-trip lemma in *Pairs*. The hidden-coordinate comparison of §6 is proved here.

| Campaign source | Material used or compared |
|---|---|
| Round 16, Track 177 | §§3, 5, 9–10 and 17 on annuli, fresh arms, prediction, collision and contact selection |
| Round 17, Tracks 192 and 194 | Joint resolution, spatial returns, alignment and the radial variogram criterion |
| Round 18, Tracks 213 and 214 | Cylindrical projection, information at a midpoint, and the normalization of the signed source |
| Round 18, Tracks 220 and 222 | Large deviations of valleys and the single-cost return test |
| Round 19, Track 223 | §§3–5 on local changes, §8 on fixed centers, §§10 and 17–18 on branch splitting and moments |
| Round 19, Tracks 227, 240 and 242 | Gaussian benchmark, numerical context and dimensional check of the score comparison |

The separate persistent workspace supplies *Content* (local time measure), *Overlaps* (single-point marks and the identity at zero perturbation), *Encounters* (among the inputs to *Overlaps*) and *Shearlaw* (measure-class dichotomy). *Translations*, *Scores*, *Frequencies*, *Velocity* and *Clocks* are compared in §10.1. The proof of (32) uses *Overlaps* for smooth functions of the costs of a single aligned time cell, which is within its stated test class.

