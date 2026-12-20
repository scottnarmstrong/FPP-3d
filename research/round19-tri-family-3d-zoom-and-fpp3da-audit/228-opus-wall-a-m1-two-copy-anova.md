# Track 228 (Round 19, Squad B) · 2+1D Wall A Milestone 1 through the same-noise two-copy ANOVA

## 0. Verdict

**Milestone 1 ($d=1$) is not closed here. It remains open.** What is proved is that the two-copy route cannot be easier than Milestone 1 itself: for each test $F$, $\mathcal D_1(W;F)\to0$ holds **if and only if** $P_1F=0$, and there is no slow decay in between. The macroscopic annulus is therefore an exact restatement of the problem, not a remainder after most of the work is done.

| Item | Status |
| --- | --- |
| Track 216 Thm 2.1 (1), (2) | Correct. In (2) the sum over $M=2^{-k}$ is unnecessary: $M=1$ suffices (Lemma 2) |
| Track 216 Thm 2.1 (3) | Correct after a one-line fix |
| Track 216 Thm 2.2 (1) | Correct |
| Track 216 Thm 2.2 (2) | Proof correct, but the label "unconditional" at Milestone 1 is **wrong**. It assumes no modes in $(0,1)$. Repaired in §1.2 |
| **Theorem A** (§2): equivalence and gap, test by test | **Proved**, from Tracks 159, 162 and the cone estimate |
| **Corollary B** (§2): one generic test decides Milestone 1 | **Proved** |
| **Proposition C** (§3): exact $F_\Delta$ scaling $W^{-11/9}$; coboundary class closed | **Proved**, but carries no new Milestone 1 content |
| "Coalesced basins force $-40\%$ to $-75\%$ anticorrelation" | **Refuted** as a general mechanism (§4): present at $t=0$ before any coalescence, and absent or of the **opposite sign** for other affine-invariant tests |
| "$F_{\cos}$ must fail the $d=1$ argument" | **Misstated** (§5). $F_{\cos}$ passes $d=1$ if Milestone 1 holds. The correct filters are $F_{\sin}$ and Model C2 |
| Reduction to one signed two-branch lemma (§6) | Equivalent to Milestone 1 by Track 162 Thm 8. **Open** |

**Conventions** (Tracks 159, 162). $\kappa=7/29$, $\xi=18/29$, $z=29/18$, $\alpha=7/18$, $\gamma=11/18$, $\beta=2\gamma=11/9$, $z=1+\gamma=2-\alpha$. $K_W=S_WM_{W^z-1}$, $t_W=W^z-1$. $P_1$ is the spectral projection onto right dimensions $\le1$, $E_1$ its finite-dimensional range (centered part), $L_c=K_c|_{E_1}$. $A_R$ is the average against $\varphi_R=R^{-2}\varphi(\cdot/R)$, with $\varphi\in C_c^\infty(B_{1/2})$ real and $\int\varphi=1$. Tests are real. $\Delta_tF(x)=F(\tau_xH^{(1)}_t)-F(\tau_xH^{(2)}_t)$ for two independent stationary starts and common noise, $C_W(x)=\mathbb E[\Delta_{t_W}F(x)\Delta_{t_W}F(0)]$, and
$$
\mathcal D_M(W;F)=\tfrac12(MW)^2\,\mathbb E|A_{MW}\Delta_{t_W}F|^2
=\tfrac12\int(\varphi*\tilde\varphi)\Big(\frac{x}{MW}\Big)C_W(x)\,dx .
$$
$p_{\rm nc}(W)$ is the probability that the two copies differ by a nonconstant function on $B_1$ at time $t_W$. The cone estimate gives $p_{\rm nc}(W)\le CW^{-a}$ for some $a>0$, unconditionally. Only this upper bound is used; existence of an exact exponent is not.

---

## 1. Audit of Track 216, Theorems 2.1 and 2.2

### 1.1 Theorem 2.1

**(1) Correct.** Given the noise $D$, the two copies of $X=MW\,A_{MW}F(H_{t_W})$ are i.i.d., so $\tfrac12\mathbb E|X^{(1)}-X^{(2)}|^2=\mathbb E\,\mathrm{Var}(X\mid D)$. Since $H_0$ and $D$ are independent, this is at least $\mathrm{Var}(\mathbb E[X\mid H_0])$. The identity $A_MK_WF=S_WA_{MW}M_{t_W}F$ and $S_W$-invariance of $\mu$ give (2.2). The support of $\varphi*\tilde\varphi$ is in $B_1$, so for $M\le1$ only $|x|\le W$ enters.

**(2) Correct, and can be simplified.** The failure hypothesis gives a finite combination with $P_dF=\Phi$ a nonzero eigenvector, and the error $O(W^{-d-\epsilon})$ is the spectral gap past $d$. Lemma 2 below shows $\|A_M\Phi\|_2>0$ for **every** $M$, so the choice of small $M_0$ and the $k$-sum can be dropped.

**(3) Correct conclusion, one unjustified equality.** "$P_\gamma F_\epsilon=c_\epsilon U_{1,1}$" presupposes that there are no other modes of real dimension $\le\gamma$. That is not known before Milestone 1. Only $P_\gamma F_\epsilon\ne0$ is needed, and it follows from the nonzero tilt response. Then $\|K_WF_\epsilon\|_{L^1(\mu)}\ge cW^{-\gamma}$, because $L^1(\mu)$ is a norm on $E$ (Track 159 (33)), and the rest of the three-line proof stands.

### 1.2 Theorem 2.2

**(1) Correct.** Conditioning at time $t_W-s_x$ with $s_x=(|x|/L_x)^z$ leaves noise in two disjoint tubes. The confined observations are conditionally independent (*Braids*, Lemma `space`), and confinement costs $O_A(|x|^{-A})$.

**(2) Proof correct, quantifier misstated.** The hypothesis is $\|M_sF\|_{2p}\lesssim s^{-\xi s_0}(\log s)^J$ with $s_0\ge1$. At $d=1$ this assumes that $F$ sees no mode with $\Re\Delta<1$, which is most of Milestone 1. So the statement "(2.7) is unconditional at $s_0=1$" is circular as used.

**Repair.** Suppose $P_1F\ne0$. Let $\delta_F\le1$ be the smallest real part that $P_1F$ charges and $k$ the corresponding Jordan log power. Then $\|M_sF\|_{2p}\le C s^{-\xi\delta_F}(1+\log s)^k$ unconditionally. The proof of 2.2(2) uses only $2-2s_0+\tilde A>0$, which holds with $s_0=\delta_F\le1$ and any $0<\tilde A<a$. It gives, with $C_0$ **independent of $B$**,
$$
\int_{|x|\le W(\log W)^{-B}}|C_W(x)|\,dx\;\le\;C\,W^{2-2\delta_F}(\log W)^{C_0-B\tilde A}+CW^{-\tilde A}(\log W)^{C_0}. \tag{1.1}
$$
For $B$ large this is $o(W^{2-2\delta_F})$. It is negligible **relative to the failing rate** of Theorem A, not absolutely small. The reduction to the annulus is therefore valid as a proof by contradiction, and this is the form to cite.

**(3)** is conditional on the local gaps of Track 181 and is not needed at $d=1$.

---

## 2. Main theorem: equivalence and gap

**Theorem A.** Let $F$ be bounded, centered and local on $B_1$ (affine invariance is not required). The following are equivalent.

1. $P_1F=0$.
2. $\mathcal D_1(W;F)\to0$.
3. $\liminf_{W\to\infty}\mathcal D_1(W;F)=0$.
4. For all large $W$, $C_W\in L^1(\mathbb R^2)$, and $\int_{\mathbb R^2}C_W\,dx\to0$.
5. For all $B\ge B_0$, the annulus integral $\mathcal A_B(W)=\tfrac12\int_{W(\log W)^{-B}\le|x|\le W}(\varphi*\tilde\varphi)(x/W)\,C_W(x)\,dx\to0$.

Quantitatively:

- **If $P_1F=0$**, let $\|K_BF\|_{L^q(\mu)}\le C_qB^{-\delta_*}(\log B)^C$ for all $q<\infty$ with $\delta_*>1$ (the spectral gap provides this). Then for every $a'<a$,
$$
\int_{|x|\le W}|C_W(x)|\,dx\le C(\log W)^{C}\,W^{-\min(2\delta_*-2,\;a')} . \tag{2.1}
$$
- **If $P_1F\ne0$**, then $\mathcal D_1(W;F)\ge c\,W^{2-2\delta_F}(\log W)^{2k}\ge c>0$ for all large $W$, and $\mathcal A_B(W)\ge\frac12\mathcal D_1(W;F)$. Moreover
$$
c\,W^2\|K_WF\|_2^2\le\mathcal D_1(W;F)\le C(\log W)^C\,W^2\|K_WF\|_2^2 . \tag{2.2}
$$

So $\mathcal D_1$ either decays as a power or stays bounded below. An unspecified $o(1)$, even along a sparse sequence of scales, already yields a power.

**Corollary B.** Milestone 1 $\iff\mathcal D_1(W;F_j)\to0$ for every determining test $F_j$ $\iff$ the annulus integral of every $F_j$ tends to $0$. Moreover one test suffices: for i.i.d. uniform $\zeta_j\in[-1,1]$, almost surely Milestone 1 $\iff\liminf_W\mathcal D_1(W;F_*)=0$ for the single bounded affine-invariant local test $F_*=\sum_j2^{-j}\zeta_jF_j$ (normalized so that $\|F_j\|_\infty\le1$).

*Proof of Corollary B.* The first part is Theorem A and Track 159 Cor 7.2. For the second, $P_1F_*=\sum2^{-j}\zeta_jP_1F_j$ in a finite-dimensional space. If some $P_1F_j\neq0$, then conditionally on the other $\zeta_i$ at most one value of $\zeta_j$ gives $P_1F_*=0$. $\square$

**What is new.** Track 216 proved sufficiency of $\mathcal D\to0$. Track 162 Thm 11 and Cor 12 proved equivalences for the static area variance and for adjacent prediction differences. New here: the converse for the two-copy functional, the rate (2.1), the two-sided bound (2.2), and the location of the whole obstruction in the annulus.

### 2.1 Two lemmas

**Lemma 1 (monotonicity).** For fixed $R$, $t\mapsto\mathbb E|A_R\Delta_tF|^2$ is nonincreasing. Hence $\mathcal D_M(W;F)\ge\mathcal D_1(MW;F)$ for $M\ge1$.

*Proof.* $\tfrac12\mathbb E|A_R\Delta_tF|^2=\mathrm{Var}(A_RF)-\mathrm{Var}(\mathbb E[A_RF(H_t)\mid D_{[0,t]}])$. By stationarity the last term equals $\mathrm{Var}(\mathbb E[A_RF(H_0)\mid D_{[-t,0]}])$, and these sigma-fields increase with $t$. For the second claim compare $t_W\le t_{MW}$ at $R=MW$. $\square$

**Lemma 2 (no slow mode is invisible at low frequency).** For every $M>0$ there is $c_M>0$ with $\|A_Mv\|_{L^2(\mu)}\ge c_M\|v\|$ for all $v\in E_1$.

*Proof.* Let $\sigma_v$ be the spectral measure of $x\mapsto R_xv$ in $L^2(\mu)$, so $\|A_Mv\|_2^2=\int|\hat\varphi(Mk)|^2d\sigma_v(k)$. Since $\hat\varphi(0)=1$, $A_Mv=0$ forces $\sigma_v(B_\rho)=0$ for some $\rho>0$. Let $V_0\subset E_1$ be the set of such $v$. It is a subspace, since $\sigma_{u+v}\le2\sigma_u+2\sigma_v$.

It is $L_c$-invariant for $c>1$. Indeed $M_t$ is an $L^2$-contraction commuting with translations, so $\sigma_{M_tv}\le\sigma_v$. From $R_xS_c=S_cR_{cx}$, $\sigma_{S_cu}$ is the image of $\sigma_u$ under $k\mapsto ck$. Hence $\sigma_{L_c^nv}(B_{c^n\rho})=0$.

Suppose $0\ne v\in V_0$. As $L_c$ is invertible on $E_1$ and $L^2(\mu)$ is a norm there (Track 159 (33)), the unit vectors $u_n=L_c^nv/\|L_c^nv\|_2$ satisfy $\sigma_{u_n}(|k|\ge c^n\rho)=1$. But $u\mapsto\sigma_u$ is continuous in total variation, so on the compact unit sphere of $E_1$ we have $\sup_u\sigma_u(|k|>R)\to0$ as $R\to\infty$. Contradiction, so $V_0=0$. Compactness of the sphere gives $c_M$. The same proof works on any finite-dimensional $L_c$-invariant space of centered slow vectors, in particular for the range of $P_\beta$. $\square$

### 2.2 Proof of (1)⇒(2) and (2.1)

Fix $b\ge2$, $r_n=b^{nz}-1$ for $0\le n\le N$ with $N$ maximal such that $r_N\le t/2$, put $r_{N+1}=t:=t_W$, and let $\mathcal F_s=\sigma(H_0^{(1)},H_0^{(2)},D_{[0,s]})$. For each copy,
$$
F(\tau_xH_t)=(M_tF)(\tau_xH_0)+\sum_{n=0}^{N}Q_n(x),\qquad
Q_n(x)=(M_{r_n}F)(\tau_xH_{t-r_n})-(M_{r_{n+1}}F)(\tau_xH_{t-r_{n+1}}).
$$
$Q_n(x)=\mathbb E[F(\tau_xH_t)\mid\mathcal F_{t-r_n}]-\mathbb E[F(\tau_xH_t)\mid\mathcal F_{t-r_{n+1}}]$ is a martingale difference. Let $\Delta Q_n$ be the difference of the two copies. Fields with different $n$ are orthogonal at all pairs of points, and orthogonal to the first term. So $C_W$ is the sum of the separate covariances.

**First term.** Its covariance is at most $4\|M_tF\|_2^2=4\|K_WF\|_2^2$. Integrated over $|x|\le W$ it costs $CW^{2-2\delta_*}(\log W)^C$.

**Term $n$, range.** Write $B=b^{n+1}$ and $g_n(x)=\mathbb E[\Delta Q_n(x)\Delta Q_n(0)]$. By stationarity $|g_n(x)|\le\|\Delta Q_n(0)\|_2^2$. For $|x|\ge B(\log W)^{C_1}$ replace each $F(\tau_yH_t)$, $y\in\{0,x\}$, by its version $\tilde F_y$ computed from $H_{t-r_{n+1}}$ and the noise in the tube of radius $|x|/3$ about $y$ only. The two resulting differences $\mathbb E[\tilde F_y\mid\mathcal F_{t-r_n}]-\mathbb E[\tilde F_y\mid\mathcal F_{t-r_{n+1}}]$ are conditionally independent given $\mathcal F_{t-r_{n+1}}$, each with conditional mean exactly $0$. So their covariance vanishes, and the error is $C\|F\|_\infty^2e^{-c(|x|/B)^{c'}}$. Therefore
$$
\int_{\mathbb R^2}|g_n(x)|\,dx\le C(\log W)^{C}B^2\,\|\Delta Q_n(0)\|_2^2+W^{-10}. \tag{2.3}
$$

**Term $n$, size.** If the copies at time $t-r_{n+1}$ differ by a constant on $B_{B(\log W)^{C_1}}(0)$, the confined versions of $Q_n^{(1)}(0)$ and $Q_n^{(2)}(0)$ coincide, since $F$ sees only increments. For $n<N$ we have $t-r_{n+1}\ge t/2$, so by scaling the complementary event has probability at most $C(\log W)^C(B/W)^a$. By Hölder with $p$ large and $\|M_{r_n}F\|_{2p}=\|K_{b^n}F\|_{2p}$,
$$
\|\Delta Q_n(0)\|_2^2\le C(\log W)^C\,B^{-2\delta_*}(B/W)^{a'}+W^{-10}. \tag{2.4}
$$
For $n=N$, $B\asymp W$ and (2.4) holds trivially without the event.

**Sum.** $\sum_{B=b^{n+1}\lesssim W}B^{2-2\delta_*}(B/W)^{a'}\le C\log W\cdot W^{-\min(2\delta_*-2,\,a')}$, attained at $B\asymp W$ or $B\asymp1$. This is (2.1), and (2) follows because $|\varphi*\tilde\varphi|\le\|\varphi\|_2^2$. $\square$

### 2.3 Remaining implications

**(2)⇒(3)** is trivial.

**(3)⇒(1), and the lower bound.** Suppose $v=P_1F\neq0$. By (2.2) of Track 216 and the gap past $1$,
$$
\mathcal D_1(W;F)^{1/2}\ge W\|A_1K_WF\|_2\ge W\big(c_1\|L_Wv\|-CW^{-\delta_*}(\log W)^C\big),
$$
using Lemma 2 with $M=1$. By Jordan form, $L_Wv=W^{-\delta_F}(\log W)^k\big(\sum_jW^{-i\theta_j}e_j+o(1)\big)$ with linearly independent nonzero $e_j$. A finite sum of independent vectors with unimodular coefficients is bounded below. So $\|L_Wv\|\ge cW^{-\delta_F}(\log W)^k$ for **all** large $W$, with $\delta_F\le1<\delta_*$. This proves the lower bound in (2.2) and excludes (3).

**Upper bound in (2.2).** Run §2.2 with $\delta_F$ in place of $\delta_*$. Since $2-2\delta_F+a'>0$, the sum is dominated by $B\asymp W$ and equals at most $C(\log W)^CW^{2-2\delta_F}$.

**(1)⇒(4).** On $|x|\le W(\log W)^{C_1}$ the bounds of §2.2 apply with one more logarithm. Beyond that range $C_W$ is **not** rapidly decaying: the noise decouples, but each $H_0^{(i)}$ has static correlations, and
$$
C_W(x)=2\,\mathbb E_\mu[(M_tF)(\tau_xH)(M_tF)(H)]+O_A\big((|x|/W)^{-A}\big)
$$
up to a logarithmic shift of the scale, as Track 216 observed. Realize the stationary input as the output of a further slab of duration $s=(|x|/(\log|x|)^{C_1})^z$. The same conditional independence bounds the static term by $\|M_{s+t}F\|_2^2+O_A(|x|^{-A})\le C|x|^{-2\delta_*}(\log|x|)^C$. Since $2\delta_*>2$ this is integrable, and its integral beyond $W$ is $CW^{2-2\delta_*}(\log W)^C\to0$.

**(4)⇒(2).** Fix $W$ with $C_W\in L^1$. Dominated convergence as $M\to\infty$ gives $\mathcal D_M(W;F)\to\frac12\|\varphi\|_2^2\int C_W$. By Lemma 1, $\limsup_{W'\to\infty}\mathcal D_1(W';F)\le\frac12\|\varphi\|_2^2\int C_W$. Let $W\to\infty$.

**(1)⇔(5).** If $P_1F=0$, (2.1) bounds $\mathcal A_B$. If $P_1F\ne0$, (1.1) with $B\tilde A>C_0$ makes the sub-macroscopic part $o(W^{2-2\delta_F})$, hence at most half of $\mathcal D_1$ for large $W$. So $\mathcal A_B\ge\frac12\mathcal D_1\ge c$. $\square$

**Quantifier check.** (a) Every constant may depend on $F$; no uniformity in $j$ is claimed. (b) $a$ comes from the cone estimate and does not depend on $F$. (c) $B_0$ depends only on $a$, the confinement exponents, and the Jordan sizes in $E_1$, so it can be chosen uniformly in $F$. (d) No step assumes the absence of modes in $(0,1]$. (e) The inputs inherited and **not** re-proved here are Track 159 Thm 7.1, (33) and Cor 7.2, stationary confinement tails, *Braids* Lemma `space`, and *Rays* Prop `cone`.

**Consequence for the assigned strategy.** Any argument that bounds the annulus for all affine-invariant $F$ is a proof of Milestone 1 of exactly the same strength. Basin geometry can supply at most the factor $(B/W)^{a}$ in (2.4), which is harmless for the sum and never replaces the input $\|K_BF\|=O(B^{-1-\epsilon})$.

---

## 3. Boundary cancellation: what it proves exactly

**Proposition C.**

1. *(Linear test, smooth window.)* Let $F_\Delta(h)=\sum_{i=1,2}[h(e_i)+h(-e_i)]-4h(0)$ and let $G_W$ be the two-copy difference at unit scale, duration $1-W^{-z}$. Then
$$
\mathcal D_1(W;F_\Delta)=\tfrac12W^{-2\gamma}\,\mathbb E\Big|\int(\Delta\varphi+O(W^{-2}))(u)\,[G_W(u)-G_W(0)]\,du\Big|^2=O(W^{-11/9}). \tag{3.1}
$$
2. *(Linear test, sharp box.)* With $\varphi$ replaced by the indicator of a box of side $W$, for every $a'<a$,
$$
\mathcal D_1^{\rm box}(W;F_\Delta)\le C(\log W)^C\,W^{-1-\min(a',\,2/9)} . \tag{3.2}
$$
The static field ($t=0$) gives the perimeter law $O(W^{-1})$.
3. *(Coboundary class.)* If $F=\sum_{i\le m}(R_{v_i}-I)J_i$ with local $J_i$ having all moments, then $\mathcal D_1(W;F)\le C\sum_i\mathbb E|\Delta_{t_W}J_i(0)|^2\le CW^{-a'}$.

*Proof.* (1) Summation by parts puts the stencil on the window: $\sum_i[\varphi_W(x+e_i)+\varphi_W(x-e_i)]-4\varphi_W(x)=W^{-4}[(\Delta\varphi)(x/W)+O(W^{-2})]$, with integral zero. Rescaling heights by $W^\alpha$ and area by $W^2$ gives $A_W\Delta_tF_\Delta=W^{\alpha-2}\int(\cdots)$. Finally $2+2(\alpha-2)=-2\gamma$, since $1-\alpha=\gamma$.

(2) The box average is $W^{-2}$ times a sum of two-copy differences of unit increments $\partial_\nu h$ over a strip of unit width along the boundary. Terminal smoothing gives $\|M_s\partial_\nu h\|_{2p}\le Cs^{-\xi\gamma}$. The argument of Track 216 (2.6) and (2.8) then bounds the covariance at distance $r\le W$ by $C(\log W)^Cr^{-2\gamma}(r/W)^{a'}$. The double sum along the boundary is at most $C(\log W)^CW\int_1^Wr^{-11/9}(r/W)^{a'}dr$, which is $W^{1-a'}$ if $a'<2/9$ and $W^{7/9}$ if $a'>2/9$, up to logarithms. Multiply by $\frac12W^2\cdot W^{-4}$.

(3) $\varphi_W(x-v)-\varphi_W(x)=-W^{-1}(v\cdot\nabla\varphi)_W(x)+O(W^{-2})$ in the averaged sense. So $W^2\mathbb E|A_W\Delta_tF|^2\le C\sum\mathbb E|\Delta_tJ_i(0)|^2$. This is at most $Cp_{\rm nc}^{1-1/p}$ by Hölder, up to the fixed radius of $J_i$. $\square$

**Honest scope.** The linear test clears $d=1$, and it also clears the Milestone 2 rate $W^{-4/9}$. However, every $F$ in class (3) already satisfies $P_1F=0$, because the left coefficients through $d=1$ are translation invariant (Track 162 Thm 2). So Proposition C closes **no new part** of Milestone 1. Conversely, if $\Phi\in E_{\rm aff}^{\le1}$ exists, Track 162 Thm 10 gives it strictly positive innovation density at zero frequency. It is therefore not a boundary term, and no summation by parts can reach it.

**Symmetries do not help either.** Track 180's boost invariance removes the tilt modes $U_{1,i}$ at $\gamma$ and the second tilt modes at $\beta$ from the affine-invariant sector. A hypothetical $\Phi\in E_{\rm aff}^{\le1}$ is itself boost invariant, so it satisfies every identity derived from boosts alone. Track 200 Thm 3.1 makes the dual density $Z_R$ asymptotically conserved under interior changes. That is a statement about the left eigenfunctional, and it is compatible with positive right innovation density: this is the tension Track 216 already examined without obtaining a contradiction.

---

## 4. Why $\Delta_tF$ looked negatively correlated

Let $\rho_F(t)=\int C\,dx/C(0)-1$ be the "Off/Diag" ratio of Track 221, Experiment 5. Always $\rho_F\ge-1$.

**Proposition D (the sign is not a property of the problem).**

1. At $t=0$ the copies are independent and $C=2\,\mathrm{Cov}_\mu$. Then $\rho_F(0)=S_F(0)/\mathbb E F^2-1$ is purely static (whenever the static variance density $S_F(0)$ exists). For linear second differences it equals $-1$.
2. If $\int C>0$, replace $F$ by the local test $A_\rho F$. It has the same affine invariance and the same $\int C$, while its diagonal tends to $0$ as $\rho\to\infty$. Hence its Off/Diag ratio tends to $+\infty$.

*Proof.* (1) The spectral density of a linear second difference of a field with stationary increments vanishes at $k=0$: its covariance $O(|x|^{2\alpha-4})$ is integrable and the linear test is a total second difference. (2) $\int\varphi_\rho=1$, so the zero-frequency density is unchanged. Also $\rho^2\mathbb E|A_\rho\Delta_tF|^2\to\|\varphi\|_2^2\int C$, so the diagonal is $O(\rho^{-2})$. $\square$

So no argument of the form "basins force negative correlation for affine-invariant $F$" can be correct. Only $\int C$, not its ratio to the diagonal, carries information.

**Check.** An independent run (5-neighbor min dynamics, $\mathrm{Exp}(1)$, $L=128$, burn-in 320, 160 pairs, one core, 27 s) resolves the covariance by radius. $F_1=\tanh(\nabla^2h/2)$ and $F_2=\tanh(\mathrm{quad}/2)$, with $\mathrm{quad}=h(e_1)+h(-e_1)-h(e_2)-h(-e_2)$, are the tests of Experiment 5. The other three are also affine invariant. Entries are Off/Diag with jackknife standard errors in units of the last digits.

| Test | $R\le16$, $t=0$ | $t=16$ | $t=64$ | Full torus, $t=0$ | $t=16$ | $t=64$ |
| --- | --- | --- | --- | --- | --- | --- |
| $\tanh(\nabla^2h/2)$ | $-0.751(9)$ | $-0.556(13)$ | $-0.503(14)$ | $-0.784(25)$ | $-0.640(42)$ | $-0.607(39)$ |
| $\tanh(\mathrm{quad}/2)$ | $-0.863(8)$ | $-0.584(15)$ | $-0.529(16)$ | $-0.889(14)$ | $-0.734(29)$ | $-0.769(23)$ |
| $\cos(\nabla^2h)$ | $-0.027(24)$ | $-0.009(24)$ | $-0.032(28)$ | $-0.069(99)$ | $-0.179(94)$ | $-0.182(88)$ |
| $\cos(\mathrm{quad})$ | $+0.187(28)$ | $+0.084(28)$ | $+0.094(29)$ | $+0.343(151)$ | $-0.068(109)$ | $+0.104(136)$ |
| $\mathbf 1\{\lvert\mathrm{quad}\rvert<1\}$ | $+0.420(31)$ | $+0.183(28)$ | $+0.177(31)$ | $+0.643(157)$ | $+0.189(122)$ | $+0.224(138)$ |

Reading of the table:

- **The run reproduces Experiment 5 for $F_1$ and $F_2$**, including the value at $t=0$, where no coalescence has occurred. The effect is strongest there and weakens with $t$.
- **It is inherited from the linear part of the test.** $\tanh$ is nearly linear near $0$, and a linear second difference has $\rho=-1$ exactly. The strongly nonlinear tests show nothing of comparable size and negative sign: $\cos(\nabla^2h)$ is compatible with $0$ at $R\le16$ and about $2\sigma$ negative on the full torus, and the other two are positive at $R\le16$. The indicator at $t=64$, $R\le16$ is positive at $5.7\sigma$.
- **The range depends on the test.** For $F_1$ roughly 80–90% of the cancellation lies within $|x|\le4$. For $F_2$ it extends to $|x|\sim W$: at $t=32$ the range $4<|x|\le16$ still contributes $-0.27(2)$ of the diagonal. So the cancellation is not purely microscopic. For $F_2$ a natural reading, not proved, is the slow convergence of the zero-sum covariance of its linear spin-2 part.

**What the data say about Milestone 1.** With $W=(1+t)^{18/29}$, $t=8,\dots,64$, and the covariance summed to $R\approx W$:

| Test | Exponent of $\int_{\lvert x\rvert\le W}C$ in $W$ | Diagonal exponent |
| --- | --- | --- |
| $\cos(\nabla^2h)$ | $-0.413(16)$ | $-0.378(4)$ |
| $\cos(\mathrm{quad})$ | $-0.455(15)$ | $-0.462(5)$ |
| $\mathbf 1\{\lvert\mathrm{quad}\rvert<1\}$ | $-0.443(16)$ | $-0.462(5)$ |
| $\tanh(\nabla h/2)$, **not** affine invariant | $+0.438(18)$ | $-0.577(8)$ |
| $\cos(\nabla h/2)$, **not** affine invariant | $-0.272(19)$ | $-0.512(6)$ |

Here $\nabla h=h(e_1)-h(-e_1)$. The fraction of non-coalesced stencils falls as $W^{-0.340(3)}$. All affine-invariant tests decay, including $F_1$ at $-0.591(17)$ and $F_2$ at $-0.968(22)$, as they should if Milestone 1 holds. This is evidence, not proof. The range is only $3.9\le W\le13.3$, and errors are statistical only. The two controls show the size of the finite-scale bias: their asymptotic exponents are at least $+7/9$ for $\tanh(\nabla h/2)$ and, under Milestone 1, at least $-4/9$ for $\cos(\nabla h/2)$, and the first is missed by about $0.34$. By Theorem A a true violation could still appear as a plateau at larger $W$.

**Correction to Track 221.** "Decisively cleared, $-3.3\sigma$ to $-5.3\sigma$" picks the better of two estimators in each row. In its own Table 5A, $\mathrm{Exp}(1)$ $F_2$ at $R\le32$ is $-0.216(102)$, or $2.1\sigma$. The $S_{\rm full}$ exponents range from $0.8\sigma$ ($-0.180(226)$) to $3.8\sigma$ ($-0.614(162)$).

---

## 5. Acid tests, corrected

Theorem A holds for every bounded local $F$. Affine invariance and the quadratic cost enter only through the question whether $P_1F=0$.

| Case | Lowest relevant dimension | $\mathcal D_1(W;F)$ | At $d=1$ |
| --- | --- | --- | --- |
| $F_{\sin}=\sin(h(\epsilon e_1)-h(0))$ | $\delta_F\le\gamma=11/18$ | $\ge cW^{2-2\gamma}=cW^{7/9}\to\infty$ | **Fails**, as it must |
| $F_{\cos}=\cos(h(e_1)-h(0))-\mathrm{mean}$ | $\beta=11/9>1$, if Milestone 1 holds | $\to0$, but $\ge cW^{2-2\beta}=cW^{-4/9}$ | **Passes** |
| Model C2, $q=7/5$, affine-invariant $F$ with nonzero tilt curvature | $\beta_q=88/93<1$ | $\ge cW^{2-176/93}=cW^{10/93}\to\infty$ | **Fails**, as it must |

*Justification.* The lower bounds use only Track 216 Thm 2.1(1) and Lemma 2. For $F_{\cos}$: under Milestone 1, $E_1$ is spanned by the tilt modes $U_{1,i}$, which are odd under $h\mapsto h(-\cdot)$. The stationary field has a reflection-symmetric law and $P_1$ commutes with reflection. After a translation, which does not change $P_1F$, $F_{\cos}$ is even, so $P_1F_{\cos}=0$. The second tilt derivative gives $P_\beta F_{\cos}\ne0$. For C2: $\xi_q=93/203$, $\alpha_q=49/93$, $\gamma_q=44/93$; without quadratic shear the curvature mode leaks into the affine quotient (Track 165; see the caveat below).

**The assignment asked for an argument that fails for $F_{\cos}$. At $d=1$ such an argument would be wrong.** $F_{\cos}$ is a filter for $d=\beta$ only. This matches Track 216 Thm 2.3 and the control row in §4, where $\cos(\nabla h/2)$ decays and $\tanh(\nabla h/2)$ grows.

C2 remains the decisive filter at $d=1$. In Track 165 it satisfies the axioms for min-plus structure, coalescence, the cone estimate and disjoint-tube independence. **To that extent, no argument from basin geometry, coalescence and orthogonality alone can prove Milestone 1**, and the quadratic shear must enter quantitatively.

*Caveat.* C2 is an axiomatic barrier, not a constructed process. Track 165 also argues, but does not prove, that the second tilt derivative of some affine-invariant mean is nonzero at zero tilt: it shows that these means vary with $|v|$ as $|v|\to\infty$. The C2 row and the conclusion above carry that status.

---

## 6. The surviving lemma

The place where shear enters is the two-branch formula of Track 162 §§7–8. Take finite sites $z_j$ with prices $p_j$ and an exposed site $z_+$. Put
$$
A(y)=\min_{j\ne+}\{p_j+D_{0,1}(z_j,y)\},\quad B(y)=p_++D_{0,1}(z_+,y),\quad g_0=A(y)-B(y),
$$
let $u,v$ be the increments of $A,B$ on the stencil at scale $r$ about $y$, divided by $r^\alpha$, and set
$$
L(s)=\tfrac{d}{ds}f\big((\min(u_i,v_i+s))_i\big),\qquad J_k=\int s^kL(s)\,ds,\qquad J_0=f(u)-f(v).
$$
$J_0$ is a same-noise disagreement between two sources. All $J_k$ vanish once the backward trees from the stencil have merged before reaching the sites. Geometrically, $J_k\ne0$ requires $y$ to lie within about $r$ of the boundary between the basin of $z_+$ and the other basins, for some value of the price.

**Lemma GD (gap–disagreement decorrelation). OPEN.** For every finite list, exposed site, smooth affine-invariant cylinder $f$, and $\rho\in C_c^\infty(\mathbb R)$, $\psi\in C_c^\infty(\mathbb R^2)$, with $\langle X\rangle=\int\psi(y)\,\mathbb E X(y)\,dy$,
$$
\langle\rho(g_0)J_0\rangle+r^{\alpha}\langle\rho'(g_0)J_1\rangle+\tfrac12r^{2\alpha}\langle\rho''(g_0)J_2\rangle=o(r)\qquad(r\downarrow0). \tag{6.1}
$$

**By Track 162 Thm 8 and (25), Lemma GD is equivalent to Milestone 1.** In words: given that $y$ is on the basin boundary, the local affine-invariant shape on one side must not know, to relative precision $o(r^{1-A})$, which side is macroscopically ahead. Here $r^A$ is the size of the boundary event.

Three facts locate the difficulty.

1. **The unweighted bias vanishes exactly for two sources.** Parabolic shear makes the law of $D_{0,1}(z,y+\cdot)$ equal to that of $D_{0,1}(0,\cdot)$ plus an affine function. So $\mathbb E f(u)=\mathbb E f(v)$ and $\mathbb E J_0=0$. The proof breaks down for $F_{\sin}$ and for C2, as required. The leading term is then a pure covariance, $\mathbb E[\rho(g_0)J_0]=\mathrm{Cov}(\rho(g_0),J_0)$. For reflection-even $F$ and $y$ on the perpendicular bisector, at equal prices, reflection exchanges the branches. The covariance then also vanishes for even $\rho$, and only the part odd in the gap survives.

2. **Bounding $|J_0|$ by the boundary event cannot suffice.** For $z_\pm=\pm e_1$, shear gives $\mathbb E[g(re_1)-g(0)]=2r$, up to sign. Increments of $g$ over distance $r$ have all moments $O(r^\alpha(\log1/r)^C)$. Hölder therefore gives, for each $\eta>0$,
$$
\mathbb P(g\text{ is nonconstant on }B_r)\ge c_\eta\,r^{1-\alpha+\eta}=c_\eta\,r^{\gamma+\eta}. \tag{6.2}
$$
So the boundary event has $A\le\gamma=11/18<1$. The signed cancellation must supply an additional exponent of at least $1-A\ge\alpha=7/18$.

3. **The smallest open case is two wells.** Let $\phi_r(c,y)$ be the mean of $F$ at scale $r$ about $y$ for the profile $\min(D(-e_1,\cdot),\,c+D(e_1,\cdot))$. Is $\int\!\!\int\psi(y)\rho'(c)\phi_r(c,y)\,dc\,dy=o(r)$? That is, does the one-point mean forget the second well at rate better than $r$? This is **necessary** for Milestone 1. It is not known to be sufficient: Track 162 Thm 8 uses all finite lists, through deletion of exposed sites.

**What would close it.** A quantitative decoupling of $\sigma(g_0)$ from the terminal slab of duration $r^{z\theta}$, conditional on the basin-boundary event and with total error $o(r)$ in (6.1). Unconditional mixing is not enough, since conditioning costs $r^{-A}$. The centering also has to use shear, because C2 satisfies all the geometric inputs.

---

## 7. Summary for the campaign

1. **Milestone 1 is open.** The two-copy annulus integral is equivalent to it test by test (Theorem A), so the annulus is not a smaller problem.
2. **Usable gains:** the repaired form of Track 216 Thm 2.2(2); the power-or-bounded-below dichotomy, so that $\liminf$ along one sparse sequence of scales suffices; and the single generic test of Corollary B.
3. **Retire** "coalesced basins force negative correlation" and "$F_{\cos}$ must fail at $d=1$".
4. **Target** Lemma GD. The two-well case in §6(3) is the first honest test, and it can be simulated directly.

**Reproducibility.** `track228/radial_anova.py` (seed 22819, 16 chunks of 10 pairs), `track228/analyze.py`, `track228/analyze2.py`, data in `track228/radial.npz`. Single core, low priority. No file in the `FPP-3d` tree was modified by this track. The proofs here were checked by the author only and have not been independently refereed.
