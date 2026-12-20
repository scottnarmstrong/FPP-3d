# Track 245 · Hostile audit of Track 233 and an independent attack on $\kappa_-=\kappa_+$

Round 20 · Front 1 cross-family flagship · 20 December 2026 · `Claude Fable 5.2 (xhigh)`, `claude-2`

**Status of this document.** This is a referee report plus a research note. Nothing here is formally verified. Every verdict in Part I is the result of my own line-by-line re-derivation of Track 233 (two full passes), relative to the inputs that Track 233 itself declares: the continuum hypotheses of Track 159 §1 and the cited results of Tracks 159, 176 and 193. I opened those three tracks at the exact displays that Track 233 uses and checked that each is used as stated; I did not re-audit their proofs. The equality $\kappa_-=\kappa_+$ is **not** proved in this report.

## Bottom line

1. **Track 233 survives a hostile audit.** Of its 24 numbered results, 16 are `PASS` and 8 are `PASS-WITH-MINOR-FIXES`; none is `SPLIT` or `GAP-FOUND`. The 13 repairs F-1 to F-13 are given verbatim and need no new idea. Everything stays conditional on Track 159 §1 and on five imported results that I did not re-derive (I.14, item L-7). The Master Verdict Table is I.18.
2. **The fusion with `ties.tex` is reduced to one question.** In stationarity, on the ladder of Theorem 22, the mixing hypothesis of `ties.tex` is equivalent to the absence of marked eigenvalues with $2^{-(\beta-\alpha)}\le|\lambda|<1$, and a single vanishing subsequence of a nonnegative two-copy number certifies it (Theorems B.2, B.3). That rate is the same thing as independence of the record at the winner from position and score, in variation (Theorem B.4). On spaces closed in $L^p$ the rate is impossible (Proposition B.1). **The exclusion of the slow eigenvalues is not proved.**
3. **The determinant of `changing.tex` and the determinant of Track 233 are not dual as stated.** Because a saving is a positive part of the score, the measurement of `changing.tex` carries terms of order $\mu^2,\mu^3,\mu^4$ proportional to the level derivatives of $w$, all larger than $h$. Under any marked gap better than $2^{-2\alpha}$, in particular under the target (51) of Track 233, the three-column determinant is an explicit nonzero multiple of $h^{5\kappa}$, so the hypothesis (det) fails (Theorem B.7; stated for savings truncated to a ball of offsets, with three scope points listed in II.2.3). After that ladder is subtracted the two determinants express the same rank-one statement (Corollary B.8). This reading of `changing.tex` is the claim of this report that most needs an independent check.
4. **$\kappa_-=\kappa_+$ remains open.** Nothing here proves simplicity at $\lambda_*=2^{-\beta}$, and nothing here treats a minimization constrained at the middle plane.

Three numerical checks of algebra, each run on a single core, support Lemma 16, identity (65) and the ladder (I.17, II.3). They are not evidence about the percolation model.

---

# PART I — Audit of Track 233, results 1–24

## I.0 Standard of the audit

**Verdict scale.**

| Verdict | Meaning |
|:--|:--|
| `PASS` | Statement and proof are correct as written, relative to the declared inputs. |
| `PASS-WITH-MINOR-FIXES` | Statement is correct and the proof is correct in substance, but a referee would require the listed insertions or rewordings. No new idea is needed. |
| `SPLIT` | Part of the statement is proved and part is not. |
| `GAP-FOUND` | A step fails or is missing, and the statement does not follow from what is written. |

**What "conditional" means below.** Track 233 is conditional by its own declaration (its §1 and §15). A `PASS` here never upgrades an input. The inputs that carry real weight are listed where they enter, and collected in I.16.

**Upstream displays that I opened and compared against their use.**

| Source | Displays opened | Where Track 233 uses them |
|:--|:--|:--|
| Track 159 | §1 inputs and (1); Thm 2.1 and (3); §3.1 packing with (6), (7); Thm 3.1; Thm 4.2; (20); Thm 7.1 with (32)–(34) | Lemmas 4, 5, 12; Prop 13; Thm 11 (unit-modulus term); Thm 19 Step 2 |
| Track 176 | Thm 2; Lemma 4; Thm 5; Lemma 10; Thm 11 with (13), (16)–(18); Thms 16–17; Thms 25–27 | identity (1); Thms 1, 3, 10; display (16) |
| Track 193 | (59)–(62), Thm 20 and its proof | Thm 7, paragraph "Local laws" |

**Notation.** As in Track 233: $1/5<\kappa<1/4$, $\xi=(1+\kappa)/2$, $\alpha=\kappa/\xi$, $z=1/\xi$, $\gamma=1-\alpha$, $\beta=2\gamma=z-\alpha$, $\lambda_*=2^{-\beta}$. At $\kappa=7/29$: $(\alpha,\gamma,\beta,z)=(7,11,22,29)/18$. Displays of Track 233 are cited as (1)–(65). My own displays are numbered (A.1), (A.2), … in Part I and (B.1), … in Part II. Repairs are numbered F-1, F-2, ….

**A structural remark that removes an apparent paradox.** Track 176 Theorem 25 shows that the unmarked operator $P_b$ has a continuum of eigenvalues $b^{-d}$, $\beta-\tfrac12<\Re d<z$, on the full two-face space. Track 233 Theorem 11 claims a finite exponential-polynomial expansion to every depth. These do not conflict. The model to keep in mind is the backward shift $S^*$ on $\ell^2$: every $|\lambda|<1$ is an eigenvalue, with eigenvector $(1,\lambda,\lambda^2,\dots)$, yet $S^{*n}e_k=0$ for $n>k$ on every finitely supported vector. The eigenvectors of Track 176 Theorem 25 are integrals over arbitrarily large radii of the two faces (the analogue of $(1,\lambda,\lambda^2,\dots)$). Theorem 11 concerns predictions of **bounded-window** observations in the **sup** norm (the analogue of finitely supported vectors). I checked that every step of §§7–9 uses the bounded window, and that none of them would survive on a space containing the Track 176 vectors. This is consistent and is exactly as Theorem 11 states its scope.

---

## I.1 Section 1 of Track 233: the two operators and identity (1)

Identity (1), $JK_bF=P_bJF$, $K_bK_{b'}=K_{bb'}$, is an input to everything. I checked it against Track 176 Theorem 5 (exchange of the two fillings): after forgetting the mark one may sample the annulus in the original coordinates and then the winner by an ordinary fill of the inner gap; averaging a rooted test over that last winner is the projection $J$ at the inner scale, because a fresh fill followed by rooting has the through marginal. The semigroup law is the tower property for nested disintegrations in Track 159 (20). Both are correct as used. The warning after (2), that $P_bc=b^{-\beta}c$ does not give $K_bc=b^{-\beta}c$, is correct and is respected in all later sections.

---

## I.2 Section 2: Theorem 1

### Theorem 1 (pinning by a sequence) — `PASS`

*Claim.* If centered $K^n$ is rank one to order $2^{-n(\beta+\delta)}$ on a normed class $\mathcal B$, with leading term $\lambda^n\ell(F)u$, and if there are $F_L\in\mathcal B$ of polynomial cost $L^D$ whose projections approximate $C_{(-1,1)}(f)$ to $L^{-P}$ for arbitrarily large $P$, then $\lambda=\lambda_*$ and $Ju$ is a nonzero multiple of $c$.

*Re-derivation.* Put $L=2^{\lfloor\eta n\rfloor}$ with $\eta D<\delta$ and $\eta P>\beta$. Applying $J$ to (4) and using (1), (5), (6),
$$
 \lambda^n\ell(F_L)\,Ju=\lambda_*^n\big(c+O(h_n^2)\big)+O(2^{-\eta Pn})+O(2^{-n(\beta+\delta-\eta D)}) . \tag{A.1}
$$
Dividing by $\lambda_*^n$, the vectors $w_n=(\lambda/\lambda_*)^n\ell(F_L)Ju$ converge to $c$ in $L^2$. The same $F_L$ at time $n+1$ gives $(\lambda/\lambda_*)w_n\to c$. Since $c\neq0$, $\lambda=\lambda_*$; since each $w_n$ is a multiple of $Ju$ and the line through $Ju$ is closed, $c$ is a nonzero multiple of $Ju$.

*Hostile points checked.*

1. The functional $\ell$ need not be bounded and $\ell(F_L)$ may vary with $L$. The two-time comparison uses the **same** $F_L$, so this is harmless. The remark after the proof says exactly this.
2. Display (6) needs $P_b[c_{(-1,1)}(s)]=b^{-\beta}c_{(-1,1)}(hs)$, which is Track 176 Theorems 16–17 with $h^{1-\kappa}=b^{-z(1-\kappa)}=b^{-\beta}$. I re-checked the exponent: $z(1-\kappa)=2(1-\kappa)/(1+\kappa)=2\gamma$.
3. The error $O(h_n^2)$ in (6) is stronger than needed. The proof uses only $o(1)$, so no smoothness of $s\mapsto c_{(-1,1)}(s)$ beyond continuity in $L^2$ at $s=0$ is required for the conclusion. Evenness of $f$ is used only for the stated quadratic rate.
4. The case $\lambda=0$ is excluded automatically, since then $w_n=0$.
5. The alternative regime "$\beta/P<\delta/D$" stated after the proof is the exact condition for the existence of $\eta$.

No repair is needed.

---

## I.3 Section 3: Lemma 2 and Theorem 3 (hotspot 1, first half)

### Lemma 2 (separate lines) — `PASS`

*Re-derivation of (8).* With $\int f=1$, $\int f''=0$, $\int sf''=0$, $\int s^2f''=2$ and $\int f\,dX=-\int f'X\,ds$:
$$
 B_l-B_0=v\cdot\!\int f'X+\tfrac12|v|^2-\tfrac14\!\int f''\,|m+sv|^2+\tfrac12\!\int f''\,X\cdot(m+sv)
 =\tfrac12\!\int\big[mf''+v\,(2f'+sf'')\big]\cdot X ,
$$
because $\tfrac14\int f''|m+sv|^2=\tfrac14|v|^2\int s^2f''=\tfrac12|v|^2$. Since $(sf)''=2f'+sf''$, this is (8).

*Re-derivation of (9).* Displacing array $i$ alone by $\epsilon u$ with $u$ piecewise linear and vanishing with its slopes near both ends of $I$ leaves the law of that array unchanged (a shear on each interval of constant slope, with independent time slabs) and leaves endpoints and end prices unchanged. The old optimum becomes a trial of the displaced array with cost changed by $\mathbf 1_{\{g=i\}}[-\epsilon\int X\cdot du'+\tfrac12\epsilon^2\int|u'|^2]$, where $du'$ is the atomic measure of slope jumps. Equality of the two mean minima and both signs of $\epsilon$ give $\mathbb E[\mathbf 1_{\{g=i\}}\int X\cdot du']=0$. Tent functions give the three-point affine relation for $s\mapsto\mathbb E[\mathbf 1_{\{g=i\}}X(s)]$ on every closed subinterval, hence affinity on $I$. Two integrations by parts against $f''$ and $(sf)''$ (compact support in $I$) annihilate affine functions, and (8) gives (9).

*Hostile points checked.* (i) The lines $l_i$ must be fixed before the arrays are drawn; the lemma says so, and Theorem 3 Step 4 supplies exactly this. (ii) Integrability of $\mathbf 1_{\{g=i\}}X(s)$ follows from compact endpoint sets and the correction bound. (iii) The argument does not need $\mathbb E[\mathbf 1_{\{g=i\}}X(s)]$ to be the same affine function for different $i$.

### Theorem 3 (bounded observations of the winning group) — `PASS-WITH-MINOR-FIXES`

*Claim.* With $T,d,R$ logarithmic powers in $L$, the clipped statistic $B^{[L]}$ built from the line rule (11) satisfies (12), and $F_L$ in (13) satisfies the second estimate of (5).

**Hotspot 1(a): is the local chain rule (11) seed-independent, with no circularity in $(R,d,T)$? Answer: yes.** I verified the following chain; items (iii)–(v) are the ones the text compresses.

Let $\mathcal D=\{D\le D_*+T\}$, $\mathcal D_2=\{D\le D_*+2T\}$, $V_{\max}$ the velocity bound on $\mathcal D_2$, and $\mu(m)=\min\{D(m',v'):|m'-m|\le 3R\}$ with unrestricted velocity (attained, by coercivity).

1. *Retained pairs lie in $\mathcal D_2$.* For a seed $(m_*,v_*)\in\mathcal D$ and $|m-m_*|\le R$, the seed is admissible in the minimum in (11), so a retained pair has $D\le T+D(m_*,v_*)\le D_*+2T$.
2. *The velocity cutoff in the retention range is vacuous.* On $\mathcal D_2$, $|v-v_*|\le 2V_{\max}<R$.
3. *The restricted minimum in (11) equals $\mu(m)$.* We have $\mu(m)\le D(m_*,v_*)\le D_*+T$, so a pair attaining $\mu(m)$ lies in $\mathcal D$, has velocity within $2V_{\max}<R$ of $v_*$, and is admissible in (11).
4. *Local rule = intrinsic rule in the seed ball.* Put $\mathcal R=\{(m,v)\in\mathcal D_2: D(m,v)\le T+\mu(m)\}$. By 1–3 the set retained from the seed is $\mathcal R\cap\{|m-m_*|\le R\}$. Every chain group of $\mathcal R$ is contained in a chain group of $\mathcal D_2$, whose diameter is at most $R/10$. Hence the group of the seed in $\mathcal R$ lies inside the seed ball, and equals the group computed by the local rule.
5. *All seeds of one $T$-group give the same group.* $\mathcal D\subset\mathcal R$ because $D\le D_*+T\le T+\mu(m)$. A chain group of $\mathcal D$ is therefore contained in one chain group of $\mathcal R$.

Thus every possible winner in a given group of $\mathcal D$ is assigned the same enclosing-ball centers $(m_g,v_g)$, which are functions of the prices alone. The order of choices is: $A$ and the coercivity ball; then $T$ (from the correction bound and $Q$); then the packing count for $2T$, which fixes $V_{\max}$ and the number of covering balls; then $d$ (larger than velocities and confinement widths); then $R$ (larger than $10V_{\max}$ and ten times the chain diameter $C(1+d)\times$ count); then $U$. The packing count depends on $T$ only. **There is no circularity.**

*Other checks.* (a) Groups of $\mathcal D$ are finitely many, compact and at mutual midpoint distance at least $d$, because links are strict. (b) The replacement by independent full arrays in Step 3 uses independence of actions confined to disjoint tubes of radius $d/3$, and is applied with tubes fixed by the prices, never by conditioning on a motion event. (c) Lemma 2 is applied to the independent experiment before clipping, then clipping is paid by Cauchy–Schwarz. (d) The radius of price queries is $4R+tR$ about the chord endpoints (retention range $R+tR$, comparison range $4R+tR$), which matters in Theorem 17. (e) The final projection step: $J$ of the uncentered (13) is the annular expectation of $\mathbb E_{\rm fill\ I}B^{[L]}$ by the exchange at the outer gap; the annular expectation of $C_I(f;p_t)$ is $C_{(-1,1)}(f)$ by Track 176 (16); Jensen is legitimate because the error in (12) is translation invariant and the re-rooted inner pair has the through marginal.

*Repairs.*

* **F-1** (Step 4). Replace
 > "Moreover in computing the minimum in (11) any improving comparison below the seed value is in $\mathcal D$ and hence available in velocity."

 with
 > "Moreover the minimum in (11) equals $\mu(m)=\min\{D(m',v'):|m'-m|\le3R\}$ with unrestricted velocity. Indeed $\mu(m)\le D(m_*,v_*)\le D_*+T$ since $|m_*-m|\le R$, so a pair attaining $\mu(m)$ is in $\mathcal D$, its velocity is within $2V_{\max}<R$ of $v_*$, and it is admitted in (11)."

* **F-2** (Step 4, second paragraph). After
 > "More explicitly, on the full $2T$ sublevel impose (11) with unrestricted comparison velocities and no seed restriction on $m$."

 insert
 > "That is, let $\mathcal R=\{(m,v):D(m,v)\le D_*+2T,\ D(m,v)\le T+\mu(m)\}$ and form its groups by the same links. Then $\mathcal D\subset\mathcal R$, and for every seed in $\mathcal D$ the set retained by (11) is $\mathcal R\cap\{|m-m_*|\le R\}$."

* **F-3** (statement). After (12) add: "The norm in (12) is taken with $p_t$ distributed as the through marginal at $\pm t$ in its own rooted frame."

---

## I.4 Section 4: Lemmas 4 and 5, the version of the conditional law, display (16)

### Lemma 4 (an available separating annulus) — `PASS-WITH-MINOR-FIXES`

*Claim.* For good prices the ordinary fill, for records with $Z\in B_2$, can be replaced up to $C_QN^{-Q}$ in variation by a local experiment at some radius $r\le R_N$ together with one independent far score, and (14) holds.

*Checks.*

1. *Additive widths.* The excluded radii are the $10w$-neighborhoods of the norms of logarithmically many covering centers; their total length is a logarithmic power, so a longer logarithmic interval contains a free $r$. No multiplicative iteration occurs, and the same $r$ serves two prices by excluding both families. Correct.
2. *Why a fixed radius cannot be used.* The opening sentence of §4.1 is right: a gap at a specified radius fails with a power of that radius only. The lemma avoids this by letting $r$ depend on the pair of prices; the test never needs $r$ as an argument.
3. *Independence.* The local experiment is confined inside $B_{r+2w}$ and the far trip outside $B_{r+5w}$. The cut is deterministic given the prices. Independence is asserted for confined actions, not conditionally on the motion event. Correct.
4. *Display (14).* For $y\le Y$ every middle site of score at most $y$ lies in the deterministic set $\{H+G\le(1+\log N)^{C_1}\}$, whose covering centers avoid $[r-10w,r+10w]$. Hence $\{\inf_{|x|\ge2}>y\}$ is, up to $O(N^{-Q})$, the intersection of the local constrained survival event and the far survival event, which are independent. This is (14).
5. *Uniformity in the price.* The field events used have probabilities independent of $p$, because in an ordinary fill the field is independent of the prices and the region tested is a fixed polynomial ball. So the failure bound is conditional on each $p\in\mathcal G_N$, as the lemma needs.

*Repair.*

* **F-4** (statement, second bullet). Replace
 > "Independently draw one far score with survival $a(y)$. Keep the report just when the far score exceeds $M_l$."

 with
 > "Independently draw one far score, namely the least score of a trip with middle site of norm at least $r+8w$ confined outside $B_{r+5w}$ (possibly $+\infty$), where $w$ is the width fixed in the proof. Its survival function is $a(y)=a(y;p,r)$. Keep the report just when the far score exceeds $M_l$."

 The far score is currently defined only inside the proof, while (14) and Theorem 7 use $a$ as a function of the price.

### Lemma 5 (regularity in the mark) — `PASS`

*Checks.* (15) follows from Track 159 Theorem 2.1 with large parameter $(N')^\nu$ and $N'\asymp|d|^{-1}\ge N$; it is therefore valid for $|d|\le N^{-1}$, which is what the Fourier step uses. With $k=7$ and $d=\omega/|\omega|^2$ the transform is $O(|\omega|^{-13/2})$ for $|\omega|\ge CN$. In dimension two, $\int_{|\omega|\ge CN}|\omega|\cdot|\omega|^{-13/2}d\omega<\infty$ and the low frequencies contribute $O(N^3)$ to the derivative, so the stated $CN^4$ is safe. The requirement $p\in\bigcap_{N'\ge N}\mathcal G_{N'}$ is stated and is what makes the translated experiments comparable at every $N'$. The far scalar is not translated, which is correct since it is independent of the local experiment.

### §4.3 and display (16) — correct

The refill identity gives $\Pi\{\rho_p(0)\le u\}=\mathbb E_\Pi\int\mathbf 1_{\{\rho_p(x)\le u\}}\rho_p(x)\,dx$ once $\rho_{\tau_xp}(0)=\rho_p(x)$, which holds for the versions fixed in §4.3. The split at radius $R$ and Track 176 Lemma 4 give $\pi R^2u+CR^{-c_0}$, and $R=u^{-1/(2+c_0)}$ balances the two terms. The paragraph correctly refuses to evaluate an almost-everywhere disintegration at a deterministic mark.

---

## I.5 Section 5: Lemma 6 and Theorem 7 (hotspot 2, first half)

### Lemma 6 (admissible stationary weight) — `PASS`

With $T=(K+P_S)/2$ and $W=\sum_n2^{-n}T^ng$: $TW=2(W-g)\le2W$, hence $KW\le2TW\le4W$ and $P_SW\le4W$; $\Pi W=2\Pi g$ by stationarity of both kernels; Jensen with the concave power $r/M_*\le1$ gives $KV^r\le4^{r/M_*}V^r$. The moment condition $M_*/s<c_0/(2+c_0)$ is exactly what (16) needs for $\rho_p(0)^{-1/s}\in L^{M_*}$. Correct. The lemma claims bounded propagation only, and no drift.

### Theorem 7 (local marked observations with arbitrary competing wells) — `PASS-WITH-MINOR-FIXES`

**Hotspot 2(a): is (22) airtight without any lower-tail assumption? Answer: yes.** Here is the complete argument. Under the local law $\mu_1$ let $M^c$ be the least local score with middle site in $\{|x|\ge2\}$, so $B_1(y)=\mu_1\{M^c>y\}$ is nonincreasing and right continuous. On $\{|Z_l|<1\}$ one has $M^c>M_l$ almost surely, by uniqueness of the middle winner. The set $S_\tau=\{y:B_1(y)<\tau\}$ is an upper ray. If $S_\tau=[y_\tau,\infty)$ then
$$
 \{|Z_l|<1,\ M_l\in S_\tau\}\subset\{M^c>M_l\ge y_\tau\}\subset\{M^c>y_\tau\},
$$
of probability $B_1(y_\tau)<\tau$. If $S_\tau=(y_\tau,\infty)$, apply this at $y_k\downarrow y_\tau$ and use monotone convergence to get at most $\tau$. Nothing about the lower tail of the competitors is used. The argument is in fact doubly protected: the trivial inequality $M^c\ge M_l$ together with absence of atoms of $M^c$ (proved in §7.1 from Track 159 Theorem 2.1) gives the same conclusion without uniqueness of the winner.

*Remaining arithmetic, all re-derived.*

* (20): the $j$th term of (17) gives $\|p-p'\|_{B_{2^j}}\le2^{j(\alpha+s_0s)}d^s$ whenever $(2^{s_0j}d)^s<1$; with $d<2/N$ and $2^j$ logarithmic this is below $N^{-0.98s}$.
* "Local laws": with $n=\lfloor\epsilon s\log_2N\rfloor$ the bound is $C2^{Cn}N^{-0.98s}+(C2^{-cn})^{k_0}+O(N^{-Q})$; $C\epsilon<0.08$ gives $N^{-0.9s}$ for the first term and $c\epsilon k_0>1$ gives $N^{-s}$ for the second. I compared this with Track 193 (59) and the block argument for its (60): (59) is a statement for **one** input face, an unconditioned law, restricted start and end balls of radius at most $n^H$, and an arbitrary bounded Borel test of the output. Each of the two outer slabs is exactly such an experiment, logarithmic apertures at $N$ are below $n^H$, and the two faces are independent, so the two bounds add. This is a legitimate use. It also respects the limitation recorded in Track 209 (Theorem 20 of Track 193 concerns unconditioned one-face laws): the conditioning on the mark is done afterwards, by the density ratio.
* (21): from $|u-v|\le(u+v)\min(1,|\log u-\log v|)$, the bound $\min(1,|\log F_1-\log F_2|)\le e(y)$ implied by (17), (14), and $|B_1-B_2|\le CN^{-0.8s}$.
* (23)–(24): $\tau=N^{-0.4s}$, $\epsilon=N^{-s/8}$ give $N^{-0.4s}\epsilon^{-2}=N^{-0.15s}$ and Lemma 5 gives $N^{4-s/8}$. The density lower bound $\rho>N^{-s/64}$ follows from $V\ge\rho^{-1/s}$ and $V^{64}\le V^{\gamma_1}<1/d\le N$. After division the errors are $N^{-0.134s}$ and $N^{4-0.109s}$, both $O(N^{-1})$ for $s\ge100$.
* Normalization: with $\rho_1\ge\rho_2$ and $|I_2|\le\rho_2$, $|I_1/\rho_1-I_2/\rho_2|\le(|I_1-I_2|+|\rho_1-\rho_2|)/\rho_1$. Dividing by the larger density is correct.
* The cases $d(V^{\gamma_1}+V'^{\gamma_1})\ge1$ and $d>L^{-1}$ are covered by the trivial bound; this is where the factor $L^2$ in (19) comes from ($U\le C_PL$ times $L$).

*Repairs.*

* **F-5** (after (22)). Replace
 > "Indeed, the set of scores with $B_1(y)<\tau$ is an upper ray. For every $y$ in it the probability of $|Z_l|<1$ and $M_l\ge y$ is at most $B_1(y)$. Take its left endpoint if included, or a decreasing sequence otherwise."

 with
 > "Indeed, write $M^c$ for the least local score with middle site in $|x|\ge2$, so that $B_1(y)=\mu_1\{M^c>y\}$ and $M^c>M_l$ almost surely on $\{|Z_l|<1\}$. The set of scores with $B_1(y)<\tau$ is an upper ray. For every $y$ in it, $\{|Z_l|<1,\ M_l\ge y\}\subset\{M^c>y\}$ has probability at most $B_1(y)<\tau$. Take $y$ to be its left endpoint if included, or a decreasing sequence and monotone convergence otherwise."

* **F-6** ("Local laws"). After "use Track 193 (59) and the proof of (60)" insert: "applied separately to each outer slab, which has one input face and an unconditioned law; the logarithmic apertures at $N$ are at most $n^H$ for the mesh index $n$ chosen below."

---

## I.6 Section 6: Corollary 8, Proposition 9, Theorem 10 (hotspot 2, second half)

### Corollary 8 (stationary calibration on the modified ladder) — `PASS`

On a fiber of $S$ the numerator of (25) is $F(p)-F(p')$, so (19) bounds the fiber seminorm by $C_PL^2$ and the scalar part is at most $2U$. Hence (5) holds with $D=2$. Invariance of the representative under (3), rotations and reversal is inherited from the finite experiment through mark-ball ratios. The conclusion is conditional in form ("if (4) holds in this norm"), and the proof is complete for that conditional statement. The quantitative remark that the prediction norm on the invariant unit ball is at least $c_\epsilon2^{-n(\beta+\epsilon)}$ follows from (1), (5), (6) alone, as stated.

### Proposition 9 (no nonconstant pointwise shear-invariant function of the separated-face scalar) — `PASS`

For a test reading $B_R$ and a velocity with $t|a|>2R$, the sheared pair restricted to $B_R$ reads $H$ on $B_R+ta$ and $G$ on $B_R-ta$, disjoint from $B_R$. Two arbitrary data sets can therefore be prescribed simultaneously and extended continuously with sublinear growth, and invariance equates their values. The scalar (26) takes every real value. **This is 100% solid.** Its scope must be read as written: it is about *literal pointwise* invariance of *fixed-window* formulas on the class obtained from coercive sublinear pairs by (3). It does not obstruct scalars that are conditional expectations such as (13), as the text says.

### Theorem 10 (two independent responses) — `PASS`

*Re-derivation.* Let $G_L$ be the centered conditional expectation of the clipped $\int f\,dA$. Then $\|JG_L-A_f^J\|_2\le C_PL^{-P}$ and, by Theorem 7, both $F_L$ and $G_L$ cost at most $C_PL^2$ at level one. With $L=2^{\lfloor\eta n\rfloor}$, $2\eta<\epsilon$, $\eta P>\beta$: $\lambda_*^{-n}JK^nF_L\to c$ and $\lambda_*^{-n}JK^nG_L\to a_0$. For a map $\mathcal N$ of rank at most one choose $(x,y)$ with $|x|^2+|y|^2=1$ and $\mathcal N(xF_L+yG_L)=0$. Then
$$
 \|(K^n-\mathcal N)(xF_L+yG_L)\|_2\ \ge\ \|JK^n(xF_L+yG_L)\|_2\ \ge\ \lambda_*^n\big(\min_{|x|^2+|y|^2=1}\|xc+ya_0\|_2-o(1)\big),
$$
while the level-one norm of $xF_L+yG_L$ is at most $C_P2^{2\eta n+1}$. The minimum is positive because $c$ and $a_0$ are linearly independent; I confirmed this input in Track 176 (after its Theorem 17: in the rotation-invariant sector $\mathrm{tr}\,q$ and $c$ are independent eigenfunctions). The lower bound $c_\epsilon2^{-n(\beta+\epsilon)}$ follows, also for complex coefficients. **This is 100% solid** relative to Theorem 7 and Track 176 Theorems 16–17.

*Scope note for the ledger.* Theorem 10 is a statement on the full rotation- and reversal-even space, where the uncorrected action is an admissible test. It says nothing about the shear-invariant class $\mathcal H$ of §10, where $\int f\,dA$ is not available. It therefore does not bear on $\dim E=1$ in Theorem 18.

---

## I.7 Sections 7–8: Lemma 12, Proposition 13, Theorem 14 (hotspot 3, highest risk)

I spent the largest share of the audit here. I did not find an error. The proofs are dense, and three insertions are needed for a referee to follow the logic without reconstructing it.

### Lemma 12 (cut and first failure) — `PASS-WITH-MINOR-FIXES`

**Step 1, uniform case: are high moments of arbitrary prices avoided? Yes.** In the uniform case the input is a deterministic state with $R(p)\le b^\sigma$. Everything random is a fresh field. I checked each conclusion against that standard.

* *Polynomial aperture.* From (29), the zero trial and the simultaneous correction bound (Track 159 (1)).
* *Velocities.* The full kinetic term minus the allowance in (29) leaves $|x-y|^2/8$, so full-chord displacement is $O(b^{\sigma/2}(1+\log b)^C)$ even at a large absolute location. Its contribution to motion at the central slab in $h$ units is velocity times $h^{1-\xi}=b^{-\gamma}$ (I verified $z(1-\xi)=\gamma$). With $\sigma=\gamma/100$ this is negligible, also at scale $Lh$ for $L$ a small power of $b$.
* *Packing.* This is the load-bearing import. Track 159 §3.1 proves the tile count by the relative interval bound (6), **conditionally on everything outside the central slab**, hence uniformly in the exterior prices. Its hypotheses are (i) polynomially many regions of polynomial diameter at $L$ and (ii) displacement over $[-Lh,Lh]$ at most a logarithmic multiple of $w(Lh)$, used by intersection. Both were just verified for arbitrary states with $R(p)\le b^\sigma$. Reliability is an arbitrary power of $L=b^{\epsilon}$, hence of $b$. The count is of unit tiles; the *diameter* of the near set is not logarithmic with that reliability, and the lemma never claims it is. That is why a list of several separated groups is needed.
* *Transfer to the deterministic score (34).* The properties of $D_q$ are properties of the outer slabs. If $\mathcal O$ is the event that the outer data violate them and $\mathcal I$ the event that an independent inner sample has good correction bounds, then on $\mathcal O\cap\mathcal I$ the full sample violates the packing conclusion, so $\mathbb P(\mathcal O)\,\mathbb P(\mathcal I)\le\mathbb P(\text{packing fails})$. This is an inclusion of events and uses no conditioning of the later true filling. Correct.
* *Oscillation.* Obtained only within a logarithmic distance of candidates, by reconnecting an arm of a near-optimal path. No modulus of the arbitrary input price is used.

**Step 2: order of quantifiers. No circularity.** The order is: polynomial location bounds; logarithmic bounds on the sum of future corrections (35) on that aperture; slack $T$; Step 1 estimates at slack $T$; merging width (above candidate displacement and path motion, with room for disjoint tubes); diameter (count times width); oscillation at that diameter and the size bound of list states. The slack is chosen before any diameter of a merged group is known and does not depend on it.

One point deserves a sentence that the text does not give. A *losing* copy may have its own winner at slack up to $T+2\times$(correction), outside the range where the tube confinement was verified. This is harmless: any copy path whose copy-score is at most the true minimum has deterministic score within twice the correction bound of $\min D_q$, hence is a slack-$T$ candidate, hence stays in its tube and is a path of the true field with the same score. So no copy can undercut the true minimum, and the list winner is the true winner. See F-8.

**Step 3: is the first failure a stopping time, with uncontaminated futures? Yes.** The test attached to piece $i$ examines only the fields of piece $i$ (the true field and the copies). The event "first failure at piece $i$" is therefore measurable with respect to the cut data and pieces $1,\dots,i$. Conditionally on that history, (a) the true field inside depth $k+i$ is ordinary, so the true continuation is exactly (33) applied to $f_{n-k-i}$; (b) each copy is the confined data of the true field in its own tube plus an independent completion, tubes are disjoint, so copies are mutually independent with ordinary marginals, in every piece; (c) the couplings in successive pieces are independent. No future piece has been tested at a failure. The lemma does not need independence between the true experiment and the list, and does not claim it.

*Exponents.* The sum of (35) over pieces is $\sum_i2^{-i\alpha}(1+k+i)^C\le C(1+k)^C$, logarithmic in $b$ uniformly in the number of pieces. Part 3 follows from (32) applied to the true state at depth $k+i$ and to each copy started at logarithmic size; I re-checked the kinetic bookkeeping of (32): the two incoming terms of duration $\tau=1-h$ and the inner allowance $|x'-y'|^2/(8h)$ combine to effective duration $2\tau+4h=2+2h<4$, which leaves a fixed fraction after paying the $-|x-y|^2/8$ of (29).

*Repairs.*

* **F-7** (Step 1). Replace
 > "They can be certified by a successful auxiliary ordinary inner sample, so the bound for failure of those properties is also a bound on the outer marginal."

 with
 > "They can be certified by a successful auxiliary ordinary inner sample: if $\mathcal O$ is the event that the outer slabs violate them and $\mathcal I$ the event that an independent inner sample satisfies the correction bounds, then the full sample violates the packing conclusion on $\mathcal O\cap\mathcal I$, so $\mathbb P(\mathcal O)\le\mathbb P(\text{packing fails})/\mathbb P(\mathcal I)\le C_Qb^{-Q}$."

* **F-8** (Step 3, after "The two comparisons give the same minimum and winning path and the same queried prices."). Insert:
 > "A losing copy may have its own optimum outside the slack for which confinement was checked. This does not matter: a path of any copy with copy-score at most the true minimum has deterministic score (34) within twice the correction bound of $\min D_q$, so it is a candidate at slack $T$, stays in its tube, and is a path of the true field with the same score. Hence no copy undercuts the true minimum."

### Proposition 13 (compact list operator) — `PASS-WITH-MINOR-FIXES`

The proof has two halves and both are needed.

**(a) Finite uniform net in the input prices. Correct.** Compactness in the input cannot come from a Lipschitz bound in the sup norm, since the slice of states is not totally bounded. The proof uses the array representation of Track 159 at (32): at a fixed fine mesh, and up to an arbitrarily small variation error, the output prices on the query disk depend on the input price $H$ only through finitely many scalars of the form $\inf_x(H(x)+D_{\rm left}(x,i))$, each followed by an independent scalar completion with a density of bounded variation. With high probability the functions $D_{\rm left}(\cdot,i)$ lie in a compact set of continuous functions on the start disk; replacing them by a finite net $g_j$ changes each entering scalar by at most the net accuracy. The vector $(\inf(H+g_j))_j$ is bounded on the slice (below by (29), above by the zero trial at the anchor), so quantizing it gives a **finite Borel partition of all admissible inputs**, on each cell of which the entering scalars move by at most three accuracies and the output law moves by a bounded multiple of that in variation. Absolute levels are kept, as needed for the score. Different admissible sets (arbitrary finite unions of boxes) cause no difficulty because only the numbers $\inf(H+g_j)$ over the allowed starts enter. The two faces are independent, so their errors add.

**(b) Relative compactness in variation of the output measures at a fixed input. Correct, with one clarification.** Formula (36) is the right form because the list algorithm reads only the shifted prices and not the frame variables. Translating the average by a small three-vector $\delta$ and changing variables gives
$$
 \Big\|\mathsf t_\delta\!\int_{[0,1]^3}\!(\mathsf t_{(u,-v)})_*\Lambda(w)\,dw-\int_{[0,1]^3}\!(\mathsf t_{(u,-v)})_*\Lambda(w)\,dw\Big\|
 \le\big|[0,1]^3\triangle([0,1]^3+\delta)\big|\sup_w\|\Lambda(w)\|+\int\|\Lambda(w-\delta)-\Lambda(w)\|\,dw, \tag{A.2}
$$
with $\Lambda(w)=\int L_f(q)\mu_w(dq)$ and $\|\Lambda(w-\delta)-\Lambda(w)\|\le\sup_q\|L_f(q)\|\,\|\mu_{w-\delta}-\mu_w\|_{\rm TV}$. The dependence on $f$ is only through $\sup_q\|L_f(q)\|$, which is bounded on the unit ball of $\mathcal X_D$ at fixed $k$. So the translation modulus is **uniform in $f$**. With the fixed scaling and the clip to a bounded box, the Kolmogorov–Riesz criterion gives total boundedness. A finite net in $\mathcal X_D$ follows by taking one representative input per cell of (a).

*The clarification.* The list algorithm is exactly covariant under adding a constant to the first price. So the average over $v$ alone does nothing: the integrand of (36) does not depend on $v$. The regularity in the score variable comes from the continuity in variation of $\mu_w$ in $v$, that is, from the fact that the *level* of a price on a compact disk has a law that is smooth under addition of a constant (Track 159 Theorem 2.1). The frame in $u$ is genuinely needed, because the integer grid breaks translation covariance of the algorithm; (A.2) converts continuity of $w\mapsto\mu_w$ into translation continuity of the output without any covariance. The conclusion of the proposition is unaffected.

*Repair.*

* **F-9** (after the proof). Replace
 > "It is useful that (36) involves **three** randomized coordinates. Smoothing position only would leave the score measure uncontrolled. The auxiliary level $v$ changes no actual comparison and is removed after selection."

 with
 > "It is essential that $\mu_w$ is continuous in variation in all **three** coordinates of $w$. Continuity in $u$ alone would leave the score measure uncontrolled. The average over $u$ is needed because the grid of the list algorithm is not translation covariant. The algorithm is exactly covariant in the level, so the average over $v$ is a convenience; regularity in the score comes from Track 159 Theorem 2.1 for addition of a constant to a compact array, through the bound $\|\Lambda(w-\delta)-\Lambda(w)\|\le\sup_q\|L_f(q)\|\,\|\mu_{w-\delta}-\mu_w\|_{\rm TV}$."

### Theorem 14 (renewal with arbitrarily deep finite-rank expansion) — `PASS`

* *Exactness of (39).* On the coupling, $f_n(p)-(A_kf_{n-k})(p)$ is the expectation of the difference of the two outputs. It is zero on total success. The remaining events are disjoint: cut failure, first failure at piece $i\ge1$, terminal-strip failure. On each of the first two, conditional expectation given the exposed history replaces both outputs by linear images of $f_{n-k-i}$ (Step 3 above), which defines $B_{k,i}$ independently of $n$ and of the observable. The terminal difference goes into $e_n$. The expected output of the coupled list equals $A_kf_{n-k}$ because the copies are independent ordinary fields, independent of the cut data. Exact.
* *(37).* On the slice $k(p)=k>k_0$, $R(p)>2^{\sigma(k-1)}$; the output costs at most $\sum_iR(p_i)^D\le(1+k)^{C}$.
* *(38).* Cauchy–Schwarz with failure probability $C_Q(b2^i)^{-Q}$ and the moment bound of part 3 at order $2D$. The power $C_D$ does not depend on $Q$.
* *(40).* For $n<k(p)$, $R(p)>2^{\sigma n}$ gives $2^{-n\sigma D}$; the terminal term gives $2^{-nQ}$.
* *Order of constants.* $d_1>d_0$; $D$ with $\sigma D>d_1+2$; then $Q$ with $Q/2-C_D>d_1+2$; then $k_0$ (also beyond the threshold of Lemma 12 for that $Q$) so that $\|B(\zeta)\|<1/2$ on $|\zeta|\le2^{d_1}$. The polynomial prefactors $(1+k)^{C_Q}$ are harmless.
* *Convergence.* On $|\zeta|\le2^{d_1}$: $\sum_k2^{d_1k}\|A_k\|<\infty$, so $A(\zeta)$ is a norm limit of compact operators, analytic in the open disk of radius $2^{d_1}$, which is a neighborhood of $|\zeta|\le2^{d_0}$. $B(\zeta)$ and $e(\zeta)$ converge in operator norm.
* *Fredholm step.* $(I-B(\zeta))^{-1}A(\zeta)$ is an analytic family of compact operators on a connected domain, vanishing at $\zeta=0$. The analytic Fredholm theorem gives a meromorphic inverse with finite-rank principal parts. (41) holds near zero by (39) and continues.

No repair is needed. **Hotspot 3 verdict: no gap found in the quantifier order, the stopping-time structure, the uniform case, either half of compactness, or (39)–(41).**

---

## I.8 Section 9: Proposition 15, Lemma 16, completion of Theorem 11 (hotspot 4)

### Proposition 15 (stationary waiting times) — `PASS`

* The slices $\widehat k(p)=j$ have $R(p)\le2^{Aj}=b^A$, which is the stationary case of Lemma 12. The list term is bounded by $C_Q(1+j)^{C_Q}\,\Pi\{R>2^{A(j-1)}\}\le C(1+j)^C2^{-Ac(j-1)}$, summable against $2^{d_1j}$ because $Ac>d_1+2$. No compactness is needed for $H_j$, since the poles come from $f(\zeta)$ of Theorem 14 and $H(\zeta)$, $\widehat e(\zeta)$ are analytic.
* The failure terms use Cauchy–Schwarz in the whole initial law. Exceptional probabilities are estimated before restricting the starting marginal, so no inverse probability of the slice appears. This was the right thing to check and it is done correctly in Lemma 12, Step 1, stationary case.
* **The mark-return map (43): is there any division by $\rho_p(0)$? No.** The map sends a kernel $\omega$ to the measure $C\mapsto\int\Pi(dp)\int\mathbf 1_{\{\tau_zp\in C\}}\omega(p,dz,dy)$ and then to the density of its absolutely continuous part. It is linear, and its norm into $L^1(\Pi)$ is at most one because total variation does not increase under push-forward and under taking the absolutely continuous part. For $\omega=\widehat f_n$ the measure is $C\mapsto\mathbb E[B(\text{view about the new winner})\mathbf 1_{\{\tau_Zp\in C\}}]$, and the refill exchange says that $(\tau_Zp,\text{view})$ has the through law. So the measure is $\int_CT_nB\,d\Pi$. This is an identity between measures. No density is inverted.

### Lemma 16 ($L^1\to L^p$ bootstrap) — `PASS`

**Hotspot 4: is the exact-fit bootstrap (44) immune to Jordan blocks and closely spaced poles? Yes.** I reconstructed the proof.

1. Let $\chi(x)=\prod_\lambda(x-\lambda)^{l_\lambda+1}=x^r+\sum_{i<r}a_ix^i$. The fit $W^{[n]}$ interpolates $U_n,\dots,U_{n+r-1}$. Then $W^{[n+1]}-W^{[n]}$ vanishes at $j=n+1,\dots,n+r-1$, and at $j=n+r$ equals $U_{n+r}+\sum_{i<r}a_iU_{n+i}$. The recurrence annihilates the exact principal part, so this is $O(2^{-nD_0})$ in $L^1$, and it is bounded in $L^\infty$ by $(1+\sum|a_i|)\sup_n\|U_n\|$. Interpolation gives $O(2^{-nD_0/p})$ in $L^p$ operator norm.
2. The coefficients of $W^{[n+1]}-W^{[n]}$ in the basis $(j-n)^l\lambda^{j-n}$ are obtained by inverting **one fixed** $r\times r$ confluent Vandermonde matrix. Jordan blocks and nearly equal bases affect only the norm of that fixed inverse, a constant independent of $n$.
3. Conversion to the basis $j^l\lambda^j$ costs $C(1+n)^r|\lambda|^{-n}$, which is (44).
4. For $|\lambda|>2^{-d'}$ with $d<d'<D_0/p$ the series of differences converges geometrically, the limits are the $L^1$ coefficients (uniqueness of the fit and the $L^1$ remainder), and the tails cost $O((1+n)^{2r}2^{-nD_0/p})$ after multiplying by $n^l|\lambda|^n$. For $|\lambda|<2^{-d'}$ one sums forward from $n=0$ and obtains $C(1+n)^{2r+1}(|\lambda|^n+2^{-nD_0/p})$, strictly faster than $2^{-dn}$.

The role of arbitrary depth is exactly as the text says: one needs $D_0>pd$ in $L^1$ to conclude at depth $d$ in $L^p$. Interpolating individual eigenfunctions would not give this. Correct.

*Numerical sanity check.* I ran a small single-core check of steps 1–4 on a synthetic sequence with a Jordan block and two bases at relative distance $10^{-3}$ (I.17, Check 1). The fitted coefficients converge at the predicted rate.

### Theorem 11 (finite spectrum for bounded-window prediction) — `PASS-WITH-MINOR-FIXES`

Theorem 11 is the composition of Lemma 12, Proposition 13, Theorem 14, Proposition 15 and Lemma 16, and each link holds. The identification of the unit-modulus term is correct: $\|T_n\|_{\infty\to\infty}\le1$ excludes bases of modulus above one and polynomial growth on the unit circle, and convergence of $T_nB$ to the mean (Track 159 Theorems 3.1 and 4.2) excludes nonconstant unit phases by uniqueness of finite exponential polynomials.

The one weakness is expository but consequential. The **path-tube extension** (the last paragraph of §9: prices on disks of fixed radius about the selected path at countably many times in $[-t,t]$) is stated in six sentences after the proof. Theorem 17, and through it Theorems 18–24, apply Theorem 11 to exactly this extended observation $V$. I checked the sketch: every such query lies within the logarithmic enlargement of the winning chord by the motion bound of Lemma 12 Step 2, the two arms have duration at least $1-t$ in cut units, the queried arm pairs have deterministic score within the enlarged slack and therefore belong to the winning group, and conditional continuation keeps the query centers attached to the same winner. I believe it is correct. It should be a numbered statement.

*Repair.*

* **F-10**. Promote the paragraph beginning
 > "The estimates in this proof only used a fixed upper bound on the time extent of the inner record strictly below one, and a fixed spatial radius for its queries relative to the winner."

 to a numbered proposition ("Proposition 16a (path-tube observations)") with the statement: *"Theorem 11 holds for bounded Borel tests of the observation consisting of the path relative to $X(0)$ and its additive action on $[-t,t]$, together with the incoming prices at countably many times $s\in[-t,t]$ on closed disks of fixed radius centered at $X(s)$, each anchored at its center."* Its proof is the present paragraph plus the sentence: *"In Lemma 12, Step 2, the slack $T$ is taken to include the arm pairs of all these queries; the piece tests of Step 3 are simultaneous over the countable set of times because they are tests of the field on a polynomial aperture."*

---

## I.9 Section 10: Theorem 17 (hotspot 1, second half)

### Theorem 17 (a fixed invariant test and a genuine marked spectral value) — `PASS`

*Checks.*

1. *The class $\mathcal H$ and the map $U$.* The observation at one scale down uses the path on $[-t2^{-z},t2^{-z}]$ and prices at times $\pm t2^{-(j+1)z}$ on disks of half the radius about the path, all contained in $V$. So $UB$ is a function of $V$ with $\|UB\|_\infty\le\|B\|_\infty$; centering is preserved by dilation invariance of $\Pi$; a rescaled shear is a shear. (45) is the tower property.
2. *(46).* Comparing coefficients of $n^l\lambda^n$ in $KT_n=T_{n+1}$ gives $KU_{\lambda,l}=\lambda\sum_{j\ge l}\binom jlU_{\lambda,j}$; the same comparison in $T_nU=T_{n+1}$ gives $U_{\lambda,l}U=KU_{\lambda,l}$. By induction $U_{\lambda,0}U^n=\lambda^n\sum_jn^jU_{\lambda,j}$, so the retained part of $T_n$ is $\sum_\lambda U_{\lambda,0}U^n$ and the retained part of $JT_n$ is $D_0U^n=P_2^nD_0$.
3. *The test fits inside $V$.* A price query of (11) is within $(4+t)R$ of the chord endpoint on its own face, and the chord endpoints are $X(\pm t)$. After reduction by $2^{-j}$ with $2^j\ge(5+t)R$ the whole test reads prices on the unit disks about $X(\pm t2^{-jz})$, which belong to $V$ whatever the velocity. Anchoring each disk at its center is harmless because (10)–(11) are unchanged by adding separate constants to the two prices.
4. *(48).* $T_n$ applied to the reduced centered test is $K^{n+j}F_L$, so $JT_n$ of it is $\lambda_*^{n+j}(c+O(h_{n+j}^2))+O(L^{-P})$, and multiplication by $\lambda_*^{-j}$ gives (48).
5. *The limit.* With $L=2^n$, $2^j$ is polynomial in $n$, $\|B'_L\|_\infty$ is polynomial in $n$, the remainder of Theorem 11 is $O(2^{-n(\beta+\epsilon)})$ in operator norm, and $P>\beta+1$. Hence $\lambda_*^{-n}D_0U^nB'_L\to c$ in $L^2$.

**Hotspot 1(b): topology and boundedness in the closed-range step. No defect.** The range of $D_0$ is a finite-dimensional subspace of $L^2(\Pi)$. A finite-dimensional subspace of a normed space is closed, whatever the topology on the domain and whether or not $D_0$ is bounded. Since $c$ is an $L^2$ limit of elements of the range, $c$ is in the range, so $c=D_0B_*$ for some $B_*\in\mathcal H$. Elements of $\mathcal H$ are bounded by definition, so $B_*$ is bounded. Completeness of $\mathcal H$ is not used. Reality follows because $D_0$ commutes with conjugation and $c$ is real. Then $JT_nB_*=P_2^nD_0B_*+O(2^{-n(\beta+\epsilon_0)})=\lambda_*^nc+O(2^{-n(\beta+\epsilon_0)})$. The theorem gives no bound on $\|B_*\|_\infty$ and needs none.

6. *The marked eigenvector.* $J:E\to E_J$ intertwines $K|_E$ with $P_2|_{E_J}$ and is onto. The spectrum of a quotient of a finite-dimensional operator is contained in the spectrum of the operator, so $\lambda_*$ is an eigenvalue of $K|_E$. The caveat in the statement (the eigenvector need not project to $c$ when a generalized vector is present) is correct and necessary.

No repair is needed beyond F-10, on which this theorem depends.


---

## I.10 Section 11: Theorem 18

### Theorem 18 (qualitative test equivalent to the quantitative gap) — `PASS`

*Checks.*

1. *Display (50).* $J$ is a conditional expectation, hence a self-adjoint projection on $L^2(\Pi)$, and $Jc=c$ with $c$ real. So $L_cT_nB=\|c\|_2^{-2}\,\mathbb E[c(p)B(V_n)]$, and with two independent through samples
 $$
 \langle g,\mathcal D_nB\rangle=a_n\langle g,T_nB\rangle-\langle g,v_n\rangle L_cT_nB
 $$
 is exactly the right side of (50). The pairing is conjugate-linear in $g$ and $L_c$ is linear, as stated.
2. *(51) implies (52).* Substituting (51) gives $a_n=\lambda_*^n\ell(B_*)+O$, $v_n=\lambda_*^n\ell(B_*)u+O$ and $L_cT_nB=\lambda_*^n\ell(B)L_cu+O$ with $L_cu=\langle c,Ju\rangle/\|c\|_2^2=1$. The two products of order $\lambda_*^{2n}$ cancel identically. The remainder is $O(\lambda_*^{2n}2^{-n\delta})$.
3. *(52) implies (53).* In (49) the factors $a_n$ and $L_cT_nB$ are scalars and $v_n$ is one fixed vector. So $\mathcal D_nB$ is a sum of two products "scalar exponential polynomial times vector exponential polynomial", each known up to $O(2^{-nd})$ with $d>2\beta$, and each factor is bounded. The product is a finite exponential polynomial with bases $\lambda\lambda'$ plus $O(2^{-nd})$ in the norm from sup to $L^2$. For fixed $g$ and $B$, (52) and uniqueness of scalar exponential polynomials kill every coefficient with $|\lambda\lambda'|\ge\lambda_*^2$. A determining family of $g$ identifies the coefficient vectors. This holds for each $B$, so the coefficient operators vanish. Finitely many bases remain, all of modulus below $\lambda_*^2$. This is (53). No uniformity in $g$ or $B$ is needed in (52), as the text says.
4. *Hidden components and Jordan partners.* $R_n=\mathcal D_n/a_n$ is legitimate for large $n$ because $a_n=\lambda_*^n(1+O(2^{-\epsilon_0n}))\ne0$ by (47). I re-derived the two recursions:
 $$
 v_{n+1}=T_nUB_*=a_{n+1}w_n+R_nUB_*,\qquad
 l_{n+1}=L_cKT_n=\frac{a_{n+1}}{a_n}\,l_n+L_cKR_n ,
 $$
 using (45), $l_n(UB_*)=a_{n+1}$, $Kw_n=(a_{n+1}/a_n)w_{n+1}$ and $L_cw_{n+1}=1$. Both give geometric convergence, $w_n\to u$ and $l_n/a_n\to\ell$, with $Ju=c$ from (47) and $\ell(B_*)=1$. Substitution gives (51) with $\delta=\min(\epsilon_0,\log_2(1/r))$ and the positive real sign. The argument never assumes that $v_n$ is asymptotically an eigenvector; a faster component of $v_n$ with zero $J$-projection is absorbed in $w_n-u$.
5. *(51) and dimension one.* Uniqueness of the expansion (28) gives $E=$ span of $u$ under (51). Conversely if $\dim E=1$ then $K|_E$ is a scalar, equal to $\lambda_*$ by Theorem 17, no positive power of $n$ can occur, and (47) fixes the normalization.
6. *The Cesàro remark.* Correct: a nonzero trigonometric polynomial in $n$ has positive mean square on $[N,2N]$, while its signed mean can vanish.

No repair.

---

## I.11 Section 12: Theorem 19 and Corollary 20 (hotspot 5, first part)

### Theorem 19 (detection with the mark) — `PASS-WITH-MINOR-FIXES`

*Step 1, the marginal identity.* For bounded $B$ and a countable determining class of position tests $\phi$,
$$
 \mathbb E_p[\phi(Z)B(V_n)]=\int\phi(z)\,(T_nB)(\tau_zp)\,m_p(dz)\qquad\text{for }\Pi\text{-almost every }p ,
$$
because the conditional prediction at the sampled mark is a function of the rerooted pair. This is (54). Let $\rho_n$ be the stationary remainder, $\|\rho_n\|_{L^2(\Pi)}\le C2^{-nd}$. The rerooted pair has law $\Pi$, so $\mathbb E_\Pi\int|\rho_n(\tau_zp)|\,m_p(dz)=\mathbb E_\Pi|\rho_n|\le C2^{-nd}$. Markov and Borel–Cantelli give $\int|\rho_n(\tau_zp)|m_p(dz)\le2^{-n(d-\epsilon)}$ eventually, for almost every $p$. At such $p$ the $z$-marginal of (31) has two expansions in variation, the one from Theorem 14 and the one just obtained. Uniqueness of coefficients gives (55). The loss of $\epsilon$ is why the text takes a slightly deeper contour first. Correct.

*Step 2, forcing on compact sets.* This is the support transfer. The logic is:

* (a) the vanishing of the $z$-marginal of a coefficient is invariant under common translation and holds for $\Pi$-almost every pair;
* (b) *first fact*: for fixed $n$ the measures (31), and then each retained coefficient, are continuous in variation along inputs of bounded size converging in the infimum sense on an exhausting sequence of balls;
* (c) *second fact*: every compact pair is such a limit of full-plane pairs taken from the almost sure set.

For (b) I checked the order of quantifiers in the coefficient step. Given $\epsilon$, choose $n$ so that $C(1+n)^r|\lambda|^{-n}R^D2^{-nd'}<\epsilon$, which is possible because the contour is strictly beyond $|\lambda|$; then use variation continuity at the finitely many lags of the fitting block. This is sound. The variation continuity at fixed $n$ rests on the finite-net representation of Proposition 13, hence on Track 159 (32) with product completion.

For (c) the delicate point is that an almost sure property under $\Pi$ must be used for pairs produced from **fixed** preliminary data by a last thin slab. The text handles it correctly, in one sentence: "The almost sure property holds for the last independent slabs at each of the countably many lengths for the fixed preliminary data." Here is the argument spelled out, which I verified. For each length $\delta_k$ the set of realizations of the field outside the last slabs for which the property holds almost surely in a fresh last slab has full measure, by Fubini and the refill exchange of Track 176 Theorem 5. Countably many full-measure sets intersect in a full-measure set, so one realization of the preliminary field is good for all $\delta_k$ simultaneously. For that realization the prescribed-minimum event in the last slab has positive probability and therefore meets the almost sure set.

The construction of the prescribed-minimum events (tubes of radius three times the saving times $w(\delta)/q(\delta)$, the visit-and-exit payment, the length-six versus length-eight comparison) is imported from *Pairs*, "A finite list of prescribed minima", through Track 159 (34) and Track 176 Lemma 12. I checked that the three properties the text extracts are the three that are needed: upper trial at each site, lower bound near each site, and lower bound $2M+c'(|x|+|y|)^\nu-C$ away from the sites. I did not re-audit *Pairs*.

**Hotspot 5(a), Step 2: the argument is sound, conditional on *Pairs* and Track 176 Lemma 12.** It is the least self-contained passage of Track 233. A referee would insist that the second fact be a numbered statement with hypotheses (repair F-11).

*Step 3, separate rivals and the order of limits.* Write $|\lambda|=2^{-d_\lambda}$, let $2^{-d'}$ be the radius of the pole-free contour, $d'>d_\lambda$, and let $R(p_L)\le C_mL^a$ be the size of the combined input with $m$ rivals at distance $L$. The exponent $a$ does not depend on $m$. Three errors enter the coefficient at $(\lambda,l)$ fitted on a block starting at $n=\lceil C\log_2L\rceil$:
$$
\underbrace{C_m L^{aD}(1+n)^r\,2^{-n(d'-d_\lambda)}}_{\text{expansion error of the combined input}}
\;+\;
\underbrace{C_{P,m,\phi}\,L^{-P}(1+n)^r\,2^{nd_\lambda}}_{\text{comparison error (56)}}
\;+\;
\underbrace{C(1+n)^r\,2^{-n(d'-d_\lambda)}}_{\text{expansion error of the target}} .
\tag{A.3}
$$
The first tends to zero when $C(d'-d_\lambda)>aD$. The second tends to zero when $P>Cd_\lambda$. So the constants are chosen in the order
$$
 (a,D,d',d_\lambda)\ \longrightarrow\ C\ \longrightarrow\ P\ \longrightarrow\ L\to\infty ,
$$
and $C$ depends on neither $m$, $P$ nor $\phi$. The constant $C_{P,m,\phi}$ in (56) depends on $P$, which is harmless because $P$ is fixed before $L\to\infty$. **There is no circularity between $L\to\infty$, $n=\lceil C\log_2L\rceil$ and $P$.** The combined input is a compact pair on a finite union of boxes, so Step 2 applies to it and its coefficient paired with a pure position test vanishes for every $L$. The coefficient of the sequence (56) does not depend on $L$. Hence (57).

I also checked (56) itself. A target winner of recorded score $y$ beats the $m$ independent rivals with probability $S(y-a_0)^m$, where $S$ is the survival function of one rival score. The comparison error is uniform in $n$ because it concerns only which end group wins and the location of the record of the winning group.

*Polynomial density.* Fix $\phi$ and let $\theta(dy)=\int\phi(z)G_{\lambda,l}(p,dz,dy)$, a finite signed measure. By (57), $\int q(S(y-a_0))\theta(dy)=0$ for every polynomial $q$, hence by Weierstrass for every continuous $q$ on $[0,1]$, hence by bounded pointwise limits for $q=\mathbf 1_{(s,1]}$ with $0<s<1$. The set $\{y:S(y-a_0)>s\}$ is a half-line $(-\infty,a_0+y_s)$ or $(-\infty,a_0+y_s]$ with $y_s$ finite, of a type that depends on $s$ only. Letting $a_0$ range over the reals, $\theta$ vanishes on all half-lines of one fixed type, so $\theta=0$. Atoms and gaps in the law of the rival score do not matter. **The density step is airtight.**

*Repairs.*

* **F-11**. Before the sentence
 > "For the second fact, apply the construction of Track 176 Lemma 12 at outer faces $\pm2$, using the invariant zero property just proved."

 insert the statement: *"**Lemma 19a (prescribed pairs from typical fields).** Let $\mathcal N$ be a common-translation-invariant Borel set of full-plane price pairs with $\Pi(\mathcal N)=1$ at every scale. Let $p$ be a pair of continuous prices on a compact domain of (29) containing zero. Then there are pairs $p_k\in\mathcal N$ with $\sup_kR(p_k)<\infty$ such that, for every ball strictly containing the domain, the infima of $p_k$ plus any continuous function on the ball converge to those of $p$."* The three paragraphs that follow are its proof. Add to that proof the sentence: *"By Fubini, for each of the countably many lengths the set of preliminary fields for which membership in $\mathcal N$ holds almost surely in a fresh last slab has full measure; fix one preliminary field in the intersection of these sets."*
* **F-12**. Replace
 > "This input has size at most polynomial in $L$, with power independent of $m$ for fixed $m$."

 by: *"This input has size at most $C_mL^a$, where the exponent $a$ does not depend on $m$."*

### Corollary 20 (conditional joint expansion) — `PASS`

Under (52), Theorem 18 gives (51), so the only nonzero stationary coefficient through $\beta$ is $U_{\lambda_*,0}=u\otimes\ell$. Theorem 19 then annihilates every other joint coefficient through $\beta$ and all positive polynomial orders at $\lambda_*$. At order zero, $U_{\lambda_*,0}(B-\ell(B)B_*)=0$, and Theorem 19 applied to this combination gives $G_{\lambda_*,0}[B]=\ell(B)G_*$ with $G_*=G_{\lambda_*,0}[B_*]$. The kernel $G_*$ is nonzero because its $z$-marginal is $u(\tau_zp)m_p(dz)$ by (55). The remainder is linear in $\|B\|_\infty$ because Theorem 14 is an operator-norm statement. The remark that (58) survives an arbitrary multiplier of modulus one in $(Z,M)$ is correct, since (58) is in variation. The caveat about unbounded multipliers and PM-2 of Track 170 is correct and necessary.

---

## I.12 Section 13: Lemma 21 and Theorem 22 (hotspot 5, second part)

### Lemma 21 (uniform annihilation for words) — `PASS-WITH-MINOR-FIXES`

*Checks.*

1. *One fixed record serves all words.* A word of any length reads heights and states at the nested times $\pm t_i$. All of these lie in one fixed enlarged record: the path record of §10, the prices on $B_{M_0}$ about the mark at the times $\pm t_i$, $i\ge1$, and the two-sided level at the mark at those times relative to its value at $\pm t_1$. This is why uniformity over word length costs nothing: Theorem 11 is applied **once**, to this fixed record, and the polynomial $Q$ is built from its finite list of bases. I confirm that $Q$ does not depend on the word.
2. *Lag bookkeeping.* For $n\ge1$, $K^nQ(K)WF=\sum_iq_iK^{n-1+i}(KWF)=\sum_iq_iT_{n-1+i}Y$, where $Y$ is the observation carried by the word after the one initial step. Applying $Q$ to the lag sequence annihilates the retained exponential polynomial.
3. *Clipping.* $\|Y-Y^{[n]}\|_{p_*}\le\|Y\|_{2p_*}\,\mathbb P(|Y|>2^n)^{1/(2p_*)}\le C_P2^{-nP}$ by the uniform moments. The clipped observation has sup norm at most $2^n$, so the remainder of Theorem 11 at depth $D_1>d_2+2$ is at most $C2^n2^{-nD_1}$, which is below $C2^{-nd_2}$. The same clip is used at all lags of the finite difference, as the text says.
4. *Uniform moments.* At most five height factors occur, each $A_i$ has the same marginal with all moments, and $\|F\|_\infty\le1$. Hölder gives bounds independent of word length.
5. *Coefficients.* The comparison of clips $2^m$ and $2^{m+1}$ on a block starting at lag $m$ is the same computation as Lemma 16, with the fixed inverse fit matrix. Correct.

*The weak point* is the sentence "This is still an admissible record for Theorem 11." The enlarged record contains, in the limit $i\to\infty$, the whole inner cost at the mark relative to the level at $\pm t_1$. I checked the four sentences of justification. The queries are at the mark, which is on the selected path, so they are within the tube of Proposition 16a (repair F-10). The time margin from the outer faces is at least $1-t_1$. The levels are differences of prices of the **winning** group, to which the comparisons of Lemma 12 apply before anchoring. So the claim is correct. It must be stated as an extension of Theorem 11, because Theorem 22 depends on nothing else.

*Repair.*

* **F-13**. Replace
 > "Include the two price levels at the mark at the countably many nested times, each **relative to its value at the first queried time**. This is still an admissible record for Theorem 11."

 by: *"Enlarge the record of Proposition 16a by the prices on $B_{M_0}$ about the mark at the times $\pm t_i$, $i\ge1$, each anchored at the mark, and by the numbers $H_{-t_i}(0)+G_{t_i}(0)-H_{-t_1}(0)-G_{t_1}(0)$, $i\ge2$. Call this the height record. **Proposition 16b.** Theorem 11 holds for bounded Borel tests of the height record."* Then keep the four sentences that follow as its proof, adding: *"The queries lie on the selected path, so the motion bound and the slack of Lemma 12, Step 2 cover them as in Proposition 16a."*

### Theorem 22 (stationary ladder with finite spectral remainder) — `PASS`

*Checks.*

1. *Finiteness of the norms (61) on generators.* Since $\sum_ir_i\le5$ and each $r_i\ge1$, an expression has at most six blocks, so the product of costs is at most $2^{6dm}$ when $m$ is the largest index of a cost-bearing block. Expanding the polynomials of the other cost-bearing blocks, the part inside the selected block is $K^mQ(K)$ applied to a word of degree at most five on a generator, which (60) bounds by $C2^{-md_2}$ in $L^{p_*}$ uniformly over words. On the outer side there are at most five letters $L_r$; each use of (59) halves the Lebesgue exponent, and $p_*=4\cdot2^5$ lands in $L^4$. With $d_2>6d$ the weighted quantity is bounded.
2. *Injectivity of the completion into $L^4$.* Each single expression in (61) is continuous from $L^4$ to $L^2$ by **one** Hölder inequality for the whole product of at most five heights. So a sequence that is Cauchy in the word norm and null in $L^4$ has every coordinate null in $L^2$ and convergent in $L^4$, hence null. This is the right argument; iterating (59) here would lose the exponent and would not work.
3. *Bounds on $K$ and $L_r$.* Right multiplication by $K^n$ turns the last block into a block of the same type with a larger index and no smaller cost, so $\|K^n\|\le1$ on every level. Inserting $L_r$ and an identity block gives $\|L_r\|_{\mathcal Y_j\to\mathcal Y_{j+r}}\le1$.
4. *(62).* I checked both cases. If the last block is $K^m$, then $K^mK^nQ(K)$ is cost-bearing of index $m+n$, and the norm of $F$ already controls it with weight $2^{d(m+n)}$. If the last block is $K^mQ(K)$, expand one factor $Q$; each term is cost-bearing of index at least $m+n$ while the assigned cost is $2^{dm}$.
5. *Resolvent.* For $|w|>1$, $\sum_{n\ge0}w^{-n-1}K^nQ(K)=(w-K)^{-1}Q(K)$ and $Q(K)=Q(w)+(K-w)P(w,K)$ give
 $$
 (w-K)^{-1}=\frac{1}{Q(w)}\Big(\sum_{n\ge0}w^{-n-1}K^nQ(K)+P(w,K)\Big),
 \tag{A.4}
 $$
 which continues to $|w|>2^{-d}$ by (62), with poles only at roots of $Q$.
6. *Finite rank.* On generators the polar parts are the coefficient vectors of Lemma 21, which lie in one finite-dimensional subspace of $L^4$. The polar projections are bounded, the generators are total, a finite-dimensional subspace is closed, and the embedding is injective. So the ranges are finite dimensional.
7. *The last clause.* On the closed invariant span of $T_0\mathcal H$ the predictions are total by (45), so the polar ranges are exactly the coefficient ranges of (28). Theorem 18 applies.

*Scope notes for the ledger (not defects).*

* The decay in (62) is built into the norm. Theorem 22 does **not** assert $\|K^n(I-\Pi)\|\le C2^{-ng}$ for any $g$ below $d$. Such a rate holds on $\mathcal Y_j$ exactly when no eigenvalue other than one has modulus at least $2^{-g}$, which is the open mode count. Part II, Theorem B.3 makes this precise.
* A root of $Q$ is a pole only if some generator has a nonzero coefficient there. The roots may overcount.
* The spaces embed in $L^4(\Pi)$ only. Nothing is claimed for the nonstationary marginals of a selected well. Track 233 says so in §15.
* There are six levels $\mathcal Y_0,\dots,\mathcal Y_5$, which is more than the three levels that the two-term strip of `ties.tex` needs at $\kappa=7/29$.
* On the full even sector the critical value $\lambda_*$ has at least two independent responses (Theorem 10). This is by design.

---

## I.13 Section 14: Theorems 23 and 24 (hotspot 5, third part)

### Theorem 23 (ordinary compact experiments) — `PASS`

*Necessity.* Under (51), Corollary 20 gives $2^{n\beta}b_n(p,\phi;B)\to\ell(B)\int\phi\,dG_*(p)$. The limit matrix of two experiments and two tests is a product of a column and a row, so its determinant vanishes.

*Sufficiency.* Existence of the finite limit (63) for all compact $p$, all $\phi$ and all $B$ kills, by scalar exponential-polynomial uniqueness, every joint coefficient with $|\lambda|>\lambda_*$, every coefficient on $|\lambda|=\lambda_*$ with $\lambda\ne\lambda_*$, and every positive power of $n$ at $\lambda_*$. Continuous compactly supported $\phi$ determine the measures. Then (55), integrated in absolute value against $\Pi$ after rerooting, shows that the corresponding stationary coefficients vanish. The determinant condition bounds the rank of $B\mapsto G_{\lambda_*,0}[B]$ by one, hence the rank of $U_{\lambda_*,0}$ by one, and (47) makes it exactly one. So $\dim E=1$ and Theorem 18 gives (51).

*The finite-list addendum.* The reduction to finite rational lists is argued at sketch level (admit the lists in (29) from the start; approximate boxes by nets; pass the vanishing by the coefficient continuity of Theorem 19). I found no error. It inherits F-11.

### Theorem 24 (one nonnegative criterion) — `PASS`

*Identity (65).* Expanding the two determinants in (64) and antisymmetrizing,
$$
\det\big(C(p_a,p_{b+2})\big)=\sum_{i<i'}2^{-i-i'}\,\Delta^g_{ii'}(p_1,p_2)\,\Delta^g_{ii'}(p_3,p_4),\qquad
\Delta^g_{ii'}(p,p')=g_i(p)g_{i'}(p')-g_i(p')g_{i'}(p),
$$
and likewise for $D$. Samples $(1,2)$ are independent of samples $(3,4)$, and
$$
\mathbb E\big[\Delta^g_{ii'}(p_1,p_2)\,\Delta^B_{jj'}(V_{n,1},V_{n,2})\big]=2\det M_{\{i,i'\},\{j,j'\}}(n).
$$
The factor $\tfrac14$ cancels the two factors of two. This is (65). I also confirmed it by exact enumeration on a finite model (I.17, Check 2).

*First alternative.* Under (51) each two by two minor is $O(\lambda_*^{2n}2^{-n\delta})$ uniformly in the indices because the leading matrix has rank one and all entries are $O(\lambda_*^n)$ uniformly.

*Second alternative.*

1. *$D_E$ maps onto $E$.* By (46), $D_EU^nB=\sum_\lambda\lambda^n\sum_jn^jU_{\lambda,j}B$. The functions $n^j\lambda^n$ are linearly independent on any sufficiently long block of integers, so every $U_{\lambda,j}B$ is a linear combination of the vectors $D_E(U^nB)$. Hence the range of $D_E$ contains $E$; the reverse inclusion is the definition.
2. *The $D_EB_j$ span $E$.* Each retained coefficient is an operator-norm limit of finite combinations of the $T_n$, and each $T_n$ maps bounded pointwise convergence to $L^2$ convergence. So a functional on $E$ that kills all $D_EB_j$ kills $D_E$ on the bounded monotone class generated on the zero-velocity section, which is all of $\mathcal H$. Applying the monotone class theorem before averaging and centering, as the text insists, is the correct order.
3. *The $g_i$ span $E^*$.* An element $e\in E$ with $\langle g_i,e\rangle=0$ for all $i$ defines the finite measure $e\,d\Pi$, which a determining family annihilates only if $e=0$.
4. *Invertibility of $K_E$.* On the range of the coefficients at $\lambda$, $(K-\lambda)$ raises the polynomial index by (46), so $K_E$ has only the retained bases as eigenvalues, all of modulus at least $\lambda_*>0$. Hence $\|K_E^{-n}\|\le C(1+n)^r\lambda_*^{-n}$ and $A^{-1}M_0(n)B^{-1}=K_E^n(I+O((1+n)^r2^{-\epsilon n}))$.
5. *Exterior square.* If $\dim E\ge2$, the second exterior power of $K_E^n$ has an eigenvalue equal to a product of two eigenvalues of $K_E^n$, of modulus at least $\lambda_*^{2n}$. Its norm is at least its spectral radius. The exterior squares of $A$, $B$ and $I+o(1)$ are invertible with uniformly bounded inverses. So the sum of squared minors of $M_0(n)$ is at least $c\lambda_*^{4n}$.

**Hotspot 5(c), the Jordan case at $\lambda_*$: no defect.** For a Jordan block of size two at $\lambda_*$ the determinant of the block of $K_E^n$ is exactly $\lambda_*^{2n}$, although its smaller singular value is of order $\lambda_*^n/n$. The exterior square measures the determinant, so no factor of $n$ is lost. I confirmed this numerically (I.17, Check 2). The proof uses a lower bound on the spectral radius of the exterior power and never diagonalizes.

The dichotomy is strict: the two alternatives are separated by a factor $2^{\epsilon n}$, which is why a single subsequence suffices.

---

## I.14 Section 15: scope and limitations

The dependency table of §15 is accurate. I checked each row against the proofs. The four "remaining limitations" are stated honestly and none is understated. In particular limitation 3 (a constraint imposed at the middle plane **during** the minimization is not a test of the unconstrained winner, and is not a restriction of the end faces) is correct, and its deep-well example is correct.

I add three limitations for the ledger. None is a defect of a stated result.

* **L-5 (no effective constants).** $\dim E$, the list of retained bases, the constant in (28), the size of $B_*$, and the finite submatrix in Theorem 24 are all obtained by compactness. Nothing is computable.
* **L-6 (dependence on depth).** The bases beyond $\beta$ and the polynomial $Q$ depend on the chosen depth $d$ and on the record. Only the part through a fixed depth is canonical.
* **L-7 (imports).** The quantitative weight of §§7–9 and §12 rests on five imports that this audit did not re-derive: the packing bound of Track 159 §3.1; the array representation Track 159 (32) with product completion; Track 159 Theorem 2.1; the exchange and transfer of Track 176 (Theorem 5 and Lemma 10); and the prescribed minima of *Pairs*. A failure of any of these would propagate to Theorems 11, 14, 17–24.

## I.15 Exposition

A referee would also object to the notation. In Track 233 the letters $b$, $A$, $B$, $D$, $Q$, $R$, $L$ each denote several objects: $D$ is a moment exponent, the operator $D_0$, a block in (61), a kernel in (64) and a depth; $Q$ is a transition law and the annihilating polynomial; $L$ is a length, the functional $L_c$ and the multipliers $L_r$; $B$ is a test, a ball and a matrix in Theorem 24. None of this caused an error that I could find, but it slowed every check of §§8, 13 and 14.

---

## I.16 Collected inputs and conditional flags

| Input | Used in | Status in this audit |
|:--|:--|:--|
| Track 159 §1 continuum hypotheses | everything | assumed, as declared |
| Track 159 (1), correction bound and motion | Lemmas 2, 4, 12 | used as stated |
| Track 159 Theorem 2.1 | Lemma 5, Theorem 7, Proposition 13 (score regularity) | used as stated |
| Track 159 §3.1 packing, (6)–(7) | Lemma 12 Step 1 | used as stated; conditional on the exterior of the central slab, hence uniform in exterior prices |
| Track 159 (20), marked disintegration | (1), §4.3 | used as stated |
| Track 159 (32)–(34), arrays with product completion | Proposition 13(a), Theorem 19 Step 2 | used as stated; heaviest single import |
| Track 176 Theorem 5 (exchange), Lemma 10 | (1), Theorem 19 | used as stated |
| Track 176 Theorems 11, 16, 17 | Theorems 1, 3, 10 | used as stated |
| Track 176 Lemma 12 | Theorem 19 Step 2 | used as stated |
| Track 193 (59) and Theorem 20 | Theorem 7 | used for one-face unconditioned laws only, which is their proved scope |
| *Pairs*, "A finite list of prescribed minima" | Theorem 19 Step 2 | not opened; imported |
| *Braids*, "Actions and shears", "Data on paths" | Lemma 2, Lemma 12 | not opened; imported |

## I.17 Numerical sanity checks

Both checks ran single-core with `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`. They test algebra only. They are not evidence about the percolation model.

**Check 1 (Lemma 16, the exact-fit bootstrap (44)).** A weighted finite probability space with $\mathbb P\{k\ge n\}=2^{-D_0n}$, $D_0=6$, $p=2$. The sequence $U_n$ is an exact exponential polynomial plus an indicator remainder. The bases are $0.5$ with a Jordan block of size two, $0.5(1+10^{-2})$, and $0.3$. The fit matrix is fixed and inverted once; its inverse has norm about $4.8\times10^5$. For each of the four basis sequences the ratio
$$
 \frac{\|c^{[n+1]}-c^{[n]}\|_{L^2}}{(1+n)^r|\lambda|^{-n}2^{-nD_0/p}}
$$
stays bounded and decreases for $n=0,\dots,12$ (from about $2.2\times10^4$ at $n=0$ to at most $0.76$ at $n=12$), and $\max_i\|c_i^{[12]}-c_i\|_{L^2}\approx9.9\times10^{-4}$. So a Jordan block and two bases at relative distance $10^{-2}$ change only the fixed constant, as Lemma 16 claims.

**Check 2 (Theorem 24, identity (65) and the Jordan case).** On a random joint law with five states, four functions $g_i$ and four functions $B_j$, exact enumeration over four independent samples gives $\mathcal I=4.534162872986982\times10^{-5}$ from (64) and $4.53416287298698\times10^{-5}$ from the minors formula (65); the difference is about $2\times10^{-20}$. The two-copy statistic $\mathbb E[C(p_1,p_2)D(V_1,V_2)]$ equals $\sum_{i,j}2^{-i-j}M_{ij}^2$ to machine precision (both are $0.01406721908137743$); this identity is used in Part II. For a Jordan block of size two at $\lambda_*=2^{-11/9}$ the ratio of the smaller singular value of the $n$th power to $\lambda_*^n$ is $4.28\times10^{-2}$, $1.07\times10^{-2}$, $2.68\times10^{-3}$ at $n=10,40,160$, while the determinant divided by $\lambda_*^{2n}$ is $1.000000$.

---

## I.18 Master Verdict Table

| # | Result | Verdict | Repairs | Main inputs |
|:--|:--|:--|:--|:--|
| 1 | Theorem 1 (pinning by a sequence) | `PASS` | — | Track 176 Thms 11, 16, 17 |
| 2 | Lemma 2 (separate lines) | `PASS` | — | *Braids*; Track 159 (1) |
| 3 | Theorem 3 (winning-group observations) | `PASS-WITH-MINOR-FIXES` | F-1, F-2, F-3 | Lemma 2; Track 176 Lemma 10 |
| 4 | Lemma 4 (separating annulus) | `PASS-WITH-MINOR-FIXES` | F-4 | Track 159 (1) |
| 5 | Lemma 5 (regularity in the mark) | `PASS` | — | Track 159 Thm 2.1 |
| 6 | Lemma 6 (admissible stationary weight) | `PASS` | — | Lemmas 4, 5 |
| 7 | Theorem 7 (local marked observations) | `PASS-WITH-MINOR-FIXES` | F-5, F-6 | Track 193 (59); Lemma 6 |
| 8 | Corollary 8 (stationary calibration) | `PASS` | — | Theorems 3, 7 |
| 9 | Proposition 9 (no shear-invariant radial scalar) | `PASS` | — | face shear (3) |
| 10 | Theorem 10 (two independent responses) | `PASS` | — | Track 176 line of $\mathrm{tr}\,q$ and $c$ |
| 11 | Theorem 11 (finite spectrum, bounded windows) | `PASS-WITH-MINOR-FIXES` | F-10 | Lemma 12, Prop 13, Thm 14, Prop 15, Lemma 16 |
| 12 | Lemma 12 (cut and first failure) | `PASS-WITH-MINOR-FIXES` | F-7, F-8 | Track 159 §3.1 |
| 13 | Proposition 13 (compact list operator) | `PASS-WITH-MINOR-FIXES` | F-9 | Track 159 (32), Thm 2.1 |
| 14 | Theorem 14 (renewal, finite-rank expansion) | `PASS` | — | Lemma 12, Prop 13 |
| 15 | Proposition 15 (stationary waiting times) | `PASS` | — | Theorem 14 |
| 16 | Lemma 16 ($L^1\to L^p$ bootstrap) | `PASS` | — | none (Check 1) |
| 17 | Theorem 17 (fixed invariant test, genuine $\lambda_*$) | `PASS` | (depends on F-10) | Theorems 3, 11 |
| 18 | Theorem 18 (qualitative test and quantitative gap) | `PASS` | — | Theorems 11, 17 |
| 19 | Theorem 19 (detection with the mark) | `PASS-WITH-MINOR-FIXES` | F-11, F-12 | Theorem 14; *Pairs*; Track 176 Lemma 12 |
| 20 | Corollary 20 (conditional joint expansion) | `PASS` | — | Theorems 14, 18, 19 |
| 21 | Lemma 21 (annihilation for words) | `PASS-WITH-MINOR-FIXES` | F-13 | Theorem 11 on the height record |
| 22 | Theorem 22 (stationary ladder) | `PASS` | — | Lemma 21 |
| 23 | Theorem 23 (compact experiments) | `PASS` | — | Corollary 20, Theorem 19 |
| 24 | Theorem 24 (one nonnegative criterion) | `PASS` | — | Theorems 11, 17, 18 (Check 2) |

**Tally: 16 `PASS`, 8 `PASS-WITH-MINOR-FIXES`, 0 `SPLIT`, 0 `GAP-FOUND`.** All thirteen repairs are insertions or rewordings. None changes a statement or needs a new idea.

**Answers to the five hotspots.**

| Hotspot | Question | Answer |
|:--|:--|:--|
| 1 | Is the chain rule (11) independent of the seed, and is $(R,d,T)$ free of circularity? | Yes. The seed enters only through the deterministic score $\mathcal D$, and the parameters are fixed in the order given in I.3. F-1 to F-3 make this explicit. |
| 1 | Is the closed-range step $D_0B_*=c$ of Theorem 17 legitimate on $\mathcal H$? | Yes. The range of $D_0$ is finite dimensional, hence closed in $L^2$; neither completeness of $\mathcal H$ nor boundedness of $D_0$ is used. |
| 2 | Is (22) airtight without lower-tail assumptions? | Yes. The proof in I.5 uses only the definition of $B_1$ as a conditional probability; F-5 and F-6 record it. |
| 2 | Are Proposition 9 and Theorem 10 solid? | Yes. They are negative results about one implementation and say nothing about $\mathcal H$. |
| 3 | Quantifiers, first failure and future independence in Lemma 12? | Correct, after the two clarifying insertions F-7 and F-8. The uniform case of Step 1 needs no high moments. |
| 3 | Both halves of compactness in Proposition 13? | Correct. Half (a) is the finite net from Track 159 (32); half (b) is uniform in $f$. The $v$-average in (36) is redundant (I.7); F-9 records why. |
| 3 | Operator-norm convergence and compactness in (39)–(41)? | Correct on $\lvert\zeta\rvert\le2^{d_1}$. |
| 4 | Division by $\rho_p(0)$ in (43)? | None occurs. |
| 4 | Jordan blocks and close poles in Lemma 16? | They affect only the fixed constant of the inverse fit matrix (Check 1). |
| 5 | Support transfer in Theorem 19 Step 2? | Sound, conditional on *Pairs* and Track 176 Lemma 12; must be isolated as Lemma 19a (F-11). |
| 5 | Order of limits in Theorem 19 Step 3? | $(a,D,d',d_\lambda)\to C\to P\to L$; no circularity (A.3). |
| 5 | Word norm (61)? | Finite on generators, injective into $L^4$, and (62) holds. The decay is built into the norm. |
| 5 | Exterior square with a Jordan block at $\lambda_*$? | No loss; the determinant is exactly $\lambda_*^{2n}$ (Check 2). |

**Residual risk.** Since no gap was found, the risk in Track 233 is not in its own arguments but in L-7: five imports from Tracks 159 and 176 and from the companion manuscripts carry all the quantitative weight. A hostile audit of Track 159 §3.1 and of (32) with product completion would be the most valuable next check of this chain.

---

# PART II — An independent attack on $\kappa_-=\kappa_+$

## II.0 Starting point and map of results

**What survives Part I.** Everything. I use five facts, each relative to the inputs of I.16.

* **(S1)** Theorem 11 with Propositions 16a and 16b: for bounded tests $B$ of the path record or of the height record,
 $$
 T_nB=\Pi(B)+\sum_{\lambda\in\Lambda}\lambda^n\sum_{j}n^jU_{\lambda,j}B+O_{\infty\to L^p}(2^{-nd}),
 \tag{B.1}
 $$
 with a finite set $\Lambda$ of non-unit bases, to any fixed depth $d$.
* **(S2)** Theorems 14 and 19: at every compact state $p$ of (29) the joint measure $f_n[B](p,dz,dy)=\mathbb E_p[B(V_n);Z\in dz,M\in dy]$ has an expansion in variation with the same bases and error $CR(p)^D2^{-nd}\|B\|_\infty$, and a joint coefficient vanishes whenever the stationary coefficient does.
* **(S3)** Theorem 17: $\lambda_*=2^{-\beta}$ is a base on $\mathcal H$.
* **(S4)** Theorems 18, 23, 24: equivalent forms of the rank-one statement (51).
* **(S5)** Theorem 22: the stationary ladder $\mathcal Y_0,\dots,\mathcal Y_5$.

**Notation.** For a class $\mathcal G$ of bounded tests to which (B.1) applies, let
$$
 \rho_1(\mathcal G)=\max\{|\lambda|:\ \lambda\in\Lambda,\ U_{\lambda,j}B\ne0\text{ for some }j\text{ and some }B\in\mathcal G\}
$$
be the first nontrivial modulus. I write $\mathcal H$ for the invariant centered tests of the path record (Track 233 §10) and $\mathcal G^+$ for the bounded tests of the height record that are even under rotations and reversal. By (S3), $\rho_1(\mathcal H)\ge\lambda_*$, and (51) says that $\rho_1(\mathcal H)=\lambda_*$ with a one-dimensional retained space.

**The four thresholds.** For $1/5<\kappa<1/4$,
$$
 2\alpha<\beta-\alpha<3\alpha<\beta<4\alpha .
 \tag{B.2}
$$
Indeed $\alpha=2\kappa/(1+\kappa)$ and $\beta=2(1-\kappa)/(1+\kappa)$, so the four inequalities read $\kappa<\tfrac14$, $\kappa>\tfrac15$, $\kappa<\tfrac14$, $\kappa>\tfrac15$. At $\kappa=7/29$ the exponents are $14/18<15/18<21/18<22/18<28/18$. In the units of `changing.tex`, with $\mu=h^\kappa$, (B.2) reads $\mu^{4}\gg h\gg\mu^{5}$.

**Results of Part II and their status.**

| Result | Content | Status |
|:--|:--|:--|
| Proposition B.1 | No rate above $\beta-\tfrac12$ can hold on a space containing the vectors of Track 176 Theorem 25; this is below the `ties.tex` threshold $\beta-\alpha$ | proved, relative to Track 176 Theorem 25 |
| Theorem B.2 | A two-copy nonnegative statistic $\mathcal S_n$ with $\mathcal S_n^{1/(2n)}\to\rho_1$; one vanishing subsequence of $2^{2ng}\mathcal S_n$ certifies the rate $g$ | proved, relative to Part I |
| Theorem B.3 | On the ladder of Theorem 22, Hypothesis 1 of `ties.tex` in stationarity holds if and only if $\rho_1(\mathcal G^+)<2^{-g}$ | proved, relative to Part I |
| Theorem B.4 | The rate $g$ is equivalent to decoupling, in variation, of the record from position and score at every compact state; under it the correction polynomial of `ties.tex` is constant for bounded-window marks | proved, relative to Part I |
| Proposition B.5 | Nonstationary inputs for the unconstrained winner | proved, relative to Part I |
| Lemma B.6 | Exact ladder identity for savings | proved, elementary |
| Theorem B.7 | If $\rho_1<2^{-2\alpha}$, the determinant of `changing.tex` for truncated savings equals an explicit nonzero multiple of $h^{5\kappa}$; so it is not $o(h^2)$ | proved, relative to Part I and stated regularity |
| Corollary B.8 | The corrected determinant, which is $o(h^2)$ under (51) | proved under (51), (M) and (R), for truncated savings |
| — | Exclusion of bases in $[2^{-(\beta-\alpha)},1)$ | **open** |
| — | $\kappa_-=\kappa_+$ | **open** |

---

## II.1 The fusion of Track 233 with `ties.tex`

`ties.tex` needs, for a Markov additive chain seen from a selected minimum, a rate $\|K^l(I-\pi)\|\le C2^{-lg}$ with $g>\beta-\alpha$ on nested spaces $\mathcal Y_0\hookrightarrow\dots\hookrightarrow\mathcal Y_d$ that embed in $L^4$ (its Hypothesis 1), and membership of the conditional mark moments (its Hypothesis 2). By (B.2) the strip $d\alpha<g<(d+1)\alpha$ containing $\beta-\alpha$ has $d=2$.

### II.1.1 An obstruction on full two-face spaces

**Proposition B.1.** Let $\mathcal Y$ be a normed space of functions of the rooted state, invariant under $K$, with a continuous embedding in $L^2(\Pi)$. Suppose $\mathcal Y$ contains $\phi\ne0$ with $J\phi=\phi$ and $P_2\phi=2^{-d_0}\phi$, $\Re d_0>0$. If $\|K^l(I-\Pi)\|_{\mathcal Y\to\mathcal Y}\le C2^{-lg}$ for all $l\ge0$, then $g\le\Re d_0$.

*Proof.* $\Pi$ is invariant under $K$ and $\Pi J=\Pi$, so $\Pi(\phi)=\Pi(JK\phi)=\Pi(P_2\phi)=2^{-d_0}\Pi(\phi)$ and $\Pi(\phi)=0$. Iterating (1) gives $JK^l=P_2^lJ$. Since $J$ is a contraction of $L^2(\Pi)$,
$$
 2^{-l\Re d_0}\|\phi\|_2=\|P_2^lJ\phi\|_2=\|JK^l\phi\|_2\le\|K^l\phi\|_2\le c\,\|K^l(I-\Pi)\phi\|_{\mathcal Y}\le cC2^{-lg}\|\phi\|_{\mathcal Y}.
$$
Let $l\to\infty$. $\square$

**Consequence.** Track 176 Theorem 25 provides such $\phi$, even under rotations, reversal and the face shear and lying in every $L^p$ with $p<\infty$, for every $d_0$ with $\beta-\tfrac12<\Re d_0<z$. (I identify its unmarked operator with $P_b$ of Track 233; both are the independent fill on the common-translation-invariant observation.) So no rate $g>\beta-\tfrac12$ holds on $L^4(\Pi)$, or on any invariant space that contains these vectors for $\Re d_0$ near $\beta-\tfrac12$. Since $\alpha<\tfrac12$,
$$
 \beta-\tfrac12<\beta-\alpha ,\qquad\text{at }7/29:\quad \tfrac{13}{18}<\tfrac{15}{18}.
$$
Hypothesis 1 of `ties.tex` therefore **cannot** be realized on an $L^p$-closed space. This is the exact form of the correction T3 of Track 242. Any realization must exclude the vectors of Track 176 by its norm.

*Why the ladder of Theorem 22 is not hit.* For such $\phi$ and the polynomial $Q$ of (61), $\|K^mQ(K)\phi\|_4\ge\|JK^mQ(K)\phi\|_2=|Q(2^{-d_0})|\,2^{-m\Re d_0}\|\phi\|_2$. The word norm weights this by $2^{dm}$. So $\phi\notin\mathcal Y_0$ whenever $\Re d_0<d$ and $Q(2^{-d_0})\ne0$: all but finitely many of the vectors of Track 176 in the relevant range are excluded by the norm itself. The finitely many exceptions sit at roots of $Q$, and are exactly the possible slow bases.

### II.1.2 A two-copy statistic that reads the first nontrivial eigenvalue

Let $\mathcal G$ be $\mathcal H$ or $\mathcal G^+$. Take the countable families of Track 233 §14.1: real cylinder tests $g_i$ of the outer pair, $|g_i|\le1$, determining finite measures, and real centered tests $B_j\in\mathcal G$, $|B_j|\le1$, generating $\mathcal G$ in the bounded monotone class sense (for $\mathcal G^+$ omit the shear section). With the kernels $C$ and $D$ of (64) and **two** independent through samples put
$$
 \mathcal S_n=\mathbb E\big[C(p_1,p_2)\,D(V_{n,1},V_{n,2})\big]
 =\sum_{i,j\ge1}2^{-i-j}M_{ij}(n)^2\ \ge0,\qquad M_{ij}(n)=\langle g_i,T_nB_j\rangle .
 \tag{B.3}
$$
The second equality is independence of the two samples. It was confirmed by enumeration in Check 2.

**Theorem B.2 (the first nontrivial modulus from two copies).** Let $\rho_1=\rho_1(\mathcal G)$.

1. There are $c>0$, $C$ and $r$ with $c\,\rho_1^{2n}\le\mathcal S_n\le C(1+n)^{2r}\rho_1^{2n}$ for all large $n$. In particular $\mathcal S_n^{1/(2n)}\to\rho_1$.
2. For every $g>0$ exactly one of the following holds: $\rho_1<2^{-g}$ and $2^{2ng}\mathcal S_n\to0$ exponentially fast; or $\rho_1\ge2^{-g}$ and $\liminf_n2^{2ng}\mathcal S_n>0$.
3. On $\mathcal H$, $\liminf_n2^{2n\beta}\mathcal S_n>0$ always.

So **one subsequence** along which $2^{2ng}\mathcal S_n\to0$ proves $\|T_n\|_{\infty\to L^2}\le C2^{-ng_1}$ on centered tests of $\mathcal G$ for some $g_1>g$.

*Proof.* Upper bound: by (B.1), $\|T_nB_j\|_2\le C(1+n)^r\rho_1^n$ uniformly in $j$, and $\|g_i\|_2\le1$. Lower bound: let $E$ be the span of the ranges of the coefficients at the bases of modulus $\rho_1$, and choose a pole-free radius $\rho'<\rho_1$ above the next modulus. As in the proof of Theorem 24 (I.13, items 1–3), $T_nB=K_E^nD_EB+O(\rho'^n)$, the vectors $D_EB_j$ span $E$ and the pairings with the $g_i$ span $E^*$. Choose $\dim E$ rows and columns so that the finite submatrix is $M_0(n)=AK_E^nB+O(\rho'^n)$ with $A$, $B$ invertible. The norm of $K_E^n$ is at least its spectral radius $\rho_1^n$. Hence $\|M_0(n)\|\ge c\rho_1^n-C\rho'^n$, and the sum of squares of the entries of $M_0(n)$, weighted by the smallest of finitely many fixed weights, is at least $c'\rho_1^{2n}$. Items 2 and 3 follow, using Theorem 17 for item 3. $\square$

**Comparison with Theorem 24.** Theorem 24 needs four copies and an exterior square because it must decide whether the space at $\lambda_*$ has dimension one. Theorem B.2 asks only for the largest modulus. It needs two copies, no exterior square, and is insensitive to Jordan blocks because the norm of $K_E^n$ is never smaller than $\rho_1^n$. **This is the clean test that separates $|\lambda|\ge2^{-5/6}$ from the critical mode**: with $g$ slightly above $\beta-\alpha$ the normalization is $2^{2ng}$, while the critical mode contributes $2^{-2n\beta}\ll2^{-2ng}$ by (B.2). The two responses at $\lambda_*$ on the even sector (Theorem 10) are invisible to it, as they should be.

### II.1.3 The stationary fusion theorem

**Theorem B.3 (Hypothesis 1 of `ties.tex` on the ladder of Theorem 22).** Fix $d>\beta$ and the ladder $\mathcal Y_0\hookrightarrow\dots\hookrightarrow\mathcal Y_5\hookrightarrow L^4(\Pi)$ of Theorem 22. Let $\rho_1^+=\rho_1(\mathcal G^+)$ and let $\mathcal S^+_n$ be the statistic (B.3) for $\mathcal G^+$. For $0<g<d$:

1. If $\rho_1^+<2^{-g}$ then $\|K^l(I-\Pi)\|_{\mathcal Y_j\to\mathcal Y_j}\le C2^{-lg}$ for $0\le j\le5$. Together with Theorem 22 (constants in $\mathcal Y_0$, $\|L_r\|_{\mathcal Y_j\to\mathcal Y_{j+r}}\le1$, embedding in $L^4(\Pi)$) this is Hypothesis 1 of `ties.tex` for the stationary chain, with up to five height multipliers.
2. If some generator $F\in\mathcal C$ has a nonzero coefficient at a base of modulus greater than $2^{-g}$, then the rate $g$ fails on **every** normed space that contains $F$, is invariant under $K$ and embeds continuously in $L^1(\Pi)$.
3. $\rho_1^+<2^{-g}$ if and only if $\liminf_n2^{2ng}\mathcal S_n^+=0$.

*Proof.* (1) By Theorem 22 the spectrum of $K$ on $\mathcal Y_j$ outside the disk of radius $2^{-d}$ consists of finitely many poles of finite rank, the pole at one being the mean. A pole at $\lambda$ has a nonzero polar part on some generator $WF$ with $\deg W\le j$. By Lemma 21 the sequence $K^nWF$, $n\ge1$, is the prediction sequence of an observation $Y$ of the height record with all moments, and the coefficients of $Y$ are limits of the coefficients of its clips, which are bounded tests in $\mathcal G^+$. So $\lambda\in\Lambda$ for $\mathcal G^+$ and $|\lambda|\le\rho_1^+$. The spectral decomposition gives $\|K^l(I-\Pi)\|\le C(1+l)^r(\rho_1^+)^l+C_\epsilon(2^{-d}+\epsilon)^l$. (2) The expansion of $K^nF$ holds in $L^4$, hence in $L^1$. A nonzero leading coefficient at modulus $\rho>2^{-g}$ gives $\limsup_n\rho^{-n}\|K^n(F-\Pi F)\|_{L^1}>0$ by uniqueness of exponential polynomials after pairing with a bounded function. (3) is Theorem B.2 for $\mathcal G^+$. $\square$

**What this achieves.** In stationarity, on a genuine Banach realization, the mixing hypothesis of `ties.tex` at $\kappa=7/29$ is **equivalent** to the absence of marked eigenvalues in $2^{-5/6}\le|\lambda|<1$ on the height record, and that absence is certified by one vanishing subsequence of the nonnegative two-copy number $2^{(5/3+\epsilon)n}\mathcal S_n^+$. The operator-norm hypothesis has become a scalar statement about two independent through samples.

**Hypothesis 2.** For a mark $W$ that is a bounded even test of the height record, the functions $\mathbb E[X_0^aW^j\mid x_0]$ are predictions of observations of the height record with all moments. Lemma 21 covers such terminal generators without change, so one may add them to $\mathcal C$ at level $a$. I checked this by inspection of the proof of Lemma 21 only.

**What it does not achieve.** It does not prove $\rho_1^+<2^{-g}$. It says nothing about the nonstationary marginals $\nu_k$ of a selected well. Both points are taken up below.

### II.1.4 What a slow base would have to be: the coupling of record and score

**Theorem B.4 (rate if and only if decoupling at every compact state).** Let $\mathcal G$ be $\mathcal H$ or $\mathcal G^+$ and $0<g<d$.

1. If $\rho_1(\mathcal G)<2^{-g}$, there are $g_1>g$ and $D<\infty$ such that for every compact state $p$ of (29) and every $B\in\mathcal G$,
 $$
 \big\|f_n[B](p)-\Pi(B)\,\mathcal L_p(Z,M)\big\|_{\rm TV}\le CR(p)^D2^{-ng_1}\|B\|_\infty ,
 \tag{B.4}
 $$
 where $\mathcal L_p(Z,M)$ is the law of position and score. Equivalently, for every bounded Borel $\phi$ on $\mathbb R^3$, which may depend on $n$,
 $$
 \big|\mathbb E_p\big[\phi(Z,M)\,(B(V_n)-\Pi B)\big]\big|\le CR(p)^D2^{-ng_1}\|B\|_\infty\|\phi\|_\infty .
 \tag{B.5}
 $$
2. Conversely, if for one compact state $p$, one $B\in\mathcal G$ and one fixed bounded Borel $\phi$,
 $$
 \limsup_{n\to\infty}2^{ng}\big|\mathbb E_p\big[\phi(Z,M)\,(B(V_n)-\Pi B)\big]\big|>0 ,
 $$
 then $\rho_1(\mathcal G)\ge2^{-g}$.

*Proof.* (1) Apply Theorem 14 to the centered test $B-\Pi B$ at depth $d$. By Theorem 19 every joint coefficient at a base of modulus at least $2^{-g}$ vanishes, including the unit base, because the stationary coefficients do. Finitely many bases of modulus below $2^{-g}$ remain, with coefficients bounded by $CR(p)^D\|B\|_\infty$ in variation. Since $f_n[1](p)=\mathcal L_p(Z,M)$, this is (B.4). (2) If no joint coefficient at $p$ had modulus at least $2^{-g}$, the pairing would be $o(2^{-ng})$. So some joint coefficient with $|\lambda|\ge2^{-g}$ is nonzero at $p$, and by Theorem 19 the stationary coefficient is nonzero. $\square$

**Corollary B.4a (a test at one compact state).** $\rho_1(\mathcal G)<2^{-g}$ implies $2^{ng}\,\mathbb E_p[e^{itM}(B(V_n)-\Pi B)]\to0$ for every real $t$, every compact $p$ and every $B\in\mathcal G$. A single triple $(p,t,B)$ for which this fails is an obstruction to the rate $g$. The states may be finite lists of priced sites (Theorem 23).

**Corollary B.4b (the correction polynomial of `ties.tex` is constant here).** Suppose $\rho_1(\mathcal G)<2^{-g}$ with $d'\alpha<g$, and suppose that for a mark $W=B(V)$, $B\in\mathcal G$, at one compact state $p$, the conclusion (cf) of Theorem `prop` of `ties.tex` holds with $C(v)=\sum_{l\le d'}\gamma_lv^l$:
$$
 \big|\mathbb E_p\big[e^{itM}\{W-C(it\varepsilon_n)\}\big]\big|\le C2^{-ng}(1+|t|)^{d'+1},\qquad\varepsilon_n=2^{-n\alpha}.
$$
Then $\gamma_l=0$ for $1\le l\le d'$.

*Proof.* Subtract (B.5) with $\phi=e^{ity}$. This gives $\sum_{l\ge1}\gamma_l(it)^l2^{-nl\alpha}\,\mathbb E_pe^{itM}=O(2^{-ng})$ for each $t$. Choose $t\ne0$ small with $\mathbb E_pe^{itM}\ne0$. The lowest nonzero $\gamma_{l_0}$ would give a term of exact order $2^{-nl_0\alpha}$ with $l_0\alpha\le d'\alpha<g$. $\square$

**Reading.** In the global-winner chain of Track 233, the rate that `ties.tex` needs is **the same thing** as independence of the bounded-window record from the score, in variation, to order $2^{-ng}$. Since $g>2\alpha$, the first-order and second-order coefficients $\gamma_{j,1}=\lim_n\mathrm{Cov}_\pi(X_n,W^j)$ and $\gamma_{j,2}$ must vanish for such marks. The weighted densities then satisfy $p_{i,j}=\gamma_{j,0}\,p_i$ up to $O(R^{-g})$ in variation, and the leading switching coefficient of `ties.tex` reduces to the variance of the mark times the tie density $\int p_1p_2$.

This gives a concrete list of the only natural candidates for bases in $[2^{-(\beta-\alpha)},1)$.

* *Heuristic identification (not a theorem).* A competitor at an outer scale selects on the score. If a record test $B$ had a first-order coupling $\mathbb E_p[\phi(M)(B(V_n)-\Pi B)]\approx-2^{-n\alpha}\Gamma_1(B)\,\mathbb E_p\phi'(M)$ with $\Gamma_1(B)\ne0$, then by Theorem B.4(2) the base $2^{-\alpha}$ would be present, with coefficient function the tie hazard of the outer pair. A second-order coupling would give $2^{-2\alpha}$. By (B.2) these two, and only these two, powers of $2^{-\alpha}$ are slower than the threshold $2^{-(\beta-\alpha)}$.
* *Why they may vanish.* Additivity of the action along the path gives $\sum_s\mathrm{Cov}(\text{segment}_s,M)$ equal to the variance of $M$, with about $1/h$ comparable terms. So the action of the path on a window of duration $h$ has covariance of order $h$ with the score, not of order $\mu(h)^2$. In rescaled units this is $h/\mu=2^{-n\beta}$: the first coupling that cannot vanish is the critical one, and it is the action density $c$. A Gaussian integration by parts in a white-noise environment gives the same order for every functional of the record, because the derivative of the score along the noise is the occupation measure of the path and the record is sensitive to it only on its own time window. This is an argument for $\Gamma_1=\Gamma_2=0$, hence for $\rho_1\le2^{-(\beta-\alpha)}$ or better. It is not a proof.

So the open exclusion problem has the following sharp form: **prove the two sum rules $\Gamma_1(B)=\Gamma_2(B)=0$ for bounded even tests of the height record**, in the quantitative form (B.5) with $g>\beta-\alpha$. Theorem B.4 shows that nothing else can obstruct the rate that comes from selection on the score, and Theorem B.2 gives the stationary two-copy certificate.

### II.1.5 Constrained selected wells

*What transfers to nonstationary inputs.*

**Proposition B.5.** If $\rho_1(\mathcal G)<2^{-g}$, then for every probability law $\nu$ on compact states of (29) with $\int R(p)^D\nu(dp)<\infty$,
$$
 \int\big\|f_n[B](p)-\Pi(B)\,\mathcal L_p(Z,M)\big\|_{\rm TV}\,\nu(dp)\le C_\nu2^{-ng_1}\|B\|_\infty .
$$

This is (B.4) integrated. It replaces, for bounded-window marks and for the **unconstrained** winner, the requirement of `ties.tex` that the spaces embed in $L^4(\nu_k)$ uniformly: what the proof of Theorem `prop` uses is decay along the given chain, and Proposition B.5 gives it in $L^1(\nu)$ for any input law with a polynomial size moment. No stationarity of the input is needed. The reason is that Track 233 proves its expansion at **every** compact state, with polynomial cost, and Theorem 19 identifies the bases with the stationary ones.

*What does not transfer.* A constraint $Z\in B_i$ imposed at the middle plane during the minimization. I confirm the analysis of Track 233 §15.3 and add two precise remarks.

1. The constrained winner equals the unconstrained winner exactly on the event that the unconstrained winner lies in $B_i$. The constrained experiment is the unconstrained one restricted to that event, plus a defect of total mass $\mathbb P_p(Z\notin B_i)$ on which the root is a different point. For the cell that contains the global winner the defect is small. For a **runner-up** cell the defect is everything, and runner-up cells are exactly what the switching estimate of `ties.tex` needs.
2. Rooted at the constrained winner, the inward transition is the fill conditioned on the minimizer **over the rescaled cell** being at the origin. This is a kernel $K^{(D')}$ that depends on the rescaled cell $D'$, and $D'$ grows by the factor $2$ in space at each inward step. So the constrained chain is Markov additive on the pair (state, cell), not on the state alone, and it is not time-homogeneous. Hypothesis 1 of `ties.tex` for a fixed kernel does not describe it. This is the content of item H1 of Track 242.

*A way around that stays inside what Track 233 proves.* Do not constrain the middle plane. Define the competing wells by **separated groups of offers on the end faces**. Such inputs are compact states of (29) on finite unions of boxes, and Track 233 already proves, in Theorem 19 Step 3, that for groups at mutual distance $L$ the competition factorizes: by (56), for a target group with $m$ rivals,
$$
 \mathbb E\big[\phi(Z)B(V_n);\ \text{target wins}\big]=\int\phi(z)\,S(y-a_0)^m\,f_n[B](p,dz,dy)+O(L^{-P}) ,
$$
uniformly in $n$. This is the independent-wells structure of the switching theorem of `ties.tex`, obtained with no constraint at the middle plane, and with the score retained in $f_n$. Under $\rho_1(\mathcal G^+)<2^{-g}$, (B.4) then gives each well's joint law of record and score to $O(R^D2^{-ng_1})$. What is missing for an application is the shell decomposition of the original problem into face-separated groups, with sizes $R(p)$ and separations $L$ controlled together. I did not attempt it. I record it as the direction in which the selected-well gap can be closed without a new disintegration.

**Summary of II.1.** The fusion is complete in stationarity and reduces to one scalar test (Theorems B.2 and B.3). On full spaces the rate is impossible (Proposition B.1). The slow bases that could defeat it are identified as couplings of record and score (Theorem B.4), which also shows that under the rate the correction polynomial of `ties.tex` is trivial for bounded-window marks. Nonstationary inputs are harmless for the unconstrained winner (Proposition B.5). The exclusion of slow bases, and the middle-plane constraint, remain open.

---

## II.2 The bridge to `changing.tex`

### II.2.1 The two determinants side by side

| | `changing.tex`, Theorem `main` | Track 233, Theorem 24 |
|:--|:--|:--|
| Law | one recurrent limit $D$, not necessarily scaling | one fixed self-similar law |
| Operator | unmarked centered transition $\mathcal T_{0,n}$ on priced tests | marked Palm kernel $K$ on bounded-window records |
| Rows | three outer prices $P_i=(p_i,g_i,l_i)$ with alternatives | cylinder tests $g_i$ of the outer pair |
| Columns | $w_D$ and two savings $A_h^D(B;\cdot)$, $A_h^D(B';\cdot)$ | centered invariant tests $B_j$ of the record |
| Statement | $\det_3(h)=o(h^2)$ along $h=2^{-n}$, for all data | $\liminf_n2^{4n\beta}\mathcal I_n=0$, one subsequence of one number |
| Conclusion | $\kappa_-=\kappa_+$ | the rank-one expansion (51) at that law |
| Status | hypothesis unproved | hypothesis unproved |

Both normalize by the action-density rate. With $h=b^{-z}$, $h/\mu(h)=h^{1-\kappa}=b^{-z(1-\kappa)}=b^{-\beta}$, so "$2\times2$ minors of $\mu T^nV_B$ are $o(h^2)$" and "$2\times2$ minors of $T_nB_j$ are $o(\lambda_*^{2n})$" are statements at the same rate, and each says that after one distinguished direction is removed the response has rank one. So far they look dual. They are not, as stated, and the reason is elementary.

### II.2.2 An exact dictionary

Work at a self-similar law. Fix a compact one-trip state $p=(H,G)$ on the faces $\pm1$ and an alternative $l$. At depth $n$ the centered gap is $(-th_n,th_n)$ with $h_n=2^{-nz}$, the cost unit is $\mu_n=2^{-n\alpha}$ and the space unit is $W_n=2^{-n}$; note $W_n^2=h_n\mu_n$ because $z+\alpha=2$. Let $H_-,G_+$ be the prices at the two cut times, $X$ the winning path, $a$ its action across the gap and $M$ the score, so that $M=H_-(X(-th_n))+a+G_+(X(th_n))$.

For a finite list $B=\{(u_j,v_j,d_j)\}$, with the symmetry averages of `changing.tex` understood, and offsets $(u,v)\in\mathbb R^4$, define the **germ saving** $\Delta_{u,v}\ge0$ by
$$
 \mu_n\Delta_{u,v}=\Big(M-\min_j\big[H_-(x+W_nu_j)+K(x+W_nu_j,\,y+W_nv_j)+G_+(y+W_nv_j)-\mu_nd_j\big]\Big)_+ ,
 \tag{B.6}
$$
at $x=X(-th_n)+W_nu$, $y=X(th_n)+W_nv$, where $K$ is the kinetic cost across the gap. $\Delta_{u,v}$ is a function of the rescaled record $V_n$: it reads the anchored prices at the two cut times at bounded offsets from the path, the chord, and the action. It is invariant under the face shear because it is a difference of total scores. The saving of `changing.tex` at $(x,y)$, with the original value $L=M\wedge l$ in the same realization, is
$$
 \big(L-\min_jU_j(x,y)\big)_+=\mu_n\Delta_{u,v}\,\mathbf 1\{M<l\}+\big(\mu_n\Delta_{u,v}-(M-l)\big)_+\mathbf 1\{M\ge l\}.
 \tag{B.7}
$$

**Lemma B.6 (exact ladder identities).** Write $Y_r=|\{(u,v):\Delta_{u,v}>r\}|$ and $\Phi_j=\int\Delta_{u,v}^j\,du\,dv$. With $\mu=\mu_n$,

1. $\displaystyle A_h(B;p,l)=\mu\int_0^\infty\mathbb E_p\Big[Y_r(V_n)\,\big(\mathbf 1\{M<l\}+\mathbf 1\{l\le M<l+\mu r\}\big)\Big]dr .$
2. $\displaystyle \int_{\mathbb R}\Big(A_h(B;p,l)-A_h(B;p,\infty)\,\mathbb P_p(M<l)\Big)dl=\frac{\mu^2}{2}\,\mathbb E_p\Phi_2-\mu\,\mathrm{Cov}_p(\Phi_1,M).$

*Proof.* (1) For $s=M-l\ge0$, $\mu\int_0^\infty\mathbf 1\{\Delta>r\}\mathbf 1\{r>s/\mu\}dr=(\mu\Delta-s)_+$; integrate (B.7) over $(u,v)$. (2) For fixed $M$ and $\Delta$, $\int_{\mathbb R}[(M\wedge l-M+\mu\Delta)_+-\mu\Delta\mathbf 1\{M<l\}]dl=\int_{M-\mu\Delta}^M(l-M+\mu\Delta)dl=\mu^2\Delta^2/2$, which after integration over $(u,v)$ and expectation gives the first term. For the second, $A_h(B;p,\infty)=\mu\,\mathbb E_p\Phi_1$, and $\int_{-N}^{N}\mathbf 1\{M<l\}\,dl=N-M$ when $|M|<N$, so $\int_{-N}^{N}\mathrm{Cov}_p(\Phi_1,\mathbf 1\{M<l\})\,dl\to-\mathrm{Cov}_p(\Phi_1,M)$ as $N\to\infty$, by the moments of $M$ and $\Phi_1$. $\square$

Item 1 is the dictionary. **The measurement of `changing.tex` is a joint expectation of Track 233**, of the kind $b_n(p,\phi;B)=\mathbb E_p[\phi(Z,M)B(V_n)]$ of Theorem 23, with record tests $Y_r$ and score tests $\mathbf 1\{M<l\}$ and $\mathbf 1\{l\le M<l+\mu r\}$. The second score test has width $\mu r$. It is there because the positive part in the saving is a **nonlinear** function of the score: a connection can make the trip beat an alternative that was winning by less than the saving.

### II.2.3 The determinant of `changing.tex` under a marked gap

For the bounded-window theory, truncate the integral over offsets to $|u|,|v|\le\rho$ and write $A_h^\rho$, $Y_r^\rho$, $\Phi_j^\rho$. Then $Y_r^\rho$ is a bounded invariant test of the path record with disk radius $\rho+\max_j(|u_j|,|v_j|)$. Let $\mathcal H_\rho$ be the class $\mathcal H$ for that radius and $\bar\Phi_j=\bar\Phi_j^\rho(B)=\mathbb E_\Pi\Phi_j^\rho$ the stationary moments.

**Theorem B.7 (a marked gap forces the level-derivative ladder).** Assume

* (G) $\rho_1(\mathcal G)<2^{-2\alpha}$ for a class $\mathcal G$ as in Theorem B.4 that contains the centered tests $Y^\rho_r-\Pi Y^\rho_r$, $r>0$. By (B.2) this holds with $\mathcal G=\mathcal H_\rho$ under (51), and with the even tests of the height record of that radius under the rate $g>\beta-\alpha$ of `ties.tex`.
* (M) $\sup_n\mathbb E_p\Phi_4^\rho<\infty$ and $\bar\Phi_4<\infty$, with a stretched-exponential tail of $\Delta_{u,v}$ uniformly in $n$.
* (F) under $p$ the score $M$ has a density $f$ of class $C^2$ near $l$. Write $w(l)=\mathbb P_p(M<l)$.

Then, with $\mu=\mu_n$,
$$
 A_h^\rho(B;p,l)=\mu\,\bar\Phi_1\,w(l)+\frac{\mu^2}{2}\,\bar\Phi_2\,f(l)+\frac{\mu^3}{6}\,\bar\Phi_3\,f'(l)+o(\mu^3).
 \tag{B.8}
$$
Consequently, for three alternatives $l_1,l_2,l_3$ satisfying (F) and two lists $B,B'$,
$$
 \det\Big[w(l_i),\,A_h^\rho(B;p,l_i),\,A_h^\rho(B';p,l_i)\Big]_{i=1}^3
 =\frac{\mu^5}{12}\Big(\bar\Phi_2(B)\bar\Phi_3(B')-\bar\Phi_3(B)\bar\Phi_2(B')\Big)\det\Big[w(l_i),f(l_i),f'(l_i)\Big]_{i=1}^3+o(\mu^5).
 \tag{B.9}
$$
Here $\mu^5=h^{5\kappa}$ and $5\kappa<\tfrac54<2$. So whenever the two factors in (B.9) are nonzero, the determinant is of exact order $h^{5\kappa}$ and is **not** $o(h^2)$.

*Proof.* By Theorem B.4(1) with $g=2\alpha$ there is $g_1>2\alpha$ such that, uniformly in $r$ and in bounded score tests $\phi$ that may depend on $n$,
$$
 \mathbb E_p[Y^\rho_r(V_n)\phi(M)]=\Pi(Y^\rho_r)\,\mathbb E_p\phi(M)+O(R(p)^D2^{-ng_1}).
$$
Use Lemma B.6(1) for the truncated saving. The part $r>2^{\epsilon n}$ is $O(2^{-nP})$ for every $P$ by (M). On $r\le2^{\epsilon n}$ the decoupling error contributes $O(\mu2^{\epsilon n}2^{-ng_1})$, which is $o(\mu^3)$ for $\epsilon<g_1-2\alpha$. The main term is
$$
 \mu\int_0^\infty\Pi(Y^\rho_r)\Big(w(l)+\mathbb P_p(l\le M<l+\mu r)\Big)dr ,
$$
and by (F), $\mathbb P_p(l\le M<l+s)=sf(l)+\tfrac{s^2}{2}f'(l)+O(s^3)$. Since $\int_0^\infty r^{j-1}\Pi(Y^\rho_r)dr=\bar\Phi_j/j$, this is (B.8), with remainder $O(\mu^4\bar\Phi_4)$. For (B.9) the multiples of the first column drop out and the two remaining columns are $\tfrac{\mu^2}{2}\bar\Phi_2f+\tfrac{\mu^3}{6}\bar\Phi_3f'+o(\mu^3)$. $\square$

**Nondegeneracy.**

* *(N1)* $\det[w(l_i),f(l_i),f'(l_i)]$ vanishes for all triples in an interval only if $w,f,f'$ are linearly dependent there, that is, only if the distribution function of the score solves a constant-coefficient linear equation $c_2w''+c_1w'+c_0w=0$ on that interval.
* *(N2)* For the single connection with discount $d$, $\partial_d\bar\Phi_j=j\bar\Phi_{j-1}$ for $j\ge1$, where $\bar\Phi_0(d)$ is the mean volume of the offsets in the ball with positive saving. If $\bar\Phi_3=c\,\bar\Phi_2$ for all large $d$, differentiating three times gives $\bar\Phi_0=(c/3)\bar\Phi_0'$, so $\bar\Phi_0$ would grow exponentially in $d$. But $\bar\Phi_0$ is bounded by the volume of the ball. Hence there are discounts $d,d'$ with $\bar\Phi_2(d)\bar\Phi_3(d')\ne\bar\Phi_3(d)\bar\Phi_2(d')$.

**What Theorem B.7 says about the two programs.** The hypothesis (det) of `changing.tex`, for truncated savings and along the sequence of Track 233, and the marked gap (G) are **mutually exclusive** at a self-similar law, under (M), (F), (N1). In particular:

* (51) implies that (det) fails. The target of Track 233 and the hypothesis of `changing.tex` cannot both hold.
* The rate of `ties.tex` implies that (det) fails.
* If (det) holds, the marked chain has a base of modulus at least $2^{-2\alpha}$, far above $\lambda_*$.

So the two determinants are **not** dual expressions of one rank collapse. The matrix $[\langle g_i,T_nB_j\rangle]$ of Track 233 pairs record tests with tests of the outer pair and never touches the score. The matrix of `changing.tex` uses savings, which by (B.7) contain a score test of width $\mu r$. Under decoupling this produces, besides the column $w$, the three columns $\partial_lw,\partial_l^2w,\partial_l^3w$ at orders $\mu^2,\mu^3,\mu^4$, all larger than $h$ by (B.2). `changing.tex` removes only $w$.

**Lemma B.6(2) shows what (det) would need instead.** If $A_h(B;p,l)=\mu c(B)w(l)+O(h)$ with integrable control in $l$, then
$$
 \mathrm{Cov}_p(\Phi_1,M)=\frac{\mu}{2}\,\mathbb E_p\Phi_2+O(h/\mu)\qquad\text{for every list }B .
$$
That is a **nonzero first-order coupling** of the record with the score, tuned to cancel the ladder for every list: in the notation of II.1.4 it says $\Gamma_1(\Phi_1(B))=\tfrac12\bar\Phi_2(B)>0$, the opposite of the sum rule $\Gamma_1=0$, and by Theorem B.4(2) it puts the base $2^{-\alpha}$ into the marked spectrum.

The tuning is implausible for a second reason, which does not use any gap. For the single connection with discount $d$ and offsets in a ball, $\tfrac12\bar\Phi_2(d)$ grows like $d^2$ times the volume of the ball. The standard deviation of $\Phi_1^\rho(d)$ stays bounded as $d\to\infty$, because for large $d$ the positive part in (B.6) is inactive with high probability and $d$ enters additively. So the tuning fails for large discounts as soon as the normalized coupling $\mu_n^{-1}\mathrm{Cov}_p(B(V_n),M)$ is bounded by a fixed constant times the standard deviation of the test $B$, uniformly in $n$. Such a bound is what the additive structure of the score suggests: the part of $M$ that the record at depth $n$ can see has size $\mu_n$. I did not prove it.

**Scope and confidence.** The mathematics of Theorem B.7 is short and I checked the ladder numerically (II.3). Three points limit its reach, and I state them plainly.

1. *Truncation.* (B.8) is for savings integrated over a ball of offsets. For the literal savings one needs the decoupling bound uniformly in the radius with a summable constant. I expect it and did not prove it. The proofs in `shortcuts.tex` themselves work with local measurements of finite radius.
2. *Sequences.* (det) is assumed along $h=2^{-n}$; Track 233 is written for the space ratio $b=2$, that is $h_n=2^{-nz}$. Nothing in Track 233 §§7–12 uses the value of $b$, and with $b=2^{\xi}$ the two sequences coincide. I did not re-audit Track 233 for general $b$.
3. *Identification.* I matched the two experiments term by term: faces, centered gap, kinetic connections, the original value $L$ in the same realization, the units $W$ and $\mu$, and $w=\mathbb P(Z<l)$. An error here would void the comparison. The elementary core does not depend on it: for any score with a smooth density and any saving that is independent of it, the three-column determinant is of order $\mu^5$ (Check 3).

Subject to these, my assessment is that **(det) is not satisfiable** at a self-similar law with a marked gap, for a reason unrelated to uniqueness. The implication proved in `changing.tex` is unaffected and the `PASS` of Track 243 stands; what changes is the value of that implication as a route. The same applies to the $o(h)$ hypothesis of Theorem `test` in `shortcuts.tex`. I also expect, but did not prove, that the ladder functions are eigenvectors of $\mathcal C^D_{1/2}$ on $\mathcal B_D$ with multipliers $2^{-jk}$, $j=1,2,3$, all larger than $2^{-(1-k)}$; if so, the spectral space in the proof of Theorem `test` has dimension at least five at every exactly scaling law, and the contraction (strict) of `centered.tex` fails there. **This is the claim of this report that most needs an independent check.**

### II.2.4 The corrected determinant

Define the **ladder** as the saving computed with an independent stationary record,
$$
 \mathcal L^\rho_h(B;p,l)=\int_{|u|,|v|\le\rho}\mathbb E_\Pi\otimes\mathbb E_p\Big[\big(M\wedge l-M+\mu\Delta'_{u,v}\big)_+\Big]du\,dv ,
 \tag{B.10}
$$
where $\Delta'$ is drawn from the stationary law of the record, independently of $M$. It is computable from two separate laws and equals $\sum_{j=1}^{4}\frac{\mu^j}{j!}\bar\Phi_j\,\partial_l^{j-1}w+O(\mu^5)$ when the density is smooth.

**Corollary B.8 (the corrected determinant vanishes under (51)).** Assume (51) on $\mathcal H_\rho$, (M), and

* (R) the marginal in $y$ of the total variation of $G_*(p)$ has a bounded density near $l$.

Let $\Phi_1^{\rho,n}(B)=\int_{|u|,|v|\le\rho}(\Delta_{u,v}\wedge n^{C})\,du\,dv$ be the clipped first moment, a bounded invariant test, and $\ell_n(B)=\ell\big(\Phi_1^{\rho,n}(B)-\Pi\Phi_1^{\rho,n}(B)\big)$ with $\ell$ the functional of (51), so that $|\ell_n(B)|\le C'n^{C}$. Then for a suitable fixed $C$ there is $\epsilon>0$ such that, with $h_n=\mu_n\lambda_*^n=2^{-nz}$,
$$
 A^\rho_h(B;p,l)-\mathcal L^\rho_h(B;p,l)=h_n\,\ell_n(B)\,G_*(p)\{y<l\}+O\big(h_n2^{-n\epsilon}\big),
 \tag{B.11}
$$
and therefore $\det\big[w,\ A^\rho_h(B)-\mathcal L^\rho_h(B),\ A^\rho_h(B')-\mathcal L^\rho_h(B')\big]=O\big(h_n^2\,n^{C}2^{-n\epsilon}\big)=o(h_n^2)$ on any three alternatives that satisfy (R).

*Proof.* Use Lemma B.6(1) for the true law and for the product law in (B.10). The part $r>n^{C}$ is smaller than any power of $h_n$ by the tail in (M), once $C$ is large. For $r\le n^C$ apply Corollary 20 to the tests $Y^\rho_r$, which are bounded by the volume of the ball uniformly in $r$. Under (51) the retained bases other than $\lambda_*$ have smaller modulus, so for every bounded score test $\phi$, which may depend on $n$,
$$
 \mathbb E_p\big[\phi(M)\,(Y^\rho_r(V_n)-\Pi Y^\rho_r)\big]=\lambda_*^n\,\ell(Y^\rho_r-\Pi Y^\rho_r)\,G_*(p)[\phi]+O\big(R(p)^D2^{-n(\beta+\epsilon)}\|\phi\|_\infty\big).
$$
For $\phi=\mathbf 1\{y<l\}$, multiplying by $\mu_n$ and integrating over $r\le n^C$ gives $h_n\ell_n(B)G_*(p)\{y<l\}$ and an error $O(\mu_nn^{C}2^{-n(\beta+\epsilon)})$. For $\phi=\mathbf 1\{l\le y<l+\mu_nr\}$ the critical term is at most $C\lambda_*^n\mu_nr$ by (R), which after the factor $\mu_n$ and the integration is $O(h_n\mu_nn^{2C})$. The terms with $\Pi Y_r^\rho$ add up to (B.10). The two corrected columns are parallel to $G_*(p)\{y<l\}$ up to $O(h_n2^{-n\epsilon})$, and their leading parts are at most $Ch_nn^{C}$. $\square$

If $\ell$ is continuous on some $L^q(\Pi)$ with $q<\infty$, then $\ell_n(B)$ converges to $\ell(\Phi_1^\rho(B)-\bar\Phi_1)$ and (B.11) takes the form $h_n\,\ell(\Phi_1^\rho(B))\,G_*(p)\{y<l\}+o(h_n)$. I did not check that continuity.

$G_*(p)$ is absolutely continuous with respect to the law of $(Z,M)$, as a limit in variation of measures that are, and the one-trip minima are atomless (`centered.tex`, proof of Theorem `criterion`); (R) strengthens this to a bounded density.

**Reading.** After the ladder is subtracted, the determinant of `changing.tex` **is** the determinant criterion of Theorem 23, restricted to score tests $\mathbf 1\{y<l\}$ in the rows and to savings tests in the columns. In that corrected sense the two mechanisms are the same: one distinguished response at the action-density rate, the functional $\ell$ on the record side, and the kernel $G_*$ on the outer side, which plays the role of $a_D$. The statistic $\mathcal I_n$ of Theorem 24 needs no correction because none of its tests reads the score.

A converse (corrected determinant $o(h^2)$ for all data implies (51)) would need the savings tests $Y_r^\rho$ to span the retained space, a marked analogue of Theorem `span` of `shortcuts.tex`. I did not prove it. For the same reason I could not transplant the single-subsequence device of Theorem 24 to the corrected determinant: one determinant can vanish along a subsequence because of a phase, and only a spanning family of them, summed in squares, has a strict dichotomy.

At a recurrent law that is not exactly scaling, Lemma B.6 still holds, because it is an identity. The decoupling input is not available there, so Theorem B.7 says nothing about such laws. This restriction costs less than it seems. By Theorem `main` of `changing.tex`, (det) at a recurrent member $D$ implies that the normalized limits agree in all the priced tests, and then $D$ is exactly scaling in those tests. So, subject to the scope points of II.2.3, a world in which (det) holds is a world in which the limit is self-similar **and** its marked chain has a base of modulus at least $2^{-2\alpha}$, or one of (M), (F), (N1) fails. In the world that Track 233 aims at, where (51) holds, (det) is false.

---

## II.3 Numerical sanity check of the ladder

**Check 3** (single core, same environment prefix as Checks 1 and 2). Toy model: $M$ standard normal, $\Delta=(X+d)_+$ with $X$ standard normal independent of $M$, two "lists" $d=1$ and $d'=2.5$, three alternatives $l\in\{-0.7,0.1,0.9\}$. The saving $\mathbb E(M\wedge l-M+\mu\Delta)_+$ is computed by quadrature. The prediction of (B.9) for the coefficient of $\mu^5$ is $-0.0366252$.

| $\mu$ | $\det/\mu^5$ | ratio to (B.9) | $\big(\text{saving}-\text{three terms of (B.8)}\big)/\mu^4$ at $l=0.1$, $d=1$ |
|:--|:--|:--|:--|
| 0.08 | $-0.041752$ | 1.1400 | $-0.1587$ |
| 0.04 | $-0.039366$ | 1.0748 | $-0.1603$ |
| 0.02 | $-0.038034$ | 1.0385 | $-0.1610$ |
| 0.01 | $-0.037339$ | 1.0195 | $-0.1613$ |

The ratio tends to one with an error linear in $\mu$, and the remainder of (B.8) is of order $\mu^4$, with a constant close to the next ladder term $\tfrac1{24}\Phi_4f''(l)\approx-0.16$. This confirms the algebra of (B.8) and (B.9). It is not evidence about the percolation model.

---

## II.4 What remains open, in order of leverage

1. **The two sum rules.** Prove (B.5) with $g>\beta-\alpha$ for bounded even tests of the height record: the record at the winner is independent of position and score, in variation, to order $2^{-ng}$. By Theorems B.3 and B.4 this is equivalent to Hypothesis 1 of `ties.tex` in stationarity on the ladder of Theorem 22, and by Proposition B.5 it extends to nonstationary inputs for the unconstrained winner. The stationary certificate is one vanishing subsequence of $2^{2ng}\mathcal S^+_n$. The additivity of the action explains why the action itself couples only at the critical order; what is missing is the same statement for nonlinear tests.
2. **An independent check of Theorem B.7 and of its reading of `changing.tex`**, in particular the three scope points of II.2.3. If the reading is right, the single-limit determinant must be replaced by the corrected determinant of II.2.4 before it can serve as a target.
3. **Selected wells without a middle-plane constraint**: a shell decomposition into face-separated groups, for which (56) already gives the factorized competition.
4. **Simplicity at $\lambda_*$**: (52), or the two requirements of Theorem 23, or the vanishing subsequence of Theorem 24. Nothing in this report advances it.
5. **A spanning theorem for savings tests** in the marked setting, which would turn Corollary B.8 into an equivalence.
6. **The imports** of L-7 in I.14, above all Track 159 §3.1 and (32).

None of these is closed here. **$\kappa_-=\kappa_+$ remains open.**

---

# Executive Summary

**Part I.** I audited all 24 numbered results of Track 233, twice, as a hostile referee. The outcome is 16 `PASS`, 8 `PASS-WITH-MINOR-FIXES`, 0 `SPLIT`, 0 `GAP-FOUND`. The thirteen repairs F-1 to F-13 are insertions and rewordings; the three that matter are F-10 (promote the path-tube extension of Theorem 11 to a proposition), F-11 (isolate the support transfer of Theorem 19 Step 2 as a lemma) and F-13 (state the height record and its admissibility as a proposition). All five hotspots were examined and none hides a defect: the chain rule (11) is seed-independent; (22) needs no lower tail; the first-failure renewal and both halves of the compactness in Proposition 13 are correct; (43) divides by nothing; Jordan blocks and close poles cost only a fixed constant in Lemma 16; the order of limits in Theorem 19 Step 3 is $C$, then $P$, then $L$; the exterior square in Theorem 24 loses nothing at a Jordan block. Everything is conditional on Track 159 §1 and on five imports that I did not re-derive (L-7). Three numerical checks of algebra support Lemma 16, identity (65) and the ladder of Part II.

**Part II.** Using what survived, I proved the following, each relative to Part I.

* *Obstruction.* On any space that contains the eigenvectors of Track 176 Theorem 25, no mixing rate above $\beta-\tfrac12$ is possible, and $\beta-\tfrac12<\beta-\alpha$. So the hypothesis of `ties.tex` cannot hold on an $L^p$-closed space (Proposition B.1). The ladder of Theorem 22 escapes because its norm excludes those vectors.
* *A clean separating test.* A nonnegative two-copy statistic $\mathcal S_n$ satisfies $\mathcal S_n^{1/(2n)}\to\rho_1$, the first nontrivial marked modulus. One subsequence with $2^{2ng}\mathcal S_n\to0$ proves that there is no marked eigenvalue with $2^{-g}\le|\lambda|<1$. At $7/29$ and $g$ just above $5/6$ this separates slow modes from the critical mode $2^{-11/9}$, which is invisible at that normalization (Theorem B.2).
* *Fusion.* On the stationary ladder of Theorem 22, Hypothesis 1 of `ties.tex` holds if and only if no such eigenvalue exists on the height record (Theorem B.3).
* *Structure of a slow mode.* The rate is equivalent to independence, in variation, of the bounded-window record from position and score at every compact state. Under it the correction polynomial of `ties.tex` is constant for bounded-window marks, and nonstationary inputs are harmless for the unconstrained winner (Theorem B.4, Proposition B.5). The only natural candidates for slow modes are first- and second-order couplings of record and score, at $2^{-\alpha}$ and $2^{-2\alpha}$.
* *The bridge.* The measurement of `changing.tex` is a joint expectation of Track 233 in which the score is tested on a window of width comparable to the saving (Lemma B.6). Under any marked gap better than $2^{-2\alpha}$, in particular under (51) or under the rate of `ties.tex`, the three-column determinant of `changing.tex` equals an explicit nonzero multiple of $h^{5\kappa}$ and is therefore not $o(h^2)$ (Theorem B.7, for savings truncated to a ball of offsets). The two determinants are not dual as stated. They become the same rank-one statement after the level-derivative ladder $\partial_lw,\partial_l^2w,\partial_l^3w$ is subtracted (Corollary B.8).

**What I did not prove.** The exclusion of slow marked eigenvalues; simplicity at $\lambda_*$; anything for a minimization constrained at the middle plane; the extension of Theorem B.7 to untruncated savings; a converse to Corollary B.8. The reading of Theorem B.7 as "the hypothesis of `changing.tex` is not satisfiable at a self-similar law with a marked gap" is my assessment, not a theorem about that manuscript, and it should be checked independently before anyone relies on it.

**The equality $\kappa_-=\kappa_+$ is not proved.**
