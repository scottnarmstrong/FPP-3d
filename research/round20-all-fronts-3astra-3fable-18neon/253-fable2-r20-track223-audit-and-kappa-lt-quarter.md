# Track 253 · Hostile referee audit of Track 223 and an independent attack on the heavy-cell tail

Round 20 · Front 2 ($\kappa_+<1/4$) · `Claude Fable 5.2 (xhigh)`, `claude-5` · cross-family audit of `gpt-6.3-astra` Track 223

**Status of this report.** Part I audits all 33 numbered results of Track 223 line by line against the foundation library. Part II is an original attack on the remaining obstacle. The strict bound $\kappa_+<1/4$ is **not** proved here. The Executive Summary at the end of the file states exactly what is and is not established.

**Sources opened for the audit (all read-only).** Track 223 in full (1,456 lines). Upstream statements were checked against their sources verbatim, not against Track 223's paraphrase: *Midpoints* §2 (global correction bound, motion bound, fast-trip rate), §3 (twins lemma, no interior bubbles, counting distinct restrictions), §4 (pin lemma, two fast layers, Theorem C), §5 (bend lemma, relative discount lemma, many comparisons, slack corollary); *Pairs* §4 (short fast trips); *Braids* §3 (spatial independence of action data, lowering costs locally, disjoint-occurrence comparisons, Gaussian monotonicity paragraph); *Delta* §2 (association, spatial variance inequality) and §3 (unit test, both rough prediction bounds); *Pulses* A–C; *Rays* A; Track 177 §§1, 3, 8–10, 17 (Lemma 3.1, Theorem 8.1 (25), (29)–(34), Corollary 17.2). Track 177 itself was audited `63/63 PASS` in Round 17 (Track 207), so its statements are used here as certified inputs; the foundation papers remain unrefereed manuscripts and every verdict below is relative to them, exactly as Track 223 declares.

**Verdict legend.** `PASS`: statement and proof re-derived, no change needed. `PASS-WITH-MINOR-FIXES`: statement correct and proof sound, but a hostile referee would require the listed verbatim insertions (wrong range, missing sentence, unstated order of constants). `SPLIT`: part passes, part needs relabeling. `GAP-FOUND`: a step fails or is unsupported.

**Outcome in one line.** `0 GAP-FOUND`, `1 SPLIT` (a headline relabel, not a mathematical defect), `21 PASS`, `11 PASS-WITH-MINOR-FIXES`. The main chain (18)–(23), (34), (37), (61), (64)–(66), (75)–(78), (81), (84)–(89) survives. The four links flagged by the author in §19.3 were each re-derived independently and each holds; the reasons are recorded at Results 2, 20, 26 and 30.

Equation numbers in parentheses are Track 223's unless prefixed. "Fix" entries are verbatim replacement or insertion text.

---

# PART I — Audit of Track 223, Results 1–33

## 1. Setup, inputs (1)–(3), and Theorem 1

### 1.1 The inputs (2) and the equivalence (3)

Checked, not numbered results but everything rests on them.

* $P_n=\mathbb E x_n=\mathbb E\sum_R p_A(R)^2$: expand over $R$ and condition on $A$. Correct.
* $P_n\asymp r^2/a(r)^3$ is Track 177 (33)–(34) with $r=w(h)$: $h/q(h)^2=w(h)^2/q(h)^3$. The ball-to-grid passage (factor nine) is the standard neighbor inequality. Correct.
* Arithmetic of $d(k)=(2-4k)/(1+k)$: with $q(t)\le Ct^k$ one gets $t\ge cr^{2/(1+k)}$, $a(r)=r^2/t\le Cr^{2k/(1+k)}$ and $r^2/a^3\ge cr^{d(k)}$. Values $d(1/5)=1$, $d(1/4)=4/5$, $d(2/7)=2/3$, $d(1/3)=1/2$ confirmed numerically (check file `check_thm17.py`).
* The contact selection in (3) is Track 177 Corollary 17.2 with reversed inequalities (the cocycle $\log(2^kq(1/2))$ under the change of units by $1/2$, open cover of the compact family, uniform gain, contradiction with the upper extremizer of *Pulses*). I re-derived it: if no law has all partial sums nonpositive, compactness gives a waiting time $J$ and gain $\epsilon>0$ uniform over $\mathcal R$, hence $q_D(u)\ge cu^{k-\epsilon/(J\log 2)}$ for every $D$, and changing units turns this into the ratio bound defining $\kappa_+\le k-\epsilon'$. Correct.

One remark for the record: the bound $\max_R m_R\le Cr^2$ is quoted from *Midpoints* C, which treats the point trip. It is used for four arms only in the point experiment (Theorems 6, 7), so nothing depends on a stationary version. For completeness the stationary version holds by the same translation argument (the set of winners for all terminal points in a unit disk is finite with bounded moments by the counting proposition applied on $[-1,1]$).

### Result 1 · Theorem 1 (separation of the two collision laws) — **PASS**

Re-derivation. $\mathbb E[x_ny_n]=\sum_R\mathbb E[\mathbf 1_{Y\in R}\,p_A(R)p_B(R)]\le\sum_R\mathbb E p_A(R)\,\mathbb E p_B(R)=\sum_R m_R^2\le\max_R m_R$. The affinity is $\mathbb E\sqrt{x_ny_n}/P_n$ and Cauchy–Schwarz gives (5). For (7), $\mathrm{KL}(\mathbb Q^A\Vert\mathbb Q^B)=-2\,\mathbb E_{\mathbb Q^A}\log\sqrt{y_n/x_n}\ge-2\log(\text{affinity})$. For (6), $\mathbb E_{\mathbb Q^A}[1/x_n]=1/P_n$ exactly (positivity of $x_n$) and $\mathbb E_{\mathbb Q^A}y_n\le Cr^2/P_n$; Markov with $P_n\ge ce^{-dL_n}$ gives both displayed bounds with $C_\epsilon=C/c$, no further loss. The rates $2-2d$ are $2/5$ and $2/3$. No fix.

## 2. Theorem 2 and Lemma 3 (finite-slab comparison, arbitrary prices)

### Result 2 · Theorem 2 (comparison with a free choice of both outer endpoints) — **PASS-WITH-MINOR-FIXES**

**The relative near-minimum estimate (11).** The discount lemma of *Midpoints* §5 reads, for a regular restricted minimum $V$, $\mathbb P\{t-b\le V\le t,\ V\text{ regular}\}\le Cm_0^Cb\,\mathbb P\{V<t-b\}$ for $0<b<cm_0^{-C}$ ($m_0$ the bend mesh), conditionally on the time exterior and on actions avoiding a strictly larger open ball, with $t$ and the price given by those data. Track 223 applies it with $t=U+Tv$, $b=2Tv$ in units of the piece of duration $u=m^a8^{-m}$, so $b=2m^{C_2}v/q_s(u)\le Cm^{C_2-a\sigma}$ by (1), and bend mesh $\lceil m^2\rceil$. For $a$ large the hypothesis $b<cm_0^{-C}$ holds and the prefactor is at most one. I checked the three logical steps: (i) near-minimum at $z$ plus motion $<R/4$ gives $V=(A_0+C_0)(z)\le\inf+Tv$; (ii) a winner outside $B(z,6R)$ is admissible for $U$, so $U=\inf$ and $U\le V\le U+Tv$; (iii) $V<U$ forces $Y_0\in B(z,6R)$. Hence the left side of (11) is at most $\mathbb P(Y_0\in B(z,6R))+\mathbb P(V<U-Tv)+\text{err}\le2\,\mathbb P(Y_0\in B(z,6R))+\text{err}$. Correct, and the error is a $C_0$-only event, so it is absolute in $A_0$.

**The price lists independent of the last quarters (flagged in §19.3).** This is the first sensitive link and it holds, for a structural reason that leaves no room for selection bias. Write a face in fractions of its duration, $0$ at the outer end. For a witness $(u,u')$ of (9) at a center $z$, the geodesic from $u$ to $z$ passes at fraction $1/2$ through an entry $y$ of the list $\Lambda_F$ of middle positions of geodesics on $[1/4,3/4]$. Then
$$
 F(u,z)=F_{[0,1/2]}(u,y)+F_{[1/2,1]}(y,z),\qquad F(u,z')\le F_{[0,1/2]}(u,y)+F_{[1/2,1]}(y,z')\ \ (\forall z'),
$$
so the witness inequality (9) implies, after cancelling the two constants $F_{[0,1/2]}(u,y)$, $G_{[0,1/2]}(u',y')$, the same inequality for the half-faces from $y,y'$. Thus pointwise on the coverage event
$$
 \mathbf 1_{E_z(F,G)}\ \le\ \sum_{y\in\Lambda_F}\sum_{y'\in\Lambda_G}\mathbf 1\{\text{near-minimum at }z\text{ for the half-faces from }(y,y')\}.
$$
The lists and the prices $x\mapsto F_{[1/2,3/4]}(y,x)$ are measurable in the layers on fractions $[1/4,3/4]$; the last quarters are independent of them and of each other. The right side is a sum over an exterior-measurable index set of events whose conditional probabilities are those of fixed-price problems. A union bound over a set that is measurable in an independent sigma field is not a selection: no conditioning on which entry "wins" occurs anywhere. The same lists serve all centers in the unit disk, so the translation average is legitimate. Restricting the three-quarter position to a ball keeps the value at $z$ (on the coverage event) and raises the infimum, so it only shrinks the event. Verified.

**Upper bounds.** $p\le\mathbb E[|\Lambda_F||\Lambda_G|]\,(2\pi m^{2b'}\delta^2+Ce^{-Km})$ by (11) and $\int\mu(B(z,\rho))\,dz=\pi\rho^2$. For $J$ the two unshared last quarters are conditionally independent given the outer data and the shared last quarter; $2ab\le a^2+b^2$ and (12) give $e^{C_\eta m^\eta}\delta^2\beta$ times a fourth moment of list sizes. Correct.

**Lower bounds.** With both outer endpoints at zero and the faces glued, Track 177 (33) at the middle cut gives $\mathbb P(|Y-Y'|\le\delta)\ge c\beta$. Reconnection at depth $h$ shows the summed cost on $B(Y,2\delta)$ exceeds its minimum by at most $m^Cv$ (kinetic difference at most $m^C\delta^2/h=m^Cv$), so the test succeeds at every center in a disk of area $c\delta^2$ with witness $u=u'=0$. Stationarity over $B(0,M)$ gives $J\ge cM^{-2}\delta^2\beta$. Correct.

**Fixes.**

* *Fix 2.a (range).* In the first step replace "of a common duration in $[1/4,1]$" by "of a common duration in $[1/8,1]$". The last quarter of a face has duration $(1-8^{-m})/4<1/4$; Lemma 3 already uses $[1/8,1]$.
* *Fix 2.b (far winners).* After "Indeed the distant winner realizes $U$ there." insert: "The fresh piece of the winning path avoids $B(z,3R)$: for $|Y_0|\le m^{b_6}$ this is the motion bound; for $|Y_0|>m^{b_6}$ a visit to $B(z,3R)$ before depth $u$ has kinetic excess at least $|Y_0|^2/(16u)$ over its chord, excluded by the correction bound with coefficient at most $m^C$. Both exceptions concern $C_0$ alone and have probability $O_K(e^{-Km})$."
* *Fix 2.c (definition of the price).* In the second step, after "use its actual continuation cost to the three-quarter time as a price" insert: "that is, for a list entry $y$ of $F$ put $\pi_y(x)=F_{[1/2,3/4]}(y,x)$ on $|x|\le m^{b_3}$; the constant $F_{[0,1/2]}(u,y)$ cancels from both sides of (9)."

### Result 3 · Lemma 3 (collision bound for arbitrary prices on both ends) — **PASS-WITH-MINOR-FIXES**

This is the second sensitive link: is the bound really uniform over arbitrary continuous deterministic prices with no regularity charged? Yes, and the two halves of the proof are uniform for different reasons.

**(13), the duration derivative.** $F_0(u)=\mathbb E[ZZ']-(\mathbb EZ)^2$ with one shared sheet of duration $u$ and two independent sheets of duration $2d-u$. After restricting the cut to $B(0,m^{b_5})$ and clipping, $\mathbb E[ZZ']$ is $\int\Phi\,d(\mathcal L_u^M\otimes\mathcal L_{2d-u}^M\otimes\mathcal L_{2d-u}^M)$ with $M=m^{b_5}$ and a measurable $\Phi$ with $|\Phi|\le m^{2b_5}$. **The prices enter only through $\Phi$.** Track 177 Theorem 8.1 is a statement about the law of the sheet in total variation, so the derivative of the integral is at most $3m^{2b_5}\sup_t\|\partial_t\mathcal L_t^M\|_{\rm TV}$ whatever $\Phi$ is. No modulus, oscillation or moment of a price appears. The clipping error is controlled without price regularity because, after normalizing each price to minimum zero, $\min_{x_0,x_1}D(x_0,x_1)\le Z\le D(x_0^*,x_1^*)$ at the two price minimizers, and both sides have stretched exponential tails uniformly.

The aperture bookkeeping is correct: (25) needs $M\le(1+|\log u|)^H$, so the aperture $m^{b_5}$ qualifies at every step $u\le e^{-m^\eta}$ once $H\ge b_5/\eta$. Descending from order $j$ (with $\theta j>2$) to order one by $\Delta_{2u}^l=\Delta_u^l(2+\Delta_u)^l$, starting from the trivial bound $2^l$ at the top step $u_0=e^{-m^\eta}$, gives $\|\Delta_u^l\|\le C(u/u_0)^{\min(l,s)}$ and hence $\|\partial_t\mathcal L\|\le Cu_0^{-1}=Ce^{m^\eta}$ up to the fixed power; I reproduced this. Therefore the loss $e^{C_\eta m^\eta}$ is genuinely forced by the aperture rule of (25) and cannot be improved to a polynomial by this route.

**(14), the prediction test.** The test of *Delta* §3 needs three things, each independent of the prices: conditional mean zero given the past (the fast events live on fresh steps); second moment $\le m^CP$ (spatial independence of tests for labels farther than $CL$); and the covariance lower bound, which is the offer comparison. In *Delta* the offer comparison is proved by fixing every layer outside the tested one and using that the optimum is increasing in the tested layer; with prices held at both ends the optimum is still increasing in that layer, so association applies verbatim. The path estimates used (positions in a window polynomial in $1/h$, displacement and action $O(L)$ over $L$ steps, a positive fraction of steps with bounded jump) follow from the motion bound for all endpoint pairs in polynomial balls and the sum-over-lists bound, neither of which sees the prices. Cauchy–Schwarz against $M_{d+Lh}-M_d$ gives $cLP\le\sqrt{m^CP}\sqrt{F_0(d+Lh)-F_0(d)}/v$. With $\beta=\delta^2/v^3=h/v^2$ this is $P\le e^{C_\eta m^\eta}\beta$. Correct.

**Uniqueness paragraph.** The atomlessness of a restricted minimum with a bend is the absolute form of the discount lemma ("the left side is at most $Cm^Cb$ for all $b>0$"). Correct.

**Fixes.**

* *Fix 3.a.* After (13) insert: "The prices enter (13) only through the clipped functional $\Phi$ of three independent sheets on $B(0,m^{b_5})$, $|\Phi|\le m^{2b_5}$; thus $C_\eta$ depends on $\eta,b,b_5$ and the duration range, and on nothing else."
* *Fix 3.b.* In the paragraph proving (14), after "is observed by the end of the $L$ steps" insert: "The unit tests have probability bounded below uniformly in the law and the scale by the fast-trip rate of *Midpoints* §2 (this is the hypothesis of the second prediction bound of *Delta* §3), and the terminal price is part of the fixed exterior of every tested step."
* *Fix 3.c (statement).* In the statement replace "for every fixed $b_4$ and $0<\eta<1$" by "for every fixed $b,b_4$ and $0<\eta<1$, with $C_\eta=C_\eta(b,b_4)$".

**Answer to the audit question.** Uniformity over arbitrary continuous prices on $B(0,m^b)$ holds with zero regularity charged. The price paid is the factor $e^{C_\eta m^\eta}$, which is why the two-copy cost in (37) is $\exp(C_\eta Nm^\eta)$ and only the one-copy cost is $\exp(CN\log m)$.

## 3. Lemmas 4 and 5 (regular scales, gaps at an off-center point)

### Result 4 · Lemma 4 (control at almost all scales) — **PASS**

This is Track 177 Lemma 3.1 with slack. I re-derived the exponential-moment count: an annulus $i$ spoils at most $(1+2Z_i)\mathbf 1_{V_i>L}$ indices, $\mathbb P(Z_i>u)\le C\exp(-c(L8^{\nu u})^c)$ is doubly exponential in $u$, so $\log\mathbb E\exp(p\sum_iB_i)\le c_p(L)n+O_L(1)$ with $c_p(L)\to0$, and Markov with $p=16K/\epsilon$ gives $e^{-Kn}$. The deterministic part: with slack $D_0$ the kinetic excess of a prefix satisfies $J\le C_{D_0}a^{\gamma_1}(1+|x|^2+|v_a|^2)$ (the slack is additive), halving gives summable velocity changes, and the terminal velocity $|x|s_j+|z|s_j/w_j$ is at most $|x|+1$ because $s_j/w_j=\sqrt{s_j/q_j}\le C8^{-j(1-\rho)/2}$ while $|z|\le n^b$ and $j\ge n/8$. (16) then follows from the kinetic sum with one extra cut. No fix. (The remark "The regularity event can be chosen before $D_0$" is correct: the event is (17), and $D_0$ enters only the deterministic constant.)

### Result 5 · Lemma 5 (a positive gap at one specified off-center point) — **PASS**

**Multiplying small-gap probabilities without conditioning on regularity (audit item 2).** For a deterministic spaced list, condition on the sigma field $\mathcal C$ generated by the time complement of the test intervals, the actions avoiding the open $1/6$-balls in each test interval, and the other arm. The restricted minimum at the $j$-th test point is a function of $\mathcal C$ and of the data confined to the closed $1/8$-ball in the $j$-th interval only: on its own interval the path is confined, on every other test interval it avoids the open balls (data in $\mathcal C$), elsewhere it uses the time exterior. Confined data in different intervals are independent of each other and of $\mathcal C$ (different times; positive spatial distance at equal times). The forbidden window for the $j$-th value is $\mathcal C$-measurable (the center cost is computed while avoiding all balls). The conditional form of the discount lemma bounds each factor by $C_{\lambda,k_0}c$, and the event bounded is "$V_j$ regular and in its window for all $j$", not an event conditioned on regularity. On the regular event with bends the restricted minima are the true costs. The product bound $(C_{\lambda,k_0}c)^k$ is therefore valid.

I also checked the two avoidance margins. For a finer test point ($w_j\le w_{j'}/10$) and the coarser ball $j'$: in $j'$ units the start has norm at most $1/10$ and (16) keeps it within $1/10+C\sqrt{2\lambda}$ of the center, away from $B(e,1/6)$. For a coarser test point and a finer ball: at the finer test time the path has moved at most $2C\sqrt{2\lambda}\,8^{-(j'-j)/2}w_j$ from $z+w_je$, while the finer ball lies within $(7/6)w_{j'}\le(7/60)w_j$ of $z$. Both use regularity at both indices, as stated. The count $4\cdot2^{|\mathcal I_n|}(C_{\lambda,k_0}c)^{c_0n}$ is exponentially small for $c$ chosen after $b_0,\lambda,k_0$. Positivity of the gaps on the four-win event follows from the Hölder bound of Lemma 4(1). No fix.

## 4. Theorem 6 (four-corner estimate)

### Result 6 · Theorem 6, with §§5.1–5.3 — **PASS-WITH-MINOR-FIXES**

I re-derived every step of the surgery and of the count.

**Algebra.** (20) is the identity $A_1(e)+B_1(e)+A_2(e)+B_2(e)-A_1(e)-B_2(e)=A_2(e)+B_1(e)$. With discounts within $c/64$ of $g_{11}-c/4$ and $g_{22}-c/4$ and accuracy $\epsilon_1<c/64$ in (23): inside a changed disk the new diagonal objectives exceed their value at $z$ by at least $c/4-c/32-c/64-\epsilon_1\ge12c/64>0$; at a changed center the new cross gap is at most $g_{12}-D_1-D_2+2\epsilon_1\le-g_{21}+c/2+c/16\le-7c/16<-c/4$ because $g_{21}\ge c$. The fourth pairing is indeed indispensable.

**§5.1.** *Pairs*, "Short fast trips", requires $H$ large; here $H=D_*/v_j\ge(c/2)/(C\tau^\sigma)$, large for small $\tau$, and for fixed $\tau$ the probability $p_j(H)$ is bounded below uniformly because $H\le2C/(c\tau^\rho)$. The lowering lemma of *Braids* gives a coupling with $D'\le D$, equal exteriors, and density at most $1/b$; the Gaussian model is covered by the last paragraph of *Braids* §3. Availability fails with probability $o_\tau(1)$ by Markov applied to the kernel. (22) follows from (1): $v_j\le C\tau^\sigma$, $\tau/v_j\le C\tau^{1-\rho}$.

**§5.2, proof of (23).** Reconstruction of an old path from a new optimizer costs at most $(D_{*,j}+o_\tau(1))q_j$ per visited slab (old correction $\le C\tau^\gamma$ by (15), new correction $\ge-D_*-C'v_j(1+\log H)^{C'}$ by (21)). The slack of the reconstructed path is governed by the coarsest visited index $j$, the finer ones contributing $C8^{-\sigma kb_1}q_j$. By (16) at the regular index $j$ the start satisfies $|x-e|\le Hd_j+C_{D_0}\sqrt{2\tau}(1+|x|)<\xi$. So a start whose value changed lies in the disk of its coarsest visited index, which proves the first two lines of (23) simultaneously (disks are disjoint). The lower bound at the center uses the trial "stay, fast trip, rejoin at depth $\sqrt\tau$" with kinetic loss $\frac12|X_a-e|^2\cdot2\tau/(a(a-2\tau))\le C\sqrt\tau$. Correct.

**§5.3, the count.** For a fixed square, residue class and subset $S$, let $\mathcal G_S$ be the input event "good four wins in $R$, $S$ usable" and $\mathcal O_S$ the output event "diagonal wins in $R$, decoded set $=S$". The submeasure $\mu_S$ of successful outputs from inputs in $\mathcal G_S$ has mass at least $4^{-|S|}\mathbb P(\mathcal G_S)$, is carried by $\mathcal O_S$, and is dominated by $C_1^{|S|}\mathbb P$. The domination is the delicate point because the menu assignment depends on the whole input, including the slabs being changed; the argument given (bound by the sum over all fixed menu assignments of the unrestricted product kernel) is correct and is the right way to handle an input-dependent choice among finitely many kernels. Hence $\mathbb P(\mathcal O_S)\ge c_1^{|S|}\mathbb P(\mathcal G_S)$, the $\mathcal O_S$ are disjoint with total at most $m_R^2$, and summing gives $\mathbb E[\mathbf 1_{\rm good}(1+c_1)^{\#\rm usable}]\le m_R^2$. Decoding at unchanged indices uses only that $z$ and $z+w_{j'}e$ lie outside changed disks ($|w_{j'}-w_j|\ge0.9\max>\xi w_j$) and (24); I checked $2^{-n}\le Cw(8^{-\lfloor n/2\rfloor})$ from $8^{(1+\rho)/4}<2$.

**Verdict on the audit question.** $C_4(n)\le Cr^{2+\zeta}$ is airtight relative to the inputs. The exponent is $\zeta=c_*\log(1+c_1)/\log2$ with $c_1=(4C_1)^{-1}$ and $C_1\ge(\#\text{menu})^2(2/p_{\min}(\tau))^2$; see Part II §21 for what this does to all downstream constants.

**Fixes.**

* *Fix 6.a (order of constants).* At the start of §5.3 replace "Fix $K$ larger than the requested error rate." by "Fix $K$ larger than the requested error rate; then $c,C$ from Lemma 5, the menu, $\epsilon_1<c/64$, $\xi$, the spacing $b_1$, and finally $\tau$, in this order. The saving rate $c_b$ depends on $K$ through this chain."
* *Fix 6.b.* In §5.1 after "by *Pairs* §4, 'Short fast trips'." insert: "That lemma requires $H$ large, which holds for $\tau$ small since $H\ge c/(2C\tau^\sigma)$."
* *Fix 6.c.* In §5.3 replace "The events on the left are disjoint" by "For the fixed square and residue class the events on the left are disjoint in $S$".

## 5. Theorem 7 and Corollary 8

### Result 7 · Theorem 7 (a strict power above the geometric mean bound) — **PASS**

$\|T_R\|^4=\|T_RT_R^*\|^2\le\|T_RT_R^*\|_{\rm HS}^2$, and the latter is the four-win probability in $R$ (expand the square of the kernel $\int K(A,B)K(A',B)\,dB$). The cell contribution to $G_n$ is $\langle\sqrt{p_A(R)},T_R\sqrt{p_B(R)}\rangle\le m_R\,C_{4,R}^{1/4}$; Hölder with exponents $4/3,4$ and $\sum_RC_{4,R}=C_4(n)$ give $G_n\le(\max m_R)^{1/4}C_4(n)^{1/4}\le Cr^{1+\zeta/4}$. The identity ${\rm MI}(A;B\mid Q)=H(Q\mid A)+H(Q\mid B)-H(Q)$ holds because $A,B$ are independent and $Q$ is a function of them. All three lines of (27) follow. This theorem is for the symmetric point experiment only (exchangeability is used in the Jensen step), as stated. No fix.

### Result 8 · Corollary 8 (separation rate; criterion with numerical slack) — **PASS**

$\mathbb E_{\mathbb Q^A}e^{-R_n/2}=G_n/P_n$; Markov gives (28). Under $\mathbb H_n$, $\Lambda_n(1/2)=\log(P_n/G_n)$, $\Lambda_n(0)=\Lambda_n'(0)=0$ by symmetry, and Taylor's formula with integral remainder is (31); the weight has mass $1/8$, so a uniform tilted variance $(8/5)L_n$ gives exactly $L_n/5$. At quarter contact $\Lambda_n(1/2)\ge(1/5+\theta)L_n-O(1)$. Criteria (29), (30) follow. No fix.

## 6. Theorem 9 (operator norm with adaptive endpoints)

### Result 9 · Theorem 9 — **PASS-WITH-MINOR-FIXES**

**(34).** $\|KK^*\|_{\rm HS}^2$ is the probability that all four pairings of two left and two right last quarters, each side carrying its own fixed price, have a near-win at the origin; the diagonal pairs are independent, giving the reference $p_K^2$. The four-corner argument transfers because (i) a near-win at the origin gives every gap $\ge-Tv/q_s(s_j)$, exponentially small in $m$ on $\mathcal I_m$, so positivity and the decoding at unchanged indices hold without (24); (ii) inside a changed disk the new diagonal objective stays above its value at the origin, so both the infimum and the value at the origin are unchanged and diagonal near-wins persist; (iii) a path of bounded slack with a price has bounded slack for its own endpoint, so (16) applies. Correct.

**$p_K\le C_\epsilon e^{\epsilon m}\delta^2$.** For a fixed price there is no translation invariance, so the area identity is unavailable; the slack corollary of *Midpoints* §5, which is simultaneous over all endpoint pairs of norm at most ${\rm Log}(1/h)^b$, is the right tool, with $h=8^{-m}$ and $h^{-\epsilon}=e^{\epsilon m\log8}$. Correct.

**Adaptive endpoints.** $\mathbf 1_E\le\sum_{i\le N(u),j\le N(v')}K_{ij}+\mathbf 1_{\rm bad}$ pointwise (Result 2). For fixed outer data each $K_{ij}$ is a fixed-price kernel in the last quarters with norm $\le Ce^{-c_3m/4}\delta$, and the outer data of the two faces are independent, so Cauchy–Schwarz in each gives $\sqrt{\mathbb EN^2}\,\sqrt{\mathbb EN'^2}\,\|\phi\|_2\|\psi\|_2$. The second inequality of (32) is $\langle\sqrt f,T_E\sqrt f\rangle/p$ with $\|\sqrt f\|_2^2=p$. Correct.

**Fixes.**

* *Fix 9.a.* In the first bullet after (34) append: "The exceptional event of the four-corner argument is an absolute error $O(e^{-20m})$, uniform in the two prices, because all regularity, bend and availability tests concern the four last quarters alone."
* *Fix 9.b.* Before "The slack corollary" insert: "A fixed price is not translation invariant, so the area identity of §3 is not available for $p_K$."

## 7. Theorem 10 and Corollary 11 (independent slabs, cost of selecting the center)

### Result 10 · Theorem 10 (comparison with products at a deterministic point) — **PASS-WITH-MINOR-FIXES**

**Structure.** For a deterministic center $z$ and a deterministic set $I$ the events $E_i^{(k)}(z)$, $i\in I$, and $B_I(z)$ concern independent blocks. The true event "winner(s) in the square of center $z$, chosen set $=I$, good, $B_I$" is contained in $\bigcap_{i\in I}E_i^{(k)}(z)\cap B_I(z)$. Summing over $z$ and $I$:
$$
 \mathbb P_{\rm true}(\text{good},B_I)\ \le\ \frac{1}{P^{[k]}}\sum_z\sum_I\prod_{i\in I}Z_i^{(k)}\Big(\bigotimes_{i\in I}\Pi_i^{(k)}\Big)(B_I).
$$
**No independence is asserted after the center is chosen**: the only probabilistic statement is the exact product formula at each fixed $(z,I)$, and the selection of $(z,I)$ by the sample is paid for by the union bound. This answers audit item 1(c).

**The $k=1$ cost.** $\prod_{i\in I}p_i\le m^{CN}\prod_{i\in I}\delta_i^2\le m^{CN}e^{CN}r^2$ (at most $4N/m$ factors missing, each $\delta_i^{-2}\le e^{Cm}$); times $r^{-2}(mN)^C$ centers and $2^N$ sets gives $\exp(CN\log m+o_m(N))$. This uses only $p\le m^C\delta^2$, i.e. (11) and the area identity; Lemma 3 and Track 177 (25) are not involved. For $k=2$ the factor $e^{C_\eta m^\eta}$ of (10) enters and the cost is $\exp(C_\eta Nm^\eta+o_m(N))$. Both verified. **The constant $C$ in the $k=1$ cost depends only on the fixed powers $C_1,C_2$ in (9) and on (1).**

**The block test at a true winner.** With $u,u'$ the path positions on the two outer faces: shortening through $z$ costs at most the old central segment plus $m^Cq(t_{i+1})$ (two connections with kinetic term $\le m^{2C}w(t_{i+1})^2/t_{i+1}$; the old central segment is $\ge-m^Cq(t_{i+1})$), and an optimal shortened path extends across the missing interval by a zero-displacement connection at cost $m^Cq(t_{i+1})$ since its position logarithm in inner units is $O(m)$. Optimality of the old segment between $u,u'$ then gives (9). In the stationary case optimality of the segment follows from the causal variational representation: for any crossing point $y$, $H_D(y)\le H^{(-t_i)}(u)+D_{-t_i,0}(u,y)$ and $H_D(y)+B(y)\ge H_D(Y)+B(Y)$. Verified.

**Regularity with cutoff $m^{C_3}$.** With $p_*=2(A+1)m^2$ and $cC_3>4$ each bin contributes at most $\exp(2(A+1)m^2(5+2l)-cm^48^{c\nu l})\le e^{-m^3}$, there are at most $C(N+1)(l+2)$ labels per bin, the log moment is at most $(N+1)e^{-m^2}$, and Markov at $N/m$ failures gives $e^{-2(A+1)mN+(N+1)e^{-m^2}}$. This beats the $e^{CmN}$ centers. Verified.

**Fixes.**

* *Fix 10.a.* In (37) the maximum should be read with the $2^N$ already inside the exponential; replace "is at most" by "is at most (the number $2^N$ of sets being included in the first factor)".
* *Fix 10.b.* After "For $k=1$ the exponential cost in (37) can be reduced to $\exp(CN\log m+o_m(N))$." insert: "Here $C$ depends only on the fixed powers in (9) and on (1); in particular it is fixed before any rate $A$ of Theorem 30 is chosen."
* *Fix 10.c.* In the proof, after "Optimality of the old segment now gives (9)." insert: "In the stationary case the segment between the two outer faces is optimal for its endpoints by the causal variational representation of $H_D$ at depth $t_i$."

### Result 11 · Corollary 11 (a sufficient bound from one block length; $d_*=d(\kappa_+)$) — **PASS**

If the supremum in (38) is below $e^{-C}$ it is at most $e^{-C-\epsilon}$, and (35) gives $P(r)\le e^{-\epsilon N+o_m(N)}r^{d(k)}$ along $r=w(t_N)$, which contradicts the contact lower bound at all small radii. The converse uses $J\le e^{C_\eta m^\eta}\delta^2\beta$ and $\beta\le C\delta^{d(\rho)}$. The identification $d_*=d(\kappa_+)$ follows from $J/p=\beta e^{O(m^\eta)}$ and the extremizer. No fix. I note for Part II that (38) is a genuinely finite test: one block length, one inequality, uniform over the compact family.

## 8. Theorem 12 and Lemma 13 (mass in separated directions under a visit)

### Result 12 · Theorem 12 (uniform mass in small disks for most scales of a heavy branch) — **PASS-WITH-MINOR-FIXES**

**(41).** $V_j$ is nonincreasing, $V_{-1}=1$, and $V_j\ge e^{-B_0n}$ on $\mathcal I_n$. A failure of (41) at $j$ gives an interval $(j-a,j]$ of average increment of $-\log V$ above $B_1$; a Vitali selection bounds the number of failures by $3B_0n/B_1$. Correct.

**(42).** At a regular index of the retained price the oscillation on bounded balls is bounded and $A_j(x)\ge-C(1+|x|^2)$; this is Lemma 4 applied to the retained arm with a union over the $n^{2b}4^n$ centers. This regularity is the reason a heavy cell cannot sit in a well that is deep relative to its own scale at a positive fraction of scales, which is the mechanism of the theorem.

**§9.3.** With the coupling of *Braids* on depths $[0,\tau]$ near $u$: the trial "start at $u$, fast trip, rejoin the old path at depth one" beats the old minimum by $M_0-C$, so the new minimizer touches the modification ball; a start $x\notin B(u,\xi)$ touching first at $w$ at depth $a\le\tau$ pays at least $-C(1+|x|^2)+|x-w|^2/(2a)-H_0(1+|x|+|w|)$, which for small $\tau$ exceeds the bounded cost of starting at $w$, uniformly in $x$ (for large $|x|$ the kinetic term is at least $|x|^2/(8\tau)$). Hence the new winner is in $B(u,\xi)$ on the event of §9.2, of probability $\ge V_j/2$, and domination by the reciprocal conditioning probability $b$ gives $\mu(B(u,\xi w_j))\ge(b/2)V_j$. Correct.

**Fixes.**

* *Fix 12.a.* In the statement after (40) insert: "Note $V_j\ge\mu(B(z,W_j))$, so the version with $V_j$ is the stronger one."
* *Fix 12.b.* In §9.3 replace "taking $\lambda_*$ to be half the uniform lower bound on that probability" by "taking $\lambda_*=b/2$, where $b>0$ is the uniform lower bound on the conditioning probability and the factor $1/2$ is the share of the visit retained in §9.2".

### Result 13 · Lemma 13 (relative bounds under a visit) — **PASS-WITH-MINOR-FIXES**

This is the tersest proof in the manuscript, so I reconstructed the conditioning argument in full. Let $\mathcal X$ be the retained price, the layers after $M=8^k$ (in $j$ units) and the actions avoiding the open enlarged ball $U=B(z,R'w_j)$ during $[0,M]$. Suppose some interior realization compatible with $\mathcal X$ has a visit with first acceptable $k$, optimal path $X^1$ from $x_0$. By (43), $x_0$ and $X^1_M$ are in the $D_0W(M)$ window and $\mathcal A(X^1;[0,M])\ge-D_0Q(M)$, so every path avoiding $U$ costs at least $A(x_0)-D_0Q(M)+{\rm cont}(X^1_M)$, and this bound is $\mathcal X$-measurable. In an independent interior realization, with conditional probability $\ge p_*$ a fast crossing confined to a closed ball inside $U$ joins all window endpoints at cost below $-(D_0+1)Q(M)$; then the path from $x_0$ through this crossing to $X^1_M$ is strictly cheaper than every avoiding path, so the optimizer enters $U$ during $[0,M]$. Hence $\mathbf 1\{\mathcal X\text{ admits a witness}\}\le p_*^{-1}\mathbb P(\text{enlarged visit}\mid\mathcal X)$. The certificate and $E$ are measurable in data confined to $\overline B(z,\max(R_k,R)w_j)$, at positive distance from $U^c$, hence independent of $\mathcal X$, so
$$
 \mathbb P_B(\text{visit},k\text{ first},E)\le p_*^{-1}\,\mathbb P_B(\text{enlarged visit})\,\min\{p_E,\ \mathbb P(\text{certificate}_k)\}.
$$
The enlarged visit is contained in the visit at index $j-k-a'$ with $a'=\lceil C'\log(2+k)+C'\log(2+R)+C''\rceil$ (needs $w_{j-k-a'}\ge R'w_j$, true by (1)), and (41) converts it to $e^{B_1(k+a')}V_j=C(2+k)^{C'B_1}(2+R)^{C'B_1}e^{B_1k}V_j$. The polynomial in $k$ is absorbed by the reserved unit of slope. This is (44), first line. The second line uses the destination at $M=8^j$, of norm at most $n^b$ in units of $M$, and $j\ge n/8$. Correct.

**Fixes.**

* *Fix 13.a.* In the paragraph "Enlarge the ball to radius $R'$…" after "This comparison can be made between conditionally independent samples of the same exterior." insert: "Explicitly, the lower bound $A(x_0)-D_0Q(M)+{\rm cont}(X^1_M)$ for all avoiding trips is measurable in the exterior, so it holds in every interior sample; the fast crossing uses data confined to a closed ball inside the open enlarged ball and is independent of the exterior."
* *Fix 13.b.* In the certificate paragraph, after "This is a local action test by compact exhaustion and projection in the completed probability space." insert: "It is measurable in actions confined to the closed ball of radius $R_k$ during $[0,M]$ together with the fixed retained price."

## 9. Theorems 14, 15 and Corollary 16

### Result 14 · Theorem 14 (every heavy branch splits in the plane) — **PASS**

Choosing for each level $i\ge\epsilon n/4$ the first $j$ with $2\cdot2^{-i}\le w_j\le C_42^{-i}$: the ancestor $Q_i$ lies in $B(z,\sqrt2\,2^{-i})\subset B(z,W_j)$, every descendant $l$ levels down contains a disk of radius $\xi w_j$ with $\xi\le2^{-l-1}/C_4$ centered within $w_j$ of $z$, and (39) with $R_0=1$ gives mass at least $\lambda_*\mu(B(z,W_j))\ge\lambda_*\mu(Q_i)$. The index set has linear size and bounded multiplicity, and Theorem 12 used only these properties. No fix.

### Result 15 · Theorem 15 (exact entropy cost; pathwise restriction at contact) — **PASS**

(50): $\mu(Q_n)=\mu(Q_0)\prod_ip_{i,c_i}$ gives $d\nu_n/d\omega_n=(P_0/P_n)\prod_iW_i$. Taking $\mathbb E_{\nu_n}\log_2$ and the chain rule for relative entropy along the Markov description of $\omega_n$ gives (48). On the event in (49) the density is at most $(P_0/P_n)2^{-(d+\epsilon)n}\le C2^{-\epsilon n}$. The last assertion pays $e^{-Kn}/P_n$ for bad prices, the position tail over $P_n$ for far squares, and $e^{-B_0n}/P_n$ for light squares, with $P_n\ge c4^{-n}$. The thresholds (51) solve $12u^2-6u+1=2^{-d}$; numerically $0.0855947,\ 0.0720579,\ 0.0548277$ with $D(u^*)=d(k)$ to seven digits. No fix.

### Result 16 · Corollary 16 (uniform decay near graphs) — **PASS**

The weight $(1-\lambda)^{-\#\text{good steps}}\mathbf 1\{\text{designated descendant never entered}\}$ along a $\mu$-distributed branch is a supermartingale because "good" is a property of the node and the designated descendant is determined by the node and the graph. A heavy terminal square meeting the tube has at least $n/l-\epsilon n-C\ge n/(2l)$ good levels among $0,l,2l,\dots$ and never enters a designated descendant (which is at distance $\ge c_Ma>2^{-n}$ from the graph). The exceptional set of prices comes from Theorem 14 and does not depend on the graph, so the supremum over graphs chosen after $A$ is legitimate. No fix.

## 10. Theorem 17 (the triangle test)

### Result 17 · Theorem 17 (a necessary deficit in the frequency of triangles) — **PASS**

**Re-derivation of (55)–(56).** With $e_1=1$ and $W=\sum p_a^2$ fixed, $e_2=(1-W)/2$ is fixed and $3e_3=\sum p_a^3-1+3e_2$, so maximizing $T=6e_3$ is maximizing $\sum p_a^3$. With $v_a=p_a-1/4$ the Lagrange condition $3v_a^2=\lambda+2\mu v_a$ allows two values; the pattern $(3t,-t,-t,-t)$, $t>0$, gives $\sum v_a^3=24t^3$ (the maximum), the pattern $(t,t,-t,-t)$ gives $0$, and $t<0$ gives the minimum. The maximizer $(1-3u,u,u,u)$, $u=1/4-t$, is feasible for all $W\in[1/4,1]$, so the sphere maximum is the simplex maximum: $T_{\max}=6(3u^2-8u^3)$ with $W=1-6u+12u^2$. Then $dT/du=36u(1-4u)$, $dD/du=6(1-4u)/(W\ln2)$, so $dT_{\max}/dD=6(\ln2)\,uW$, and $(uW)'=(1-6u)^2\ge0$: $T_{\max}$ is **convex** in $D$ on $[0,2]$ and lies below its chord from $(0,0)$ to $(2,3/8)$, strictly inside. This is (55) with the sharp constant $3/16$.

**Numerical check (single core, `nice -n 19`).** Over $2\cdot10^6$ probability vectors drawn from four Dirichlet and near-extremal families, $\max\,[T(p)-\tfrac3{16}(-\log_2\sum p_a^2)]=-6.7\cdot10^{-10}$ (attained at a vertex, where equality holds). Brute-force maximization on 60 spheres $\{\sum p=1,\sum p^2=W\}$ never exceeded $T_{\max}(W)$. Finite differences confirm $dT_{\max}/dD=6\ln2\cdot uW$ to $4\cdot10^{-6}$. The identity $T=6\det{\rm Cov}(C_1)$ was confirmed on random vectors to ten digits.

**The margin.** With $\epsilon_0=1/10$: at least $0.9n$ levels have all fractions $\ge\lambda$, so $L_i^*\ge D(\lambda)$ and $T\ge24\lambda^3$; at most $(d+\epsilon)n/(3/2)\le0.54n$ levels have $L_i^*>3/2$; so at least $0.36n$ levels lie in $[D(\lambda),3/2]$ where the chord gap has a positive minimum $g$. Thresholds $\frac3{16}\cdot\frac45=\frac3{20}$ and $\frac3{16}\cdot\frac23=\frac18$. No fix.

*(Section numbers of this audit are those of Track 223 minus one up to here: audit §10 covers Track 223 §11. The second stage below continues with audit §§11–19, covering Track 223 §§12–19, and ends with the Master Verdict Table.)*

## 11. Theorem 18 (directional bias on ordinary slab pairs)

### Result 18 · Theorem 18 — **PASS**

Re-derivation of (59). Under $\Pi_i^{(2)}$ the pair (retained face, one fresh face) has density $f(F)\mathbf 1_E/J$ against the product law, that is $f(F)p/J$ against $\Pi_i^{(1)}$. Untruncated, $e^{-R/2}=\sqrt{f(G)/f(F)}$, so the integrand is $\frac pJ\sqrt{f(F)f(G)}$; the upper truncation replaces values below $e^{-3\ell/2}$ by $e^{-3\ell/2}$ (additive error at most $e^{-3\ell/2}=\delta^{3/2}$), the lower truncation decreases the integrand. Then $\mathbb E_{\Pi^{(1)}}\sqrt{f(F)f(G)}=\langle\sqrt f,T_E\sqrt f\rangle/p\le\|T_E\|$ and (10), (32) give (59); the term $\delta^{3/2}$ is absorbed because $\theta_0\le1/4$ and $\beta_i$ is bounded above. Both degrees are positive almost surely under $\Pi^{(1)}$: $\mathbb E[\mathbf 1_E\mathbf 1_{f(F)=0}]=\mathbb E[f(F)\mathbf 1_{f(F)=0}]=0$, and the test is symmetric.

The product over a retained set telescopes: $\prod\beta_i^{-1}=b(t_0)/b(t_N)$ up to $e^{CN}$ for the at most $4N/m$ missing blocks, and $b(t_N)\ge ce^{-d(k)L}$ at contact. Exponential Markov at parameter $1/2$ with threshold $[2(1-d)+\theta]L+CN$ gives $\exp(-(\theta_0-\theta/2)L+CN\log m)$, and the two-copy cost of (37) with $\eta=1/2$ adds $CN\sqrt m$. With $\theta=\theta_0$ and $L\ge c_0mN$ the exponent is at most $-cmN$ for large $m$. The closing remark (weighted fraction at least $\theta/(3-2(1-d))$ of blocks with $R_i/\ell_i>2(1-d)$) is the cap $R_i\le3\ell_i$ and $\sum_i\ell_i=L+O(1)$. No fix.

## 12. Theorem 19 (the conditional mass read off the observed slabs)

### Result 19 · Theorem 19 — **PASS**

For fixed $(R,I)$ and given the retained field, the $a$ fresh samples all win in $R$ with probability $\mu(R)^a$ and all pass the block tests on $I$ at the center of $R$ with probability $M_I(R)^a$; a good true sample with square $R$ and chosen set $I$ does both, which is (62). Then:

* $\{\mu(R)>e^{vL}M_I(R)\}$: use $M_I^a<e^{-avL}\mu^a$ and $\sum_R\mathbb E\mu(R)^a=P^{[a]}$; total $2^Ne^{-avL}$.
* $\{\mu(R)<e^{-vL}M_I(R)\}$: use $\mu^a<e^{-avL}M_I^a$ and $\mathbb EM_I(R)^a=\prod_{i\in I}Z_i^{(a)}$ ($\mathbb Ef=p$, $\mathbb Ef^2=J$); the sum over centers and sets divided by $P^{[a]}$ is exactly the cost computed for (37). This gives (63).
* Cap: under $\Pi_i^{(a)}$ the face has density $f^a/Z_i^{(a)}$, so $\Pi_i^{(a)}\{f<e^{-Bm-u}\}\le e^{-a(Bm+u)}/Z_i^{(a)}\le e^{-m-u}$ for $B$ large ($Z_i^{(a)}\ge e^{-Cm}$ by the lower bounds in (10)). The excess has exponential moment $1+e^{-m}$ at parameter $1/2$, and passes through (37).
* Missing blocks contribute at most $(4N/m)Bm=4BN\le\epsilon L/2$ for $m\ge8B/(\epsilon c_0)$.

No selection problem arises: the random pair $(R,I)$ is handled by summing fixed-$(R,I)$ bounds, as in Result 10. The remark after the proof (the comparison cost $e^{CN\log m}$ exceeds the elementary concentration rate $e^{-c_\epsilon N}$, so means cannot be substituted) is correct and is the reason §§14–16 are needed. No fix.

## 13. Lemma 20, Theorems 21–22, Corollary 23 (reflection at an ordinary winner)

### Result 20 · Lemma 20 (a common winner after two local changes) — **PASS-WITH-MINOR-FIXES**

This is the first link of the highest-risk chain. I rebuilt it from the pin definition of *Midpoints* §4 (three conditions: zero-to-zero cost at most $-H$; corrections, also split anywhere, at least $-H-Cg(H+|x|+|y|)$; any two crossings within $H^4$ each saving $(1-\epsilon)H$ meet) and found no gap. The points a hostile reader would press:

**(a) Is $\mathcal J_j$ measure preserving and does it fix $B$?** Yes: layers on disjoint time intervals are independent and each directed limit is invariant under time reversal (isotropy of the microscopic model; this is how Track 223 §1 obtains equality in law of the two arms). $\mathcal J_j$ acts inside $[-s_j,s_j]\subset[-s_{j_0},s_{j_0}]$, so it fixes every event of $\mathcal E_{j_0}$. In the stationary experiment the incoming height at time $-s_j$ is exterior data and is propagated through the reflected layers.

**(b) The control of the OTHER winner in (65) (flagged in §19.3).** The two inequalities in $|Z-\widehat Z|\le Cq_j$ have different proofs and the second is the delicate one.
* $\widehat Z\le Z+Cq_j$: keep the $\omega$-optimal path outside $[-s_j,s_j]$ and reconnect through $z$ inside the reflected layers. This uses the regularity of $\omega$ at its own center $z$ and the fact that the inner annulus coefficients are symmetric maxima over the two arms, so the reflected central layers are regular at $z$ as well.
* $Z\le\widehat Z+Cq_j$: the same argument for the field $\mathcal J_j\omega$ at the center $\hat z$ of **its** winner. The two centers $z,\hat z$ can be arbitrarily far apart and no bound on $|z-\hat z|$ is used or needed, because each inequality is a statement about one path in one field. What is needed is that $\mathcal J_j\omega$ is regular at index $j$ at its own center with conditional probability (given $B$) equal to that for $\omega$; this is exact, since $\mathcal J_j$ preserves $\mathbb P$ and $B$. Averaging over $j\in\mathcal I_n$ then bounds the mean failure by $1/20+o(1)$. This is correct: the average of the three failure probabilities is at most $3/20+o(1)<1/2$.

**(c) The savings (66) in the reflected orientation.** The trial in $\mathcal J_j\omega'$ uses the $\omega$-optimal path outside $[-s_j,s_j]$ and the two interchanged pin crossings at $z$; its value is at most $Z-2b_jH+C$, and the second inequality of (65) converts this to $\widehat Z-2b_jH+C'$. This is the only place where the other winner's regularity enters. After that, everything happens at $z$: the reflected new minimizer must touch both modification balls at $z$ (otherwise reconstruction beats $\widehat Z$), the reconstructed path has slack $C(1+\log H)^C$, positions at the pin ends are $O(1+H)$ by the proof of (16) at the center $z$ (again symmetric regularity), excursions to radius $H^3$ are excluded by kinetic excess $cH^6$ against at most $2H+C(1+\log H)^C$, and replacing both whole pin intervals shows each crossing saves at least $H-C(1+\log H)^C\ge(1-\epsilon_p)H$.

**(d) Equality of the winners.** Write $\gamma$ for the minimizer in $\omega'$, $\hat\gamma$ for the minimizer in $\mathcal J_j\omega'$, and $\tilde\gamma(t)=\hat\gamma(-t)$ on $|t|\le s_j$. Time reversal of a path together with its layer preserves the action, so $\tilde\gamma$ crosses the same two pins of $\omega'$ as $\gamma$ with the same confinement and saving. The third pin condition gives $t_-<0<t_+$ with $\gamma(t_\pm)=\tilde\gamma(t_\pm)$. On $[t_-,t_+]$ both are geodesics of $\omega'$ between the same points, so splicing $\tilde\gamma$ into $\gamma$ yields another global minimizer of $\omega'$; uniqueness (valid $\lambda_j$-a.e. because for each fixed center the output is absolutely continuous) forces $\gamma=\tilde\gamma$ there, hence $Y(\omega')=\gamma(0)=\hat\gamma(0)=Y(\mathcal J_j\omega')$.

**(e) Masses and domination.** Joint good inputs have conditional probability at least $1/2$ given $B$; each kernel succeeds with probability at least $1/2$ on an available input, so $\lambda_j(\Omega)\ge\mathbb P(B)/8$. For a fixed grid center the two kernels have density at most $C_H$; the new winner lies within $C_H$ widths of $z$, so at most $C'_H$ centers can produce a given output. Hence $\lambda_j\le C_HC'_H\mathbf 1_B\mathbb P$, and the reflected bound follows from invariance of $\mathbb P$ and $B$. The constant does not depend on $B$, which is what Theorem 21 and Lemma 26 need.

**(f) Availability.** Averaged over the old layer the kernel output is the layer conditioned on the confined fast trip (density $\mathbf 1/b$ with $b\ge p_j(H)/2$), so the mean kernel probability of violating the second or third requirement is $o(p_j(H))/(p_j(H)/2)=o_H(1)$ and Markov gives unavailability with probability $o_H(1)$. Pin intervals at different indices are disjoint ($[7/16,9/16]s_j$), so the tests are independent across indices and the binomial bound beats the $n^{2b}4^n$ fine squares for $H$ large.

**Fixes.**

* *Fix 20.a.* In Step 3 replace "The new minimizers in the two orientations, after identifying their central layers by reflection, meet in each of the two pins. Between the meetings their paths minimize in the same field." by: "Let $\gamma,\hat\gamma$ be the minimizers in the output and in its reflection, and put $\tilde\gamma(t)=\hat\gamma(-t)$ for $|t|\le s_j$. Reversing a path together with its layer preserves the action, so on each pin interval $\tilde\gamma$ is a crossing of the same pin as $\gamma$, with the same confinement and saving. By the third pin property there are $t_-<0<t_+$ in the two pin intervals with $\gamma(t_\pm)=\tilde\gamma(t_\pm)$, and on $[t_-,t_+]$ both paths are geodesics of the output between the same two points."
* *Fix 20.b.* In Step 2 after "with $p_j$ interpreted in the pin units." insert: "Averaged over the old layer, the kernel output has the law of the layer conditioned on the confined fast trip; hence the mean kernel probability of violating the second or third requirement is $o_H(1)$, and Markov's inequality in the old layer gives the following statement."
* *Fix 20.c.* After (64) insert: "The constant $C_*$ depends only on the regularity constants of Step 1 and on the pin size $H$."

### Result 21 · Theorem 21 (vanishing mean for odd observations) — **PASS**

For $B\in\mathcal E_{j_0}$ and the measure of Lemma 20, $\int V_n\,d(\mathcal J_j)_*\lambda_j=\int V_n\circ\mathcal J_j\,d\lambda_j$ and (67) holds $\lambda_j$-a.e., so $\int V_n\,d(\lambda_j+(\mathcal J_j)_*\lambda_j)\to0$; both densities are bounded, so (68) holds for every weak limit. The lower bound displayed after (68) is correct: total mass at least $2C_*^{-1}\mathbb P(B)$, mass on $\{V\le\delta\}$ at most $2C_*\mathbb P(B\cap\{V\le\delta\})$. Because $C_*$ is independent of $B$, a good approximation of $\{V>\delta\}$ by an exterior event gives a contradiction. The exterior sigma fields generate the field (continuity of costs at positive durations and composition across the cut). The closing sentence of the theorem ("no quantitative control for weights that change with $n$, such as $x_n/P_n$") is exactly right and is the honest boundary of the method. No fix.

### Result 22 · Theorem 22 (strict Shannon bound) — **PASS**

$(S_F-S_G)/L$ is bounded by $B/c_0$ and satisfies (67) with $e_{N,j}\le2B(j+m)/L$ (only blocks not strictly inside depth $s_j$ fail to swap). The cap inequality: with $a=\sqrt{f(F)}$, $b=\sqrt{f(G)}$, $c=e^{-Bm/2}$, $\max(a,c)\max(b,c)\le ab+c$, so the stated $2e^{-Bm/2}$ is safe. (71) is exponential Markov on the product plus the one-copy cost $e^{CN\log m}$. (72): $\min(M_0,-\log\mu(R)/L)\ge S_F/L-\theta_0/8$ off a vanishing exception by (61); $\mathbb E[\mathbf 1_{B'}S_F]=\mathbb E[\mathbf 1_{B'}(S_F+S_G)/2]+\mathbb E[\mathbf 1_{B'}(S_F-S_G)/2]$; the second term is $o(L)$ by Theorem 21 and the first is at least $(1+\theta_0/2)L\,\mathbb P(B')-o(L)$ by (71). Reverse Fatou for the capped variables gives (70) and its conditional version. The quantifier remark after the proof is accurate: $\alpha$ is uniform, the convergence is per law. No fix.

### Result 23 · Corollary 23 (required entropy gap) — **PASS**

$\log(d\nu^{[1]}/d\nu^{[2]})=\log P_n-\log\mu(Q_n)$; its ordinary mean is $\log P_n+\mathbb EH(\mu,\mathcal D_n)\ge(1+\alpha-d(k))n\log2-o(n)$ by (69) and the contact bound. (74) is $\Lambda(1)-\Lambda(0)-\Lambda'(0)=\int_0^1(1-t)\Lambda''(t)\,dt$ for $\Lambda(t)=\log\mathbb E_{\nu^{[1]}}\mu(Q_n)^t$. The weight has mass $1/2$, so a tilted variance bound $(2/5+o(1))n\log2$ gives $\mathrm{KL}\le(1/5+o(1))n\log2$, contradicting the gap $1/5+\alpha$. No fix. (Part II §20 rewrites this criterion as a curvature bound on the annealed spectrum and shows what it excludes: a first-order transition between an ordinary phase and a heavy phase, Remark 20.5.)

## 14. Lemmas 24, 25, 26 (the martingale orthogonality argument)

### Result 24 · Lemma 24 (prediction of the ordinary winner from the exterior) — **PASS**

*Transfer.* For the winner of the field with resampled central layers keep its three positions at times $-s_j,0,s_j$; the kinetic terms cancel and the four corrections are at most $n^Cq_j$ with stretched exponentially small failure (position logarithm $O(n)$ in short units). So that winner is a point of slack $T=n^{C_0}q_j$ in the old problem.

*No distant near ties.* With $l=j-g$ and $R=n^bw_l$, the discount lemma in units of $s_l$ gives, for each center, $\mathbb P\{U-T\le V\le U+T,\ V\text{ regular}\}\le Cn^C(T/q_l)\,\mathbb P\{V<U-T\}$, and $\{V<U\}$ forces the winner into $B(z,6R)$; the sum over centers of the right side is at most $Cn^C(T/q_l)$ times the overlap constant, and $T/q_l\le n^{C_0}8^{-\sigma g}$ is negligible. The constraint "start in the closed square" is covered: the discount lemma is stated uniformly in the constraints and its proof moves no constrained position (Track 223 already notes this for a fixed start in the proof of (11)). Errors of the motion and cutoff events are $O(e^{-Kn})$ before multiplication by the $e^{Cn}$ centers.

*From a coupling to a predictor.* Given $\mathcal E_j$ the two winners are conditionally independent with common law $\pi$, and $\mathbb E[\pi\otimes\pi\{|y-y'|>8R\}]$ is negligible. If no ball of radius $9R$ with rational center had $\pi$-mass above $1/2$ then $\pi\otimes\pi\{|y-y'|>8R\}\ge1/2$; and if $\pi(B(c,9R))>1/2$ then $\pi(B(c,18R)^c)\le2\,\pi\otimes\pi\{|y-y'|>8R\}$. Hence (75) with $18n^bw_{j-g}$. No fix.

### Result 25 · Lemma 25 (regularity on shorter ranges of scales) — **PASS**

The prediction window given $\mathcal E_{a-2g}$ has radius $n^Cw_{a-3g}$ and the grid of mesh $\min_Jw_j/10$ has at most $n^Ce^{C(K+3)g}$ points. For annuli of index at least $a-2g$ the tests are independent of $\mathcal E_{a-2g}$ and across indices, and the proof of (17) on a list of length $Kg$ gives failure $e^{-K'Kg}$ with $K'$ as large as desired by enlarging the regularity constant; $K'>4C$ absorbs the volume for every $K\ge1$. **Hence the regularity constants, and after them the pin size $H$, are chosen independently of $K$**, which is the statement needed in Lemma 26. No conditioning on the success of (75) occurs: the union is over all grid points of an exterior-measurable window. For coarser annuli the polynomial bound $n^{C'}(1+|i|)^{C'}$ is harmless at index distance at least $2g$. No fix.

### Result 26 · Lemma 26 (small predictable bias of an odd observation) — **PASS-WITH-MINOR-FIXES**

This is the second high-risk link. I re-derived each line.

1. $\mathbb P(M_j>\varepsilon/2\mid B)\ge\varepsilon/2$: from $\varepsilon<\mathbb E[M_j\mid B]\le\mathbb P(M_j>\varepsilon/2\mid B)+\varepsilon/2$.
2. Mean over $J$ of the failure probability of the joint good event given $B$ is at most $2\delta+o(1)$ (Lemma 25 for $\omega$; the same for $\mathcal J_j\omega$ since $\mathcal J_j$ preserves $\mathbb P$ and fixes $B\in\mathcal E_a$). With $\delta<\varepsilon/100$, for at least half of the indices the failure probability is below $\varepsilon/25+o(1)$, so the good event meets $B\cap\{M_j>\varepsilon/2\}$ in conditional probability at least $\varepsilon/4$. The division by $\mathbb P(B)\ge n^{-A}$ keeps negligible quantities negligible.
3. Outputs: mass at least $(\varepsilon/16)\mathbb P(B)$, domination by $C_\varepsilon\mathbf 1_B\mathbb P$ with $C_\varepsilon=C_HC'_H$, support in $\{M_j>\varepsilon/2\}$ because the pins lie inside $[-s_j,s_j]$.
4. **(78), persistence of both pin crossings after the innermost resampling (flagged in §19.3).** Let $\rho=d\lambda/d\mathbb P$. Then
$$
 \int(1-h_j)\,d\lambda=\int\mathbf 1_{C_j^c}\,\mathbb E[\rho\mid\mathcal E_{j+g}]\,d\mathbb P=\bar\lambda(C_j^c),
$$
where $\bar\lambda$ is the law of an output whose layers in $[-s_{j+g},s_{j+g}]$ are replaced by an independent copy. So (78) asserts that the reflection symmetry of the winner survives this resampling. It does, for three reasons that I checked separately. (i) The pins occupy depths $[\frac7{16}s_j,\frac9{16}s_j]$, far outside the resampled interval, so they are the same in the output $\omega'$ and in the resampled field $\omega''$. (ii) The minimizer of $\omega''$, with its central piece reconnected, is a path in $\omega'$ of slack at most $n^Cq_{j+g}\le n^C8^{-\sigma g}q_j=o(q_j)$ which coincides with it outside the resampled interval, in particular on both pins; the same holds for the reflected pair. (iii) Step 3 of Lemma 20 is stable under slack of size $q_j$: a path of slack at most $q_j$ in $\omega'$ has value at most $Z-2b_jH+C+1$, so the reconstruction argument still forces contact with both balls and yields slack $C(1+\log H)^C+1$; the excursion comparison loses one unit against $cH^6$; and replacing both whole pin intervals shows each crossing saves at least $(1-\epsilon_p)H$ for $H$ large. Therefore the two resampled minimizers, one reflected, meet in both pins, are geodesics of the same field $\omega''$ between the meetings, and have the same position at the cut by splicing and uniqueness in $\omega''$ (valid $\bar\lambda$-a.e. since $\bar\lambda\le C_\varepsilon\mathbb P$). All exceptional events are negligible under $\mathbb P$ and hence under $\lambda,\bar\lambda$.
5. $D_j\in\mathcal E_{j+g}$ is $\mathcal J_j$-invariant ($B$ and $M_j$ are $\mathcal E_j$-measurable; $h_j$ has an invariant version since $\mathcal J_j$ permutes the exterior of $[-s_{j+g},s_{j+g}]$ and $C_j$ is invariant). $\lambda(D_j)\ge(\varepsilon/16)\mathbb P(B)-\tau^{-1}\int(1-h_j)d\lambda\ge(\varepsilon/32)\mathbb P(B)$; **this is where $\mathbb P(B)\ge n^{-A}$ is used**. Then $\mathbb P(D_j)\ge c_\varepsilon\mathbb P(B)$.
6. $2\,\mathbb E[\mathbf 1_{D_j}V]=\mathbb E[\mathbf 1_{D_j}(V+V\circ\mathcal J_j)]$ vanishes on $C_j$ and is at most $2$ elsewhere, so $|\mathbb E[\mathbf 1_{D_j}M_{j+g}]|\le\mathbb E[\mathbf 1_{D_j}(1-h_j)]\le\tau\mathbb P(D_j)$. On $D_j$, $M_j>\varepsilon/2$; with $\tau=\varepsilon/4$, $\mathbb E[\mathbf 1_{D_j}(M_j-M_{j+g})]\ge(\varepsilon/4)\mathbb P(D_j)$ and Cauchy–Schwarz gives $\mathbb E[(M_{j+g}-M_j)^2\mid B]\ge(\varepsilon^2/16)c_\varepsilon=:c'_\varepsilon$.
7. Conditionally on $B\in\mathcal E_a$ the sequence $(M_i)_{i\ge a}$ is a martingale bounded by one, so $\sum_{j\in J}\mathbb E[(M_{j+g}-M_j)^2\mid B]\le g\sum_i\mathbb E[(M_{i+1}-M_i)^2\mid B]\le g$. Half of the $Kg$ indices carry $c'_\varepsilon$, so $K\le2/c'_\varepsilon$.

**Is the contradiction with $K>2/c'_\varepsilon$ independent of $K$?** Yes. The chain of dependence is $\varepsilon\to\delta\to$ regularity constants (Lemma 25, independent of $K$) $\to H\to C_\varepsilon=C_HC'_H\to c_\varepsilon\to c'_\varepsilon$. $K$ enters only the threshold $n_0(K)$ beyond which the $o(1)$ and negligible terms are small. No circularity.

**Fixes.**

* *Fix 26.a.* Before "To check this, resample the central interval" insert: "Let $\rho=d\lambda/d\mathbb P$ and let $\bar\lambda$ have density $\mathbb E[\rho\mid\mathcal E_{j+g}]$; it is the law of an output whose layers in $[-s_{j+g},s_{j+g}]$ are replaced by an independent copy, and $\int(1-h_j)\,d\lambda=\bar\lambda(C_j^c)$."
* *Fix 26.b.* After "the output mass on it is at least $(\varepsilon/32)\mathbb P(B)$ for large $n$." insert: "Here $\mathbb P(B)\ge n^{-A}$ is used: $\lambda\{h_j\le1-\tau\}\le\tau^{-1}\int(1-h_j)\,d\lambda$ is negligible, hence below $(\varepsilon/32)n^{-A}$."
* *Fix 26.c.* At the end of the statement add: "The bound in (77) is uniform over the laws $D$: for each $A$ the constant in $C_An^{-A}$ depends only on $\varepsilon$ and $A$." and at the end of the proof replace "uniformly since the argument also applies to a varying sequence of tests" by "uniformly, since the argument applies to a sequence in which the law, the list and the test all vary with $n$; every estimate used is uniform over the compact family".

## 15. Theorem 27 and Corollary 28

### Result 27 · Theorem 27 (ordinary one-sided information with a summable error) — **PASS-WITH-MINOR-FIXES**

**Step 1 (random shift rounding).** Rounding the terminal center $z$ to a grid of mesh $w_{m(i+1)}$ moves the block center by at most one inner width; the block tests tolerate this because the powers in (9) are fixed large, and for each fixed terminal center the block centers are deterministic, so (37), (61), (71) hold verbatim. The predictor $\widetilde Y_{b_i}$ with $b_i=m(i+1)+3g$ satisfies $|Y-\widetilde Y_{b_i}|\le n^Cw_{m(i+1)+2g}$, and $|z-Y|\le r\le e^{-cg}w_{m(i+1)}$ because $m(i+1)\le n-4g$. Relative to the mesh both distances are at most $Cn^Ce^{-cg}$. For a uniformly shifted grid two points at relative distance $\varrho$ round differently with probability at most $2\varrho$; averaging over the experiment (including the negligible exceptional set of (75)) produces a deterministic shift with rounding disagreement of negligible probability. On agreement $\widetilde V_i=V_i$ exactly, and $\widetilde V_i$ is $\mathcal E_{b_i}$-measurable because block $i$ lies at depths at least $s_{m(i+1)}>s_{b_i}$. No continuity of the degree is used. Correct.

**Step 2.** $V_i$ satisfies (76) at every $j\le mi$ (the block is inside $[-s_j,s_j]$, the two slabs swap, the test is symmetric, and equal winners have equal terminal squares and equal rounded centers). The list $[mi-Kg,mi)$ starts above $5g$. Spacing: $b_i\le a_{i+p}$ iff $mp\ge m+(K+3)g$, true for $p=\lceil(K+5)g/m\rceil+2$. The variables $\widetilde V_i-\mathbb E[\widetilde V_i\mid\mathcal E_{a_i}]$ along a class form martingale differences for the filtration $(\mathcal E_{b_i})$ by the tower property; the bounded difference inequality with class length at least $c_{K,m}\sqrt n$ gives a negligible error; conditional means are at most $2\varepsilon$ by (77) and a conditional Markov bound on $\{V_i\ne\widetilde V_i\}$. This gives (81).

**Step 3.** $S_F\ge\frac12(S_F+S_G)-\frac12|S_F-S_G|\ge(1+\theta_0/2-\theta_0/8)L$, then (61) with tolerance $\theta_0/8$. Order of constants: $\theta_0,B,c_0\to m$ (for (61), (71)) and $\varepsilon\to K(\varepsilon)\to n\to\infty$. Correct. (80) follows from Borel–Cantelli with $A>1$ and the neighbor comparison.

**Fixes.**

* *Fix 27.a.* In the statement replace "for every $A>0$," by "for every $A>0$, with $C_A$ independent of the law $D$,". (Theorem 30 applies (79) to blocks at different scales, which are different members of the family.)
* *Fix 27.b.* In Step 2 after "Apply (77) on the list beginning at $a_i$." insert: "This list is $[mi-Kg,mi)$; it starts above $5g$ because $mi\ge(K+6)g$, and every index in it is at most $mi$, so (76) holds for $V_i$ on it."

### Result 28 · Corollary 28 (a rare part of the law carries the adverse collisions) — **PASS**

$\mathbb E\sum_{R\in\mathcal H_l}\mu(R)=\mathbb P\{\mu(Q_l(Y))\ge2^{-(d+\epsilon)l}\}$ and $d+\epsilon<1+\alpha_1$, so (79) applies. $\nu_l\{Q_l\notin\mathcal H_l\}\le2^{-(d+\epsilon)l}/P_l\le C2^{-\epsilon l}$ at contact. The layer-cake computation for (83): $\mathbb E2^{-lI_l}=\int_0^\infty l\ln2\,2^{-lu}\,\mathbb P(I_l\le u)\,du\le C(1+l)2^{-l(d+\gamma)}$. Correct. Note that (83) is not a weaker intermediate target: it is equivalent to $P_l\le C(1+l)2^{-l(d+\gamma)}$ up to the polynomial factor, since conversely $\mathbb P(I_l\le u)\le2^{lu}P_l$ by Markov. This equivalence is used in Part II. No fix.

## 16. Lemma 29, Theorems 30 and 31 (amplification)

### Result 29 · Lemma 29 (uniformity for two terminal prices) — **PASS-WITH-MINOR-FIXES**

The proof is a list of inspections; I repeated each against §§13–16.

* Winner location: the selected path is a geodesic between its selected endpoints in $B(0,l^b)$, so the simultaneous motion bound for all endpoint pairs in the polynomial window locates the cut position in a polynomial window, independently of the price values. Discarding $O_b(1+\log l/m_0)$ initial blocks handles the terminal velocity $l^b$.
* (37) for one copy, (61) with $a=1$, (71): the block tests are interior and see no price; the cover of centers grows polynomially.
* Lemmas 20, 24–26: $\mathcal J_j$ acts on central layers only, the prices sit in the exterior, and the argument uses only $\mathcal J_j$-invariance of $\mathbb P$ and of $\mathcal E_j$-measurable sets. No symmetry between the two prices is used anywhere: the antisymmetry (76) concerns the two central slabs, and the trial paths in (65), (66) keep their paid endpoints.
* Uniqueness of the winner for arbitrary continuous prices is the atomlessness statement of Lemma 3.

I found no step where the size or roughness of a price enters. The statement is correct, including "the price functions need no uniform bound".

**Fixes.**

* *Fix 29.a.* Replace "In these uses $m$ is the fixed length of a logarithmic block in §16, independent of the final level." by "In these uses the length of a logarithmic block of §16 is a fixed number $m_0$, independent of the final level. The letter $m$ in (84) is the block length of §3; it plays the role of the level $n$ of §§15–16, so that negligible means $O_A(m^{-A})$."
* *Fix 29.b.* At the end of the statement add: "The constant $C_{A,b_1,b_2}$ does not depend on the law $D$, on $s$, or on the two price functions."

### Result 30 · Theorem 30 (power improvement in the typical degree of a successful slab) — **PASS**

**(87), from a random set of centers to conditional masses (flagged in §19.3).** By stationarity
$$
 \Pi^{(1)}\{f(F)>\delta^{1+\alpha_3}\}=\frac{1}{|D_0|\,p}\ \mathbb E\int_{D_0}\mathbf 1_{\{z\in\mathcal L(F)\}}\mathbf 1_{E_z(F,G)}\,dz .
$$
Condition on the outer three quarters of both faces and on the last quarter of $F$; then $\mathcal L(F)$ is fixed and only the last quarter of $G$ is random. The pointwise list bound of Result 2 and the conditional form of (11) (which is stated for $\mathbb P_{C_0}$ with $A_0$ fixed) give the bound by twice $\sum_{(y,y')}\int_{\mathcal L(F)}\mu_{y,y'}(B(z,m^{b'}\delta))\,dz$. The two parts are then handled by different mechanisms, and neither needs independence between $\mathcal L(F)$ and the prices:

* where the integrand is at most $\delta^{1+\alpha_2}$, the bound $\delta^{1+\alpha_2}|\mathcal L(F)|$ is deterministic given $F$, and only $\mathbb E|\mathcal L(F)|\le Cm^C\delta^{1-\alpha_3}$ is used;
* where the integrand exceeds $h=\delta^{1+\alpha_2}$, the set $\mathcal L(F)$ is dropped altogether, and Fubini with $B(z,r_0)\subset B(y,2r_0)$ for $|z-y|<r_0$ gives $\int\mu(B(z,r_0))\mathbf 1\{\mu(B(z,r_0))>h\}\,dz\le\pi r_0^2\,\mu\{y:\mu(B(y,2r_0))>h\}$. Averaging over the last quarter of $F$ turns the right side into $\pi r_0^2\,\mathbb P\{\mu(B(Y,2r_0))>h\}$ for the two-price experiment with **fixed** prices $(\pi_y,\pi_{y'})$ and two fresh last quarters. That is exactly the experiment of Lemma 29, because the last quarters are independent of the outer data that determine the lists and prices. (84) gives $C_Am^{-A}$ per pair, uniformly in the prices.

The truncation of the list product at $m^J$ costs $Cm^{2b'+C'-J}\delta^2$ (area bound per pair, second moment of the product). Total: $\delta^2[m^{2b'+C'-J}+m^{J+C}\delta^{\alpha_2-\alpha_3}+C_Am^{J+2b'-A}]$, and division by $|D_0|p\ge m^{-C}\delta^2$ gives (85) with $A$ arbitrary after $J$. Correct. No fix.

### Result 31 · Theorem 31 (an interval above order one with dimension above one) — **PASS**

Product probability of at least $\epsilon N$ bad blocks in a fixed set: at most $2^N(C_Am^{-A})^{\epsilon N}$ by (85), which applies to every block because (85) is uniform over the family and the scale. With the one-copy cost $\exp(CN\log m+o_m(N))$ the exponent is
$$
 N\big[(C-A\epsilon)\log m+\log2+\epsilon\log C_A+o_m(1)\big]\le-N\log m
$$
for $A\epsilon>C+3$ and $m$ large depending on $C_A$. **Order of constants:** the powers in (9) are fixed (Theorem 10, Theorem 27 Step 1), which fixes $C$; then $\alpha_3$, then $\epsilon$ small in terms of $\alpha_3$, then $A>(C+3)/\epsilon$, then $m$. The truncation level $J$ of Theorem 30 depends on $A$ but is internal to that proof and is not a power in (9). So $C$ is fixed strictly before $A$ and there is no circularity. Off the exception at most $(\epsilon+4/m)N$ blocks are bad or omitted, their share of $L$ is $O(\epsilon+1/m)$, and $\sum U_i^F\ge(1+3\alpha_3/4)L$; (61) with tolerance $\alpha_3/4$ and the grid comparison give (88) with $\gamma=\alpha_3/4$. (89) follows by splitting on the event in (88): $\mathbb E\mu(Q_l(Y))^t\le2^{-(1+\gamma)tl}+C2^{-\tau l}$.

Two quantitative remarks that the statement leaves implicit and that matter for Part II. First, the exception is $O(e^{-cN\log m})$ with $L\asymp mN$, so the rate obtained is $\tau\asymp(\log m)/m$ for the **fixed large** block length $m$; it tends to zero as the block length required by the argument grows. Second, since $\mu(R)^2\le\mu(R)^{1+t}$, (89) yields the unconditional bound $P_l\le C2^{-(1+\gamma)t_*l}$ on the collision exponent, with no contact hypothesis; it is far below the a priori $d(1/3)=1/2$. (Part II, Proposition 21.2, records a second unconditional bound, $2\theta_0$, from (32) and (35).) No fix.

## 17. Theorem 32 and Corollary 33

### Result 32 · Theorem 32 (strict mass and entropy deficits on the terminal law) — **PASS**

$\nu_l(I_l>u)=P_l^{-1}\mathbb E\sum_R\mu(R)^{1+t}\mu(R)^{1-t}\mathbf 1\{\mu(R)<2^{-ul}\}\le2^{-(1-t)ul}M_l(t)/P_l$. At $u=d_l-\lambda_0$ the exponent is $t(1+\gamma-d_l)-(1-t)\lambda_0\ge t(1/5+\gamma)-\lambda_0-O(1/l)>0$ for $\lambda_0=\min(t\gamma/4,1/8)$. The second bound of (90) is (88), because $d_l-\lambda_0<1+\gamma$. Integration gives $\mathbb E_{\nu_l}I_l\le d_l-\lambda_0+O(1/l)$. Then: ${\rm KL}_2(\nu_l\Vert\nu^{[1]})=l(d_l-\mathbb E_{\nu_l}I_l)$; the joint density of price and cell against (ordinary price law) $\times$ (counting measure) is $\mu(R)^2/P_l$, whose mean logarithm is, by the chain rule, ${\rm KL}_2(\nu_l^A\Vert\mathcal L(A))-H_{\nu_l,2}(Q_l\mid A)=ld_l-2l\,\mathbb E_{\nu_l}I_l$; and conditional entropy is at most cross entropy against $\mu$, whose mean is $l\,\mathbb E_{\nu_l}I_l$. All of (90)–(92) follow. No fix.

### Result 33 · Corollary 33 (target at order $1+d$) — **SPLIT**

**The mathematics passes.** On the good event of Theorem 14 every cell has mass at most $C2^{-\beta_0l}$: heavy cells in the cutoff lose a factor $1-3\lambda$ on at least half of the levels (in steps of the fixed descendant depth), light cells are below $e^{-B_0l}$ by definition, and the mass outside the cutoff exceeds $2^{-\beta_0l}$ with probability at most $2^{\beta_0l}\mathbb P(|Y|>l^b)\le2^{-Kl}$. Hence $P_l\le C2^{-\beta_0(1-t)l}M_l(t)+C2^{-Kl}$; with the contact lower bound this is (94), and (94) at $t=d$ contradicts (93) for the contact law supplied by (3).

**The heading and the gloss need relabeling.** Since $\mu(R)^2\le\mu(R)^{1+t}$ one has $P_l\le M_l(t)$ for every $t\le1$ with no input at all, so (93) with strict inequality is trivial; the content of the corollary is exactly the equality case, bought with $\beta_0$. More importantly, in terms of the spectrum $\phi(t)=\liminf_l-\frac1l\log_2M_l(t)$ (nondecreasing and concave, $\phi(0)=0$) the target $\kappa_+<1/4$ is the statement $\phi(1)>d$, while (93) asks for $\phi(d)\ge d$. Monotonicity gives $\phi(1)\ge\phi(d)$, and concavity gives only $\phi(d)\ge d\,\phi(1)$, so the target implies $\phi(d)>d^2$ and nothing more. Thus (93) asks for the same **value** $d$ of the spectrum at a **smaller** order: it is a strictly more demanding hypothesis than the target at the level of exponents, not a shorter route. "A shorter target range of moment orders" suggests the opposite.

* *Fix 33.a (retitle).* Replace the heading "Corollary 33. A shorter target range of moment orders" by "Corollary 33. The value $d$ of the moment spectrum is excluded already at order $1+d$".
* *Fix 33.b.* After "Equality suffices." insert: "The strict inequality is trivial from $P_l\le M_l(t)$; the equality case is the content and uses Theorem 14. Note that (93) asks for the value $d$ of $-l^{-1}\log_2M_l$ at the order $1+d<2$, whereas the target asks for a value above $d$ at order $2$; by monotonicity in the order, (93) is the more demanding condition."

## 18. Track 223 §19 and the five audit questions

**§19.1–19.2 (counterchecks).** The dimensional counterchecks are sound as sanity tests: in a straight $1+1$ embedding $\max m_R$ is of order $r$, so (5), (10) and the count in (37) change, and the fourth-root computation gives a gain over $1/2$, not over one; a measure on a line has zero triangle statistic. The statement that the reflection of §14 "does not place two different spatial marks at a common spectral time" is accurate. These paragraphs claim nothing that needs proof.

**§19.3 (dependencies).** I confirmed the stated dependency structure: (89) uses only the one-pair part of (10), so neither Lemma 3 nor Track 177 Theorem 8.1 nor the *Delta* test is on the chain to (89). They enter only the two-copy statements (Theorem 18, Theorem 19 with $a=2$, Corollary 11). Corollary 33 is the only result of §18 that uses the branch §§9–10.

**Answers to the five questions of the brief.**

1. *Finite-slab comparison and arbitrary prices.* Lemma 3 holds uniformly over arbitrary continuous deterministic prices on $B(0,m^b)$ with no regularity charged: in (13) the prices enter only through a bounded test functional against a total variation derivative of the sheet law, and in (14) only as part of the fixed exterior of an offer comparison (Result 3). The price lists of Theorems 2 and 9 create no selection bias: they are measurable in the outer three quarters, the last quarters are independent of them, and the bound is a pointwise union over the list (Results 2, 9). The one-copy cost $\exp(CN\log m+o_m(N))$ in (37) is valid with no independence after the winning square is chosen: the selection is paid by a union over deterministic centers and sets (Result 10).
2. *Four-corner surgery.* Lemma 5 multiplies small-gap probabilities through conditional independence of confined minima given the time complement and the avoided actions; the event bounded includes regularity and is never conditioned on it (Result 5). The simultaneous lowering (23) and the decoding through $g_{11,j}+g_{22,j}-g_{12,j}=g_{21,j}$ are correct, including the input-dependent menu (Result 6). $C_4(n)\le Cr^{2+\zeta}$ is airtight relative to the inputs.
3. *Pin reflection and martingale orthogonality.* (65) controls the other winner without any distance bound, by exact transport of the regularity event under the measure preserving involution (Result 20 (b)). Both pin crossings persist after the innermost resampling because the pins lie outside the resampled interval and Step 3 of Lemma 20 is stable under slack $q_j$ (Result 26, item 4). The constant $c'_\varepsilon$ in Lemma 26 is independent of $K$ (Result 26). The shift rounding in Theorem 27 Step 1 is valid (Result 27).
4. *Amplification.* (87) is handled by a deterministic bound on one part and by discarding the random set on the other; Lemma 29 applies to each fixed price pair because the last quarters are independent of the outer data (Result 30). In (88), $C$ depends only on the powers in (9) and is fixed before $A$ (Result 31).
5. *Heavy branch and criteria.* Theorem 17 is correct with the sharp constant $3/16$, re-derived and confirmed numerically (Result 17). Theorem 32 is correct (Result 32). Corollary 33 is correct but mislabeled (Result 33).

## 19. Master Verdict Table and consolidated fix list

| # | Result | Track 223 § | Verdict | Fix ids |
|---|---|---|---|---|
| 1 | Theorem 1 | 2 | PASS | |
| 2 | Theorem 2 | 3 | PASS-WITH-MINOR-FIXES | 2.a, 2.b, 2.c |
| 3 | Lemma 3 | 3 | PASS-WITH-MINOR-FIXES | 3.a, 3.b, 3.c |
| 4 | Lemma 4 | 4 | PASS | |
| 5 | Lemma 5 | 4 | PASS | |
| 6 | Theorem 6 | 5 | PASS-WITH-MINOR-FIXES | 6.a, 6.b, 6.c |
| 7 | Theorem 7 | 6 | PASS | |
| 8 | Corollary 8 | 6 | PASS | |
| 9 | Theorem 9 | 7 | PASS-WITH-MINOR-FIXES | 9.a, 9.b |
| 10 | Theorem 10 | 8 | PASS-WITH-MINOR-FIXES | 10.a, 10.b, 10.c |
| 11 | Corollary 11 | 8 | PASS | |
| 12 | Theorem 12 | 9 | PASS-WITH-MINOR-FIXES | 12.a, 12.b |
| 13 | Lemma 13 | 9 | PASS-WITH-MINOR-FIXES | 13.a, 13.b |
| 14 | Theorem 14 | 10 | PASS | |
| 15 | Theorem 15 | 10 | PASS | |
| 16 | Corollary 16 | 10 | PASS | |
| 17 | Theorem 17 | 11 | PASS | |
| 18 | Theorem 18 | 12 | PASS | |
| 19 | Theorem 19 | 13 | PASS | |
| 20 | Lemma 20 | 14 | PASS-WITH-MINOR-FIXES | 20.a, 20.b, 20.c |
| 21 | Theorem 21 | 14 | PASS | |
| 22 | Theorem 22 | 14 | PASS | |
| 23 | Corollary 23 | 14 | PASS | |
| 24 | Lemma 24 | 15 | PASS | |
| 25 | Lemma 25 | 15 | PASS | |
| 26 | Lemma 26 | 15 | PASS-WITH-MINOR-FIXES | 26.a, 26.b, 26.c |
| 27 | Theorem 27 | 16 | PASS-WITH-MINOR-FIXES | 27.a, 27.b |
| 28 | Corollary 28 | 16 | PASS | |
| 29 | Lemma 29 | 17 | PASS-WITH-MINOR-FIXES | 29.a, 29.b |
| 30 | Theorem 30 | 17 | PASS | |
| 31 | Theorem 31 | 17 | PASS | |
| 32 | Theorem 32 | 18 | PASS | |
| 33 | Corollary 33 | 18 | SPLIT | 33.a, 33.b |

**Totals.** `PASS` 21 · `PASS-WITH-MINOR-FIXES` 11 · `SPLIT` 1 · `GAP-FOUND` 0.

**Nature of the fixes.** None changes a statement's mathematical content. One corrects a range ($[1/4,1]\to[1/8,1]$ in (11), Fix 2.a). Six make uniformity or the order of constants explicit where a later result depends on it (3.c, 6.a, 10.b, 26.c, 27.a, 29.b). The rest insert a sentence at a step that is correct but compressed (2.b, 2.c, 3.a, 3.b, 6.b, 6.c, 9.a, 9.b, 10.a, 10.c, 12.a, 12.b, 13.a, 13.b, 20.a, 20.b, 20.c, 26.a, 26.b, 27.b, 29.a). The `SPLIT` retitles Corollary 33.

**What the audit certifies, and what it does not.** Relative to the foundation manuscripts and Track 177, the headline (89) of Track 223 is proved: there are $\gamma,t_*>0$, uniform over the family, with $\mathbb E\sum_R\mu(R)^{1+t}\le C2^{-(1+\gamma)tl}$ for $0<t\le t_*$, in both the point and the stationary experiment. The audit does not turn any of the sufficient criteria ((30), (38), (54), (58), (73), (83), (92), (93)) into a theorem; Track 223 claims none of them, and its abstract and §19.4 say so. The audit was a line-by-line re-derivation by one reader; it is not a formal verification, and the upstream manuscripts were taken as given.

---

# PART II — Independent attack on the remaining obstacle

Part I found no gap, so every numbered result of Track 223 is available. Part II uses them through four facts only: the product comparison (35)–(37) with Corollary 11, the operator bound (32), the tail bounds (79), (84), (85), (88) with the moment bound (89), and the splitting statement of Theorem 14 with its consequence (94).

**Additional sources read for Part II (read-only).** Track 224 in full; Track 225 §§0–6, except the last twenty lines of §3 (its verification ledger, §7, was not read); the statement sections of *Translations*, *Scores* and *Encounters* in the persistent workspace. *Overlaps* and *Clocks* were not opened.

**Status labels used below.** `[proved]`: a complete proof is given here, relative to Track 223 as audited where it is cited. `[exact computation]`: a closed-form evaluation in an explicitly defined model. `[conditional]`: relies on the standing hypotheses of an FPP-3d-a manuscript. `[numerical]`: a single-core experiment, with its limits stated. `[heuristic]`: not proved.

**Outcome of Part II in one paragraph.** $\kappa_+<1/4$ is not proved, and neither is $\kappa_+<2/7$ nor any explicit bound below $1/3$. The Gaussian benchmark of Track 224 is not proved either. What Part II adds is (i) an exact reformulation of what remains, in two equivalent forms (a lower-tail rate function for the ordinary law, and an upper-tail rate function for the degree of a single successful slab), which shows that the estimates of Track 223 concern thresholds on the wrong side of the collision exponent; (ii) three obstruction statements, two of them with explicit models, showing that the conclusions of Track 223 with unquantified constants cannot give $9/5$, nor any explicit bound, and why; (iii) for the benchmark, a new exact inequality and a new comparison theorem, together with numerical evidence that this comparison is weaker than Nelson's bound, which closes the last untested comparison route.

## 20. The moment spectrum: an exact statement of what remains

Work in either experiment, at level $l$, with $Q_l=Q_l(Y)$ the dyadic cell of the ordinary winner and $I_l=-l^{-1}\log_2\mu(Q_l)\ge0$. For $t\ge0$ put
$$
 M_l(t)=\mathbb E\sum_{R\in\mathcal D_l}\mu(R)^{1+t}=\mathbb E\,2^{-tlI_l},\qquad
 \phi_l(t)=-\frac1l\log_2M_l(t),\qquad
 \psi_l(u)=-\frac1l\log_2\mathbb P(I_l\le u).
$$
Thus $\phi_l(1)=d_l$ in the notation of Track 223 §18, and $\psi_l:[0,\infty)\to[0,\infty]$ is nonincreasing. Let $\nu_{l,t}$ be the law of (price, cell) with density $\mu(Q_l)^t/M_l(t)$ relative to the ordinary law, so $\nu_{l,0}$ is the ordinary law and $\nu_{l,1}=\nu_l$ is the terminal collision law.

### Proposition 20.1 (calculus of the spectrum) `[proved]`

1. $\phi_l$ is concave and nondecreasing on $[0,\infty)$, $\phi_l(0)=0$, $\phi_l(t)\le2t+C(1+t)/l$ for all $t\ge0$, and $\phi_l(t)\ge t\,\phi_l(1)$ for $0\le t\le1$.
2. For $t>0$, $\phi_l'(t)=\mathbb E_{\nu_{l,t}}I_l$ and $\phi_l''(t)=-\,l\ln2\;{\rm Var}_{\nu_{l,t}}(I_l)$. The right derivative at zero is $\mathbb EI_l=\mathbb EH_2(\mu,\mathcal D_l)/l$, the mean grid entropy in bits per level.
3. For $0\le s<t$ and every real $u$,
$$
 \nu_{l,t}\{I_l>u\}\le2^{-l[(t-s)u-(\phi_l(t)-\phi_l(s))]},\qquad
 \nu_{l,s}\{I_l<u\}\le2^{-l[(\phi_l(t)-\phi_l(s))-(t-s)u]}.
$$
4. For $0\le t\le1$ and $l\ge l_0$,
$$
 \inf_{u\ge0}\{tu+\psi_l(u)\}-\frac{\log_2(6l+4)}{l}\ \le\ \phi_l(t)\ \le\ \inf_{u\ge0}\{tu+\psi_l(u)\}.
$$

**Proof.** (1) $\log M_l$ is convex by Hölder and $M_l$ is nonincreasing because $\mu\le1$. Concavity with $\phi_l(0)=0$ gives $\phi_l(t)\ge t\phi_l(1)$ on $[0,1]$. For the upper bound fix $\rho_0$ with $\mathbb P(|Y|>\rho_0)\le1/4$; with price probability at least $1/2$ the disk $B(0,\rho_0)$ has mass at least $1/2$, it meets at most $C4^l$ cells, and the power mean inequality gives $\sum_R\mu(R)^{1+t}\ge2^{-(1+t)}(C4^l)^{-t}$. (2) Differentiate $\log_2\mathbb E\,2^{-tlI_l}$ twice; the first derivative at zero is finite because the grid entropy is at most $2l+O(1)$ by the position tails. (3) On $\{I_l>u\}$ write $\mu^t=\mu^s\mu^{t-s}\le\mu^s2^{-(t-s)ul}$, so the probability is at most $2^{-(t-s)ul}M_l(s)/M_l(t)$; the second bound is the same with the inequality reversed. (4) The upper bound is $M_l(t)\ge2^{-tlu}\mathbb P(I_l\le u)$. For the lower bound split according to $lI_l\in[j,j+1)$, $j<3l$: each piece is at most $2^{-tj}\mathbb P(I_l\le(j+1)/l)\le2\cdot2^{-l\inf\{\cdot\}}$. The remainder is at most $2^{-3tl}$, and $\inf_u\{tu+\psi_l(u)\}\le3t+\psi_l(3)\le3t+2/l$ because $\mathbb P(I_l>3)\le\mathbb EI_l/3\le3/4$ for large $l$. $\square$

### Proposition 20.2 (dictionary) `[proved]`

Each line restates a result of Track 223; $d=d(k)$.

| Track 223 | In terms of $\phi_l$ and $\psi_l$ |
| :-- | :-- |
| target (3) at $k$ | $\limsup_l\,l\,(\phi_l(1)-d)=\infty$ for every $D$; by the proof of (3) this is the same as $\liminf_l\phi_l(1)>d$ uniformly in $D$ |
| $k$-contact | $\phi_l(1)\le d+O(1/l)$ for all $l$ |
| (69) | $\liminf_l\phi_l'(0)\ge1+\alpha$ |
| (73), (74) | $\phi_l'(0)-\phi_l(1)=\int_0^1(1-t)\,(-\phi_l''(t))\,dt\ \ge\ 1+\alpha-d-o(1)$ at contact |
| (79) | $\psi_l(u)\ge A\,l^{-1}\log_2l-O_A(1/l)$ for $u<1+\alpha_1$, every $A$ (a superpolynomial bound whose exponential rate is zero) |
| (88) | $\psi_l(u)\ge\tau-O(1/l)$ for $u<1+\gamma$ |
| (89) | $\phi_l(t)\ge(1+\gamma)t-O(1/l)$ for $0\le t\le t_*$ |
| (83) | $\psi_l(u)\ge d+\gamma-u-O(1/l)$ for $0\le u\le d+\gamma$ |
| (90), mean form | $\phi_l'(1)\le d_l-\lambda_0+O(1/l)$ |
| (93) | $\limsup_l\phi_l(d)\ge d$ |
| proof of (94) | $\phi_l(1)-\phi_l(t)\ge\beta_0(1-t)-O(1/l)$ for $0<t<1$, and $\psi_l(u)\ge K$ for $u<\beta_0$ (no contact hypothesis is needed for either) |

For the last line: the proof of Corollary 33 shows that outside price probability $O(2^{-Kl})$ every cell has mass at most $C2^{-\beta_0l}$, which gives the bound on $\psi_l$, and $P_l\le C2^{-\beta_0(1-t)l}M_l(t)+C2^{-Kl}$, which gives the bound on $\phi_l$ because $\phi_l(1)\le2+O(1/l)<K$.

### Proposition 20.3 (Theorem 32 is concavity, with a larger constant) `[proved]`

For every law and every $0<t<1$, $\phi_l'(1)\le(\phi_l(1)-\phi_l(t))/(1-t)$. With (89) at $t=t_*$,
$$
 \mathbb E_{\nu_l}I_l\ \le\ d_l-\frac{t_*}{1-t_*}\,(1+\gamma-d_l)+O(1/l),
$$
and for every $\lambda<\frac{t_*}{1-t_*}(1+\gamma-d_l)$ the first bound of (90) holds with $\lambda$ in place of $\lambda_0$, with rate $c=t_*(1+\gamma-d_l)-(1-t_*)\lambda>0$ (Proposition 20.1(3) with $s=t_*$, $t=1$). Hence (90)–(92) hold with any
$$
 \lambda_0<\frac{t_*}{1-t_*}\,(1+\gamma-d).
$$
At quarter contact this is at least $t_*(1/5+\gamma)$. Track 223 takes $\lambda_0=\min(t_*\gamma/4,1/8)$, which is smaller by the factor $\gamma/(4/5+4\gamma)$ and vanishes with $\gamma$; the constant above does not. *Optional verbatim replacement in the proof of Theorem 32:* replace "for example $\min(t\gamma/4,1/8)$" by "for example any $\lambda_0<t(1+\gamma-d_l)/(1-t)$; this is the slope bound for the concave function $t\mapsto-\log_2M_l(t)$ between $t$ and $1$".

### Proposition 20.4 (the unconditional bound, and the exact form of the target) `[proved]`

1. For every law, $d_l\ge\min\{\beta_0+\tau,\ 1+\gamma\}-O(l^{-1}\log l)$, with $\tau,\gamma$ from (88) and $\beta_0$ from (94). (Proposition 21.2 adds $d_l\ge2\theta_0-o(1)$ from the operator bound (32).)
2. $\kappa_+<k$ holds if and only if there is $\gamma'>0$ such that for every $D$ and all large $l$, $\psi_l(u)\ge d(k)+\gamma'-u$ on $0\le u\le d(k)+\gamma'$. That is, (83) is not an intermediate target: it is the target.
3. The facts proved about $\psi_l$ in Track 223 are $\psi_l\ge K$ on $[0,\beta_0)$, $\psi_l\ge\tau$ on $[\beta_0,1+\gamma)$, $\psi_l\ge0$ beyond, and $\mathbb EI_l\ge1+\alpha-o(1)$. The step function with these values has $\inf_u\{u+\psi(u)\}=\min\{\beta_0+\tau,1+\gamma\}$, so item 1 is the most that these facts imply; with the bound $\psi_l(u)\ge2\theta_0-u$ of Proposition 21.2 added, the most is $\max\{2\theta_0,\min\{\beta_0+\tau,1+\gamma\}\}$. In terms of $\phi$, the profile $\min\{2t,\ (1+\gamma)t_*+\beta_0(t-t_*)\}$ is concave, nondecreasing, has slope $2$ at zero, dominates $(1+\gamma)t$ on $[0,t_*]$ and satisfies the last line of the dictionary; its value at $1$ is $(1+\gamma)t_*+\beta_0(1-t_*)$.

**Proof.** (1) is Proposition 20.1(4) at $t=1$ with the two tail lines of the dictionary. (2) If the tail bound holds, Proposition 20.1(4) gives $\phi_l(1)\ge d(k)+\gamma'-o(1)$, which is the target. Conversely $\mathbb P(I_l\le u)\le2^{lu}P_l$, and the proof of (3) turns $\kappa_+<k$ into a power saving for $P_l$ that is uniform in $D$. (3) is a direct check. $\square$

Item 3 says that everything Track 223 proves is compatible with a spectrum that has a **kink**: slope close to $2$ up to an order $1+t_c$ with $t_c$ small, then slope $\beta_0$. Section 23 shows that such spectra are realised by explicit random measures which satisfy all the qualitative conclusions, so this is not an artifact of bookkeeping.

### Remark 20.5 (Corollary 23 as a curvature bound; what it excludes, and why it asks for too much)

By Proposition 20.1(2), ${\rm Var}_{\nu_t}(\log\mu(Q_n))=n\ln2\cdot(-\phi_n''(t))$. The criterion after (74), a common bound $(2/5+o(1))n\log2$ for the tilted variances, is therefore exactly
$$
 -\phi_n''(t)\le\tfrac25+o(1)\qquad(0<t<1),
$$
a bound on the curvature of the spectrum. Three consequences. `[proved]`

* *It is the pointwise negation of a statement about the mean.* With the probability density $2(1-t)$ on $[0,1]$, the mean curvature is $2(\phi_n'(0)-\phi_n(1))$, which at quarter contact is at least $2/5+2\alpha-o(1)$ by (69). So at contact the average curvature exceeds $2/5$ by a definite amount, and the criterion asks that it never exceed $2/5$.
* *What it excludes.* At contact the slope falls from at least $1+\alpha$ at $t=0$ to at most $d-\lambda_0$ at $t=1$ (Proposition 20.3), a total drop of more than $1-d$, which is $1/5$ at the quarter. The drop can be spread out, or concentrated at one order $t_c$. In the second case the law $\nu_{n,t_c}$ is a mixture of an ordinary phase and a heavy phase with different values of $I_n$, its variance is of order $n^2$, and $-\phi_n''(t_c)\asymp n$. The criterion excludes this first-order transition in the order parameter $t$; Section 23 shows that nothing else in Track 223 does.
* *Calibration.* In general, $-\phi''\le g$ on $[0,1]$ gives $\phi(1)\ge\phi'(0)-g/2$, so the quarter target follows from $g<2(\phi'(0)-4/5)$. Corollary 23 has only $\phi'(0)\ge1+\alpha$ to insert and must therefore ask for $g\le2/5$. For comparison `[heuristic calibration, not a statement about FPP]`: a planar lognormal cascade has $\phi(t)=(2-g/2)t-gt^2/2$, hence $\phi(1)=2-g$; it has $\phi(1)>4/5$ exactly when $g<6/5$, and it meets the curvature criterion only when $g\le2/5$, that is $\phi(1)\ge8/5$. A lognormal law with collision dimension anywhere in $(4/5,8/5)$ satisfies the target and violates the criterion. So the variance bound asked for in Corollary 23 is likely to be false for the true laws even if $\kappa_+<1/4$ is true. The usable form is $g<2(D_1-4/5)$ with $D_1=\liminf\phi_l'(0)$, and it needs a numerical lower bound on the information dimension $D_1$ well above the $1+\alpha$ of Theorem 22 (under a lognormal shape, $D_1>7/5$).

## 21. The constants: why $\gamma$ and $t_*$ are small, and what bounds them

### 21.1 Ledger `[proved, from Track 223 as audited]`

| Constant | Where | Determined by |
| :-- | :-- | :-- |
| $\zeta$ | (19) | $\zeta=c_*\log_2(1+c_1)$, $c_1=(4C_1)^{-1}$, $C_1\ge(\#\text{menu})^2(2/p_{\min}(\tau))^2$: the density $c_*$ of usable scales and the lower bound $p_{\min}$ for a fast trip of bounded relative strength (Result 6) |
| $\theta$ | (26) | $\zeta/4$ |
| $\theta_0$ | (32) | $\delta^{\theta_0}\approx e^{-c_3m/4}$ with $c_3<c_2$ and $c_2$ the rate in (34), produced by the same surgery as $\zeta$; $\theta_0<c_3/(2(1+\sigma)\ln8)$ |
| $\alpha$ | (69) | $\theta_0/4$ |
| $\alpha_1$ | (79) | $\theta_0/8$ |
| $\gamma$ | (88) | $\alpha_3/4$ with $\alpha_3<\alpha_2<\alpha_1$, so $\gamma<\theta_0/32$ |
| $\epsilon$ | proof of Thm 31 | tolerated fraction of bad blocks; $(1+\alpha_3)(1-C'(\epsilon+4/m))\ge1+3\alpha_3/4$ forces $\epsilon<\alpha_3/(4C')$ and $m>16C'/\alpha_3$ |
| $A$, $m$ | proof of Thm 31 | $A>(C+3)/\epsilon$ with $C$ from (37); then $m\ge m_0(A,C_A)$ with $C_A$ from (85) |
| $\tau$ | (88) | certified rate $\asymp N\log m/L\asymp(\log m)/m$ at that $m$ |
| $t_*$ | (89) | $\min(1/2,\tau/(1+\gamma))$ |
| $\lambda$, $\beta_0$ | Thm 14, (94) | visit and connection estimates of §9; $\beta_0\approx-\tfrac12\log_2(1-3\lambda)$ |

None of $p_{\min}$, $c_*$, $c_2$, the constant $C$ in (37), $C_A$, or $\lambda$ is computed in Track 223 or in the foundation manuscripts.

### Proposition 21.2 (bounds on the constants from the structure alone) `[proved]`

1. $J\le\|T_E\|_{2\to2}^2$ for every law, unit and $m$, because $f=T_E\mathbf 1$. With (32) and (10), $\beta\le Cm^C\delta^{2\theta_0}$ for every block. With (35), $P(r)\le r^{2\theta_0-C/m-o(1)}$, so
$$
 \liminf_l\phi_l(1)\ \ge\ 2\theta_0\quad\text{for every law},\qquad\text{and}\qquad\theta_0\le\tfrac12d(\kappa_+)
$$
by Corollary 11. Track 223 does not state this. It is a second unconditional bound, next to the $(1+\gamma)t_*$ of Result 31, and at contact with regular blocks it is the larger one, since $(1+\gamma)t_*\le\tau<\theta_0d/32$ by Proposition 22.3 below. Neither bound is known to exceed the a priori bound $\phi_l(1)\ge d(\rho)-o(1)>1/2$ from (1) and (2).
2. In the point experiment, $r^2P_n^2\le Cn^CC_4(n)$, that is $P_n\le Cr^{-1}n^CC_4(n)^{1/2}$. Hence $\zeta/2-o(1)\le\phi_n(1)$ for every law, and $\zeta\le2d(\kappa_+)$ by applying this to a contact law at $k=\kappa_+$.
3. Therefore at quarter contact $\theta_0\le2/5$, $\zeta\le8/5$, $\alpha\le1/10$, $\alpha_1\le1/20$ and $\gamma<1/80$ in the bookkeeping of Track 223.

**Proof.** (1) $(T_E\mathbf 1)(F)=\mathbb P_G(E)=f(F)$ and $\|\mathbf 1\|_2=1$. Then $m^{-C}\delta^2\beta\le J\le C\delta^{2+2\theta_0}$. In (35), $\prod_i\delta_i=r$ and $e^{CN}=r^{-C'/m}$. (2) $C_4=\sum_R\|T_R^*T_R\|_{\rm HS}^2\ge\sum_R\langle\mathbf 1,T_R^*T_R\mathbf 1\rangle^2=\sum_R(\mathbb Ep_A(R)^2)^2$, and Cauchy–Schwarz over the at most $r^{-2}n^C$ cells of the position cutoff gives the inequality; the cells outside the cutoff contribute a stretched exponentially small amount to $P_n$. (3) Insert $d(1/4)=4/5$ in the ledger. $\square$

**Remark 21.3 (operator norms do not see the collision exponent)** `[heuristic, leading exponents only]`. For i.i.d. rough Gaussian arms on $N=r^{-2}$ sites the two-copy exponent is $2/3$ (Nelson-sharp, Track 224 §1), while the four-win probability is $N\cdot N^{-2}$ up to logarithms, so $\zeta=0$, and $\|T_R\|_{2\to2}^2\approx m_R$: the operator is nearly of rank one and its top singular vector is far from the constant function. Any route through $\|T_E\|$ or $C_4$ bounds the worst pair of densities, not the pair $(\mathbf 1,\mathbf 1)$ that defines $J$. This is why Proposition 21.2 has $\zeta/2$ and $2\theta_0$ on the small side of $d$ with no hope of equality.

## 22. Attack 1: the heavy-cell tail and the tilted variance

The request was to control (83) or (74) quantitatively. I could not. This section proves exactly where the estimate that is missing lives, and shows that the three FPP-3d-a tools point the other way. Notation as in Track 223 §3 and §8: $\ell=\log(1/\delta)$, $\Pi^{(1)}$ the law of a slab pair given one success, $f$ the degree.

### Proposition 22.1 (single-slab form of the target) `[proved]`

For a law $D$, unit $s$ and block length $m$ put $\Psi_m(u)=-\ell^{-1}\log\Pi^{(1)}\{f(F)>\delta^u\}$ for $u\ge0$. Then
$$
 \frac Jp=\mathbb E_{\Pi^{(1)}}f(F)=\int_0^1\Pi^{(1)}\{f>x\}\,dx,\qquad
 \inf_{u\ge0}\{u+\Psi_m(u)\}-\frac{\log(C\ell)}{\ell}\ \le\ \frac{-\log(J/p)}{\ell}\ \le\ \inf_{u\ge0}\{u+\Psi_m(u)\},
$$
and consequently, by Corollary 11,
$$
 d(\kappa_+)=\liminf_{m\to\infty}\ \inf_{D\in\mathcal R}\ \inf_{u\ge0}\{u+\Psi_m(u)\}\qquad(s=1).
$$
So $\kappa_+<k$ if and only if for some $\gamma'>0$, all large $m$ and all $D$,
$$
 \Pi^{(1)}\{f>\delta^u\}\le\delta^{\,d(k)+\gamma'-u}\qquad(0\le u\le d(k)+\gamma').
 \tag{22.1}
$$

**Proof.** The $F$-marginal of $\Pi^{(1)}$ has density $f/p$, so $\mathbb E_{\Pi^{(1)}}f=\mathbb Ef^2/p$. The upper bound is $\mathbb E_{\Pi^{(1)}}f\ge\delta^u\Pi^{(1)}\{f>\delta^u\}$. For the lower bound split according to $f\in(\delta^{(j+1)/\ell},\delta^{j/\ell}]$, $j<3\ell$, where $\delta^{1/\ell}=e^{-1}$; the remainder is at most $\delta^3$, which is negligible against $J/p\ge p\ge m^{-C}\delta^2$. The identification of $d(\kappa_+)$ is the last display of Corollary 11. $\square$

**What Track 223 proves about $\Psi_m$.** Two things. Through $J\le\|T_E\|^2$ (Proposition 21.2), $\Psi_m(u)\ge2\theta_0-u-o_m(1)$: this is (22.1) with the uncomputed small number $2\theta_0$ in place of $d(k)+\gamma'$. And (85): $\Psi_m(u)\ge(A\log m-\log C_A)/\ell$ for $u\le1+\alpha_3$. Two things are wrong with (85) for the purpose of (22.1), and neither is a defect of Track 223, which never claims (22.1).

* *The rate.* $\ell\asymp m$, so the bound is $O(m^{-1}\log m)$ and tends to zero in the limit $m\to\infty$ that defines $d(\kappa_+)$. The requirement in (22.1) is a rate bounded below. This is the gap between a polynomial and an exponential bound in the block length.
* *The range.* (22.1) concerns thresholds $\delta^u$ with $u\le d+\gamma'<1$: degrees much larger than $\delta$. Theorem 30 is designed for the threshold $\delta^{1+\alpha_3}$, and for $u<1+\alpha_3$ it gives only what monotonicity gives.

### Proposition 22.2 (a floor at contact) `[proved]`

Let a block satisfy $v\le(t/s)^k$ with $1/5<k<1/3$, and put $d=d(k)<1$. Then $\beta\ge\delta^d$, and for every $u>d$ and all $m\ge m_0(u)$,
$$
 \Pi^{(1)}\{f>\delta^u\}\ \ge\ \tfrac12m^{-2C}\delta^{d}.
$$
In particular the probability bounded in (85) is at least $\tfrac12m^{-2C}\delta^d$ on such a block: at contact the truth lies between $e^{-d\ell}$ and $C_Am^{-A}$.

**Proof.** Write $x=t/s$ and $v=x^{k'}$ with $k'\ge k$. Then $\beta=x^{1-2k'}$ and $\delta^d=x^{(1+k')(1-2k)/(1+k)}$, and $(1-2k')(1+k)\le(1+k')(1-2k)$ is $k\le k'$. By (10), $J/p\ge m^{-2C}\beta$. Finally $J/p=\mathbb E_{\Pi^{(1)}}f\le\delta^u+\Pi^{(1)}\{f>\delta^u\}$ and $\delta^{u-d}\le\frac12m^{-2C}$ for large $m$. $\square$

### Proposition 22.3 (the amplification cannot contradict contact) `[proved for regular blocks]`

Run the proof of Theorem 31 with any threshold exponent $a>0$ in place of $\alpha_3$ and any tolerated fraction $\epsilon\in(0,1)$ of bad blocks. Its outputs are an exponent $1+\gamma<(1+a)(1-\epsilon)$ and a rate $\tau\le\epsilon\,\ell^{-1}\log(1/\pi_m)$, where $\pi_m=\Pi^{(1)}\{f>\delta^{1+a}\}$. Suppose every block satisfies $v_i\le(t_{i+1}/t_i)^k$ (for instance a law with $q(t)=t^k$ exactly). Then
$$
 \tau\le\epsilon\,d(k)+O(m^{-1}\log m)<d(k),
$$
and the resulting bound $\phi_l(1)\ge\min\{1+\gamma,\tau\}$ is at most $\epsilon d(k)$. With the choices of Track 223, $\epsilon<\alpha_3/4$ and $\tau<\theta_0\,d/32$.

**Proof.** The exception in Theorem 31 is bounded by the comparison cost times $2^N\pi_m^{\epsilon N}$, so the certified rate per unit of $L=N\ell$ is at most $\epsilon\log(1/\pi_m)/\ell$. Insert Proposition 22.2 with $u=1+a>d$. $\square$

For laws whose blocks are not regular the same holds with $\epsilon d$ replaced by $C\epsilon d$, by selecting the $\epsilon N$ cheapest bad blocks among those with $\log(1/\beta_i)\le(1+a/2)\ell_i$; I do not use that version. The meaning is this. Counting blocks whose degree exceeds one threshold above $\delta^{d}$ can never produce $\tau>d$, because at contact such blocks are **not** rarer than $\delta^d$. A contradiction with contact can only come from thresholds $u<d$, the range of (22.1), or from the two-copy statistic $J$ itself.

**A remark on the best possible rate of the present method** `[my reading of §§15–16, not audited as a statement]`. The exceptional probabilities in Theorem 27 are $O_A(n^{-A})$ by definition of "negligible". The only quantitative step, the bounded martingale difference inequality over residue classes of length $\asymp\sqrt n$, has rate $\exp(-c\varepsilon^2\sqrt n)$. If every other negligible error could be brought to that form, (85) would improve to $\exp(-c\sqrt m)$ and the amplified rate to $\tau\asymp\epsilon/\sqrt m$. This still tends to zero with the block length, and it is still on the wrong side of the floor.

### 22.4 The FPP-3d-a tools: each gives the opposite inequality `[conditional on the hypotheses of those manuscripts]`

I read the statement sections of *Scores*, *Translations* and *Encounters*. All three are conditional on continuum inputs and on exact scaling. Their results bear on the present problem as follows.

**Scores.** The linear score satisfies $\mathbb ED_fF(H)=\mathbb E[F(H)\mathsf B(f)]$ and $\mathbb E\,\mathsf B(f)^2=I\,\mathcal E(f,f)$, $\mathcal E(f,f)=\int|\hat f(p)|^2|p|^{2+2\alpha}dp$. By Cauchy–Schwarz,
$$
 \big(\mathbb ED_fF\big)^2\le I\,\mathcal E(f,f)\,{\rm Var}(F).
$$
This is a **lower** bound for variances. Applied to $F=\mu_H(R)$ and a bump $f_R$ of height $a(r)$ on $R$, for which $\mathcal E(f_R,f_R)\asymp1$ by scaling, and summed over cells, it gives $P_n\gtrsim r^{-2}\cdot(r^2)^2/I=r^2/I$ if the mean response of $\mu_H(R)$ to $f_R$ is of order $m_R$ `[heuristic for the response]`. That is weaker than $P_n\ge\sum_Rm_R^2$. The variance bound wanted in (74) is an **upper** bound, under the tilted laws. An upper bound of a variance by a Dirichlet form is a Poincaré inequality along $\mathcal H_\alpha$ for the law of $H_D$ and its tilts. No such inequality is among the results of these manuscripts, the Fisher information $I$ enters the other side, and by Remark 20.5 the constant would in any case have to be sharp. The Cramér–Rao relation $IV\ge1$, with equality only for Gaussian laws, is likewise a lower bound.

**Translations.** $\boldsymbol\mu_f\sim\boldsymbol\mu$ if and only if $f\in\mathcal H_\alpha$, with the total variation bound $\sqrt{I\mathcal E(f,f)}$. An additive bound is vacuous for the events of interest: $\{\mu_H(R)\ge r^u\}$ has probability at most $r^{2-u}$, so a shift is informative only if $\mathcal E(f,f)\lesssim r^{4-2u}$, a bump of height $r^{2-u}a(r)$, far below the natural height $a(r)$. A multiplicative version, a bound on the Rényi divergence of $\boldsymbol\mu_f$ from $\boldsymbol\mu$, is not in the manuscript. If it were available it would price the **creation** of a heavy cell: deepening $H$ at a fixed cell by a profile of relative strength $h$ on all scales between $r$ and $1$ has $\mathcal E\asymp h^2\log(1/r)$, so the cell becomes $u(h)$-heavy at probability cost $r^{C_ph^2}$. This bounds $\psi_l$ from **above**, hence $\phi_l(1)\le\inf_u\{u+\psi_l(u)\}$ from above. The target needs $\psi_l$ from below.

**Encounters.** $c\min(1,vB_N)\le D_N(v)/a_N^2\le C\min(1,vB_N)$ with $B_N=N/a_N^2$: under an Ornstein–Uhlenbeck perturbation of the microscopic noise the passage time decorrelates at $v\asymp1/B_N$. The quantity $B$ is the one whose ratio across scales is the collision probability, $P_n\asymp b(t)/b(1)$. The theorem holds for every admissible scale function and so cannot select an exponent. A partial perturbation does give a one-sided relation: in the prelimit, with $g(v)$ the probability that the winner's cell is unchanged after a $v$-perturbation of the noise of the fresh arm, $g$ is completely monotone in $v$ for fixed price (spectral decomposition of the semigroup) and $P_n=g(\infty)\le g(v)$. But complete monotonicity yields $g(2v)\ge g(v)^2$, again a lower bound, and an upper bound for $g$ at large $v$ needs a spectral gap or hypercontractivity for the slab resampling, which Track 225 Theorem 5(3) shows is not available from the white-noise representation.

**Multi-corner surgery.** Applying the surgery of §5 to the two-copy event directly (change the fresh arm $B'$ at a usable scale so that $Y(A,B')$ leaves the cell) gives one inequality of the form $\mu(B(z,w_j)\setminus R)\ge c\,\mu(R)$ per usable scale. That is the heavy-branch chain of Track 223 §§9–10, and its output is $\lambda$ and $\beta_0$. The quantitative statement that would suffice is (51): each child of a heavy cell carries at least $8.56\%$ of its parent at almost all levels under the terminal law. This is a statement about one scale of the fixed-point laws. It is not proved; Section 23 shows it is sharp.

**Summary of Attack 1.** The missing estimate is (22.1), equivalently (83): an exponential-rate bound for degrees (or cell masses) **heavier** than the collision scale. Track 223's bounds are polynomial in the block length and concern lighter thresholds. Scores, quasi-invariance and noise sensitivity each produce the reverse inequality. The only proved improvements here are the larger constant in Theorem 32 (Proposition 20.3) and the unconditional bound $2\theta_0$ (Proposition 21.2).

## 23. Attack 2: three obstructions, tested against Track 225's cascade

### Theorem 23.1 (block cascades: every conclusion holds, the collision dimension is arbitrary) `[exact computation]`

Fix a block length $m\ge1$, $c>0$ and $\lambda\in(0,1/4)$. Define a random probability measure $\mu$ on $[0,1)^2$ on the quadtree as follows. Independently for each node $v$ of depth $jm$, $j\ge0$, let $\xi_v=1$ with probability $2^{-cm}$ and $\xi_v=0$ otherwise. Each node $u$ in the block below $v$ (depths $jm$ to $(j+1)m-1$) splits its mass equally among its four children if $\xi_v=0$; if $\xi_v=1$ it gives $1-3\lambda$ to a child chosen uniformly and independently, and $\lambda$ to each of the other three. Put $D_\lambda(t)=-\log_2\big((1-3\lambda)^{1+t}+3\lambda^{1+t}\big)$, so $D_\lambda(1)=D(\lambda)$ in the notation of (51), and $h_\lambda=D_\lambda'(0)$ the entropy of $(1-3\lambda,\lambda,\lambda,\lambda)$ in bits. Then, at levels $l=Nm$:

1. *(Spectrum.)* $M_l(t)=\big((1-2^{-cm})\,4^{-mt}+2^{-m(c+D_\lambda(t))}\big)^N$ exactly, so $\big|\phi_l(t)-\min\{2t,\ c+D_\lambda(t)\}\big|\le1/m$ as soon as $cm\ge1$.
2. *(Area law.)* $\mathbb E\mu(R)=4^{-l}$ for every cell.
3. *(Planar splitting at every level, for every branch.)* Every child of every node carries at least the fraction $\lambda$ of its parent, so every cell has mass at most $(1-3\lambda)^l$. This is the conclusion of Theorem 14 (with $\lambda^{j}$ for the descendants $j$ levels below) with no exceptional levels, no exceptional prices and $\beta_0=-\log_2(1-3\lambda)$.
4. *(Shannon and local dimension.)* $\phi_l'(0)=2-2^{-cm}(2-h_\lambda)$, and at $\mu$-almost every point the dyadic local dimension equals this number, almost surely. These are (69), (70), (80) with $1+\alpha$ as close to $2$ as desired.
5. *(Tail and moments.)* For every $\gamma<1$, $\mathbb P(I_l<1+\gamma)\le2^{-l[c(1-\gamma)/2-1/m]}$. And $\phi_l(t)\ge2t-1/m$ for $0\le t\le t_c$, where $2t_c=c+D_\lambda(t_c)$ and $c/2\le t_c\le c/(2-h_\lambda)$. These are (88) and (89) with the best possible exponent $1+\gamma=2$.
6. *(Collision dimension.)* $\phi_l(1)=\min\{2,\ c+D(\lambda)\}+O(1/m)$.

Consequently, for each $k\in[1/4,1/3]$ and each $\lambda<u^*(k)$, the threshold in (51), every $0<c<d(k)-D(\lambda)$ and every large $m$ give a measure with all of 2–5 and $\phi_l(1)<d(k)$. **The threshold (51) is sharp**: a smallest child fraction $u>u^*(k)$ at almost all levels excludes contact (Theorem 15), and any $u<u^*(k)$ at all levels does not, whatever the values of $\alpha$, $\gamma$ and $\beta_0$.

**Proof.** (1) For a node $v$ of depth $jm$ the sum of the $(1+t)$-th powers of the relative masses of its $4^m$ descendants $m$ levels below is $4^{-mt}$ if $\xi_v=0$ and $((1-3\lambda)^{1+t}+3\lambda^{1+t})^m$ if $\xi_v=1$, whatever the favoured children. It is independent of $\mu(v)$, so $M_{(j+1)m}(t)=M_{jm}(t)\cdot\big((1-2^{-cm})4^{-mt}+2^{-cm}2^{-mD_\lambda(t)}\big)$. A sum of two positive terms lies between the larger and twice the larger. (2) Symmetry of the favoured child. (3) By construction. (4), (5) Under the ordinary law the blocks along the ancestry of the sampled cell are independent, a block is biased with probability $2^{-cm}$ (size-biasing does not change the type, because the relative masses in a block sum to one for both types), an unbiased block contributes $2m$ bits to $lI_l$ and a biased block a nonnegative amount with mean $mh_\lambda$. The strong law gives (4). For (5), $I_l<1+\gamma$ forces at least $(1-\gamma)N/2$ biased blocks, of probability at most $2^N2^{-cm(1-\gamma)N/2}$; the moment statement is item 1, and $0\le D_\lambda(t)\le h_\lambda t$ by concavity. (6) is item 1 at $t=1$. For the last assertion, $D$ is increasing on $[0,1/4]$ with $D(u^*(k))=d(k)$. $\square$

*Numerical instance (quarter).* $\lambda=0.08<0.0856$, $c=0.05$: $D(\lambda)=0.7447$, $\phi(1)=0.7947<4/5$, $h_\lambda=1.1754$, $\beta_0=0.396$, $t_c=0.058$. The spectrum equals $2t$ up to order $1.058$, stays above dimension one ($\phi(t)\ge t$) up to order $1.51$, and has $\phi(4/5)=0.689<4/5$ at order $9/5$, so (93) fails. The formula in item 1 and the area law were also checked by direct simulation of the construction (`check_part2.py`).

**What the theorem does and does not say.** It is a statement about arguments, not about FPP: the model has no arms and no variational structure, and I do not claim that such measures arise as winner laws. It shows that any derivation of $\phi(1)>d(k)$ which passes only through statements of the forms (69), (79), (80), (88), (89), the conclusion of Theorem 14, the area law and independence across blocks must use the **numerical values** of the constants, in one of exactly two ways: a splitting constant above $u^*(k)$ (item 3 against (51)), or a rate $\tau$ large enough that $\beta_0+\tau>d(k)$ (Proposition 20.4). A positive $\gamma$, even the maximal $\gamma=1$, does nothing by itself; what matters is the range $t_*$, and in the model $t_*\approx c/2$ is the exponential rate of the heavy phase.

### Theorem 23.2 (Track 225's sparse cascade drives every constant of the chain to zero) `[proved, extending Track 225 Theorem 4(2)]`

Let $H,H',G,G'$ be independent copies of the 4-ary sparse Bernoulli cascade (4.1) of Track 225 with roughness $\alpha\in(0,1)$ and density $p\le p_0(\alpha)$, and let $K=\lfloor\frac12\log_2\frac1{6p}\rfloor$, $c_\flat=e^{-1/5}/80$ (the constant called $c_*$ there) and $c_4=e^{-1/4}/2304$. Let $\mu_H$ be the conditional law of the minimizer of $H+G$ given $H$. At levels $l=MK$:

1. *(Spectrum; Track 225 (4.3).)* $\phi_l(1)\le\log_2(1/c_\flat)/K\le6.62/K$. Hence any pair $(\gamma,t_*)$ for which (89) holds in this model has $(1+\gamma)t_*\le6.62/K$, and any pair $(u_0,\tau)$ with $\mathbb P(I_l<u_0)\le C2^{-\tau l}$ has $\min\{u_0,\tau\}\le6.62/K$.
2. *(Four corners.)* The probability that the four minimizers of $H+G$, $H+G'$, $H'+G$, $H'+G'$ lie in one level-$l$ cell is at least $(c_44^{-K})^M=r^{\,2+\log_2(1/c_4)/K}$, $r=2^{-l}$. Hence any $\zeta$ with $C_4\le Cr^{2+\zeta}$ has $\zeta\le11.54/K$.
3. *(Splitting.)* With probability at least $c_\flat^M/2$ some level-$l$ cell has $\mu_H$-mass at least $c_\flat^M/2$. Hence any $\beta_0$ as in (94) has $\beta_0\le6.62/K$, and any $\lambda$ for which the conclusion of Theorem 14 holds (with some $\epsilon<1$, and $B_0K$, $K'K$ larger than $\ln(1/c_\flat)$ for the mass cutoff $e^{-B_0n}$ and the exceptional probability $Ce^{-K'n}$) has $\lambda\le\ln(1/c_\flat)/(3(1-\epsilon)K)$.

All three bounds are $O(1/\log(1/p))$. At $\alpha=2/5$ and $p=p_0$ they read $\phi(1)\le0.201$, $\zeta\le0.35$, $\lambda\le0.052$ (for $\epsilon=1/10$), the last already below the threshold $0.0856$ of (51).

**Proof.** (1) is (4.3) of Track 225, with $\phi_l(t_*)\le\phi_l(1)$ and $M_l(1)\le2^{-u_0l}+\mathbb P(I_l<u_0)$.

(2) Repeat the block construction of Track 225 with four fields. Let $\mathcal F_1$ be the event on levels $1,\dots,K+m_0$ that (a) no edge of any of the four fields fires on levels $1,\dots,K-1$; (b) on level $K$ exactly two edges fire, one of $H$ and one of $H'$, at the same cell $Q_*$; (c) outside the subtree of $Q_*$, no leaf has two fired edges, counted over the four fields, on levels $K+1,\dots,K+m_0$. There are at most $\frac43 4^K$ edges in (a) and $4^Kp\le1/6$, so (a) has probability at least $(1-p)^{2/(9p)}\ge e^{-1/4}$. (b) has probability $4^Kp^2(1-p)^{4\cdot4^K-2}\ge\frac1{576}4^{-K}\cdot\frac12$, using $4^Kp\ge1/24$ and $(1-p)^{2/(3p)}\ge1/2$. For (c), two firings on one edge cost at most $6p^2$ for each of at most $\frac434^{K+m_0}$ edges, and an ancestor–descendant pair of firings costs at most $16p^2$ for each of at most $\frac43m_04^{K+m_0}$ pairs of edges; the total is at most $4m_04^{m_0}p\le1/2$ for $p\le p_0(\alpha)$. The three parts concern different levels, so $\mathbb P(\mathcal F_1)\ge c_44^{-K}$. On $\mathcal F_1$, for each of the four sums every leaf of $Q_*$ has value at most $-2^{-\alpha K}$, and every other leaf has value above $-2^{-\alpha K}$ by (4.4) of Track 225, exactly as in its proof, since it has no fired edge up to level $K$, at most one on levels $K+1,\dots,K+m_0$, and the deterministic tail below. So all four minimizers lie in $Q_*$. The event inspects no edge strictly inside the subtree of $Q_*$, so the construction iterates independently inside $Q_*$.

(3) Let $\mathcal E_i^{(2)}$ be the block events of Track 225 with the field $G'$ omitted; they are implied by the original ones, so $\mathbb P(\bigcap_{i\le M}\mathcal E_i^{(2)})\ge c_\flat^M$. On this event the minimizer of $H+G$ lies in the nested cell $Q_*^{(M)}$, which is a function of $H$ on the $H$-measurable part $\mathcal E^H$ of the event. Hence $\mathbb E[\mathbf 1_{\mathcal E^H}\mu_H(Q_*^{(M)})]\ge c_\flat^M$, and a variable in $[0,1]$ with mean at least $x$ exceeds $x/2$ with probability at least $x/2$. If all cells have mass at most $C2^{-\beta_0l}$ outside probability $o(c_\flat^M)$, then $c_\flat^M/2\le C2^{-\beta_0MK}$. If the conclusion of Theorem 14 holds, a price outside its exceptional set carries the heavy cell, whose mass is then at most $(1-3\lambda)^{(1-\epsilon)MK}$; let $M\to\infty$. $\square$

**Reading.** The sparse cascade has exact planar branching, deterministic Hölder regularity of order $\alpha$, positive association, independence across scales and across quadrants, the exact area law, and a monotone white-noise representation (Track 225 Theorem 4(2)(i)–(iii)). What it lacks, uniformly in $p$, is the one quantitative input on which the surgery of Track 223 rests: a lower bound, independent of scale, for the probability that the price in a given cell is lowered by a fixed fraction of the natural height. In the cascade that probability is $p$. In Track 223 it is $p_{\min}(\tau)$ from *Pairs* and the kernel bound of *Braids*, positive and uncomputed. Theorem 23.2 shows that $\zeta$, $\lambda$, $\beta_0$ and the product $(1+\gamma)t_*$ cannot be bounded below by the structural properties; they are functions of that probability. Track 225's bound exceeds $4/5$ only for $p\ge9\times10^{-7}$, outside the range $p\le p_0$ of its theorem, so within that range the cascade never reaches $4/5$, nor $1/2$. (One remark for the record: with the formula as printed in Track 225, $m_0(2/5)=\lceil15.23\rceil=16$ and $p_0=2^{-70}$; the text quotes $15$, which also satisfies its inequality (4.4). The difference is immaterial, and I used $16$.)

### 23.3 Answer to the question: why a single-slab or non-quantitative argument stops short

Three independent reasons, each proved above.

* **O1, the range, not the exponent (Theorem 23.1).** With every qualitative conclusion in force and the optimal exponent $1+\gamma=2$ in (89), the spectrum can leave the line of slope $2$ at an order $1+t_c$ arbitrarily close to $1$ and reach $\phi(1)<d(k)$. A proof must control an exponential **rate** for the heavy phase. In tail terms (93) at the quarter reads $\psi_l(u)\ge\frac45(1-u)-o(1)$ for $u\le1$: every population of cells heavier than $2^{-l}$ must be at least that rare.
* **O2, the constants are not structural (Theorem 23.2).** In a family with all the structural properties, every constant produced by the surgery tends to zero. An explicit bound, even $1/3-\varepsilon$ with a stated $\varepsilon$, requires a number for the scale-invariant lowering probability and for the constants $C$ of (35), (37), none of which exists at present.
* **O3, the threshold is on the wrong side (Propositions 22.1–22.3).** A single-slab one-copy statistic at a threshold lighter than $\delta^{d}$ has a floor $\delta^d$ at contact, so counting such blocks gives a rate at most $\epsilon d<d$. The single-slab **two-copy** statistic $J/p$ is a complete invariant (Corollary 11), but its comparison constants force $m\to\infty$, where the polynomial bounds of the present method carry no rate.

Corollary 11 means that "single-slab" is not in itself an obstruction: the exponent is determined by one slab pair. The obstruction is to arguments that see the slab through a one-copy threshold count, or through operator norms (Remark 21.3), or through unquantified constants.

## 24. Attack 3: the Gaussian benchmark. An exact three-point identity, a comparison theorem, and its limit

Track 224 reduces the benchmark $D_2^{\rm ann}(B_{2/5},2)>4/5$ to the cone ratio $R(2\pi/3)=\theta(2\pi/3)/\theta(\pi)>7/5$, and shows in its §4.1 that Slepian comparisons inside the plane (a Lamperti shift, a rotation by $60^\circ$) leave no room. One comparison was not tried there: the **same** fractional field in twice the dimension, where two copies of the plane can meet at the origin only. This section proves that this comparison is valid, by an identity I have not seen elsewhere (I did not search the literature), classifies all comparisons of this kind, and then tests numerically how strong it is. The answer is that it is weaker than Nelson's bound. The benchmark stays open; the comparison route is now closed.

Notation: $B^{(n)}_\alpha$ is the Lévy fractional Brownian field on $\mathbb R^n$, centered Gaussian with $B(0)=0$ and covariance $C(x,y)=\frac12(|x|^{2\alpha}+|y|^{2\alpha}-|x-y|^{2\alpha})$. The pair $(U,V)$ is the $\rho=1/2$ pair of Track 224 Theorem 1: two copies of $B^{(d)}_\alpha$ with ${\rm Cov}(U(x),V(y))=\frac12C(x,y)$.

### Lemma 24.1 (three-point identity) `[proved]`

Let $0<\alpha<1$ and let $0,x,y$ be points of a real Hilbert space, $a=|x|^2$, $b=|y|^2$, $c=|x-y|^2$. Then
$$
 a^\alpha+b^\alpha+c^\alpha-2\Big(\frac{a+b+c}{2}\Big)^{\alpha}
 =\frac{\alpha}{\Gamma(1-\alpha)}\int_0^\infty\det\Gamma_\lambda(0,x,y)\,\frac{d\lambda}{\lambda^{1+\alpha}},
$$
where $\Gamma_\lambda(0,x,y)$ is the $3\times3$ Gram matrix of the Gaussian kernel $e^{-\lambda|p-q|^2/2}$ on the three points. In particular the left side is nonnegative, and it vanishes only when two of the three points coincide.

**Proof.** For $s\ge0$, $s^\alpha=\frac{\alpha}{\Gamma(1-\alpha)}\int_0^\infty(1-e^{-\lambda s})\lambda^{-1-\alpha}d\lambda$. The matrix has unit diagonal and off-diagonal entries $e^{-\lambda a/2}$, $e^{-\lambda b/2}$, $e^{-\lambda c/2}$, so
$$
 \det\Gamma_\lambda=1+2e^{-\lambda(a+b+c)/2}-e^{-\lambda a}-e^{-\lambda b}-e^{-\lambda c}
 =\sum_{s\in\{a,b,c\}}(1-e^{-\lambda s})-2\big(1-e^{-\lambda(a+b+c)/2}\big).
$$
Integrate term by term; the integral converges because $\det\Gamma_\lambda=\frac{\lambda^2}{4}\big(2(ab+bc+ca)-a^2-b^2-c^2\big)+O(\lambda^3)$ at zero (the bracket is sixteen times the squared area of the triangle) and $\det\Gamma_\lambda\le1$. The Gaussian kernel is positive definite, strictly so on distinct points. $\square$

For $\alpha\le1/2$ there is a second proof which I used as a cross-check: on the slice $a+b+c=2$ of the convex cone of squared side lengths the left side is concave, so its minimum is attained at degenerate triangles with side lengths $(s,t,s+t)$, where it reduces to $s^{2\alpha}+t^{2\alpha}\ge(s+t)^{2\alpha}$. The determinant proof needs no restriction on $\alpha$.

### Theorem 24.2 (comparison with one field on two transversal planes) `[proved]`

Let $0<\alpha<1$, $d\ge1$, $B=B^{(2d)}_\alpha$ on $\mathbb R^d\oplus\mathbb R^d$, and
$$
 \iota_1(x)=(x,0),\qquad\iota_2(y)=\big(\tfrac12y,\tfrac{\sqrt3}{2}y\big),\qquad E_j=\iota_j(\mathbb R^d).
$$
Then $\widetilde U=B\circ\iota_1$ and $\widetilde V=B\circ\iota_2$ are copies of $B^{(d)}_\alpha$, and
$$
 {\rm Cov}\big(\widetilde U(x),\widetilde V(y)\big)-\tfrac12C(x,y)
 =\tfrac14\Big[|x|^{2\alpha}+|y|^{2\alpha}+|x-y|^{2\alpha}-2\big(|x|^2-x\cdot y+|y|^2\big)^{\alpha}\Big]\ \ge0,
$$
with equality exactly when $x=0$, $y=0$ or $x=y$. Consequently, for every set $\mathcal T'\subset\mathbb R^d$ and every real $\eta$,
$$
 \mathbb P\big(U>\eta,\ V>\eta\ \text{on }\mathcal T'\big)\ \le\ \mathbb P\big(B>\eta\ \text{on }\iota_1(\mathcal T')\cup\iota_2(\mathcal T')\big).
$$
In the normalisation of Track 224 Theorem 1(3), as I read it (positivity of the Lamperti field on $[0,T]\times S^{d-1}$ is positivity of $B_\alpha$ on $\{1\le|x|\le e^T\}$; I did not open Track 211 (2.4)–(2.5)),
$$
 \theta(2\pi/3)\ \ge\ \theta^{\rm emb}(d,\alpha):=\liminf_{T\to\infty}-\frac1T\log\mathbb P\big(B^{(2d)}_\alpha>0\ \text{on }(E_1\cup E_2)\cap\{1\le|z|\le e^T\}\big)\ \ge\ \theta(\pi)=d .
$$
The same holds for $k$ copies with pairwise correlation $1/2$, with the planes $n_j\otimes\mathbb R^d\subset\mathbb R^{k+1}\otimes\mathbb R^d$, $n_j=(e_0+e_j)/\sqrt2$.

**Proof.** The maps $\iota_j$ are linear isometries, which gives the marginals. $|\iota_1(x)-\iota_2(y)|^2=|x-\frac12y|^2+\frac34|y|^2=|x|^2-x\cdot y+|y|^2=(a+b+c)/2$ in the notation of Lemma 24.1, which gives the display and its sign. The two Gaussian families indexed by two copies of $\mathcal T'$ have equal variances, equal covariances within each copy, and ordered covariances across the copies. Slepian's inequality applies on finite subsets, and continuity of the fields passes to $\mathcal T'$. The lower bound $\theta^{\rm emb}\ge d$ is monotonicity in the set. $\square$

The two planes $E_1,E_2$ meet only at the origin and make the angle $60^\circ$ in every direction. The rotation of Track 224 §4.1 maps the plane onto itself; this embedding does not, and that is the room that was missing there.

### Proposition 24.3 (there is no other comparison of this kind) `[proved]`

Let $\mathcal H$ be a real Hilbert space with its Lévy fractional field $B_{\mathcal H}$, and let $\iota_1,\iota_2:\mathbb R^d\to\mathcal H$ be maps such that each $B_{\mathcal H}\circ\iota_j$ has the law of $B^{(d)}_\alpha$. Then $\iota_1,\iota_2$ are linear isometries,
$$
 {\rm Cov}\big(B_{\mathcal H}(\iota_1x),B_{\mathcal H}(\iota_2y)\big)=\tfrac12\Big(|x|^{2\alpha}+|y|^{2\alpha}-\big(|x|^2+|y|^2-2\,x\cdot My\big)^{\alpha}\Big),\qquad M=\iota_1^*\iota_2,\ \ \|M\|\le1,
$$
and this dominates $\frac12C(x,y)$ on the diagonal $x=y$ if and only if $x\cdot Mx\ge\frac12|x|^2$ for all $x$.

**Proof.** Equality of the laws gives $|\iota_j(x)|=|x|$ and $|\iota_j(x)-\iota_j(y)|=|x-y|$. An isometry into a strictly convex space preserves midpoints, hence is affine, and it fixes the origin. On the diagonal the inequality is $(2|x|^2-2x\cdot Mx)^\alpha\le|x|^{2\alpha}$. $\square$

So the comparisons with one fractional field are parametrised by the contractions $M$ of $\mathbb R^d$ with $M+M^{\top}\ge I$. Theorem 24.2 is $M=\frac12I$, the member with no rotational part; $M=I$ is the trivial comparison with identical copies. Replacing an isometry by a map that preserves norms and shrinks distances makes each marginal more correlated and, by Slepian again, only weakens the bound.

### 24.4 Why the comparison loses in the rough limit `[covariances proved; exponents heuristic]`

As $\alpha\downarrow0$, for distinct nonzero points, $\frac12C(x,y)\to\frac14$ while the embedded cross-covariance tends to $\frac12$ for **all** pairs. The true pair has correlation $\frac12$ only between the two copies at the same point; the embedded pair spreads it over all pairs. In the rough limit the embedded problem is one field of independent values on twice as many sites, whose exponent is $\theta(\pi)$, ratio $1$, against the Nelson-sharp ratio $4/3$ of the true pair. So $\theta^{\rm emb}/\theta(\pi)\to1$ as $\alpha\downarrow0$, and the question is only how far above $1$ it is at $\alpha=2/5$.

### 24.5 Numerical test at $d=2$, $\alpha=2/5$ `[numerical]`

*Setup* (`embed_slepian.py`). Grid $\{e^{jh}(\cos\vartheta,\sin\vartheta)\}$, $0\le jh\le T_{\max}$, with $n_\vartheta$ equally spaced angles; exact Cholesky sampling. Three positivity events on the grid up to radius $e^T$: (a) one copy of $B^{(2)}_{2/5}$; (b) the true pair $H+G$, $H+G'$ with $H,G,G'$ independent copies; (c) one copy of $B^{(4)}_{2/5}$ on the two embedded grids. The exponent estimate is the slope of $-\log(\text{survival frequency})$ in $T$ over a window; errors are statistical, for nested events. Coarse grid: $h=1/8$, $n_\vartheta=24$, $T_{\max}=2.5$, $4\times10^6$ samples. Fine grid: $h=1/16$, $n_\vartheta=36$, $T_{\max}=2$, $10^6$ samples. Before sampling the script confirms the domination on the grid: the minimum of (embedded cross-covariance) $-\frac12$(covariance) over all pairs of grid points is $-4\times10^{-16}$, zero up to rounding, consistent with equality at coincident points and strict inequality elsewhere in Theorem 24.2.

| Grid | Window in $T$ | (a) one copy | (b) true pair | (c) embedded | (b)/(a) | (c)/(a) |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: |
| coarse | $[0.5,1.5]$ | $1.583(10)$ | $2.317(53)$ | $1.732(22)$ | $1.46$ | $1.09$ |
| coarse | $[1.0,2.0]$ | $1.445(15)$ | $2.036(84)$ | $1.596(32)$ | $1.41$ | $1.10$ |
| coarse | $[1.0,2.5]$ | $1.430(15)$ | $1.894(87)$ | $1.560(33)$ | $1.32$ | $1.09$ |
| coarse | $[1.5,2.5]$ | $1.395(20)$ | $1.780(123)$ | $1.548(46)$ | $1.28$ | $1.11$ |
| fine | $[0.5,1.5]$ | $1.683(28)$ | $2.519(164)$ | $1.870(62)$ | $1.50$ | $1.11$ |
| fine | $[1.0,2.0]$ | $1.598(41)$ | too few survivors ($15$) | $1.854(100)$ | n/a | $1.16$ |

*Limits of these data.* The exact one-copy exponent is $2$; the grids give $1.4$ to $1.7$, because a finite grid misses narrow negative excursions and the horizon is short. Only ratios on the same grid mean anything, and their systematic error is not controlled. The ratio (b)/(a) has statistical error $0.04$ to $0.10$ and drifts downward on the later coarse windows; it is compatible with the $1.46$–$1.475$ of Track 224 but is not an independent measurement of it. The ratio (c)/(a) has statistical error $0.02$ to $0.07$ and is stable.

*Verdict.* On both grids and all windows the embedded exponent is $1.09$ to $1.16$ times the one-copy exponent. The benchmark needs $7/5$; Nelson's inequality already gives $4/3$. **Theorem 24.2 is correct and too weak**: the comparison bound is below Nelson's, as §24.4 predicts in the rough limit and as the data show at $\alpha=2/5$. With Proposition 24.3 and Track 224 §4.1, comparison with a single fractional field is exhausted, in the plane and in any ambient dimension.

**What this leaves for Lemmas A$^\star$ and C$^\star$.** Nothing is proved about either. The identity of Lemma 24.1 does isolate the object a proof must use: the true pair differs from the embedded one by the cross-covariance deficit $\frac14\Delta_\alpha(x,y)$, $\Delta_\alpha$ the right side of the identity, a nonnegative kernel that vanishes exactly at coincident points. Nelson's inequality uses the value of the correlation on the diagonal only; the comparison theorem discards the deficit entirely; the benchmark is a statement about how much the off-diagonal deficit costs. The two routes named at the end of Track 224 §5 (an angular spectral comparison, a decoupling theorem with the mean mode removed) remain the only candidates I know, and I made no progress on them.

## 25. Executive Summary

### 25.1 Part I: the audit

All 33 numbered results of Track 223 were re-derived against the foundation manuscripts. Verdicts: `PASS` 21, `PASS-WITH-MINOR-FIXES` 11, `SPLIT` 1, `GAP-FOUND` 0.

* The main chain to (89) holds. The four links the author flagged each survive: the price lists (a pointwise union bound over an exterior-measurable list), the other winner in (65) (exact transport of regularity under a measure-preserving involution), the pin crossings in (78) (the pins lie outside the resampled interval), and the random set of centers in (87) (a deterministic bound on one part, the restriction dropped on the other).
* The heavy-branch chain (Theorems 12–17) holds. Theorem 17's inequality (55)–(56) was re-derived and checked numerically.
* The eleven sets of fixes are insertions or clarifications; one corrects a range ($[1/4,1]\to[1/8,1]$ in (11)). None changes a statement's content. Fix texts are verbatim in §19.
* The `SPLIT` is Corollary 33: the mathematics passes, the heading should change, because (93) asks for more than the target.
* The audit was one reader's line-by-line re-derivation with the upstream manuscripts taken as given. It is not a formal verification.

### 25.2 Part II: what was established

| # | Statement | Status |
| :-: | :-- | :-- |
| 20.1–20.2 | Spectrum calculus and a dictionary turning every result and criterion of Track 223 into a statement about $\phi_l$ or the tail rate $\psi_l$ | proved |
| 20.3 | Theorem 32 is concavity of $\phi_l$; (90)–(92) hold with any $\lambda_0<t_*(1+\gamma-d)/(1-t_*)$ | proved |
| 20.4 | $d_l\ge\max\{2\theta_0,\min\{\beta_0+\tau,1+\gamma\}\}$ is all that Track 223's facts imply; the target is equivalent to (83) | proved |
| 20.5 | Corollary 23's criterion is a curvature bound $-\phi''\le2/5$; at contact the mean curvature exceeds $2/5+2\alpha$; in the lognormal family the criterion holds only for collision dimension at least $8/5$ | proved; calibration heuristic |
| 21.2 | $\liminf\phi_l(1)\ge2\theta_0$ for every law; $\theta_0\le d(\kappa_+)/2$, $\zeta\le2d(\kappa_+)$ | proved |
| 22.1 | The target is equivalent to an exponential bound (22.1) for the degree of one successful slab at thresholds $\delta^u$, $u<d$ | proved |
| 22.2–22.3 | At contact a threshold count above $\delta^d$ has floor $\delta^d$; the amplification of Theorem 31 yields a rate at most $\epsilon d<d$ | proved (22.3 for regular blocks) |
| 22.4 | Scores, quasi-invariance and noise sensitivity give inequalities in the direction opposite to the one needed | conditional on those manuscripts; partly heuristic |
| 23.1 | Block cascades satisfy every qualitative conclusion with optimal exponent and have arbitrary collision dimension; the splitting threshold (51) is sharp | exact computation, simulated |
| 23.2 | In Track 225's sparse cascade $\zeta$, $\lambda$, $\beta_0$ and $(1+\gamma)t_*$ are all $O(1/\log(1/p))$ | proved |
| 24.1–24.3 | Three-point identity; the $\rho=1/2$ pair is dominated by one fractional field on two transversal planes; classification of such comparisons | proved |
| 24.5 | The resulting bound is about $1.1$ times the one-copy exponent, below Nelson's $4/3$ | numerical, two grids |

### 25.3 Answers to the three questions of the brief

1. **Quantitative control of (83) or (74).** Not achieved. The exact missing estimate is (22.1), equivalently (83): an exponential bound for degrees heavier than the collision scale. Track 223's estimates are polynomial in the block length and concern lighter thresholds (Propositions 22.1–22.3). The Fisher information, quasi-invariance and noise-sensitivity tools bound the relevant quantities from the wrong side (§22.4). The criterion (74) asks for more than the target and is probably false for the true laws (Remark 20.5); its usable form is $g<2(D_1-4/5)$ and needs a numerical lower bound on the information dimension.
2. **A sharp obstruction.** Three, in §23.3: the range of orders rather than the exponent (an explicit family with $1+\gamma=2$ in (89), planar splitting at every level, and $\phi(1)<4/5$, with (93) failing at order $9/5$); the constants are not structural (they vanish along Track 225's cascade); a one-copy threshold count has a floor at contact. An explicit bound such as $1/3-\varepsilon$ fails for the second reason alone.
3. **The Gaussian benchmark.** Not proved. A new comparison theorem with an exact identity behind it is proved and shown numerically to be weaker than Nelson's bound, which closes comparison with a single fractional field. Lemmas A$^\star$ and C$^\star$ are untouched.

### 25.4 What is not established

$\kappa_+<1/4$; $\kappa_+<2/7$; any explicit bound below $1/3$; any of the sufficient criteria (30), (38), (54), (58), (73), (83), (92), (93); the benchmark $R(2\pi/3)>7/5$. The obstruction theorems concern arguments of stated types and say nothing against the truth of $\kappa_+<1/4$. Theorem 23.1 is not a claim that block cascades occur as winner laws.

### 25.5 Where I would look next

* The decisive range is $u<d$ in (22.1): slabs whose degree is far above $\delta$. A two-copy form of the reflection argument of §§14–16, run under $\Pi^{(2)}$, is the natural candidate, because Corollary 11 makes $J/p$ a complete invariant; the one-copy threshold count cannot reach it (Proposition 22.3). I have not checked that the reflection survives the second conditioning.
* The sharp single-scale target is (51): smallest child fraction above $0.0856$ under the terminal law. It can be measured cheaply in the Gaussian benchmark and in the decaying cascades of Track 225 §4.3 before anyone tries to prove it; I did not run that experiment.
* For the benchmark, drop comparison arguments.

### 25.6 Checks run (all single-core, `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`)

Scripts and logs are in `round20/track253/checks/`.

| Script | What it checks | Result |
| :-- | :-- | :-- |
| `check_thm17.py` | $d(k)$ values; thresholds (51); (55)–(56); $T=6\det{\rm Cov}$ | all pass: $u^*=0.0855947,\,0.0720579,\,0.0548277$; $\max[T-\frac3{16}D]=-6.7\times10^{-10}$ over $2\times10^6$ samples; chord gap at least $0.0148$ on the range used |
| `check_part2.py` (log `check_part2.log`) | Lemma 24.1 by quadrature; the inequality on $6\times10^5$ triples for $\alpha$ up to $0.99$; Theorem 23.1(1),(2) by simulating the construction; all numbers quoted in §§20–23 | identity to relative error $10^{-5}$; minimum slack positive for every $\alpha$ tested; moments $0.127205\pm0.000156$ against $0.127041$ exact and $0.003443\pm0.000033$ against $0.003416$ exact; area-law z-scores of rms $1.07$ (largest $4.2$ among $4096$ cells); no violation of the contact-floor algebra in $2\times10^5$ trials |
| `embed_slepian.py` (logs `embed_slepian_a04.log`, `embed_slepian_a04_fine.log`) | §24.5 | table in §24.5; sampling time $546$ s and $761$ s |

In the second row the simulated moments are $1.05$ standard errors ($t=0.3$) and $0.8$ standard errors ($t=1$) above the exact values; I regard both as agreement.

### 25.7 Hygiene

Nothing was written inside `scratch/FPP-3d/` or the persistent `FPP-3d` workspace; both were only read. The only files written are this report and the scripts and logs listed in §25.6. The report contains none of the forbidden tokens.
