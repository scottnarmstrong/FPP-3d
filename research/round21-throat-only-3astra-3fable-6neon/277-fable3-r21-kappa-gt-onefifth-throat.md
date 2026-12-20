# Track 277 (Front 3, Fable #3, Round 21) — Direct attack on $\kappa_- > 1/5$: the cut-plane throat

## 0. Verdict

**No proof of $\kappa_->1/5$ was found.** The attack hit a hard wall, isolated in Section 5 as one inequality, $(\star)$.

What this report does contain:

1. A self-contained *replica calculus* for the scalar cut plane (Lemmas 1–7): exact pointwise identities and order constraints that hold because the cut state is a single scalar on $\mathbb{R}^2$, with complete proofs. The identities (Lemmas 1–4) fail for the $3{+}1$D cylindrical projection (explicit counterexample in Section 2.8), and in Lemmas 5–6 the potential $D$ stops being a function of the futures alone.
2. Three exact collision inequalities (Proposition 8, Theorem 9, Proposition 10), with complete proofs, which locate the wall $D_2=d_\perp/2$ from three independent sides: a Palm (three-replica) bound, a sharp two-valley inequality with constant $8/9$, and an entropy identity.
3. Evidence that the wall cannot be derived, let alone beaten, from the abstract axioms (independent halves, scalar cut state, symmetry, isotropy): explicit models satisfying them sit above it, on it and below it (Section 4). In $d_\perp=1$ the equality $D_2=1/2$ is the cone-angle value $\arccos(-1/2)=2\pi/3$ and is destroyed by any asymmetric Brownian split.
4. The single sharpest missing inequality $(\star)$, a proof that it implies the target, the conditions it forces (necessary conditions, proved), and its margins (Section 5).
5. A short list of the routes that were tried and why each one stops (Section 6).

**Inherited inputs, not re-verified here.** The collision law, the bound $\kappa_-\ge 1/5$, and the equivalence between $\kappa_->1/5$ and the cut-plane collision bound are taken from the task's base foundation. I did not re-prove them. During the read-only look at the archive I did not locate an unconditional proof of $\kappa_-\ge 1/5$; several earlier notes say explicitly that they do not have one. Nothing proved in Sections 2–3 uses these inputs; they enter only in Section 5, and every use is marked.

**Numerics.** Three single-core scripts (Section 7) check every identity below to machine precision and run one surrogate experiment. The surrogate experiment is about Gaussian stand-in profiles, not about FPP, and is labelled as such wherever it is quoted.

---

## 1. Setting and notation

**Abstract cut-plane model.** $d=d_\perp$ is the dimension of the cut plane ($d=2$ for 3D FPP). The *past* $H$ and the *future* $G$ are independent random continuous functions $\mathbb{R}^d\to\mathbb{R}$, and

$$F=H+G,\qquad T=\min_{x\in\mathbb{R}^d}F(x),\qquad Y=\mathrm{argmin}\,F .$$

Standing assumptions: almost surely $F$ has compact sublevel sets (confinement) and a unique minimizer, and $T\in L^2$. For FPP, $H(x)$ is the passage time from the starting point to the cut point $x$ and $G(x)$ is the passage time from $x$ to the endpoint; they are functions of the noise on the two sides of the cut. The statement that the passage time through $x$ is the *sum* $H(x)+G(x)$ of one number from each side is the **scalar cut-state** property. In the cylindrical projection of $3{+}1$D the cut state is $(x,z)$ with a hidden coordinate $z$, and the projected landscape is $\tilde F(x)=\min_z\big(H(x,z)+G(x,z)\big)$, which is not a sum.

**Replicas.** $H_1,H_2,\dots$ are i.i.d. copies of $H$, and $G_1,G_2,\dots$ are i.i.d. copies of $G$, all independent. For each pair,

$$F_{ij}=H_i+G_j,\qquad T_{ij}=\min F_{ij},\qquad Y_{ij}=\mathrm{argmin}\,F_{ij},\qquad g_{ij}=F_{ij}-T_{ij}\ \ge 0 .$$

So $g_{ij}(x)$ is the extra cost paid by geodesic $(i,j)$ if it is forced through the cut point $x$, and $g_{ij}(x)=0$ exactly at $x=Y_{ij}$.

**Cells.** Fix $r\in(0,1]$ and a partition $\mathcal{C}_r$ of $\mathbb{R}^d$ into half-open cubes of side $r$. For a cell $c$:

$$f_c(H,G)=\mathbf{1}\{Y(H,G)\in c\},\qquad \mu_c(H)=\mathbb{E}[f_c\mid H],\qquad \nu_c(G)=\mathbb{E}[f_c\mid G],\qquad \epsilon_c=\mathbb{E}f_c .$$

$\mu_c(H)$ is the probability that a fresh future sends the cut point into $c$; I call it the strength with which the past *pins* $c$. The three collision probabilities are

$$P_R(r)=\sum_c\mathbb{E}[\mu_c^2]=\mathbb{P}(Y_{11},Y_{12}\text{ in one cell}),\quad P_C(r)=\sum_c\mathbb{E}[\nu_c^2]=\mathbb{P}(Y_{11},Y_{21}\text{ in one cell}),\quad p_0(r)=\sum_c\epsilon_c^2=\mathbb{P}(Y_{11},Y_{22}\text{ in one cell}).$$

$P_R$ shares the past, $P_C$ shares the future, $p_0$ shares nothing. With $|\cdot|_\infty$ the sup norm,

$$P_R(r)\ \le\ \mathbb{P}(|Y_{11}-Y_{12}|_\infty\le r)\ \le\ 3^d\,P_R(r), \tag{1.1}$$

the right inequality because $|Y_{11}-Y_{12}|_\infty\le r$ puts the two points in equal or adjacent cells and $\mathbb{E}[\mu_c\mu_{c'}]\le\frac12(\mathbb{E}\mu_c^2+\mathbb{E}\mu_{c'}^2)$.

**Inherited inputs (task base foundation; used only in Section 5).**

- (B1) Collision law: $\mathbb{P}(|Y_{11}-Y_{12}|\le r)\asymp r^2/a(r)^3$, with $a(r)$ the profile fluctuation at transverse scale $r$.
- (B2) $\kappa_-\ge 1/5$.
- (B3) $\kappa_->1/5$ is equivalent to $\mathbb{P}(|Y_{11}-Y_{12}|\le r)\ge c\,r^{1-\varepsilon}$ uniformly over the rescaled profile class $\mathcal{R}$.
- (B4) Time reflection at the midpoint cut exchanges $H$ and $G$ in law, so $P_R=P_C$ there.

---

## 2. Replica calculus of the scalar cut plane

All statements in this section are deterministic: they hold for every realization of $H_1,H_2,G_1,G_2$ for which the four minimizers exist and are unique.

### 2.1 Lemma 1 (rank-one identity)

$$F_{11}+F_{22}=F_{12}+F_{21}\qquad\text{pointwise on }\mathbb{R}^d .$$

*Proof.* Both sides equal $H_1+H_2+G_1+G_2$. $\square$

This is the whole content of the scalar cut-state property at the level of four replicas: at a common cut point, tails can be swapped at no cost.

### 2.2 Lemma 2 (gap identity, rendezvous costs)

Put

$$\Delta=T_{12}+T_{21}-T_{11}-T_{22},\qquad m_\parallel=\min_x\big(g_{11}+g_{22}\big)(x),\qquad m_\times=\min_x\big(g_{12}+g_{21}\big)(x).$$

$m_\parallel$ is the least total extra cost for making the two independent geodesics $(1,1)$ and $(2,2)$ pass through a common cut point (their *rendezvous cost*); $m_\times$ is the same for $(1,2)$ and $(2,1)$. Then:

1. $g_{12}+g_{21}=g_{11}+g_{22}-\Delta$ pointwise.
2. $\Delta=m_\parallel-m_\times$.
3. $m_\parallel=0$ if and only if $Y_{11}=Y_{22}$; $m_\times=0$ if and only if $Y_{12}=Y_{21}$.
4. $-\min\big(g_{21}(Y_{12}),\,g_{12}(Y_{21})\big)\ \le\ \Delta\ \le\ \min\big(g_{22}(Y_{11}),\,g_{11}(Y_{22})\big)$.

*Proof.* (1) Subtract $T_{12}+T_{21}$ from the right side of Lemma 1 and $T_{11}+T_{22}$ from the left; the difference of the constants is $\Delta$. (2) Take the minimum over $x$ in (1). (3) $g_{11}+g_{22}$ is continuous, nonnegative, and has compact sublevel sets, so its minimum is attained. It vanishes at $x$ exactly when $g_{11}(x)=g_{22}(x)=0$, that is $x=Y_{11}=Y_{22}$ by uniqueness. The other case is identical. (4) Evaluate (1) at $x=Y_{11}$: $g_{12}(Y_{11})+g_{21}(Y_{11})=g_{22}(Y_{11})-\Delta$, and the left side is nonnegative, so $\Delta\le g_{22}(Y_{11})$; evaluating at $Y_{22}$ gives $\Delta\le g_{11}(Y_{22})$. Evaluating at $Y_{12}$ and $Y_{21}$ gives the lower bounds. $\square$

### 2.3 Lemma 3 (rigidity: no alternating rectangle)

If $Y_{11}=Y_{22}$ and $Y_{12}=Y_{21}$, then all four cut points coincide.

More generally, for $k$ pasts and $k$ futures: if $Y_{ii}=y$ for all $i\le k$, then for every permutation $\pi$ of $\{1,\dots,k\}$

$$\sum_i T_{i\pi(i)}\ \le\ \sum_i T_{ii},$$

with equality if and only if $Y_{i\pi(i)}=y$ for all $i$.

*Proof.* For any $\pi$, $\sum_iF_{i\pi(i)}=\sum_iH_i+\sum_iG_i=\sum_iF_{ii}$ pointwise (Lemma 1 for $k$ replicas). Evaluate at $y$: $\sum_iT_{i\pi(i)}\le\sum_iF_{i\pi(i)}(y)=\sum_iF_{ii}(y)=\sum_iT_{ii}$. Equality holds if and only if $F_{i\pi(i)}(y)=T_{i\pi(i)}$ for every $i$, that is $y=Y_{i\pi(i)}$ by uniqueness. For $k=2$ and $\pi$ the transposition: $Y_{11}=Y_{22}$ gives $T_{12}+T_{21}\le T_{11}+T_{22}$, and $Y_{12}=Y_{21}$ gives the reverse inequality by the same argument applied to the other diagonal; so equality holds and the four points coincide. $\square$

In words: a monochromatic diagonal of the array $(Y_{ij})$ is a maximum-weight assignment for the weights $(T_{ij})$, and two different colours cannot both fill a generalized diagonal. In operator form, with $f_x$ the kernel $\mathbf{1}\{Y(H,G)=x\}$: $\mathbb{E}\big[f_x(H_1,G_1)f_{x'}(H_1,G_2)f_x(H_2,G_2)f_{x'}(H_2,G_1)\big]=0$ for $x\ne x'$.

### 2.4 Lemma 4 (cross-gap identity and additivity of rerouting costs)

Define the six pairwise mutual rerouting costs

$$\Gamma_\parallel=g_{11}(Y_{22})+g_{22}(Y_{11}),\qquad \Gamma_\times=g_{12}(Y_{21})+g_{21}(Y_{12}),$$

$$\Gamma_{H_1}=g_{11}(Y_{12})+g_{12}(Y_{11}),\quad \Gamma_{H_2}=g_{21}(Y_{22})+g_{22}(Y_{21}),\quad \Gamma_{G_1}=g_{11}(Y_{21})+g_{21}(Y_{11}),\quad \Gamma_{G_2}=g_{12}(Y_{22})+g_{22}(Y_{12}).$$

The first two belong to the pairs sharing nothing, the last four to the pairs sharing one half. Then

$$\Gamma_\parallel+\Gamma_\times=\Gamma_{H_1}+\Gamma_{H_2}+\Gamma_{G_1}+\Gamma_{G_2}. \tag{2.1}$$

Consequently, whenever the expectations are finite,

$$\mathbb{E}\,g_{11}(Y_{22})=\mathbb{E}\,g_{11}(Y_{12})+\mathbb{E}\,g_{11}(Y_{21}). \tag{2.2}$$

*Proof.* Evaluate Lemma 2(1) at the four cut points:

$$g_{12}(Y_{11})+g_{21}(Y_{11})=g_{22}(Y_{11})-\Delta,\qquad g_{12}(Y_{22})+g_{21}(Y_{22})=g_{11}(Y_{22})-\Delta,$$

$$g_{21}(Y_{12})=g_{11}(Y_{12})+g_{22}(Y_{12})-\Delta,\qquad g_{12}(Y_{21})=g_{11}(Y_{21})+g_{22}(Y_{21})-\Delta .$$

The sum of the first two reads $A=\Gamma_\parallel-2\Delta$ with $A=g_{12}(Y_{11})+g_{21}(Y_{11})+g_{12}(Y_{22})+g_{21}(Y_{22})$. The sum of the last two reads $\Gamma_\times=B-2\Delta$ with $B=g_{11}(Y_{12})+g_{22}(Y_{12})+g_{11}(Y_{21})+g_{22}(Y_{21})$. The right side of (2.1) is exactly $A+B=(\Gamma_\parallel-2\Delta)+(\Gamma_\times+2\Delta)$. For (2.2): by exchangeability of the replicas, $\mathbb{E}\Gamma_\parallel=\mathbb{E}\Gamma_\times=2\,\mathbb{E}g_{11}(Y_{22})$, $\mathbb{E}\Gamma_{H_1}=\mathbb{E}\Gamma_{H_2}=2\,\mathbb{E}g_{11}(Y_{12})$ and $\mathbb{E}\Gamma_{G_1}=\mathbb{E}\Gamma_{G_2}=2\,\mathbb{E}g_{11}(Y_{21})$; insert in (2.1). $\square$

(2.2) says: the mean cost of rerouting a geodesic through the cut point of a fully independent geodesic is exactly the sum of the mean costs of rerouting it through the cut points of the two geodesics that share one half with it. Directly, with $m_G(x)=\mathbb{E}G(x)$: $\mathbb{E}g_{11}(Y_{12})=\mathbb{E}[m_G(Y)-G(Y)]$, the mean depth of the future profile below its mean at the cut point.

### 2.5 Lemma 5 (sandwich, potential order, and the Afriat characterization)

Let one past $H$ be shared by futures $G_1,\dots,G_k$, with $F_i=H+G_i$, $T_i=\min F_i$, $Y_i=\mathrm{argmin}\,F_i$, $g_i=F_i-T_i$, and let $D=G_1-G_2$ (a function of the futures only).

1. (Sandwich) $D(Y_1)\le T_1-T_2\le D(Y_2)$.
2. (The shared rerouting cost does not see the past) $g_1(Y_2)+g_2(Y_1)=D(Y_2)-D(Y_1)\ \ge 0$, with equality if and only if $Y_1=Y_2$.
3. (Cyclic monotonicity) For every permutation $\pi$: $\sum_iG_i(Y_{\pi(i)})\ge\sum_iG_i(Y_i)$.
4. (Converse) Let $G_1,\dots,G_k$ be functions and $y_1,\dots,y_k$ points such that $\sum_{i\in C}G_i(y_{\sigma(i)})\ge\sum_{i\in C}G_i(y_i)$ for every cyclic permutation $\sigma$ of every subset $C\subset\{1,\dots,k\}$. Then there is a function $H$ on $\{y_1,\dots,y_k\}$ with $H(y_j)+G_i(y_j)\ge H(y_i)+G_i(y_i)$ for all $i,j$; that is, a common past for which each $y_i$ is optimal for the future $G_i$ among the $y$'s.

*Proof.* (1) $T_1\le F_1(Y_2)=F_2(Y_2)+D(Y_2)=T_2+D(Y_2)$, and $T_2\le F_2(Y_1)=T_1-D(Y_1)$. (2) $g_1(Y_2)+g_2(Y_1)=[F_1(Y_2)-F_1(Y_1)]+[F_2(Y_1)-F_2(Y_2)]$; the terms $H(Y_2)-H(Y_1)$ and $H(Y_1)-H(Y_2)$ cancel, leaving $G_1(Y_2)-G_1(Y_1)+G_2(Y_1)-G_2(Y_2)$. Each $g$ is nonnegative and vanishes only at its own minimizer. (3) $\sum_i\big[H(Y_{\pi(i)})+G_i(Y_{\pi(i)})\big]\ge\sum_iT_i=\sum_i\big[H(Y_i)+G_i(Y_i)\big]$, and $\sum_iH(Y_{\pi(i)})=\sum_iH(Y_i)$. (4) Put $w(i\to j)=G_i(y_j)-G_i(y_i)$ on the complete directed graph on $\{1,\dots,k\}$. The hypothesis says every directed cycle has nonnegative weight, so $u_j:=\min\{\text{weight of a directed path ending at }j\}$ (the empty path has weight $0$) is finite and satisfies $u_j\le u_i+w(i\to j)$. Set $H(y_j)=-u_j$. This is well defined when $y_i=y_j$ as points, because then $w(i\to j)=w(j\to i)=0$ gives $u_i=u_j$. The inequality $u_j\le u_i+w(i\to j)$ is exactly $H(y_j)+G_i(y_j)\ge H(y_i)+G_i(y_i)$. $\square$

So, conditionally on the futures, the past can move the $k$-tuple $(Y_1,\dots,Y_k)$ anywhere inside the cyclically monotone set and nowhere else. For $k=2$: the cut point of future $1$ always lies at a lower value of the potential $D=G_1-G_2$ than the cut point of future $2$.

### 2.6 Lemma 6 (cone-point and parametric forms of collision)

For the pair sharing $H$, put $S=F_1+F_2=2H+G_1+G_2$ and $D=F_1-F_2=G_1-G_2$, and $m(\theta)=\min_x\big(S+\theta D\big)(x)$ for $\theta\in[-1,1]$.

1. $Y_1=Y_2=y$ if and only if $S(x)-S(y)\ \ge\ |D(x)-D(y)|$ for all $x$.
2. $m$ is concave, $m(1)=2T_1$, $m(-1)=2T_2$, $m(0)=\min(F_1+F_2)$, and
$$Y_1=Y_2\iff \min(F_1+F_2)=T_1+T_2\iff m\text{ is affine on }[-1,1].$$
3. $D$ is conditionally symmetric given $(H,\,G_1+G_2)$: $(S,D)$ and $(S,-D)$ have the same law. If $G$ is Gaussian, $D$ is independent of $S$.

*Proof.* (1) $F_1=\frac12(S+D)$ and $F_2=\frac12(S-D)$, so $y$ minimizes both if and only if $(S(x)-S(y))\pm(D(x)-D(y))\ge0$ for all $x$. (2) $m$ is a minimum of affine functions of $\theta$. Always $\min(F_1+F_2)\ge T_1+T_2$. If $Y_1=Y_2=y$ then $(F_1+F_2)(y)=T_1+T_2$, so equality holds. Conversely if a point $x^*$ has $(F_1+F_2)(x^*)=T_1+T_2$ then $F_1(x^*)=T_1$ and $F_2(x^*)=T_2$, so $x^*=Y_1=Y_2$. A concave function with $m(0)=\frac12(m(1)+m(-1))$ is affine on $[-1,1]$. (3) Exchanging $G_1$ and $G_2$ preserves the joint law, fixes $H$ and $G_1+G_2$, and maps $D$ to $-D$. For jointly Gaussian $(G_1,G_2)$, $G_1+G_2$ and $G_1-G_2$ are uncorrelated, hence independent. $\square$

So a collision is a *two-sided cone point* of the pair field $(S,D):\mathbb{R}^d\to\mathbb{R}^2$: a point whose image is the apex of the cone $\{s\ge|\delta|\}$ containing the whole image. When the increments of $H$ and $G$ have the same variance $\gamma$, the increments of $S$ and $D$ have variances $6\gamma$ and $2\gamma$, so in standardized coordinates the cone is $\{u\ge|v|/\sqrt3\}$, of opening angle $2\pi/3$, in every dimension and at every roughness. The scalar cut state enters through (3): the difference field $D$ carries no information about the shared past. For the projected landscape $\tilde F_1-\tilde F_2$ still depends on $H$.

### 2.7 Lemma 7 (interaction variance)

Let $V_1=\mathrm{Var}(\mathbb{E}[T\mid H])$, $V_2=\mathrm{Var}(\mathbb{E}[T\mid G])$, and $V_{12}=\mathrm{Var}(T)-V_1-V_2\ge0$. Then

$$V_1=\mathrm{Cov}(T_{11},T_{12}),\qquad V_2=\mathrm{Cov}(T_{11},T_{21}),\qquad \mathbb{E}\Delta=0,\qquad \mathbb{E}\Delta^2=4V_{12},$$

$\Delta$ has a symmetric law, and

$$V_{12}=\tfrac12\Big(\mathrm{Var}(m_\parallel)-\mathrm{Cov}(m_\parallel,m_\times)\Big).$$

*Proof.* Write the two-block Hoeffding decomposition $T(H,G)=\mathbb{E}T+\varphi(H)+\psi(G)+W(H,G)$ with $\mathbb{E}[W\mid H]=\mathbb{E}[W\mid G]=0$; then $V_1=\mathrm{Var}(\varphi)$, $V_2=\mathrm{Var}(\psi)$, $V_{12}=\mathbb{E}W^2$. Conditionally on $H_1$, $T_{11}$ and $T_{12}$ are independent with common conditional mean $\mathbb{E}T+\varphi(H_1)$, so $\mathrm{Cov}(T_{11},T_{12})=\mathrm{Var}(\varphi)$; likewise for $V_2$. In $\Delta$ the terms $\varphi,\psi$ cancel: $\Delta=W_{12}+W_{21}-W_{11}-W_{22}$ with $W_{ij}=W(H_i,G_j)$. Two of these sharing an index are conditionally independent with conditional mean zero given the shared half, and two sharing no index are independent, so the four are orthogonal and $\mathbb{E}\Delta^2=4\,\mathbb{E}W^2$. Exchanging $G_1$ and $G_2$ maps $\Delta$ to $-\Delta$. Finally $\Delta=m_\parallel-m_\times$ (Lemma 2), the two terms have the same law, and $\mathbb{E}\Delta=0$, so $\mathbb{E}\Delta^2=2\mathrm{Var}(m_\parallel)-2\mathrm{Cov}(m_\parallel,m_\times)$. $\square$

So the non-additive part of the passage time across the cut is exactly the mismatch between the two rendezvous costs of a four-replica array, and by Lemma 2(3)–(4) it vanishes on full coincidence and has a forced sign on each partial one: $\Delta\le0$ on $\{Y_{11}=Y_{22}\}$ and $\Delta\ge0$ on $\{Y_{12}=Y_{21}\}$.

### 2.8 The projection breaks the calculus

Take two cut points $x,x'$ and a hidden coordinate $z\in\{1,2\}$, with $\tilde Y(H,G)=\mathrm{argmin}_x\min_z(H+G)(x,z)$ and

| | $(x,1)$ | $(x,2)$ | $(x',1)$ | $(x',2)$ |
|---|---|---|---|---|
| $H_1$ | 0 | 10 | 10 | 0 |
| $H_2$ | 10 | 0 | 0 | 10 |
| $G_1$ | 0 | 1 | 0 | 1 |
| $G_2$ | 1 | 0 | 1 | 0 |

Then $\tilde F_{11}(x)=0<\tilde F_{11}(x')=1$, $\tilde F_{22}(x)=0<\tilde F_{22}(x')=1$, $\tilde F_{12}(x')=0<\tilde F_{12}(x)=1$, $\tilde F_{21}(x')=0<\tilde F_{21}(x)=1$. So $\tilde Y_{11}=\tilde Y_{22}=x$ and $\tilde Y_{12}=\tilde Y_{21}=x'\neq x$: an alternating rectangle, forbidden by Lemma 3. Also $\tilde F_{11}+\tilde F_{22}=(0,2)$ while $\tilde F_{12}+\tilde F_{21}=(2,0)$ on $(x,x')$, so Lemma 1 fails. In the random test of Section 7, alternating rectangles have frequency exactly $0$ for a scalar cut state and about $11\%$ of the doubly monochromatic rectangles for a hidden coordinate with three values.

---

## 3. Three exact collision inequalities

### 3.1 Proposition 8 (Palm bound: the two halves cannot both pin)

Let $c(Y)$ denote the cell containing the realized cut point $Y=Y(H,G)$. Then

$$\mathbb{E}\big[\mu_{c(Y)}(H)\big]=P_R,\qquad \mathbb{E}\big[\nu_{c(Y)}(G)\big]=P_C,\qquad \mathbb{E}\big[\mu_{c(Y)}(H)\,\nu_{c(Y)}(G)\big]\ \le\ p_0 ,$$

and therefore

$$\mathrm{Cov}\big(\mu_{c(Y)}(H),\ \nu_{c(Y)}(G)\big)\ \le\ p_0-P_RP_C. \tag{3.1}$$

Also $p_0\le\min(P_R,P_C)$.

*Proof.* $\mathbb{E}[\mu_{c(Y)}(H)]=\sum_c\mathbb{E}[f_c\,\mu_c(H)]=\sum_c\mathbb{E}\big[\mu_c(H)\,\mathbb{E}[f_c\mid H]\big]=\sum_c\mathbb{E}\mu_c^2$, and likewise for $\nu$. For the product,

$$\mathbb{E}\big[f_c(H,G)\mu_c(H)\nu_c(G)\big]=\mathbb{E}\big[f_c(H_1,G_1)f_c(H_1,G_2)f_c(H_2,G_1)\big]\ \le\ \mathbb{E}\big[f_c(H_1,G_2)f_c(H_2,G_1)\big]=\epsilon_c^2,$$

because $f_c\le1$ and the pairs $(H_1,G_2)$, $(H_2,G_1)$ are independent. Sum over $c$. Finally $\epsilon_c^2=(\mathbb{E}\mu_c)^2\le\mathbb{E}\mu_c^2$. $\square$

Proposition 8 uses no structure at all (it holds for the projection too). Its role is to turn the target into a statement about sign: whenever $P_RP_C>p_0$, the pinning strength of the past and the pinning strength of the future, both evaluated at the realized cut point, are negatively correlated. In the product model of Section 4.1 the bound is an equality and the covariance is zero.

### 3.2 Theorem 9 (two-valley inequality, sharp constant $8/9$)

Let $X$ and $Y$ be independent real random variables with arbitrary laws, and $X',Y'$ independent copies. Put

$$\epsilon=\mathbb{P}(Y\le X),\qquad A=\mathbb{P}(Y\le X,\ Y'\le X),\qquad B=\mathbb{P}(Y\le X,\ Y\le X').$$

Then

$$A\cdot B\ \ge\ \tfrac89\,\epsilon^3 ,$$

and the constant is attained.

*Proof.* Let $Q$ be the quantile function of $Y$, so $Y=Q(V)$ with $V$ uniform on $(0,1)$, and let $\Lambda(v)=\mathbb{P}(X\ge Q(v))$ for $v\in(0,1)$. Then $\epsilon=\int_0^1\Lambda$ and $B=\mathbb{E}\big[\mathbb{P}(X\ge Y\mid Y)^2\big]=\int_0^1\Lambda^2$. For $A$: $\mathbb{P}(Y\le X\mid X)=\mathrm{Leb}\{v:Q(v)\le X\}$, so

$$A=\int_0^1\!\!\int_0^1\mathbb{P}\big(X\ge\max(Q(v),Q(v'))\big)\,dv\,dv'=\int_0^1\!\!\int_0^1\Lambda(\max(v,v'))\,dv\,dv'=2\int_0^1v\,\Lambda(v)\,dv,$$

using that $Q$ is nondecreasing. Now fix $c>0$. By Cauchy–Schwarz,

$$c\,\epsilon-\tfrac12A=\int_0^1(c-v)\Lambda(v)\,dv\ \le\ \int_0^1(c-v)_+\Lambda(v)\,dv\ \le\ \Big(\int_0^\infty(c-v)_+^2dv\Big)^{1/2}B^{1/2}=\Big(\frac{c^3B}{3}\Big)^{1/2}.$$

Choose $c=4\epsilon^2/(3B)$. Then $(c^3B/3)^{1/2}=c\,(cB/3)^{1/2}=\tfrac23c\,\epsilon$, so $\tfrac12A\ge\tfrac13c\,\epsilon=4\epsilon^3/(9B)$. Equality holds when $\Lambda(v)=(c-v)_+$ with $c\le1$, for example $X$ uniform on $[0,1]$ and $Y$ uniform on $[1-c,2-c]$: then $A=B=c^3/3$ and $\epsilon=c^2/2$. $\square$

**Corollary 9a (additive competitor gives a wall-type inequality).** Suppose that for every cell $c$ there are functionals $\varphi_c(H)$, $\psi_c(G)$ with $\{Y\in c\}=\{\psi_c(G)\le\varphi_c(H)\}$ almost surely. Then

$$P_R\,P_C\ \ge\ \tfrac89\Big(\sum_c\epsilon_c^{3/2}\Big)^2\ \ge\ \tfrac89\,\frac{p_0^2}{\max_c\epsilon_c}.$$

In particular if $\epsilon_c\le C\,p_0$ for all $c$ (annealed cut-point law spread evenly over its bulk), then $P_RP_C\ge\frac{8}{9C}\,p_0$.

*Proof.* Theorem 9 with $X=\varphi_c(H)$, $Y=\psi_c(G)$ gives $\mathbb{E}[\mu_c^2]\,\mathbb{E}[\nu_c^2]\ge\frac89\epsilon_c^3$. By Cauchy–Schwarz $\big(\sum_c\mathbb{E}\mu_c^2\big)\big(\sum_c\mathbb{E}\nu_c^2\big)\ge\big(\sum_c(\mathbb{E}\mu_c^2\,\mathbb{E}\nu_c^2)^{1/2}\big)^2$, and $p_0=\sum_c\epsilon_c^{3/2}\epsilon_c^{1/2}\le(\max_c\epsilon_c)^{1/2}\sum_c\epsilon_c^{3/2}$. $\square$

The hypothesis holds when a cell competes against one alternative valley: $c$ beats $c'$ if and only if $G(c)-G(c')\le H(c')-H(c)$. More generally it holds when the competitor cost $\min_{x\notin c}(H+G)-\min_{x\in c}(H+G)$ splits as $\varphi(H)-\psi(G)$.

**The hypothesis cannot be dropped.** Two examples, both with a scalar cut state:

- *Band.* Three points $c,c_-,c_+$ with $H(c)=G(c)=0$, $H(c_-)=X$, $H(c_+)=1-X$, $G(c_-)=Y$, $G(c_+)=1-Y$, and $X,Y$ uniform on $[-L,L]$. Then $c$ wins if and only if $0<X+Y<2$, so $\mu_c\approx\nu_c\approx\epsilon_c\approx 1/L$ and $\mathbb{E}\mu_c^2\cdot\mathbb{E}\nu_c^2\asymp\epsilon_c^4$.
- *Many independent competitors.* If $c$ wins when $n$ independent threshold events all occur, the ratio $\mathbb{E}\mu_c^2\,\mathbb{E}\nu_c^2/\epsilon_c^3$ is the product of the $n$ ratios. For $n$ fair-coin thresholds it equals $(25/27)^n$.

So the wall-type inequality is a theorem for two-valley competition and is false in general for multi-valley competition. What decides the direction of the deviation is the non-additive part of the competitor cost, and nothing proved here controls it.

**What Theorem 9 says about beating the wall.** In the two-valley picture $\Lambda$ is the tail of the pinning strength, $\Lambda(v)=\mathbb{P}(\mu_c\ge v)$, and $\nu_c$ has the law of $\Lambda(V)$. Equality holds for the ramp $\Lambda(v)=(c-v)_+$ with $c=(2\epsilon_c)^{1/2}$: with probability $c$ the pinning strength is uniform on $[0,c]$, and otherwise it is zero. Any tail profile that puts mass at $v\gg\epsilon_c^{1/2}$, for instance $\Lambda(v)=\min(1,\epsilon/v)$ up to logarithms, gives $AB/\epsilon^3\to\infty$. Beating the wall is a statement about a heavy upper tail of one-sided pinning.

### 3.3 Proposition 10 (entropy identity and bound)

Let $Y_r=c(Y)$ be the cell of the cut point and assume its entropy $\mathsf{H}(Y_r)$ is finite. Write $\mathsf{I}$ for mutual information. Then

1. $\mathsf{H}(Y_r)=\mathsf{I}(Y_r;H)+\mathsf{I}(Y_r;G)+\mathsf{I}(H;G\mid Y_r)$.
2. $P_R\ge\exp\big(-\mathsf{H}(Y_r\mid H)\big)$ and $P_C\ge\exp\big(-\mathsf{H}(Y_r\mid G)\big)$.
3. $P_R\,P_C\ \ge\ \exp\big(-\mathsf{H}(Y_r)\big)\cdot\exp\big(-\mathsf{I}(H;G\mid Y_r)\big)$.

*Proof.* (1) $Y_r$ is a function of $(H,G)$ with finite entropy, so $\mathsf{I}(Y_r;(H,G))=\mathsf{H}(Y_r)$. The chain rule gives $\mathsf{I}(Y_r;(H,G))=\mathsf{I}(Y_r;H)+\mathsf{I}(Y_r;G\mid H)$. Expanding $\mathsf{I}(G;(Y_r,H))$ in the two possible orders, $\mathsf{I}(G;H)+\mathsf{I}(G;Y_r\mid H)=\mathsf{I}(G;Y_r)+\mathsf{I}(G;H\mid Y_r)$, and $\mathsf{I}(G;H)=0$ by independence. (2) For fixed $H$, $\sum_c\mu_c(H)^2=\exp\big(\log\sum_c\mu_c\cdot\mu_c\big)\ge\exp\big(\sum_c\mu_c\log\mu_c\big)$ by Jensen (concavity of $\log$ under the probability vector $\mu_\cdot(H)$). Taking expectations and using Jensen again (convexity of $\exp$), $P_R\ge\exp\big(-\mathbb{E}\,\mathsf{H}(\mu_\cdot(H))\big)=\exp(-\mathsf{H}(Y_r\mid H))$. (3) By (1), $\mathsf{H}(Y_r\mid H)+\mathsf{H}(Y_r\mid G)=2\mathsf{H}(Y_r)-\mathsf{I}(Y_r;H)-\mathsf{I}(Y_r;G)=\mathsf{H}(Y_r)+\mathsf{I}(H;G\mid Y_r)$; multiply the two bounds in (2). $\square$

Define the nonnegative gaps $\mathcal{G}_H=\mathsf{H}(Y_r\mid H)+\log P_R$, $\mathcal{G}_G=\mathsf{H}(Y_r\mid G)+\log P_C$, $\mathcal{G}_0=\mathsf{H}(Y_r)+\log p_0$. Then, exactly,

$$\log\frac{P_RP_C}{p_0}=\mathcal{G}_H+\mathcal{G}_G-\mathcal{G}_0-\mathsf{I}(H;G\mid Y_r). \tag{3.2}$$

$\mathcal{G}_0$ is bounded when the annealed law of the cut point is spread evenly ($\epsilon_c\le C\,e^{-\mathsf{H}(Y_r)}$). So the wall-type inequality $P_RP_C\gtrsim p_0$ holds whenever the past and the future stay nearly conditionally independent given the cut cell, and beating it means that the fluctuation gaps $\mathcal{G}_H+\mathcal{G}_G$ (how far the quenched cut law $\mu_\cdot(H)$ is from uniform on its support, in the annealed second-moment sense) exceed the entanglement $\mathsf{I}(H;G\mid Y_r)$ by $\varepsilon\log(1/r)$. The typical-value version of the same identity gives only the opposite direction ($\mathsf{I}(Y_r;H)+\mathsf{I}(Y_r;G)\le\mathsf{H}(Y_r)$: the information dimensions add up to at least $d$), which is why the target is necessarily a statement about the second moment and not about typical pasts.

---

## 4. What the wall is, and why no soft argument reaches it

The wall $D_2=d/2$ is $P_RP_C\asymp p_0$ up to $r^{o(1)}$. The models below all have independent halves and a scalar cut state.

**4.1 Product model (two-sided pinning): exactly on the wall.** Cells are pairs $(i,j)\in\{1,\dots,n\}^2$. The past picks a uniform row $I$ ($H(i,j)=0$ if $i=I$, large otherwise) and the future picks a uniform column $J$. Then $Y=(I,J)$, $P_R=P_C=1/n$, $p_0=1/n^2$. Proposition 8 is an equality with zero covariance, Proposition 10 is an equality with $\mathsf{I}(H;G\mid Y)=0$ and all gaps zero. The wall is the regime in which the cut point is where a valley of the past meets a valley of the future, each half contributing half of the localization.

**4.2 One-dimensional Brownian profiles: on the wall only at the symmetric split.** Let $d=1$, $H$ and $G$ two-sided Brownian motions with variances $\rho$ and $1-\rho$ per unit length, plus a confining parabola. For the pair sharing $H$, $(F_1,F_2)$ is locally a planar Brownian motion with correlation $\rho$, and a collision at $y$ means that it stays in the quadrant with apex at its value at $y$, on both sides of $y$. Standardizing maps the quadrant to a wedge of angle $\beta=\arccos(-\rho)$. Quoting the standard wedge-survival asymptotics for planar Brownian motion (survival probability $\asymp r^{\pi/(2\beta)}$ from distance $\sqrt r$, two independent sides, $r^{-1}$ candidate positions; this is the classical cone-point computation and is not re-proved here):

$$P_R(r)\asymp r^{D^H(\rho)},\quad D^H(\rho)=\frac{\pi}{\arccos(-\rho)}-1,\qquad P_C(r)\asymp r^{D^G(\rho)},\quad D^G(\rho)=\frac{\pi}{\arccos(\rho-1)}-1 .$$

At $\rho=1/2$: $\arccos(-1/2)=2\pi/3$ and $D^H=D^G=1/2=d/2$; this is the cone of Lemma 6. For every other $\rho\in(0,1)$, $D^H+D^G>1$ (grid check in Section 7: the minimum over $\rho$ is $1.000000$ at $\rho=1/2$, the maximum is $1.051$ near $\rho=0.06$), so $P_RP_C\ll p_0\asymp r$.

Two consequences. First, in $d_\perp=1$ the wall is not the output of an inequality with an equality case: it is the value of a trigonometric function at the symmetric point, and the wall-type inequality itself is *false* nearby. Second, this is exactly how the $1{+}1$D sanity filter acts on $(\star)$ below: with $\varepsilon=0$ it is tight for symmetric Brownian profiles, so any proof with $\varepsilon>0$ must use quantitative information that distinguishes two-dimensional profiles in $\mathcal{R}$ from one-dimensional Brownian ones.

**4.3 Smooth profiles: far below the wall.** $H(x)=\xi_H\cdot x+\frac12|x|^2$, $G(x)=\xi_G\cdot x+\frac12|x|^2$ with independent standard Gaussian vectors $\xi_H,\xi_G$. Then $Y=-\frac12(\xi_H+\xi_G)$, so $P_R\asymp P_C\asymp p_0\asymp r^d$ and $P_RP_C\asymp p_0^2$. Sharing a smooth half buys nothing. So even the inherited wall $\kappa_-\ge1/5$ is a statement about rough profiles and cannot follow from independence, scalar cut state, symmetry and isotropy alone.

**4.4 Independent valleys: far above the wall.** $N$ cells with i.i.d. standard Gaussian $H(c)$, $G(c)$. At leading large-deviation order, with $L=\sqrt{2\log N}$, a cell wins for two futures when $H(c)=-hL$, $G_j(c)=-gL$, $h+g\ge\sqrt2$, at cost $N^{-(h^2+2g^2)}$; the optimum is $h=2\sqrt2/3$, $g=\sqrt2/3$, giving $P_R\approx N^{-1/3}$ against the wall value $N^{-1/2}$. The optimizer shows the mechanism: the shared half is deeper than its symmetric share ($h>\sqrt2/2$) and the futures are shallower. This is the one-sided pinning forced by Proposition 8.

**4.5 The projection: below the wall.** For the projected $3{+}1$D landscape the collision exponent is $2-3\alpha$ with $\alpha=2\kappa/(1+\kappa)$ and $\kappa\approx0.186$, that is $\approx1.06>1$, so $P_RP_C/p_0\approx r^{0.12}\to0$.

**Conclusion of this section.** The two-replica collision exponent is a functional of the law of the profiles. Independence, the scalar cut state, symmetry, isotropy and Gaussianity are compatible with values from $d/3$ to $d$ in the examples above. Both the inherited wall and the target are statements about the specific rough, non-Gaussian profiles in $\mathcal{R}$.

---

## 5. The single sharpest missing inequality

### 5.1 Statement

> **$(\star)$** There exist $\varepsilon>0$ and $c>0$ such that for every profile pair $(H,G)$ in the class $\mathcal{R}$ and every $r\in(0,1]$,
> $$P_R(r)\cdot P_C(r)\ \ge\ c\,r^{-\varepsilon}\,p_0(r).$$

In words: on a four-replica array, the probability that two geodesics sharing the past meet at the cut, times the probability that two geodesics sharing the future meet at the cut, exceeds the probability that two unrelated geodesics meet at the cut, by a power of the resolution.

$(\star)$ is homogeneous: it compares three probabilities of the same array and contains no exponent of the model. With $\varepsilon=0$ it is the wall.

### 5.2 Theorem 11 ($(\star)$ implies the target)

Assume $(\star)$, (B4), and that the rescaled cut point is tight uniformly over $\mathcal{R}$: there is $R_0$ with $\mathbb{P}(|Y|_\infty\le R_0)\ge\frac12$. Then, uniformly over $\mathcal{R}$,

$$\mathbb{P}(|Y_{11}-Y_{12}|_\infty\le r)\ \ge\ c'\,r^{d/2-\varepsilon/2}.$$

For $d=2$ this is the cut-plane collision bound with exponent $1-\varepsilon/2$, hence $\kappa_->1/5$ by (B3).

*Proof.* The cube $[-R_0,R_0]^d$ meets at most $(2R_0/r+2)^d$ cells. By Cauchy–Schwarz over those cells, $p_0=\sum_c\epsilon_c^2\ge\big(\sum_{c\cap\text{cube}\ne\emptyset}\epsilon_c\big)^2(2R_0/r+2)^{-d}\ge c_0r^d$. By (B4), $P_R=P_C$, so $(\star)$ gives $P_R^2\ge c\,c_0\,r^{d-\varepsilon}$. Conclude with the left inequality of (1.1). $\square$

Without (B4) the same proof gives the bound for $\max(P_R,P_C)$, and sharing the future is sharing the past after time reversal. Conversely, if the annealed cut-point law has bounded density at unit scale ($p_0\le Cr^d$), the target implies $(\star)$; so under the base foundation $(\star)$ is equivalent to the target, not stronger.

### 5.3 What $(\star)$ forces (proved necessary conditions)

1. **One-sided pinning** (Proposition 8). $\mathrm{Cov}\big(\mu_{c(Y)}(H),\nu_{c(Y)}(G)\big)\le p_0-P_RP_C\le-(1-c^{-1}r^{\varepsilon})P_RP_C$. At the realized cut point, a past that pins strongly must meet a future that pins weakly, and conversely. The product model, where a valley of the past meets a valley of the future, is excluded.
2. **Second-moment gaps exceed entanglement** (identity (3.2)). $\mathcal{G}_H+\mathcal{G}_G\ \ge\ \varepsilon\log(1/r)+\mathsf{I}(H;G\mid Y_r)+\mathcal{G}_0+\log c$. The quenched cut law $\mu_\cdot(H)$ cannot be close to uniform on its support in the annealed second-moment sense; the surplus must grow like $\log(1/r)$.
3. **It is a statement about rough profiles.** By Section 4.3 it fails with a full power for smooth profiles. Combined with (B1) it has the static form: *a scalar-sum profile pair in $\mathcal{R}$ that is as rough as Hölder-$1/3$ at scale $r$ has shared-past collision probability at least $r^{1-\delta}$.* Indeed, if the target fails then $P_R(r)\le r^{1-\varepsilon}$ on some scales, and (B1) turns this into $a(r)\gtrsim r^{1/3+\varepsilon/3}$; a static bound $P_R(r)\ge r^{1-\delta}$ valid under that roughness, with $\delta>\varepsilon$, is a contradiction. The static exponent is the two-sided $2\pi/3$ cone-point exponent of the pair field of Lemma 6.

### 5.4 The two sanity filters applied to $(\star)$

- **Projection.** $(\star)$ is false for the projected $3{+}1$D landscape ($P_RP_C/p_0\approx r^{0.12}$). A proof must therefore use the scalar cut state, and Sections 2–3 show the exact places where it is available: Lemma 1 (tail swap), Lemma 3 (rigidity), Lemma 5 (the potential $D$ is blind to the shared past), Lemma 6(3) (conditional symmetry of $D$), Corollary 9a (additivity of the two-valley comparison). Proposition 8 and Proposition 10 do not use it and cannot alone decide $(\star)$.
- **$1{+}1$D.** $(\star)$ with $\varepsilon=0$ is tight for symmetric Brownian profiles and false for asymmetric ones (Section 4.2). A proof must therefore use quantitative information about two-dimensional profiles in $\mathcal{R}$ that is not shared by one-dimensional Brownian profiles. No identity or inequality of Sections 2–3 depends on $d$; the dimension can only enter through the law of the profiles.

### 5.5 Margins

Values computed from $D_2=2-3\alpha$, $\alpha=2\kappa/(1+\kappa)$. The $2{+}1$D column uses the numerical-literature value $\kappa\approx0.24$, which is not used in any proof.

| quantity | wall ($\kappa=1/5$) | $2{+}1$D, $\kappa\approx0.2415$ | projected $3{+}1$D, $\kappa\approx0.186$ |
|---|---|---|---|
| collision exponent $D_2$ | $1$ | $0.83$ | $1.06$ |
| $P_RP_C/p_0\approx r^{2D_2-2}$ | $r^{0}$ | $r^{-0.33}$ | $r^{+0.12}$ |
| halving ratio $P_R(r/2)/P_R(r)=2^{-D_2}$ | $0.500$ | $0.561$ | $0.480$ |
| doubling ratio of variances $2^{2\kappa}$ | $1.320$ | $1.398$ | $1.294$ |

The one-scale forms (last two rows) show why no soft inequality can work: the truth, the wall and a model satisfying almost all axioms lie within a few percent of each other.

**Surrogate experiment (Gaussian stand-in profiles, not FPP).** With $H,G_j$ independent stationary Gaussian fields of Hurst index $\alpha$ up to the confinement scale $\ell$ (in lattice units), plus a parabola, the measured shared-past collision exponent is as follows. The fit is a log-log fit over windows of $3$ to $17$ lattice units; the last column but one gives the range of the local slopes between consecutive windows from $1$ up to about $\ell$.

| $d$ | $\alpha$ | $\ell$ | fitted exponent | local slopes | wall $d/2$ |
|---|---|---|---|---|---|
| 1 | $1/2$ | 64 | $0.50$ | $0.48$–$0.52$ | $0.5$ (exact value $1/2$ recovered) |
| 1 | $1/2$ | 1024 | $0.49$ | $0.47$–$0.53$ | $0.5$ |
| 1 | $1/3$ | 64 | $0.48$ | $0.45$–$0.52$ | $0.5$ |
| 2 | $1/3$ | 64 | $0.87$ | $0.81$–$0.99$ | $1$ |
| 2 | $1/3$ | 128 | $0.83$ | $0.76$–$0.98$ | $1$ |
| 2 | $0.389$ | 64 | $0.88$ | $0.82$–$0.97$ | $1$ |
| 2 | $1/2$ | 64 | $0.90$ | $0.87$–$0.98$ | $1$ |

Caveats: five to six octaves; 52,500 correlated pairs per two-dimensional row at $\ell=64$ and 25,200 at $\ell=128$; statistical error of each fit about $\pm0.03$ to $\pm0.05$, and of a single local slope up to $\pm0.1$. In $d=1$ the local slopes are flat. In $d=2$ they are not: in both runs at $\alpha=1/3$ they are about $0.76$–$0.84$ at the smallest windows, $0.89$–$0.94$ in the middle, and $0.98$–$0.99$ at the last window (half the confinement scale). Doubling $\ell$ changed the fit over the fixed windows from $0.87$ to $0.83$, which is within noise. I cannot separate a lattice effect at the smallest windows from a slow crossover. The honest reading is an effective exponent between about $0.8$ and $0.95$ over the accessible range: below the wall value $1$ at every window, but approaching it at the confinement scale. This is suggestive, not a measurement of an asymptotic exponent. It indicates that the static form of $(\star)$ holds for Gaussian stand-ins in $d=2$ while Brownian profiles in $d=1$ sit on the wall, and that the open step is the same statement for the non-Gaussian profiles of $\mathcal{R}$. A side observation, heuristic only: closing the inherited collision law with the Gaussian static exponent, $2-3\alpha=\Pi_d^{\mathrm{Gauss}}(\alpha)$, returns $\alpha=1/2$, $\kappa=1/3$ exactly in $d=1$, and with $\Pi_2^{\mathrm{Gauss}}$ between $0.8$ and $0.95$ it gives $\kappa$ between about $0.21$ and $0.25$ in $d=2$.

### 5.6 Why this is the throat

Everything soft has been stripped away. The algebra of the scalar cut plane (Section 2) is exact but first-order or measure-zero: it constrains supports, signs and means, never the size of a two-replica probability. The general inequalities (Section 3) hold in models on both sides of the wall. What remains is a single quantitative fact about the law of rough two-dimensional passage-time profiles: the probability that the pair field $(2H+G_1+G_2,\ G_1-G_2)$ has a two-sided cone point at resolution $r$ (apex of the cone $\{s\ge|\delta|\}$, of opening $2\pi/3$ in standardized coordinates) is at least $r^{1-\varepsilon}$. The inherited collision law expresses this probability through $a(r)$ itself, so it cannot supply the estimate; an independent handle on the static exponent of non-Gaussian profiles in $\mathcal{R}$ is what is missing.

---

## 6. Routes tried and where each stops

1. **Closing the cross-gap identity (2.1).** It is an identity between means of rerouting costs. Turning it into a collision bound needs the law of $g_{11}(Y_{12})$ near zero; inserting the independent-localization relation between shared and unshared rerouting costs returns $P_R^2\asymp p_0$, the wall, with no inequality in either direction.
2. **Rigidity at positive resolution.** Lemma 3 is exact at resolution zero. At resolution $r$, Lemma 2(4) gives: if $Y_{11},Y_{22}$ share a cell and $Y_{12},Y_{21}$ share another, then $|\Delta|$ is at most the oscillation of $F$ over a cell. The constrained event has probability at most $p_0$ (of order $p_0^2$ if the two diagonals were independent), too small to move $P_R$.
3. **Potential order.** Lemma 5 confines $(Y_1,Y_2)$ to $\{D(Y_1)\le D(Y_2)\}$ and, by part 4, to nothing smaller. Probabilities inside the support are free.
4. **Small ball of the rendezvous cost.** For the shared pair, $J=\min(g_1+g_2)$ vanishes exactly on collisions (Lemma 6), but by a heuristic count using (B1), $\mathbb{P}(J\le\eta)$ is of order $\eta$ from non-colliding pairs with one nearly degenerate distant valley, which dominates the collision contribution whenever the roughness is below $1/2$. The energy small-ball does not detect collisions.
5. **Entropy.** Proposition 10(1) bounds information dimensions from below ($\ge d/2$ each in the symmetric case), the wrong direction; (3.2) shows the target lives in the second-moment gaps.
6. **Additive closure.** Theorem 9 proves the wall-type inequality for two-valley competition; for multi-valley competition it is false in general and the sign of the correction is not controlled by anything proved here.
7. **Planting a pinned valley.** $P_R\ge\mathbb{P}(H\text{ stays above }H(c)+Ka(|x-c|))\cdot\mathbb{P}(G\text{ stays above }G(c)-Ka(|x-c|))^2$ gives $D_2\le\theta(K)+2\theta(-K)-d$ in terms of one-field persistence exponents with $\theta(K)+\theta(-K)\ge d$. The bound is lossy (it forbids compensation between the halves) and the exponents are unknown.
8. **Linear response for the doubling ratio.** For Gaussian profiles, $\mathrm{Cov}(T_{11},T_{12})$ is at least the mean profile covariance between two independent cut points, which would need a profile correlation of at least $0.66$ at the typical cut-point separation; no such bound is available, and the argument uses Gaussian integration by parts.
9. **Interpolation in the resampling time.** Resampling the noise after time $t_0$ and tracking the collision exponent at the cut gives, at the level of exponents, a function of $\log|t_0|$ that is piecewise linear with slopes $D_2$ and $d$; there is no convexity to exploit.
10. **Interpolation in the noise correlation.** The collision probability of a $\rho$-correlated future is absolutely monotone in $\rho$ with value $P_R$ at $\rho=0$; the resulting convexity bound is vacuous because the curve falls from $1$ within $1-\rho$ of order $a^2/h$.

---

## 7. Numerical checks

All scripts are in `track277/checks/` next to this report and were run on one core at lowest priority (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`).

- `check_replica.py` (output `check_replica.out`): Lemmas 1, 2, 4, 5 on random two-dimensional rough landscapes, maximal defect $7\times10^{-15}$, no violation of the potential order or of the assignment property. Lemma 3: among 47,881 doubly monochromatic rectangles for a scalar cut state, $0$ alternating; for a hidden coordinate with three values, 3,969 alternating out of 35,088. Theorem 9: minimum ratio over random profiles $0.902$, extremal profile $0.888889$, Monte Carlo of the extremal example $0.890$; product of thresholds $(25/27)^n$; band example ratio of order $\epsilon$. Proposition 8 on a finite population: $0.119\le0.169$.
- `check_extra.py` (output `check_extra.out`): Lemma 2(2)–(3) and Lemma 6(1)–(2) with zero logical violations, defect $4\times10^{-15}$; Lemma 5(4) on all sampled cyclically monotone configurations (9 of 9; the sample is small); the counterexample of Section 2.8; Proposition 10(1) to four digits and 10(2) ($0.483\ge0.380$, $0.295\ge0.240$); the grid check of Section 4.2.
- `gauss_closure.py` (outputs `gauss_closure_1d.out`, `gauss_closure_2d.out`, `gauss_closure_2d_large.out`): the surrogate experiment of Section 5.5. Total cost about 20 minutes on one core.

Not checked numerically: the wedge asymptotics quoted in Section 4.2 beyond the symmetric point, the large-deviation computation of Section 4.4, and every inherited input (B1)–(B4).
