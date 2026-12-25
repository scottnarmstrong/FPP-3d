# Track 323 (Round 26 · Fable #2) — Ergodic exponent rigidity and RG monotonicity

**What a c-theorem can and cannot give; the junction form of the transfer operators; the pressure form of the Jordan constant.**

Date: 2026-12-25. Reference repo read-only; nothing outside `scratch/round26/` was touched. Scripts: `scratch/round26/track323/{junction_toy.py, rho_search.py, rho_negative_pair.py}`.

---

## 0. Verdict

**$\kappa_-=\kappa_+$ is not proved.** Neither exclusion is achieved: a continuum of exact-scaling exponents (R2) is not ruled out, and no RG-monotone functional ruling out Case A orbits (R1)/(R3) is constructed. I found no contradiction with $\kappa_-<\kappa_+$.

What is proved (all proofs complete; "conditional" means: on the manuscript inputs named in the statement, exactly as those manuscripts are conditional):

| # | Statement | Status | Uses |
|---|---|---|---|
| **Thm A** | On a compact internally chain-transitive RG, every continuous monotone functional $g$ has, at **every** level $c\in[\min g,\max g]$, a nonempty compact invariant set on which $g\equiv c$. | Proved, unconditional (pure dynamics) | (CT) only |
| **Cor A2** | If all pressures are log-log convex (or all log-log concave) on $\mathcal R$, then for every $c\in[\kappa_-,\kappa_+]$ there is a nonempty compact invariant set of laws with $p_D(b)=b^{1/c}$ exactly. **A c-theorem turns Case A into Case B; it never gives $\kappa_-=\kappa_+$ by itself.** | Proved, conditional on pressure facts of `sensitivity.tex` | Thm A |
| **Cor A3** | c-theorem + strictness + "no Jordan point and $\dim N_D\le1$" $\Rightarrow\kappa_-=\kappa_+$. Track 308 (S2) no longer needs $\mathcal R=\mathrm{Fix}$. | Proved, conditional on Track 308 Thm 3(b) | Thm A, 308 |
| **Thm B** | The pressure clock has local exponent $1/\epsilon_D(\beta)$, $\epsilon_D$ = log-log slope of $p_D$. Monotone exponent $\iff$ log-log convexity $\iff$ existence of geometric-mean interpolant supersolutions. Convexity alone gives only $\kappa_p(X_TD)\ge\kappa_p(D)\,c_D(T)/T$. | Proved, conditional (`sensitivity.tex`, `harmonic.tex`) | — |
| **Thm C** | Junction form $\mathcal M$: $R_D=\mathcal M(\cdot,\Pi_D)/M(D,D)$; cross-junction constant $\varrho(A,B)=M(A,B)^2/(M(A,A)M(B,B))=\int r\,d\pi_A\int r^{-1}d\pi_B$; exact sandwich identities and their limits; home-turf dichotomy; periodic-schedule bounds; $\lvert\log\varrho\rvert\le2\gamma(A,B)$; Prékopa–Leindler bound $M(A,B)\ge4\ell_A\ell_B$; the form is indefinite and **neither** Cauchy–Schwarz direction holds. | Proved, conditional (`switchcost.tex`, `sensitivity.tex`) | — |
| **Prop D** | $\gamma(A,B)=0\iff A,B$ admit one common supersolution at rate one. | Proved, conditional (`harmonic.tex` Thm `rigid`) | — |
| **Prop E** | Pressure form of the Jordan constant: for every secant tangent $u$ at an exact-scaling $D$, $\mathcal L_{D,b}(u)=b^{1/k}\big[\mathcal L_{D,1}(u)-p_D(1)k^{-2}c_D(u)\log b\big]$. The thin-slab response in the tilted stationary ensemble is exactly linear in the thickness for every tangent, Jordan or not; the Jordan logarithm lives in the tilt. A Jordan tangent has one pivot tilt at which its stationary average changes sign. | Proved, conditional (Track 308 Lemma 2, `sensitivity.tex`) | — |
| **Numerics** | Exact finite check of Thm C (identities to $10^{-13}$), adversarial chiral control breaks them at $5\cdot10^{-2}$; both signs of $\log\varrho$ occur with explicit pairs. | Done, single core | §7 |

Doors closed this round (§9): a pressure-only Lyapunov function by soft inequalities; any sign theorem for the junction form; "log-free $O(1/N)$ slab response" as the missing input for (R2) in the stationary ensemble; order rigidity; scaling tail exponents; the `rates.tex` and Defects inequalities as rigidity sources.

The exact remaining obstacles are stated as (O-A) and (O-B) in §10.

Numbering. I use the prompt's numbering: (R1) chaotic/periodic orbits without fixed points, (R2) marginal fixed-point continua, (R3) clock drift. Case A / Case B are those of Track 299 Thm 4.

---

## 1. Setting, inputs, notation

$\mathcal R$ is the compact family of directed limits $D_{s,t}(x,y)$, $x,y\in\mathbb R^2$, of one smooth isotropic Gaussian model, with (A1) min-plus composition, (A2) stationary independent layers, (A3) separated-region independence and time reversal, (A4) quadratic shear invariance and isotropy, (A6) $c(v/u)^\sigma\le q_D(v)/q_D(u)\le C(v/u)^{\bar\rho}$ with $0<\sigma\le\bar\rho<1/3$. (I write $\bar\rho$ for the upper power, to keep $\varrho$ free.)

From `sensitivity.tex`: $T^D_tf(y)=\inf_x\{f(x)+D_{0,t}(x,y)\}$; the pressure $p_D(b)=\lim_t t^{-1}\log\mathbb E e^{-bD_{0,t}(0,0)}$ is continuous in the law, strictly increasing and strictly convex on $b>0$, $p_D(0)=p_D'(0+)=0$; $c_D(T)=1/p_D^{-1}(1/T)$; $X_T$ is the change of units with time unit $T$ and cost unit $c_D(T)$; $p_{X_TD}(b)=Tp_D(b/c_D(T))$; $c_D(TU)=c_D(T)c_{X_TD}(U)$; the normalisation $p_D(1)=1$ is used on $\mathcal R$; $c_D\asymp q_D$. Tests $P=(f,g,l)$, $F^D_t(P)=\mathbb E\min\{l,\inf_y(T^D_tf(y)+g(y))\}$, $V_t=F^A_t-F^B_t$, distance $d$, the profile measures $\Pi_{D,b}$ with the eigen-identity $\int\mathbb E\Psi(T^D_tf)\,d\Pi_{D,b}=e^{tp_D(b)}\int\Psi\,d\Pi_{D,b}$, the cross identity (Prop. `cross`), the derivative form $\mathcal L_{D,b}$ (Prop. `differential`) and the sign lemma (Lemma `support`).

From `switchcost.tex` and `harmonic.tex` (tilt one, pressure normalisation): weights $u=e^{-f}$, $K^D_tu(y)=e^{-t}\sup_xu(x)e^{-D_{0,t}(x,y)}$, the cell norm $\mathbb H$, the harmonic functional $R_D$ (monotone, translation invariant, homogeneous of degree one, $R_D(\star)=1$, $\mathbb ER_D(K^D_tu)=R_D(u)$), the Doob transitions $\mathcal Q^D_tg([u])=\mathbb E[R_D(K^D_tu)g([K^D_tu])]/R_D(u)$ with stationary law $\pi_D$ and convergence from every fixed finite or full input, $\Pi_D=\pi_D/R_D$, $r=R_B/R_A$, $r_\pm$, $\gamma(A,B)=\frac12\log(r_+/r_-)$, the representation $R_D(g)=\mathbb E\sup_xe^{-g(x)-H_D(x)}$ with $H_D$ defined by the mark formula, Lemma `extreme` ($r_\pm$ are the essential extremes of $r$ under each $\pi_D$), and Thm `distinct` ($k_A\ne k_B\Rightarrow\gamma(A,B)>0$). The two definitions of $\Pi_D$ agree: by the kernel formula, for $\Psi$ homogeneous of degree one and invariant under integer translations, $e^{-s}\mathbb E\Psi(T^D_s\star)=\mathbb E[R_D(K_s\star)(\Psi/R_D)([K_s\star])]\to\int(\Psi/R_D)\,d\pi_D$, and $R_D(\star)=1$.

From Track 308: $\mathrm{Fix}$ = exact-scaling laws, $\kappa(D)$ their exponent, $N_D$, the Jordan constant $c_D(u)$, Lemma 2 (secants) and Thm 3.

**(CT)** $\Phi=X_e$ is a homeomorphism of the compact metric space $\mathcal R$ and $\mathcal R$ is internally chain transitive for $\Phi$: for all $x,y\in\mathcal R$ and $\delta>0$ there are $n\ge1$ and $x=x_0,\dots,x_n=y$ in $\mathcal R$ with $d(\Phi x_i,x_{i+1})<\delta$. This is the standing framework of Track 299 Thm 4.

$\kappa_\pm$ are the extreme values of $\int g_p\,d\mu$ over $\Phi$-invariant probability measures, where $g_p(D)=\log c_D(e)$. By the product rule, $\log c_D(e^n)=\sum_{j<n}g_p(\Phi^jD)$, and $c_D\asymp q_D$, so these are the extreme exponents (attained, `sensitivity.tex` Cor. `index`).

---

## 2. Theorem A: what a monotone functional forces on a chain-transitive RG

**Theorem A (flat levels).** Assume (CT). Let $g:\mathcal R\to\mathbb R$ be continuous with $g\circ\Phi\ge g$. Then for every $c\in[\min g,\max g]$ the set
$$Z_c=\{x\in\mathcal R:\ g(\Phi^ix)=c\ \text{for all } i\in\mathbb Z\}$$
is a nonempty compact $\Phi$-invariant set. In particular $g$ is constant if and only if no interval of levels carries flat invariant sets, and a non-constant monotone $g$ exists only together with a continuum $\{Z_c\}$ of pairwise disjoint invariant sets indexed by an interval.

*Proof.* Step 1 (one step). Let $h$ be continuous with $h\circ\Phi\ge h$ and let $c\in[\min h,\max h]$. I claim some $x$ has $h(x)=h(\Phi x)=c$. Put $K=\{h\ge c\}$ and $K'=\{h\le c\}$; both are nonempty and compact. Suppose the claim fails. If $h(x)>c$ then $h(\Phi x)>c$; if $h(x)=c$ then $h(\Phi x)>c$ by assumption. So $\Phi(K)\subset\{h>c\}$. The compact sets $\Phi(K)$ and $K'$ are disjoint, hence at distance $\delta>0$. Take a $\delta$-chain $x_0,\dots,x_n$ from a point of $K$ to a point of $K'$. If $x_i\in K$ then $\Phi x_i\in\Phi(K)$ and $d(\Phi x_i,x_{i+1})<\delta$, so $x_{i+1}\notin K'$, that is $x_{i+1}\in K$. By induction $x_n\in K\setminus K'$, a contradiction.

Step 2 (long flat segments). Fix $N\ge1$ and put $G_N=\frac1N\sum_{i=0}^{N-1}g\circ\Phi^i$. It is continuous and $G_N\circ\Phi-G_N=\frac1N(g\circ\Phi^N-g)\ge0$. Its range is $[\min g,\max g]$: clearly $\min g\le G_N\le\max g$; if $g(x)=\min g$ then $g(\Phi^{-N}x)\le g(x)$ forces $g=\min g$ on $\Phi^{-N}x,\dots,x$, so $G_N(\Phi^{-N}x)=\min g$; if $g(x)=\max g$ then $g=\max g$ on the forward orbit and $G_N(x)=\max g$. Apply Step 1 to $h=G_N$: for each $c\in[\min g,\max g]$ there is $x_N$ with $G_N(\Phi x_N)=G_N(x_N)=c$. The first equality says $g(\Phi^Nx_N)=g(x_N)$, so by monotonicity $g$ is constant on $x_N,\Phi x_N,\dots,\Phi^Nx_N$, and the constant equals $G_N(x_N)=c$.

Step 3 (limit). Let $y_N=\Phi^{\lfloor N/2\rfloor}x_N$ and let $y$ be a limit point. For each fixed $i\in\mathbb Z$, $g(\Phi^iy_N)=c$ once $N>2|i|+2$, so $g(\Phi^iy)=c$. Thus $y\in Z_c$. Compactness and invariance of $Z_c$ are clear. $\square$

*Flow version.* If $g\circ X_t\ge g$ for all $t\ge0$ and chains use flow times at least one, the same proof works with $G_N=\frac1N\int_0^Ng\circ X_s\,ds$; in Step 1, $X_t(K)\subset X_1(K)$ for $t\ge1$ because $K$ is forward invariant.

*Sharpness.* On the circle take the arc $\{e^{i\theta}:0\le\theta\le\pi\}$ of fixed points and let the open lower arc flow from $\theta=2\pi$ down to $\theta=\pi$. This is chain transitive. The function $g=\theta$ on the upper arc, $g=2\pi-\theta$ on the lower arc, is continuous, strictly increasing along the only non-constant orbit, and non-constant. So a strict Lyapunov function does not force $\kappa_-=\kappa_+$; it forces exactly what Theorem A says.

**Corollary A2 (a c-theorem turns Case A into Case B).** Assume (CT) and the pressure facts of §1. Suppose

> **(LLC)** for every $D\in\mathcal R$, the function $x\mapsto\log p_D(e^x)$ is convex on $\mathbb R$,

or the same with "concave". Then:

1. $g_p(D)=\log c_D(e)$ is monotone along $\Phi$, and $\min g_p=\kappa_-$, $\max g_p=\kappa_+$.
2. For every $c\in[\kappa_-,\kappa_+]$ there is a nonempty compact $\Phi$-invariant set $Z_c\subset\mathcal R$ with $c_D(T)=T^c$ for all $T>0$ and $p_D(b)=b^{1/c}$ for all $b>0$, for every $D\in Z_c$.

In particular, under (LLC) no Case A configuration with a gap in the set of clock-exact exponents exists: if $\kappa_-<\kappa_+$ one is in Case B with a full interval of exactly power-law pressures.

*Proof.* Put $\phi_D(x)=\log p_D(e^x)$, a continuous strictly increasing bijection of $\mathbb R$, and $\ell_D(s)=\log c_D(e^s)=-\phi_D^{-1}(-s)$. If $\phi_D$ is convex, then $\phi_D^{-1}$ is concave, $s\mapsto\phi_D^{-1}(-s)$ is concave and $\ell_D$ is convex. The product rule is $\ell_D(s+s')=\ell_D(s)+\ell_{X_{e^s}D}(s')$ for all real $s,s'$. Hence $g_p(\Phi^nD)=\ell_D(n+1)-\ell_D(n)$ is nondecreasing in $n\in\mathbb Z$, so $g_p\circ\Phi\ge g_p$. Theorem A gives $Z_c\ne\emptyset$ for $c\in[\min g_p,\max g_p]$. An invariant probability measure on $Z_{\max g_p}$ has $\int g_p=\max g_p$, so $\kappa_+\ge\max g_p$; the reverse is trivial. Similarly for the minimum. For $D\in Z_c$ the convex function $\ell_D$ has $\ell_D(n+1)-\ell_D(n)=c$ for every integer $n$. The points $(n,\ell_D(n))$ are then collinear, and a convex function that agrees with an affine function at all integers is that affine function. So $\ell_D(s)=cs$, i.e. $c_D(T)=T^c$ and $p_D(b)=b^{1/c}$. The concave case is the same with $-g_p$. $\square$

**Corollary A3 (how the two mandates combine).** Assume (CT), (LLC), and

> **(S)** every $D\in\mathcal R$ with $c_D(T)=T^c$ for all $T$ is an exact-scaling law;
> **(NJ)** there is a set $E\subset[\kappa_-,\kappa_+]$, of positive Lebesgue measure whenever $\kappa_-<\kappa_+$, such that for $k\in E$ no exact-scaling law in $\mathcal R$ with exponent $k$ is a Jordan point or has $\dim N_D\ge2$. (Simplest case: no exact-scaling law in $\mathcal R$ is Jordan or has $\dim N_D\ge2$.)

Then $\kappa_-=\kappa_+$.

*Proof.* Suppose $\kappa_-<\kappa_+$. By Corollary A2 and (S), for every $k\in[\kappa_-,\kappa_+]$ there is an exact-scaling law $D_k\in\mathcal R$ with exponent $k$. For $k\in E$ the law $D_k$ is not a Jordan point and has $\dim N_{D_k}\le1$. By Track 308 Thm 3(b), which is local and does not use $\mathcal R=\mathrm{Fix}$, the exponents of all non-Jordan $D\in\mathrm{Fix}$ with $\dim N_D\le1$ form a Lebesgue-null set. So $E$ is null, a contradiction. $\square$

Note the role of Corollary A2: hypothesis (NJ) is universal over the laws at exponent $k$, and it is the *existence* of an exact-scaling law at every exponent that makes it bite. Without a monotone functional, Case A leaves $\kappa(\mathrm{Fix})$ possibly empty and (NJ) vacuous.

*What this changes.* Track 308 (S2) needed the hypothesis $\mathcal R=\mathrm{Fix}$. Corollary A3 replaces it by a monotone functional. It also shows the logical order: mandate 2 (a Lyapunov functional) can only deliver the hypothesis of mandate 1; the contradiction has to come from (R2). The caveat is (S): the flat sets of the pressure clock are clock-exact, not necessarily exact-scaling (log-periodic modulations at a fixed exponent are not excluded), and Track 308 Lemma 2 is proved for exact-scaling pairs only. Extending Lemma 2 to clock-exact invariant sets is open.

*Decoy audit.* Adiabatic-Riesz and Adiabatic-Pareto have $X|_{\mathcal R}=\mathrm{id}$, so every continuous $g$ is monotone and every $Z_c$ is a level set of fixed points. Theorem A and Corollary A2 hold there with equality and give no contradiction, as they must. Track 299 already noted that these decoys are immune to Lyapunov functionals; Theorem A is the converse structural statement: on *any* chain-transitive RG a non-constant Lyapunov functional *produces* a continuum of flat invariant sets.

---

## 3. Theorem B: the pressure clock and the only natural candidate

Write $\epsilon_D(b)=b\,p_D'(b)/p_D(b)$ for the log-log slope of the pressure (one-sided derivatives where needed) and $\kappa_p(D)=1/\epsilon_D(1)=1/p_D'(1)$.

**Theorem B.** Assume the pressure facts of §1.

1. (Local exponent.) For $T>0$ let $\beta=1/c_D(T)$, so $p_D(\beta)=1/T$. Then
$$\frac{d\log c_D(T)}{d\log T}=\kappa_p(X_TD)=\frac{p_D(\beta)}{\beta\,p_D'(\beta)}=\frac1{\epsilon_D(\beta)} .$$
2. (Equivalences.) For a flow-invariant set of laws the following are equivalent: (a) $T\mapsto\kappa_p(X_TD)$ is nondecreasing for every $D$; (b) (LLC); (c) $p_D(b)\,p_D''(b)\ge p_D'(b)\big(p_D'(b)-p_D(b)/b\big)$ in the sense of distributions, i.e. the tilted variance rate $p''$ dominates $v\,I/(b\,p)$ with $v=p'$ the tilted speed and $I=bp'-p$ the rate function at that speed; (d) for all $b_1<b_2$ there is a functional with parameters $\big(\sqrt{b_1b_2},\sqrt{p_D(b_1)p_D(b_2)}\big)$ in the sense of `harmonic.tex`.
3. (What convexity gives.) For every $D$ and $T\ge1$,
$$\kappa_p(X_TD)\ \ge\ \kappa_p(D)\,\frac{c_D(T)}{T},$$
and $\epsilon_D\ge1$. Where $p_D$ is twice differentiable this reads $\frac{d\kappa}{ds}\ge-\kappa(1-\kappa)$ along $s=\log T$: the local exponent can fall from $\kappa_1$ to $\kappa_2<\kappa_1$ only over at least $\log\frac{\kappa_1(1-\kappa_2)}{\kappa_2(1-\kappa_1)}$ $e$-folds. There is no matching bound on increases.

*Proof.* (1) $\log c_D=-\log\beta$ and $\log T=-\log p_D(\beta)$, so $d\log c_D/d\log T=d\log\beta/d\log p_D(\beta)=1/\epsilon_D(\beta)$. By $p_{X_TD}(b)=Tp_D(b\beta)$ we get $p_{X_TD}'(1)=T\beta p_D'(\beta)=\epsilon_D(\beta)$, since $Tp_D(\beta)=1$.

(2) As $T$ increases $\beta$ decreases, so (a) says $\epsilon_D$ is nondecreasing in $b$, which is (b). Differentiating, $\frac{d\epsilon}{d\log b}=\frac{b^2p''}{p}-\epsilon(\epsilon-1)$, and $\epsilon(\epsilon-1)=\frac{b\,p'}{p}\cdot\frac{bp'-p}{p}$; this is (c). For (d): if (LLC) holds, $R_{D,\lambda}$ with $\lambda=\sqrt{b_1b_2}$ has parameters $(\lambda,p_D(\lambda))$ and $p_D(\lambda)\le\sqrt{p_D(b_1)p_D(b_2)}$, and raising the rate keeps the supersolution inequality. Conversely, the first assertion of `harmonic.tex` Thm `rigid` is that any functional with parameters $(\lambda,P)$ has $P\ge p_D(\lambda)$; so (d) gives midpoint log-log convexity, and $p_D$ is continuous.

(3) $p_D$ is convex with $p_D(0)=0$, so $p_D'(\beta)\ge p_D(\beta)/\beta$, i.e. $\epsilon_D\ge1$, and $p_D'$ is nondecreasing in $\beta$. By (1), $p_D'(\beta)=p_D(\beta)/(\beta\kappa_p(X_TD))=c_D(T)/(T\kappa_p(X_TD))$. Monotonicity of $p_D'$ in $\beta$, hence anti-monotonicity in $T$, gives $c_D(T)/(T\kappa_p(X_TD))\le1/\kappa_p(D)$ for $T\ge1$. The differential form is $\frac{d\epsilon}{d\log b}\ge-\epsilon(\epsilon-1)$ rewritten with $\kappa=1/\epsilon$ and $d\log b=-\kappa\,ds$. $\square$

**Why this does not close.** Hölder's inequality applied to the harmonic functionals produces the interpolant $R_{b_1}^{1-\theta}R_{b_2}^{\theta}$, which has parameters at the *arithmetic* means $((1-\theta)b_1+\theta b_2,(1-\theta)p(b_1)+\theta p(b_2))$. With Thm `rigid` this reproduces convexity of $p_D$ and nothing more; I checked that it gives exactly part 3. Statement (d) needs an interpolant at the *geometric* means, and I have no construction. For exact-scaling laws the interpolant exists trivially (rescale), so (d) is a statement about how far a law is from scale invariance. Inequality (c) is an equality exactly for pure powers. I do not know whether (A3)+(A6) force either sign in (c); nothing in the manuscripts I read bounds the tilted variance rate from below by first-order data. Note also that (LLC) on $\mathcal R$ is a statement about limit laws only. For prelimit models I expect no universal direction (heuristically the local exponent approaches its limit from above when microscopic increments are diffusive and from below when they are Poissonian; I did not re-derive examples here and use none), so any proof must use that $\mathcal R$ consists of recurrent limit points.

---

## 4. Theorem C: the junction form

For weights $u,v\ge0$ on $\mathbb R^2$ put
$$\langle u,v\rangle=\int_{\mathbb R^2}\sup_xu(x)\,v(x-z)\,dz .$$
It is symmetric (substitute $x\mapsto x+z$, $z\mapsto-z$), monotone, invariant under separate translations, homogeneous of degree one in each argument, satisfies $\langle u,v\rangle\le4\,\mathbb H(u)\mathbb H(v)$ (`sensitivity.tex`, before Prop. `cross`), and $\langle e^{-\star},v\rangle=\int v$. For finite measures $\mu,\nu$ on normalised profiles modulo integer translations put $\mathcal M(\mu,\nu)=\iint\langle u,v\rangle\,d\mu\,d\nu$ and $M(A,B)=\mathcal M(\Pi_A,\Pi_B)$; this is $M_1(A,B)$ of `sensitivity.tex`. Let $\mathcal T^D_t\mu$ be the law of $T^D_tf$ for $f\sim\mu$ (same total mass, profile not renormalised).

**Theorem C.** Assume the inputs of `switchcost.tex`, `harmonic.tex` and `sensitivity.tex`, and let $A,B\in\mathcal R$ be pressure-normalised.

1. (Symmetry.) $\mathcal M(\mathcal T^D_t\mu,\nu)=\mathcal M(\mu,\mathcal T^D_t\nu)$ for every law $D$.
2. (Representation.) $R_D(v)=\mathcal M(\delta_v,\Pi_D)/M(D,D)$ for finite and full inputs, and $\iint u(z)\,dz\,d\Pi_D(u)=M(D,D)$.
3. (Cross-junction constant.)
$$\varrho(A,B):=\frac{M(A,B)^2}{M(A,A)\,M(B,B)}=\int r\,d\pi_A\cdot\int r^{-1}d\pi_B,\qquad r_-\le\frac{M(A,B)}{M(B,B)},\ \frac{M(A,A)}{M(A,B)}\le r_+ .$$
Hence $|\log\varrho(A,B)|\le2\gamma(A,B)$, and $\gamma(A,B)=0$ forces $M(A,B)=M(A,A)=M(B,B)$.
4. (Sandwich identities.) For every $t>0$,
$$\Sigma_{B|A|B}(t):=\int r^{-1}\,\mathcal Q^A_tr\,d\pi_B=1-\frac{e^{-t}\,\mathcal E_{B,B}V_t}{M(B,B)},\qquad
\Sigma_{A|B|A}(t):=\int r\,\mathcal Q^B_t(r^{-1})\,d\pi_A=1+\frac{e^{-t}\,\mathcal E_{A,A}V_t}{M(A,A)},$$
while $\mathcal E_{A,B}V_t=0$. Both $\Sigma_{B|A|B}(t)$ and $\Sigma_{A|B|A}(t)$ converge to $\varrho(A,B)$ as $t\to\infty$.
5. (Home-turf dichotomy.) If $\varrho(A,B)<1$ then for all large $t$, $\mathcal E_{B,B}V_t>0>\mathcal E_{A,A}V_t$: averaged over its own stationary two-sided profiles each law has the smaller expected capped minimum. If $\varrho(A,B)>1$ the signs are reversed: each law is beaten on its own profiles. In both cases the mixed average vanishes for every $t$.
6. (Periodic schedules.) Run the deterministic schedule $A^lB^lA^lB^l\cdots$ from a full input $u_0$, $u_j=K^{D_j}_1u_{j-1}$. With $\bar a_l=\sup\mathcal Q^A_lr$, $\underline a_l=\inf\mathcal Q^A_lr$, $\bar b_l=\sup\mathcal Q^B_l(r^{-1})$, $\underline b_l=\inf\mathcal Q^B_l(r^{-1})$ over normalised full inputs,
$$(\underline a_l\underline b_l)^m\le\frac{\mathbb ER_A(u_{2lm})}{R_A(u_0)}\le(\bar a_l\bar b_l)^m .$$
If the convergence $\mathcal Q^D_tg\to\int g\,d\pi_D$ is uniform over normalised full inputs for $g=r^{\pm1}$ (hypothesis (U)), then the excess pressure of the schedule is $\frac{\log\varrho(A,B)}{2l}+o(1/l)$.
7. (Prékopa–Leindler.) $\langle u,v\rangle\ge4\|u\|_{L^2}\|v\|_{L^2}$, with equality for $u=v$ even and log-concave. Hence with the single-law quantities $\ell_D=\int\|u\|_{L^2}d\Pi_D(u)$ and $\delta_D=M(D,D)/(4\ell_D^2)\ge1$,
$$M(A,B)\ge4\,\ell_A\ell_B,\qquad \varrho(A,B)\ge\frac1{\delta_A\delta_B} .$$
8. (No sign.) $\mathcal M$ is not semidefinite and satisfies neither $\mathcal M(\mu,\nu)^2\le\mathcal M(\mu,\mu)\mathcal M(\nu,\nu)$ nor the reverse inequality on rotation-invariant positive measures on compact prices.

*Proof.* (1) $\mathbb E\langle e^{-T^D_tf},e^{-g}\rangle=\int\mathbb E\exp\big(-\inf_{x,x'}\{f(x')+D_{0,t}(x',x)+g(x-z)\}\big)dz$ by Tonelli. For fixed $z$, reversal and translation invariance of the law of $D_{0,t}(\cdot,\cdot)$ give that $x'\mapsto\inf_x\{D_{0,t}(x',x)+g(x-z)\}$ has the law of $x'\mapsto(T^D_tg)(x'-z)$. This is the argument in the proof of Prop. `cross`.

(2) By the mark formula and $R_D(g)=\mathbb E\sup_xe^{-g(x)-H_D(x)}$,
$$R_D(g)=\frac{\iint u(z)\sup_xe^{-g(x)}\frac{u(z+x)}{u(z)}\,dz\,d\Pi_D(u)}{\iint u(z)\,dz\,d\Pi_D(u)}=\frac{\int\langle e^{-g},u\rangle\,d\Pi_D(u)}{\int\langle e^{-\star},u\rangle\,d\Pi_D(u)} .$$
Integrating against $\Pi_D$ and using $\int R_D\,d\Pi_D=\pi_D(1)=1$ gives that the denominator is $M(D,D)$.

(3) $\int r\,d\pi_A=\int R_B\,d\Pi_A=M(A,B)/M(B,B)$ and $\int r^{-1}d\pi_B=\int R_A\,d\Pi_B=M(A,B)/M(A,A)$ by (2) and symmetry. Lemma `extreme` gives $r_-\le r\le r_+$ on the supports.

(4) By (2), $\mathcal M(\mathcal T^A_t\Pi_B,\Pi_B)=M(B,B)\int\mathbb ER_B(e^{-T^A_tf})\,d\Pi_B$. By the kernel formula with $g=r$ and $R_Ar=R_B$, $\mathbb ER_B(K^A_tu)=R_A(u)\,\mathcal Q^A_tr([u])$, so $\mathcal M(\mathcal T^A_t\Pi_B,\Pi_B)=e^tM(B,B)\int R_A\,\mathcal Q^A_tr\,d\Pi_B=e^tM(B,B)\,\Sigma_{B|A|B}(t)$. On the other hand the eigen-identity gives $\mathcal M(\mathcal T^B_t\Pi_B,\Pi_B)=e^tM(B,B)$, and with $e^{-Z}=\int e^{-l}(l-Z)_+dl$ and $\mathbb E(l-Z)_+=l-\mathbb E\min\{l,Z\}$, exactly as in Prop. `cross`, $\mathcal M(\mathcal T^A_t\Pi_B,\Pi_B)-\mathcal M(\mathcal T^B_t\Pi_B,\Pi_B)=-\mathcal E_{B,B}V_t$. The second identity is the same with the roles exchanged, and $\mathcal E_{A,B}V_t=0$ is Prop. `cross` at equal pressures. For the limits: $r$ is bounded and continuous on normalised full inputs, so $\mathcal Q^A_tr([u])\to\int r\,d\pi_A$ for every fixed full input, and bounded convergence under $\pi_B$ gives $\Sigma_{B|A|B}(t)\to\int r^{-1}d\pi_B\int r\,d\pi_A$.

(5) is (4).

(6) Conditionally on $u_0$, $\mathbb ER_B(u_l)=R_A(u_0)\mathcal Q^A_lr([u_0])$; conditionally on $u_l$, $\mathbb ER_A(u_{2l})=R_B(u_l)\mathcal Q^B_l(r^{-1})([u_l])$. Iterate. Under (U) both products tend to $\varrho(A,B)$, and $R_A\asymp\mathbb H$, so $\frac1{2lm}\log\mathbb ER_A(u_{2lm})$ is the excess pressure measured with cell-summed endpoints.

(7) Let $w(y)=v(-y)$. Then $\langle u,v\rangle=\int\sup_{x+y=z}u(x)w(y)\,dz=4\int h(m)\,dm$ with $h(m)=\sup_{x+y=2m}u(x)w(y)$. Since $h(\frac{x+y}2)\ge\sqrt{u(x)^2w(y)^2}$, the Prékopa–Leindler inequality gives $\int h\ge\|u\|_2\|w\|_2$. If $u$ is even and log-concave, $\sup_{x+y=z}u(x)u(y)=u(z/2)^2$.

(8) For closed sets, $\langle1_K,1_L\rangle=|K-L|$. For convex bodies, averaging over rotations of $L$ and using $|K+L'|=|K|+2V(K,L')+|L'|$ with rotational mean $\frac1{4\pi}\mathrm{per}(K)\mathrm{per}(L)$ of the mixed area,
$$\overline{\langle1_K,1_L\rangle}=|K|+|L|+\frac{\mathrm{per}(K)\,\mathrm{per}(L)}{2\pi} .$$
Write $a,p$ and $a',p'$ for area and perimeter. If $p=p'$ then $\mathcal M(\mu,\nu)^2-\mathcal M(\mu,\mu)\mathcal M(\nu,\nu)=(a-a')^2\ge0$. If $a=a'$ it equals $-\frac{a}{\pi}(p-p')^2\le0$. Both cases occur with strict inequality (a disc and a square of equal perimeter; a disc and a thin rectangle of equal area). Indefiniteness: on signed combinations of rotation-averaged convex indicators the form is $2\chi a+p^2/2\pi$ in the coordinates (total mass $\chi$, total area $a$, total perimeter $p$), of signature $(+,+,-)$. $\square$

**Remarks.**

- (2) says the right Perron vector of the tilted transfer operator is the junction pairing with the left Perron vector. Together with (1) this is a Krein-space structure: all transfer operators $\mathcal T^D_t$, for all laws, are symmetric for one common indefinite form, and preserve one common cone on which the form is positive.
- If $\mathcal M$ were positive semidefinite, (3) would give $\varrho\le1$ always (switching never helps a non-adaptive schedule, every law is best on its own profiles). If it were Lorentzian, $\varrho\ge1$ always, as for mixed areas. (8) and §7 show that neither holds. In the finite model of §7 the Gram matrices of eigenmeasures are close to Lorentzian (one large positive eigenvalue, the rest mostly negative), and (7) is consistent with the tendency in the continuum: the form dominates the rank-one form $4\ell\otimes\ell$. But exact pairs with $\varrho<1$ exist.
- (7) is a cross-law inequality built from two single-law observables. It is weak for rough profiles ($\delta_D$ is the defect of log-concavity of the stationary weights) and gives no rigidity.
- The inequality $|\log\varrho|\le2\gamma$ gives a lower bound for the adaptive gain of `switchcost.tex` by a bilinear, non-adaptive quantity. The programme stated after `switchcost.tex` Thm `distinct` needs $\gamma(A,B)=0$ on a set of pairs; a necessary condition is therefore $M(A,B)=M(A,A)=M(B,B)$, equivalently $\lim_te^{-t}\mathcal E_{A,A}V_t=\lim_te^{-t}\mathcal E_{B,B}V_t=0$. I see no way to prove even this weaker statement for a pair with different exponents; nor does $k_A\ne k_B$ visibly force $\varrho\ne1$.

*Decoy audit.* Theorem C uses reversal, translation invariance and the profile inputs, not (A3) or (A6) directly. In a Riesz-type or Pareto-type continuum of fixed points it would hold verbatim wherever the profile inputs do, with $\varrho$ of either sign. It cannot distinguish the black-noise class.

---

## 5. Proposition D: the common-supersolution criterion

**Proposition D.** Let $A,B$ be pressure-normalised and assume `harmonic.tex` Thm `rigid` and `switchcost.tex` Lemma `extreme`. The following are equivalent.

1. $\gamma(A,B)=0$.
2. There is a nonnegative measurable functional $L$ on compact and full prices with $L(\star)=1$, $L(f(\cdot-z)+c)=e^{-c}L(f)$, $L(f)\ge L(g)$ for $f\le g$, and $\mathbb EL(T^D_tf)\le e^{t}L(f)$ for all $t>0$ and both $D=A$ and $D=B$.

In that case $L=R_A=R_B$ on compact prices, $H_A$ and $H_B$ define the same functional $g\mapsto\mathbb E\sup_xe^{-g(x)-H(x)}$, and $k_A=k_B$ whenever both local exponents exist.

*Proof.* (1)$\Rightarrow$(2): $r_+=r_-$ and $r(\star)=1$ give $R_A=R_B$ on finite lists, hence on full prices by Lemma `extreme`; take $L=R_A$. (2)$\Rightarrow$(1): $L$ has parameters $(1,1)=(1,p_D(1))$ for both laws, so by the last assertion of Thm `rigid` its values on compact prices are determined by each law separately: $L=R_A$ and $L=R_B$ there. So $r\equiv1$ on finite lists and $\gamma(A,B)=0$. The last statement is `switchcost.tex` Thm `distinct`. $\square$

So the switch-cost route to $\kappa_-=\kappa_+$ is equivalent to constructing, for a positive-probability set of extremal pairs, one common monotone homogeneous supersolution. This is the analogue of a common Lyapunov norm for two matrices with joint spectral radius equal to their individual spectral radii. Hölder interpolation between $R_A$ and $R_B$ fails for the reason given in §3: $\sqrt{R_AR_B}$ is a supersolution for $A$ only up to the bounded factor $\sqrt{r_+/r_-}$, uniformly in $t$, which is $e^{\gamma}$ again.

---

## 6. Proposition E: the pressure form of the Jordan constant

Track 308 reduced (R2) to Jordan points: for exact-scaling $A_j\ne B_j\to D$, the normalised secants converge to $u\in N_D$ with $c_D(u)=\lim_j(\kappa(A_j)-\kappa(B_j))/d(A_j,B_j)$ (Lemma 2), and a continuum of exponents needs $c_D\not\equiv0$ at almost every exponent (Thm 3). Track 308 §10 proposed to exclude this by a log-free $O(1/N)$ bound on unit-slab responses.

**Proposition E.** In the setting of Track 308 Lemma 2 (units in a compact range, $D$ exact-scaling with exponent $k$), for every $b>0$ and every $t\in(0,1]$,
$$\mathcal L_{D,b}(u)=-\frac{b^2e^{-tp_D(b)}}{t\,M_b(D,D)}\,\mathcal E_{D,D,b}u_t=b^{1/k}\Big[\mathcal L_{D,1}(u)-\frac{p_D(1)}{k^2}\,c_D(u)\log b\Big].\tag{6.1}$$
Consequently:

1. $c_D(u)=\dfrac{k^2}{p_D(1)\log b}\big[\mathcal L_{D,1}(u)-b^{-1/k}\mathcal L_{D,b}(u)\big]$ for any $b\ne1$: the Jordan constant is read from the stationary response at two tilts.
2. $D$ is not a Jordan point if and only if $b\mapsto b^{-1/k}\mathcal L_{D,b}(u)$ is constant for every secant tangent $u$.
3. For every secant tangent, Jordan or not, $\mathcal E_{D,D,b}u_t=-t\,e^{tp_D(b)}b^{-2}M_b(D,D)\,\mathcal L_{D,b}(u)$: in the tilted stationary ensemble the response to a slab of thickness $t$ is exactly $t$ times a function of $tp_D(b)$, with **no** logarithm in $t$.
4. If $c_D(u)\ne0$ there is exactly one pivot tilt $b_*=\exp\big(k^2\mathcal L_{D,1}(u)/(p_D(1)c_D(u))\big)$ with $\mathcal L_{D,b_*}(u)=0$. The stationary averages $\mathcal E_{D,D,b}u_t$ have strict opposite signs for $b<b_*$ and $b>b_*$, and for each $t\le1$ with $u_t\not\equiv0$ the function $u_t$ takes both strict signs on finite rational tests.

*Proof.* Exact scaling of a law $A$ with exponent $k_A$ gives $\mathbb Ee^{-bA_{0,st}(0,0)}=\mathbb Ee^{-bs^{k_A}A_{0,t}(0,0)}$, hence $p_A(bs^{k_A})=s\,p_A(b)$ and $p_A(b)=p_A(1)b^{1/k_A}$. So
$$\frac{p_{A_j}(b)-p_{B_j}(b)}{d_j}=b^{1/k_{A_j}}\frac{p_{A_j}(1)-p_{B_j}(1)}{d_j}+p_{B_j}(1)\frac{b^{1/k_{A_j}}-b^{1/k_{B_j}}}{d_j}.$$
By Lemma 2 the secants converge in the norm $n$, in particular on compact tests uniformly on boxes at each fixed $t\le1$, so `sensitivity.tex` Prop. `differential` applies at tilt $b$ and at tilt $1$: the left side tends to $\mathcal L_{D,b}(u)$ and the first term on the right to $b^{1/k}\mathcal L_{D,1}(u)$. In the second term $p_{B_j}(1)\to p_D(1)$ and $(1/k_{A_j}-1/k_{B_j})/d_j\to-c_D(u)/k^2$ by Lemma 2, so it tends to $-b^{1/k}\log b\;p_D(1)c_D(u)/k^2$. The first equality in (6.1) is the definition of $\mathcal L_{D,b}$ in Prop. `differential`, valid for every $t\le1$. Items 1–3 are rewritings. For item 4, the bracket in (6.1) is a strictly monotone affine function of $\log b$; at $b_*$ we have $\mathcal E_{D,D,b_*}u_t=0$, and Lemma `support` (a one-signed $u_t$ has a nonzero integral unless it vanishes) gives both signs. $\square$

**What this says about the proposed route.** The log-free linear slab response is *true* in the tilted stationary ensemble for every tangent, by Prop. `differential`, and it does not exclude Jordan points: the Jordan logarithm appears as $\log b$, across tilts, not as $\log N$ within one ensemble. The $\log N$ of Track 308's criterion (2.2) at a fixed point-to-point test is the same logarithm seen through the non-stationary ends of the trip. So an $O(1/N)$ slab bound proved by stationarity cannot be the missing input. What must be shown is item 2: scale covariance of the stationary response of every admissible tangent, i.e. that no admissible solution of the linearised composition equation pivots. A Jordan tangent is a perturbation that makes long trips cheaper and short trips dearer (or the reverse) around one scale $b_*$; this is exactly the mode by which $t^{k}$ becomes $t^{k+\delta}$, and the linear identities available (cross identity, derivation equation, harmonic uniqueness) are all satisfied by it identically, because each is the derivative of an identity that holds along any curve of laws in the class.

*Decoy audit.* Along any differentiable curve of exact-scaling laws with varying exponent, (6.1) holds with $c_D(u)\ne0$ by direct differentiation of $p_\theta(b)=p_\theta(1)b^{1/k(\theta)}$; the Riesz continuum is such a curve as far as the axioms other than (A3) are concerned. Proposition E is consistent with the decoy, so excluding the pivot must use (A3).

---

## 7. Numerical sanity check (exact finite model, single core, adversarial control)

The identities of Theorem C are structural: they hold for any i.i.d. layers whose kernel law is invariant under translations and transposition. I checked them in a finite model where everything is a finite matrix.

*Model.* Sites $\mathbb Z_3$ (and $\mathbb Z_4$), layer kernel $w(x,y)=\mathbf 1[x\ne y]+\omega_{xy}$ with $\omega_{xy}$ i.i.d. over ordered pairs, integer valued with a pmf depending only on the cyclic distance; $Tf(y)=\min_x\{f(x)+w(x,y)\}$; profiles modulo constants ($\min f=0$) form a finite set ($37$ states, $175$ for $L=4$); $Q[f,f']=\mathbb E[e^{-b\min Tf};Tf-\min Tf=f']$ is computed by exact enumeration of all kernel configurations; $J[f,g]=\sum_ze^{-b\min_x(f(x)+g(x-z))}$; $\Pi$, $R$ are the left and right Perron vectors.

*Commands* (each strictly single core, `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 python3 ...`, no OpenMP): `junction_toy.py L4` (14 s), `rho_search.py` (68 s), `rho_negative_pair.py` (1 s).

| Check | Reversible pair $L=3$, $b=1$ | $L=4$, $b=1$ | **Chiral control** (clockwise moves use another pmf for $A$) |
|---|---|---|---|
| $\max\lvert QJ-JQ^{\top}\rvert$ (C.1) | $1.3\cdot10^{-14}$ | $2.1\cdot10^{-13}$ | $\mathbf{5.0\cdot10^{-2}}$ |
| relative deviation of $R$ from $J\Pi$ (C.2) | $1.2\cdot10^{-14}$ | $9.8\cdot10^{-14}$ | $\mathbf{5.0\cdot10^{-2}}$ |
| $\varrho$ by junction formula (C.3) | $1.1312133095$ | $1.0486044138$ | $1.1837311$ |
| $\varrho$ by Doob chains $\int r\,d\pi_A\int r^{-1}d\pi_B$ | $1.1312133095$ | $1.0486044138$ | $\mathbf{1.1885656}$ |
| periodic schedule, $l=32$ (C.6) | $1.13121331$ | $1.04860441$ | $1.18856564$ |
| sandwich $\Sigma_{B\mid A\mid B}(32)$ (C.4) | $1.13121331$ | $1.04860441$ | $1.18856564$ |
| $2\gamma$ (C.3 bound) | $0.3253$ | $0.2197$ | $0.3965$ |
| signature of $J$ (C.8) | $(+7,-6)$, rank 13 of 37 | $(+19,-27)$ of 175 | same $J$ |

The control behaves as it should: without transposition invariance, symmetry and the representation fail at the $5\%$ level and the junction formula for $\varrho$ misses the true value (given by the Doob formula and by the periodic schedule, which do not use reversal) in the third digit. A null control $A=B$ returns $\varrho=1$, $\gamma=0$ exactly.

*Sign of $\log\varrho$.* Over 60 random reversible pairs: 58 positive, 2 negative. Over 400 further random pairs (`rho_search.py`): 398 positive, 2 negative; range $[-1.09\cdot10^{-3},\,+1.063]$; the bound $|\log\varrho|\le2\gamma$ was never violated, and is nearly attained ($1.063$ against $2\gamma=1.077$). Explicit pairs with two-decimal pmfs (`rho_negative_pair.py`):

- stay pmf $(0.02,0.16,0.82)$, move pmf $(0.63,0.12,0.25)$ against stay $(0.07,0.23,0.70)$, move $(0.83,0.10,0.07)$, tilt $1/2$: $\varrho=0.9989244$, periodic and sandwich values $0.99892440$ at $l=32$; $2\gamma=0.0158$.
- stay $(0.76,0.02,0.22)$, move $(0.14,0.56,0.30)$ against stay $(0,0.99,0.01)$, move $(0.78,0,0.22)$, tilt $4$: $\varrho=2.8952881$.

The normalised Gram matrix of the eigenmeasures of 8 random laws has eigenvalues $-0.352,\,-0.036,\,-0.0045,\,-1.2\cdot10^{-5},\,-9.7\cdot10^{-9},\,+2.8\cdot10^{-4},\,+2.1\cdot10^{-3},\,+8.39$: nearly Lorentzian, not exactly.

*What the check does and does not show.* It confirms the algebra of Theorem C(1)–(4),(6) and the claim that $\varrho$ has no sign, including for genuine eigenmeasures (Theorem C(8) only treats general positive measures). It says nothing about the continuum inputs, about exponents, or about which sign is typical for laws in $\mathcal R$; a finite cyclic model has no scaling. Following the warning of Track 310 §11.2, I do not read the 99% positivity rate as evidence of a theorem: the two exact negative pairs refute it.

---

## 8. The mandated inputs, one by one

- **Track 308 Thm 3 (Jordan tangent).** Used in Corollary A3 and Proposition E. New: the hypothesis $\mathcal R=\mathrm{Fix}$ of (S2) can be replaced by a monotone functional (A3); the Jordan constant is a two-tilt pressure quantity (E.1); a Jordan tangent pivots (E.4).
- **Track 308 §10 (log-free $O(1/N)$ slab response).** Proposition E.3: true in the stationary ensemble, for all tangents, and therefore not sufficient there.
- **`switchcost.tex` ($R_D$, $\gamma$).** Theorem C.2–C.6 and Proposition D: junction representation of $R_D$, the non-adaptive constant $\varrho$ with $|\log\varrho|\le2\gamma$, and the equivalence of $\gamma=0$ with a common supersolution.
- **`rates.tex` (strict covariance increase).** The inequalities are single-law and hold with the same form for every exponent; under exact scaling the covariance rate is scale covariant for every $k$. I found no cross-law consequence.
- **Defects v1 (polarity of lines, confinement cost).** The confinement cost $\mathfrak c(R)\asymp R^{-2(1-k)/(1+k)}$ has the same exponent as the mean slab response $h/q(h)=N^{k-1}$ at aperture $R=h^{-(1+k)/2}$ (the unit trip seen in the units of a slab of thickness $h=1/N$). So the legitimate (non-Jordan) size of a tangent on slab $j$ of $N$ is the confinement-cost scale, and a Jordan block is a logarithmic enhancement of it. This is a consistency, valid for every $k$; it does not select $k$.
- **`strongtail.tex`.** Not used. Heuristic scaling counts in two transverse dimensions give tail exponents $1/(1-k)$ (low costs: $n\approx x^{1/(1-k)}$ favourable slabs) and $3/(1-k)$ (high costs: $x\cdot n^{2+k}$ unfavourable cells), consistent for every $k$. This is a heuristic, not a theorem, and it gives no constraint.

---

## 9. Doors closed this round

1. **A Lyapunov functional alone.** By Theorem A it yields a continuum of flat invariant sets, never $\kappa_-=\kappa_+$. Any proof must contain an (R2)-type rigidity statement.
2. **A pressure Lyapunov function by soft inequalities.** Monotonicity of the pressure-clock exponent is equivalent to log-log convexity of every $p_D$ (Theorem B). Hölder and harmonic uniqueness give only convexity, i.e. the one-sided bound of B.3.
3. **A sign for the cross-junction constant.** Neither $\varrho\le1$ (Hilbert-type positivity; would make non-adaptive switching always costly) nor $\varrho\ge1$ (Brunn–Minkowski type) is true: Theorem C.8 and the explicit pairs of §7. This extends Track 308 §9 (no $\Gamma\ge0$, no spatial reflection positivity) to the time-junction form.
4. **Log-free slab response as the (R2) input.** Proposition E.3.
5. **Order rigidity.** Two exact-scaling laws ordered on point trips at one duration have equal exponents, but only because $t^{k_A}$ and $t^{k_B}$ cross at $t=1$; the hypothesis is never available and the statement is empty for the problem.
6. **Hölder interpolation between $R_A$ and $R_B$** as a common supersolution: it loses exactly $e^{\gamma}$ (Proposition D, last paragraph).

---

## 10. The exact remaining obstacles

**(O-A) Case A, (R1)/(R3).** Needed: one continuous functional on $\mathcal R$, monotone along $X_T$, whose flat invariant sets have a single exponent each. The only candidate with an exact formula is the pressure clock, and for it the missing statement is

> for every $D\in\mathcal R$ and $b_1<b_2$: $\;p_D(\sqrt{b_1b_2})\le\sqrt{p_D(b_1)\,p_D(b_2)}$ (or the reverse for all $D$),

equivalently a functional with parameters $(\sqrt{b_1b_2},\sqrt{p_D(b_1)p_D(b_2)})$ (Theorem B.2(d)), equivalently the tilted variance bound $p\,p''\ge p'(p'-p/b)$. Even if proved, Theorem A shows the outcome is a Case B continuum of clock-exact sets. One then still needs (S) (clock-exact implies exact-scaling, i.e. no log-periodic modulation at a fixed exponent) or an extension of Track 308 Lemma 2 to clock-exact invariant sets.

**(O-B) Case B, (R2).** Needed, for almost every $k$ and every exact-scaling $D\in\mathcal R$ with exponent $k$: $\dim N_D\le1$, and for $u\in N_D$

> $b\mapsto b^{-1/k}\,\mathcal L_{D,b}(u)$ is constant, i.e. $\dfrac{b^{2-1/k}e^{-tp_D(b)}}{M_b(D,D)}\,\mathcal E_{D,D,b}u_t$ does not depend on $b$

(Proposition E.2). Every linear identity I know is blind to this, because each is satisfied along any curve of laws in the class. The exclusion has to use that the perturbed object is again a *law with separated-region independence*: the Riesz continuum satisfies the other axioms and has pivoting tangents. In the black-noise class a first-order perturbation preserving independent increments has, formally, no $L^2$ score (the score of a product over slabs is an additive $L^2$ functional, and these lie in $H_{\mathrm{lin}}=\{0\}$), so there is no Hilbert-space spectral theory to appeal to, and by Theorem C.8 the natural bilinear form is indefinite. Stated in physical terms, (O-B) is the absence of a marginal operator at the strong-coupling fixed point in two transverse dimensions; I have no rigorous handle on it.

**What I would try next, in order.** (i) Decide (S) or extend Lemma 2: this is a finite-dimensional linear problem in $\mathcal E_D$ along a compact invariant set of the scaling group and looks tractable. (ii) Test the variance inequality in (O-A) on the tilted stationary measure using `rates.tex` (it is a lower bound on a tilted variance rate, which is the kind of quantity `rates.tex` controls for untilted trips). (iii) For (O-B), look for a *nonlinear* constraint on pivoting tangents from (A3): a pivot at tilt $b_*$ changes the sign of the stationary response across scales, and the product-coupling theorem (Track 308 Thm 7) restricts how two laws differing by such a tangent can be coupled locally.
