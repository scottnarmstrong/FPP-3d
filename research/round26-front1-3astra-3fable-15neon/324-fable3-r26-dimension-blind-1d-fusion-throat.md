# Track 324 (Round 26, `Fable` #3): Dimension-blind 1+1D $\kappa_-=\kappa_+$. The fusion throat

Date: 2026-12-25. Pure research. No subagents. All numerics single-core.

## 0. Verdict

**Not proved.** I found no dimension-blind proof of $\kappa_-=\kappa_+$ for homogeneous, finite-range, light-tailed directed FPP, in $d_\perp=1$ or $d_\perp=2$. None of the five targets in the brief is closed: $\gamma(A,B)=0$, $(A_h)_+/B_h=o(\log(1/h))$, the narrow-window de Bruijn–Erdős inequality, the share balance (O1$'$), and ruler continuity as $\epsilon\downarrow0$ are all still open after this track.

What the report contains:

1. **Theorem A (amplitude-time decomposition), proved on finite grids.** If the noise is run as a Brownian motion in its own variance $s$ ("amplitude time"), the passage time is exactly a Brownian motion with deterministic bracket $C(0)\,t\,s$ minus a nondecreasing process. With the exact amplitude scaling this gives a coupling of all scales in which $\tau\,T_\tau$ is, in law at each scale, a Gaussian martingale with bracket $C(0)\tau^3$ minus an increasing process (§2). Nothing in it uses planarity, ordering, Burke, or $2H=1$; it holds verbatim for every $d_\perp$. Its second-moment content is the virial share identity already in the archive (Tracks 285, 304), so the new part is the pathwise structure, not a new moment identity.
2. **Proposition B (finite-horizon decoys inside the short-range class).** For every finite time horizon and every Gaussian long-range model with $C(0)<\infty$, including `Osc-Riesz`, there is a finite-range model whose $a(t)$ agrees with it up to a factor $1\pm\epsilon$ on the whole horizon (§3). So no statement that is uniform over the finite-range class at finite scale can separate true FPP from `Osc-Riesz`. A proof must contain a step whose entry time depends on the range $L$ and tends to infinity with $L$.
3. **A quantified cancellation barrier** (§2.4): in every exact identity I found, $a(t)^2=O(t^{2\kappa})$ is the difference of two terms of order $t$. An inequality helps only if it is exact to relative order $a^2/t$.
4. **A kill list** of fourteen attempted closures, each audited against `Osc-Riesz`, `Osc-Pareto` and non-planarity (§5), and a paragraph on each target named in the brief (§4).
5. **Numerics** (§6): single core, about 14 minutes in total. They confirm the envelope identity to four digits and show that the share estimator follows the exponent of a Riesz control as faithfully as that of the short-range model. They say nothing about $\kappa_-=\kappa_+$.

**Why everything in §2 fails to close.** Every identity there is range-blind: it holds for Gaussian `Osc-Riesz` with the same constants. By Proposition B such a statement cannot decide the question. This is the same wall as in Track 305, reached from a new side.

Status labels used below: **Theorem/Proposition** = proved here, with the stated regularity; **Formal** = derivation without the analytic justification; **Heuristic** = scaling argument only.

---

## 1. Setting, forbidden tools, decoys

**Model.** $d=d_\perp\in\{1,2\}$. The noise $\eta$ on $\mathbb R\times\mathbb R^d$ is centred Gaussian, white in time, with smooth spatial covariance $C$:
$$\mathbb E\,\eta(dr,x)\,\eta(dr',x')=\delta(r-r')\,C(x-x')\,dr\,dr'.$$
The model is *short-range* (SR) with range $L$ if $C$ vanishes outside $|x|\le L$. For a path $\gamma$ on $[0,t]$ put
$$K(\gamma)=\tfrac12\int_0^t|\dot\gamma_r|^2\,dr,\qquad N(\gamma)=\int_0^t\eta(dr,\gamma_r),\qquad T^{(\beta)}_t=\min_{\gamma}\big[K(\gamma)+\beta\,N(\gamma)\big],$$
with the noise integral defined pathwise by parts in time, as in Track 311 §1.1. The minimum is over paths from $(0,0)$ to $(t,0)$, or over paths with free starting point (flat start). Everything in §2 holds for both. Write $T_t=T_t^{(1)}$,
$$\mathbb V[X]\ \text{for the variance},\quad\mathbb C[X,Y]\ \text{for the covariance},\quad\sigma(X)=\mathbb V[X]^{1/2},$$
$$a(t)=\sigma(T_t),\qquad V(t)=a(t)^2,\qquad w(t)=\sqrt{t\,a(t)},\qquad\kappa(t)=\frac{d\log a(t)}{d\log t}.$$
$\kappa_\pm$ are the uniform indices of $a$. Axioms as in the archive: (A1) composition, (A2) independent slabs, (A3) independence of separated regions, (A4) exact $q=2$ shear, (A6) light tails.

**Grid version.** Where a proof is claimed it is for the finite grid model: time step $\delta$, finite periodic spatial lattice, and
$$h_{k+1}(x)=\min_{x'}\Big[h_k(x')+\frac{|x-x'|^2}{2\delta}\Big]+\beta\sqrt\delta\,\eta_k(x),$$
with i.i.d. Gaussian fields $\eta_k$ of covariance $C$. There are finitely many paths, and every path collects exactly $t/\delta$ noise terms. This is the model simulated in §6.

**Forbidden, and not used anywhere:** planarity, non-crossing or ordering of geodesics, RSK, Burke, stationary Brownian increments, exact solvability, $2H=1$.

**Decoys.** `Osc-Riesz`: Gaussian, $C(x)\sim|x|^{-\gamma}$ with oscillating $\gamma$, local exponent $\kappa(\gamma)=\frac{2-\gamma}{4+\gamma}$, breaks (A3); a theorem by Track 311 Theorem 2. `Osc-Pareto`: heavy-tailed, $\kappa=\frac{2+d}{2\alpha-d}$, breaks (A6).

---

## 2. Exact structure in amplitude time

### 2.1 Amplitude scaling and the virial share (known)

Dilate time by $b$ and leave space alone. The kinetic term becomes $K/b$, white noise picks up $b^{1/2}$, and the covariance $C$ is unchanged. Hence, for every $d$,
$$T^{(\beta)}_t\ \overset{d}{=}\ \beta^{2/3}\,T^{(1)}_{\beta^{2/3}t},\qquad a(t;\beta)=\beta^{2/3}a\big(\beta^{2/3}t\big). \tag{2.1}$$
With a correlation length $\ell$, the same computation gives $a(t;\beta,\ell)=\ell^{2/3}\beta^{2/3}a(t\,\beta^{2/3}\ell^{-4/3};1,1)$; with it Track 310 Proposition 5(1) is a tautology.

By the envelope theorem $\partial_\beta T^{(\beta)}_t=N(\gamma^*)=:N^*$, so $\partial_\beta\mathbb V[T]=2\,\mathbb C[T,N^*]$. Combined with (2.1) at $\beta=1$, and with $T=K^*+N^*$,
$$\kappa(t)=\frac32\,\frac{\mathbb C[T_t,N^*]}{\mathbb V[T_t]}-1=\frac12-\frac32\,\frac{\mathbb C[T_t,K^*]}{\mathbb V[T_t]}. \tag{2.2}$$
This is the virial share identity of Tracks 285 and 304. I rederived it before finding it there, and claim no novelty. On the grid, $\delta$ is a third parameter and the exact statement is
$$\frac{\partial\log a}{\partial\log\beta}=\frac23\Big(1+\frac{\partial\log a}{\partial\log t}+\frac{\partial\log a}{\partial\log\delta}\Big). \tag{2.3}$$

### 2.2 Theorem A: the amplitude-time decomposition

Let $(W_s)_{s\ge0}$ be a Brownian motion with values in the noise space, with $W_1\overset d=\eta$. So $W_s\overset d=\sqrt s\,\eta$, and increments over disjoint $s$-intervals are independent. Put
$$T_t(s)=\min_\gamma\big[K(\gamma)+N_{W_s}(\gamma)\big],$$
where $N_g(\gamma)$ is the noise integral of $\gamma$ in the environment $g$. Let $\mathcal F_s$ be the filtration of $W$.

**Theorem A (grid model, any $d$).**

1. $T_t(s)\overset d=T^{(\sqrt s)}_t$ for each $s$.
2. $T_t(s)=T_t(0)+M_s-A_s$, where $M$ is a continuous $\mathcal F_s$-martingale with **deterministic** bracket $\langle M\rangle_s=C(0)\,t\,s$, and $A$ is continuous, adapted, nondecreasing, $A_0=0$. Hence $M=\sqrt{C(0)\,t}\,B$ for a standard Brownian motion $B$, and
$$T_t(s)=T_t(0)+\sqrt{C(0)\,t}\;B_s-A_s. \tag{2.4}$$
3. $A$ increases only at amplitudes $s$ at which the minimiser is not unique.
4. (Discrete form.) For $s<s'$, $T_t(s')-T_t(s)=G-D$ with $G\sim N\big(0,C(0)\,t\,(s'-s)\big)$ independent of $\mathcal F_s$, and $D\ge0$.

*Proof.* Part 1 is the definition. For part 4, let $\gamma^*(s)$ be a minimiser at amplitude $s$, chosen $\mathcal F_s$-measurably. Then
$$T_t(s')\le K(\gamma^*(s))+N_{W_{s'}}(\gamma^*(s))=T_t(s)+N_{W_{s'}-W_s}(\gamma^*(s)).$$
The increment $W_{s'}-W_s$ is independent of $\mathcal F_s$, and for every fixed path the noise integral in it is Gaussian with variance $C(0)\,t\,(s'-s)$: each path meets $t/\delta$ sites, each of variance $\delta\,C(0)(s'-s)$, in independent time layers. The variance does not depend on the path, so $G:=N_{W_{s'}-W_s}(\gamma^*(s))$ is $N(0,C(0)t(s'-s))$ and independent of $\mathcal F_s$. Put $D=G-(T_t(s')-T_t(s))\ge0$.

For parts 2 and 3, write the noise as a vector $g\in\mathbb R^n$ with covariance $\Sigma$, and $N_g(\gamma)=\langle n_\gamma,g\rangle$. Then $F(g)=\min_\gamma[K(\gamma)+\langle n_\gamma,g\rangle]$ is concave, piecewise linear and Lipschitz, and $T_t(s)=F(W_s)$. Mollify with the heat kernel of $\Sigma$ (work on the range of $\Sigma$ if it is degenerate): $F_\epsilon=P_\epsilon F$ is smooth and concave, $|F_\epsilon-F|\le c\sqrt\epsilon$, and Itô's formula gives
$$F_\epsilon(W_s)=F_\epsilon(0)+\int_0^s\langle\nabla F_\epsilon(W_u),dW_u\rangle+\frac12\int_0^s\mathrm{tr}\big(\Sigma\,\nabla^2F_\epsilon\big)(W_u)\,du,$$
with a nonpositive last integrand. Two paths with $|n_\gamma-n_{\gamma'}|_\Sigma=0$ always carry the same noise, so only the one of smaller $K$ matters. For the others, $\langle n_\gamma-n_{\gamma'},W_u\rangle$ is a one-dimensional Brownian motion of positive rate and spends zero Lebesgue time at any level. So for almost every $u$ the minimiser is unique, $\nabla F_\epsilon(W_u)\to n_{\gamma^*(u)}$, and the stochastic integrals converge in $L^2$ by bounded convergence. Therefore the drift terms converge, uniformly on compacts in probability, to a continuous nonincreasing process $-A$. The bracket of the limit martingale is $\int_0^s|n_{\gamma^*(u)}|^2_\Sigma\,du=C(0)\,t\,s$, and Lévy's characterisation gives (2.4). Off the set of ties $F$ is locally linear, so $A$ does not move there. $\square$

**What is used.** Only *isovariance*: every admissible path has the same noise variance $C(0)\,t$. This is directedness, spatial homogeneity and whiteness in time. Nothing about $d$, the range of $C$, or the order of geodesics.

**What it is.** The martingale part is the elementary remark that fresh noise seen by the current minimiser is exactly Gaussian with path-independent variance. The theorem adds that this persists in the limit of infinitesimal amplitude steps with an exactly Brownian martingale part. I did not find it in the archive: a search for Tanaka, Doob–Meyer and amplitude time gave no relevant hit. The search was by keyword only.

**Continuum (Formal).** $F$ is concave and Lipschitz along Cameron–Martin directions with constant $\sqrt{C(0)t}$, so (2.4) should hold by finite-dimensional approximation whenever the minimiser is almost surely unique at Lebesgue-almost every amplitude. I did not write this out. In the continuum $A$ should have two parts: an absolutely continuous one from smooth bending of a non-degenerate minimiser, with density $\frac12\int_0^t\mathrm{tr}\big[(-\nabla^2C(0))\,G(r,r)\big]dr$ where $G$ is the Green function of the second variation along $\gamma^*$, and a singular one from jumps between distinct local minimisers. I make no use of this split.

### 2.3 The scale flow

The dilation behind (2.1) acts on the whole family $(W_s)_s$ at once, so (2.1) holds for processes in $s$:
$$\big(T_t(\lambda s)\big)_{s\ge0}\ \overset d=\ \big(\lambda^{1/3}\,T_{\lambda^{1/3}t}(s)\big)_{s\ge0}. \tag{2.5}$$
Take $t=1$ and put $Z_\tau=T_1(\tau^3)$, $\mathcal A_\tau=A_{\tau^3}$.

**Corollary A1 (continuum scaling; on the grid with $\delta$ co-scaled).** For each $\tau$, $Z_\tau\overset d=\tau\,T_\tau$, and
$$Z_\tau=\sqrt{3C(0)}\int_0^\tau u\,d\beta_u-\mathcal A_\tau, \tag{2.6}$$
with $\beta$ a standard Brownian motion in $\tau$ and $\mathcal A$ nondecreasing. Equivalently $Y_\tau=Z_\tau/\tau\overset d=T_\tau$ solves
$$dY_\tau=\sqrt{3C(0)}\,d\beta_\tau-\frac{Y_\tau}{\tau}\,d\tau-\frac{d\mathcal A_\tau}{\tau}. \tag{2.7}$$
The noise strength $3C(0)$ per unit scale does not depend on the scale, the dimension, or the range of $C$.

*Proof.* (2.5) with $t=1$, $s=1$, $\lambda=\tau^3$ gives the marginal. In (2.4), $\langle M\rangle=C(0)\tau^3$ has derivative $3C(0)\tau^2$. $\square$

**Caveat.** Only one-scale marginals of $Y$ are those of $T_\tau$. The joint law across scales is that of the amplitude coupling, not of one environment observed at two times. Concretely $Y_\tau=T_\tau[D_\tau g_{\log\tau}]$, where $g_u=e^{-3u/2}W_{e^{3u}}$ is a stationary Ornstein–Uhlenbeck process on noise space with correlation $e^{-\frac32|u-u'|}$ and $D_\tau$ is the measure-preserving dilation of noise from $[0,1]$ to $[0,\tau]$. One $e$-fold in scale is a time dilation plus a resampling of a fraction $1-e^{-3}$ of the variance. The composition law (A1) holds at each fixed amplitude, but it does not relate different amplitudes.

**Corollary A2 (moments).**

1. $\mathbb E\,\mathcal A_\tau=-\tau\,\mathbb E\,T_\tau$, which is $\Lambda\tau^2(1+o(1))$ when $\mathbb E\,T_\tau=-\Lambda\tau(1+o(1))$.
2. $\tau^2\,V(\tau)=C(0)\,\tau^3-2\,\mathbb E\int_0^\tau\big(Z_u-\mathbb E Z_u\big)\,d\mathcal A_u$.
3. With $\mathbb C[Z_\tau,\dot{\mathcal A}_\tau]:=\frac{d}{d\tau}\mathbb E\int_0^\tau(Z_u-\mathbb E Z_u)\,d\mathcal A_u$,
$$\big(1+\kappa(\tau)\big)\,V(\tau)=\frac32\,C(0)\,\tau-\frac1\tau\,\mathbb C\big[Z_\tau,\dot{\mathcal A}_\tau\big]. \tag{2.8}$$
4. $\mathcal A_\tau-\mathbb E\mathcal A_\tau=\sqrt{3C(0)}\int_0^\tau u\,d\beta_u-(Z_\tau-\mathbb EZ_\tau)$. So if $a(\tau)=o(\sqrt\tau)$, then $(\mathcal A_\tau-\mathbb E\mathcal A_\tau)/\sqrt{C(0)\tau^3}$ converges in law to a standard normal variable.

*Proof.* Take expectations in (2.6). For 2, apply Itô's formula to $(Z-\mathbb EZ)^2$; the stochastic integral is a true martingale by the Gaussian tails of $Z$. Differentiate, using $\frac{d}{d\tau}(\tau^2V)=2\tau V(1+\kappa)$, for 3. Part 4 is (2.6) rearranged. $\square$

**Relation to §2.1.** (2.8) is (2.2) after one Gaussian integration by parts: $N^*=\langle g,\nabla F\rangle$, and $\mathbb E[G\langle g,\nabla F\rangle]=\mathbb E\langle\nabla G,\nabla F\rangle_\Sigma+\mathbb E[G\,\Delta_\Sigma F]$ with $|\nabla F|_\Sigma^2=C(0)t$ and $-\frac12\Delta_\Sigma F$ the density of $dA$. The two identities carry the same second-moment information.

### 2.4 The cancellation barrier

Since $V(\tau)\le C\tau^{2\kappa_+ +o(1)}$ with $\kappa_+<\frac12$, the left side of (2.8) is negligible against $\frac32C(0)\tau$. So the compensator grows faster when $Z$ is above its mean, by exactly the amount needed to cancel the Brownian input. If $\theta_\tau$ is the regression coefficient of the total drift in (2.7), per unit $\log\tau$, on $Y_\tau-\mathbb EY_\tau$, then
$$\kappa(\tau)=\frac{3\,C(0)\,\tau}{2\,V(\tau)}-\theta_\tau. \tag{2.9}$$
Both terms on the right diverge like $\tau^{1-2\kappa}$, and the exponent is their $O(1)$ difference. The same shape appears in (2.2) (a share, order one, built from $\mathbb C[T,K^*]$ and $V$, each the remainder of order-$t$ quantities) and in Track 310 (5.4). **Any inequality that is not exact to relative order $V(\tau)/\tau$ carries no information on $\kappa$.** In 1+1D the Burke property supplies exactly such an identity. The bracket $C(0)\,t\,s$ in (2.4) is a conserved diffusivity that is available in every dimension, but in the amplitude direction, and I found no way to control $A$ to the precision it requires.

### 2.5 Further exact statements, and why each gives nothing

**Heat flow and concave order (Proposition).** $\mathbb E\,\phi(\tau T_\tau)=\big(P_{\tau^3}(\phi\circ F)\big)(0)$ with $P_s$ the Gaussian heat semigroup of covariance $\Sigma$ and $F$ the fixed concave functional of §2.2. So the renormalisation flow of the one-point law is the heat flow of one concave function. For $\phi$ concave and nondecreasing, $\phi\circ F$ is concave, and Jensen gives that $\tau\mapsto\mathbb E\,\phi(\tau T_\tau)$ is nonincreasing. *Useless:* the order is driven by the mean $-\Lambda\tau^2$, and says nothing at the scale $\tau a(\tau)$.

**Ehrhard (Proposition).** $H(\lambda,g)=\min_\gamma[\lambda K(\gamma)+\langle n_\gamma,g\rangle]$ is jointly concave in $(\lambda,g)$, and $H(\lambda)\overset d=\lambda^{1/3}T_{\lambda^{-2/3}t}$. By Ehrhard's inequality, $(\lambda,y)\mapsto\Phi^{-1}\mathbb P(H(\lambda)\ge y)$ is jointly concave. At fixed $\lambda$ this says $T_t\overset d=q_t(Z)$ with $q_t$ concave nondecreasing and $Z$ standard normal: the upper tail of $T_t$ is sub-Gaussian at scale $q_t'(0)$ and the lower tail is at least that heavy. *Useless for the exponent:* in $\lambda$ the quantile is $-\Lambda t\lambda^{-1/3}$ plus a fluctuation of size $a$, and the strict concavity of the first term, of order $t$, absorbs any second derivative of the second. Concavity is not preserved by subtracting the mean.

**Girsanov (Formal).** From (2.4),
$$\mathbb E\,e^{-\lambda T_t(s)}=e^{\frac{\lambda^2}2C(0)ts}\;\hat{\mathbb E}\,e^{\lambda A_s},$$
where under $\hat{\mathbb P}$ the environment has drift $-\lambda\,\Sigma\,n_{\gamma^*(u)}\,du$: it is lowered along its own current minimiser. Controlling $A$ under this self-reinforcing law is no easier than the original problem.

**Supremum over Sobolev balls (Proposition).** $H(\epsilon)=\min_E[\epsilon E-S(E)]$ with $S(E)=\sup_{K(\gamma)\le E}(-N(\gamma))$. By (2.1), $\mathbb E\,S(E)\asymp E^{1/4}$ and $\sigma(S(E))\asymp E^{-(1-2\kappa)/4}\to0$ at fixed $t$, along scales where $\kappa$ is defined. The supremum of a Gaussian process over growing Sobolev balls has decreasing variance. This is a restatement.

### 2.6 Decoy audit of §2

| Statement | `Osc-Riesz` | `Osc-Pareto` | Uses ordering or $2H=1$? |
|---|---|---|---|
| (2.1), (2.2), (2.3) | hold verbatim | (2.2) has an analogue with $\frac32$ replaced by $1+\frac1\alpha$ for pure power-law Poisson weights (not checked in detail) | no |
| Theorem A, A1, A2 | hold verbatim, since $C(0)<\infty$ | undefined: no Gaussian structure, no isovariance | no |
| heat flow, Ehrhard, Girsanov, Sobolev | hold verbatim | undefined | no |

Every row holds on Gaussian `Osc-Riesz`. So **nothing in §2 can prove $\kappa_-=\kappa_+$, alone or in combination with other range-blind statements.** §3 makes this precise.

---

## 3. Finite-horizon decoys inside the short-range class

Let $C$ be a smooth covariance with $C(0)<\infty$ that splits as $C=C^{\le L}+C^{>L}$, both covariances, with $C^{\le L}$ supported in $|x|\le L$, and with $C^{>L}(0)\to0$ and $|\nabla^2C^{>L}(0)|\to0$ as $L\to\infty$, higher derivatives bounded. The rulers of Track 311 have this form: drop the bumps of range above $L$.

**Proposition B.** For each $t_0<\infty$ and $\epsilon>0$ there is $L<\infty$ such that the finite-range model with covariance $C^{\le L}$ satisfies
$$\Big|\frac{a(t;C^{\le L})}{a(t;C)}-1\Big|\le\epsilon\qquad\text{for all }1\le t\le t_0.$$

*Proof.* Couple the noises as $\eta=\eta^{\le L}+\eta^{>L}$ with independent parts, and let $W^{>L}(r,x)=\int_0^r\eta^{>L}(du,x)$. For a path with $\sup|\gamma|\le\rho$ and $K(\gamma)\le E$, integration by parts gives
$$\big|N^{>L}(\gamma)\big|\le\sup_{|x|\le\rho}\big|W^{>L}(t,x)\big|+\sqrt{2Et}\,\sup_{r\le t,\,|x|\le\rho}\big|\nabla W^{>L}(r,x)\big|=:\Xi_L.$$
These are suprema over compact sets of smooth Gaussian fields with variances at most $t\,C^{>L}(0)$ and $t\,|\nabla^2C^{>L}(0)|$, so $\Xi_L\to0$ in every $L^p$ as $L\to\infty$. The same integration by parts gives $|N(\gamma)|\le G\,(1+\sqrt{\log(2+K(\gamma))})(1+\sqrt{2tK(\gamma)})$ with $G$ of Gaussian tail, uniformly over the family $\{C^{\le L}\}$, whose covariances and derivatives are uniformly bounded. With $T\le N(\mathbf 0)$ this confines both minimisers, for $C$ and for $C^{\le L}$, to a set $\{\sup|\gamma|\le\rho,\ K\le E\}$ with probability tending to one as $\rho,E\to\infty$, uniformly in $L$. On that event, evaluating each minimiser in the other environment gives $|T_t[C]-T_t[C^{\le L}]|\le\Xi_L$. Both variables have Gaussian concentration with proxy $C(0)t$. So the difference tends to zero in $L^2$, for each $t$, and locally uniformly in $t$ by the same bounds. $\square$

**Corollary B1.** Let $C$ be an `Osc-Riesz` covariance as in Track 311 Theorem 2, with $\kappa_-=\kappa(\gamma_2)<\kappa(\gamma_1)=\kappa_+$. For every $n$ there is a finite-range Gaussian model, satisfying (A1)–(A4) and (A6) with the same $C(0)$ up to $1+o(1)$ and the same smoothness bounds, whose $\log a(t)/\log t$ performs the first $n$ swings of the decoy.

**The filter.** Let $\mathcal I$ be a statement about the laws of $(T_t)_{1\le t\le t_0}$ that holds for all finite-range Gaussian models with constants depending only on $d$, $C(0)$ and finitely many derivative bounds of $C$, and that is closed under the convergence in Proposition B. Then $\mathcal I$ holds for `Osc-Riesz`. Consequently:

- a proof of $\kappa_-=\kappa_+$ must contain a step that is valid only for $t\ge t_*(L)$, with $t_*(L)\to\infty$ as the range $L\to\infty$;
- exact identities with no $L$ in them, and inequalities with range-free constants, cannot close the argument. All of §2 is of this kind.

This sharpens the filter at the end of Track 311 §7 ("must use exact decorrelation at infinity"): the decorrelation must enter in a scale-dependent way, through $L/w(t)\to0$.

**Quantitative form (Heuristic).** For the pure ruler, the variance carried by ranges above $L$ acts on paths of width $w(t)\ll L$ as a common shift of variance about $t\,C^{>L}(0)\asymp t\,L^{-\gamma}$, while $a(t)^2\asymp t\,w(t)^{-\gamma}$. So the truncated ruler keeps the exponent $\kappa(\gamma)$ while $(L/w(t))^{\gamma}\gg1$, that is while $L\gg e^{c/\gamma}w(t)$. A proof would go through Track 311 Lemma 2, whose hypotheses I did not re-check in this regime. The Riesz control of §6.3 behaves this way.

**How rulers work.** The common-shift variance is the first-chaos part of $V$, which equals $\int_0^t\langle\rho_r,C\rho_r\rangle\,dr$ with $\rho_r$ the annealed law of $\gamma^*_r$. For a short-range $C$ and $\rho_r$ spread over width $w$ it is of order $t\,w^{-d}\int C$ (Heuristic: this needs a density bound on $\rho_r$). Then $V\ge$ first chaos reads $\kappa\ge\frac{2-d}{4+d}$, which is the value $\frac15$ quoted for $d=1$ in Tracks 305 and 310, and the first-chaos fraction tends to zero as soon as $\kappa$ exceeds that value. For a Riesz covariance the same integral is of order $t\,w^{-\gamma}\asymp V$. That both proved decoys keep a non-vanishing first-chaos (or first Hoeffding level) fraction while true models lose it is the black-noise separation of Track 191 §1. So the property is known. It separates both decoys from true FPP in every dimension, but it is a diagnostic and not a mechanism: a vanishing first-chaos fraction does not imply regular variation of $a$.

---

## 4. The targets named in the brief

**(1) $\gamma(A,B)=0$ (`switchcost.tex`).** By its Theorem `distinct`, laws with different indices have $\gamma(A,B)>0$, so one needs a positive-probability set of pairs with zero slope. The switch cost lives in the natural coupling: two limit laws concatenated in time in one environment. The amplitude coupling joins scales continuously, with a martingale part that costs nothing, but in a different coupling (§2.3 caveat). Composition holds at each fixed amplitude and does not intertwine with the amplitude filtration, so I could not transport (2.4) into a bound on $\log\mathrm{Val}_n$. *Audit:* the obstruction is the same on `Osc-Riesz`, where $\gamma>0$ is true. No use of ordering.

**(2) $\sup(A_h)_+/B_h=o(\log(1/h))$ (`twolayers.tex`).** Equivalent to the claim by its Theorem `read`. In amplitude terms a thin inserted layer is an increment of amplitude on a short time interval, and (2.4) gives the layer's contribution as an exact Gaussian minus a compensator increment. The quantity $A_h$ is then again a covariance with a compensator, of the type (2.8), and the bound needed is of relative size $V/t$. Blocked by §2.4.

**(3) Narrow-window de Bruijn–Erdős (Track 310 Theorem 1).** The inequality $a(nm)\le a(n)a(m)e^{\theta}$ on $n\le m\le n^{1+\varepsilon}$ compares the microscopic model with its own coarse-graining at scale $n$, which by (2.1) with a correlation length is a model with range $L/w(n)\to0$ and amplitude $n/a(n)^2\to\infty$. Scaling alone returns a tautology. On `Osc-Riesz` the limit does not exist, so by Theorem 1(a) the inequality fails there beyond every threshold $u_0$, for every admissible $\theta$. Each such failure involves one finite pair $(n,m)$, and by Proposition B a finite-range model reproduces it. So the inequality cannot hold with $(\theta,u_0)$ independent of the range: the threshold must grow with $L$, presumably until $w(n)\gg L$. This is compatible with Theorem 1(a), which only needs some $u_0$, but it rules out any proof of the window inequality by a range-free interpolation.

**(4) Share balance (O1), (O1$'$) (Track 310 §10).** With the noise $\sqrt\theta\,W_{\mathcal C}+\sqrt{1-\theta}\,W_{\mathcal C_m}$ and one Gaussian integration by parts in each share,
$$\frac{d}{d\theta}\mathbb V[D^\theta]=M\big(\mathcal C(0)-\mathcal C_m(0)\big)-2\,\mathbb C\big[D^\theta,\ R_{\mathcal C}-R_{\mathcal C_m}\big],$$
where $R_{\mathcal C}$ is the compensator density of §2.2 for noise of covariance $\mathcal C$. The first term is $-M\,m\,a(m)^{-2}\mathcal C(0)(1+o(1))$, far larger than any variance in (5.4), and the covariance cancels it at every $\theta$. So (O1) asks for the second-order remainder of an exact cancellation between the compensators of a fine-range and a unit-range noise. This is where the range must enter, and I have no sign for the remainder. *Audit:* the identity holds for `Osc-Riesz`, where the balance fails.

**(5) Ruler continuity as $\epsilon\downarrow0$ (Track 311).** Proposition B is the mirror image of the singular limit in Track 311 §7.2: there the ruler is removed at fixed range $\infty$; here the range is sent to infinity at fixed strength. In both, convergence holds on every finite horizon and nothing is uniform in $t$. I also tested the idea of a model serving as its own ruler, $S\mapsto S+\epsilon R_\gamma^{\le L}$ with $L\to\infty$ slowly: it stays in the SR class, but the crossover time moves with $(\epsilon,L)$ and the two limits do not commute, for the same reason. Rulers of negative sign do not exist (Bochner; Track 311 §7.1).

---

## 5. Kill list

| # | Attempted closure | Outcome | `Osc-Riesz` | `Osc-Pareto` | Ordering, Burke, $2H=1$? |
|---|---|---|---|---|---|
| 1 | Virial share (2.2) as a constraint on $\kappa(t)$ | identity, no constraint | holds; the share oscillates with $\kappa$ | analogue holds | no |
| 2 | Scale-flow SDE (2.7) as a contraction | marginals only; $\mathcal A$ not controlled to order $a$ | holds verbatim | undefined | no |
| 3 | Monotonicity in concave order under the heat flow | true, driven by the time constant | holds | undefined | no |
| 4 | Ehrhard joint concavity in $(\lambda,y)$ | true, absorbed by $-\Lambda t\lambda^{-1/3}$ | holds | undefined | no |
| 5 | Joint concavity of $\min[\lambda_KK+\lambda_NN]$ in $(\lambda_K,\lambda_N)$ | concavity of the mean only; the variance has no convexity | holds | holds | no |
| 6 | One-sided concavity of $V$ in amplitude, or of $\log a(e^u)$ | no sign: $\partial_sV=C(0)t+\mathbb C[F,\Delta_\Sigma F]$ has no monotone structure; would give only a one-sided Lipschitz bound on $\kappa$ | would have to fail there | n/a | no |
| 7 | Self-ruler $S+\epsilon R_\gamma^{\le L}$, then remove it | limits do not commute; Proposition B | this is how it is built | n/a | no |
| 8 | Rulers of both signs to squeeze $\kappa$ | negative rulers excluded by Bochner | n/a | n/a | no |
| 9 | Contraction method for the min-plus recursion | composition is a minimum over dependent fields; no ideal metric contracts; examined only briefly | no distinction found | no distinction found | no |
| 10 | Clark–Ocone in time, quasi-multiplicativity of meeting probabilities | equivalent restatement (already in the variance-clock manuscripts); regular variation needs scale invariance as input | holds | n/a | no |
| 11 | Clark–Ocone in space | uses (A3) essentially, fails for Riesz, but encodes the same unknown | separates | n/a | no |
| 12 | Girsanov formula of §2.5 | exact, moves the problem to exponential moments of $A$ under a self-reinforcing law | holds | undefined | no |
| 13 | Vanishing first-chaos fraction | separates both decoys (Track 191), not a mechanism | separates | separates | no |
| 14 | Power counting for the full chaos spectrum | a guess that depends on $d$ and disagrees with the accepted numerical value for $d=2$; dropped, derivation not reproduced here | n/a | n/a | no |

None of the fourteen uses a forbidden tool. The four classes of new mechanism requested in the brief were all tried: dynamical contraction (2, 9), Gaussian interpolation (3, 4, 6, and §4(4)), multiscale coupling (the amplitude coupling, 7), martingale–variance identity (Theorem A, A2, 10, 11).

---

## 6. Numerical checks

**Purpose and limits.** These test the exact identities (2.2)–(2.3), which are the second-moment shadow of Theorem A, and their blindness to the decoy. They do not test Theorem A pathwise (its proof is elementary) and they cannot test $\kappa_-=\kappa_+$: $w(t)$ reaches at most about $100$.

**Model.** The grid model of §1 in 1+1D, flat start, periodic box of $8192$ points at spacing $0.25$ (length $2048$), time step $\delta$. The min-plus step is an exact lower-envelope transform; it is a separable parabolic min-convolution and uses no ordering of geodesics. The kinetic energy $K$ of the optimal path is carried along with $h$. Variances are pooled over sites and runs; standard errors are jackknife over runs. Noise: (0) short-range, box kernel of range $1$; (1) Riesz ruler, ten dyadic box ranges $1,2,\dots,512$ with variances $2^{-\gamma j}$; (2) short-range plus $\epsilon^2$ times the ruler. Normals are Irwin–Hall(12) sums, and every field is a box sum of at least four of them.

**Adversarial control.** Models 1 and 2 are fixed-$\gamma$ truncated Riesz rulers: one epoch of `Osc-Riesz`, not the oscillating construction, whose epochs must be super-exponentially separated and are out of reach at this size. Note that model 1 is itself a finite-range model in the sense of Proposition B (range $512$, a quarter of the box).

### 6.1 Short range

"Direct" is the slope of $\log\sigma(h)$ between consecutive checkpoints; "share" is $\frac12-\frac32\,\mathbb C[h,K]/\mathbb V[h]$ at the checkpoint.

| $t$ | $\sigma(h)$, $\delta=0.25$, 600 runs | share | direct $t\to2t$ | $\sigma(h)$, $\delta=0.125$, 300 runs | share | direct $t\to2t$ |
|---|---|---|---|---|---|---|
| 4 | 1.3750 | 0.353 ± 0.001 | 0.323 ± 0.002 | 1.3561 | 0.336 ± 0.002 | 0.332 ± 0.003 |
| 8 | 1.7199 | 0.344 ± 0.001 | 0.325 ± 0.003 | 1.7070 | 0.328 ± 0.002 | 0.325 ± 0.004 |
| 16 | 2.1547 | 0.344 ± 0.002 | 0.327 ± 0.004 | 2.1389 | 0.323 ± 0.004 | 0.332 ± 0.005 |
| 32 | 2.7024 | 0.341 ± 0.003 | 0.326 ± 0.005 | 2.6917 | 0.322 ± 0.005 | 0.328 ± 0.007 |
| 64 | 3.3865 | 0.335 ± 0.005 | 0.325 ± 0.006 | 3.3787 | 0.319 ± 0.007 | 0.333 ± 0.008 |
| 128 | 4.2427 | 0.330 ± 0.007 | 0.334 ± 0.007 | 4.2546 | 0.310 ± 0.010 | 0.320 ± 0.010 |
| 256 | 5.3490 | 0.336 ± 0.010 | | 5.3113 | 0.340 ± 0.016 | |

The local exponent is $0.32$–$0.33$, as expected in 1+1D. At $\delta=0.25$ the share exceeds the direct slope by $0.01$–$0.02$ at early times. By (2.3) the excess should be $\partial\log a/\partial\log\delta$, measured as $\log_2[\sigma_{\delta=0.25}/\sigma_{\delta=0.125}]=0.020,\ 0.011,\ 0.011,\ 0.006,\ 0.003$ at $t=4,\dots,64$ (errors $0.002$ to $0.007$). This one-sided difference is crude, and the decomposition closes only to within about $0.01$. At $\delta=0.125$ share and direct slope agree within errors.

### 6.2 The envelope identity itself

Three runs at $\beta=0.9,1.0,1.1$ with common random numbers (300 runs, $\delta=0.25$). The finite difference of $\log\sigma(h)$ in $\log\beta$ against $1-\mathbb C[h,K]/\mathbb V[h]$ at $\beta=1$:

| $t$ | 4 | 8 | 16 | 32 | 64 |
|---|---|---|---|---|---|
| finite difference | 0.9028 | 0.8982 | 0.8946 | 0.8920 | 0.8870 |
| $1-$ kinetic share | 0.9026 | 0.8977 | 0.8947 | 0.8917 | 0.8861 |

Agreement to three or four digits. **Pass.**

### 6.3 Riesz control, $\gamma=0.3$ (200 runs, $\delta=0.25$)

| $t$ | 4 | 8 | 16 | 32 | 64 | 128 | 256 |
|---|---|---|---|---|---|---|---|
| $\sigma(h)$ | 3.651 | 4.864 | 6.471 | 8.545 | 11.234 | 14.442 | 18.529 |
| share | 0.423 | 0.416 | 0.408 | 0.399 | 0.393 | 0.377 | 0.348 |
| direct $t\to2t$ | 0.414 | 0.412 | 0.401 | 0.395 | 0.362 | 0.359 | |
| $w(t)/512$ | 0.007 | 0.012 | 0.020 | 0.032 | 0.052 | 0.084 | 0.135 |

Errors: share $0.001$ to $0.013$, direct $0.009$ to $0.019$. The untruncated ruler has $\kappa(0.3)=0.395$. The estimator (2.2) follows the non-KPZ exponent, with the same small-$t$ offset as in §6.1, and then follows it down as the cut-off begins to matter. **The identity is blind to the decoy, as the audit in §2.6 says.** The decline starts long before $w(t)$ reaches the largest range. This is consistent with the heuristic form of Proposition B: at small $\gamma$ the variance in ranges above $w$ converges slowly, and three remaining levels carry less than half of the untruncated sum.

### 6.4 Short range plus a ruler, $\gamma=0.1$ (200 runs each)

| $t\to2t$ | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---|---|---|---|---|---|
| direct, $\epsilon^2=0.1$ | 0.383 | 0.391 | 0.384 | 0.388 | 0.405 | 0.385 |
| direct, $\epsilon^2=0.01$ | 0.339 | 0.343 | 0.345 | 0.335 | 0.329 | 0.338 |

Errors $0.004$ to $0.017$. With $\epsilon^2=0.1$ the ruler carries $43\%$ of $C(0)$ and dominates throughout; the slope sits between $\frac13$ and $\kappa(0.1)=0.463$. With $\epsilon^2=0.01$ the slopes are $0.01$–$0.02$ above the pure short-range values at early times and indistinguishable later. **The cold-to-hot crossover of Track 311 is not resolved at these sizes.** This control is inconclusive and I draw nothing from it.

---

## 7. What a proof would have to look like

From §2.4 and §3, two necessary features, neither of which I can supply:

1. an identity or inequality exact to relative order $V(t)/t$, valid in every dimension, to play the part that Burke plays in 1+1D;
2. an explicit entry of the range through $L/w(t)\to0$, with an entry time that is not uniform in $L$.

Theorem A gives a dimension-free conserved quantity, the bracket $C(0)\,t\,s$, but in the amplitude direction, and the compensator $A$ is the whole difficulty. The one concrete place where the two requirements meet is §4(4): the difference of the compensators of a fine-range and a unit-range noise in Track 310 (5.4). I have no argument for its size.

## 8. Novelty, caveats, reproducibility

**Novelty.** (2.1)–(2.3) are in the archive (Tracks 285, 304). Theorem A, Corollaries A1–A2 and the scale-flow reading were not found there, but their moment content is (2.2). The first-chaos separation is Track 191. Proposition B is a soft continuity statement; its use as a filter sharpens Track 311 §7. Standard tools: the Itô formula for convex functions (Meyer; Carlen–Protter), Ehrhard's inequality (Ehrhard; Borell for general sets), Lévy's characterisation, Borell–TIS. Citations are from memory and were not re-checked.

**Caveats.**

- Theorem A is proved for the grid model only. The continuum statement needs almost sure uniqueness of the minimiser at almost every amplitude.
- Corollary A1 uses the continuum scaling (2.1). On the grid it holds with $\delta$ co-scaled, as in (2.3).
- Proposition B's proof uses a standard coercivity bound that I sketched and did not write in full. Its quantitative form is heuristic.
- `sensitivity.tex`, `strongtail.tex` and `rates.tex` were read only at the level of their theorem statements. I found no use for them in this approach.
- The other Round 26 reports in `scratch/round26/` were written concurrently and were not read. Overlap with them, in particular on the virial and share-balance side, is possible and was not checked.
- One process slip: the first batch of runs was started as a background job, against the brief. I killed it, deleted its partial output, and reran every run in the foreground. All reported numbers are from foreground, single-core, `nice -n 19` runs.

**Files** (all in `scratch/round26/track324/`; nothing outside `scratch/round26/` was modified):

- `flow.c`: the simulation, about 100 lines, no OpenMP. Build: `gcc -O2 -o flow flow.c -lm`.
- `run_fg.sh`: the eight foreground runs with their seeds, then `analyse.py`.
- `analyse.py`, `summary.txt`: the slopes and comparisons quoted above.
- `out_sr.txt`, `out_sr_halfdelta.txt`, `out_sr_beta09.txt`, `out_sr_beta10.txt`, `out_sr_beta11.txt`, `out_riesz03.txt`, `out_ruler.txt`, `out_ruler_weak.txt`: raw output.

Usage: `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 ./flow model M dx delta tmax beta nruns seed gamma [eps2]`. Longest single run: about 3 minutes. Total: about 14 minutes on one core.
