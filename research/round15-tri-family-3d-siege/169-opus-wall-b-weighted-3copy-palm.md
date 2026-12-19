# Track 169 · Wall B (`PALM-FR(1)`): the weighted single-annulus test `(21)`, a product-weight barrier, the quotient-by-scalar repair, and the calibration `(21c)`

**Model / budget.** Opus, `xhigh`, strictly single core (`OMP_NUM_THREADS=1`). Numerics: `track169/verify_track169.py` (log `track169/verify_track169.out`, Python + NumPy + SymPy, under one minute).

**Sources used (read-only).** Track 159 §§1–5 (Theorems 3.1, 4.1–4.3, Proposition 5.1, Theorem 5.2, §5.3, equations (20)–(21c)); Track 138 §§5–6 (Proposition 5.1, Theorem 6.1, Proposition 6.2); Track 145 Part 1 (Theorem 1.1, the 1+1D benchmark (1.5), Proposition 1.3); `response.tex`, Theorem "cut" (half-line singularity modulo affine functions).

---

## 0. Results at a glance

Throughout, $\beta=2(1-\alpha)$ ($=11/9$ at $\kappa=7/29$, $=1$ in 1+1D), $b>1$ is the annulus ratio, and the target of `(21)` is $\rho<b^{-2\beta}$ ($\simeq0.184$ at $b=2$ in 2+1D, $=1/4$ at $b=2$ in 1+1D).

| # | Statement | Status |
|---|---|---|
| A | **Four-point bi-pair identity.** Under two *independent* pair couplings, the mixed $2\times2$ determinant $B=\det(\Delta F_{12},\Delta F_{34})$ propagates *exactly*; the three-point determinant of Theorem 5.2 is its specialization $x_3=x_1$ (§1.2). | Proved |
| B | **Sum-form obstruction.** With the pivot-product weight $W=\min_i\prod_{j\ne i}d(x_i,x_j)$, the literal sum form of `(21)` holds for **no finite** $\rho$ as soon as one-step rows have non-degenerate spread. Only the triangulated (four-point) or signed forms can work (§1.3). | Proved |
| C | **Product-Weight Barrier.** If the weight is a product of pair distances (triangulated four-point form) and the distances resolve the calibrated leading mode, then $\rho\ge b^{-2\beta}$. The threshold can be **reached but never beaten** strictly. The same calibration $\lVert T_nF_0\rVert_2\ge c\,b^{-n\beta}$ that `(21c)` needs proves the barrier (§2, Theorem 2.1). | Proved (conditional only on the calibration (a) of `(21c)` plus a non-concentration bound, both true in 1+1D) |
| C′ | **Corollary: any TV/success-probability coupling, including §3 of Track 159, is structurally capped.** The per-step uncoupling probability is $\ge c\,b^{-\beta}$, so squared it is $\ge b^{-2\beta}$. This is the real reason §3 yields only an unspecified $b^{-c}$, and why improving $p_*$ cannot help (§2.3). | Proved (same conditions) |
| D | **Positive-cone obstruction for cross-feed.** In any weight built from a "mode distance" $d_s$ and a "quotient distance" $d_\perp$, a strict $\rho<b^{-2\beta}$ requires the coupling to be **fiber-preserving**: pairs with $d_\perp=0$ must couple to pairs with $d_\perp=0$ almost surely ($e=0$ in (3.2)). Any positive cross-feed $e>0$ forces back $\rho\ge\theta_1^2$ (§3.2). | Proved |
| E | **Quotient-by-scalar theorem (exact lumpable scalar).** Suppose a scalar coordinate $s$ is a Markov factor of the annulus chain in both directions. Then the centered predictive operator is **block diagonal**, and `PALM-FR(1)` reduces to two **pair** problems: a one-dimensional scalar-chain gap, and a fiberwise 2-copy contraction $\theta_2<b^{-\beta}$. No three-copy estimate is needed (§3.3, Theorem 3.2). | Proved |
| F | **Robust Hilbert deflation criterion.** One-step $\lVert\Lambda^2(K^0|_{U})\rVert$ on predictive subspaces controls `(21b)` with *no* positive-cone loss, and it tolerates a small cross-feed through the determinant (area) mechanism, which the absolute-value weight cannot (§3.4, Theorem 3.3). | Proved |
| G | **1+1D stress test.** The two-sided $\mathrm{BES}^3$ Palm chain is solved exactly: singular values $b^{-k}$; the scalar factor is $R^2=u_+^2+u_-^2$, the radius of a 6D Ornstein–Uhlenbeck vector; the complement's top eigenvalue is $b^{-2}$; one-step $\sigma_1\sigma_2=b^{-3}<b^{-2}$. Product weights attain $\rho=b^{-2}$ *exactly at threshold* (numerically $0.4989^2$). The unweighted $a_3$ tends to $1$ on far triples (§4). | Proved + verified |
| H | **2+1D obstacles, isolated exactly:** (i) no exact lumpable scalar (no radial Markov property), so the cross-feed $e$ must be controlled through Theorem 3.3 rather than through a weight; (ii) $S$ and $D=(H-G)/\sqrt2$ are not independent under $\Pi$, so the $S$-sector is not a Markov factor and the quadratic $D$-tilt mode $\mathrm{tr}\,Q_D$ (order $b^{-n\beta}$) sits in the same $O(2)$-invariant sector (§5). | Proved (as obstructions) |
| I | **Calibration `(21c)`.** (a) The lower bound $\Leftrightarrow$ a single covariance asymptotic (CAL) for one explicit pair (inner amplitude, outer amplitude). It is exact in 1+1D ($\mathrm{Cov}=6\varepsilon$). In 2+1D it is open, reduced to (CAL). (b) The upper bound $\lVert T_n\rVert_{\infty\to2}\le Cb^{-n\beta}$ follows from Track 145 (1.1) at rate $\beta$ (not $>\beta$) on invariant tests. Moving $\sup_F$ inside $L^2$ is *strictly* stronger and requires the variation of the signed residual kernel (§6). | (a) reduced to (CAL), proved in 1+1D; (b) conditional, with the gap isolated |

**One-sentence verdict.** The test `(21)` *as literally posed with product weights* is provably **impossible** strictly below $b^{-2\beta}$ (barrier C). The repair is to stop asking couplings to contract the leading scalar at all: deflate it exactly (E/F) and ask couplings only for the **quotient** (a 2-copy, not 3-copy, problem). In 1+1D this gives $\rho_{\rm eff}=b^{-3}$ against the threshold $b^{-2}$. In 2+1D the only remaining inputs are a fiberwise pair contraction on the quotient, a quantitative lumpability defect, and the calibration (CAL).

---

## 1. Determinant identities: what `(21)` actually propagates

### 1.1 Notation

Let $K$ be one annulus step from outer states $x$ (law $\nu$) to inner states $y$ (law $\nu'$), with $K f(x)=\mathbb E[f(Y)\mid x]$. For two predicted tests $f,g$ write $F=(f,g)\colon\text{states}\to\mathbb R^2$ and $\Delta F_{ij}=F(y_j)-F(y_i)$. Track 159 uses the three-point determinant
$$
A_{(x_1,x_2,x_3)}(f,g)=\det(\Delta F_{12},\Delta F_{13}),
$$
which is twice the signed area of the triangle $F(x_1),F(x_2),F(x_3)$ in $\mathbb R^2$.

### 1.2 The exact bi-pair identity

**Lemma 1.1 (four-point identity).** Let $x_1,\dots,x_4$ be states. Let $(Y_1,Y_2)$ be *any* coupling of the rows $K(x_1,\cdot),K(x_2,\cdot)$, and $(Y_3,Y_4)$ any coupling of $K(x_3,\cdot),K(x_4,\cdot)$, with the two couplings independent. Put $B_{(x_1,x_2;x_3,x_4)}(f,g)=\det(\Delta F_{12},\Delta F_{34})$. Then
$$
B_{(x_1,x_2;x_3,x_4)}(Kf,Kg)=\mathbb E\,B_{(Y_1,Y_2;Y_3,Y_4)}(f,g).
\tag{1.1}
$$

*Proof.* $\Delta(KF)_{12}=\mathbb E[F(Y_2)-F(Y_1)]$ for any coupling, since only the marginals enter. The determinant is bilinear in its two columns, and the columns are independent. $\square$

The three-point determinant of Theorem 5.2 is $A_x=B_{(x_1,x_2;x_1,x_3)}$, with the pivot row drawn **twice independently** ($Y_1=Y_2'$ and $Y_3=Y_3'$ in Track 159's notation). The difference of the two triples in Track 159's proof is itself a four-point determinant:
$$
A_{(a,b,c)}-A_{(a,b,c')}=\det\big(F(b)-F(a),\,F(c)-F(c')\big)=B_{(a,b;c',c)}.
\tag{1.2}
$$
Therefore the **natural weight is a function of two pairs**, $W^{(4)}(a,b;c,c')$, with
$$
|B_{(a,b;c,c')}(f,g)|\le |\Delta F_{ab}|\,|\Delta F_{cc'}|\le L^2\,d(a,b)\,d(c,c')
\tag{1.3}
$$
for $L$-Lipschitz tests. This is the "cheaper triangulation" of Track 159 §5.2 made explicit. Under (1.1), (1.3) iterates by independence:
$$
\mathbb E\,d'(Y_1,Y_2)\,d'(Y_3,Y_4)=\mathbb E\,d'(Y_1,Y_2)\cdot\mathbb E\,d'(Y_3,Y_4).
\tag{1.4}
$$

### 1.3 The sum form with pivot-product weights is infeasible

**Proposition 1.2 (sum-form obstruction).** Let $W(x)=\min_i\prod_{j\ne i}d(x_i,x_j)$ with $d$ a pseudometric, and consider the literal left side of `(21)`, $\mathbb E[W'(Y_2',Y_2,Y_3)+W'(Y_2',Y_2,Y_3')]$. Suppose that for some state $x_*$ and some $x_2$ with $d(x_*,x_2)>0$:

* the three-point weight of three *independent* draws from the rows of $x_*,x_2,x_*$ has positive mean, and
* $x\mapsto K(x,\cdot)$ is weakly continuous at $x_*$ and $W'$ is lower semicontinuous.

Then the ratio of the left side to $W(x_*,x_2,x_3)$ tends to $+\infty$ as $x_3\to x_*$. Hence no finite $\rho$ works.

*Proof.* $W(x_*,x_2,x_3)\le d(x_*,x_2)\,d(x_*,x_3)\to0$. In the first triple $(Y_2',Y_2,Y_3)$, the draw $Y_3$ comes from row 3 and is independent of the pair $(Y_2',Y_2)$; as $x_3\to x_*$ it becomes an independent row-1 draw. By lower semicontinuity and Fatou, $\liminf\mathbb E W'(Y_2',Y_2,Y_3)$ is at least the mean of $W'$ on independent draws from rows $(x_*,x_2,x_*)$, which is positive by hypothesis. $\square$

The mechanism is that $W'(Y_2',Y_2,Y_3)$ contains the **uncoupled** distances $d(Y_2,Y_3)$ and $d(Y_2',Y_3)$. They are of the order of the row spread, not of $d(x_1,x_3)$. The signed difference (1.2) cancels exactly these terms. The absolute-value sum does not. **Consequence:** every viable version of `(21)` must be the four-point (triangulated) or signed form. We use only those below.

---

## 2. The Product-Weight Barrier

### 2.1 Statement

Write $T_n=K_1K_2\cdots K_n$ for the centered $n$-annulus prediction operator from inner tests to the exterior state at radius $2b^n$ (Track 159 §5.3), and $T_nF_0$ for the predicted calibrating test.

**Theorem 2.1 (Product-Weight Barrier).** Suppose the following hold.

1. **(Calibration, `(21c)`(a)).** $\lVert T_nF_0\rVert_{L^2(\nu)}\ge c\,b^{-n\beta}$ for one bounded test $F_0$.
2. **(Non-concentration.)** $\lVert T_nF_0\rVert_{L^1(\nu)}\ge c'\lVert T_nF_0\rVert_{L^2(\nu)}$ uniformly in $n$. This holds, for example, if the normalized predictions $T_nF_0/\lVert T_nF_0\rVert_2$ converge in $L^2$, which is the scale-consistent line of Track 159 §5.2, or if a uniform $L^4/L^2$ ratio bound holds.
3. **(Mode resolution.)** The inner-end pseudometric $d_0$ dominates the calibrating test: $|F_0(y)-F_0(y')|\le L\,d_0(y,y')$.
4. **(Product weight.)** At each step the four-point cost is bounded through products of pair costs, and the induction reads: for every outer quadruple, chained pair couplings over $n$ annuli exist with
$$
\mathbb E\,d_0(Y_1^{(n)},Y_2^{(n)})\cdot\mathbb E\,d_0(Y_3^{(n)},Y_4^{(n)})\le C\rho^n\,W_n(x),\qquad \int W_n\,d\nu^{\otimes 3}\le C .
$$

Then $\rho\ge b^{-2\beta}$.

*Proof.* For any coupling $(Y,Y')$ of the $n$-step rows from $x,x'$,
$$
\mathbb E\,d_0(Y,Y')\ge L^{-1}\,\mathbb E|F_0(Y)-F_0(Y')|\ge L^{-1}|T_nF_0(x)-T_nF_0(x')| .
$$
The first inequality is hypothesis 3; the second is Jensen together with $\mathbb E F_0(Y)-\mathbb E F_0(Y')=T_nF_0(x)-T_nF_0(x')$ (the centering constant cancels). Take the pivot quadruple $(x_1,x_2;x_1,x_3)$ and integrate over $\nu^{\otimes3}$. With $g=T_nF_0$ and independent $x_1,x_2,x_3$,
$$
C\rho^n\ge L^{-2}\,\mathbb E_{x_1}\Big[\big(\mathbb E_{x_2}|g(x_2)-g(x_1)|\big)^2\Big]
\ge L^{-2}\Big(\mathbb E_{x_1}\mathbb E_{x_2}|g(x_2)-g(x_1)|\Big)^2 .
$$
Since $g$ is centered, $\mathbb E_{x_2}|g(x_2)-g(x_1)|\ge|g(x_1)|$, so the last bracket is at least $\lVert g\rVert_1^2\ge c'^2c^2b^{-2n\beta}$. Letting $n\to\infty$ gives $\rho\ge b^{-2\beta}$. $\square$

**Remarks.**

* *Sharpness.* The barrier is attained. Track 138, Proposition 6.2 (with $\tau=\rho$) has $\eta_3=b^{-2\beta}$ exactly. The 1+1D quantile coupling in the mode coordinate attains $\theta=b^{-1}$ (§4.3).
* *Why the inequality is not strict.* The product weight charges the scalar mode **twice**, once in each pair. Each pair cost is bounded below by the mode's own decay $b^{-\beta}$. The determinant, however, vanishes on configurations in which both differences lie along the mode (rank one). The absolute-value product cannot see this cancellation.
* *Hypothesis 3 is not a restriction.* If $d_0$ does not resolve $F_0$, the inner bound $|A_x(f,g)|\le CW_0(x)$ fails for the pair $(F_0,g)$ with any $g$ whose differences are not proportional to those of $F_0$. So the weights admissible in Theorem 5.2 must resolve the calibrated mode, at least on a set of positive measure. The proof uses only that set.

### 2.2 Pivot-product weights and the sum form

By Proposition 1.2 the sum form is infeasible. For the pivot-min-product weight with the four-point reading, $W\ge$ (a product of two pair distances) on every term, so Theorem 2.1 applies verbatim. **Conclusion: no weight of product type, in either form, can verify `(21)`.** This answers Objective 1.1 negatively, with a proof.

### 2.3 Consequence for the §3 coupling of Track 159

Take $d_0(y,y')=\mathbf 1\{y\ne y'\}$, the "TV" or success/failure metric, and $L=2\lVert F_0\rVert_\infty$. Theorem 2.1 then says that **any** chain of synchronizing attempts leaves the pair uncoupled after $n$ annuli with probability $\ge c''b^{-n\beta}$ on average. Equivalently, the per-annulus uncoupling probability is at least $b^{-\beta}$ in the geometric mean. Track 159 §3 synchronizes the *entire* view, including the leading scalar mode, by a cheap-crossing success of probability $p_*$ per regular scale. Its rate, (10)–(11), is $c<\tfrac{2}{15\log D_0}\min(c_2,3\lambda/4)$. Even an ideal version of that coupling yields at best $\theta_{\rm TV}=b^{-\beta}$ per annulus, hence $\rho=\theta_{\rm TV}^2=b^{-2\beta}$: exactly the threshold and never below it. The smallness of $c$ is therefore not a missing numerical constant. It is **structural**: a full-profile coupling contracts the surviving mode as well, so squaring it at best reaches the threshold. This also answers the "WAIT" in the brief: if $d$ contains the first mode, a product weight contracts at rate exactly $b^{-2\beta}$, *on* the threshold. The brief's worry is correct, and Theorem 2.1 makes it a theorem.

## 3. Killing the rank-1 collinearity: quotient-by-scalar weights and deflation

### 3.1 What a correct weight must see

For three states that differ **only along the scalar mode** $s$ (a one-parameter curve $\gamma$), the points $F(\gamma(s_i))$ lie on a $C^2$ curve in $\mathbb R^2$. The area of the triangle is then
$$
\tfrac12|A|\approx\tfrac14|\kappa_F|\,|s_2-s_1|\,|s_3-s_1|\,|s_3-s_2|,
$$
which is **cubic**, where $\kappa_F$ is the curvature of the image curve. A product weight $d_s(12)\,d_s(13)$ is quadratic. This is the geometric content of the barrier: product weights pay for collinear (rank-1) displacements that the determinant never charges. The ideal three-point weight is therefore of "area type":
$$
W_{\rm area}(x)=\sum_{\rm pivots}\big[d_s\otimes d_\perp+d_\perp\otimes d_s+d_\perp\otimes d_\perp\big]+d_s(12)\,d_s(13)\,d_s(23).
\tag{3.1}
$$
There is a catch. In `(21)` the pivot row is drawn **twice independently**, so $Y_1$ and $Y_3$ differ by the full row spread, and the cubic term does not survive the independent-pair propagation (1.1). On the $s$-direction, cancellation occurs only *after* averaging: $\mathbb E[\nabla F(Y)\,\partial_s Y]$ is the derivative of the prediction. Couplings alone cannot reproduce it. This motivates separating the scalar mode **algebraically** and using couplings only on the quotient.

### 3.2 Positive-cone analysis: fiber preservation is necessary

Let $d_s$ be a pseudometric that resolves the mode, for example $|s(x)-s(y)|$, and let $d_\perp$ be a quotient pseudometric with $d_\perp(x,y)=0$ when $x,y$ differ only in $s$. Suppose the best pair couplings satisfy, in expectation,
$$
\mathbb E\,d_s'\le\theta_1 d_s+a\,d_\perp,\qquad
\mathbb E\,d_\perp'\le e\,d_s+\theta_2 d_\perp,
\tag{3.2}
$$
with $\theta_1=b^{-\beta}$, the mode's own rate, and suppose $\theta_2<\theta_1$. Consider bilinear weights
$$
W=A\,(ss)+B\,(s\perp+\perp s)+C\,(\perp\perp),\qquad (ss)=d_s(12)\,d_s(34),\ \text{etc.},
$$
propagated through (1.4).

**Proposition 3.1.**

(i) If $e=0$, then for every $\rho>\theta_1\theta_2$ (and $\rho>\theta_2^2$) the weight with $A=0$, $B=1$ and $C\ge 2a\theta_2/(\rho-\theta_2^2)$ satisfies the four-point form of `(21)` with ratio $\rho$. In particular $\rho_{\rm eff}=\theta_1\theta_2<b^{-2\beta}$.

(ii) Suppose instead $e>0$ in the strong sense: there are pairs with $d_\perp=0<d_s$ whose every coupling has $\mathbb E d_\perp'\ge e\,d_s$ and $\mathbb E d_s'\ge\theta_1d_s$; the latter is automatic for a resolving $d_s$ by §2. Then every admissible weight has $A>0$, and $\rho\ge\theta_1^2+2B\theta_1e/A>\theta_1^2=b^{-2\beta}$.

*Proof.* (i) Expanding the products, $(s\perp)\mapsto\theta_1\theta_2(s\perp)+a\theta_2(\perp\perp)$ (plus the analogous terms), $(\perp\perp)\mapsto\theta_2^2(\perp\perp)$, and no $(ss)$ is created. The coefficient comparison is immediate.

(ii) On quadruples made of two such pairs, $W(x)=A\,d_s(12)\,d_s(34)$. The propagated cost is at least $A\theta_1^2(ss)+2B\theta_1e(ss)$. If $A=0$ the left side is positive while $W=0$; if $A>0$, divide. $\square$

**Reading.** The weight method succeeds strictly below threshold **iff** the coupling is *fiber-preserving*: two states that differ only in the scalar mode must be coupled so that their outputs again differ only in the scalar mode ($e=0$). Cross-feed in the other direction ($a>0$, the quotient feeding the mode) is harmless. Fiber preservation is exactly what a **Markov factor** $s$ provides: couple the $s'$ coordinates identically first, then couple conditionally. Proposition 3.1(ii) also shows that the absolute-value method is fragile: any $e>0$, however small, is fatal. Theorem 3.3 below removes this fragility.

### 3.3 Exact lumpable scalar: rank-1 from two pair problems

Index the levels outward, $k=0$ (radius 2) to $k=n$ (radius $2b^n$). Let $K_k\colon L^2_0(\nu_{k-1})\to L^2_0(\nu_k)$ be the centered predictive step, $E[F\mid x_{r_k}]=K_k\,E[F\mid x_{r_{k-1}}]$ by the tower property, and $T_n=K_n\cdots K_1P_0$, where $P_0F=E[F\mid x_{2}]-EF$.

**Theorem 3.2 (block diagonalization by a lumpable scalar).** Let $s_k$ be a real coordinate of the level-$k$ state and $\mathcal S_k=\sigma(s_k)$. Assume **two-sided lumpability**: $K_k$ maps $L^2(\mathcal S_{k-1})$ into $L^2(\mathcal S_k)$, and $K_k^*$ maps $L^2(\mathcal S_k)$ into $L^2(\mathcal S_{k-1})$. Then:

1. $K_k=A_k\oplus D_k$ with respect to $L^2_0(\mathcal S)\oplus L^2_0(\mathcal S)^\perp$, so that $T_n=(A_n\cdots A_1)\oplus(D_n\cdots D_1)$ on $P_0$-predictions, and
$$
\sigma_2(T_n)\le C\max\Big(\sigma_2(A_n\cdots A_1),\ \prod_k\lVert D_k\rVert\Big).
\tag{3.4}
$$
2. **(Fiberwise pair bound.)** For $h\perp L^2(\mathcal S_{k-1})$,
$$
\lVert K_kh\rVert_2^2=\tfrac12\,\mathbb E\big[(K_kh(x)-K_kh(\tilde x))^2\big],
$$
where $x,\tilde x$ are conditionally independent given $s_k(x)=s_k(\tilde x)$. If fiber couplings $(Y,\tilde Y)$ exist with $s(Y)=s(\tilde Y)$ a.s. and $\mathbb E\,d_\perp(Y,\tilde Y)\le\theta_2\,d_\perp(x,\tilde x)$, then fiberwise $d_\perp$-Lipschitz constants contract by $\theta_2$ per step. Hence $\lVert D_n\cdots D_1 h\rVert_2\le C\theta_2^n\,{\rm Lip}_\perp(h)$ for tests whose first predictions are fiberwise Lipschitz. With one fixed inner smoothing annulus, as allowed by Theorem 5.2, this gives the operator bound.
3. Consequently, if the **scalar chain** $s_0\to s_1\to\cdots$ (a Markov chain on $\mathbb R$) has $\sigma_2(A_n\cdots A_1)\le Cb^{-n(\beta+\delta)}$ and $\theta_2\le b^{-(\beta+\delta)}$, then `(21b)` holds with $\rho^{1/2}=b^{-(\beta+\delta)}$, i.e. effective three-copy ratio $\rho_{\rm eff}=\theta_1\max(\theta_2,b^{-\beta-\delta})<b^{-2\beta}$.

*Proof.* (1) For $h\perp L^2(\mathcal S_{k-1})$ and $g\in L^2(\mathcal S_k)$, $\langle K_kh,g\rangle=\langle h,K_k^*g\rangle=0$, so $K_k$ preserves both summands. The singular values of a direct sum are the union of the singular values of the summands, so $\sigma_2(X\oplus Y)\le\max(\sigma_2(X),\sigma_1(Y))$; the factor $C$ accounts for $P_0$.

(2) The identity is the law of total variance, since $E[K_kh\mid s_k]=0$ by part (1). For the contraction, given an on-fiber pair, first couple $s'$ identically, which is possible because the law of $s'$ depends only on $s$ by lumpability, and then use the conditional coupling. Jensen and the Lipschitz bound give ${\rm Lip}_\perp(K_kh)\le\theta_2{\rm Lip}_\perp(h)$.

(3) Combine. $\square$

**What this buys.** Three-copy exchange estimates disappear. Wall B becomes (α) a *one-dimensional* scalar-chain spectral gap, for which monotone or total-positivity couplings of a real chain are available, and (β) a **two-copy** fiberwise contraction of the quotient at rate $<b^{-\beta}$. The latter is the same type of estimate as Track 159 §3, but with the scalar mode *held fixed*, so the structural barrier of §2.3 no longer applies.

### 3.4 Robust version: one-step exterior squares on predictive subspaces

Let $V_k=\overline{\{E[F\mid x_{r_k}]-EF\}}\subset L^2_0(\nu_k)$ be the predictive subspaces, so that $K_kV_{k-1}\subset V_k$ densely. Remote-discounting is **automatic** here: $V_k$ contains only what is predictive for the inner observation. This is the Hilbert counterpart of Track 159's remote-discounting weight. It also avoids the isometry problem of full nested states in §5.3, where the one-step operator on all of $L^2(\nu_k)$ has every singular value equal to one.

**Theorem 3.3 (deflation criterion).** Write $\kappa_k=\sigma_1(K_k|_{V_{k-1}})$ and $\varsigma_k=\sigma_2(K_k|_{V_{k-1}})$.

1. $\sigma_1(T_n)\,\sigma_2(T_n)=\lVert\Lambda^2T_n\rVert\le\lVert\Lambda^2P_0\rVert\prod_k\kappa_k\varsigma_k$. With the calibration `(21c)`(a),
$$
\sigma_2(T_n)\le C\,b^{n\beta}\prod_{k\le n}\kappa_k\varsigma_k .
$$
So the Hilbert form of `(21)` is
$$
\limsup_n\Big(\prod_{k\le n}\kappa_k\varsigma_k\Big)^{1/n}<b^{-2\beta}.
\tag{3.5}
$$
2. **(Perturbative deflation.)** Split $V_{k-1}$ and $V_k$ by the projection $\Pi_{\mathcal S}$ onto functions of $s$, and write $K_k|_{V_{k-1}}=\begin{pmatrix}A&B\\ C&D\end{pmatrix}$. Then
$$
\varsigma_k\le\max\big(\sigma_2(A),\lVert D\rVert\big)+\max\big(\lVert B\rVert,\lVert C\rVert\big).
\tag{3.6}
$$
The cross-feeds $B,C$ (the lumpability defects) enter **linearly**. A small $e>0$, which was fatal in Proposition 3.1(ii), costs only an additive $O(e)$.

*Proof.* (1) $\Lambda^2$ is functorial and its norm is submultiplicative; moreover $\lVert\Lambda^2X\rVert=\sigma_1\sigma_2(X)$. Divide by $\sigma_1(T_n)\ge c\,b^{-n\beta}$.

(2) We have $\sigma_2(M)\le\lVert M-R\rVert$ for every rank-one $R$. Take $R$ to be the top rank-one part of $A$, and split $M-R$ into its block-diagonal and off-diagonal parts. $\square$

**Remark (grouping).** One-step $\kappa_k$ may exceed $b^{-\beta}$ because of transients. As in Track 138, Theorem 6.1, apply (3.5) to groups of $m$ annuli, i.e. with $b^m$ in place of $b$.

### 3.5 Option I versus Option II

| | Option I: inward time-annulus `(20)` | Option II: spatial annulus `§5.3` |
|---|---|---|
| Annulus law | **Independent ordinary slabs** $\mathcal L(dA)$, biased only by $m_{p_A}(du)/m_p(du)$ | Genuinely conditioned Palm law of the annulus |
| Stationarity | Scale-covariant only through $(t,w,q)$ units; the marks $Z$ move | **Common kernel $K$ under common $\nu$** (dilation invariance) |
| Coupling tools | Shear/tilt/vertical-shift TV smoothness of ordinary arrays (Theorem 2.1 of Track 159), slab independence, the cheap-crossing machinery | Must be imported from Option I through the rooting comparison (12) |
| Main obstruction | Full time faces: $a_2=a_3=1$ (Proposition 5.1), so remote discounting is mandatory; the density ratio $m_{p_A}/m_p$ has no a priori bound | Full nested states give an isometric one-step operator, so one must pass to $V_k$ (Theorem 3.3) or to weights |
| Natural scalar $s$ | Depth/amplitude of the face price pair at the winner (the $S$-curvature "pressure") | Rescaled boundary amplitude of $S$ on $|x|=r$ |
| Best use | **Constructing** fiber-preserving couplings (two-parameter tilt + vertical shift on ordinary slabs) | **Stating** and **verifying** the Hilbert criterion (3.5)–(3.6) |

**Recommendation.** Formulate the criterion in Option II (Theorem 3.3), where stationarity makes one-step quantities meaningful. Build the fiberwise pair couplings for $\lVert D\rVert$ in Option I, where the annulus is made of ordinary slabs. Transfer between them through Theorem 4.1 of Track 159 (rooted comparison, power error). The exact two-parameter tilt + vertical-shift family (Track 159 (5) with the pure-shift step) is the right tool to hold $s$ fixed while synchronizing the quotient. A shift of the face prices by a common quadratic or constant changes only the depth coordinate. The remaining profile shape can then be synchronized by the §3 cheap-crossing coupling, now *conditional on the depth*.

## 4. 1+1D stress test: exact spectrum and every claim checked

### 4.1 The exact Palm annulus chain

In 1+1D, $\alpha=1/2$ and $\beta_{1D}=1$, so the target is $\rho<b^{-2}$. Under the Palm law, $S_0$ consists of two independent $\mathrm{BES}^3(0)$ processes in $\pm x$ (Track 145 (1.5)), and $D$ is an independent two-sided Brownian motion. By the Markov property of $\mathrm{BES}^3$ (the **1D-only** radial Markov property), the inner law given $S$ on $|x|\ge r$ depends only on
$$
u_\pm=S(\pm r)/\sqrt r .
$$
One side is $|X|$ for a 3D Brownian motion, and $\tilde X(\tau)=X(e^\tau)e^{-\tau/2}$ is a stationary, reversible Ornstein–Uhlenbeck process. The inward step $r\mapsto r/b$ is the OU step over log-time $\log b$ run backwards. By reversibility it equals the forward step
$$
\tilde X'=b^{-1/2}\tilde X+(1-b^{-1})^{1/2}\xi,\qquad \xi\sim N(0,I_3),\quad u=|\tilde X| .
\tag{4.1}
$$
Hence $K$ is **self-adjoint** in $L^2(\chi_3)$, with eigenfunctions $L_j^{(1/2)}(u^2/2)$ and eigenvalues $b^{-j}$. The leading centered mode is $\varphi(u)=u^2-3$ with $K\varphi=b^{-1}\varphi$, matching the $(x^2-3)$ of Track 145 (1.5). For the two-sided $S$-sector, the state is $(u_+,u_-)=(|\tilde X_+|,|\tilde X_-|)$, and the even (reflection-invariant) sector has eigenvalues $b^{-(j+k)}$ on symmetrized products: $1;\ b^{-1}\ (\varphi(u_+)+\varphi(u_-));\ b^{-2}\ (\times2);\dots$ So $\sigma_2(T_n)=b^{-2n}=b^{-n(\beta+1)}$, and `PALM-FR(1)` holds with margin $\delta=1$.

**The scalar factor (Theorem 3.2 realized).** $R^2=u_+^2+u_-^2=|(\tilde X_+,\tilde X_-)|^2$ is the squared radius of a **6D** OU process. It is therefore an autonomous Markov chain, and by reversibility its adjoint is too: two-sided lumpability holds *exactly*. The leading even mode $\varphi(u_+)+\varphi(u_-)=R^2-6$ is a function of $R^2$. The complement $L^2_0(R^2)^\perp$ inside the even sector has top eigenvalue $b^{-2}$, attained at degree two by the $\chi_3\otimes\chi_3$-orthogonal combination
$$
-\tfrac{3}{10}(u_+^4+u_-^4)+u_+^2u_-^2\quad(+\text{lower order}).
$$
So $\theta_2=b^{-2}$, the scalar chain has $\sigma_2=b^{-2}$, and
$$
\rho_{\rm eff}=\sigma_1\sigma_2=b^{-1}\cdot b^{-2}=b^{-3}<b^{-2}.
$$

### 4.2 Numerical verification (`verify_track169.out`, $b=2$, grid of 500 points on $(0,8]$)

| Check | Result | Exact |
|---|---|---|
| Row mass of the discretized bridge kernel | $1-10^{-7}$ to $1$ | 1 |
| Self-adjointness $\lVert A-A^{\top}\rVert/\lVert A\rVert$ in $L^2(\chi_3)$ | $6.1\times10^{-16}$ | 0 (reversibility) |
| One-sided singular values | $1,\ 0.5,\ 0.25,\ 0.125,\ 0.0625,\ 0.03124$ | $b^{-k}$ |
| $K(u^2-3)/(u^2-3)$ | $0.5$ | $b^{-1}$ |
| Even deg $\le2$ polynomial spectrum (SymPy, exact) | $\{1,1/2,1/4\}$ | $b^{-(j+k)}$ |
| Radial ($R^2$) polynomials invariant; complement vector an eigenvector | yes; eigenvalue $1/4$ exactly | $\theta_2=b^{-2}$ |
| One-step even centered $\lVert\Lambda^2\rVert=\sigma_1\sigma_2$ | $0.125$ | $b^{-3}<b^{-2}=0.25$ |

### 4.3 The barrier, seen in 1+1D

The quantile coupling is $W_1$-optimal for every metric $|g(u)-g(v)|$ with $g$ monotone. The sup over pairs in $u\in(0.1,5)$ of the pair-contraction ratio gives:

| Pair metric | $\theta$ (best pair contraction) | Naive product $\rho=\theta^2$ | vs $b^{-2}=0.25$ |
|---|---|---|---|
| $|u-v|$ | $0.6782$ (tends to $b^{-1/2}=0.7071$ at large $u$) | $0.4599$ | fails |
| $|u^2-v^2|$ (mode coordinate) | $0.4989$ ($=b^{-1}$ up to $2\times10^{-3}$ discretization) | $0.2489$ | **exactly at threshold** |
| quotient metric with $s$ held fixed (Theorem 3.2) | $\theta_2=b^{-2}=0.25$ | $\rho_{\rm eff}=\theta_1\theta_2=0.125$ | **passes**, factor 2 margin |

The middle row is Theorem 2.1 in action. The best product weight sits on the threshold $b^{-2\beta}$ and cannot go below it.

### 4.4 Unweighted three-copy variation even in the exactly solvable case

We compute $a_3$ at a triple as $\tfrac16\int|\det K(x_i,y_j)|\,dy$:

| Triple $(u_1,u_2,u_3)$ | $(1,1.5,2)$ | $(0.5,1.5,3)$ | $(1,3,5)$ | $(1,4,7)$ |
|---|---|---|---|---|
| $a_3$ at the triple | $0.0144$ | $0.1515$ | $0.6124$ | $0.9069$ |

As the triple spreads, the rows become disjoint and $a_3\to1$. So even with an exact Markov scalar chain and Hilbert $\lVert\Lambda^2\rVert=b^{-3}$, the **essential supremum** $a_3$ equals $1$. This is the 1+1D shadow of Proposition 5.1 of Track 159, and it confirms independently that weighted/Hilbert criteria are *necessary*, not merely convenient.

### 4.5 What the 1+1D case uses that 2+1D lacks

1. **Radial Markov reduction.** The exterior is sufficient through two numbers $u_\pm$. In 2+1D the exterior is a whole profile, and Track 159 explicitly avoids any radial Markov assumption.
2. **Exact lumpability** of $R^2$, from rotation invariance of the 6D OU process. In 2+1D no exactly autonomous scalar is known.
3. **Independence of $S$ and $D$ under Palm.** In 1+1D, $D$ is an independent Brownian motion. Its even tests do carry a $D$-slope$^2$ mode at order $r^{-1}$, but it lives in a separate tensor factor. In 2+1D, Track 138 §5 notes that exchangeability does *not* make $D$ independent of $S$.

## 5. Passing to 2+1D: the exact obstacles

**5.1 No exact lumpable scalar.** The natural candidates in Option II are $s_A=r^{-\alpha}\times$ (the mean of $S$ on $|x|=r$) and $s_B=r^{-\alpha}\min_{|x|=r}S$; in Option I, the depth of the face pair at the winner. None is autonomous. The law of the next amplitude depends on the whole exterior shape. Proposition 3.1(ii) shows that the positive-cone (weight) method then **cannot** succeed with these coordinates. The correct quantitative replacement is the lumpability defect in (3.6),
$$
\varepsilon_k=\max\big(\lVert(I-\Pi_{\mathcal S})K_k\Pi_{\mathcal S}\rVert,\ \lVert\Pi_{\mathcal S}K_k(I-\Pi_{\mathcal S})\rVert\big)\quad\text{on }V_{k-1},
$$
which must satisfy $\kappa_k\big(\max(\sigma_2(A_k),\lVert D_k\rVert)+\varepsilon_k\big)<b^{-2\beta}$ after grouping. Nothing in Tracks 138/145/159 bounds $\varepsilon_k$. This is a genuinely new one-annulus estimate. It is, however, a *two-point* (covariance) estimate between an amplitude and the quotient, not a three-copy exchange estimate.

**5.2 The $S$–$D$ coupling and a possible second scalar.** On $O(2)$-invariant tests of the full pair $(H,G)$ there are **two** modes at order $b^{-n\beta}$: $\langle F,\sigma_S\rangle\Theta_S$ and the $D$-tilt Laplacian $\tfrac12\mathrm{tr}(H_F\widetilde Q_D)$ (Track 145 (1.2), $r_*^{(m=0)}=2$). Restricting to tests of the rotation class of $S$ alone removes the second mode only if $\Delta_{v_D}\phi_F(0)=0$ for every $S$-test $F$. In 1+1D this holds because $S$ and $D$ are independent under the Palm law. In 2+1D, Track 138 §5 records that exchangeability does not give this independence, and Track 159 after (21b) warns that "exchange symmetry alone does not remove a quadratic difference-profile mode". **Consequently `PALM-FR(1)` on $S$-tests requires one of the following:**

* (SD-0) a proof that the $D$-tilt Laplacian response of $S$-tests vanishes, i.e. second-order insensitivity of the $S$-law to a $D$-tilt; or
* (SD-2) the rank-**two** version. Deflate by the two-dimensional lumpable factor $(s,|v_D|^2)$, and replace $\Lambda^2$ by $\Lambda^3$ in Theorem 3.3. The threshold is then $\prod\kappa\varsigma\tau<b^{-3\beta}$, i.e. Track 138's $\eta_4<b^{-3\beta}$ in Hilbert form.

Theorem 3.2 extends verbatim to a finite-dimensional factor: block-diagonalize, and bound $\sigma_3$ by $\max(\sigma_3(A),\lVert D\rVert)$.

**5.3 Remote information.** The `response.tex` Theorem "cut" shows that distant half-lines are mutually singular even modulo affine functions, through fourth differences of the variance at growing separations. Any exterior state containing unbounded rays therefore carries information that is never forgotten in TV. In the present framework this is harmless: it lives in $V_k^\perp$, or in a $W$-discounted coordinate. It is exactly why the predictive subspaces $V_k$ (Theorem 3.3), rather than full states, are the right Hilbert carriers.

## 6. The calibration `(21c)`

### 6.1 (a) Lower bound: reduction to one covariance

**Proposition 6.1.** $\lVert T_nF_0\rVert_2=\sup_{\lVert G\rVert_{L^2(x_{r_n})}\le1}\mathrm{Cov}_\Pi(F_0,G)$. By dilation invariance of $\Pi$ (Track 159, Theorem 3.1), with $\varepsilon=2/r_n$,
$$
\lVert T_nF_0\rVert_2\ge c\,b^{-n\beta}\iff
\text{(CAL)}:\ \exists\,G_\varepsilon,\ \lVert G_\varepsilon\rVert_2\le1:\quad
\big|\mathrm{Cov}_\Pi\big(F_0^{(\varepsilon)},G_\varepsilon\big)\big|\ge c\,\varepsilon^{\beta},
$$
where $F_0^{(\varepsilon)}=F_0\big(\varepsilon^{-\alpha}S_0(\varepsilon\,\cdot)|_{B_1}\big)$ and $G_\varepsilon$ is measurable on the exterior of $B_1$.

*Proof.* The first identity is the duality between conditional expectation and covariance. The second is the scaling $x\mapsto x/r_n$ applied to both observations, under which $\Pi$ is invariant. $\square$

**1+1D (exact).** With $S=|X|$ for a 3D Brownian motion and $\mathrm{Cov}(X_\varepsilon^{i\,2},X_1^{i\,2})=2\varepsilon^2$,
$$
\mathrm{Cov}\big(S(\varepsilon)^2/\varepsilon,\ S(1)^2\big)=6\varepsilon=6\,\varepsilon^{\beta_{1D}} .
$$
A bounded version follows by clipping at a fixed level, with exponentially small loss. So (CAL) holds, with the natural pair *(inner amplitude, outer amplitude)*.

**2+1D (open, reduced).** The natural pair is $F_0=$ a clipped rotation-invariant amplitude of $S_0$ on $B_1$, and $G=$ the clipped rescaled mean of $S_0$ on $1\le|x|\le2$. Proving (CAL) requires a *second-order nondegeneracy*: the depth of the exterior must change the law of the inner amplitude at order $\varepsilon^\beta$, and not faster. Two remarks bound what is possible.

* An upper bound $O(\varepsilon^\beta)$ for $O(2)$-invariant tests follows from 6.2 below.
* No positive-association (FKG) property of $\Pi$ is available. Track 138 Proposition 6.2 shows that persistence plus unpinned mixing cannot force a nonzero pairing. So (CAL) is a genuinely Palm-level input. It is the scalar analogue of the nonvanishing of $\partial_tb_t$ in Track 159, Theorem 6.1.

### 6.2 (b) Upper bound $\lVert T_n\rVert_{\infty\to2}\le Cb^{-n\beta}$

**Proposition 6.2 (conditional).** Assume Track 145 (1.1) at rate $\Delta\ge\beta$ (equality **allowed**), with its $L^6$ tilt-moment bound and $C^2$-in-TV tilt regularity of $v\mapsto\mu_{\rm Palm}^{(v)}$. Then for $O(2)$-invariant bounded $F$, $\lVert T_nF\rVert_2\le C\lVert F\rVert_\infty b^{-n\beta}$.

*Proof.* Invariance kills the linear tilt term ($g_F=0$). The quadratic term is $O(\mathbb E\int|v|^2d\nu_{D,\lambda})=O(\lambda^{-2(1-\alpha)})=O(\lambda^{-\beta})$ in $L^2$ by Jensen and the $L^6$ bound. The $\Theta_S$ term is $O(\lambda^{-\beta})$, and the remainder is $O(\lambda^{-\Delta})$. $\square$

Thus (b) needs only the **critical-rate** version of (1.1), which is strictly weaker than the $>\beta$ version that would already imply `PALM-FR(1)` (Track 145, Theorem 1.1). In 1+1D it holds exactly: $\sigma_1(T_n)=b^{-n}$ on the $S$-sector by §4.1.

### 6.3 Supremum outside versus inside the moment

Write $\lVert T_n\rVert_{\infty\to2}=\sup_{|F|\le1}\lVert T_nF\rVert_2$ (supremum outside), and $\big(\mathbb E\lVert\mu(\cdot\mid x_{r_n})-\mu\rVert_{\rm TV}^2\big)^{1/2}$ (supremum inside, the form of Track 145 (1.1)). Always outside $\le$ inside.

**Proposition 6.3 (the gap is real).** For every $M$ there is a kernel with outside residual $\le\epsilon/\sqrt M$ and inside residual $\ge c\,\epsilon$.

*Proof.* Let the exterior be a uniform index $J\in\{1,\dots,M\}$, and let the conditional density be $1+\epsilon r_J$ with orthonormal Rademacher functions $r_J$. By Bessel, $\lVert TF\rVert_2^2=\epsilon^2M^{-1}\sum_J\langle r_J,F\rangle^2\le\epsilon^2\lVert F\rVert_2^2/M$, whereas each conditional TV equals $\epsilon\,\mathbb E|r_J|=\epsilon$. $\square$

Hence `(21c)` (supremum outside) does **not** by itself give Track 145 (1.1). The deflation framework does supply the inside form on the quotient, however. If the fiberwise couplings of Theorem 3.2 are TV couplings with uncoupling probability $\le C\theta_2^n$, then $\mathbb E\lVert\mu(\cdot\mid x_{r_n})-\mu(\cdot\mid s_n)\rVert_{\rm TV}\le C\theta_2^n$ *row by row*, since couplings bound each conditional law. The remaining term $\mu(\cdot\mid s_n)-\mu$ is a **one-dimensional** scalar-chain kernel. For such a kernel, the inside-supremum rank-1 expansion $\lVert K_s^n(s,\cdot)-\nu-\theta_1^n\psi_1(s)\sigma_1\rVert_{\rm TV}\le C(s)\,\sigma_2(A)^n$ follows from the eigenfunction expansion of the density, given $L^2$ control of $C(s)$. **So the coupling route on the quotient delivers the stronger, Track 145, form; the pure Hilbert route delivers only `(21c)`.**

## 7. The exact remaining inputs for Wall B (2+1D)

The obligation "find a weight $W$ with (21)" is replaced by the following list. Each item is a two-point or one-dimensional estimate.

| Input | Content | Type | Where to attack |
|---|---|---|---|
| (W1) quotient contraction | Fiberwise pair coupling, $\lVert D_k\rVert\le b^{-(\beta+\delta)}$ after grouping $m$ annuli, with $s$ held fixed | 2-copy | Option I: §3 cheap-crossing coupling of Track 159, run **conditionally on the depth**, plus two-parameter tilt + vertical shift (Track 159 (5)) |
| (W2) lumpability defect | $\varepsilon_k$ in (3.6) small after grouping | covariance | Option II, rooted comparison (12), smoothing Theorem 2.1 |
| (W3) scalar gap | $\sigma_2$ of the scalar amplitude chain $\le b^{-(\beta+\delta)}$ | 1-dimensional | monotone coupling of a real chain |
| (W4) one-step norm | $\kappa_k\le Cb^{-\beta}$ after grouping | 1-copy | consequence of (UP) on grouped steps |
| (CAL) | $|\mathrm{Cov}(F_0^{(\varepsilon)},G)|\ge c\varepsilon^\beta$ | 1 covariance | nondegeneracy of the depth response |
| (UP) | Track 145 (1.1) at the critical rate $\beta$ | conditional | Wall A via Track 159 §6 |
| (SD) | vanishing $D$-Laplacian response of $S$-tests, or the rank-2 version (SD-2) | structural | symmetry of $\Pi$ under $D$-tilts |

Given (W1)–(W4), (CAL), and (SD-0), Theorems 3.2–3.3 give `(21b)` with $\rho_{\rm eff}<b^{-2\beta}$ and `(21c)`. If additionally (W1) is realized by TV couplings, they give the inside-supremum form (Track 145 (1.1)).

## 8. Ledger

**Proved here, unconditionally.** Lemma 1.1 and (1.2) (exact bi-pair identity); Proposition 1.2 (sum-form obstruction); Proposition 3.1 (positive cone: fiber preservation is necessary and sufficient for weights); Theorem 3.2 (block diagonalization and fiberwise pair bound under exact lumpability); Theorem 3.3 (exterior-square deflation criterion with linear cross-feed); Proposition 6.1 (calibration $\Leftrightarrow$ (CAL)); Proposition 6.3 (outside/inside gap); every 1+1D statement in §4 and §6.1.

**Proved conditionally.** Theorem 2.1 (Product-Weight Barrier), given calibration (a) and non-concentration. Both hold in 1+1D, where the barrier is attained exactly. Proposition 6.2, given Track 145 (1.1) at rate $\beta$ with its regularity hypotheses.

**Sharp obstructions.** Product weights cannot verify `(21)` strictly; any full-profile coupling (Track 159 §3) is capped at the threshold; the unweighted $a_3$ is $1$ even in the solvable 1+1D chain; positive cross-feed defeats every weight; the $S$-sector can carry a second scalar at order $\beta$ in 2+1D unless (SD-0) holds.

**Not claimed.** No 2+1D verification of (W1)–(W4), (CAL), (UP) or (SD). No proof of `PALM-FR(1)` in 2+1D. No numerical estimate for the 2+1D FPP landscape. The threshold at $b=2$ is $2^{-22/9}\approx0.1837$.

## Appendix: reproducibility

`track169/verify_track169.py` (single core, under one minute; output in `track169/verify_track169.out`):

1. Discretizes the $\mathrm{BES}^3$ bridge inward kernel $u\mapsto u'$ for $b=2$ on 500 points.
2. Checks row masses, self-adjointness in $L^2(\chi_3)$ and the singular values $b^{-k}$.
3. Computes optimal 1D pair-coupling ratios for the metrics $|u-v|$ and $|u^2-v^2|$.
4. Evaluates $a_3=\tfrac16\int|\det K(x_i,y_j)|$ on four triples.
5. Verifies with exact SymPy algebra on even polynomials in $(u_+^2,u_-^2)$ of degree $\le2$ that the spectrum is $\{1,\tfrac12,\tfrac14\}$, that the $R^2$-polynomials are invariant, and that the orthogonal complement vector is an eigenvector with eigenvalue exactly $\tfrac14$.
