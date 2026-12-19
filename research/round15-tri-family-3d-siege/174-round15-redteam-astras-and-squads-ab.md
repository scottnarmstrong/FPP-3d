# Track 174 · Wave-2 Cross-Family Red-Team Audit (Part 1/2): Tracks 162, 166 (Astra) and 164, 165, 167, 168 (Neon)

**Auditor:** Claude Opus (cross-family; no self-family report audited). **Scope:** the six Round-15 reports listed in the brief, against Track 159 (§§1, 7, 9), `response.tex` (Theorems 1–6, the Gaussian-price obstruction) and the version-one manuscripts in the papers directory. All six reports were treated as read-only.

**Method.** I read Tracks 162 and 166 in full, line by line. I recomputed every displayed exponent, sign and algebraic identity in them, and I checked the external lemmas they lean on against the manuscripts, in particular the *relative* discount lemma of *Midpoints* §4 and the finite-range locality of the microscopic rule in *Braids*. Tracks 164, 165, 167 and 168 were each audited line by line by a separate hostile reader working from the same reference inputs. I then re-checked by hand every finding used in the verdicts and in the reconciliation. No numerical script of the audited tracks was rerun except for small single-core spot checks of Track 168's fixed-point and Toeplitz constants. "Line *n*" always refers to the audited file.

**Verdict scale.** `PASS`: correct as stated relative to the declared inputs. `PASS-WITH-MINOR-FIXES`: correct after a local repair that changes no conclusion. `SPLIT`: part proved, part not, or proved only for a narrower statement. `GAP-FOUND`: a claimed implication does not follow, a claimed hypothesis fails, or a numerical claim is wrong. The Master Verdict Table is in §0. The detailed critiques follow in §§1–6, and the reconciliation is in §7.

## 0. Master Verdict Table

`PWMF` = PASS-WITH-MINOR-FIXES. Fix tags refer to §§1–6.

| Track | Result | Verdict | Decisive reason / fix |
|---|---|---|---|
| 162 | Thm 1 ($PM_t=P$), (4), generator $D$ | PASS | $z>\beta$ makes the probe remainder $o(B^{-d})$; $L^1$-isometry of $S_c$ from self-similarity |
| 162 | Thm 2 ($N_iN_j=0$, $[D,N_i]=N_i$), (5a) | PASS | needs $d<2$, which holds; nit F162-1 (general range $(0,1-2\alpha]$) |
| 162 | Thm 3 (tilt evaluation), (6)–(9) | PASS | $B^{1-z}=B^{-\gamma}$; $(q+1)\gamma>d$ |
| 162 | Thm 4, Cor 5, (12a) | PASS | $\kappa+\xi\beta=1$; $C$ at $z-\alpha=\beta$ |
| 162 | Thm 6 (signed virial with $\Delta$) | PWMF | slab shear commutes with $G\ge0$ exterior weights; $\eta'=\eta-\Re\Delta/p$; F162-2 (reanchoring mean $h\ell(C)\ne0$ cancels pathwise) |
| 162 | Thm 7 (one-sample line × time) | PASS | cap $47/36$; $m_0>2d-z$ |
| 162 | Thm 8 (two-branch test), Prop 9, (24)–(25) | PASS | F162-3 (separation used only for a deletable vertex) |
| 162 | **Thm 10 (zero-innovation kernel)** | **PASS** | every link of (27)–(31) and the grid $g''$ re-derived; F162-4 ($M_n$ exponent $\max(a,a_*)$) |
| 162 | **Thm 11 (static sublog criterion)** | **PASS (reduction only)** | exact dichotomy; excludes no critical mode by itself; F162-5 (label collisions) |
| 162 | Cor 12, §12, §13 | PASS | $W^{2\beta-2}=W^{4/9}$; $c/(1+c)$, $\min(c,1)$ |
| 166 | Thm 2.1, Cor 2.2 (cross-law reciprocal root) | PASS | (2)–(5) and the conversion $2/(1+\kappa_-)$ re-derived |
| 166 | Thm 3.1, (7)–(9) | PASS | F166-2: $\kappa_\pm$ are uniform (set) indices |
| 166 | Thm 4.1, separation (12) | PASS | relative discount lemma confirmed in *Midpoints* §4; disjointness removes the count |
| 166 | Prop 5.1, §5.1 (16)–(22) | PASS | $J'=N/s^2$; $F_{ll},F_{lb},F_{bb}$; no joint concavity |
| 166 | **Thm 6.1 (two-copy test)** | **PASS** | monotone-tilt telescoping, $c_0=1/4$; triple exclusion needs $2(1-\rho)>1$ |
| 166 | §7 microscopic realization (29) | PWMF | F166-1: name finite-range locality (*Braids*) |
| 166 | §8 hierarchical $\mathbb Z/3$ model | PASS | (30) and the variance bracket verified; F166-2 wording "uniform indices" |
| 166 | Thm 9.1, (34), Prop 9.2 | PASS | $j=d\log J/d\log t$, $r=d\log M/d\log t-1$ |
| 166 | Thm 10.1, (39) | PASS | $\partial_lf=\beta b\partial_bf$; $J=t^{\beta/(2-\beta)}J(1)$ |
| 166 | **Thm 11.1 (binary, no log loss), (41)–(42)** | **PASS (both directions)** | boundary-strip telescoping charges $B$ at rate $d$; $\epsilon_0=r_0/2$ uniform; $q_D/(q_D+q_E)=1/(1+a)$ |
| 166 | Prop 12.1 ($8/3$ bound) | PASS | bracket (46) $\ge\frac34\times$ bracket (45) |
| 166 | Thm 13.1 ($c(F)$ rare switches) | PASS | both error conditions verified exactly |
| 166 | Thms 14.1, 15.1; Lemma 16.1, Thm 16.2 | PASS | exact $(1-\frac h2)B_2+\dots$ identity; $\omega=1/(2(1+\rho))$ |
| 164 | Thm 1 (shear-gradient, injectivity) | PWMF | injectivity fails on constants; restrict to $\mathcal V_d^0$, prove spatial ergodicity |
| 164 | Thm 2(a) layer-cake | PASS | no regularity needed |
| 164 | Thm 2(b) (3.3)–(3.5) | PWMF | sign $+2Wy_1/t$, $|z_1-z_2|=2W$; summary chain l.20 unproved |
| 164 | Thm 2(c) "$W^\alpha$ deficit" | GAP-FOUND | heuristic; relabel as remark |
| 164 | Thm 3(a) $K$-well construction | PWMF | missing hypothesis $p_{\rm shock}\le CW^{-1}$ in item 2 |
| 164 | Thm 3(b) renewal-pinning no-go | GAP-FOUND | heuristic about one scheme |
| 164 | Thm 4(a,b) (5.1)–(5.5) | PWMF | $L^2(\mu)$ not $\mathcal X$; $\mathcal A_0$ redefinition; (5.5) semisimple only |
| 164 | Thm 4(c) Static-CLT dichotomy | PASS | Jordan bound sharp at $m=2$ |
| 164 | Thm 5(a) (6.2) | PWMF | $L_*\le C_V$, not $C_0(F)$ |
| 164 | **Thm 5(b) local conservation (6.3)/(6.5)** | **PASS** | (6.5) is exactly $q_t(V)=0$ |
| 164 | Thm 5(c) null-Lagrangian invariance (6.4) | PWMF | diagonal limit; domination $|y|^{-(6-14(a'-\alpha))}$ |
| 164 | Thm 5(d) boundary determination | PWMF | $h_{\min}=\min(H,\widetilde H)$ is wrong (anchoring constant $C$); use $\min(H,\widetilde H-C)$ |
| 164 | Thm 5 "in particular" (div / Jacobian) | SPLIT | div-exclusion proved; Jacobian clause ill-posed / sketched |
| 164 | §7 (O1)+(O2), (7.2), (7.3) | PASS | "minimal" unproved; (O2) is in fact closed by 162 Thm 10 (§7.4) |
| 164 | "five theorems all proved" (l.13, l.577) | GAP-FOUND | 2(c), 3(b) heuristic; all conditional on self-similarity |
| 165 | §1.1–§1.2, §1.4 | PWMF | L27 reversed; L43 sign; continuity via measurability; $T_x$ unbounded |
| 165 | §1.3 curvature eigenfunction $G_{ij}$ at $z$ | SPLIT | eigen-relation correct; "affine-invariant" false (tilt-covariant); dual $\mu_{\rm curv}$ unproved |
| 165 | Prop 1.1 | PWMF | spin-$k$: $A_\Phi$ constant, not $\cos k\theta$ |
| 165 | Regimes 1–2 (Subcases 2a/2b) | SPLIT | Hoeffding product-cell lemma missing; "GFF potential" heuristic |
| 165 | **Cor 1.2** | **PWMF** | $b^{-2}$ not $b^2$; per-test bound; leaves zero-innovation survivors, killed by 162 Thm 10 (§7.4) |
| 165 | Regime 3 | PASS | "no static bound can reach" overstated |
| 165 | §2.1 "$\Delta_3=3/2$ first" | SPLIT | $3/2$ is an eigenvalue; "first" unproved; item 3 is not evidence |
| 165 | Thm 2.1 (1D Palm cancellation) | PWMF | integrals verified to 60 digits; add $L^1$ convergence; label the shock input |
| 165 | 2+1D shock-wall extension (L218) | GAP-FOUND | $\int_1^Wu^{-z}du=O(1)$, so a $W^{-1}$ term survives |
| 165 | §2.3 amplitude mode | SPLIT | "iff" holds only as "if" |
| 165 | C0 | PWMF | $L^2(\mu)$ only; $\Phi(\delta_0)=-\infty$, outside $\mathcal X_{s,m}$ |
| 165 | C1a/C1b (passive scalar, $43/36$, $6/5$) | GAP-FOUND | passive $\psi$-modes are never projections of $h$-tests; Lemma 7.5 fails for the pair; noise exponent off by 2 |
| 165 | C2 ($L^q$ shear barrier) | SPLIT | also breaks (A1); leak exponent $p\gamma_q$ undetermined |
| 165 | C3; C6; C7 | PWMF | unverified self-similarity / 1D dependence |
| 165 | C4 | GAP-FOUND | $\Delta\in(0,\gamma)$, not $(0,\beta]$ |
| 165 | C5 (2D EW/GFF charge) | GAP-FOUND | $\nabla\phi$ at $\alpha=0$ is the tilt mode $U$; $A\not\equiv0$ |
| 165 | C8 | PASS | diagnostic |
| 165 | §4 table / §5 leads | GAP-FOUND / SPLIT | rows C1, C2, C4, C5 |
| 167 | Prop 2.1 | PWMF | constant dependencies |
| 167 | Thm 2.2 (parabolic virial) | PASS | = 166 Prop 5.1 (16), (19) |
| 167 | Thm 2.3 (conditional virial) | PWMF | $0<p<1$ unsupported |
| 167 | Thm 2.4 (cohomology $\Psi$) | PASS | $\Psi=j$, $\Lambda=r+1$ of 166 Thm 9.1 |
| 167 | Thm 2.5 ($2/(1+\kappa)$ ratio) | SPLIT | mathematics correct; "beats $B_\nu$", "$\mathbb ES>0$" (general) unsupported |
| 167 | Remark 2.6 / Gap A | GAP-FOUND | $\Delta_{\rm stat}(B_{\alpha_E}\mid E)\ne0$ never shown |
| 167 | **Thm 3.1 (vector-field Ward)** | **GAP-FOUND** | $F_\phi\equiv-\infty$ for $\epsilon\ne0$ when $\alpha(m+1)>p$; restrict to bounded $D\phi$ |
| 167 | Thm 3.2, Cor 3.3 ($\mathbb E\Phi(M)$) | PWMF | Step 3 not uniform in $R$; $B_\nu$ has no rays |
| 167 | **Thm 4.1 ($C^2$ variogram)** | **PWMF** | could not be broken; sign of $V''$ needs self-similarity; measurable version |
| 167 | Thm 4.2 (n-point) | PWMF | beats only Gaussian comparisons |
| 167 | Prop 4.3 | SPLIT | (4.17) evaluated at $\tau=\log t$; sign-change claim false |
| 167 | Prop 4.4 | PASS | special case of 166 (1)–(2) |
| 167 | Props 5.1–5.2 (signed area) | PWMF | half-turn not reflection; $L^{1/c'}$ cutoff |
| 167 | §3.3, §5.3–5.4 | GAP-FOUND (as claims) | heuristic; directed landscape has $\rho=1/3$ |
| 168 | "defeats (50)/(6.2)" | GAP-FOUND (wording) | (50) and (6.2) are theorems; reword as "no proof from the retained axioms" |
| 168 | Lemma 2.1 (log-concavity) | PWMF | $f_0$ not strictly log-concave; l.80 substitution |
| 168 | Toeplitz separation, $\chi^*$ table | PASS | recomputed; gap $0.031$ |
| 168 | Diam-Min-NoFP | PWMF | uniform (set) indices; Cantor minimal set |
| 168 | §2.2 conjugacy | SPLIT | not injective; gap numerical |
| 168 | Suite 1 "live prefix" (l.129, l.306) | GAP-FOUND | freq$_3=0.332$ impossible ($\le0.049$); $0.21424>0.2078$ |
| 168 | Diam-Drift | PWMF | $2^j$ is not super-exponential; use $2^{j^2}$ |
| 168 | Pareto-Drift | GAP-FOUND | (3.4) unproved, (3.5) conditional; lower-tail index $\alpha-1$ |
| 168 | Prop 3.1 (Diam-Homog-Pareto) | SPLIT | $\kappa=3/\alpha$ numerical only |
| 168 | Riesz-Drift Prop 4.1 "exact (A2)" | GAP-FOUND | (4.4) bounds only a line integral |
| 168 | §4.2 Cameron–Martin | SPLIT | different model; unproved wandering bound |
| 168 | 1D-Emb | PWMF | $\rho=1/3$; not "100% unconditional" |
| 168 | Thm 5.1 | GAP-FOUND | heuristic |
| 168 | Thm 5.2 | SPLIT | ($\Leftarrow$) needs a closure lemma; "=" should be "$\ge$" |
| 168 | §6 matrix; ledger | GAP-FOUND; SPLIT | mixtures give the max index; Suite 3 has a 25% finite-$h$ error |

**Bottom line.**
* The two Astra reports (162, 166) survive line-by-line hostile re-derivation. Only five minor fixes are needed for 162 and two for 166.
* The four Neon reports contain correct cores but systematic overclaiming.
  * **164:** Theorems 1, 4, 5 are sound after local fixes; 2(c) and 3(b) are heuristics.
  * **165:** Cor 1.2 and Thm 2.1 are sound; C1, C4, C5 and the 2+1D extension fail.
  * **167:** Thm 4.1 is sound; Thm 3.1 is false as stated.
  * **168:** the numerics are mostly right, but the "defeat" framing, Pareto/Riesz exactness and the Suite 1 ledger fail.
* **Main finding (§7.4).** Track 162 Theorem 10 is exactly the statement missing from 164 (O2) and 165 Subcase 2a. Combined, the three tracks reduce the $d=1$ milestone to **one** open static inequality.

---

## 1. Track 162 (`Astra #1`, Wall A, slow spectrum of $K_b$)

**Global standing.** Every statement is relative to Track 159 §1, *including exact self-similarity* (line 3). This is used essentially, for example in the invariance of $\mu$ under $S_c$ (Theorem 1, Theorem 4) and in the rescaling of the static averages (Theorem 11). Nothing in Track 162 applies to the non-self-similar global problem of Tracks 166–168. This is disclosed, but it should be repeated in the abstract of Theorems 10–11.

### 1.1 §1, Theorem 1 ($PM_t=P$) and the generator $D$ — **PASS**

* (1): I verified $K_BM_t=M_{u+tB^{-z}}S_B=M_{tB^{-z}}K_B$ with $u=1-B^{-z}$, using $S_BM_t=M_{tB^{-z}}S_B$ (time scales by $B^z$), and $K_BR_x=R_{x/B}K_B$.
* Probe estimate (line 47): $\nu(M_vH)-\nu(H)$ is a shift of $\rho$ by $v$, so the bound $v\|\rho'\|_1\|G\|_\infty\|H\|_{L^1}$ is exact, using $L^1(\mu)$-contraction of $M_u$.
* With $H=K_BF$ and $v=tB^{-z}$ the probes of $K_B(M_t-I)F$ are $O(B^{-z})$. Since $z=29/18>\beta=22/18$, this is $o(B^{-d})$ at both cutoffs, and the Jordan argument closes. The extension "any $d<\min(s,z)$" is correct.
* (4): $PS_c=PK_c=K_cP$ uses (3) on $S_cF\in X$. $S_c$ is bounded on $X$ for fixed $c$. Inversion for $c<2$ goes through $PS_{1/c'}=L_{c'}^{-1}P$.
* Continuity of $c\mapsto L_c$ in $L^1(\mu)$ needs $S_c$ to be an $L^1(\mu)$-isometry, which is exactly self-similarity. It holds, so $L_c=\exp(-D\log c)$.
* The countable-additivity claim and the variation law $R^{\Re\Delta}$ (line 57) follow from $\ell S_{1/R}=R^{\Delta}\ell$ and the bijection between bounded tests on $B_1$ and on $B_R$.

### 1.2 §2, Theorem 2 (commuting dipoles $N_i$) and (5a) — **PASS**

* The second-difference argument gives $\Delta_x^2PR_xF$ with $L^n(\cdot)=O(B^{-2})+O(B^{-d-\epsilon})=o(B^{-d})$. **This uses $d<2$.** It holds at both cutoffs, since $\beta=11/9<2$.
* Sanity check: in a Gaussian Edwards–Wilkinson toy ($\alpha=0$, $\beta=2$), $\partial_jU_i\ne0$ sits exactly at $d=2$, and $N_iN_j=0$ would fail there. The restriction $d<2$ is therefore sharp, and the theorem is consistent with the toy.
* $N_iN_j=0$ follows from the group law $A(x+y)=A(x)A(y)$ with $A$ affine. $[D,N_i]=N_i$ follows from $S_cR_x=R_{x/c}S_c$. I re-derived the sign: $c^{-D}Nc^{D}=c^{-1}N$.
* Translation invariance of every left coefficient with $\Re\Delta\le1$: $\ell N_i$ has dimension $\Delta-1$, so it is forced to be $c\mu$. Then $c=\ell N_i1=0$, since $N_i1=0$. Correct.
* (5a) is correct for blocks with $\Re\delta\le d-1$. The remainder $B^{\delta-d-\epsilon}(1+n)^C=o(B^{-1})$ needs exactly $\delta\le d-1$.
* **Minor fix (F162-1).** "$(0,2/9]$" (lines 68, 80) is the benchmark value of $(0,\beta-1]=(0,1-2\alpha]$. State the general form, which is nonempty because $\kappa<1/3$.

### 1.3 §3, Theorem 3 (polynomial tilt evaluation with a cutoff at infinity) — **PASS**

* (6) is right. By the Galilean identity $|y-x|^2/(2u)+v\cdot x=|y-uv-x|^2/(2u)+v\cdot y-u|v|^2/2$, the tilt $A_v$ leaves a residual translation $(1-u)v=B^{-z}v$ before the zoom. The zoom then gives $B^{1-z}=B^{\alpha-1}=B^{-\gamma}$ for both the shift and the slope.
* (8): escape beyond $B_J$ from a linearly bounded input needs $U(\log J)^C\gtrsim J^2-NJ$. With $J=n^p$ and $pc'>1$ this is $O(B^{-A})$, even after multiplying by $\|T L^{-n}\Phi\|_\infty=O(B^d n^C)$.
* The evaluation norm of $g[J]$ is $O(N^mJ^{m\gamma-s})$, which is polynomial, because $m\gamma>s$.
* (9): the remainder needs $(q+1)\gamma>d$, which holds: $2\gamma=22/18>1$ and $3\gamma>2\gamma$.
* The group law $A_wA_v=A_{v+w}$ checks. The conjugation $C(v)=L_cC(c^{-\gamma}v)L_c^{-1}$ gives $[D,H_i]=-\gamma H_i$, and I re-derived the sign.

### 1.4 §4, Theorem 4 (local densities in every $L^p$), Corollary 5, (12a) — **PASS**

* The two-space argument (11) gives $\|PF\|\lesssim p_0^{1-d/A}$. The level-set bound $\mu(|Z|>t)\le(C/t)^{1/\delta}$ then gives every $L^p$.
* Corollary 5. Additivity of $v=u-\tfrac12(x\cdot N)u$ uses the symmetry $(x\cdot N)u(y)=(y\cdot N)u(x)$ and $N_iN_j=0$; I verified this line by line.
* Dimensions: $\gamma$ for $U$, $z=2-\alpha$ for the quadratic part (excluded since $z>\beta$), and $z-\alpha=2\gamma=\beta$ for $C$. All verified.
* (12a): with $c=(t+u)^\xi$ and $B=u^{-\xi}$, $S_{1/c}K_{cB}=M_{c^z-B^{-z}}S_B=M_tS_B$, and $\kappa+\xi\beta=\kappa+2\xi-2\kappa=1$. Both formulas are correct.

### 1.5 §5, Theorem 6 (signed virial identity with the dimension term) — **PASS-WITH-MINOR-FIXES**

*Algebra.*
* $f(l,a)=e^{l\Delta}f(0,ae^{\alpha l})$ follows from $\ell S_{e^{-l}}=e^{l\Delta}\ell$ together with duration-independence of the signed pairing. The latter comes from (3), extended to min-functionals in §4.
* Hence $\partial_lf=\Delta f+\alpha a\,\partial_af$, and (13) has the right signs: at $\Delta=0$ it reduces to `response.tex` Corollary 2.
* On the column: $f=\ell b_t=B_\ell$, $[H(Y)]_\ell=B_\ell-A_\ell$, and the velocity term is $-M_\ell'$. Therefore $M_\ell'=\alpha A_\ell-(\alpha+\Delta)B_\ell$ (14).
* Scaling: $M_\ell\propto t^{\xi(2+\Delta)}$ and $A_\ell\propto t^{\xi(\alpha+\Delta)}$. These are consistent with (14) because $2\xi-1=\kappa=\xi\alpha$. $B_\ell\propto t$ at $\Delta=\beta$ is consistent because $\xi(\alpha+\beta)=\xi z=1$.

*Does the short-slab shear commute with the signed slow measure without losing uniformity?* Yes, and the mechanism is sound. There are three steps.
1. For $G\ge0$ measurable at time $-1$, $G$ is exterior to $[-h,0]$. The conditional-law invariance of each group's triangular shear therefore survives the weight, and both trial inequalities survive multiplication by $G$. Failure events are paid by Hölder at cost $\|G\|_2$, so the Cauchy bound becomes $C\|G\|_2h^{\kappa-\xi\delta}$. Line 216's condition $\kappa-\xi\delta>0$ is equivalent to `response.tex`'s $q(h)h^{-\delta(1+\rho)/2}\to0$ at $\sigma=\rho=\kappa$.
2. For signed $G=Z_J$ with $\|Z_J\|_2\asymp J^{\Re\Delta}$, couple $h=J^{-p}$. The dyadic differences of the derivatives are $O(J^{\Re\Delta-p\eta})+O_A(J^{p-A})$, which is summable once $p\eta>\Re\Delta$.
3. Taking $J_0\asymp h^{-1/p}$ gives (13) with $\eta'=\eta-\Re\Delta/p>0$. Uniformity in the size of finite price lists is inherited.

**Minor fix (F162-2).** `response.tex` (line 106 there) uses "the unanchored output … whose expected value at zero is zero". In the signed experiment the reanchoring constant has mean $\ell(b_h)=h\,\ell(C)$. This is **nonzero** when $\Delta=\beta$ and $\ell(C)\ne0$. It is harmless, because the constant is common to $l$ and $l+d$ and cancels pathwise in $f(l+d)-f(l)$. The proof should say so explicitly instead of inheriting the zero-mean sentence.

### 1.6 §6, Theorem 7 (one-sample line × time criterion) — **PASS**

* The pair-volume count $\min(1,R/W)\min(1,(R/W)^z)$ gives the cap $(1+z)/2=47/36$. Then $47/36-44/36=1/12$. The spatial dimension needed is $m_0>2d-z$: $7/18$ at $d=1$ and $15/18=5/6$ at $\beta$. All verified.
* Orthogonality of the overlapping-time, disjoint-tube martingale differences is correctly argued. Condition at the later start; the remaining tube-1 data and the tube-2 data are independent of each other and of the conditioning field.
* Lower bound: $M_uS_W=S_{1/c}K_{Wc}$ with $c^z=u+W^{-z}$ checks. $\mathcal B_W\to$ inclusion on the finite-dimensional $E$, and injectivity comes from Track 159 (33).
* (18): $P(b^\Delta S_bF-F)=0$, and the geometric sum converges with rate $r^{\min(s_0,47/36)-\Re\Delta-\epsilon}$. Invariance under $C^2$ additions has error $r^{z-\Re\Delta}\to0$.

### 1.7 §7, Theorem 8 (deterministic two-branch test) and §8, Proposition 9 — **PASS**

* (21): $\partial_cF_{r,c}=r^{-\alpha}\sum_if_{i,c}(I_c(y_i)-I_c(y))$, using $\sum f_i=0$. Integration by parts in $c$ gives the prefactor $r^{\alpha-1}=r^{-\gamma}$.
* Exponents: $d-\gamma=7/18$ and $11/18$; $+1$ gives $25/18$ and $29/18=z$. All verified.
* The deletion argument is sound. The normalized limit $v$ depends only on $F$ and the subsequence, not on $(\psi,\rho,p)$, so one diagonal subsequence serves the countable data.
* Every finite list with at least two points has a nonzero vertex of its hull, and a vertex is strictly separated from the hull of the rest.
* $K_{2^\xi}=M_{1/2}S_{2^\xi}$ because $2^{-\xi z}=1/2$. The contradiction with Track 159 (33) is valid.
* **Minor fix (F162-3).** The hyperplane-separation hypothesis on $z_+$ is used only to guarantee that a deletable site exists. Say so, so that readers do not look for a geometric use of it.
* Proposition 9 (23). Shear plus affine invariance makes $\mathbb EF$ constant in the slope $v$, and the envelope derivative gives $\mathbb E\sum f_i\,e\cdot Z_i=0$. The layer-cake identity uses $\sum f_i=0$, and its integrand is supported in the range of the projected origins, so Fubini applies. Correct.
* (24): $L=\frac{d}{ds}f(\min(u,v+s))$, so $J_0=f(u)-f(v)$ by affine invariance at $s\to-\infty$.
* (25) and the table: little-oh exponents $d-k\alpha$ give $1,\,11/18,\,4/18$ and $22/18,\,15/18,\,8/18,\,1/18$. The truncation needs $(k_*+1)\alpha>d$: $21/18>1$ and $28/18>22/18$. All verified.

### 1.8 §9, Theorem 10 (zero-innovation kernel $=\mathrm{span}\{U_1,U_2\}+\sum_iN_iE$) — **PASS (the crown-jewel step survives)**

This step carries the whole reduction, so I re-derived each link.

1. **§9.1.** Covariance decay: $\Phi\in E$ has a representative in deep spaces $\mathcal X_{s',m'}$ with $s'$ arbitrarily large (proof of (11)). Confined replacements at separation $>2L$ are orthogonal, so the covariance decays superpolynomially and $q_t$ is well defined.
2. **(27).** If $q_t(\Phi)=0$, the cross-covariance per area with any finite-variance-per-area field $Y(x)=G(\tau_xH_0)Z(x)$ vanishes, by Cauchy–Schwarz on growing squares. Here $Z$ is a centered fresh-slab test, so $Y$ has zero covariance beyond the cylinder diameter. Absolute integrability in $x$ then gives the conditional identity for almost every $h$. Correct.
3. **(28).** $Z=\mathbf 1_{E_\delta}/\mathbb P(E_\delta)-1$ is a *bounded* centered fresh-slab test supported on $[0,\delta]\times\bigcup_jB(z_j,3r_j)$, legitimate for each fixed $\delta$. No unconditional error is ever divided by $\mathbb P(E_\delta)$, as line 417 rightly insists.
   * The thin-layer output converges to $h'$ ($h$ lowered at isolated points) because $r_j=a_jw(\delta)/q(\delta)\to0$.
   * The exterior constants have conditional moments because the exterior is independent of the cheap trips.
   * The majorant uniform in $\delta$ comes from confinement near $|x|=L$, where the conditioned and unconditioned confined laws coincide.
   * I find no gap.
4. **(29)–(30).** Lowering $h$ on $\eta\mathbb Z^2\cap B_n$ to $a_i-M_n$ is a *positive* lowering. Adding back $M_n$ (constants are invisible to $V_t$) and letting $n\to\infty$ yields the pure grid input. $V_t(a,x+\eta i)=V_t(\theta_ia,x)$ follows by stationarity of the medium.
   * **Minor fix (F162-4)** (line 439). The background $h$ has growth exponent $a$ (line 425) and the grid has exponent $a_*$. The lowering is positive for all large $n$ only if $M_n\ge C(1+n)^{\max(a,a_*)}$, or if one chooses $a\le a_*$. State one of these.
5. **(31).**
   * $\sum_j\partial_jf^\delta=0$ follows from constant invariance.
   * Differentiating (30) at site $0$: $(\theta_ie_0)_j=\mathbf 1_{j=-i}$ gives $\sum_i\partial_{-i}f^\delta(\theta_ia)=0$.
   * Differentiating again at $k$: $(\theta_ie_k)_j=\mathbf 1_{j=k-i}$ gives $\sum_i\partial_{-i,k-i}f^\delta(\theta_ia)=0$.
   * The i.i.d. smoothing commutes with (30) by a per-term change of variables. All three identities verified.
6. **Grid calculation.**
   * $g(0)=f^\delta(0)\ell(1)=0$.
   * $g'(0)=\sum_j\partial_jf^\delta(0)\,\ell(Ph(\eta j))=\sum_j\partial_jf^\delta(0)\sum_i(\eta j)_i\ell(U_i)=0$, by (12).
   * $g''=-\tfrac12\sum_{j,k}\ell[(h_j-h_k)^2\partial_{jk}f^\delta]$ uses $\sum_j\partial_{jk}=0$; the polarization is checked.
   * Translating each $l$-diagonal term by $-\eta j$ (legitimate because $\ell N_i=0$ makes $\ell$ fully translation invariant) turns it into $h_l^2\,\partial_{j,j+l}f^\delta(\theta_{-j}uh)$. This sums to zero *pointwise* by the third identity with $i=-j$, $k=l$.
   * Absolute convergence holds: $\partial_{j,j+l}f^\delta(\theta_{-j}\cdot)$ is the response of a cell at distance $\asymp|j|$ to two remote prices, which is superpolynomially small. The pairing costs $|j|^{d}$ (10). Lines 452–454 handle this correctly.
   * Hence $g(1)=0$, and the mesh-to-zero limit gives $\ell(M_t\Phi)=\ell(\Phi)=0$ by (3).
7. **Converse.**
   * $U_i(\tau_xH_t)=\partial_{x_i}\big(H(t,x)+b_1(\tau_xH_t)\big)$ by (12a) at time one. Its innovation is a distributional derivative of a field with integrable covariance, so $q_t(U_i)=0$.
   * Similarly, $q_t(N_iv)=0$ by (5a).
8. **"Strict positivity on the affine quotient."** $\{q_t=0\}$ is a subspace, since $q_t$ is positive semidefinite. At $d=1$, $N_i|_E=0$. $E_{\rm aff}\cap\mathrm{span}\,U=\{0\}$ because $J_1PF=0$ while $J_1U_i=e_i$. Correct.

**What Theorem 10 does and does not do.** It **kills every zero-innovation-density ("conservation-law" or "null-Lagrangian") slow mode in the affine quotient**, at any dimension through one, and through $\beta$ under Milestone 1. It says nothing about modes with $q_t>0$. Those are exactly the ones that survive into Theorem 11.

### 1.9 §10, Theorem 11 (static sublogarithmic criterion) — **PASS as a reduction; does not exclude any mode**

*Good case.*
* The dyadic differences on one time slice have pointwise norm $O(B^{-1-\epsilon})$ and absolute covariance $C_N(1+v)^{-N}$ at distance $vB$.
* Geometric interpolation gives $CB^{-2-\epsilon'}(1+v)^{-3}$, hence $\|A_R\Delta_B\|_2\le CR^{-1}B^{-\epsilon'/2}$. This is summable over *all* dyadic $B$, including $B\gg R$, since the bound uses $\|\varphi_R\|_\infty\asymp R^{-2}$. So $R^2\mathbb E|A_RF|^2=O(1)$.

*Bad case.*
* The $L_c$-invariance of $\mathrm{span}\,P_1F_j$ for $c\ge1$ is valid (tests on $B_1$ are mapped to tests on $B_{1/c}\subset B_1$), so there is a pure eigenvector $\Phi=P_1F$.
* The $n$-th orthogonal difference is the innovation of $K_BF$ over duration $(t_{n+1}-t_n)/B^z=b^z-1$ at radius $R/B$. I verified this.
* Main term: $B^{-\Re\Delta}\cdot(B/R)\sqrt{q_t\int\varphi^2}\ge c/R$ for $\Re\Delta\le1$. Error: $O(B^{-1-\epsilon})=o(1/R)$ once $B\ge R^{a_1}$ with $a_1>1/(1+\epsilon)$.
* $\asymp\log R$ orthogonal scales give (32).
* The identity (35), $M_t\Phi=b^{-\Delta}S_{1/b}\Phi$, uses $K_b=S_bM_{b^z-1}$, which I re-derived, consistently with (1).

*Answer to the brief's question.* **Theorem 11 does not rule out a single critical mode.** It is an exact dichotomy:
* Milestone 1 holds if and only if the area-normalized static variance of the affine-invariant tests is $o(\log R)$ along one sequence.
* A critical mode at $\Re\Delta=1$ must produce $R^2\mathbb E|A_R\Phi|^2\sim q_t\|\varphi\|_2^2\log R/\log b$. This is exactly the $|x|^{-2}$ static covariance tail of a dimension-one field in the plane.
* Null-Lagrangian modes ($q_t=0$) cannot be the obstruction, by Theorem 10. Modes with $q_t>0$ remain possible, and (33) remains **open**. Track 162 §13 says this honestly.

**Minor fix (F162-5).** The report's own labels (29), (31)–(34) collide with Track 159's heavily cited (29), (31)–(34). Line 521 ("by (33)") is ambiguous: it means Track 159 (33). Prefix every external label.

### 1.10 §11, Corollary 12 and §§12–13 — **PASS**

* (37) $\mathcal E(W)=W^2\sum2^{-j}q_t(K_WF_j)$ follows by changing units; the lags were verified.
* $\sqrt{q_t}$ is an $X$-bounded seminorm for $s>1$; per-atom variance per area is $O(R^2)$.
* The extra price at $\beta$ is $W^{2\beta-2}=W^{4/9}$. Verified.
* §12: equalizing $W^{-uc}=W^{u-1}$ gives $u=1/(1+c)$ and exponent $c/(1+c)$. The telescoped weight (39) gives $\min(c,1)$. The endpoint needs $c>1/2$. All correct relative to the Track 138 inputs.
* §13 is an accurate status statement.

---

## 2. Track 166 (`Astra #2`, global problem, cross-law drift and two-copy resampling)

**Global standing.** No self-similarity is assumed. The inputs are *Pulses* A–B, *Rays* A–C, *Midpoints* §§2 and 4, *Pairs* §§3–4, *Palm* §2 and C, and `response.tex` §§1–6. I checked the one lemma on which the sharp results hinge: the **relative** discount lemma (13). It *is* in *Midpoints* §4, Lemma "discount", in exactly the relative form
$$\mathbb P\{t-b\le V\le t,\ V\ \text{regular}\}\le Cm^Cb\,\mathbb P\{V<t-b\}\qquad(0<b<cm^{-C}).$$
It holds conditionally on the time exterior and on actions outside a larger ball. The finite-range locality used in §7 holds for the *Braids* model, a bounded local rule on a Poisson process, and for the smoothed-white-noise variant with a compact kernel.

### 2.1 §2, Theorem 2.1, (3)–(4), Corollary 2.2 — **PASS**

* $a_t(D,E)=q_D(t)B_E(L\mid\Phi_tD)$ follows by the substitution $x=w_D(t)z$. Dividing by the diagonal root $B_D(L\mid F)=1/q_D(t)$ gives (2).
* The change of reference costs $O(1)$, because $I_E(L\mid F)=\log b(E,F)-\log b(E_L,F)+\log q_E(u)$ and $b\asymp1$.
* (3): $q_D(t)/q_E(u)=u/t$, because $uq_E(u)=tq_D(t)$.
* (4): $t/u\in[(a/C)^{1/(1+\rho)},(a/c)^{1/(1+\sigma)}]$. Verified.
* (5): for $(E,D)=(D^+,D^-)$, $u=t^{(1+\kappa_-)/(1+\kappa_+)}$. The reciprocal root grows like $t^{(\kappa_+-\kappa_-)/(1+\kappa_+)}$, and $\sup a_t$ like $t^{(\kappa_+-\kappa_-)/(1+\kappa_-)}$.
* Conversion factor to `response.tex` (finite): $\alpha_+-\alpha_-=\frac{2}{1+\kappa_-}\cdot\frac{\kappa_+-\kappa_-}{1+\kappa_+}$. Verified.

### 2.2 §3, Theorem 3.1, (7)–(9) — **PASS**

* All four identities in (6) re-derived; the third uses the fact that the root of $f_t(l,\cdot)$ is $q_D(t)B_D(L_t+l\mid\Phi_tD)$, which equals $1$ at $l=0$.
* (7) is the first-order Taylor expansion with `response.tex` Corollary 2: $\partial_bf=-A$ and $\partial_lf=-M'$.
* (8)–(9) are correct, *with $\kappa_\pm$ understood as uniform (set) indices*. See F166-2.

### 2.3 §4, Theorem 4.1 and the separation estimate (12) — **PASS**

* $V\le V_0+S(X)$ by testing the parabolic winner. $\mathbb ES_{D,t}(X)=m_D(t)$ by shear stationarity of $S$ in its start and independence of $X$.
* (14) re-derived: $w_E/w_D=\sqrt a$.
* (15): $d/q_{E'}(1/a)\le a^{-1+\rho}$ and $\sqrt a\,w_{E'}(1/a)\le a^{-\sigma/2}$.
* (12):
  * The coin-thinning makes retained squares conditionally independent.
  * $\{V_i<T_i-d\}$ are disjoint over $i$, so the relative lemma sums to $Cm^Cd/q(u)$ *with no count of candidate squares*. This is the decisive improvement over the absolute interval bound of `response.tex` §2.
  * The two-close-retained-values reduction is correct.

### 2.4 §5, Proposition 5.1, (17)–(22) — **PASS**

* (16): with $s=bte^{2l}$, $J'=N/s^2$, $\partial_lF=-2bN/s$, $\partial_bF=-J-N/s$. Monotonicity of $N$ follows from convexity of $J$ in $1/s$. All verified.
* (17): $A(t)=-\mathbb EH(Z_t)\le J(s)+M(t)/s$, using $Z_t$ as the parabolic competitor. (18) has equality at $s=t$.
* The power-law corollary $(1+k)C^{1/(1+k)}(M/k)^{k/(1+k)}$ checks.
* (19) follows from `response.tex` Theorem 1 with a deterministic quadratic price.
* (20) follows from $d\log N\ge0$. (21): $F_{ll}=-4b\dot K$, $F_{lb}=-2(K+\dot K)$, $F_{bb}=-(K+\dot K)/b$, with $K+\dot K=N'\ge0$. Verified.
* (22) via dyadic use of (12): $\sum_iw(2^{-i})/q(2^{-i-1})\lesssim\sum2^{-i(1-\rho)/2}$.
* The counterexample to joint concavity (two-site test $-b\,\mathbb E|H(e^le)|/2$) is valid.

### 2.5 §6, Theorem 6.1 (two-copy test, exact gap exponent up to logs) — **PASS**

*Upper bound (§6.2).* Both winners lie in the same near-minimum set of width $\ell^C/a$. Dyadic summation of (12) down to $u\asymp a^{-2}$ gives $\mathbb E\min(1,|y_1-y_2|)\le C\ell^C/a$.

*Lower bound (§6.3), the key mechanism.*
* $x(p)-pe$ has the law of $x(0)$. $e\cdot x(p)$ is nondecreasing, by adding the two optimality inequalities to get $(p-p')(e\cdot x(p)-e\cdot x(p'))\ge0$.
* Integrating $e\cdot(x(p+\lambda)-x(p))$ over $[0,K]$ telescopes to $\ge\lambda K/2$ on an event of probability at least $1/2$. With stationarity in $p$ this gives (27) with $c_0=1/4$.
* With $\lambda=\epsilon/a$, (28) yields two near-tied $W$-minimizers at distance $b$ with $W(x_1)-W(x_0)\le z_*/(8a)$.
* (25) excludes a third separated candidate at cost $\ell^Ca^{-2(1-\rho)}=o(1/a)$. This is exactly where $2(1-\rho)>1$ is used.
* (26) makes the two independent outgoing corrections favor opposite ends with probability at least $p_*^2$. I re-checked the selection inequality: on the disfavored ball the objective exceeds the favored-center value by at least $(7/8)z_*/a$, since $W\ge W(x_0)$ globally.
* Bounded ratios use separated wells. For $a\le A$ the separation $\sqrt A/\sqrt a\ge1$ in incoming units gives payoff one, which also covers $a\to0$.
* (24) follows because $\sup_{D,E}q_E(2^n)/q_D(2^n)=2^{n(\kappa_+-\kappa_-)+o(n)}$.

### 2.6 §11, Theorem 11.1 (binary event, no logarithmic loss) — **PASS (crown jewel survives in both directions)**

*(41), the critical new estimate.* The good-event part of (12) at $N=1/r$, $u=r^2$ gives $d\,r^{-2\rho}$ up to logarithms, hence $C_\gamma dr^{-\gamma}$ for $\gamma>2\rho$; the threshold $\ell^Cw(r^2)\le\ell^Cr^{1+\sigma}=o(r)$. The exceptional event $B$ is charged *proportionally to $d$* by a tilt-monotonicity telescoping, which I re-derived:
* $x_i(p+he_i)\ge z_i-d/h$ and $x_i(p-he_i)\le z_i+d/h$ for every $z\in C_d(p)$.
* With $h=8d/r$, a projected range of at least $r/\sqrt2$ forces $x_i(p+he_i)-x_i(p-he_i)\ge cr$.
* The $p$-integral over the unit square telescopes to boundary strips of width $2h$.
* Hence the cost is $Cdr^{-2}\mathbb E[U\mathbf 1_B]\le C_Pdr^{P/2-2}$.

This is correct, and it is what removes the additive $N^{-P}$ term that caused the logarithm. Integrating (41) in $r$ gives (42), using $\gamma<1$.

*Upper bound in (40).* Conditional binning of $U_*$, whose tail is stretched exponential uniformly given $H$, against $\mathbb E\min(1,\mathrm{diam}\,C_{k/a})\le Ck/a$ gives $C'/a$. Markov then gives $\mathbb P\{|Y_1-Y_2|\ge\epsilon_0w_E\}\le\mathcal B/\epsilon_0$.

*Lower bound in (40).*
* By (42) the part of (27) with $b\le r_0$ is at most $C\lambda r_0$, so $\mathbb P\{r_0<b\le2R\}\ge c_0\lambda/(4R)$.
* On that event the two copies split with probability at least $p_*^2/2$, so $|y_1-y_2|\ge b-2r_*\ge r_0/2$.
* **$\epsilon_0=r_0/2$ depends only on $c_0$, $R$ and the constant of (42).** All of these come from uniform moment and quotient bounds, so $\epsilon_0$ is uniform over all $D,E\in\mathcal R$ without self-similarity, as claimed.
* The $q_D$ versus $q_E$ bookkeeping is correct: $q_D/(q_D+q_E)=1/(1+a)$.

### 2.7 §7, the microscopic realization (29) — **PASS-WITH-MINOR-FIXES**

* **(F166-1).** "This is possible in the given model" (line 400) should name the property used: finite-range dependence of the local rule (*Braids*, bounded local rule on a Poisson process; compact convolution kernel in the Gaussian variant).
* $L_m$ uses a source at time $m^2\gg m$. *Palm* §2's late-observation proposition is the right input.
* The identification of the double lower limit with $\inf_{D,E}$ needs only that every pair of subsequential limits is attainable with independent sequences, which is correct.

### 2.8 §8, the hierarchical min-plus model — **PASS**

* (30) re-derived. The per-coordinate minimum $\min_{x_j}\{ce_j\mathbf 1_{x_j=V^e}+d_j\mathbf 1_{x_j=U}\}=0$ (two excluded labels in $\mathbb Z/3$) gives $g=p\sum\pi_j(d_j-ce_j)$.
* The axial cost per refreshed coordinate is $d_j(\mathrm{Bern}(p)+\mathrm{Bern}(p))$. At $p=1/3$ the variance bracket is $(8/9)\pi-(4/9)\pi^2=(4/9)(1-e^{-2z})$, matching line 471.
* $q\asymp d_n$ needs $k_2<1/2$, and $k_2<1/4$ is assumed.
* The no-continuous-self-similar-member argument (Laplace transform of a discrete measure versus $x^{-2k}$ density) is correct.
* **(F166-2), definitional.** With $\log_2(d_{j+1}/d_j)=\tfrac12(k_1+k_2)+\tfrac12(k_2-k_1)\sin\sqrt{1+j}$, the model's own $\log q(2^n)/n\to(k_1+k_2)/2$, because $\sum_{j\le n}\sin\sqrt{1+j}=O(\sqrt n)$. The gap $k_1<k_2$ exists only for the **uniform (set) indices** realized by the blow-up limits $D^\pm$. This is the notion used in *Pulses*, `response.tex` Theorem 3 and Track 159 (50), so the example is legitimate. The sentence "the growth indices are $k_1,k_2$" (line 465) should say "uniform indices".
* The "precise exclusions" paragraph (line 475) is accurate: no Euclidean action, no separated-set independence, no tails. The model is not in $\mathcal R$.

### 2.9 §§9–10: Theorem 9.1, Proposition 9.2, Theorem 10.1, (39) — **PASS**

* (31): $j(\Psi_sD)=N_D(t)/(tJ_D(t))=d\log J_D/d\log t$ and $r(\Psi_sD)=d\log M_D/d\log t-1$, using `response.tex`'s diagonal $R(D,D)=M'(1)/A(1)$.
* The targets $5/4$ and $6/5$ (line 513) are correct.
* (34): $\frac{d}{dv}C_D=j-\tfrac{1+j}{2}R$, and boundedness holds because $e^{x_D(v)}\asymp w_D(e^v)$.
* Proposition 9.2: the running-maximum argument works. The translated $F$ equals $F(s_n+v)-F(s_n)\le\theta v$ on $[-s_n,0]$, and the left derivative at $0$ is at least $\theta$.
* Theorem 10.1.
  * $V_{I'}(D)=0$ for the rescaled list $I'=(e^lx_i,p_i/b)$ gives $\partial_lf_I=\beta b\,\partial_bf_I$ for all $(l,b)$.
  * Hence $f_I(l,e^{-\beta l})$ is constant and (38) holds.
  * $J_D(t)=t^{\beta/(2-\beta)}J_D(1)$ follows by substituting $\lambda^{2-\beta}=t$.
  * The normalized profile is constant along the orbit, since $w^\beta/q=(t^k/q)^{1-\beta/2}$. Then Track 159 Theorem 9.3 and *Palm* C apply.
* (39), and the $\lambda$-test giving $q\asymp t^{\lambda/(2-\lambda)}$: verified.

### 2.10 §12, Proposition 12.1 (the $8/3$ bound) — **PASS**

* (45) is the temperature-$\varepsilon$ variance formula for $\partial_t\langle|z|^2\rangle$. (46) is the $p$-divergence of a $p$-independent vector; the factor $4=2+d_\perp$ uses two transverse dimensions.
* The polarization identity and the bound $\tfrac12(|z|^2+|z'|^2)|z-z'|^2\ge\tfrac14(|z|^2-|z'|^2)^2$ via $|z+z'|^2\le2(|z|^2+|z'|^2)$: verified.
* So bracket (46) $\ge\tfrac34\times$ bracket (45), and $tL_\varepsilon'\le\tfrac23\cdot4L_\varepsilon=\tfrac83L_\varepsilon$. (44) follows: $j(5/3-j)$.

### 2.11 §13, Theorem 13.1 (rare switches; $c(F)=\mathbb E|Z_1-Z_2-Z_3+Z_4|$) — **PASS**

* (48) uses translation invariance of $(H,S_1,S_2)$ under $y\mapsto y+hse$.
* The two-center reduction $I\approx z\phi_L(s_*)|\Delta_1-\Delta_2|$ and $T\approx z\phi_L(s_*)$ is correct, with $\mathbb ET=h$.
* Error budget: the probability $Cd\tau^{-\gamma}=O(h^{1-\delta-\delta\gamma/2})$ times $P_0r$ is $o(h)$ iff $\delta(1+\gamma/2)<(1+\sigma)/2$. Times $\omega/L$ it is $o(h)$ iff $\delta\gamma/2<\sigma\zeta/2$. These are exactly the stated conditions. The $\phi_L'$ error is $O(d\tau^{-\gamma}/L^2)=o(h)$. Verified.
* The constant comes from the *outgoing* law, by tube decoupling at distance $\tau/\sqrt h\to\infty$.
* The non-uniform-integrability conclusion is correct and important. The displacement vanishes in probability while its second moment saturates at $c(\Phi_tD)$.

### 2.12 §§14–16: Theorems 14.1, 15.1, Lemma 16.1, Theorem 16.2 — **PASS**

* (51): $\mathbb E\,\mathrm{diam}(C_d)^p\le C_pd$ needs $p>\gamma$, which holds since $p\ge1>\gamma$. The lower moments come from jumps of size $\epsilon_0\sqrt a$ with probability $c/a$. (52) and the "signed prefactor" for $1\le p<2$ are consistent.
* (54): with $D_h=Z_h-(1-h)Y$, the exact identity
$$\frac{\mathbb E|Y|^2-\mathbb E|Z_h|^2}{2h}=(1-\tfrac h2)B_2+(1-h)(J_h^*-B_2)-\frac{\mathbb E|D_h|^2}{2h}$$
was re-derived. Together with $A_*=B_2/2+O(\log^C)$ this gives $2-h+O(b^{-1/2+\epsilon})$.
* The chord-frame Cauchy estimate (59) and the exact cancellation $(Y-Z_h)/h-(Y-Z_r)/r=-D_h/h+D_r/r$ are correct.
* $\theta<1$ versus $\theta=1$ (line 977) is a correct warning about the order of limits.
* Theorem 16.2.
  * Upper bound: on $c\in[A^{-\omega},A^\omega]$ with $\omega=1/(2(1+\rho))$, $b_*\gtrsim A^{1/2}$ when $a=A$, or $b_*\lesssim A^{-1/2}$ when $a=1/A$.
  * Lower bound: at $c_0/K$ and $Kc_0$ the endpoint values $Q^{\rm flat}=O(h^\eta)$ and $2-h$ differ by at least $1/2$, with weight $\ge c/A$ by (4).
  * (63) follows by the triangle inequality on $\log q$.

### 2.13 Verdict on Track 166

I found no gap. The two "crown" claims, Theorem 6.1/11.1 and the exact large-ratio identity 13.1, survive line-by-line re-derivation relative to inputs that I confirmed are present in the manuscripts. The report's own scope statements in §§8 and 17 are accurate.

The decisive open input is unchanged: a *subpower lower bound on rare resampling switches* for the extremal pair, equivalently (63). The concrete forms are (40) along $(D^-,D^+)$, (52) at one $p>2$, or (63) at two amplitudes.

**Only definitional fixes are needed:** F166-1 (finite range) and F166-2 (uniform indices).

---

## 3. Track 164 (`Neon`, 2D moving cut, Gaussian IR at $d=1$)

**Global standing.** Every "exact" or "unconditional" label in Track 164 silently assumes (i) an exactly self-similar limit, which Track 159 line 5 treats as open, and (ii) the continuum inputs. The abstract (l.13) and §8 (l.577) say "five rigorous theorems / all proved". That is false: 2(c) and 3(b) are heuristics. All exponents were recomputed with exact fractions at $\kappa=7/29$ and are correct. The multi-well algebra (4.5) was checked symbolically: the first difference $2L_1(-1+(4j+1)/K-y_1)$ and the margins $\pm4L_1/K$ are correct.

### 3.1 Theorem 1 (shear-gradient identity; injectivity of $\nabla(g_1*\cdot)$) — **PASS-WITH-MINOR-FIXES**

* (2.1)/(2.5) are correct. Shear in law gives $T(h_v)(y)=Th(y-tv)+v\cdot y-t|v|^2/2$, translation invariance removes the constant, and Danskin gives the gradient $Z_h$ at the unique minimizer. Differentiability follows from (2.5) directly, so the $C^\infty$ remark at l.105 is not needed.
* **Bug (l.125, l.129).** Injectivity of $T_\infty=\nabla(g_1*\cdot)$ is asserted on $\mathcal V_d$. But $K_b1=1$, so the constants lie in $\mathcal V_d$, and $T_\infty1=0$.
  **Fix:** work on $\mathcal V_d^0:=\mathrm{Ran}\,P_{\{|\lambda|\ge b^{-d},\lambda\ne1\}}$. Add the lemma that the $\lambda=1$ generalized eigenspace is $\mathbb C\cdot1$: temporal mixing plus Track 159 (33) give $K_bw=w\Rightarrow w\equiv\mu(w)$, and $\mu\circ(K_b-1)=0$ excludes Jordan blocks. Since $\mu P_\lambda=0$ for $\lambda\ne1$, $P(F-\mu F)\in\mathcal V_d^0$, and the argument then closes.
* **Citation (l.129).** The multiplier $ik\,e^{-|k|^2/2}$ vanishes at $k=0$, so injectivity needs *spatial* ergodicity of $\mu$. The cited "*Rays* cone decorrelation" gives *temporal* prediction decay (Track 159 §7.2). Spatial mixing follows from that decay plus localization and slab independence (the stabilization coupling of `response.tex` §6), but that derivation should be written out.

### 3.2 Theorem 2 (layer-cake/coarea; $W^\alpha$ deficit) — (a) **PASS**, (b) **PASS-WITH-MINOR-FIXES**, (c) **GAP-FOUND**

* (a) is correct with no regularity assumption. It uses only concavity in $\lambda$, Danskin, the pointwise layer-cake formula, and $\sum f_i=0$ before the $s$-integration.
* (3.4) is an intermediate-value identity on the connected set $\overline B_1$, not a coarea formula. It needs only continuity.
* **Sign/distance bugs (l.181, l.207).** With $z_{1,2}=\mp We_1$ the kinetic difference is $+2Wy_1/t$ and $|z_1-z_2|=2W$, not $W$. These are harmless because the IVT argument is symmetric.
* **Ball convention.** Use $\overline B_1$, or $e_1/2$, in the $p_{\rm shock}$ lower bound.
* **Summary row l.20** is not what the body proves. No inequality between $p_{\rm shock}$ and the two-source interface probability is proved. The body proves only $p_{\rm disj}\ge c_\epsilon W^{-\gamma-\epsilon}$ (l.207–212).
* **(c) is a heuristic.** It has five defects:
  1. It mixes an $L^1$ lower bound with an $L^2$ upper bound.
  2. $\mathbb E|\sum f_iZ|\gtrsim W\,p_{\rm shock}$ requires $|\Delta Z|\gtrsim W$ on shocks, which is not proved.
  3. The "equivalently" at l.189 has no proof of the $\Leftarrow$ direction.
  4. $|D_\lambda(E_s)|\le C_Fp_{\rm shock}$ ignores the non-stationarity of $h_\lambda$.
  5. The "proof" is the single word "Immediate" (l.214).

  The exponents it records are correct ($-z+2=7/18$ and $-z+1+\beta=11/18$). **Fix:** relabel it "Remark (heuristic): the triangle-inequality route loses $W^\alpha$ at $d=1$ and $W^\gamma$ at $d=\beta$".

### 3.3 Theorem 3 (no-go for depth flags and renewal pinning) — (a) **PASS-WITH-MINOR-FIXES**, (b) **GAP-FOUND**

* (a) is a genuine in-model $K$-well construction, and it is stronger than Track 159's binary (41). The count $\ge K/8$, the area bound $c_3KW$ and $\mathcal A_{\rm shock}\ge c_0KW^{-1}$ were checked.
* It is relative to exact self-similarity, needed for $p_K$ to be independent of $W$, and to a $K$-well extension of Track 159 (34)/(41a) at depths $L_2\sim K^4$. Both should be stated.
* **Missing hypothesis (l.252–259).** Item 2 needs $p_{\rm shock}(W_n)\le CW_n^{-1}$. Add it.
* (b) is a heuristic about one renewal scheme. The $O(q(r_j)^{-1})$ probability needs anti-concentration of the branch offset. The test $F=h(e_1)-h(0)$ is unbounded and outside the *Braids* recursion class. The claim that exchanging branches "flips the sign" is asserted, not proved. **Fix:** relabel it "heuristic obstruction".
* The droplet bias $O(W^{-3/2})$ (l.302–307) is unsupported.

### 3.4 Theorem 4 ((5.1)–(5.5), Static-CLT dichotomy) — **PASS-WITH-MINOR-FIXES**; (c) **PASS**

* (5.1) cannot be an identity on $\mathcal X_{s,m}$ (l.326): $U_x$ is unbounded there, since the envelope controls only $-h$ and $\tau_x$ re-anchors by $h(x)$. It holds in $L^2(\mu)$, which is all that (5.2)–(5.3) use. (5.2)–(5.3) were re-derived.
* $K_c$-invariance of $\mathcal A_0$ (l.368) is asserted, but $K_cF$ is only tilt-*covariant*. **Fix:** define $\mathcal A_0$ as the closed span of $K_c(G-\mu G)$.
* Continuity of $c\mapsto K_c$ "by sample continuity" is wrong for Borel atoms. **Fix:** use measurability of the character plus automatic continuity, as in the fix for Track 165 §1.1.
* (5.5) is proved only for semisimple top-modulus projections, not "every $V\in\mathcal V_d^{\rm aff}$" (l.350). $H+v\cdot\mathrm{id}$ is not a state, so $V(H+v\cdot\mathrm{id})$ is an $L^2$-limit definition.
* (c) is correct: $\sigma_t\le\sigma_0$, the Jordan lower bound $n^{m-1}b^{-nd}$ is uniform over eigenvalues of equal modulus, and $m=2$ is sharp against $(\log L)^2$. Throughout, "simple" should read "semisimple".

### 3.5 Theorem 5 (local conservation; null-Lagrangian invariance; boundary determination) — **PASS-WITH-MINOR-FIXES**; the "in particular" clause is **SPLIT**

I read §6 myself (l.405–525).

* **(a).** The bound $L_*\le C_0(F)$ is proved for $P_\lambda F$. For a joint eigenvector $V$ in its $K_c$-span, the constant is $C_V$, which is what l.453 actually proves. **Fix:** in (6.2) write $L_*\le C_V$.
* **(b) is correct, and it is the key fact for the reconciliation.** (6.5) states $\lim_RR^2\,\mathbb E[\mathrm{Var}(G_R(S_cT_{0,t}H)\mid H)]=0$. This is precisely **zero innovation density, $q_t(V)=0$ in the sense of Track 162 §9.1**, for a Gaussian window.
  * The rest of (b) correctly localizes this into (6.3): Bessel over mutually independent confined data $Z_j$ (*Braids* separated-action lemma), the tail $\|\delta_j(y)\|_2\le C(1+|y-x_j|)^{-6}$ from atom decomposition plus exterior replacement, a Lipschitz error of $O(R^{-3})$, and $N\asymp R^2$ sites.
* **(c) is correct in mechanism.**
  * $\psi\le0$ is realized by confined cheap crossings with savings $|\psi(z_i)|$, which is the same device as Track 162 (28). Raising is impossible, which is why only $\psi\le0$ is claimed.
  * **Fix 1:** the iterated limit $t\downarrow0$, then $\epsilon,\delta\downarrow0$, passes through the non-state "$H$ with point wells", where Track 159's continuity (l.655 there) is not available. Use a diagonal sequence $(t_n,\epsilon_n,\delta_n)$.
  * **Fix 2:** the pointwise-in-$H$ domination $(1+|y|)^{-6}$ is not uniform for fixed $H$. Sublinear growth gives $|y|^{-(6-14(a'-\alpha))}$, which is still integrable for $a'$ near $\alpha$.
* **(d), and the hotspot $h_{\min}=\min(H,\widetilde H)$.**
  * **Proof bug (l.501).** $\mathcal F_{\rm out}(B_{0.9R})$ fixes only *increments* outside $B_{0.9R}$, while both copies are anchored at $0\in B_{0.9R}$. Hence $\widetilde H=H+C$ outside, with $C\ne0$, not "$\widetilde H\equiv H$". Then $\psi_H=\min(0,C)$ at infinity is not compactly supported, and (6.4) does not apply. (Shifting by $C$ afterwards fails too, since the sign of $\psi$ is lost.)
  * **Exact fix:** with $x_0\notin B_{0.9R}$ and $C:=\widetilde H(x_0)-H(x_0)$, set $h_{\min}:=\min(H,\widetilde H-C)$, $\psi_H:=h_{\min}-H$ and $\psi_{\widetilde H}:=h_{\min}-(\widetilde H-C)$. Both are $\le0$, continuous and supported in $\overline B_{0.9R}$. $V(\tau_y(\widetilde H-C))=V(\tau_y\widetilde H)$ by constant invariance, and $\widetilde H$ lies in the full-measure set almost surely. (6.8) and the stated bound then follow.
  * The rate $R^{-10}$ is $R^{-2(s-1)}$ at $s=6$ and is an artifact of the chosen $s$. The interior bound follows from locality alone. Item (1), the vague limit plus Fatou, is correct.
* **"In particular" (l.440, l.525).** "$V\ne\mathrm{div}\,J$ with $J\in L^2(\mu)$" is proved and uses (a) only. The Jacobian clause is ill-posed for rough $H$ ($\nabla H$ does not exist), and the boundary-integral mixing argument is only sketched. **Fix:** restate it as a discrete-gradient remark or drop it.

**What §6 proves about $|\lambda|=b^{-1}$.** Under (O1) (6.1), every critical $V$ is semisimple, has $L_*\in(0,\infty)$, has **zero innovation density** (6.5) and hence (6.3)–(6.4) and boundary determination, and is not an $L^2$ divergence. Track 164 neither excludes nor exhibits such a mode; (O2) at l.545 is left open. The report's own warning is correct: a formal biharmonic field ($\Delta\Psi=$ white noise) satisfies (6.4) and (d). An exclusion must therefore use the *dynamics* (6.3), not (6.4) and (d) alone. **§7.4 shows that Track 162 Theorem 10 supplies exactly this.**

### 3.6 §7 — **PASS as stated**, with overclaims

* (O1)+(O2) $\Rightarrow$ (0.1), (7.2) $\Leftrightarrow$ (0.1), and (7.3) ($t/W=W^\gamma$) are correct.
* "Minimal" is unproved.
* "As Theorem 2(c) proves" (l.554) should read "as the heuristic 2(c) indicates".
* The covariance sketch at l.558 is not a proof.
* The cosine example ($\mathrm{Var}X=2$, $\mathrm{Cov}=e^{-2}(\cosh R-1)$) is correct.

---

## 4. Track 165 (`Neon`, adversarial $K_b$-spectrum hunter)

**Global standing.** All benchmark fractions are correct: $7/18$, $11/18$, $11/9$, $29/18$, $43/36$, $44/36$, $6/5$, $14/47$, $66/47$, $44/43$, $88/93$, $29/9$. The identity $z=1/\xi=2-\alpha=1+\gamma$ holds for every $\kappa$, so the "curvature dimension $2-\alpha$" *is* $z$.

The Palm integrals of Theorem 2.1 were checked to 60 digits:
* $\int_0^1=0.907041821059$, $\int_1^2=-0.172570628404$ and $\int_2^\infty=-0.734471192655$ sum to $4\cdot10^{-15}$.
* The tail constant is $-64(\sqrt2-1)/(15\pi)$.
* The shock excess $2+8/\pi$ is correct.

### 4.1 §1.1–§1.4 (continuous extension, gap, tilt duals, translation hierarchy) — **PASS-WITH-MINOR-FIXES**

* **L27.** The intertwining is reversed. It should be $M_tD_b=D_bM_{b^zt}$. The displayed $K_b$ formulas and $K_bK_c=K_{bc}$ are still right.
* **L33.** Continuity of $c\mapsto\widetilde K_c$ is asserted from boundedness, which is insufficient: a discontinuous additive phase gives a bounded discontinuous homomorphism.
  **Fix:** $c\mapsto(K_c\Phi)(h)$ is Borel by joint measurability of $(c,\omega)\mapsto S_cT_{1-c^{-z}}h$; evaluations separate the finite-dimensional $V_\lambda$; measurable homomorphisms $\mathbb R_+\to GL(V)$ are continuous. With this, the generator fixes $\Delta$, not merely $\Delta$ mod $2\pi i/\log b$.
* **L43.** Sign error. It should be $\Psi_t(S_\lambda h)=\lambda^{-\Delta}\Psi_{\lambda^{-z}t}(h)$. Rename the scale variable so that it does not clash with the eigenvalue $\lambda$.
* **§1.2(3).** Geometric multiplicity $\ge k+1$ needs linear independence of the $\mu_k$ on $\mathcal X_{s,m}$, which is not shown.
* **§1.4.** $T_x$ is unbounded on $\mathcal X_{s,m}$, as in Track 164 Theorem 4. **Fix:** define $T_x^*\ell:=\lambda^{-1}\ell\circ K_bT_x$. The conclusions $\Delta-1\in[a_1,2/9]$ then stand.

### 4.2 §1.3, the curvature eigenfunction $G_{ij}$ at $\Delta_{\rm curv}=z=29/18$ — **SPLIT**

* *Proved:* $K_cG_a=c^{-(k-\alpha)}G_a$, re-derived from $u_1(S_cg;x)=c^\alpha u_{c^{-z}}(g;x/c)$; $G_{ij}(\delta_0)=\delta_{ij}$, so $G\ne0$ by Track 159 (33).
* *Not proved / false:*
  1. "Genuine affine-invariant" is false. Shear gives $G_{ij}(h+a+v\cdot x)=G_{ij}(\tau_{-v}h)$: it is tilt-*covariant* with vanishing mean tilt derivatives, which is exactly Track 159 l.825's distinction.
  2. "The dual eigenfunctional is $\mu_{\rm curv}$" is unproved and probably false. Completing the square gives an endpoint dilation $y\mapsto y/(1+ct)$; only $T_x^*\mu_{\rm curv}=\mu_{\rm curv}+x\cdot\mu_e$ holds.
  3. $\mathcal X$-membership needs a (31)-type derivative-tail lemma.
* Since $z>\beta$, nothing here affects TI at $d\le\beta$.

### 4.3 Proposition 1.1, Regimes 1–3, Corollary 1.2 — **PASS-WITH-MINOR-FIXES** (Regimes 1–2 **SPLIT**)

* Part (2) needs decoupling at every scale $c$, which uses the §1.1 continuity fix. With $c=b^n$ only, $A_\Phi$ could be log-periodic.
* **L153.** For a complex spin-$k$ weight vector, $C_\Phi$ is rotation invariant, so $A_\Phi$ is constant. Real components carry harmonics $0$ and $2k$, not $\cos k\theta$.
* **Subcase 2a.** The inequality $S^{\rm innov}\ge cL_0^{-2}\mathbb E[\mathrm{Var}(Z_0\mid\mathcal G)]-O(L_0^{-s})$ is the right kind of bound. It needs a sparse-cell Hoeffding/ANOVA decomposition over *independent product cells*, and (A7) gives independence only at positive distance. "$\Phi=\nabla\cdot J$ with a non-mixing GFF potential" is a heuristic.
* **Corollary 1.2 proof.**
  * Use the per-test lower bound of Track 159's proof of (36b), since no uniform $\|C_{F_j}\|_1$ is given.
  * "Scales $S(0)$ by at most $b^2$" should read $b^{-2}$; only finiteness matters.
  * Decompose into $O(2)$ weight vectors first, so that Subcase 2b is excluded cleanly.
* **What Corollary 1.2 actually proves.** Given $C_F\in L^1$, the following are proved: no projections at $\Re\Delta<1$, no Jordan chains at $\Re\Delta=1$, and every surviving critical mode has $S_\Phi(0)\in(0,\infty)$ and **zero innovation structure factor**. It does **not** exclude semisimple critical modes. At $d=1$, $O(W^{-2})$ is compatible with a Subcase-2a mode. **§7.4 below shows that Track 162 Theorem 10 removes exactly that survivor.**
* **Regime 3.** The sentence "no static bound can reach" is overstated. It holds only for arguments that use no dynamics.

### 4.4 §2: KPZ spectrum, Theorem 2.1 (1D shock Palm cancellation), 2+1D extension, §2.3

* **"$\Delta_3=3/2$ is the first affine-invariant eigenvalue" (L17, L173) — SPLIT.**
  * Item 1 proves that $3/2$ *is* an eigenvalue. Items 2 and 4 are heuristic.
  * Item 3 is not evidence: its expansion $4+0\cdot\epsilon+O(\epsilon^2)$ has no $\epsilon^{1/2}$ term, and it drops $(\mathbb ED)^2=4\epsilon^4$.
  * There is no rigorous 1+1D TI at $d=1$ to cite.
* **Theorem 2.1 — PASS-WITH-MINOR-FIXES.**
  * The Palm inversion identity is true and the numerics check.
  * The sketch bounds only windows at $|v|\asymp L$. Add $\int_{|v|\le L}|g_L-g_\infty|\,dv\to0$ (meander versus Bessel, $O(L^{-1/2})$).
  * $b_T$ is the drift relative to BM, not relative to Bessel.
  * The identification of the KPZ two-well shock with $(W_+-R)/\sqrt2$ is an input and must be labeled as such.
  * Rename it (Proposition 2.2), since "Theorem 2.1" clashes with Track 159.
* **2+1D shock-wall extension (L218) — GAP-FOUND.** $\int_1^Wu^{-z}\,du=O(1)$, not $W^{-\gamma}$ (the $W^{-\gamma}$ comes only from $\int_W^\infty$). An $O(1)\cdot W^{-1}$ wall term, which is exactly the $\Delta=1$ term at issue, therefore survives. Moreover, the 1D argmin-of-independent-component representation has no known 2+1D analogue.
  **Fix:** "an $O(1)\,W^{-1}$ wall term survives unless the full core-plus-tail integral vanishes; open in 2+1D."
* **§2.3 amplitude mode — SPLIT.** The computation and $\partial_c\partial_tb_t=-\kappa A(1)W^{-\beta}$ (via $(1-\kappa)/\xi=\beta$) are correct. The "if and only if" at L222 holds only in the "if" direction.

### 4.5 §3 barrier models

* **C0 — PASS-WITH-MINOR-FIXES (an $L^2(\mu)$ statement only).** The convergence range $\alpha<\Re\sigma<2$ and the eigenvalue $c^{-(\sigma-\alpha)}$ are correct.
  * $\Phi_\sigma(\delta_0)=-\infty$, so $\Phi_\sigma\notin\mathcal X_{s,m}$, and there is no contradiction with Track 159 Theorem 7.1.
  * Useful byproduct: $\Phi_{1+\alpha}=\nabla\cdot J$ with a nonlocal log-correlated $J$ is an exact $L^2$ realization of a "GFF boundary mode". Because it lies outside $\mathcal X_{s,m}$, it lies outside Track 162's $E$, so it is not a counterexample to Track 162 Theorem 10.
* **C1a/C1b (passive scalar, $\Delta_{\rm curv}(\psi)=43/36$ and $6/5$) — GAP-FOUND.**
  * The arithmetic is right: $2-z/2=(1+2\kappa)/(1+\kappa)=43/36$.
  * But $\psi$ is passive. The $h$-observables form a closed $K_b$-invariant subspace on which $K_b$ *is* Track 159's operator, so $\psi$-modes are never projections of $h$-tests and are irrelevant to (TI).
  * The claimed retention of "(A2)–(A12) + Lemma 7.5" fails. Lemma 7.5 fails for the pair, because the coupled $\psi$-outputs differ by different constants on the two regions. (32) does not cover $\psi_0(\mathrm{argmin})$. In C1a $\psi\notin L^2$, and "$\mathcal X\times\mathcal X$" is not an observable space for the pair.
  * "Doubly affine-invariant" is false: adding $v\cdot x$ to $\psi$ adds $v\cdot\Delta_y\mathbb E[Z_1(y)\mid h]$.
  * **C1b noise exponent bug (l.284).** The spatial noise covariance must be $|x-y|^{-(z-2\alpha_\psi)}$, not $|x-y|^{-(2+z-2\alpha_\psi)}$. This is valid only for $\alpha_\psi<z/2=29/36$. The stated example $\alpha_\psi=4/5$ survives, but barely ($z-2\alpha_\psi=1/90$).
  * **Fix:** restate C1 as a relativization remark: "an exclusion must use that the tests are $h$-measurable".
* **C2 ($L^q$ shear barrier) — SPLIT.**
  * By the report's own L229, (A1) includes the quadratic kinetic cost, so C2 breaks (A1) as well as (A3).
  * $L(w)=|w|^q/q$ has a degenerate or infinite Hessian at $0$, so $v\mapsto\mu^v$ need not be $C^2$, and the leak exponent is $p\gamma_q$ with $p$ undetermined.
  * Existence, and $\kappa=7/29$ for the model, are not shown.
  * The valid point is only that (A3) is used for $\mu^v=\mathcal L(H^0+v\cdot x)$, which Track 159 l.578 already records.
* **C3 — PASS-WITH-MINOR-FIXES.** Self-similarity of C3b and $\kappa$ for the time-correlated model are unverified.
* **C4 — GAP-FOUND (numeric).** $\nu\in(\alpha,1)$ gives $\Delta=\nu-\alpha\in(0,\gamma)=(0,11/18)$, not $(0,\beta]$. **Fix:** take $\nu\in(\alpha,\alpha+\beta]=(7/18,29/18]$.
* **C5 (2D EW/GFF conserved charge) — GAP-FOUND.** At $\alpha=0$, $\gamma=1$, so $\nabla\phi$ is the *tilt mode* $U$. That mode is not excited by affine-invariant tests: it is in Track 162 Theorem 10's kernel and excluded from the affine quotient by $J_1PF=0$. Its covariance is $\propto\cos2\theta\,|x|^{-2}$, so $A\not\equiv0$ and it is not Subcase 2a.
  **Fix:** use $\Phi=\Delta\psi$ for a Gaussian surface with $\alpha_\psi=1$ ($S_\psi\propto|k|^{-4}$). This is a curvature mode at $2-\alpha_\psi=1$ with white-noise-like covariance and pathwise conservation $\int_{B_R}\Delta\psi=\oint\partial_n\psi$. It is a valid two-component witness, and, like C1, it is irrelevant to single-scalar FPP.
* **C6 and C7 — PASS-WITH-MINOR-FIXES.** C7 depends on the unproved 1D claim. **C8 — PASS** (diagnostic only).
* **§4 table — GAP-FOUND** in rows C1, C2, C4 and C5; correct them as above. **§5 leads — SPLIT.**

---

## 5. Track 167 (`Neon`, virial group shear and Ward identities)

Two independent sanity checks were run single-core:
* **Two-sided BM** (1D, $\alpha=1/2$, $\kappa=1/3$). The conditional virial ratio was $0.314$–$0.343$ against the predicted $1/3$.
* **Directed-landscape constant.** $\mathbb E\sup(B-y^2/2)\approx0.985\pm0.01$, so $J\approx0.62$, consistent with the report's $0.628$.

### 5.1 §2: Proposition 2.1, Theorems 2.2–2.5 (parabolic $J_D$, cohomology $\Psi(D)$, the $2/(1+\kappa)$ ratio)

* **Proposition 2.1 — PASS-WITH-MINOR-FIXES.** Localization against $c_1|z|^{1+\epsilon_0}$ is correct. The constants depend on $(c_1,\epsilon_0,C_1,C_2,p)$ and the compact range as well as on $(\sigma,\rho)$; say so.
* **Theorem 2.2 — PASS.** (2.5)–(2.8) and convexity of $tJ(t)$ were checked. Cosmetic: fix a right-continuous selection of $Y_t$ at shock times (L73, L82).
* **Theorem 2.3 — PASS-WITH-MINOR-FIXES.** The Laplace-transform argument uses no shears, so conditioning is harmless.
  * For $0<p<1$, dominated convergence is unsupported, because nothing excludes an atom of $W_t$ at $0$.
    **Fix:** restrict to $p\ge1$, or prove $\mathbb P(W_t=0)=0$ and $\mathbb E[(-W_t)^{p-1}(-W_{2t})]<\infty$, using $|Y_t|^2\le4t(-W_{2t})$.
  * "Equivalently" (L100) should read "which implies".
* **Theorem 2.4 — PASS.** (2.12)–(2.15) were checked, and the coboundary with transfer functions $\log J(1)$, $\log M(1)$ is genuinely proved. Cite profile continuity as an input. $\Psi$ is Track 166's $j$, and $\Lambda$ is Track 166's $r+1$.
* **Theorem 2.5 — mathematics PASS; surrounding claims GAP-FOUND.**
  * The constant $(1+\kappa^2)/(1+\kappa)^2$ and the ratio $[2\kappa/(1+\kappa)^2]/[\kappa/(1+\kappa)]=2/(1+\kappa)$ are correct.
  * Strictness (L163) uses an unproved "unbounded negative support" of $S(x,0)-S(y,0)$.
  * "Proves $\mathbb E[S(Z_t,0)]>0$" (L14) holds only under self-similarity. In general it is equivalent to $R(\Phi_tD,\Phi_tD)<\Lambda(\Phi_tD)$.
  * The check at L444 is not the bracket, since $A_D(1)$ is never computed.
* **Remark 2.6 / Gap A — GAP-FOUND.** Nothing shows $\Delta_{\rm stat}(B_{\alpha_E}\mid E)\ne0$, and $B_\nu$ has no rays, so the ratio is not even defined for it. "A genuine lever that survives $B_\nu$" is unsupported.

### 5.2 §3: Theorems 3.1–3.2 (Ward identities), Corollary 3.3 ($\mathbb E[\Phi(M)]$)

* **Theorem 3.1 — GAP-FOUND / SPLIT.** I confirmed the statement (l.181): cases (ii)–(iii) allow $K=\mathbb R^2$ and any $\phi\in C^1_{\rm poly}$.
  * *Counterexample.* Take $\phi(z)=|z|^mz$ with $\alpha(m+1)>p$, where $p$ is the growth degree of $g$, and $z_k=ke_1$, $y_k=z_k+\epsilon\phi(z_k)$, $|y_k|\asymp|\epsilon|k^{m+1}$. Using $H\overset{d}{=}-H$ and $\mathbb E|H(y)|\gtrsim q(t_y)\asymp|y|^{\alpha}$, one gets $F_\phi(\epsilon)\le g(0)+\mathbb Eg(z_k)-c\,b\,|\epsilon|^\alpha k^{\alpha(m+1)}\to-\infty$.
  * So $F_\phi\equiv-\infty$ for $\epsilon\ne0$, and the $C^1$ claim fails. L198 ("localization does not depend on $\phi$") is exactly the false step. L204 also needs uniform injectivity of $\Psi_\epsilon$.
  * *What survives.* The Cauchy limit $J[\phi]=\lim_hJ_h[\phi]$ (Step 1), (3.2)–(3.3) via cutoff plus an $\epsilon/3$ argument, and the first equality in (3.4).
  * **Fix:** state the $C^1$ claim only for compact $K$ or for $\|D\phi\|_\infty<\infty$ (bi-Lipschitz $\Psi_\epsilon$ for $|\epsilon|<1/\|D\phi\|_\infty$). Drop the last equality in (3.4), or restrict it to a bounded Hessian. Add the counterexample as a remark.
* **Theorem 3.2 — PASS-WITH-MINOR-FIXES.**
  * The anchoring trick is valid: copy $0$ has center $0$, so the law of $M_{\rm copy}(a)$ is preserved, and the error $O(|d|^{(3+\sigma)/2})$ is correct.
  * **Step 3 (L245):** $\Phi_1=\Phi+(\|\Phi'\|_\infty+1)x$ makes the constant $\propto R^m$, which contradicts "uniform in $R$".
  * **Fix:** take $\psi\in C^2_{\rm poly}$ with $\psi'\ge1+|\Phi'|$, write $\Phi=(\Phi+\psi)-\psi$, and run Step 1 on monotone $C^2_{\rm poly}$ functions.
* **Corollary 3.3 — PASS-WITH-MINOR-FIXES.** (3.9)–(3.10) were verified. "$R_\Phi(B_\nu,E)=\nu$" (L258) uses incoming rays, which $B_\nu$ lacks; state it through the outgoing form (3.7). §3.3 is a heuristic remark.

### 5.3 §4: Theorem 4.1 ($C^2$ variogram on $\mathbb R^2\setminus\{0\}$), n-point identities, Propositions 4.3–4.4

* **Theorem 4.1 — PASS-WITH-MINOR-FIXES. A hostile reader could not break it.**
  * (4.1) uses the one-point symmetry and the joint half-turn identity. In (4.10)–(4.13) the multipliers $W_\pm$ are measurable with respect to the *other* copy, so the interior and endpoint shears are exact in the two-copy law.
  * No hidden second-order response or illegal interchange of limits occurs. The limit $d\to0$ is taken at fixed $h$, where the $d^2/(2h)$ remainder is harmless, and $h\to0$ uses only exact first-order identities.
  * Sanity checks pass: the directed landscape ($V=|x|/2$, $V''=0$), noiseless Hopf–Lax, and $B_\nu$ (no rays; $r^{2\nu}$ is smooth off $0$).
  * **Fixes:**
    1. "$V''<0$ in $d_\perp=2$" (L17, L295) holds only under self-similarity.
    2. (4.7) needs a jointly measurable version of $x\mapsto Z_1^{(x)}$ along $\gamma$.
    3. List the inputs beyond `response.tex`: displacement tails, $L^4$ bounds, a three-way tube coupling, and $L^1$-continuity of $u_h(x)$.
* **Theorem 4.2 — PASS-WITH-MINOR-FIXES.** The induction is valid. "Beats $B_\nu$ for $n=3$" (L18, L350, L461) only beats *Gaussian* comparison fields; no link from $C_3$ to $\kappa$ exists.
* **Proposition 4.3 — SPLIT.**
  * **(4.17) bug.** $\det=4(J\dot K-K^2)=4J(t)^2\,\partial_\tau\Psi(\Phi_{e^\tau}D)$ at $\tau=\log t$, not at $\tau=0$.
  * "Changes sign along any non-self-similar recurrent orbit" (L361) is false: $\Psi$ can be constant on a non-self-similar orbit. **Fix:** "along which $\tau\mapsto\Psi$ is non-constant". Use Track 166 Proposition 12.1 for $J''$ almost everywhere.
  * Part (3) is a toy computation.
* **Proposition 4.4 — PASS.** (4.21) is the case $E=D$, $F=D_v$ of Track 166 (1)–(2). The exponent $(\kappa_D-\kappa_E)/(1+\kappa_D)$ is correct.

### 5.4 §5: signed area (Propositions 5.1–5.2), §5.3–5.4

* **Proposition 5.1 — PASS-WITH-MINOR-FIXES.** "Strictly negative" needs an unproved lower bound $\mathbb E|Z_{s+h}-Z_s|^2\gtrsim h\,q(h)$.
* **Proposition 5.2 — PASS-WITH-MINOR-FIXES.**
  * Reflection across a line (L430) assumes $O(2)$, whereas chiral media are only $SO$-invariant. **Fix:** use the half-turn about the midpoint of $x_i,x_j$, which gives $(U_i,U_j)\overset{d}{=}(-U_j,-U_i)$ and hence $\mathbb E\det(U_i,U_j)=0$.
  * With tails $\exp(-c\lambda^{c'})$ and $c'<2$, the cutoff must be $K L^{1/c'}w$, not $K\sqrt Lw$ (L426, L432).
* **§5.3–5.4 — heuristic.** The directed landscape has $\rho=1/3$, which violates the strict input $\rho<1/3$.

---

## 6. Track 168 (`Neon`, min-plus counterexamples for (50) and (6.2))

**Category error, which runs through the report** (l.14, l.22, l.173–176, l.279, l.290–293). (50) is Track 159's proved theorem. (6.2) is `response.tex` Proposition "forward", display "one": $\mathbb P_h(D\mid E)=R(D,E)+O(h^\eta)$. Both are *theorems*, so no model "defeats" or "violates" them. What a model can show is that **no proof of the vanishing of the right-hand side can use only the retained axioms**. Every occurrence should be reworded accordingly. The report's (6.1) is `out`, and its (6.4) is the Gaussian obstruction.

**Indices (B2).** The gap $\kappa_-<\kappa_+$ in these models is between *uniform/set* indices, realized by blow-up limits, not between the model's own Cesàro indices. That is legitimate, and it is the notion used in Track 159 (50), but it must be said.
* Diam-FullShift with normal $\omega^+$: the model's own indices coincide.
* Diam-Drift: $L_j=2^j$ is exponential, not "super-exponential". Use $L_j=2^{j^2}$.

### 6.1 Diam-Min-NoFP — **PASS-WITH-MINOR-FIXES**

* **Lemma 2.1 (log-concavity).** The minimum is over i.i.d. branch sums, and the density $kgS^{k-1}$ is log-concave. But $f_0=\mathbf 1_{[1,2]}$ is not *strictly* log-concave, and l.80 confuses the bottom and top substitutions. Both fixes are local.
* **Toeplitz separation.**
  * Recomputed independently: $\chi^*(2..8)=0.29860,0.23623,0.20501,0.17262,0.15524$, within $2\cdot10^{-4}$. Cross values: $\chi_1(R_3\cdot\mathrm{fp}_4)=0.25888$ and $\chi_1(R_4\cdot\mathrm{fp}_3)=0.17740$.
  * Sampling 25-letter words gives $R_3\in[0.23626,0.25875]$ and $R_4\in[0.17743,0.20485]$, so the gap is $0.031$. $d_\infty=0.9508274$, and the bounds $0.207831$ and $0.233522$ hold.
  * Non-periodicity and the (2.4) arithmetic are correct. One-sided Cesàro indices are also separated: 97.5% fours on $[0,2p_1)$ and 98.8% threes on $[0,3p_2)$.
* **§2.2 conjugacy — SPLIT.** $D(\omega)$ depends only on $\omega_{<0}$, so it is not injective. The gap (2.2) is established numerically only. The minimal set is a Cantor set under discrete $\Phi_2$, not connected.
* **Ledger bug (l.129, Suite 1, §7 l.306) — GAP-FOUND (numeric).** The "live prefix" even-window values (freq$_3=0.332$, $\overline\chi=0.21424$) are inconsistent with the construction. The construction forces freq$_3\le0.049$ on those windows, and $0.21424$ exceeds the claimed $\kappa_-\le0.2078$.
  **Fix:** regenerate Suite 1 from the actual Toeplitz word, or delete the "live prefix" line.

### 6.2 Pareto-Drift — **GAP-FOUND**

* The construction, the exact shear, and $\kappa=2/(\alpha-1)$ are correct ($\kappa<1/3\Leftrightarrow\alpha>7$). The 7th moments are fine.
* (3.4), the subadditivity defect under heavy tails, is unproved. (3.5) is conditional on an open upper bound and on universality.
* The lower-tail index is $\alpha-1$, not $\alpha$.
* Hambly–Martin and Auffinger–Louidor cover $\alpha<2$ only. The $\alpha$-stable analogy is wrong.
* The model is directed $\mathbb R\times\mathbb R^2$ with $O(2)$ symmetry only. It drops more than (A6): inputs 3 and 4 fail.
* **Proposition 3.1 (Diam-Homog-Pareto) — SPLIT.** Parts 1–2 are verified. $\kappa=3/\alpha$ is numerical only, and the model drops (A2), (A4) and (A6).

### 6.3 Riesz-Drift (Proposition 4.1 "exact (A2)") — **GAP-FOUND**; §4.2 — **SPLIT**; 1D-Emb — **PASS-WITH-MINOR-FIXES**

* (4.4) bounds only a line integral. There is no proof of exact (A2), and (A6) does not hold at scale $q$.
* §4.2. Cameron–Martin is correct, but it is applied to a different (Gaussian white-in-time) model. It needs an unproved wandering bound, and $C_{\rm drift}$ is not compactly supported.
* 1D-Emb. The max-plus sign needs care. $\kappa=1/3$ violates $\rho<1/3$, and input 3 fails. It is not "100% unconditional".

### 6.4 Theorems 5.1–5.2, §6 matrix

* **Theorem 5.1 — GAP-FOUND.** It is a heuristic, not a theorem.
* **Theorem 5.2 — SPLIT.** ($\Rightarrow$) holds. ($\Leftarrow$) needs a closure lemma, "=" should read "$\ge$", and the statement is close to tautological.
* **§6 matrix — GAP-FOUND.** Mixtures do not produce $\kappa_-<\kappa_+$: a 50/50 mixture has index equal to the max. The $\rho<1/3$ row contradicts l.69.
* **Ledger — SPLIT.** Suite 3 has a 25% finite-$h$ error and uses synthetic profiles.

---

## 7. Cross-Track Reconciliation

### 7.1 Dictionary for the $d=1$ problem (Tracks 162, 164, 165)

| Object | Track 162 | Track 164 | Track 165 |
|---|---|---|---|
| Static area variance | $R^2\mathbb E|A_RF|^2$ (32) | $C_0(F)$ in (6.1) = (O1) | $S_F(0)$; hypothesis $C_F\in L^1$ |
| Innovation density | $q_t(\Phi)$ (§9.1) | $\lim R^2\mathbb E[\mathrm{Var}(G_R(S_cT_{0,t}H)\mid H)]$ (6.5) | $S^{\rm innov}_{1,\Phi}(0)$ |
| Critical mode | $\Phi\in E_{\rm aff}$, $\Re\Delta=1$ | $V=P_\lambda F$, $|\lambda|=b^{-1}$ | Subcase-2a $\Phi$ |
| Target | Milestone 1 | (0.1) | "$d=1$" |

Only the windows differ: $\varphi_R$, Gaussian $g_R$, or $\mathbf 1_{B_R}$. Each pair is comparable up to constants on stationary fields with integrable covariance, and the dyadic and log comparisons are unaffected.

### 7.2 What each track proves at $|\lambda|=b^{-1}$

* **162 Theorem 11.** Milestone 1 holds $\Longleftrightarrow$ the static area variance is $o(\log R)$ along one sequence $\Longleftrightarrow$ it is $O(1)$. The bad case uses Theorem 10: every obstructing mode with $0<\Re\Delta\le1$ has $q_t>0$ and forces $\ge c\log R$.
* **164 Theorems 4(c) and 5.** (O1) implies that every critical mode is semisimple, has **$q_t(V)=0$** by (6.5), and satisfies (6.3), (6.4) and boundary determination. Exclusion (O2) is left open.
* **165 Corollary 1.2.** $C_F\in L^1$ implies that every critical survivor is semisimple, has $S_\Phi(0)\in(0,\infty)$, and has **zero innovation**. Exclusion is left open.

### 7.3 Consistency: no contradiction

* 164 and 165 each reprove the "static bound $\Rightarrow$ only zero-innovation critical modes" half of 162 Theorem 11. They lack 162 Theorem 10.
* Track 165's warning that "no static bound with $S_F(0)>0$ gives TI past $d=1$" is correct **for arguments using statics alone**. It does not bind 162, whose Theorem 10 is a dynamical statement.
* 162's hypothesis is strictly weaker: $o(\log R)$ along a sequence, versus a uniform $\limsup<\infty$ in (O1) and integrability in 165.

### 7.4 Main reconciliation result: 162 Theorem 10 closes 164 (O2) and 165 Subcase 2a

Assume exact self-similarity, which all three tracks assume, and (O1).

1. Let $V\ne0$ be a critical mode of 164 Theorem 5. By 164 (6.5), $q_t(V)=0$ for every $t=1-c^{-z}\in(0,1)$.
2. $V=P_\lambda F$ with $F$ a centered affine-invariant test, so $V\in E_{\rm aff}$. The slow eigenspaces at $|\lambda|>b^{-s}$ do not depend on $(s,m)$ (Track 159 Theorem 7.1 and the two-space argument of 162 (11)), so $\mathcal X_{6,14}$ and 162's spaces see the same $V$.
3. By 162 Theorem 10, $V\in\mathrm{span}\{U_1,U_2\}+\sum_iN_iE$.
4. **Dimension count.** $U_i$ has dimension $\gamma=11/18\ne1$. $N_i$ *raises* dimension by one ($[D,N_i]=N_i$), so the dimension-one part of $N_iE$ comes from dimension-zero vectors. Those are the constants, and $N_i1=0$.
5. Separately, $J_1V=J_1P_\lambda F=0$ excludes any $U$ component. Hence $V=0$.

**Consequences.**
* (O2) is a corollary of 162 Theorem 10, and 164's reduction collapses to (O1) alone.
* 165's Subcase 2a is empty, so Corollary 1.2 upgrades to "$C_F\in L^1$ for all $F\Rightarrow d=1$".
* Both are special cases of 162 Theorem 11's good direction.

**Why the GFF toy is not a counterexample to Theorem 10.** 164's toy (l.545) and 165's corrected C5 ($\Delta\psi$ with $\alpha_\psi=1$) both satisfy the null-Lagrangian invariance (6.4) and boundary determination. A hostile auditor confirmed this formally for the biharmonic field. But Theorem 10's proof uses more than (6.4):
* the **min-plus evolution from pure grid inputs** (29)–(30);
* the **translation identities (31)** for the smoothed grid map $f^\delta$;
* the **translation invariance of left coefficients** ($\ell N_i=0$, Theorem 2).

These make $g(u)=\ell[f^\delta(uh)]$ identically zero. A static Gaussian field has no such evolution. So (6.4) and (d) alone cannot exclude critical modes, which is 164's own warning, and Theorem 10 does not rely on them alone. The remaining barrier models also leave Theorem 10 untouched:
* **165 C0** ($\Phi_{1+\alpha}=\nabla\cdot J$) has $\Phi(\delta_0)=-\infty$, so it lies outside $\mathcal X_{s,m}\supset E$.
* **165 C5 as written** is the tilt mode $U$. That mode is *in* Theorem 10's kernel and is excluded only from the affine quotient.
* **C1 and corrected C5** are two-component models, outside single-scalar FPP.

**Answer to the brief's question.** Does Theorem 11 rule out all critical $|\lambda|=b^{-1}$ modes, including the null-Lagrangian/GFF boundary modes?
* **Theorem 11 by itself rules out none.**
* **Theorem 10 rules out, unconditionally within self-similar FPP, every critical mode with zero innovation density.** That class *is* the null-Lagrangian/GFF boundary class of 164 and 165.
* **What survives** is a critical mode with $q_t>0$. Its static covariance has a $|x|^{-2}$ tail with log-divergent area variance (165 Subcase 2b), i.e. the failure of (O1).
* **The single open inequality, common to all three tracks:**
$$\liminf_{R\to\infty}\frac{R^2\,\mathbb E|A_RF_j|^2}{\log R}=0\quad\text{for the countable affine-invariant family }\{F_j\}\qquad(\text{162 (32)/(33)}).$$
* Track 165 L218 (a codimension-one shock-wall $W^{-1}$ term) is the natural candidate for a $q_t>0$ critical mode. Its exclusion in 2+1D is open (§4.4).

**Load-bearing point.** The reconciliation makes 162 Theorem 10 the single most important statement of Round 15. I re-derived it completely (§1.8). Red Team 2/2 should independently re-check three steps:
1. the $\delta$-uniform majorant in (28);
2. positivity of the lowering in (29) (F162-4);
3. absolute convergence of the $l$-diagonal sums in the $g''$ computation.

### 7.5 The global problem (Tracks 166, 167, 168)

**Identities: 166 and 167 agree. 166 is the stronger of the two.**
* 167 Theorem 2.2 is 166 Proposition 5.1, (16) and (19). The signs match: $\mathbb E[Y\cdot(Y-X_h)]/h=-\mathbb E|Y|^2/t$.
* 167 Theorem 2.4 is 166 Theorem 9.1 with $\Psi=j$ and $\Lambda=r+1$.
* 167 (4.21) is 166 (1)–(2) at $E=D$, $F=D_v$.
* The corrected 167 (4.17) matches 166 (21): $\det D^2_{(l,b)}F=-4K(K+\dot K)$, or $4(J\dot K-K^2)$ in $(l,\log b)$.
* 166 (17), $A\le\inf_s\{J(s)+M(t)/s\}$, strictly improves 167 (2.19), which is the case $s=t$. Under self-similarity, using the virial $M_1=2\kappa A_1/(1+\kappa)^2$:
$$\frac AJ\le(1+\kappa)^{1-\kappa}2^\kappa\ \ (=1.3928\text{ at }\kappa=7/29;\ 1.5263\text{ at }1/3)\quad\text{vs}\quad\frac{(1+\kappa)^2}{1+\kappa^2}\ \ (=1.4562;\ 1.6000).$$
  I recomputed both values.
* 166 Proposition 12.1 ($-j(1+j)\le dj/dv\le j(5/3-j)$) bounds 167's Hessian determinant.
* The two tracks differ only in assessment. 166 claims no lever surviving the $B_\nu$ obstruction. 167 claims three, and only the $C_3$ observable survives, and only against Gaussian comparison fields.

**Counterexamples: 166 §8 and 168. Axiom matrix, using 168's labels: (A1) min-plus, (A2) independent slabs, (A3) zero-range separated independence, (A4) Euclidean homogeneity/isotropy/shear, (A6) tails.**

| Model | (A1) | (A2) | (A3) | (A4) | (A6) | $\kappa_-<\kappa_+$ status |
|---|---|---|---|---|---|---|
| 166 §8 $\mathbb Z/3$ hierarchical | yes | yes | no (shared clocks) | no | no | proved (uniform indices) |
| 168 Diam-Drift / Diam-Min-NoFP | yes | no (discrete) | yes | no | yes (Lemma 2.1) | proved, numerically certified gap $0.031$; uniform indices |
| 168 Pareto-Drift | yes | yes | yes | yes | **no** | **conditional** ((3.4)/(3.5) open) |
| 168 Riesz-Drift | yes | claimed in limit, unproved | **no** | yes | yes | **conditional** |
| 168 1D-Emb | yes | yes | no (in $x_2$) | shear yes, $O(2)$ no | yes | none ($\kappa=1/3$, single law) |

Reconciled conclusions:
1. **Both tracks agree** that the exact identities plus min-plus composition cannot force $\kappa_-=\kappa_+$. 166 says so accurately in §§8 and 17. 168 overstates it as "defeating" proved theorems (§6).
2. **No unconditional counterexample keeps (A4).** Every *proved* example breaks Euclidean shear/isotropy. The shear-based machinery of 166 (Theorems 6.1, 11.1, 13.1) and of 167 (Theorems 4.1, 4.2) is therefore **untested by any rigorous counterexample**, and the shear route stays live.
3. **168 Theorem 5.2 does not obstruct 166's reduction.** 166 §7 (29) realizes the extremal pair from **one** microscopic model, by independent sequences of finite-range translates. That is the single-model route, which 168 itself concedes bypasses universality (l.23). The decisive open input is unchanged: 166 (40) along $(D^-,D^+)$, equivalently (52) at one $p>2$, or (63).
4. **Notation clash in 168.** The Pareto index $\alpha_P$ and the roughness $\alpha$ share a symbol. Its "$\alpha_\pm=4/(\alpha_{1,2}+1)$" is the roughness $2\kappa/(1+\kappa)$ at $\kappa=2/(\alpha_P-1)$, which is consistent with 166 (5).

---

## 8. Priority fix list (ordered by impact)

1. **164 Thm 5(d):** replace $\min(H,\widetilde H)$ by $\min(H,\widetilde H-C)$, with $C=\widetilde H(x_0)-H(x_0)$ and $x_0\notin B_{0.9R}$.
2. **164 §7 / 165 Cor 1.2:** add a corollary citing 162 Thm 10 that closes (O2) and Subcase 2a (§7.4). Both reductions then become "(O1) $\Rightarrow$ $d=1$".
3. **167 Thm 3.1:** restrict the $C^1$ claim to compact $K$ or $\|D\phi\|_\infty<\infty$, and record the $-\infty$ counterexample.
4. **168 throughout:** replace "defeats (50)/(6.2)" with "no proof of vanishing from the retained axioms". Regenerate or delete Suite 1's live prefix. Mark Pareto-Drift and Riesz-Drift as conditional.
5. **165 L218, C1, C4, C5:** use the fixes in §4.4–§4.5.
6. **164 Thm 1:** restrict injectivity to $\mathcal V_d^0$; supply spatial ergodicity.
7. **167 (4.17):** evaluate at $\tau=\log t$. **Thm 3.2 Step 3:** use the monotone decomposition with $\psi'\ge1+|\Phi'|$.
8. **162:** F162-1 to F162-5. **166:** F166-1 and F166-2. All are wording or definitional.

*End of Track 174.*
