# Track 163 · Spectral exclusion for the fixed-scale operator $K_b$: a Galilean ladder, a super-CLT theorem in 1+1D, and the irreducible obstruction in 2+1D

*Cross-family (Opus) attack on Local Wall A, (TI). Read-only inputs: Track 159 §§1–2, 6, 7; Track 138 §§1–4, 7; the independent note `response.tex` (Theorems 1, 6). All section, equation and theorem numbers of the form "159 (36b)", "138 Lemma 3.3" refer to those documents. Numbers without prefix refer to this report.*

## Results

Throughout, $\dim\in\{1,2\}$ is the transverse dimension, $2\xi=1+\kappa$, $\alpha=\kappa/\xi$, $\gamma=1-\alpha$, $\beta=2\gamma$, $z=1/\xi$. In 1+1D, $(\kappa,\alpha,\gamma,\beta,z)=(1/3,1/2,1/2,1,3/2)$. In 2+1D at the benchmark $\kappa=7/29$, $(\alpha,\gamma,\beta,z)=(7/18,11/18,11/9,29/18)$. The scaling relation $2\xi=1+\kappa$ is used in the single form
$$
 z=1+\gamma ,
 \tag{0.1}
$$
which holds in every dimension: $1/\xi-1=(1-\xi)/\xi$ and $\gamma=(\xi-\kappa)/\xi$, and $1-\xi=\xi-\kappa$ is $2\xi=1+\kappa$.

1. **An exact Galilean ladder (all dimensions, new).** Let $S_v$ add $v\cdot x$ to the state and $\tau_v$ translate it. The boost $\mathcal G_v=\tau_v S_v$ satisfies, on bounded local tests,
$$
 \mathcal G_v K_c=K_c\,\mathcal G_{c^{-\gamma}v}\qquad(c>1).
 \tag{0.2}
$$
This is the operator-level form of the stationary tilt rule $\mu^vK_c=\mu^{c^{-\gamma}v}$ of 159 §7.1, which is its image under $\mu$. The proof uses only shear covariance, translation covariance and (0.1). Its generator $\mathcal G=D+\nabla$ (state-tilt derivative plus translation generator) obeys $K_c\mathcal G=c^{\gamma}\mathcal G K_c$. So $\mathcal G$ **lowers the exponent of every eigenvector by exactly $\gamma$** and maps tilt-null eigenvectors to tilt-null eigenvectors (Theorem 2.3).

2. **Reduction to Galilean-invariant obstructions (all dimensions).** Write $\mathcal N_d$ for the tilt-null generalized eigenvectors of $K_b$ with $\mathrm{Re}\,\Delta\le d$. Theorem 7.1 of Track 159 says (TI) holds strictly past $d$ iff $\mathcal N_d=0$. By the ladder, for every $d\le\beta$, $\mathcal N_d\neq0$ forces a nonzero **Galilean-invariant** element of $\mathcal N_d$, that is, one with $\mathcal G\Phi=0$, equivalently $\Phi(\tau_vh+v\cdot x)=\Phi(h)$. There is an independent check through the translation-invariant duals of 159 §7.2: every spectral projection, at $\mathrm{Re}\,\Delta\le\beta$, of a bounded affine-invariant test is itself Galilean-invariant (Theorem 2.5). The whole (TI) problem up to $\beta$ therefore lives in the class of observables "seen from a Galilean-covariant marker". The observables read at a moving cut in 138 §3 live in a closely related frame: by 138 Lemma 3.2 they are pointwise tilt-invariant.

3. **1+1D: (TI) strictly past the CLT threshold $W^{-1/2}$, with no Brownian motion and no Burke (Theorem 3.2).** Combine 138 Theorem 3.1, which uses only the *Braids* clone comparison and a moving cut, with the dichotomy 159 (36b). Section 3.1 checks the dichotomy line by line in 1+1D. This gives $\varepsilon>0$ with
$$
 \big\|\|\pi_*P_t-\pi_*\mu\|_{\rm TV}\big\|_p\le C_pW^{-1/2-\varepsilon}\quad\text{for every }p<\infty .
$$
Equivalently $\mathcal N_{1/2+\varepsilon}=0$. With the ladder, every element of $\mathcal N_1$ is Galilean-invariant (Corollary 3.3).

4. **1+1D: shock density and a gradient bound past $\beta_{1D}$ (Theorem 3.4).** In one dimension the argmin map is monotone. So the expected number of cuts in a window of length $W$ is at most the number of distinct origins, which has logarithmic moments by *Midpoints*. Hence the stationary probability that the unit window sees two origins is $O(W^{-1}\log^CW)$. Feeding this into an exact fluctuation–dissipation identity (2.6) gives $\|\nabla_y\mathcal P_tF\|_{L^1}\le C_FW^{-3/2+\epsilon}$ for smooth affine-invariant cylinders. This improves 159's $W^{-1-a_1/2}$ to the "spatial derivative of $U$" exponent $1+\gamma=3/2$. As a result all dual eigenfunctionals with $\mathrm{Re}\,\Delta<3/2$ are translation-invariant.

5. **1+1D: the window $(1/2,1]$ is reduced to one number (Theorem 3.5).** Let $c$ be any admissible exponent in 138 Lemma 3.3 (relaxation of the signed observable seen from a cut). Then (TI) holds strictly past
$$
 d_c=\tfrac12+\tfrac{c}{1+c}.
$$
Reaching $\beta_{1D}=1$ requires $c>1$ with the present moving-cut bookkeeping. The only 1D input not yet available in quantitative form is the spectral gap of the cut-recentred chain of 138 §4.1. The ladder shows that this chain is the natural home of the Galilean-invariant obstruction.

6. **2+1D: what lifts and what does not (§4).** Everything in items 1–2 is dimension-free, and so are the IR monotonicity (Proposition 2.1), the fluctuation–dissipation identity (2.6), the exact coarea representation (Proposition 2.7) and the flat identity (Proposition 4.2). Two things are planar:
   * the bound on shock density by counting origins, which needs the order of origins;
   * the **orientation of shocks**. In 1D, ordering fixes which side of a cut carries the left origin, and the flat identity then forces the Palm mean of the cut observable to vanish. In 2D the flat identity pins only the **first moment in the origin offset** of the shock-Palm mean (Proposition 4.3). Higher angular modes are unconstrained.

7. **2+1D targets.** For **Target 2A** ($d=1$) the exact reduction is this. (TI) strictly past 1 holds iff no Galilean-invariant tilt-null eigenvector has $\mathrm{Re}\,\Delta\le1$. A sufficient condition is that the $W$-averaged signed boundary observable of flow images of level sets gains $o(W^{-\alpha})=o(W^{-7/18})$ in $L^2$ over its trivial size $W^{-1}$, along one sequence (Theorem 4.4). For **Target 2B**, a hypothetical extraneous $\Phi$ with $1<\mathrm{Re}\,\Delta\le11/9$ has ladder image $\mathcal G\Phi$ in the window $(7/18,11/18]$. So, once Target 2A is established, $\Phi$ must itself be Galilean-invariant. Under a stated codimension-one shock-density hypothesis (H$_{\rm sh}$), its dual is translation-invariant and its IR mass obeys $\|\phi_R*\Phi\|\ge R^{-\mathrm{Re}\,\Delta}\|\phi_1*\Phi\|$. The shock-kink count (density $W^{-1}$ times kink amplitude $W^{-\gamma}$) predicts the first non-polynomial exponent at $1+\gamma=29/18>11/9$, in every dimension (§4.5).

8. **A no-go for soft arguments (§4.6).** Adjoin to the profile a passive scalar transported by the argmin map. This keeps the Markov property, scaling, translation covariance, the Galilean ladder, positivity and two-branch synchronization of the height. Yet the extended operator acquires the eigenvalue $b^{-1}$ exactly, from shock indicators. Weapons (i), (iii) and (v) therefore cannot by themselves clear $d=1$. Any proof must use that observables see shocks only **through the height**, at amplitude $W^{-\gamma}$.

**What is not proved here.** I do not prove (TI) past $\beta_{1D}=1$ in 1+1D. I do not prove (TI) past $d=1$ or past $\beta=11/9$ in 2+1D. Items 3–4 are new theorems relative to the stated inputs. Items 1–2 are exact identities and reductions; the domain issues are listed explicitly in Lemma 2.4. Items 5–7 are reductions to explicitly named estimates.

### Status table

| Statement | Dim. | Status | Inputs beyond 159 §1 |
| --- | --- | --- | --- |
| Joint eigenvectors $K_c\Phi=c^{-\Delta}\Phi$ (Lemma 1.1) | any | proved | none |
| $J$-annihilation; weapon (i) exhausted (Prop. 1.2) | any | proved | 159 §7.3 functionals $J_k$ |
| IR monotonicity $R^{\mathrm{Re}\Delta}\Vert \phi_R*\Phi\Vert _2\uparrow$ (Prop. 2.1) | any | proved | none |
| Galilean boost identity (0.2) on bounded local tests | any | proved | shear, translation, (0.1) |
| Ladder $K_c\mathcal G=c^\gamma\mathcal GK_c$ on eigenvectors (Thm. 2.3) | any | proved modulo domain Lemma 2.4 | Thm. 2.1 of 159 for the domain |
| Projections of affine-invariant tests are Galilean-invariant (Thm. 2.5) | any | proved modulo Lemma 2.4 | 159 §7.2 translation decay |
| Fluctuation–dissipation identity (2.6) | any | proved | envelope theorem, a.s. unique origins at fixed sites |
| Coarea representation (Prop. 2.7) | any | proved (exact identity) | finite competitive origins (*Midpoints*) |
| (TI) strictly past $1/2$ (Thm. 3.2) | 1 | **proved** | 1D versions of 159 §1 inputs; *Braids* clone |
| Shock density $O(W^{-1}\log^C W)$ and gradient $O(W^{-3/2+\epsilon})$ (Thm. 3.4) | 1 | **proved** | planar order of origins |
| (TI) past $\tfrac12+\tfrac{c}{1+c}$ (Thm. 3.5) | 1 | proved reduction | the exponent $c$ of 138 Lemma 3.3 |
| (TI) past $\beta_{1D}=1$ | 1 | **open**; equivalent to excluding Galilean-invariant $\Phi$ in $(1/2,1]$ | cut-chain gap $c>1$ suffices |
| Shock orientation: only the first moment pinned (Prop. 4.3) | 2 | proved (identity) / diagnostic | none |
| Target 2A, $d=1$ | 2 | **open**; reduced to Thm. 4.4 gain $o(W^{-7/18})$ | — |
| Target 2B, $(1,11/9]$ | 2 | **open**; conditional structure theorem (Thm. 4.5) | Target 2A, (H$_{\rm sh}$) |
| Passive-scalar no-go (§4.6) | any | heuristic model | — |

## 0. Conventions

I follow 159 §§1, 6, 7. $T_{0,t}h(y)=\inf_x\{h(x)+D_{0,t}(x,y)\}$, profiles are taken modulo constants, $\tau_yh=h(y+\cdot)-h(y)$, and $\mu$ is the stationary zero-slope law. For $c>1$,
$$
 (K_cF)(h)=\mathbb E\,F\big(c^{\alpha}(T_{0,t_c}h)(\cdot/c)\big),\qquad t_c=1-c^{-z},
$$
so $K_bK_c=K_{bc}$. $\mathcal X=\mathcal X_{s,m}$ is the space of 159 §7.1 with $s>\beta$ (or $s>d$ for the threshold $d$ under study), $m\gamma>s$ and $\alpha<a<\alpha+s/m$. On test functions, $(\tau_yF)(h)=F(\tau_yh)$ and $(S_vF)(h)=F(h+v\cdot x)$. The stationary tilt is $\mu^v F=\mu(S_vF)$. $\phi_R(y)=R^{-\dim}\phi(y/R)$, with $\phi$ the centred Gaussian density normalised so that $|\widehat\phi(k)|^2=e^{-|k|^2}$. For $F$ in $L^2(\mu)$, $\phi_R*F=\int\phi_R(y)\tau_yF\,dy$ is a Bochner integral in $L^2(\mu)$; translations act unitarily and strongly continuously there (159 §7.2).

$J=(J_0,J_1,J_2)$ denotes the row of stationary mean and first and second mean tilt responses, $J_kF=\partial_v^k\mu^vF|_{v=0}$. These are bounded on the space of 159 (38) by 159 §7.3 and satisfy 159 (39) at a fixed point:
$$
 J_kK_c=c^{-k\gamma}J_k .
 \tag{0.3}
$$
A vector is **tilt-null** if $J\Phi=0$. Write $E_\lambda$ for the generalized eigenspace of $K_b$ at $\lambda$ and $E_{\ge d}=\bigoplus_{|\lambda|\ge b^{-d}}E_\lambda$, which is finite-dimensional for $d<s$ by 159 (30). Put
$$
 \mathcal N_d=E_{\ge d}\cap\ker J .
$$

## 1. The obstruction space

**Lemma 1.1 (joint eigenvectors).** Each $E_\lambda$ with $|\lambda|>b^{-s}$ is invariant under every $K_c$, $c>1$. There is a complex matrix $A_\lambda$ on $E_\lambda$ with $K_c|_{E_\lambda}=c^{-A_\lambda}$ for all $c>1$ and $b^{-A_\lambda}=K_b|_{E_\lambda}$. In particular $E_\lambda$ contains a nonzero joint eigenvector, $K_c\Phi=c^{-\Delta}\Phi$ for all $c>1$, with $b^{-\Delta}=\lambda$.

*Proof.* $K_c$ commutes with $K_b$ and is bounded on $\mathcal X$ (159 (31); for $c$ near 1 use $K_c=K_{bc}K_b^{-1}$ on $E_\lambda$, where $K_b$ is invertible). So it preserves the Riesz projection's range. On the finite-dimensional space $E_\lambda$, $c\mapsto K_c|_{E_\lambda}$ is a homomorphism of the multiplicative semigroup $(1,\infty)$ into $GL(E_\lambda)$. It is measurable: by (33) of 159, $L^1(\mu)$ is a norm on $E_\lambda$, and $c\mapsto\mu(G\,K_c\Phi)$ is measurable by Fubini for bounded $G$. A measurable homomorphism of $((1,\infty),\cdot)$ into a finite-dimensional matrix group is continuous; this is the classical Hille–Phillips theorem for measurable semigroups. Hence it equals $c^{-A}$ for some $A$, and any eigenvector of $A$ is a joint eigenvector. $\square$

The exponent $\Delta$ is thereby fixed by the whole semigroup, not just modulo $2\pi i/\log b$. Since $K_c$ is a Markov contraction preserving $\mu$ and has the stationary law as unique invariant state (the cone property of *Rays* gives $K_b^nF\to\mu F$ for bounded local $F$), we have $\mathrm{Re}\,\Delta\ge0$, with $\mathrm{Re}\,\Delta=0$ only for constants.

**Proposition 1.2 (weapon (i) is $J$-annihilation, and nothing more).** For a joint eigenvector with exponent $\Delta$, $J_k\Phi=0$ unless $\Delta=k\gamma$. For every bounded centred affine-invariant test $F$ and every $\lambda$, the projection $P_\lambda F$ is tilt-null. More generally, on a Jordan chain, $J_k$ vanishes on $E_\lambda$ unless $\lambda=b^{-k\gamma}$.

*Proof.* (0.3) gives $c^{-\Delta}J_k\Phi=c^{-k\gamma}J_k\Phi$ for all $c$. For the projection, (0.3) implies $J_k(w-K_b)^{-1}=(w-b^{-k\gamma})^{-1}J_k$, so $J_kP_\lambda=\mathbf 1_{\lambda=b^{-k\gamma}}J_k$. An affine-invariant centred $F$ has $\mu^vF=\mu F=0$ for all $v$, so $JF=0$. $\square$

So the $C^\infty$ tilt-vanishing of item (i) of the brief is *built into* the obstruction class. Consider an extraneous vector at $b^{-\gamma}$ or $b^{-2\gamma}$ lying in $\ker J$. It is as harmful as one at any other exponent, and no further information can be extracted from the stationary tilt function. More precisely, for a tilt-null joint eigenvector, $v\mapsto\mu^v\Phi$ (defined through the cutoff of 159 §7.3 whenever it is defined) satisfies $g(\lambda v)=\lambda^{\Delta/\gamma}g(v)$ and is smooth at $0$ with vanishing $2$-jet. It is therefore identically zero when $\mathrm{Re}\,\Delta\le2\gamma$, or when $\Delta/\gamma\notin\mathbb N$. This is consistent with, and adds nothing to, tilt-nullity.

**Proposition 1.3 (the spectral form of (TI)).** Let $0<d<\min(s,3\gamma)$. Then (TI) with exponent $d$ in place of $\beta$ holds with a strict power margin, in every finite moment, iff $\mathcal N_d=0$.

*Proof sketch.* "If": by Proposition 1.2, the projections of bounded centred affine-invariant tests lie in $\mathcal N_d$, so 159 Theorem 7.1 applies. "Only if": the proof of 159 Theorem 6.1 uses (TI) only through (25), with exponent $\beta+\zeta'$. With $d$ in place of $\beta$ (and $d<3\gamma$ so that the third-order telescoping still gains), it gives $\|\mathcal P_tG\|_1=O(W^{-d-\delta})$ for every bounded local $G$ with $JG=0$ after subtraction of the probes of 159 Corollary 7.3. Hence $P_\lambda G\in\mathrm{span}$(probe directions) for $|\lambda|\ge b^{-d}$. Bounded local tests have dense image under $K_b$ in $K_b\mathcal X\supset E_\lambda$; this is the dominated-convergence argument of 159 Corollary 7.2, with domination by the envelope $E_R$ instead of a constant. So projections of bounded local tests span $E_\lambda$, and $\ker J\cap E_{\ge d}=0$. $\square$

## 2. Dimension-free identities

Everything in this section uses only the covariances of the continuum law: composition, independent slabs, translation and shear invariance, exact scaling, and (0.1). It also uses the space $\mathcal X$ and the support property 159 (33). No planarity or path ordering enters, and no Brownian or integrable input.

### 2.1. Translation and infrared monotonicity

For every $c>1$ and $y$, pointwise at every state,
$$
 K_c\tau_y=\tau_{y/c}K_c .
 \tag{2.1}
$$
Indeed $\tau_y[g(\cdot/c)]=(\tau_{y/c}g)(\cdot/c)$, and $T_{0,t}\tau_{y/c}h$ has the law of $\tau_{y/c}T_{0,t}h$.

**Proposition 2.1 (exact IR monotonicity).** Let $\Phi\in\mathcal X$ be a nonzero joint eigenvector with exponent $\Delta$ and $\mu\Phi=0$. Then $R\mapsto R^{\mathrm{Re}\,\Delta}\|\phi_R*\Phi\|_{L^2(\mu)}$ is nondecreasing and strictly positive on $(0,\infty)$. In particular
$$
 \|\phi_R*\Phi\|_{L^2(\mu)}\ \ge\ R^{-\mathrm{Re}\,\Delta}\,\|\phi_1*\Phi\|_{L^2(\mu)}>0\qquad(R\ge1).
 \tag{2.2}
$$
Equivalently, the translation spectral measure $\rho_\Phi$ of $\Phi$ under $\mu$ satisfies $\int e^{-R^2|k|^2}\rho_\Phi(dk)\ge R^{-2\mathrm{Re}\,\Delta}\int e^{-|k|^2}\rho_\Phi(dk)$.

*Proof.* $\Phi\in L^2(\mu)$ because the envelope in 159 (29) has all stationary moments. By (2.1) and a change of variables,
$$
 K_c(\phi_R*\Phi)=\int\phi_R(y)\tau_{y/c}K_c\Phi\,dy=c^{-\Delta}\phi_{R/c}*\Phi .
$$
$K_c$ is a $\mu$-preserving Markov operator, hence an $L^2(\mu)$ contraction. So $\|\phi_{R/c}*\Phi\|\le c^{\mathrm{Re}\,\Delta}\|\phi_R*\Phi\|$, which is the monotonicity with $R_1=R/c<R_2=R$. Positivity: $\|\phi_R*\Phi\|^2=\int e^{-R^2|k|^2}\rho_\Phi(dk)$, and $\rho_\Phi\neq0$ because $\Phi\neq0$ in $L^2(\mu)$ by 159 (33). $\square$

For a Jordan chain of length $j+1$ the same argument gives the lower bound with an extra factor $(\log R)^j$ for the top vector. Proposition 2.1 is the eigenvector form of the lower half of 159 (36b). It has two consequences used below.

* **(CLT criterion.)** If a nonzero tilt-null joint eigenvector satisfies $\|\phi_R*\Phi\|_2=o(R^{-\mathrm{Re}\,\Delta})$ along one sequence $R\to\infty$, we have a contradiction. In particular, if its stationary translates have summable covariance, so that $\|\phi_R*\Phi\|_2=O(R^{-\dim/2})$, then $\mathrm{Re}\,\Delta\ge\dim/2$. At the threshold $\mathrm{Re}\,\Delta=\dim/2$ one needs the hyperuniform statement $o(R^{-\dim/2})$.
* **(Why the CLT criterion cannot be applied to all of $\mathcal X$.)** The slope eigenvector $U$ ($\Delta=\gamma$) satisfies $\|\phi_R*U\|_2\asymp R^{-\gamma}$: the average of a gradient over $B_R$ is a boundary term of size $R^{\alpha-1}$. In 2+1D this exceeds $R^{-1}$, so summable covariance fails on $\mathcal X$. Second-difference functionals of an $\alpha$-rough field have covariance decay $r^{2\alpha-4}$, which is integrable in two dimensions. But eigenvectors of $K_b$ are not affine-invariant (159 (41a)). This is why the decorrelation has to be proved for the Galilean-invariant class of §2.2, not for $\mu$ in general.

### 2.2. The Galilean boost and the ladder

Write $(\mathcal G_vF)(h)=F(\tau_vh+v\cdot x)$, so that $\mathcal G_v=\tau_vS_v=S_v\tau_v$ and $\mu\,\mathcal G_v=\mu^v$ (the stationary law is translation invariant modulo constants). $K_c$ is defined on states plus linear functions, since the quadratic kinetic term localizes the infimum (159 §7.1, "the tilt identity concerns bounded observable evaluations on tilted profiles").

**Lemma 2.2 (boost covariance).** For every bounded local test $F$, every state $h$, $c>1$ and $v\in\mathbb R^{\dim}$,
$$
 (\mathcal G_vK_cF)(h)=(K_c\,\mathcal G_{c^{-\gamma}v}F)(h).
 \tag{2.3}
$$

*Proof.* Put $t=t_c$. Shear invariance of the whole cost field (159 (5), 138 §1) gives, jointly in the terminal variable and modulo constants, $T_{0,t}(g+v\cdot x)(y)\stackrel{\rm law}{=}(T_{0,t}g)(y-tv)+v\cdot y$. Translation invariance gives $T_{0,t}(\tau_vh)(u)\stackrel{\rm law}{=}(T_{0,t}h)(u+v)$, again jointly and modulo constants. Hence
$$
 T_{0,t}(\tau_vh+v\cdot x)(y)\stackrel{\rm law}{=}(T_{0,t}h)(y+(1-t)v)+v\cdot y=(T_{0,t}h)(y+c^{-z}v)+v\cdot y .
$$
Rescale with $y=x/c$ and write $g=c^\alpha(T_{0,t}h)(\cdot/c)$. The output becomes $g(x+c^{1-z}v)+c^{\alpha-1}v\cdot x$. By (0.1), $c^{1-z}=c^{-\gamma}=c^{\alpha-1}$. So the output is $\tau_{c^{-\gamma}v}g+c^{-\gamma}v\cdot x$ modulo constants, i.e. the boost of $g$ by $c^{-\gamma}v$. Take expectations. $\square$

Applying $\mu$ to (2.3) recovers $\mu^vK_c=\mu^{c^{-\gamma}v}$ of 159 §7.1. Thus (2.3) is the "unintegrated" tilt identity. The essential point is that the input tilt is converted into an output tilt **plus an output translation**, and the two recombine into a boost at the smaller scale precisely because $z=1+\gamma$. The derivative $\mathcal G=\partial_v\mathcal G_v|_{v=0}=D+\nabla$ (state-tilt derivative plus translation generator) satisfies formally
$$
 \mathcal G K_c=c^{-\gamma}K_c\,\mathcal G,\qquad\text{equivalently}\qquad K_c\mathcal G=c^{\gamma}\mathcal G K_c .
 \tag{2.4}
$$

**Lemma 2.4 (domain; sketched).** Let $\Phi\in E_\lambda$, $|\lambda|>b^{-s}$. For every state $h$ the map $v\mapsto(\mathcal G_v\Phi)(h):=\lambda^{-1}(K_b\mathcal G_{b^{-\gamma}v}\Phi)(h)$ is differentiable at $v=0$. The derivative $\mathcal G\Phi$ lies in $\mathcal X_{s,m'}$ for some $m'\ge m$ with $m'\gamma>s$, and (2.4) holds on $E_\lambda$. Moreover $\mathcal G P_\lambda F=P_{b^\gamma\lambda}\mathcal G F$ for bounded local $F$ with $DF$ and $\nabla F$ bounded.

*Sketch.* The definition is forced by (2.3) and is consistent: iterating gives the same function for $K_b^n$. Differentiability: the test $\mathcal G_{b^{-\gamma}v}\Phi$ is evaluated after the slab of $K_b$, whose last unit slab smooths terminal translations and terminal tilts in total variation with derivative bounds $C_jW^{Cj\nu}$ (159 Theorem 2.1 and §6.3). The input boost acts on the output law as such a terminal translation plus tilt, by the computation in Lemma 2.2. So the pointwise derivative exists, with bounds polynomial in the evolved envelope. Membership in $\mathcal X$: repeat the localization estimate 159 (31) for the differentiated kernel. The extra factor is a polynomial in the anchored oscillation, which is absorbed by raising $m$ to $m'$. The intertwining follows by differentiating (2.3) under the expectation. The statement for $P_\lambda$ follows by differentiating $\mathcal G_vK_b^n=K_b^n\mathcal G_{b^{-n\gamma}v}$ (iterated (2.3)) and comparing the finite-rank spectral parts of $K_b^n$ on both sides as $n\to\infty$. I have checked the structure of this argument but have not written out the bookkeeping on (31); this is the one technical gap in §§2.2–2.3. $\square$

**Theorem 2.3 (Galilean ladder).** Assume Lemma 2.4. If $K_c\Phi=c^{-\Delta}\Phi$ for all $c$, then each component of $\mathcal G\Phi$ satisfies
$$
 K_c(\mathcal G\Phi)=c^{-(\Delta-\gamma)}\,\mathcal G\Phi .
$$
If moreover $\Phi$ is tilt-null and $\mathrm{Re}\,\Delta<3\gamma$, then $\mathcal G\Phi$ is tilt-null. Consequently:

1. every tilt-null joint eigenvector with $\mathrm{Re}\,\Delta\le\gamma$ is **Galilean-invariant**, $\mathcal G\Phi=0$;
2. for a tilt-null joint eigenvector with $\gamma<\mathrm{Re}\,\Delta\le2\gamma=\beta$, $\mathcal G\Phi$ is a Galilean-invariant tilt-null vector with exponent $\Delta-\gamma$, and $\mathcal G^2\Phi=0$.

*Proof.* The eigen-relation is (2.4). For tilt-nullity, $\mu\,\mathcal G_i\Phi=\mu D_i\Phi+\mu\nabla_i\Phi=J_{1,i}\Phi$, since $\mu$ is translation invariant. Likewise $\mu^v\nabla_i=0$ for every $v$, because $\mu^v$ is translation invariant modulo constants, and $\mu^v D_i\Phi=\partial_{u_i}\mu^{v+u}\Phi|_{u=0}$. Hence $J_k(\mathcal G_i\Phi)=(J_{k+1}\Phi)_{i}$. Now $\mathcal G\Phi$ has exponent $\Delta-\gamma$. By Proposition 1.2, $J_k\mathcal G\Phi$ can be nonzero only if $\Delta-\gamma=k\gamma$, that is $\Delta=(k+1)\gamma$. For $k=0,1$ this gives $J_1\Phi$ or $J_2\Phi$, both zero. For $k=2$ it needs $\Delta=3\gamma$, which is excluded.

For (1): Lemma 1.1 and the remark after it say exponents satisfy $\mathrm{Re}\ge0$, with equality only for constants. If $\mathrm{Re}(\Delta-\gamma)<0$, then $\mathcal G\Phi=0$. If $\mathrm{Re}(\Delta-\gamma)=0$, then $\mathcal G\Phi$ is constant and equals $\mu\,\mathcal G\Phi=J_1\Phi=0$. For (2), apply (1) to $\mathcal G\Phi$. $\square$

Generalized eigenvectors are handled the same way. (2.4) gives $\mathcal G P_\lambda=P_{b^\gamma\lambda}\mathcal G$ through the Riesz integral, because $\mathcal G(w-K_b)^{-1}=b^\gamma(b^\gamma w-K_b)^{-1}\mathcal G$. So $\mathcal G$ maps $\mathcal N_d\cap E_\lambda$ into $\mathcal N_{d-\gamma}\cap E_{b^\gamma\lambda}$.

**Corollary 2.6 (reduction to the Galilean-invariant core).** Assume Lemma 2.4. Let $0<d\le\beta$ (and $d<s$). If $\mathcal N_d\neq0$, then $\mathcal N_d$ contains a nonzero Galilean-invariant joint eigenvector. Hence, by Proposition 1.3,
$$
 \text{(TI) strictly past }d\iff\mathcal N_d\cap\ker\mathcal G=0 .
$$

*Proof.* $\mathcal N_d\cap E_\lambda$ is $K_c$-invariant by (0.3), so Lemma 1.1 gives a joint eigenvector $\Phi\neq0$ in it. If $\mathcal G\Phi=0$ we are done. Otherwise some component $\mathcal G_i\Phi\neq0$ is, by Theorem 2.3(2), a Galilean-invariant element of $\mathcal N_{d-\gamma}\subset\mathcal N_d$. $\square$

**Interpretation.** $\mathcal G\Phi=0$ means $\Phi(\tau_vh+v\cdot x)=\Phi(h)$: $\Phi$ is constant on orbits of the boost group. That group is the symmetry of unit-time evolution, since by (2.3) an input boost by $v$ becomes an output boost by $c^{-\gamma}v$. Examples include $F(\tau_{Y(h)}h)$ with $F$ affine-invariant and $Y$ a marker that is translation-covariant and tilt-invariant (for instance the position of a maximum of an affine-invariant local functional). For an affine-invariant $F$, (2.3) gives $\mathcal G_vK_cF=K_c\tau_{c^{-\gamma}v}F$. So $K_cF$ is Galilean-invariant up to a window shift of size $c^{-\gamma}|v|$, and Theorem 2.5 below shows that this shift is invisible to every spectral projection with $\mathrm{Re}\,\Delta\le\beta$. The obstruction therefore consists of observables "read in the characteristic frame". The moving cut of 138 §3 is a frame of this kind: 138 Lemma 3.2 shows that observables read at a cut are pointwise tilt-invariant, which removes exactly the transport $-tv$ that obstructs affine invariance of $K_cF$ (159 (41a)). This is the structural reason the moving-cut method is well suited to this class.

**Theorem 2.5 (projections of affine-invariant tests are Galilean-invariant).** Assume Lemma 2.4. Let $F$ be a bounded affine-invariant local test, and $|\lambda|\ge b^{-d}$ with $d<1+\gamma+a_1/2$, where $a_1>0$ is the exponent of 159 §7.2. Then $\mathcal G P_\lambda F=0$.

*Proof.* By 159 §7.2, every fixed translation difference $\tau_yF-F$ has prediction $O(W^{-1-a_1/2})$ in $L^1$, uniformly for $|y|\le1$. So $P_{\lambda'}(\tau_yF-F)=0$ whenever $b^{-1-a_1/2}<|\lambda'|$. Let $F_\epsilon=\phi_\epsilon*F$. It is affine-invariant and bounded, it has a bounded translation derivative $\nabla F_\epsilon=-\int\nabla\phi_\epsilon(y)\,\tau_yF\,dy$, and $DF_\epsilon=0$. Since $\int\nabla\phi_\epsilon=0$, $\nabla F_\epsilon$ is a superposition of translation differences, so $P_{\lambda'}\nabla F_\epsilon=0$ in that range. Also $P_\lambda F_\epsilon=P_\lambda F$ by the same fact applied at $\lambda$; when $|\lambda|\le b^{-1-a_1/2}$ use instead the limit $\epsilon\to0$ in $\mathcal X$ after one application of $K_b$, as in 159 Corollary 7.2. Hence $\mathcal G P_\lambda F=\mathcal G P_\lambda F_\epsilon=P_{b^\gamma\lambda}\mathcal G F_\epsilon=P_{b^\gamma\lambda}\nabla F_\epsilon=0$, because the exponent of $b^\gamma\lambda$ has real part $\le d-\gamma<1+a_1/2$. $\square$

Theorem 2.5 reaches the conclusion of Corollary 2.6 directly, for the tests that matter. Its range covers $(1,11/9]$ in 2+1D as soon as $a_1>0$. In 1+1D, Theorem 3.4 below enlarges the translation range to $\mathrm{Re}\,\Delta'<3/2$, hence $d<2$.

### 2.3. A fluctuation–dissipation identity

Let $F(h)=f\big((h(x_i))_{i\le m}\big)$ with $f\in C^1_b$ invariant under $(c+v\cdot x_i)_i$. Thus $\sum_i\partial_if=0$ and $\sum_i\partial_if\,x_i=0$. For a state $h$ let $Z_h(y)$ be the origin of $T_{0,t}h$ at $y$, almost surely unique for fixed $y$ (the uniqueness argument of `response.tex` §2 applies to any independent continuous price). Put $\Psi_h(y)=\mathbb E\,F(\tau_yT_{0,t}h)$.

**Proposition 2.9 (FDT).** For every state $h$ and $t>0$, $\Psi_h$ is differentiable at $0$ and
$$
 \mathbb E\sum_{i}\partial_if\big((T_{0,t}h(x_j))_j\big)\,\big(Z_h(x_i)-Z_h(x_1)\big)=-t\,\nabla\Psi_h(0).
 \tag{2.6}
$$

*Proof.* By shear, $\mathbb E\,F(T_{0,t}(h+v\cdot x))=\Psi_h(-tv)$. On the left, $v\mapsto T_{0,t}(h+v\cdot x)(x_i)$ is an infimum of affine functions of $v$, hence concave. Its derivative is $Z_h(x_i)$ wherever the origin is unique, so almost surely at $v=0$. Difference quotients are dominated by origin displacements, which have all moments by quadratic localization and 159 (1). So the left side is differentiable at $v=0$, with derivative $\mathbb E\sum_i\partial_if\,Z_h(x_i)$. Subtract $Z_h(x_1)\sum_i\partial_if=0$. $\square$

At flat input in 1D, the right side vanishes by translation invariance, and (2.6) becomes the starting point of 138 Lemma 3.2. In any dimension, (2.6) is the integrated form of (2.4) on affine-invariant tests: $DK_tF=-t\nabla K_tF$. Its use is quantitative. **The left side vanishes unless the sites see two different origins**, and then it is at most $W$ times a logarithm in the units of $t$. So
$$
 \|\nabla_y\mathcal P_tF\|_{L^1(\mu)}\le C_f\,t^{-1}W(\log W)^C\,\mathbb P(\mathcal M_t)^{1-1/p}
 = C_f\,W^{-\gamma}(\log W)^C\,\mathbb P(\mathcal M_t)^{1-1/p},
 \tag{2.7}
$$
for every $p<\infty$. Here $\mathcal M_t$ is the event that the stencil $\{x_i\}$ sees at least two origins under stationary input, and $t^{-1}W=W^{1-z}=W^{-\gamma}$ by (0.1). The **shock density** $\mathbb P(\mathcal M_t)$ is the only geometric input.

### 2.4. A coarea representation of the infrared average

Use the setting of 138 §3.2 in any dimension. Two independent stationary inputs evolve through one common slab of duration $t$, giving middle profiles $h_0,h_1$. Then $d_0=h_1-h_0$ (anchored at $0$), $h_\lambda=h_0+\lambda d_0$, and a fresh second slab of duration $t$ follows. Let $Z_\lambda$ be the origin map of the second slab for input $h_\lambda$, let $\mathbb E_2$ integrate the second slab, and set $A_a=\{d_0>a\}$, a level set in input space.

**Proposition 2.7 (coarea identity).** For the $F$ of §2.3 and any integrable kernel $\phi$,
$$
 \int\phi(x)\big[F(\tau_xTh_1)-F(\tau_xTh_0)\big]dx=\int_0^1\!\!d\lambda\int_{\mathbb R}\!da\;\mathcal B(\lambda,a),
$$
$$
 \mathcal B(\lambda,a)=\int\phi(x)\sum_i\partial_if\big(\tau_xTh_\lambda\big)\,\mathbf 1\big[Z_\lambda(x+x_i)\in A_a\big]\,dx .
$$

*Proof.* The justification of 138 (13) is dimension-free. The terminal values are concave in $\lambda$, and at differentiability points the derivative is $d_0(Z_\lambda)$. Write $d_0(Z)=\int_{\mathbb R}(\mathbf 1[d_0(Z)>a]-\mathbf 1[0>a])\,da$ and use $\sum_i\partial_if=0$ to drop the second indicator. Fubini is justified because, on a realization, all origins for sites in $B_{CW\log W}$ lie in such a ball, where $|d_0|\le W^\alpha(\log W)^C$ with all moments. Kernel tails are handled by stationarity. $\square$

Unlike 138 (12)–(13), this needs **no bounded variation of $d_0$ and no cut**. The 1D Stieltjes integral over cut positions $a_0$ against $dd_0$ (which needed the Monge property) is replaced by an integral over levels $a$. The level sets enter only through which competitive origins they contain.

**Theorem 2.8 (boundary criterion).** Take $\phi=\phi_{W_2}$, $W_2=w(2t)$, so that $|\widehat\phi(k)|^2=e^{-W_2^2|k|^2}$. Define
$$
 \mathfrak b_F(t)=\sup_{0\le\lambda\le1}\Big\|\int_{\mathbb R}\big|\mathbb E_2\,\mathcal B(\lambda,a)\big|\,da\Big\|_{L^2}.
$$
Then
$$
 \int e^{-W_2^2|k|^2}\,d\sigma^F_{2t}(k)\le\tfrac12\,\mathfrak b_F(t)^2 .
 \tag{2.8}
$$
Consequently, by 159 (36b) and Proposition 1.3, (TI) holds strictly past $d$ as soon as, for each $F$ in the countable system of 159 Corollary 7.2, $\liminf_{t\to\infty}W^{d}\,\mathfrak b_F(t)=0$. Moreover
$$
 \mathfrak b_F(t)\le C_F\,W^{\alpha}(\log W)^C\,\sup_\lambda\mathbb P(\mathcal M^\lambda_t)^{1-1/p},
 \tag{2.9}
$$
where $\mathcal M^\lambda_t$ is the multiple-origin event for the stationary-increment input $h_\lambda$.

*Proof.* Let $\Delta$ be the difference of the $\phi$-averaged terminal tests for the two inputs. $\mathbb E[\Delta\mid H^0,H^1]$ is the difference of two independent copies of $\phi*M_{2t}F$, so its $L^2$ norm squared is $2\|\phi*\mathcal P_{2t}F\|^2_2=2\int e^{-W_2^2|k|^2}d\sigma^F_{2t}$. Jensen gives $\|\mathbb E[\Delta\mid H]\|_2\le\|\mathbb E_2\Delta\|_2$, and Proposition 2.7 bounds the latter by $\mathfrak b_F$. For (2.9): for each $x$, $\int da\,|\sum_i\partial_if\,\mathbf 1[Z(x+x_i)\in A_a]|$ is at most $\|\nabla f\|_1$ times the oscillation of $d_0$ over the origins of the stencil. That oscillation vanishes off $\mathcal M^\lambda(x)$ and is $O(W^\alpha\log^C W)$ with all moments. Then use Hölder and stationarity of increments of $h_\lambda$. $\square$

With shock density $\mathbb P(\mathcal M_t)=O(W^{-1+\epsilon})$, (2.9) gives the **trivial level** $\mathfrak b_F=O(W^{-\gamma+\epsilon})$, hence (TI) past every $d<\gamma$. Past $d\ge\gamma$ one needs a **signed gain** of $o(W^{-(d-\gamma)})$ in $\mathfrak b_F$:

| target | 1+1D gain needed | 2+1D gain needed |
| --- | --- | --- |
| $d=1$ | $W^{-1/2}$ | $W^{-\alpha}=W^{-7/18}$ |
| $d=\beta$ | $W^{-1/2}$ ($\beta=1$) | $W^{-\gamma}=W^{-11/18}$ |

## 3. Part 1 · The 1+1D proving ground (no Brownian motion, no Burke, no integrability)

Here $\dim=1$, $\kappa=1/3$, $\alpha=\gamma=1/2$, $\beta_{1D}=1$, $z=3/2$. The inputs are the 1+1D versions of 159 §1 (*Rays* Theorems A, B, *Braids*, *Midpoints*, *Pairs*), together with the *Braids* clone comparison in the form used in 138 §3. None of the statements of these inputs refers to planarity. In one transverse dimension they are the same axioms, and several become easier because path ordering is available. No formula for the stationary law is used anywhere.

**A remark on the premise.** The brief says it is "known" that 1+1D (TI) holds past $W^{-1}$ because the stationary increments of the directed landscape are Brownian. Brownian stationarity identifies $\mu$. It does not by itself give a quantitative rate for the conditional law $P_t(h)$ on the affine quotient. I know of no proof of 1+1D (TI) past $W^{-1}$ in the whole-ball total-variation form with all moments, even with integrable input. The heuristic in §4.5 (shock density $W^{-1}$ times kink amplitude $W^{-1/2}$) predicts the first extraneous exponent at $3/2$, consistent with the brief's expectation. Below I treat 1D (TI) past 1 as an open target.

### 3.1. The reduction of Track 159 holds verbatim in 1+1D

| Ingredient of 159 Theorem 7.1, (33), Corollary 7.2, (36b) | Uses planarity? | 1+1D status |
| --- | --- | --- |
| Theorem 2.1 (TV smoothness under terminal tilt, translation, vertical shift): shear (5), bend lemma, witness count of *Pairs*, finite lists of *Midpoints* | no; the dimension enters only through polynomial net sizes | holds, with smaller nets |
| Localization (31) and the atomic space $\mathcal X_{s,m}$ | no | holds for $s>d$, $m\gamma>s$, $\alpha<a<\alpha+s/m$ |
| Compactness through (32) and its product completion | no | holds |
| Fredholm argument, essential radius $b^{-s}$ | no (abstract) | holds |
| Support property (33)–(34) through prescribed wells (*Pairs*, "a finite list of prescribed minima") | no | holds |
| Corollary 7.2 (fixed tests suffice) | no | holds |
| (36a)–(36b): Gaussian injectivity, Jordan form, $L^2$ monotonicity in $t$ | no | holds with $\int e^{-W^2k^2}d\sigma$ on $\mathbb R$ and normalization $W^{2d}$ for every $0<d<s$ |
| Translation decay $O(W^{-1-a_1/2})$ of 159 §7.2 (cone proposition + Theorem 2.1) | no | holds; improved in Theorem 3.4 |

The statement of (36b) in 159 is written "for each of $d=1,\beta$". Its proof uses $d$ only through $|\lambda|\ge b^{-d}$ and the normalization $W^{2d}$, so it holds for every $0<d<s$ in either dimension.

### 3.2. Super-CLT (TI) in 1+1D

**Theorem 3.2.** In 1+1D, under the inputs above, there is $\varepsilon>0$ such that for every $p<\infty$
$$
 \big\|\|\pi_*P_t-\pi_*\mu\|_{\rm TV}\big\|_p\le C_pW^{-1/2-\varepsilon},\qquad W=w(t)\ge2,
$$
with the supremum over the whole affine-quotient unit ball inside the moment. Equivalently $\mathcal N_{1/2+\varepsilon}=0$: $K_b$ has no tilt-null generalized eigenvector with $\mathrm{Re}\,\Delta\le1/2+\varepsilon$.

*Proof.* Let $F$ be a real or imaginary part of $\exp\big(i\sum_j\theta_jh(x_j)\big)$ with $\sum_j\theta_j=0=\sum_j\theta_jx_j$. These form the countable smooth determining system of 159 Corollary 7.2 (rational frequencies, finite lists in a dense set containing the reference points). Each is a $C^\infty_b$ cylinder invariant under addition of $(c+vx_j)_j$, so it lies in the scope of 138 Theorem 3.1. That theorem gives $\epsilon_0,\delta>0$, independent of $F$, with $L\,\sigma^F_s([-1/L,1/L])\le C_FW^{-\delta}$ for $L=W^{1-\epsilon}$, $0\le\epsilon\le\epsilon_0$, $W=w(s)$. Put $\eta=\min(\epsilon_0,\delta/2)$. Then
$$
 \int e^{-W^2k^2}\,d\sigma^F_s(k)\le\sigma^F_s(|k|\le W^{-1+\eta})+e^{-W^{2\eta}}\sigma^F_s(\mathbb R)
 \le C_FW^{-1+\eta-\delta}+C\,e^{-W^{2\eta}}\le C_FW^{-1-\delta/2}.
$$
So $W^{2\cdot(1/2)}\int e^{-W^2k^2}d\sigma^F_s\to0$ for every $F$ of the system. In the proof of (36b), a nonzero projection of a single test $F_j$ at modulus $\ge b^{-d}$ forces $\liminf W^{2d}\int e^{-W^2k^2}d\sigma^{F_j}>0$ for that same test. Hence no projection at modulus $\ge b^{-1/2}$ survives, and by finiteness of the spectrum outside $b^{-s}$ none survives at modulus $\ge b^{-1/2-\varepsilon}$ for some $\varepsilon>0$. 159 Corollary 7.2 gives the strict margin in every moment. The equivalence with $\mathcal N_{1/2+\varepsilon}=0$ is Proposition 1.3. $\square$

The exponent $\varepsilon$ is not explicit, because $\delta$ in 138 Theorem 3.1 comes from a renewal argument. Theorem 3.2 is the 1+1D analogue of Target 2A, one CLT threshold lower: $d=\dim/2$ in both cases. It is proved entirely from the *Braids* clone comparison, the moving cut and the quasi-compactness of 159.

**Corollary 3.3 (1+1D: the obstruction is Galilean-invariant).** Assume Lemma 2.4. Every tilt-null generalized eigenvector of $K_b$ with $\mathrm{Re}\,\Delta\le1+\varepsilon$ is annihilated by $\mathcal G$. Hence (TI) strictly past $\beta_{1D}=1$ holds iff there is no nonzero **Galilean-invariant**, tilt-null joint eigenvector with $1/2+\varepsilon<\mathrm{Re}\,\Delta\le1$.

*Proof.* By Theorem 2.3, $\mathcal G\Phi$ is tilt-null with exponent $\Delta-1/2$, of real part $\le1/2+\varepsilon$. It vanishes by Theorem 3.2. $\square$

### 3.3. Shock density and the gradient bound in 1+1D

**Theorem 3.4.** Let the input have stationary increments with $N$ of 138 §1 in every $L^p$ (for instance $\mu$, or the interpolated middle profile $h_\lambda$ of §2.4). For a stencil in $[-R_*,R_*]$ and $t\ge2$, the probability $\mathbb P(\mathcal M_t)$ that the stencil sees two distinct origins satisfies
$$
 \mathbb P(\mathcal M_t)\le C\,R_*\,W^{-1}(\log W)^C .
 \tag{3.1}
$$
Consequently, for smooth affine-invariant cylinders $F$, every $\epsilon>0$ and every $p<\infty$,
$$
 \|\nabla_y\mathcal P_tF\|_{L^1(\mu)}\le C_{F,\epsilon}W^{-3/2+\epsilon},\qquad
 \|\mathcal P_t(\tau_yF-F)\|_{L^1(\mu)}\le C_{F,\epsilon}|y|\,W^{-3/2+\epsilon}.
 \tag{3.2}
$$
All dual eigenfunctionals of $K_b$ with $\mathrm{Re}\,\Delta<3/2$ are translation-invariant. Theorem 2.5 holds in 1+1D for every $d<2$.

*Proof.* Use the leftmost origin map $Z$. It is nondecreasing (Monge, 138 §3.1), and on a bounded window it takes finitely many values. For a window of length $W$ the number $N_{\rm orig}$ of distinct origins has all moments bounded by $C(\log W)^C$: this is *Midpoints*, "Counting distinct restrictions", applied in the units of $t$ to the restriction of optimal paths to the first end piece, exactly as in 159 §2.2. The jump points of $Z$ form a point process whose law is translation invariant, because the input has stationary increments and the noise is translation invariant. Its intensity $\rho$ satisfies $W\rho=\mathbb E\,\#\{\text{jumps in }[0,W]\}\le\mathbb E N_{\rm orig}([0,W])\le C(\log W)^C$. Since origins at fixed sites are almost surely unique, $\mathcal M_t$ forces a jump of $Z$ in $[-R_*,R_*]$, so $\mathbb P(\mathcal M_t)\le2R_*\rho$. This is (3.1).

For (3.2), insert (3.1) into (2.7) with $t^{-1}W=W^{-1/2}$, and take $p$ large. The second bound integrates the first along the segment from $0$ to $y$. For the spectral statement, the output translation $y$ at unit scale commutes with the rescaling in $K_b^n$, so $\|K_b^n(\tau_yF-F)\|_{L^1(\mu)}=\|\mathcal P_{t_n}(\tau_yF-F)\|_{L^1(\mu)}\le C|y|\,b^{-n(3/2-\epsilon)}$. The Jordan argument of 159 §7.2 then kills every projection with $\mathrm{Re}\,\Delta<3/2$. $\square$

Theorem 3.4 improves the translation exponent of 159 §7.2 from $1+a_1/2$ to $1+\gamma=3/2$, the exponent of a spatial derivative of $U$. Its proof uses planarity in one place only: bounding the shock intensity by counting origins. In 2+1D the analogous statement is the hypothesis

> **(H$_{\rm sh}$)** For stationary-increment inputs with polynomial moments, $\mathbb P(\mathcal M_t)\le C_\epsilon W^{-1+\epsilon}$ for unit stencils.

This is a codimension-one statement: shock curves of total length $O(W\log^CW)$ in a ball of radius $W$. A bound on the number of origin cells does not imply it, because the cell boundaries could be long. With (H$_{\rm sh}$), (2.7) gives the 2+1D gradient bound $W^{-1-\gamma+\epsilon}=W^{-29/18+\epsilon}$, past $\beta=11/9$.

### 3.4. The window $(1/2,1]$ reduced to the cut-relaxation exponent

**Theorem 3.5.** Let $c>0$ be an exponent for which 138 Lemma 3.3 holds: for remaining spatial scale $W'$, $|\mathbb E\,Q(\tau_{Y(a_0)}T h)|\le C(1+N_0)^C W'^{-c}$. Then 1+1D (TI) holds strictly past
$$
 d_c=\frac12+\frac{c}{1+c}.
$$
In particular (TI) past $\beta_{1D}=1$ follows from 138 Lemma 3.3 with any $c>1$.

*Proof.* Run 138 §3.3 with $L=W_2=w(2t)$ (that is, $\epsilon=0$, permitted there) and a free stopping scale $W'$ in place of $W^{1/2}$. Estimate (14) becomes $|\mathbb E_2D_\lambda(a_0)|\le C(1+N_0)^CL^{-1}(W'^{-c}+W'/L)$. The moving-cut replacement costs $L^{-2}W'$ and Lemma 3.3 costs $L^{-1}W'^{-c}$. The bounded-variation bound (12) and the annulus truncation then give, as in (15),
$$
 \Big\|\mathbb E_2\int\phi_L(x)\big(F(\tau_xTh_1)-F(\tau_xTh_0)\big)dx\Big\|_2\le C_{F,\eta}\,W^{\alpha+\eta}L^{-1}\big(W'^{-c}+W'/L\big).
$$
Choose $W'=W^{1/(1+c)}$. With $\alpha=1/2$ and $L\asymp W$, the Gaussian average satisfies $\int e^{-W_2^2k^2}d\sigma^F_{2t}\le C W^{-1-2c/(1+c)+2\eta}$, by the Jensen step in the proof of Theorem 2.8. Then $W^{2d}$ times this tends to $0$ if $2d<1+2c/(1+c)$, and (36b) with Corollary 7.2 concludes. $\square$

*Remarks.* (a) The renewal proof of 138 §4 gives $c=c'/\log b$ with $c'$ a coupling rate, so $c$ is positive but tiny, and $d_c$ only slightly exceeds $1/2$. This is consistent with Theorem 3.2. (b) The loss $W'/L$ comes from replacing $\phi_L(Y)$ by $\phi_L(Y')$. Without it the condition would be $c>d-1/2$, i.e. $c>1/2$ for $\beta_{1D}$. Removing it needs the first moment $\mathbb E[(Y-Y')Q\mid\mathcal F_{\rm stop}]$ to relax as well. (c) The natural value of $c$ is the spectral gap, on the Galilean-type frame, of the cut-recentred chain $\tilde K_b$ of 138 §4.1 ($h\mapsto b^\alpha(u(Y+\cdot/b)-u(Y))$). By 138 Lemma 3.2, $\tilde K_b$ maps tilt-invariant observables to tilt-invariant observables pointwise, which $K_b$ does not (159 (41a)). The quasi-compactness proof of 159 §7.1 should apply to $\tilde K_b$ (the cut is a measurable functional of finitely many competitive origins), but I have not checked the compactness step through (32) with a random recentring. So I do not claim a finite-spectrum statement for $\tilde K_b$.

### 3.5. The six weapons in 1+1D

| Weapon | What it gives, exactly | Dimension-free? |
| --- | --- | --- |
| (i) $C^\infty$ tilt vanishing | $J$-annihilation (Prop. 1.2). It is *built into* $\mathcal N_d$ and yields nothing further: on a tilt-null eigenvector $\mu^v\Phi\equiv0$ for $\mathrm{Re}\,\Delta\le2\gamma$ | yes |
| (ii) Pointwise evaluation (flat, narrow wedge, wells) | (33) makes $L^1(\mu)$ a norm on $E_{\ge d}$; flat evaluation gives the deterministic coefficients of 159 Cor. 7.3. A linear eigen-relation $(K_c\Phi)(h)=c^{-\Delta}\Phi(h)$ at special states is compatible with any $\Delta$: evaluating at a state measures a coefficient, not a rate | yes |
| (iii) Translation | IR monotonicity (Prop. 2.1); translation-invariant duals up to $\mathrm{Re}\,\Delta<3/2$ (Thm. 3.4); with (iv)–(v) it gives Galilean invariance of the obstruction (Thm. 2.5) | yes, except the shock-density bound |
| (iv) Harmonicity, two-branch synchronization, moving cut | $\lambda^{-n}\Phi(h_n)$ is a martingale for the rescaled chain. A coupling with failure $\rho^n$ excludes $\vert \lambda\vert >\rho$: this is the positive exponent $a_1$. Agreement modulo constants cannot beat $W^{-\gamma}$ (159 §7.4), but a Galilean-invariant $\Phi$ only needs agreement **modulo boosts**, which this obstruction does not affect. The moving cut gives Thm. 3.2 and Thm. 3.5 | coupling yes; cut no |
| (v) Order, min-plus, positivity | $T(h_1\wedge h_2)=Th_1\wedge Th_2$ is the shock mechanism; $K_b\ge0$ gives conjugate symmetry and simplicity of the eigenvalue $1$. No exclusion: §4.6 gives a model with all the order structure and an eigenvalue at $\Delta=1$ | yes |
| (vi) Dilation derivative (`response.tex` Thm. 1) | Generator of $c\mapsto K_c$ on min-type functionals $h\mapsto\min_z(h(z)+g(z))$: dilation response equals the radial-displacement correlation, $O(h^\eta)$ uniform. It gives virial identities at the level of $\mu$ (all zero for $\mu\Phi=0$, since $\mu$ is dilation invariant), not constraints on eigenvectors. Min-type functionals do not linearly span $\mathcal X$ | yes |

### 3.6. Where planarity is used in 1+1D

Planarity enters the 1D argument in exactly four places.

1. **Shock intensity by counting origins** (Theorem 3.4): uses the monotone origin map.
2. **Bounded variation (138 (12)) and the cut representation (138 (13))**: uses Monge. Proposition 2.7 replaces both by the coarea identity, so this use is *removable*.
3. **Composition of cuts** $Y_{12}=Y_2\circ Y_1$: makes the cut-recentred process a homogeneous Markov chain (138 §4.1), on which the renewal coupling runs.
4. **Orientation of shocks**: the left cell always carries the left origin. At flat input, (2.6) then forces the Palm mean of the single cut observable to vanish (138 Lemma 3.2). §4.2 shows that in 2D the same identity pins only one moment.

Everything else used here is dimension-free: Theorem 7.1, (33), (36b), Lemma 7.5, (2.3)–(2.4), Proposition 2.1, (2.6), (2.8)–(2.9) and Theorem 3.2's use of (36b).

## 4. Part 2 · Lifting to 2+1D

Here $\dim=2$ and $(\alpha,\gamma,\beta,z)=(7/18,11/18,11/9,29/18)$.

### 4.1. What lifts verbatim

The following hold in 2+1D with the same proofs:

* 159 Theorem 7.1, (33), Corollary 7.2 and (36b), for every $0<d<s$;
* Lemma 1.1 and Propositions 1.2–1.3;
* the IR monotonicity, Proposition 2.1;
* the boost covariance (2.3), the ladder (Theorem 2.3) and Corollary 2.6, modulo Lemma 2.4;
* Theorem 2.5, with translation range $1+a_1/2$ from 159 §7.2;
* the FDT identity (2.6) and the gradient bound (2.7) in terms of shock density;
* the coarea representation and boundary criterion, Proposition 2.7 and Theorem 2.8;
* two-branch synchronization, 159 Lemma 7.5.

Two consequences are worth isolating.

**Corollary 4.1 (2+1D).** Assume Lemma 2.4.
1. Every tilt-null generalized eigenvector with $\mathrm{Re}\,\Delta\le\gamma=11/18$ is Galilean-invariant. A tilt-null eigenvector with $11/18<\mathrm{Re}\,\Delta\le11/9$ has Galilean-invariant ladder image at $\Delta-11/18$.
2. (TI) strictly past $1$ (respectively past $11/9$) holds iff there is no nonzero Galilean-invariant tilt-null eigenvector with $\mathrm{Re}\,\Delta\le1$ (respectively $\le11/9$).
3. Under (H$_{\rm sh}$), (2.9) gives $\mathfrak b_F=O(W^{-\gamma+\epsilon})$, so (TI) holds strictly past **every $d<11/18$**. The same hypothesis gives translation-invariant duals for all $\mathrm{Re}\,\Delta<29/18$.

Item 3 is conditional, but its only hypothesis is the codimension-one shock count (H$_{\rm sh}$). With it, 2+1D (TI) would pass the $U$ level $\gamma$, which is the exponent at which the linear response $U_t$ itself lives.

### 4.2. The flat identity in any dimension, and the orientation of shocks

**Proposition 4.2 (flat identity).** Let the input be flat, $F$ as in §2.3, $e$ a unit vector, and $\Omega_e=\{y:Z(y)\cdot e>0\}$ the terminal region fed by the half-space $\{z\cdot e>0\}$. Then for every $t>0$
$$
 \int_{\mathbb R}\mathbb E\Big[\sum_i\partial_if\big((\tau_{-ae}T_{0,t}0)(x_j)\big)\,\mathbf 1\big[x_i-ae\in\Omega_e\big]\Big]\,da=0 .
 \tag{4.1}
$$

*Proof.* At flat input the right side of (2.6) vanishes by translation invariance. Write $(Z(x_i)-Z(x_1))\cdot e=\int(\mathbf 1[Z(x_i)\cdot e>a]-\mathbf 1[Z(x_1)\cdot e>a])\,da$, use $\sum_i\partial_if=0$, and translate the environment by $-ae$ in each term. $\square$

In 1+1D, $\Omega_e=(Y(0),\infty)$ and (4.1) is 138 (10). In 2+1D, $\partial\Omega_e$ is a union of shock arcs, with no single marked point.

To compare with what the coarea representation needs, localize at shocks. Away from triple junctions (density $O(W^{-2})$ per unit area, hence an $O(W^{\alpha-2})$ contribution, negligible for $d\le\beta$), a stencil meeting the shock set meets one arc separating two cells with origins $z_\pm$. Let $\delta=z_+-z_-$. Let $\bar q_+$ be the integral across the arc of the stencil observable with the indicator of the $z_+$ side. Relabelling gives $\bar q_-=-\bar q_+$, since $\sum_i\partial_if=0$. Write $\Lambda$ for the intensity of shock arc length by offset $\delta$, and
$$
 g(\delta)=\mathbb E_{\rm sh}\big[\bar q_+\mid\delta\big],\qquad g(-\delta)=-g(\delta),
$$
for the shock-Palm mean. It is odd by construction.

**Proposition 4.3 (orientation diagnostic).** Under the localization above:
1. In any dimension, (4.1) is equivalent, up to junction terms, to the vector identity $\int g(\delta)\,\delta\,\Lambda(d\delta)=0$.
2. In the coarea representation, a level set $A$ selects the arc with signed weight $w_A(\delta)=\mathbb P(z_+\in A,z_-\notin A\mid\cdot)-\mathbb P(z_-\in A,z_+\notin A\mid\cdot)$. The required cancellation is $\int g\,w_A\,\Lambda\approx0$.
3. In 1+1D, ordering forces every boundary point $a_0$ of $A$ to select the shock whose gap contains $a_0$. Its asymptotic local law is the same for every $a_0$, namely the $|\delta|$-weighted Palm law conditioned on a uniform position in the gap. So $w_A$ is always a positive multiple of the half-line weight, and (1) gives the full cancellation. This is the content of 138 Lemma 3.2 combined with Lemma 3.3.
4. In 2+1D, $\partial A$ for a rough level set of $d_0$ is not straight at the scale $|\delta|\asymp W$. So $w_A$ ranges over essentially arbitrary odd functions, while (1) controls only the projection of $g$ on linear functions of $\delta$ (the first angular harmonic). **Higher odd angular harmonics of $g$ are unconstrained by every identity in this report.**

*Proof.* (1): in (4.1) the arc between $z_\pm$ is crossed by the $a$-integral over a set of length $|\delta\cdot e|$, with the sign of $\delta\cdot e$. Sum over arcs and use stationarity along $e^\perp$. (2) is Proposition 2.7 localized at arcs. (3) and (4) are geometric descriptions of $w_A$. $\square$

**Heuristic: the kink expansion.** Near a shock the window profile is the minimum of two branch profiles. To leading order these differ by an affine function whose slope is the difference of branch velocities, $\delta/t$, of size $W^{1-z}=W^{-\gamma}$. If $g$ depends on the configuration only through this kink to the orders that matter, then $g=g_1+g_3+\cdots$ with $g_k$ homogeneous of degree $k$ in $\delta/t$. Even orders vanish by oddness. Applying (1) at every scale $t$ separates the orders. Then:

* $g_1(\delta)=\kappa_f\cdot\delta/t$, and (1) gives $\mathrm{Cov}_\Lambda(\delta)\,\kappa_f=0$, so $\kappa_f=0$ by isotropy. **The linear kink response cancels in both dimensions.**
* In 1+1D every odd $g_k$ is a multiple of $\delta^k$, and (1) kills it. In 2+1D the degree-3 harmonic ($\cos3\theta$) survives, at size $W^{-3\gamma}$.

The two hypotheses below isolate exactly what this heuristic needs.

### 4.3. Target 2A ($d=1$)

**Theorem 4.4 (reduction of Target 2A).** Let $\theta>0$ and suppose the boundary observable has a signed gain $W^{-\theta}$ over its trivial size (2.9):

> **(H$_{\rm bd}(\theta)$)** $\mathfrak b_F(t)\le C_{F,\epsilon}\,W^{\alpha-1-\theta+\epsilon}$ for each $F$ in the system of 159 Corollary 7.2, along some sequence $t\to\infty$.

Then (TI) holds strictly past every $d<\gamma+\theta$. In particular:
* Target 2A ((TI) strictly past $1$) follows from (H$_{\rm bd}(\theta)$) with $\theta>\alpha=7/18$;
* Target 2B ((TI) strictly past $11/9$) follows from $\theta>\gamma=11/18$;
* (H$_{\rm sh}$) alone gives $\theta=0$, and with it (TI) past every $d<11/18$.

*Proof.* $\alpha-1=-\gamma$. Theorem 2.8 needs $\liminf W^d\mathfrak b_F=0$, which holds for $d<\gamma+\theta$. $\square$

**What (H$_{\rm bd}$) means.** It is a *local Palm statement at shocks*: the stencil, seen across a shock of the flow image of a level set, must feel the shock only at order $W^{-\theta}$ after averaging. The kink amplitude is $W^{-\gamma}$, so

* "the window feels a shock only through its kink" gives $\theta=\gamma=11/18$, which clears $d=1$ with margin $\gamma-\alpha=2/9$;
* adding the cancellation of the linear kink response (Proposition 4.3 and the heuristic) gives $\theta=3\gamma$, which clears $\beta$.

The margin $2/9$ is the same number that appears in the comparison at the end of 159 §7.4 ("clears $\beta$ at the benchmark if $\eta_{\rm nc}>2/9$"). There it arose from a different, shell-based estimate.

**A suggested bootstrap (heuristic, not proved).** Write the shock-Palm conditional mean as (kink part) plus (deviation of each branch's local law from $\mu$). By 159 Corollary 7.3, (TI) past $d$ extends to point inputs with deterministic coefficients. A single branch is a point-to-window cost, so its local law would then deviate at order $W^{-\min(d,\beta)}$ beyond deterministic terms. If, in addition, the minimum of two branches differing by an affine function of slope $s$ changes the affine-quotient law by $O(|s|)$, one gets $\theta\ge\min(\gamma,d)$. This holds when the kink lies in the Cameron–Martin-type space of the local law, which for an $\alpha$-rough field in $\dim=2$ needs $\alpha<1/2$; the benchmark $7/18$ satisfies this. The resulting map $d\mapsto\gamma+\min(\gamma,d)$ goes from any $a_1>0$ to $\gamma+a_1$ and then to $2\gamma=\beta$ in two steps. Each arrow is a heuristic: joint control of two branches that share their final noise, and a Cameron–Martin property of $\mu$, are both unproved. I record it because it shows that the missing ingredient is **local**: a Palm statement at one shock, not a global infrared estimate.

### 4.4. Target 2B: the window $(1,11/9]$

Recall that no spatial derivative of $\{1,U,Q\}$ lies in $(1,11/9]$, because $1+\gamma=29/18>22/18$.

**Theorem 4.5 (anatomy of a hypothetical extraneous eigenvector).** Assume Lemma 2.4. Let $\Phi\neq0$ be a joint eigenvector in $\mathcal N_{11/9}$, $K_c\Phi=c^{-\Delta}\Phi$ for all $c$, with $1<\mathrm{Re}\,\Delta\le11/9$. Then:

1. **(tilt)** $J\Phi=0$, and $\mu^v\Phi\equiv0$ wherever defined.
2. **(Galilean)** $\mathcal G\Phi=0$ in either of two cases:
   * $\Phi$ lies in the span of the projections $P_\lambda F$ of bounded affine-invariant tests (Theorem 2.5, since $\mathrm{Re}\,\Delta<1+\gamma+a_1/2$);
   * $\mathcal N_{11/18}=0$ (the ladder: $\mathcal G\Phi$ would be tilt-null with real part in $(7/18,11/18]$).

   In general, $\mathcal G\Phi$ is a Galilean-invariant element of $\mathcal N_{11/18}$.
3. **(infrared)** $\|\phi_R*\Phi\|_{L^2(\mu)}\ge R^{-\mathrm{Re}\,\Delta}\|\phi_1*\Phi\|_{L^2(\mu)}$. So its translation spectral measure satisfies $\rho_\Phi(B_r)\ge c\,r^{2\mathrm{Re}\,\Delta}\ge c\,r^{22/9}$ for $r\le1$. This allows hyperuniformity at $k=0$, since $2\,\mathrm{Re}\,\Delta>2$, but the infrared mass cannot vanish faster than $r^{22/9}$.
4. **(duals)** Under (H$_{\rm sh}$), its dual eigenfunctional is translation-invariant.
5. **(boundary visibility)** If $F$ is a test of the system of 159 Corollary 7.2 with nonzero projection on the eigenvalue of $\Phi$, then $\liminf_W W^{\mathrm{Re}\,\Delta}\mathfrak b_F(t)>0$, by Theorem 2.8 and (36b). Equivalently (H$_{\rm bd}(\theta)$) fails for that $F$ for every $\theta>\mathrm{Re}\,\Delta-\gamma\in(7/18,11/18]$.

*Proof.* Items 1–4 restate Proposition 1.2, Theorems 2.3 and 2.5, Proposition 2.1 and Theorem 3.4's argument with (H$_{\rm sh}$). Item 5 is the contrapositive of Theorem 2.8. $\square$

**The sharpest irreducible obstruction.** Combine item 5 with Proposition 4.3. A hypothetical extraneous $\Phi$ in $(1,11/9]$ exists only if the shock-Palm mean $g$ of the signed boundary observable has an odd component with these properties:
* its size is at least $W^{-(\mathrm{Re}\,\Delta-\gamma)}\ge W^{-11/18}$, so at least of the order of the slope jump itself;
* it is **not** a first angular harmonic, since that projection is cancelled by the flat identity, at least for the part linear in the kink;
* it survives averaging over the rough level sets $A_a$ of $d_0$.

Under the kink expansion such a component would have to be **non-perturbative in the kink**. Equivalently, the window would have to detect a shock at order $W^{-11/18}$ through a feature other than the slope jump. I could neither exclude this nor make it plausible.

### 4.5. The shock-kink count (heuristic, all dimensions)

In every dimension the shock set has codimension one, with cells of size $W$, so a unit stencil meets it with probability $W^{-1}$. On a shock, the profile carries a concave kink with slope jump $W^{1-z}=W^{-\gamma}$, of fixed sign (a minimum). When the kink lies in the Cameron–Martin-type space of the local law ($\alpha<(3-\dim)/2$, true in both cases), it changes the affine-quotient law by $O(W^{-\gamma})$ in total variation. The first non-polynomial contribution is therefore expected at
$$
 \Delta_{\rm kink}=1+\gamma\qquad\Big(\tfrac32\text{ in 1+1D},\quad\tfrac{29}{18}\text{ in 2+1D}\Big),
$$
which exceeds $\beta$ by $1-\gamma=\alpha$ in both cases. This agrees with the gradient bound (3.2) in 1D and its 2D form under (H$_{\rm sh}$): both come from $(2.6)$ with the factor $t^{-1}W=W^{-\gamma}$ times the shock density $W^{-1}$. It also explains why $d=1$ is special in 2+1D. An observable detecting shocks at amplitude $O(1)$ would have exponent exactly $1$, the shock density, which in 2+1D coincides with the CLT threshold $\dim/2$.

### 4.6. Why soft weapons cannot clear $d=1$ (heuristic model)

Adjoin to the state a scalar field $g$ transported by the argmin map, $g\mapsto g\circ Z_t$, unscaled. The extended evolution is Markov, scale-covariant and translation-covariant. It satisfies (2.3), because origins move by $-tv$ under shear jointly with the height. Positivity and the min-plus structure are untouched, and two-branch synchronization of the height (159 Lemma 7.5) still holds. Starting from a $g$ with a jump, the indicator that $g$ is nonconstant on $B_1$ is predicted at time $t$ to have probability of order the shock density $W^{-1}$. This is an exponent-$1$ mode, tilt-null for the height tilt.

*Caveat:* in this crude form the stationary law has $g$ constant, so the analogue of 159 (33) fails and the mode is invisible to $\mu$. A version with $g$ refreshed by independent rough noise at each scale should restore (33), but I have not checked its quasi-compactness. The model is meant only to show that **(i), (iii), the boost covariance and the order structure are all compatible with an exponent-one shock mode**. Excluding such a mode for height observables must use that the height sees a shock only through its kink, of amplitude $W^{-\gamma}$. That is exactly the content of (H$_{\rm bd}$).

## 5. Answers to the questions of the brief

**Do 159 Theorem 7.1 and (36b) work verbatim in 1+1D, with no Brownian motion and no Burke?** Yes (§3.1). No step uses planarity, a formula for $\mu$ or integrability. (36b) holds for every $0<d<s$, not only $d\in\{1,\beta\}$.

**Can all extraneous eigenvalues be excluded in 1+1D at $\mathrm{Re}\,\Delta\le1/2$?** Yes, and slightly beyond: Theorem 3.2 gives $\mathcal N_{1/2+\varepsilon}=0$, i.e. (TI) at $W^{-1/2-\varepsilon}$, from the *Braids* clone comparison and the moving cut alone.

**All the way to $\mathrm{Re}\,\Delta\le\beta_{1D}=1$?** Not proved. The window $(1/2+\varepsilon,1]$ is reduced in two complementary ways:
* to Galilean-invariant tilt-null eigenvectors (Corollary 3.3);
* to one number, the cut-relaxation exponent $c$ of 138 Lemma 3.3. Any $c>1$ suffices (Theorem 3.5), and $c>1/2$ would suffice if the moving-cut replacement were lossless.

**Which weapons are dimension-free, and where is planarity used?** See the table in §3.5 and the list in §3.6. In short:
* *Dimension-free:* (i) as $J$-annihilation; (ii) as the support property; (iii) as IR monotonicity and translation-invariant duals; (iv) as the boost covariance and ladder, the FDT identity and two-branch synchronization; (v) as the min-plus mechanism of shocks; (vi) as virial identities.
* *Planar:* the shock intensity via ordered origins, the composition of cuts, and the orientation of shocks. Bounded variation is removable (Proposition 2.7).

**Target 2A in 2+1D.** Not proved. The problem is reduced exactly to excluding Galilean-invariant tilt-null eigenvectors with $\mathrm{Re}\,\Delta\le1$ (Corollary 4.1). A sufficient condition is (H$_{\rm bd}(\theta)$) with $\theta>7/18$ (Theorem 4.4), a local statement at shocks. Under the codimension-one shock count (H$_{\rm sh}$) alone, (TI) holds past every $d<11/18$.

**Target 2B in 2+1D.** Not proved. Theorem 4.5 lists the properties a hypothetical extraneous $\Phi$ with $1<\mathrm{Re}\,\Delta\le11/9$ would have. The irreducible obstruction is an odd, non-first-harmonic, kink-non-perturbative component of the shock-Palm mean, of size at least $W^{-11/18}$ (§4.4). Sufficient: (H$_{\rm bd}(\theta)$) with $\theta>11/18$, which the kink expansion predicts with $\theta=33/18$.

## 6. Open problems, stated precisely

1. **Domain lemma.** Complete Lemma 2.4: differentiability of $v\mapsto\mathcal G_v\Phi$ on $E_\lambda$ in $\mathcal X_{s,m'}$, by redoing 159 (31) for the boost-differentiated kernel. This is the only gap in the proofs of Theorems 2.3 and 2.5 and Corollaries 2.6, 3.3 and 4.1.
2. **1D cut chain.** Prove quasi-compactness of the cut-recentred operator $\tilde K_b$ of 138 §4.1 on a space like $\mathcal X$, and show its gap on tilt-invariant observables exceeds $1$. Alternatively, remove the moving-cut loss so that a gap above $1/2$ suffices. The kink expansion predicts gap $3\gamma=3/2$.
3. **(H$_{\rm sh}$) in 2+1D.** Bound the length of shock curves of the argmin map in a ball of radius $W$ by $W^{1+\epsilon}$, for stationary-increment inputs. A count of competitive positions at the terminal face, in the spirit of *Midpoints* "How many positions remain competitive?" read in reversed time, would suffice if it counts $r$-boxes meeting the shock set as $(W/r)^{1+\epsilon}$.
4. **(H$_{\rm bd}(\theta)$) in 2+1D.** Prove the local Palm statement at a shock with $\theta>7/18$ for Target 2A, or $\theta>11/18$ for Target 2B. The two concrete sub-questions are:
   * whether the window feels a shock only through the slope jump, up to $o(W^{-7/18})$;
   * whether the higher angular harmonics of the shock-Palm mean are suppressed.
5. **Boost-quotient coupling.** Couple two inputs so that the outputs agree **modulo a boost** $\mathcal G_w$ (one vector for both translation and tilt) on growing balls, with failure $O(W^{-c})$. By the martingale argument of §3.5(iv) this would exclude all Galilean-invariant obstructions with $\mathrm{Re}\,\Delta<c$. It is not subject to the $W^{-\gamma}$ barrier of 159 §7.4, which concerns agreement modulo constants only.

## 7. Hygiene and reproducibility

* All statements are relative to the inputs of 159 §1, in the corresponding dimension, plus the *Braids* clone comparison where 138 §3 is invoked. The retired routes were not used: realized-velocity mixtures (138 Theorem 2.1), unbounded half-line independence (`response.tex` Theorem 6), and full-state worst-case $a_3$ (159 Proposition 5.1). `response.tex` Theorem 6 concerns unbounded half-lines and is irrelevant to the fixed-ball (TI) treated here.
* Proved: Lemma 1.1; Propositions 1.2, 2.1, 2.7, 2.9 and 4.2; Lemma 2.2; Theorems 2.8, 3.2, 3.4 and 3.5. Theorems 2.3 and 2.5 and Corollaries 2.6, 3.3 and 4.1 are proved modulo the sketched Lemma 2.4. Proposition 1.3 is proved modulo the density step it describes. Proposition 4.3 is an exact identity plus a geometric description. Everything labelled heuristic (the kink expansion, the bootstrap of §4.3, §§4.5–4.6) is not claimed.
* The exponent arithmetic ($z-1=\gamma$, the gains $1-\gamma$ and $\beta-\gamma$, the margin $\gamma-\alpha=2/9$, $d_c$ for sample $c$, the Cameron–Martin condition $\alpha<(3-\dim)/2$) was checked with exact rational arithmetic in a short single-core script in the track's scratch directory (`exponents.py`). No simulation was run and none of the conclusions depends on numerics.
