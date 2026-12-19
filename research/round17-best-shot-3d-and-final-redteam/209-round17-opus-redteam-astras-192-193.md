# Track 209: Cross-Family Forensic Referee Audit of the Round 17 Free-Rein Astra Monographs (Track 192 and Track 193)

## Executive Summary

**Final counts over all 50 numbered results.**

| | `PASS` | `PASS-WITH-MINOR-FIXES` | `SPLIT` | `GAP-FOUND` |
|---|---|---|---|---|
| Track 192 (30 results) | 30 | 0 | 0 | 0 |
| Track 193 (20 results) | 20 | 0 | 0 | 0 |
| **Total** | **50** | **0** | **0** | **0** |

**Headline findings.**

1. **No mathematical error or proof gap was found in either monograph.** The steps singled out for attack all hold: the two-boundary argument of Track 192 Theorem 13, the compact-set representation in Theorem 16, the relative comparison in Track 193 Lemma 16, and the total variation Lipschitz bound in Theorem 20, which is valid in 2+1D.
2. **One citation is wrong.** Track 193 §14.1 cites Track 156 §§1.2–1.4 for the central reflection and the sign conventions. They are in §1.1. No proof depends on this (Note 193-3).
3. **Six further precision notes** concern wording or scope (Notes 192-1 to 192-3, 193-1, 193-2, 193-4). The most useful is Note 193-2: the reflection hypothesis needed for semisimplicity in Theorem 12 appears only in the paragraph before the theorem.
4. **Track 193 Theorem 20 does not discharge Track 203's `(M-Loc)`.** It supplies a linear $C^0$ estimate of the right type, but for unconditioned laws, one input face and bounded tests. B.3.5 lists what is missing.
5. **The 1+1D results of Track 193 are conditional on a Brownian stationary profile.** They do not settle the version with no Brownian input, which Track 198 also reports as open.
6. **No 3D exponent question is decided.** Both texts say so.

**How to read 50 out of 50.** The verdicts are relative to upstream manuscripts, and C.3 records which of these were opened. *Pulses* and *Rays* were not opened, and the three candidate sources for the Brownian input were located but not audited.

**Method.** Both monographs were read line by line. The displays that carry the arguments were re-derived by hand. Cited companion statements were opened at source where a hotspot depends on them. Exponent identities were also checked in exact rational arithmetic. `PASS` means: the argument is complete **relative to the declared upstream manuscripts**. Those manuscripts are themselves unrefereed, and nothing here is a formal verification.

---

# Part A — Track 192: *The full space-time spectrum of three-dimensional first-passage percolation* (30 results)

Notation: $q(h)$ is the standard deviation at duration $h$, $w=\sqrt{hq}$, $b=h/q^2$, $\ell=1+n$ at $h=2^{-n}$, and $0<\sigma\le\rho<1/3$ are the uniform powers in (1).

## A.1 Hotspot 1 — Theorem 13, Lemmas 14–15 and §15.1

### A.1.1 Does the telescoping keep $(\omega,\omega')$ independent of $(a_I,b_I)$?

**Yes.** Write $Q=\prod_I Q_I$ with $Q_I$ a projection acting on layer $I$ alone, tensored with the identity on the other layers. The $Q_J$ commute because they act on different tensor factors, so
$$1-Q=\sum_I (1-Q_I)R_I,\qquad R_I=\prod_{J<I}Q_J .$$
* $R_I$ involves only thresholds $(a_J,b_J)$ with $J<I$, and these are independent of $(a_I,b_I)$ by construction.
* $R_I$ acts only on the time exterior of $I$. Hence $R_IG_{h,I}(\omega,\cdot)=\mathbb E[G_{h,I}(\omega',\cdot)\mid\text{observed exterior data of }\omega]$, where $\omega,\omega'$ are conditionally independent given that data. This is exactly (40).
* $F_{h,I}$ and $G_{h,I}$ are built in Lemma 15 from the exterior and the fixed $\epsilon$, with no reference to any threshold.

So the pair, and therefore both lists of balls, are measurable with respect to data independent of $(a_I,b_I)$. Sharing one boundary across layers would break this step. §19 says so, correctly.

### A.1.2 Does (40) vanish when *either* list is good?

**Yes, for both cases.** The geometry was checked on each side.

| Set | $f_I$ | $g_I$ | Consequence |
|---|---|---|---|
| $F$-balls | $\le3\epsilon<4\epsilon\le a_I$ | free | only $b_I$ can cut an $F$-group |
| $G$-balls | free | $\le3\epsilon<4\epsilon\le b_I$ | only $a_I$ can cut a $G$-group |
| $F$-group outside $C_I$ (good list) | $<a_I$ | $>b_I\ge4\epsilon$ on its closure | at distance at least $\epsilon$ from **every** $G$-ball, since $g_I$ is 1-Lipschitz, and at positive distance from $\overline{C_I}$ |

Suppose the $F$ list is good. Let $\mathcal O$ be the data of the outside groups. The inside groups are contained in $C_I$. Since $\mathcal O$ is independent of the **joint** data in $C_I$ and the whole $G$ list, averaging over $\mathcal O$ turns $F_{h,I}$ into $\bar F=P_{C_I}F_{h,I}$ without changing $\langle F_{h,I},G_{h,I}\rangle_I$. Therefore $\langle F_{h,I},(1-P_{C_I})G_{h,I}\rangle_I=\langle\bar F,G_{h,I}\rangle_I-\langle P_{C_I}F_{h,I},G_{h,I}\rangle_I=0$.

If instead the $G$ list is good, the same computation with $f_I>a_I$ on outside $G$-groups and self-adjointness of $P_{C_I}$ gives zero. No claim is made about the spatial support of a conditional expectation near a boundary, which is the usual place for such an argument to fail.

The $F$-bad event is a function of (pair, $b_I$) and the $G$-bad event is a function of (pair, $a_I$). They are conditionally independent, so the product of the two probabilities is legitimate.

### A.1.3 Cluster diameters and the algebra in (41)

* A cluster is a chain of at most $\ell^C$ balls of radius $\ell^Cw(h)$ with gaps at most $2d_h$. Its diameter is at most $\ell^{C_1}w(h)$. No factor $1/h$ enters, because the number of balls per layer is polylogarithmic.
* Each bad probability is at most $\ell^{C}\cdot\ell^{C_1}w(h)/(2\epsilon)$.
* The sum over $h^{-1}$ layers is $h^{-1}\ell^{C_3}w(h)^2=\ell^{C_3}q(h)$, using $w^2=hq$ exactly. The replacement error is $h^{-1}h^{P/2}=h^{P/2-1}$, which tends to zero at $P=10$.
* A single random boundary would give $h^{-1}w(h)=\sqrt{q(h)/h}\to\infty$. The second independent boundary is what makes the proof work.

### A.1.4 Order of quantifiers

The order is: tests and $K_F,K_G$; then $\epsilon$; then $P$; then the motion exponent $C_0(P)$; then $A>A(\epsilon,C_0)$; then $J>J(A)$; then every remaining $\ell^C$; then $h\downarrow0$. The one point that could be circular is whether $C_0$ depends on the number $\ell^{O(AJ)}$ of point costs. It does not: that number is $h^{-o(1)}$, so one extra power of $h$ in the failure bound absorbs it, as Lemma 14 states.

### A.1.5 Passage to all of $L^2$

$Q$ depends on the pair of tests. The closing paragraph handles this correctly. For $P_WG=0$ one has $QG=0$ for **every** choice of cuts, because the range of $Q$ lies in $L^2(\mathcal A_W)$. The approximation error is then uniform in $Q$ by contraction.

### A.1.6 §15.1 direct packing

* The bend, regularity and discount estimates are applied at the single scale $s=h\ell^a$. There is no iteration in the resolution, so Track 177's recursion (13) is not used.
* The base is $C\ell^{2C}\ell^Bq(h)/q(s)\le C\ell^{2C+B-a\sigma}$, which is below $1/2$ for $a$ large. The motion exponent $M$, hence the number of colours, is chosen before $a$. That is legitimate because the motion bound holds at all lengths at once.
* Choosing $k$ of at least $k+1$ surviving squares while leaving out a colour-minimiser puts all $k$ values in $[v,v+b_0]$. The events "these $k$ values are strictly below the complement" are disjoint over $k$-subsets, so there is **no entropy factor** for the choice of subset.
* With $k=\lceil C_P\ell\rceil$ the bound is $2^{-k}\ell^{C}\le h^P$. Refining to side $w(h)$ costs $(w(s)/w(h))^2\le C\ell^{a(1+\rho)}$.

The section's own caveat is also right: this shortcut leaves a logarithm of the mesh, so it cannot replace Track 177 in (21), (22), (59), (60) or (65).

**Verdict on Hotspot 1: no gap found.**

## A.2 Hotspot 2 — Theorem 16 and Lemma 17

* **Joint resolution.** Finite unions of bounded relatively open rational boxes are closed under intersection and countable in number. Their projections commute by (36). Upward closure, closure under intersection, and interior exhaustion each hold simultaneously off one spectral null event.
* **Reconstruction of $\Gamma$.** If $\Gamma\subset U$ then compactness gives finitely many selected closures whose intersection lies in $U$. The intersection of the corresponding opens is selected and is contained in $U$, so $U$ is selected. The empty set corresponds to $P_\varnothing$, so $\Gamma\ne\varnothing$ almost surely for centred vectors, which Theorem 23 needs.
* **Measurability of the exterior-dependent balls.** The spectral event is "$\Gamma$ over $I$ fits in *some* admissible rational list", which is a fixed countable union. The approximating vector is split as $\sum_B\mathbf 1_{\{\text{choice}=B\}}F^{\rm app}$. Each summand is measurable in the exterior and the data in $I\times B$ for a **fixed** $B$, so it lies in the range of that event. The sum converges and the range is closed. No random projection is ever applied.
* **Dimension.** Failure mass is $O(h^P)$ per layer, summable over layers and levels. Lists of $\ell^C$ balls at radius $\ell^Cw(2^{-n})$ for all large $n$, uniformly over layers, give upper box dimension zero for all fibres simultaneously.
* **Lemma 17.** Containment in $\bigcup_jU_j$ over $I$ is exactly the space of exterior data tensored with $k$ independent factors, because a continuous path in the union stays in one component. Deleting closed dyadic time sets region by region gives a product of projections by (36), so squared norms factor and the time projections are independent on product vectors. These vectors are total, which is all that a null-event transfer requires.

**Verdict on Hotspot 2: no gap found.**

## A.3 Hotspot 3 — the remaining theorems

### A.3.1 Lemmas 3–4 and Theorem 5 (no exceptional slope or offset)

* **(7).** Both vectors have the same occupation norm, since the permutation preserves the event $O_I$. Cauchy–Schwarz on components containing $I$ gives $2\|P_IF\|_2\|F-F^I\|_2$. Keeping $\|P_IF\|_2$ is essential: summing uses $\left(b^{-1}\right)^{1/2}\left(\delta^cq^2/r\right)^{1/2}=\delta^{c/2}/b(r)$.
* **(8).** The two comparisons are $B(x,x)-B(p,y)+A(x,y)-A(x,p)$ and $B(y,y)-B(x,p')+A(x,y)-A(p',y)$. In each, the short kinetic term gives displacement $O(\delta^{1/2})$ and is then discarded with the favourable sign.
* **Short-piece loss.** Averaging over the $1/\delta$ phases gives $\delta\,\mathbb EK_{\delta r}(S)\le\delta C/b(\delta r)\le C\delta^{2\sigma}/b(r)$.
* **(15).** The transfer bound is used once for one event, so testing a window of size $R$ costs no factor of $R$. This is why the exceptional mass in (18) is independent of $R$ and of the $L^1$ tolerance.
* **(18)–(20).** For $R\ge2$ and $\delta<1/4$ an integer $k$ with $2R|k|\le2\delta+1$ is zero. Telescoping uses at most $R/\delta$ steps, each of error below $a_0\delta/(10R)$.
* **Contradiction.** The order $m\to a_0\to\delta\to R\to\text{tolerance}\to r$ is consistent. The final bound is $C_{v,a_0,C_*}R^{-2\sigma\eta}$ against marked mass at least $m/2$.
* **§3.4.** Only $l\mapsto\|F_l-F\|_2$ must be continuous. This removes the exceptional offsets for every fixed $v\ne0$.

### A.3.2 Theorem 7, Lemma 8, Theorem 9

* **(22).** The map from (exterior, hidden arrays, observed noise) to the approximant does not depend on the window parameters. Only the product law of hidden arrays moves. Since $\sum_e\|P_e\widetilde Y\|_2^2\le\|\widetilde Y\|_\infty^2\le\ell^{2C'}q(r)^2$, the total variation derivative of that law bounds the $\ell^1$ norm of the weights, uniformly in the number of sublayers.
* Independent arrays on separated components are needed because the exterior list can spread over a large region. Translation invariance then makes the derivative cost independent of component location.
* Telescoping at $L=2^j$ with step $L^{-2}$ gives $Cq^2(L^{2m-P}+L^{-1})$, which is summable for $P>2(k+d)+2$. Moving the supremum inside the sum over $e$ costs one derivative per parameter.
* **(27)–(28).** The polynomial norm inequality gives $p^*\le C(\bar p/t+t^kQ)$. Optimising yields $\lambda=k/(k+1)$. Hölder then requires $1/\lambda<1+\eta$, and interpolation between the first and $(1+\eta)$ moments of $V$ gives the gain $H^{-c}$.
* **Prescribed site.** Averaging over the position of the site inside the window converts a sum over relative cells into $\mathbb P\le C(h/b(h))H^{-c}=Cq(h)^2H^{-c}$.
* **(24), second moment.** $C q(r)^2\left(\dfrac{hHb(r)}{r\,b(h)}\right)^2=CH^2q(h)^4/q(r)^2$, using $h/b(h)=q(h)^2$. Verified.

### A.3.3 Theorem 10, Corollaries 11–12

* The kernel $s^{-p}/(q_D^2q_E^2)=s^{-p-2}b_Db_E$ is integrable for $p<d_*$.
* For $K_-$, $m(n)=\min(n,\lfloor2n/5+\sqrt n\rfloor)$ was checked by exact integer arithmetic for $n\le2\cdot10^5$: it starts at $0$ and every increment is $0$ or $1$.
* Cover cost $2^{m(n)}q(2^{-n-1})^2\lesssim2^{2n/5+\sqrt n-2\sigma n}\to0$ when $\sigma>1/5$. Energy under $q\ge h^{1/5}$ is $\sum_n(1+n)^B2^{-\sqrt n}<\infty$.

### A.3.4 Theorem 18 and Corollary 19

* A cell of $T=\bigcap_{j\ge2}S_j$ that is crowded for $T$ is crowded for $S_2$ and occupied for $S_3,\dots,S_k$. Independence gives $Ch^{-1}q^{2(k-1)}(R^{1-2\sigma}/L)^\eta$. With $h/b(h)=q^2$ the common factor is $q^{2k}/h$, as in (44).
* Attainment uses $k$ independent copies placed in disjoint balls **of one field**. The product has variance one and, by Lemma 17, its time projections are independent. Positivity is asserted for some observation, not for the axial cost itself. The text says this explicitly.

### A.3.5 Theorems 20–22

* **(53).** For $m=2$, $\|u\|^2\in L^{j'}$ by Sobolev embedding and $|z/w-v|^{-pj}$ is uniformly integrable for $pj<2$. For $m=1$ the supremum bound suffices.
* **(54).** Pair mass $b^2$ times $w^{-p}$ times $\sum_I\|u_I\|_{H^1}^2\le C/b$ gives $b\,w^{-p}$.
* The selection $X(t)$ is translation-equivariant and the time measure depends only on the time tree, so the transport step is exact.
* **(56).** $b/w=\sqrt h/q^{5/2}$ and $b\,w^{-4/5}=h^{3/5}q^{-12/5}$. Both were verified symbolically. The signs change exactly at $1/5$ and $1/4$.
* **Theorem 22.** A constant translation of one layer gives (60) with the full factor $q^2$, since $\|O_IF\|_2\le Cq$. The order $L_0\to\delta\to R\to h$ is consistent, and $p<m$ gives the contradiction $R^m\lesssim L_0R^p$.

### A.3.6 Theorem 23 (Gaussian spectral samples)

* **(63).** The four centring durations satisfy $(H\delta+z-s)+(s+(1+H)\delta-z)-2H\delta=\delta$, so linear terms cancel. All durations are at least $\delta$ once $H>C_0+3$. The kinetic lower bound $c_H\varepsilon^2/\delta$ beats every other term as $\delta\downarrow0$. The mesh is fixed before $N\to\infty$, so no estimate down to lattice scale is claimed.
* **§13.2.** On a containment event, requiring a hit of region $W_j$ is the difference of two commuting projections and equals centring of the $W_j$ factor. The countable union over partitions and rational boxes is exhaustive because fibres have dimension zero.
* **§13.3.** $\|\mathbf 1_{\mathcal G}F_N\|_2^2\ge2\langle F_N,H_N\rangle-\|H_N\|_2^2$ holds for every $H_N$ in the range. A liminf bound on all open sets, for probability measures on a Polish hyperspace, is sufficient for weak convergence. No separate tightness is needed.

### A.3.7 Theorems 24–25 (area quantile)

* **(69).** The exponent is $1-2\sigma+2\nu-p(1+\sigma)/2$, equal to $-3\sigma$ at $p=2,\nu=0$. So admissible $p<2$ and $\nu>0$ exist.
* The failure budget is five terms of $\delta/5$, and the retained mass is $4c-c-c=2c$.
* **(66).** $w^2/b=q^3$.
* **(70)–(71).** $a(k)=6k/(1+k)$, $a(1/5)=1$, $a(1/4)=6/5$. The laws attaining $q\ge h^{\kappa_-}$ and $q\le h^{\kappa_+}$ at **every** dyadic length give (73), which is what makes the equality cases in (71) correct.

### A.3.8 Theorem 26 and Corollary 27

$CG_A$ is a function of the layers $N(A)$, and $F_B$ has mean zero in each layer of $B$. The pairing therefore vanishes unless $B\subset N(A)$. Applying $C^*$ gives $A\subset N(B)$. Thus $|B|\le L|A|$ and $|A|\le L|B|$. The two retained windows $[c/b_D,C_0/b_D]$ and $[c/b_E,C_0/b_E]$ then pair to zero under (75). The argument is airtight and uses only contraction for the discarded parts. Corollary 27 correctly takes comparators from the class on the opposite side of $c$ from the anchor.

### A.3.9 Theorem 28, Lemma 29, Theorem 30

* **(83).** The scaling factors are $a^{-2+2/4}=a^{-3/2}$ and $b^{-2+3/2}=b^{-1/2}$, with $1/4+3/4=1$.
* **(84).** $b_nb_j\,w_n^{-3/2}w_j^{-1/2}=\dfrac{b_n}{w_n}\dfrac{b_j}{w_j}\left(\dfrac{w_j}{w_n}\right)^{1/2}$. In case (ii) the last factor sums over $j-n$, and super-polynomial logarithmic decay of $m_\tau$ sums over $n$.
* **Lemma 29.** The translation-covariant $w$-separated list avoids the invalid claim that fixed-grid occupancy is preserved by a shift. The order $\xi\to L\to A\to R$ is consistent.
* **(88)–(89).** $w^2/b^2=q^5/h$. The accounting ball is centred at (first centre) minus $z$ and has radius at most $4Rw$. Squares in it are pairwise within $10Rw$, so all are crowded. The set of admissible centres has area at most $CL_0|B'|$ by Fubini. Independence of the two samples gives marked mass at most $CL_0\,(w^2/b^2)\cdot b\,\mathbb E\#\{\text{crowded}\}$, which vanishes as $R\to\infty$.

## A.4 Track 192 verdict table

| # | Result | Lines | Verdict | Principal check |
|---|---|---|---|---|
| 1 | Thm 1, critical nonintersection (4) | 64–91 | **PASS** | Product cover gives finite expected length. A product of null sets is purely 1-unrectifiable. The converse is the energy form of Marstrand's theorem. |
| 2 | Cor 2, strict upper test (5) | 93–105 | **PASS** | The finite-cover argument gives $q(2^{-n})\le2^{-n/4}$ at every $n$ in one law. |
| 3 | Lem 3, moving an occupied interval (6)–(8) | 114–149 | **PASS** | The restricted factor $\|P_IF\|_2$ is retained. Both path comparisons have the right sign. |
| 4 | Lem 4, local counting (9) | 151–168 | **PASS** | $k\mathbf 1_{k>L}\le k^{1+\eta}L^{-\eta}$ with the $(1+\eta)$ moment of *Spectrum*. |
| 5 | Thm 5, two fixed clocks (10)–(20) | 173–269 | **PASS** | See A.3.1. The exceptional mass is independent of $R$. |
| 6 | Lem 6, localisation at a cut (21) | 276–296 | **PASS** | Constants depend on the tail parameter, not the mesh, through Track 177 (10). |
| 7 | Thm 7, common majorant (22)–(23) | 298–336 | **PASS** | See A.3.2. Uniform in the partition. |
| 8 | Lem 8, retained masses (24)–(28) | 343–397 | **PASS** | $h/b(h)=q(h)^2$ converts averaged to prescribed-site bounds. |
| 9 | Thm 9, capacity bound (29) | 399–413 | **PASS** | Second moment from (24), and the converse by union bound with (21). |
| 10 | Thm 10, simultaneous scales (30)–(32) | 418–446 | **PASS** | Energies at a countable sequence $p_j\uparrow d_*$ give attainment. |
| 11 | Cor 11, test (33)–(34) | 448–466 | **PASS** | Forward bound is uniform over pairs. Monotone partition limit. |
| 12 | Cor 12, fixed targets $K_\pm$ (35) | 468–486 | **PASS** | Digit increments checked exactly. |
| 13 | Thm 13, $P_UP_V=P_{U\cap V}$ (36)–(41) | 495–575 | **PASS** | See A.1. |
| 14 | Lem 14, local costs with a buffer | 506–516 | **PASS** | Quantifier order $\epsilon,P,C_0,A,J,h$. |
| 15 | Lem 15, one short layer (37)–(38), with §15.1 | 518–538, 1071–1086 | **PASS** | The direct packing proof uses a single scale. |
| 16 | Thm 16, random compact set (42)–(43) | 580–610 | **PASS** | See A.2. |
| 17 | Lem 17, separation at a multiple time | 612–620 | **PASS** | Exact tensor structure and totality of products. |
| 18 | Thm 18, multiplicity and $d_k$ (44) | 630–662 | **PASS** | See A.3.4. |
| 19 | Cor 19, $\kappa_+<1/(2k)$ test (45) | 664–678 | **PASS** | Valid for each integer $k\ge2$. |
| 20 | Thm 20, dimension of $\pi Y$ (46)–(54) | 691–766 | **PASS** | $\sum b\,w^{-p}$ converges for $p<d_{\rm sp}$. |
| 21 | Thm 21, parallel-line tests (56) | 785–817 | **PASS** | Exact algebra at $1/5$ and $1/4$. |
| 22 | Thm 22, covering criterion (57)–(61a) | 830–885 | **PASS** | Independent second proof of the critical case. |
| 23 | Thm 23, Gaussian samples (62)–(64) | 894–948 | **PASS** | See A.3.6. |
| 24 | Thm 24, covering at fixed scale (65)–(69) | 955–1007 | **PASS** | Exponent $-3\sigma$ at $p=2$. |
| 25 | Thm 25, area quantile (70)–(73) | 1010–1066 | **PASS** | Quantiles sandwiched by widths $\epsilon/2,2\epsilon$. |
| 26 | Thm 26, coupling obstruction (74)–(77) | 1108–1136 | **PASS** | See A.3.8. |
| 27 | Cor 27, local sufficient condition | 1138–1152 | **PASS** | Uses Track 177 Lemma 7.3 as stated there. |
| 28 | Thm 28, spatial returns (78)–(84) | 1166–1242 | **PASS** | $L^4$–$L^{4/3}$ convolution and deterministic $z$ by Fubini. |
| 29 | Lem 29, crowded squares (85)–(86) | 1249–1269 | **PASS** | Covariant lists. |
| 30 | Thm 30, one-fifth contact (87)–(89) | 1272–1303 | **PASS** | Dilation estimate charges every mark. |

### Precision notes on Track 192 (no repair required)

* **Note 192-1 (Theorem 22, (58)–(61a)).** The volume bound is available only along the sequence in (58). Finiteness of $M$ still follows because the dyadic counts $\sum_I\mathbf 1_{A_I}(z)$ increase under refinement, so a bound along one subsequence bounds the limit. A half sentence would help.
* **Note 192-2 (§14, first paragraph).** Lemma 6 is stated for slabs in $[a,1-a]$, while Theorem 24 uses (21) and (59) up to the ends. The extension is proved there, inside the proof of Theorem 24. Stating it as a remark after Lemma 6 would make later citation safer.
* **Note 192-3 (scope).** Theorems 5, 7, 18, 24 and 30 depend on Track 177 §5, and Theorem 7 also on duration smoothing (Track 176 Theorem 15 or Track 177 Theorem 8.1). By §15.1, Theorems 13, 16 and 23 do not.

**Part A tally: 30 PASS, 0 PASS-WITH-MINOR-FIXES, 0 SPLIT, 0 GAP-FOUND.**

---

# Part B — Track 193: *Sharp one-dimensional prediction and tests for the 3D fluctuation exponents* (20 results)

Notation as in Part A, with $b_h=h/q(h)^2$. In §§1–3 and 7–8 the transverse dimension is one, and $W=t^{2/3}$. The word "input" below means a hypothesis that Track 193 declares.

## B.1 Hotspot 1 — §§1–3, 7–8 (1+1D)

### B.1.1 Theorem 1 and Corollary 2

* **Independence.** $F$ reads only the chord-subtracted bridge on $[-r,r]$, which is independent of the exterior increments and of the chord slope. With a resampled bridge $B'$, $G(-T_t^\top(-B'))$ is independent of the centred test, so only the difference contributes.
* **Where the factor $r$ comes from.** A backward value changes only if a maximiser for $B$ or $B'$ lies in $[-r,r]$. The maximiser at $x$ has the law $x+Z_t$, and $\int|\psi(y)|\,\mathbb P(y+x_j+Z_t\in[-r,r])\,dy\le2r\|\psi\|_\infty$ **whatever the law of $Z_t$**. No density at a prescribed site is used, and the bound is uniform in $t$. Hölder gives $\sqrt r\cdot r^{1-1/p}=r^{3/2-1/p}$, as in (1).
* **Formula (3).** This is the Gaussian covariance interpolation $\mathbb E[f(b)g(b)]-\mathbb E f\,\mathbb E g=\int_0^1\mathbb E\,\nabla f(b_\rho)\cdot C\nabla g(b)\,d\rho$. The supremum is differentiated only along the finitely many regression directions. There it is Lipschitz, and its derivative is evaluation at the maximiser by the two one-sided inequalities. The regression vector times the covariance matrix gives $C(v_i,\cdot)$ exactly. Both the height $\sqrt r$ and the hit probability $r$ appear once, so the total is $r^{3/2}$.
* **Corollary 2.** A bounded orbit $b^{3n/2}K_b^nPF$ with all eigenvalue moduli at least $b^{-3/2}$ forces $PF$ into ordinary eigenspaces of modulus exactly $b^{-3/2}$. This is a closed linear condition. It passes to bounded Borel quotient tests because $K_b$ maps bounded sequences of tests to relatively compact families and bounded pointwise limits fix the limit. The supremum over tests is then taken inside one envelope, by Track 159 (29).

### B.1.2 Theorem 3 (the reversal identity (R))

* **Two representations of the connector.** At low frequency the proof uses $L=j(a-g)+\{Y(a)-Y(a-g)\}$. At high frequency it uses $L=\{X(a)-X(a-g)\}+j(a)$. Each is used only where it works. In the first, only $Y$ increments occur between the two missing cells, so $\phi(Z)$ factors **exactly** by the Brownian marginal of $Y$. In the second, the outer half gap gives an independent Gaussian of variance $\sigma^2g/2$ and the bound $\exp(-\sigma^2gu^2/4)$.
* **Scales.** $h^{2/3}\ll h^{13/20}\ll h^{19/30}\ll h^{3/5}$. A term using all $k$ cells costs $(\Lambda\sqrt{l/g})^k=(\Lambda h^{1/60})^k$, which is $O(h^N)$ for $k$ large.
* **Adaptive induction.** For a fixed schedule the localized law factors exactly. A new block has at most $2(N+1)$ possible continuations, and the reference weights of the decisions sum to one. This gives $e\mapsto2(N+1)\delta+(1+2(N+1)\delta)e$. Over at most $N$ blocks the error is $O(N^2\delta)$, up to a factor $e^{O(N^2\delta)}$, and $\delta=O(h^\infty)$ beats any polynomial $N$. No union over schedules is taken, and that union would have been the fatal step.
* **Barrier loss.** Three ordered Brownian paths started at gaps of order $\eta$ survive one unit of distance with probability $O(\eta^3)$ per side, so $O(\eta^6)$ in all. With Hölder exponent $9/10$ and $\eta=\sqrt g\,\Lambda^2$ the loss is $(M/g)\,\eta^{1+54/10}$, with exponent $-\tfrac35+\tfrac3{10}\cdot\tfrac{64}{10}=\tfrac{33}{25}>1$. Verified in exact arithmetic. The Cameron–Martin energy is $\Lambda^{2D\delta}$ with $2D\delta<1$, so its exponential is $h^{-o(1)}$. $D$ is chosen before $\delta$ and does not depend on it.
* **Switching.** The proxy is at least $8\eta$ when it first reaches the threshold $10\eta$, stays in $[6\eta,12\eta]$ over the skipped cell, and differs from the true margin by at most $\eta$. The opposite margin exceeds $10\eta$ because the barriers are $40\eta$ apart. So the adaptive indicator equals the full test on the good event.
* **Telescoping.** I checked both ends by transposition. The pair $(B,T_hB)$ gives $I(s)$, and $(-T_h^\top(-B),B)$ gives $I(s+h)$. The error is $T/h$ terms of size $o(h)$.
* **Joint law.** The right derivative in $a_0$ at zero is $\mathbb P\{X(x_i)-X(0)<a_i\ \forall i,\ Y(y_j)-X(0)\ge-b_j\ \forall j\}$. This keeps the **relative level** of the two profiles, which (3) needs.

### B.1.3 Theorem 4 and Corollary 5

* **Tangent at a maximum.** With $D=(B-A)/(\sqrt2\sigma)$ and $E=(B+A)/(\sqrt2\sigma)$, the tangent of $B$ at the maximiser of $B-A$ is $\tfrac{\sigma}{\sqrt2}(W_0-R_0)$. The identity $(\partial_u+\partial_v)k_t(u,v)=2d_t(u+v)$ and the radial entrance density $2vd_t(v)$ were re-derived. $L^1$ convergence of the density ratio follows from nonnegativity and unit mass.
* **Absolute continuity of $A_j=T_1g_j$.** The text avoids the trap that restricting the start domain may destroy absolute continuity of the output. It freezes the drift at the boundary values, which has finite Cameron–Martin energy, and uses eventual agreement on compacts. Only **marginal** absolute continuity of each $A_j$ is used in (12). The substitution $q=(U_j+y)/r$ is made for one $j$ at a time, so no joint statement is needed.
* **Normalisation.** $\int_{-1}^1C(0,q)\,dq=\sigma^2/2$, hence $a(L_*)=1$.
* **Nonvanishing.** The two winners at $x_1\ne x_2$ have laws that are nontrivial translates of one probability law. These cannot coincide, so some $\psi$ separates them.
* **$K_bL_*\in\mathcal X_{s,m}$.** At the dyadic radius $J$ the output oscillation is $O(J)$, and an exit needs a negative excursion of order $J^2$. The atom cost $J^{s+1-3m/2}$ is summable since $m>2s>3$.
* **Corollary 5.** $L_*(S_W\,\cdot)=-\tfrac12W^{1/2}W^{-2}\partial_x^2+\dots$ reproduces $W^{-3/2}$ and the constant $-\tfrac12$ in (15).

### B.1.4 Theorem 11 (bulk to cut)

* **No derivative of a rare-event indicator.** The exterior event is measurable outside the thin mesh interval. On it, $J(Z)$ is differentiated over the **whole** scalar product space, and the coupling error is estimated afterwards. The event is never differentiated.
* **Powers.** $dy=dv/W$ and the derivative contributes $\sqrt W$. So the physical derivative equals $W^{-1/2}Q_F$ and the cost is $W^{1/2}$, giving $W^{1/2-\lambda+C\eta_0}$ in (37). The constant $C$ is independent of $\eta_0$, as (35) requires.
* **Recursion.** Let $S_W=\sup_hW^\rho|g_W(h)|/N(h)^M$. For $N(h)\le K$, $S_W\le C+b^\rho\,\mathbb E[N(h')^M\mathbf 1_{\rm failure}]\,S_{W/b}$, and the coefficient is at most $C_{b,K,M}\delta^{c/2}<1/2$ by Cauchy–Schwarz. For $N(h)>K$ the coefficient is at most $b^\rho2^{-M}<1/2$. The order $b\to M\to K\to\eta_0\to W$ is consistent. The failure event uses only the first slab, so conditioning on it leaves the second slab fresh.
* **The gain past one.** $Q_{L_*}=0$ because $\sum_ic_ix_i=0$. So the curvature mode can be subtracted from $F$ without changing $Q_F$. The remaining bulk rate is $3/2+\epsilon$, and $\rho$ may exceed $1$.

### B.1.5 Theorem 12

* **$PM_t=P$ at $d=z$.** Track 162 Theorem 1 needs $d<z$ strictly. Here the missing factor is supplied by $\|K_B(F-\mu F)\|_1\to0$, which gives $o(B^{-3/2})$ in the time-averaged pairing. That is exactly enough to exclude a nonzero component at the boundary modulus.
* **(41)–(42).** $\mathrm{Cov}(Y_b,Y)=b^{-1/2}$, so $\mathbb E[H_j(Y_b)\mid Y]=b^{-j/2}H_j(Y)$. At $j=3$ the eigenvalue collides with that of $\Phi$. Parity removes the possible Jordan block.
* **Nonzero responses.** The tilt shifts $Y$ by $\sqrt2\,vB^{-1/2}/\sigma$, since $Y=(h(1)-h(-1))/(\sigma\sqrt2)$. The first surviving Taylor term has order $B^{-j/2}$, which contradicts the assumed faster decay.
* **Consistency.** For affine-invariant $F$ the bridge is independent of $Y$, so $\mu(FH_j(Y))=0$ for $j\ge1$. Formula (39) then reduces to (10).

**Verdict on Hotspot 1: no gap found.**

## B.2 Hotspot 2 — §§4–6 and §14.3

### B.2.1 Theorem 6 and Corollary 7

* $\tfrac12\mathbb E(Z-Z^{(i)})^2=\mathbb E(Z^{(i)}-Z)_+^2$ by conditional exchangeability. A positive increase requires the **old** minimiser to touch the cut in slab $i$. The old path does not depend on the offset $u$, so the integral over $u$ gives length $w(h)\Lambda^C$. Summing gives $h^{-1}q^2w$, with exponent $(5\kappa-1)/2$.
* If one charged the new path as well, the offset integral would involve a path that moves with $u$. The text warns about this explicitly.
* The null set of offsets is removed for the **full-field** statement by translation covariance. Prescribed grid spacings use one common random translation, not independent ones. Both exchanges are sound.
* In Corollary 7, nested swaps commute because both are permutations of independent cells on one common refinement.

### B.2.2 Theorem 8

* **§5.2, upper bound without a logarithm.** The conditional copy depends on the offset, so Hölder alone would lose a power. The change of variables $u_j=w(h)P_pj-f(t_i)+w(h)v$, taken relative to the label $j$ of the old path, makes the copied layer have the original law for **deterministic** $(j,v,f)$. The marked-layer lemma of *Spectrum* allows arbitrary dependence among labels within one layer and controls the coefficient at the selected label. The integral is $w(h)^p\int dv$ with all moments available, so no logarithm appears.
* **§5.3, the mark.** For the label chosen from the exterior, the exterior prefix plus suffix cost at most $m_i+2C_0q$. On $E_{ij}$ a confined crossing costs at most $-(2C_0+1)q$, so $Z\le m_i-q$. The event is the confined test above *Delta* (`test`), which I opened: it uses actions in a fixed ball only and has probability bounded below. Same-colour indicators depend on separated balls, so their centred versions are orthogonal. The sum over layers is $cq^2/h=c/b_h$, which is (23).
* **§5.4, the moment.** $\mathbb EN^{1+\epsilon}\le Ch^a\sum_l(h/l)^{a\epsilon}\,b_l^\epsilon b_h^{-1-\epsilon}=Cn_0^{1+\epsilon}\sum_lH_l^{-\epsilon}$. Hölder then gives $\mathbb P(N\ge1)\ge c(\sum_lH_l^{-\epsilon})^{-1/\epsilon}$, and $n_0$ cancels. The spatial marks may be arbitrary, because (20) bounds the density of $f(s)-f(t)$ everywhere.
* A tensor component with one counted mark is orthogonal to the observed space, because that factor is centred and independent of the exterior data of its own layer.

### B.2.3 Theorem 9, Corollary 10 and (65)

All four implications in (27) were checked.

| Case | Input | Estimate | Outcome |
|---|---|---|---|
| $\kappa_->1/5$ | $q\le Ch^{1/5+\delta}$ | $\omega_-/b_h\le L^dh^{2\delta}$ and $w/b_h=q^{5/2}h^{-1/2}\le Ch^{5\delta/2}$ | $V(0)=0$ |
| $\kappa_-\le1/5$ | one law with $q\ge h^{1/5}$ at every dyadic scale | $(b_l/\omega_-)^\epsilon\le L^{-d\epsilon}$, summable since $d\epsilon>1$ | $V(0)>0$ |
| $\kappa_+<1/4$ | $q\ge ch^{1/4-\delta}$ | $b_l/\omega_+\le CL\,l^{2\delta}$, summable | $V(0)>0$ |
| $\kappa_+\ge1/4$ | one law with $q\le h^{1/4}$ at every dyadic scale | $\omega_+/b_h\le1/L$ and $w/b_h\le h^{1/8}$ | $V(0)=0$ |

* (29): $V(0)>0$ exactly when $a$ is below $\liminf\log b_h/\log h$, up to the endpoint. The extremal laws give (28), and (30)–(31) follow from $H_h=h^{a-1+2k}$ with $r=h^{a/2}$.
* (65): positive averaged variance gives a deterministic nonremovable realisation by disintegration. For removability, the §5.2 bound uses only the uniform offset and the modulus, so it applies to **each** deterministic path. Translation covariance then removes the offset.

**Verdict on Hotspot 2: no gap found.**

## B.3 Hotspot 3 — §§9–13

### B.3.1 Theorem 13 and Lemma 14

* **$1\Rightarrow2$.** In (43) there is no spatial integral, so recovering a marked mass from a derivative **gains** $W^{-\alpha}$. The recursion runs over all bounded marks at once. A mark propagated through the first slab is again an admissible mark.
* **$3\Rightarrow1$.** The price derivative of the normalized prediction (47) equals the mass divided by $r^\alpha B_W$, with $B_W\ge c_FW^{-d}$. An $o(r^{\alpha+d})$ mass at each exposed site therefore makes the limit row constant in that price. Deleting sites by sending prices to infinity leaves one site, so $L_{2^\xi}v$ is constant. This contradicts invertibility and Track 159 (33).
* **Lemma 14, $s$ independent of $m$.** This was the hard point. On the stratum where the envelope is of size $2^j$, the undifferentiated mass is $O(2^{-N'j})$ for every $N'$. Finite differences at spacing $2^{-(N+1)j}$ therefore give decay $2^{-Nj}$ without raising the exponent of $R$, which stays at that of the order $k+1$ variation bound. The exponent of $R$ does not see $N$, hence does not see $m$. This permits $s$ first and then $m\gamma>s$, the order needed for $\mathcal X_{s,m}$.

### B.3.2 Theorem 15

* A nonnegative function bounded by one, with bounded second derivative, has $|p'|\le C\sqrt p$. So a shift of size $1/W$ costs $p+W^{-2}$, which is (51). Taking $W\asymp\pi^h(B)^{-1/2}$ gives exponent $1-(d+\alpha)/2-\delta$, and (48) follows for $p<2/(\alpha+d)$. This is nontrivial exactly when $d<z=2-\alpha$.
* At the benchmark the endpoints are $36/25$ and $36/29$. Verified.
* (49) is a recursion for the **derivative**, with the extra factor $b^\alpha$ accounted for in $b^{\rho+\alpha}2^{-M}<1/2$.

### B.3.3 Lemma 16, attacked directly

Let $\mu'_j$ be the changed law of block $j$ and $\nu_j$ its one-block competitor. Write $\mu'_j=c_j+r_j$ with $c_j=\mu'_j\wedge\nu_j$ and $r_j\ge0$ of mass at most $C_ku^c$. Then, **exactly**,
$$\bigotimes_{j\le k}\mu'_j=\sum_{i=1}^k r_1\otimes\cdots\otimes r_{i-1}\otimes c_i\otimes\mu'_{i+1}\otimes\cdots\otimes\mu'_k\;+\;\bigotimes_{j\le k}r_j .$$

1. **Positivity.** Every term is a positive measure, so $r_j\le\mu'_j$ and $c_i\le\nu_i$ may be inserted factor by factor. Restoring the earlier factors to full mass is legitimate.
2. **Duration.** The changed product has total duration $t+v$. The $i$th dominating product replaces only block $i$, of length $(t+v)/k$, by one of length $(t+v)/k-v$. Its total duration is exactly $t$. Replacing several blocks at once would give $t-(m-1)v$, which is the error the lemma avoids.
3. **Shift.** Replacing $D_i(x,z)$ by $D_i(x,z-e)$ in one block and translating all later fields and joints by $e$ returns the original terminal argument.
4. **Residual.** $(C_ku^c)^k$ with $c$ independent of $k$, because the derivative bound of Track 176 Theorem 15 at aperture $1/u$ gives a fixed power. Then $k>P_0/c$ suffices.
5. **No hidden conditioning.** The comparison never conditions on the successful block.

The lemma is correct, and it is stronger than it looks. It gives $m'\le Cm$ up to $u^{P_0}$ for **every** event, with no regularity of the event.

### B.3.4 Theorems 17, 19 and Corollary 18

* **Theorem 17.** With $W=\pi^h(B)^{-\eta}$, (50), (52) and (53) give $\pi^{1-\eta(d+\alpha)-}+\pi^{\eta(P_0-d-\alpha)-}+\pi^{\eta(A-d)-}$. Taking $\eta$ small and then $A,P_0\ge C/\eta$ gives $\pi^{1-\delta}$.
* **Theorem 19, (55).** (57) has prefactor $b^\alpha$ from the height scaling, and the probability kernels satisfy the same identity without it. Taking densities gives $s_{K_b\Phi}=b^\alpha\mathcal T_bs_\Phi$. The sign of the exponent in (55) is right.
* **Injectivity.** Zero score on stationary inputs does not immediately give zero derivative on the line joining two inputs. The proof uses the support approximation, which supplies only a common **lower** bound. The clipping $h_B=\min\{h,B+(1+|x|)^a\}$ restores an upper bound. A change of optimiser costs $\exp(-cB^{c'})$, and $B=(1+n)^C$ beats the derivative size $b^{n(d+\alpha)}$. This step is necessary, and it is complete.

### B.3.5 Theorem 20, attacked directly in 2+1D

The naive route fails: (59) has an additive error $2^{-cn}$, which is not Lipschitz. The proof removes it in three stages.

1. **Near-Lipschitz bound (60).** Telescope the product of $k_0$ block laws by the first $Q_n$ factor. Entering prices remain within $\lambda$, because deterministic min-plus maps are nonexpanding, also under signed masses. The total is $2^{Cn}\lambda+(C2^{-cn})^{k_0}$ with $2^n=\lambda^{-\eta}$, so $\lambda^{1-C\eta}+\lambda^{c\eta k_0}$. Since $c,C$ do not depend on $k_0$ or $H$, choose $\eta$ first and then $k_0$.
2. **Summable increments (62).** Against a Lipschitz test, $Q_{n+1}-Q_n$ gives $2^{-cn}$. Against a bounded test it gives $2^{Cn}$. Infimal convolution at $l=2^{-Bn}$ splits a $C^\vartheta$ test, and the requirements $B\vartheta>C$, $B(1-\vartheta)<c$ are met by $B=2C$ and $\vartheta$ near one. (60) supplies exactly this $C^\vartheta$ bound for the second half. This interpolation turns an additive error into a true Lipschitz constant.
3. **Aperture.** Put $G=G_{2R}-G_R$, $n_0=\lceil R^\tau\rceil$ and $\zeta<\tau<\min(c_1,c_2)$. The tail after $n_0$ costs $\exp(CR^\zeta-cR^\tau)$. The first term costs $2^{CR^\tau}\exp(-cR^{c_1})$, **provided** $|G|$ is small on every output the scalar subprobability can produce.

Stage 3 is where a gap could hide, since the smallness in (63) holds only for typical $u$. The proof closes it as follows.

* Scalars are cut off at distance one from the conditional kinetic minima. These centres depend on the exterior only. The initial price enters only through $B_c(h)$. Hence the cutoff does not move with $h$, and the derivative bound in (59) survives.
* Two scalars in the support differ by at most two. The minimum of finitely many intercepts then moves by at most two at every site, uniformly in $h$. One good realisation per exterior therefore controls the whole support, with the margin between (64) and (63).
* Exteriors with no good realisation have small probability, by positive conditional probability.
* The kinetic step is planar, and the fluctuation of a restricted scalar is $O(2^{-n\kappa}n^C)\ll1$. No ordering of origins and no one-dimensional property is used.

**It holds in 2+1D. I found no hidden gap.**

**Relevance to Track 203's `(M-Loc)`.** Track 203 §2.3(5) asks for one-step local $C^0(B_R)$ weighted total variation Lipschitz stability of the Palm kernel $p\mapsto K_{p,0}(dA)$. It records that Track 159 offers only $\sqrt\epsilon$ on scalar values and five-parameter affine smoothing. Theorem 20 is the only linear $C^0$ estimate of this type that I found in the reports read here, and **it does not imply `(M-Loc)` as stated**. Three things are missing.

1. **Conditioning.** $K_{p,0}$ is conditioned on the winner being exactly at $0$. Theorem 20 bounds unconditioned output laws. Dividing by the probability of a ball of radius $\varepsilon$ around $0$ loses $\varepsilon^{-2}$.
2. **Two faces.** `(M-Loc)` perturbs an incoming and an outgoing price, and it observes the annulus together with the height $A_{\rm ht}$. Theorem 20 has one input and one output face.
3. **Weights.** `(M-Loc)` carries $|A_{\rm ht}|^rV(Y)^{\gamma_j}$. Interpolating (58) against stretched-exponential tails gives only $\epsilon\,(\log1/\epsilon)^C$. A linear weighted bound needs a moment version of the derivative measure, with $C_{K,a}$ polynomial in $K$. Track 193 does not track that dependence.

The three-stage proof looks adaptable to items 2 and 3, since (34) and (59) concern the whole cost array. Item 1 needs a separate density argument in the winner's position. This is a suggestion, not an audited proof.

**Verdict on Hotspot 3: no gap found.**

## B.4 Track 193 verdict table

| # | Result | Lines | Verdict | Principal check |
|---|---|---|---|---|
| 1 | Thm 1, local bridge estimate (1)–(3) | 28–59 | **PASS** | Factor $2r\|\psi\|_\infty$ from translation alone, uniform in $t$. |
| 2 | Cor 2, rate $W^{-3/2}$ (4) | 63–77 | **PASS** | Bounded orbit forces modulus $b^{-3/2}$ and no Jordan block. |
| 3 | Thm 3, reversal identity (R) (5)–(9) | 83–192 | **PASS** | Exponent $33/25>1$. No union over schedules. |
| 4 | Thm 4, rank-one leading term (10)–(14) | 202–290 | **PASS** | Marginal absolute continuity suffices. $a(L_*)=1$. |
| 5 | Cor 5, sharpness (15) | 292–299 | **PASS** | Constant $-\tfrac12$ and distributional derivative. |
| 6 | Thm 6, spatial cuts for $\kappa>1/5$ (16)–(17) | 305–327 | **PASS** | Only the old path is charged. |
| 7 | Cor 7, rectangle exchanges | 329–331 | **PASS** | Common refinement of independent cells. |
| 8 | Thm 8, moving cut (18)–(25) | 371–442 | **PASS** | Label-relative offset and $(1+\epsilon)$ moment. |
| 9 | Thm 9, two exact tests (26)–(27) | 463–481 | **PASS** | All four implications. |
| 10 | Cor 10, equality test (28)–(31) | 483–509 | **PASS** | Includes the reformulation (65) of §14.3. |
| 11 | Thm 11, bulk-to-cut transfer (32)–(37) | 529–624 | **PASS** | Exterior failure is recursed and never differentiated. |
| 12 | Thm 12, spectrum through $3/2$ (38)–(42) | 634–702 | **PASS** | Boundary case $d=z$ handled by $o(B^{-3/2})$. See Note 193-2. |
| 13 | Thm 13, three equivalent forms of (TI) (43)–(45), (47) | 720–792 | **PASS** | No averaging in price or position. |
| 14 | Lem 14, smooth price response (46) | 759–772 | **PASS** | $s$ chosen before and independently of $m$. |
| 15 | Thm 15, derivative measures (48)–(52) | 798–863 | **PASS** | Ranges $36/25$ and $36/29$ verified. |
| 16 | Lem 16, relative comparison (53) | 869–880 | **PASS** | Exact first-common-factor expansion. See Note 193-1. |
| 17 | Thm 17, all finite moments (54) | 882–894 | **PASS** | $\pi^{1-\delta}$ after $\eta$, then $A,P_0$. |
| 18 | Cor 18, scores of all orders | 896–900 | **PASS** | Finite differences on arbitrary subevents. |
| 19 | Thm 19, derivative transition (55)–(57) | 914–949 | **PASS** | Clipping repairs the one-sided support bound. |
| 20 | Thm 20, total variation Lipschitz (58)–(64) | 965–1026 | **PASS** | See B.3.5. Valid in 2+1D. |

### Precision notes on Track 193 (no theorem or proof changes)

* **Note 193-1 (Lemma 16).** For $v>0$ the one-block competitor has length $(t+v)/k-v$, so the construction needs $u<c\,t/k$. For larger $u$ in $(0,1/2)$ the bound (53) is trivial once $C\ge(k/(ct))^{P_0}$. Suggested clause: "we may assume $u\le c\,t/k$, since otherwise (53) holds trivially after increasing $C$."
* **Note 193-2 (Theorem 12).** Spatial reflection invariance $x\mapsto-x$ is assumed in the paragraph before the theorem and is needed for semisimplicity at $b^{-3/2}$. It is **not** a consequence of (5), which is the central reflection $D_t(x,y)\overset{d}{=}D_t(-y,-x)$. It belongs in the statement of the theorem. A lattice limit in a direction that is not a symmetry axis needs this hypothesis checked separately.
* **Note 193-3 (citation, §14.1, first bullet, and §2).** The central reflection and the sign dictionary are in Track 156 **§1.1** (its table and (1.4)), not in §§1.2–1.4. Replace "Track 156 §§1.2–1.4" by "Track 156 §§1.1–1.4". The §2 citation of Track 156 §1.4 for the barrier interpolation is correct.
* **Note 193-4 (Theorem 20).** The dependence of $C_{K,a}$ on $K$ is not stated. (58) is correct as written, but uses with random growth constants, such as `(M-Loc)`, would need it.

**Part B tally: 20 PASS, 0 PASS-WITH-MINOR-FIXES, 0 SPLIT, 0 GAP-FOUND.**

---

# Part C — Synthesis

## C.1 Cross-Astra synergies

The items marked *checked* were derived here from the two texts. The items marked *suggestion* were not proved.

1. **Track 193's recovery loss is a hitting probability for Track 192's compact set (checked).** In (21) at $r=0$ the observer sees all bounded boxes off the graph of $f+u$. Put $U$ equal to the complement of that graph and $F=Z-\mathbb EZ$, which has norm one. Then Track 192 (43) gives
$$V_D^\omega(0)=\mathbb E_{f,u}\,\|F-P_UF\|_2^2=\mathbb P(\Gamma\cap\mathrm{graph}(f+u)\ne\varnothing).$$
Track 193 Theorem 9 therefore reads: $\kappa_->1/5$ if and only if $\Gamma$ almost surely misses the random moving plane of modulus $\omega_-$, for every law. Track 193 does not need this identity, so its proof is an independent check on the same thresholds.
2. **The critical modulus at one-fifth contact is located up to a logarithmic power (checked).** Let $q\asymp h^{1/5}$, so $w\asymp h^{3/5}$.
   * Track 192 Theorem 22 with $K$ a point and $m=1$: the ratio (58) is $w/b=q^{5/2}h^{-1/2}$, which is bounded. So **every** moving plane with drift at most $Cw$ is removable.
   * Track 193 Theorem 9: some planes of modulus $h^{3/5}L^d$ with $d\epsilon>1$ are **not** removable.

   These statements do not conflict. The second modulus is larger than $w$ by $L^d$.
3. **Endpoint of Track 193 Theorem 6 in 2+1D (checked).** Theorem 6 needs (16) and says nothing at $\kappa=1/5$. Track 192 Theorem 22 covers a fixed or Lipschitz plane whenever $\liminf q/h^{1/5}<\infty$, and Theorem 13 then handles finite grids. So the rectangle exchanges of Corollary 7 extend to bounded one-fifth contact.
4. **Agreement of thresholds (checked).** Four different experiments change sign at the same two indices.

| Index | $\alpha$ | $b_h$ at pure power | Track 193 threshold $1-2\kappa$ | Track 192 area exponent $6\kappa/(1+\kappa)$ | Correlation dimension $2-3\alpha$ (Tracks 177, 195) |
|---|---|---|---|---|---|
| $1/5$ | $1/3$ | $h^{3/5}$ | $3/5$ | $1$ | $1$ |
| $7/29$ | $7/18$ | $h^{15/29}$ | $15/29$ | $7/6$ | $5/6$ |
| $1/4$ | $2/5$ | $h^{1/2}$ | $1/2$ | $6/5$ | $4/5$ |

5. **Lemma 16 as a general tool (suggestion).** (53) controls the probability of **every** event after a small change of duration, relative to its original probability. Track 192 Theorem 7 uses duration smoothing in total variation only. A relative version might shorten that step.

## C.2 Consistency with the Round 17 neon tracks and red-team reports

For Tracks 194–206 I compared stated results and stated gaps. **I did not audit their proofs.** I found no contradiction with Track 192 or Track 193.

| Track | Relevant claim | Comparison |
|---|---|---|
| 194 | $\kappa_->1/5$ open | Both Astras leave it open. They give equivalences, not a sign. |
| 195 | $\kappa_+<1/4\iff D_2^{\rm ann}>4/5$, open | Same threshold as 192 Cor 2 and 193 (27). See C.1. |
| 196 | Equality reduced to excluding a family with varying index ("Branch II") | In such a family the threshold (29) would vary. 193 Cor 10 detects it and does not exclude it. |
| 197 | Upper bounds on $\kappa_+$ from a fresh-innovation fraction | Independent route. I recomputed its two stated constants from the displayed formula and got $0.4451083$ and $0.4842116$. The stated $0.445109$ and $0.484212$ are these rounded up. |
| 198 | (TI) past $1$ in 1+1D **with no Brownian input** is open | 193 §14.1 says the same. 193 proves strict (TI) past $1$ **given** the Brownian profile. These are different statements. |
| 199 | Wall A at $d=1$ open. Linear affine-invariant tests decay as $W^{-z}$ | 193 Thm 13 is an equivalence only. In 1+1D, (10) applied to $L_*$ gives $W^{-3/2}=W^{-z}$. |
| 200 | Wall A at $11/9$ open. A tilt-current mode sits at $\Delta=\beta$ | In 1+1D, $\beta=1$, and 193 (38) finds exactly one mode there, the $H_2$ response $U_2$. Curvature sits at $z=3/2$ in both. |
| 201 | Continuous strip for unrestricted time faces, also in 1+1D | 193 (38) concerns the one-sided operator on an atomic space. 193 §14.2 separates the two explicitly. |
| 202 | Local $L^2$ absolute continuity between two specified laws fails | 193 states after Cor 18 that its scores give no equivalence of laws at two fixed durations. |
| 203 | `(M-Loc)` open | 193 Thm 20 is the closest available estimate and does not close it. See B.3.5. |
| 204 | Uniform indices can differ from a global exponent | Both Astras work with the uniform indices and extremal laws. No conflict. |
| 205 | 2+1D stationary profiles are not Gaussian | 193 uses Brownian profiles only in 1+1D. "Gaussian" in 192 Thm 23 refers to the microscopic disorder. |
| 206 | Numerics favour $1/5<\kappa<1/4$ | Compatible, and not evidence of proof. |
| 207 | Tracks 176 and 177 pass with three minor fixes | None of the three fixes touches a statement used by 192 or 193. |
| 208 | Five of Tracks 178–191 are `SPLIT` (181, 185, 186, 190, 191) | Neither Astra cites any of the five. |

**One point of contact deserves emphasis.** Track 183 proves that no total variation coupling at the **transported cut** beats $W^{-1}$, even in the exactly solvable model. Track 193 has two faster rates, and neither violates this. Corollary 2 is at a **fixed** centre. Theorem 11 is a **signed** estimate, and Track 183 itself finds a signed exponent of at least $3/2$ there. The mechanism is also the same: $Q$ annihilates the curvature mode.

## C.3 Dependency ledger

"Opened" means I read the cited statement and the surrounding argument. "Located" means I confirmed only that the cited statement exists and says what is claimed.

| Conclusion | Declared upstream inputs | Status of the input in this audit |
|---|---|---|
| 192 Thms 1, 10, Cors 2, 11, 12 | *Spectrum* moment and packing bounds, *Pulses* growth bounds, Track 177 §1 selection | *Spectrum* opened. *Pulses* not opened. |
| 192 Thms 5, 7, 9, 18, 24, 25, 30 | As above, plus Track 177 §5 sharp localisation. Thm 7 also uses duration smoothing. | Track 177 §§5, 8 opened, and passed by Track 207 |
| 192 Thms 13, 16, 23 | Bend estimates of *Midpoints* and spatial independence from *Braids*. **No use of Track 177 §5** (§15.1). | *Midpoints* §§2, 5 opened. *Braids* independence lemma opened. |
| 192 Thms 20–22, 28, Lem 29 | Thm 16, Sobolev and energy estimates, *Traces* transport, *Holes* | *Traces* transport proposition and *Holes* §2 opened |
| 192 Thm 26, Cor 27 | Track 177 Lemma 7.3, then elementary Hilbert space arguments | Opened |
| 193 Thm 1 | (R), translation invariance | Proved in 193 Thm 3 under the stated geometry |
| 193 Cor 2, Thm 4, Cor 5, Thm 12 | Track 159 Thm 7.1, (29), (33), Cor 7.2 and Track 162 Thms 1, 4, in the 1+1D form of Track 163 §3.1 | 159 and 162 opened. 163 §3.1 read (a table of ingredients, not a full rewrite). |
| 193 Thm 3 | **Brownian stationary profile**, (5), Track 159 §1 in 1+1D | Hypothesis. Candidate sources: Track 155 (2.11), Track 141 Property 3, Track 143 after (1.22). All located, none audited. |
| 193 Thms 6, 8, 9, Cors 7, 10 | *Spectrum* §§2–3 and the $(1+\epsilon)$ moment, *Pulses*, *Delta* cheap crossing, Track 177 Cor 17.2 | *Spectrum*, *Delta* test and Track 177 opened. *Pulses* not opened. |
| 193 Thm 11 | Track 138 §§3–4, Track 159 §§2, 7.1 | Track 138 §§3 and 4.1 opened, the rest of its §4 not opened. Track 159 opened. |
| 193 Thm 13, Lem 14 | Track 159 §§1, 2, 7.1, Track 162 §§1, 7, (22) and Thm 8 | Opened |
| 193 Thms 15, 17, 19, Lem 16, Cor 18 | The above, plus Track 176 Thm 15 and *Rays* tails | 176 Thm 15 opened. *Rays* not opened. |
| 193 Thm 20 | Track 159 §§1–2 scalar construction only | Opened |

**Where trust is concentrated.** Three upstream results carry most of the weight: the $(1+\eta)$ moment bound of *Spectrum*, the scalar product completion of Track 159 §§2 and 7.1, and the sharp localisation of Track 177 §5. An error in any of these would affect many rows above. 193 Theorems 13–20 rest mainly on the second.

## C.4 Master verdict table (all 50 results)

| Track 192 | Verdict | Track 192 (cont.) | Verdict | Track 193 | Verdict |
|---|---|---|---|---|---|
| Thm 1 | **PASS** | Thm 16 | **PASS** | Thm 1 | **PASS** |
| Cor 2 | **PASS** | Lem 17 | **PASS** | Cor 2 | **PASS** |
| Lem 3 | **PASS** | Thm 18 | **PASS** | Thm 3 | **PASS** |
| Lem 4 | **PASS** | Cor 19 | **PASS** | Thm 4 | **PASS** |
| Thm 5 | **PASS** | Thm 20 | **PASS** | Cor 5 | **PASS** |
| Lem 6 | **PASS** | Thm 21 | **PASS** | Thm 6 | **PASS** |
| Thm 7 | **PASS** | Thm 22 | **PASS** | Cor 7 | **PASS** |
| Lem 8 | **PASS** | Thm 23 | **PASS** | Thm 8 | **PASS** |
| Thm 9 | **PASS** | Thm 24 | **PASS** | Thm 9 | **PASS** |
| Thm 10 | **PASS** | Thm 25 | **PASS** | Cor 10 | **PASS** |
| Cor 11 | **PASS** | Thm 26 | **PASS** | Thm 11 | **PASS** |
| Cor 12 | **PASS** | Cor 27 | **PASS** | Thm 12 | **PASS** |
| Thm 13 | **PASS** | Thm 28 | **PASS** | Thm 13 | **PASS** |
| Lem 14 | **PASS** | Lem 29 | **PASS** | Lem 14 | **PASS** |
| Lem 15 | **PASS** | Thm 30 | **PASS** | Thm 15 | **PASS** |
| | | | | Lem 16 | **PASS** |
| | | | | Thm 17 | **PASS** |
| | | | | Cor 18 | **PASS** |
| | | | | Thm 19 | **PASS** |
| | | | | Thm 20 | **PASS** |

| Tally | `PASS` | `PASS-WITH-MINOR-FIXES` | `SPLIT` | `GAP-FOUND` |
|---|---|---|---|---|
| Track 192 (30) | 30 | 0 | 0 | 0 |
| Track 193 (20) | 20 | 0 | 0 | 0 |
| **Total (50)** | **50** | **0** | **0** | **0** |

## C.5 What neither monograph proves

* $\kappa_->1/5$, $\kappa_+<1/4$, and $\kappa_-=\kappa_+$. Each now has several equivalent tests and no decided sign.
* Either Wall A milestone in 2+1D, at $d=1$ or at $d=11/9$.
* Bounded-window Wall B, including `(M-Loc)`.
* (TI) past $1$ in 1+1D with no Brownian input at any stage.

Both texts say this themselves, and I found no sentence in either that overclaims.


