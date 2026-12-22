# Track 311 (Round 24, `Opus 5.6-max` #5): The long-range ruler. Measuring short-range growth with an infinitesimal Riesz tail

## 0. Verdict

**$\kappa_-=\kappa_+$ for short-range 3D FPP is NOT proved.** The new route gives real theorems about models arbitrarily close to short-range ones. It also cuts a universal form of Front 1 into two halves. (The universal form is stronger than Front 1 for one model: it says that all short-range models share one exponent.) *Upper half:* no short-range limit grows faster than one universal exponent $\kappa_+^*$, and an arbitrarily small perturbation of any model has exactly that exponent. This is settled for directed models. *Lower half:* no short-range model grows more slowly. This is reduced to one concrete statement and not proved.

**The idea.** In this archive the Riesz model has been a decoy. I use it as a measuring device. Add to a short-range environment $S$ an independent noise $\epsilon R_\gamma$ whose covariance decays like $|x|^{-\gamma}$, with $\epsilon$ as small as you like. The coefficient of that tail is never renormalised. So its strength relative to the true fluctuations grows when the local exponent is below
$$\kappa(\gamma)=\frac{2-\gamma}{4+\gamma}$$
and decays when it is above. The tail is a ruler with a single mark, at $\kappa(\gamma)$.

Here $\kappa_+^*$ is the largest growth exponent that any short-range scaling limit can have (§1). The Lean upper bound gives $\kappa_+^*<1/3$.

| # | Result | Status |
|---|---|---|
| Thm 1 | **Ruler theorem.** If $\kappa(\gamma)\ge\kappa_+^*$, then for *every* short-range $S$ and *every* $\epsilon>0$ the model $S+\epsilon R_\gamma$ has $\kappa_-=\kappa_+=\kappa(\gamma)$. If the inequality is strict, $a(t)\asymp\epsilon^{4/(4+\gamma)}t^{\kappa(\gamma)}$ with constants that do not depend on $S$ or $\epsilon$. | Proved for directed white-in-time Gaussian models. The explicit range $\gamma\le1/2$ also uses the Lean upper bound outside the exact class it was checked for (§1.3). |
| Cor 3 | **Critical ruler.** At the decay $\gamma_c$ with $\kappa(\gamma_c)=\kappa_+^*$, every $S+\epsilon R_{\gamma_c}$ has exponent exactly $\kappa_+^*$, however small $\epsilon>0$ is. | Proved, given $0<\kappa_+^*<\frac12$ |
| Thm 2 | **The `Osc-Riesz` decoy is real.** Its growth is $a(t)\asymp A(t)$ for an explicit $A$, so $\kappa_-<\kappa_+$. | Proved when its coldest exponent exceeds $\kappa_+^*$, e.g. all decays $\le1/2$. The archive had the lower bound and listed the upper bound as open (§5). |
| Thm 4 | **A trap reads the lower exponent.** If one attractive line potential of decay $\theta$ fails to localise geodesics at some strength $u>0$, then $\kappa_-(S)\ge\kappa_\theta=\frac{2-\theta}{2+\theta}$. | Proved for $S$ with the growth bounds (A6) |
| Cor 5 | If weak traps with $\kappa_\theta<\kappa_+^*$ never localise, then $\kappa_-(S)=\kappa_+(S)=\kappa_+^*$. | Proved implication, hypothesis open |

**Where it stalls (§7).** The ruler can only speed growth up. Positivity of a covariance fixes the sign of its amplitude, so it destabilises laws that grow too slowly and never laws that grow too fast. For each $\epsilon>0$ it eventually removes every slow epoch of $S+\epsilon R_{\gamma_c}$, but the time this takes diverges as $\epsilon\to0$. What is missing is that short-range models have no *cold* scaling limits, meaning none with exponent below $\kappa_+^*$.

**Decoys and 1+1D (§8).** The conclusion of Theorem 1 fails over `Osc-Riesz`, provably, and over `Osc-Pareto`, at the scaling level. For `Osc-q-Shape` it fails only if that decoy exists as described, which Track 312 has put in doubt. The step of the proof that breaks is identified each time. The proof is dimension-blind.

---

## 1. Setting

### 1.1 Models

I work in the directed class where (A1), (A2) and (A4) are exact. Let $\eta$ be Gaussian noise on $\mathbb R\times\mathbb R^2$ with covariance $\delta(s-s')\,C(x-x')$. Assume $C$ is smooth, isotropic and a superposition of functions $g*\tilde g$ with $g\ge0$ smooth and compactly supported, $\tilde g(x)=g(-x)$. Then $\eta$ is an increasing function of independent space-time white noises, so FKG holds. Put
$$T_{s,t}(x,y)=\min_{\gamma_s=x,\ \gamma_t=y}\int_s^t\Big(\tfrac12|\dot\gamma_r|^2\,dr+\eta(dr,\gamma_r)\Big)+\Lambda\,(t-s),$$
with $\Lambda$ fixed by zero speed, $t^{-1}\mathbb E\,T_{0,t}(0,0)\to0$. The noise integral is defined pathwise by integrating by parts in time. Write $T_t=T_{0,t}(0,0)$ and
$$a(t)=\mathrm{sd}(T_t),\qquad m(t)=\mathbb E\,T_t\ge0,\qquad Q(t)=\inf\{q>0:\ \mathbb E\,e^{|T_t|/q}\le2\}.$$
Then $a\le\sqrt2\,Q$ and $m\le Q$. The exponents $\kappa_\pm$ are the upper and lower limits of $\log a(t)/\log t$.

The model is *short-range* (SR), and is called $S$, if all the $g$ are supported in one ball. Three facts are exact, for short-range and long-range $C$ alike:

- composition, $T_{r,t}(x,z)=\min_y[T_{r,s}(x,y)+T_{s,t}(y,z)]$;
- independence and stationarity of disjoint time slabs;
- shear: with $Z_{s,t}(x,y)=T_{s,t}(x,y)-\frac{|x-y|^2}{2(t-s)}$, the law of the field $Z_{s,t}(\cdot,\cdot)$ is invariant under $(x,y)\mapsto(x+a,y+b)$ for all $a,b$.

### 1.2 Short-range laws and the number $\kappa_+^*$

For $0<\theta\le1/2$ let $\mathcal S_\theta$ be the set of laws of random functions $D_{s,t}(x,y)$, $0\le s<t\le1$, such that

- (a) $D$ has composition, independent stationary slabs, shear and rotation invariance, and positive association;
- (b) $D$ is a limit in law of rescaled models whose range tends to zero in the rescaled units, so passage times confined to regions at positive distance are independent;
- (c) $D$ has zero speed, in the form of the pressure inequality: for all $\lambda,h>0$, with cells $c_z=h(z+[0,1]^2)$,
$$\sum_{z\in\mathbb Z^2}\mathbb E\exp\Big(-\lambda\inf_{x\in c_0,\,y\in c_z}D_{0,1}(x,y)\Big)\ \ge\ 1;$$
- (d) $Q_D(1)=1$ and $Q_D(s)\le s^\theta$ for $0<s\le1$.

Condition (c) is needed: the deterministic law $c(t-s)+\frac{|x-y|^2}{2(t-s)}$ satisfies everything else. I also admit limits of 3D FPP along its growth records, which have the same properties. Define
$$\kappa_+^*=\sup\{\theta:\ \mathcal S_\theta\ne\varnothing\}.$$
This is the largest growth exponent of any short-range scaling limit. By compactness the supremum is attained whenever it is positive. Taking limits along records gives $\kappa_+(S)\le\kappa_+^*$ for every SR model and for 3D FPP. The question is whether SR laws can also grow more slowly.

### 1.3 The one imported input

**(E)** $\kappa_+^*<1/3$.

This is the strict upper power proved in the Lean development (`Growth.md`, `UpperGuide.md`). It is checked there for limits of 3D FPP along records. Its written guide uses composition, slab independence, shear, the pressure inequality, association, disjoint occurrence and decorrelation at a distance. All of these hold for the laws in $\mathcal S_\theta$. I did not re-check the formal proof line by line for the white-in-time class. The brief lists $\frac15\le\kappa_-\le\kappa_+<\frac13$ as known for directed 2+1D models with exact shear, which is this class. What I use is the version for limit laws, $\mathcal S_{1/3}=\varnothing$.

**(E) enters only when I replace "$\kappa(\gamma)>\kappa_+^*$" by "$\gamma\le1/2$"**, using $\kappa(1/2)=1/3$, and in §6.1 to know that $\kappa_+^*<\frac12$. Every other statement holds without it.

---

## 2. The ruler

Fix $\psi=g*\tilde g$ with $g\ge0$ a smooth radial bump supported in $B_{1/2}$, normalised by $\psi(0)=1$. For $0<\gamma<2$ let $R_\gamma$ be the noise with covariance
$$C_\gamma(x)=\int_1^\infty\ell^{-\gamma}\,\psi(x/\ell)\,\frac{d\ell}{\ell}.$$
It is a sum of independent noises of every range $\ell\ge1$, with strength $\ell^{-\gamma}$ per unit of $\log\ell$. Three facts follow by substitution:

- $C_\gamma(x)=c\,|x|^{-\gamma}$ exactly for $|x|\ge1$;
- the part of $C_\gamma$ with $\ell\le L$ has range $L$. The rest, $C_\gamma^{>L}$, satisfies $0\le C_\gamma^{>L}\le\gamma^{-1}L^{-\gamma}$ and $|\nabla^kC_\gamma^{>L}|\le c_kL^{-\gamma-k}$;
- $\hat C_\gamma(k)\ge c\,|k|^{\gamma-2}$ for $|k|\le1$.

$S+\epsilon R_\gamma$ denotes the model with covariance $C_S+\epsilon^2C_\gamma$.

**The conserved coupling.** Rescale time by $t$, passage time by $q$ and space by $w=(tq)^{1/2}$, which is the only choice that keeps the kinetic term. The coefficient of the $|x|^{-\gamma}$ tail is multiplied by $t\,w^{-\gamma}q^{-2}$ and by nothing else, because the noise is an external field. So the strength of the ruler at time $t$ and amplitude $q$ is
$$\varrho(t,q)=\epsilon^2\,t\,w^{-\gamma}q^{-2}=\epsilon^2\,t^{1-\gamma/2}\,q^{-(2+\gamma/2)}.$$
Since $1-\frac\gamma2=\kappa(\gamma)\,(2+\frac\gamma2)$,
$$\varrho(t,\,h\,t^\theta)=\epsilon^2\,h^{-(2+\gamma/2)}\;t^{\,(2+\gamma/2)(\kappa(\gamma)-\theta)}.\tag{2.1}$$
Two readings of (2.1) drive everything below.

- On a law with exponent $\kappa$ the ruler grows at the exact rate $(2+\frac\gamma2)(\kappa(\gamma)-\kappa)$ per unit of $\log t$. It is relevant on cold laws and irrelevant on hot ones.
- If $a(t)$ is far above the line $\epsilon^{4/(4+\gamma)}t^{\kappa(\gamma)}$, the ruler is invisible at time $t$.

For a hypothetical fixed point, Track 48 found the same rate in the form $1-2\kappa-\gamma\frac{1+\kappa}2$. Nothing below assumes a fixed point.

---

## 3. Three lemmas

Fix a model of the form $S+\epsilon R_\gamma$ (Lemma 1 holds for any $C$ in §1.1). For $u,q>0$ put $w=(uq)^{1/2}$ and
$$D_{s,t}(x,y)=q^{-1}\,T_{us,ut}(wx,wy),\qquad Z^D_{s,t}(x,y)=D_{s,t}(x,y)-\tfrac{|x-y|^2}{2(t-s)}\qquad(0\le s<t\le1).$$
The window hypothesis with exponent $\theta\in(0,\frac12]$ is
$$Q(s)\le(s/u)^\theta\,q\qquad\text{for all }0<s\le u.\tag{W}$$
Constants $c,C$ depend only on $\theta$ and, where it appears, $\gamma$. They never depend on the model.

**Lemma 1 (window estimates).** *Assume (W). Let $r_t=t^{(1+\theta)/2}$, and fix $\zeta\in(\frac12,\frac{1+\theta}2)$.*

1. *For $0<t\le1$ the supremum of $|Z^D_{0,t}|$ over $B_{r_t}\times B_{r_t}$ has $\psi_1$ norm at most $C\,t^\theta$.*
2. *$\mathbb P\big(\sup_{B_1\times B_1}|Z^D_{0,1}|>\lambda\big)\le C\exp(-c\,\lambda^{1/(1-\theta)})$.*
3. *With probability at least $1-C\exp(-c\,H^{2/(1-\theta)})$, every minimiser $\gamma$ for $D_{0,1}(x,y)$, $x,y\in B_1$, stays in $B_{CH}$, and its increment over every dyadic interval of length $2^{-j}$ is at most $CH\,2^{-j\zeta}$.*

*Proof.* (1) By scaling take $t=1$. For the upper bound, join $(0,x)$ to $(1,y)$ through grid points $x_j$ nearest to $x$ at times $2^{-j-2}$, on grids of mesh $2^{-j(1+\theta)/2}$, and similarly at $y$. Step $j$ costs a kinetic term $O(2^{-j\theta})$ plus the maximum of $C2^{j(1+\theta)}$ variables of $\psi_1$ norm $2^{-j\theta}$. The sum of $j\,2^{-j\theta}$ converges. For the lower bound at duration at most $\frac13$, use $D_{-1,0}(0,x)+D_{0,1}(x,y)+D_{1,2}(y,0)\ge D_{-1,2}(0,0)$ and the upper bound for the outer terms. For duration in $(\frac13,1]$ split into three slabs and sum $e^{-\mu D}$ over chains of cells. The kinetic term makes each sum over cells finite.

(2) Split $[0,1]$ into $n$ slabs. Above, $D_{0,1}(x,y)$ is at most a sum of $n$ independent terms of $\psi_1$ norm $Cn^{-\theta}$ along a polygonal chord, so the tail is at most $C^n e^{-cn^\theta\lambda}$. Below, the sum over chains of cells gives the same bound. Take $n=c'\lambda^{1/(1-\theta)}$.

(3) If the midpoint of a minimiser over a dyadic interval of length $2\delta$ is at distance $h$ from the middle of its chord, the kinetic excess is $h^2/\delta$, and the noise on the three intervals must pay for it. For $h=H\delta^\zeta$ this excess is $H^2\delta^{2\zeta-1-\theta}$ in units of the noise scale $\delta^\theta$, a negative power of $\delta$. By (2) at that scale, each choice of cells has probability at most $C\exp(-c\,(H^2\delta^{2\zeta-1-\theta})^{1/(1-\theta)})$, which beats the polynomial number of cells at every level. Sum over levels. $\square$

**Lemma 2 (a weak ruler can be cut).** *Assume (W) and let $L=\delta w\ge1$. Let $D'$ be built like $D$, with the same $\Lambda$, but without the part $\epsilon\,\eta^{>L}$ of the ruler with ranges above $L$. For fixed $\delta$, $\sup|D-D'|\to0$ in probability on compact sets as $\varrho(u,q)\to0$, uniformly over models.*

*Proof.* In rescaled units the removed noise $\hat\eta$ has covariance at most $\gamma^{-1}\delta^{-\gamma}\varrho$, with $k$-th derivatives at most $c_k\delta^{-\gamma-k}\varrho$.

*Integrals along minimisers are small.* Let $\gamma$ satisfy the increment bound in Lemma 1(3). Compare Riemann sums of $\int\hat\eta(ds,\gamma_s)$ on consecutive dyadic grids. Level $j$ contributes at most $2^j\cdot CH2^{-j\zeta}\cdot2^{-j/2}\,(C_\delta\,\varrho\,(j+\log H))^{1/2}\,G$, where $H\ge1$ and the random factor $G$ has Gaussian tails. This is summable because $\zeta>\frac12$. So the integral is at most $C_\delta\,\varrho^{1/2}H(1+\log H)^{1/2}G$, uniformly over such paths. For minimisers, $H$ has a lighter tail than a Gaussian by Lemma 1(3). So the product has exponential moments, and the integral has $\psi_1$ norm $O(\varrho^{1/2})$.

*One direction.* Evaluate the action without $\hat\eta$ on the minimiser of $D$: $D'\le D+O(\varrho^{1/2})$.

*Regularity for $D'$.* Passage times are concave in the noise, since they are minima of affine functions. As $\hat\eta$ is independent of the remaining noise $\eta'$ and centred, Jensen gives $\mathbb E[D\mid\eta']\le D'$, also after taking infima over pairs of cells. So the lower tails of $D'$ are no worse than those of $D$. The upper tails follow from the first direction, applied at every scale $s\le u$; in the units of scale $s$ the removed noise is no stronger than at scale $u$. Hence $D'$ satisfies (W) with $Cq$ in place of $q$, and Lemma 1 applies to its minimisers.

*Other direction.* Evaluate the full action on the minimiser of $D'$. $\square$

**Lemma 3 (a weak ruler leaves a short-range limit).** *Take models $S_k+\epsilon_kR_\gamma$ and times $u_k$ with $q_k=Q(u_k)$, such that (W) holds with exponent $\theta$ up to a factor $1+o(1)$. Suppose $w_k\to\infty$, the range of $S_k$ is $o(w_k)$, and $\varrho(u_k,q_k)\to0$. Then a subsequence of the rescaled passage functions converges in law to some $D\in\mathcal S_\theta$. In particular $\theta\le\kappa_+^*$.*

*Proof.* Lemma 1 gives tightness, and (a) passes to the limit. For (b), apply Lemma 2 with $\delta=\delta_k\to0$ slowly: $D$ is also the limit of the cut models, whose range in rescaled units tends to $0$. For (d), Lemma 1(2) makes $\exp|D^{(k)}_{0,1}(0,0)|$ uniformly integrable, so $Q_D(1)=1$ exactly, and $Q_D(s)\le s^\theta$ by lower semicontinuity. For (c), suppose the sum were $p<1$ for the prelimit. Expanding over chains of cells would give $\mathbb E\,e^{-\lambda T_{nu}/q}\le p^n$, hence $\mathbb E\,T_{nu}\ge(q/\lambda)\,n\log(1/p)$, which contradicts zero speed. So the sum is at least $1$ before the limit. By Lemma 1(2) and the kinetic term it passes to the limit by dominated convergence. $\square$

---

## 4. The ruler theorem

**Theorem 1.** *Let $S$ be any short-range model, $\epsilon>0$, $0<\gamma<2$, and $\bar\kappa=\max\{\kappa(\gamma),\kappa_+^*\}$. Assume $\bar\kappa<\frac12$. (If $\kappa_+^*=\frac12$, part 1 is the Poincaré bound and parts 3 and 4 are empty.) For the model $S+\epsilon R_\gamma$:*

1. *(ceiling) $\kappa_+\le\bar\kappa$;*
2. *(floor) $\kappa_-\ge\kappa(\gamma)-\frac\gamma4\,(\bar\kappa-\kappa(\gamma))$;*
3. *if $\kappa(\gamma)\ge\kappa_+^*$, then $\kappa_-=\kappa_+=\kappa(\gamma)$;*
4. *if $\kappa(\gamma)>\kappa_+^*$, there are $c_\gamma,C_\gamma>0$, independent of $S$ and $\epsilon$, with*
$$c_\gamma\,\epsilon^{\frac4{4+\gamma}}\,t^{\kappa(\gamma)}\ \le\ a(t)\ \le\ C_\gamma\,\epsilon^{\frac4{4+\gamma}}\,t^{\kappa(\gamma)}\qquad\text{for }t\ge t_0(S,\epsilon).$$

*By (E), parts 3 and 4 hold for every $0<\gamma\le\frac12$. The transverse exponent is then $\xi=\frac{1+\kappa}2=\frac3{4+\gamma}$.*

*Proof of 1.* Take $\theta<\frac12$ with $\theta\ge\kappa(\gamma)$ and $\theta>\kappa_+^*$. I claim $\sup_tQ(t)\,t^{-\theta}<\infty$. As $t\to0$ the noise is smooth, $Q(t)=O(t^{1/2})$, and $Q(t)t^{-\theta}\to0$. If the supremum were infinite, there would be near-records $u_k\to\infty$: $Q(s)\le(1+o(1))(s/u_k)^\theta Q(u_k)$ for $s\le u_k$, with heights $h_k=Q(u_k)u_k^{-\theta}\to\infty$. By (2.1),
$$\varrho(u_k,Q(u_k))=\epsilon^2h_k^{-(2+\gamma/2)}\,u_k^{(2+\gamma/2)(\kappa(\gamma)-\theta)}\ \longrightarrow\ 0 .$$
The range of $S$ is fixed and $w_k\to\infty$. Lemma 3 gives $\theta\le\kappa_+^*$, a contradiction. $\square$

*The Cameron–Martin bound.* Suppose (W) holds at time $t$ with amplitude $q$ and some fixed exponent $\theta_1>0$. By Lemma 1(3) every minimiser for $T_t$ stays in $B_R$, $R=H(tq)^{1/2}$, with probability at least $\frac12$. Choose $\chi\ge0$ with $\chi\ge1$ on $B_1$ and $\hat\chi$ supported in $B_1$. For $h(s,x)=A\,\chi(x/R)$ on $[0,t]$ and $R\ge1$, the lower bound on $\hat C_\gamma$ gives the Cameron–Martin norm
$$\|h\|^2\le t\,A^2\epsilon^{-2}\int\frac{R^4|\hat\chi(Rk)|^2}{c\,|k|^{\gamma-2}}\,dk=C\,t\,A^2\epsilon^{-2}R^{\gamma}.$$
Normalise $\|h\|=1$. Since $T_t$ is concave in the noise, its derivative in the direction $h$ is the integral of $h$ along a minimiser. So
$$a(t)\ \ge\ \mathrm{Cov}\big(T_t,\eta(h)\big)\ \ge\ \tfrac12At,\qquad\text{that is,}\qquad a(t)^2\ \ge\ c\,\epsilon^2\,t\,(tq)^{-\gamma/2}.\tag{4.1}$$

*Proof of 2 and 3.* Fix $0<\theta_1<\bar\kappa$ and $\theta>\bar\kappa$. By part 1, $q(t)=\sup_{s\le t}(t/s)^{\theta_1}Q(s)\le C\,t^\theta$, and (W) holds at $t$ with amplitude $q(t)$ and exponent $\theta_1$ by definition. So (4.1) gives $2\kappa_-\ge1-\frac\gamma2-\frac\gamma2\bar\kappa$. Substitute $1-\frac\gamma2=(2+\frac\gamma2)\kappa(\gamma)$. If $\bar\kappa=\kappa(\gamma)$, the floor and the ceiling coincide. $\square$

*Proof of 4.* Fix $\theta'$ with $\kappa_+^*<\theta'<\kappa(\gamma)$. Call $u$ a *near-record* if $Q(s)\le2(s/u)^{\theta'}Q(u)$ for all $s\le u$.

*Claim.* There is $\varrho_*=\varrho_*(\gamma)>0$ such that every near-record $u\ge u_*(S,\epsilon)$ has $\varrho(u,Q(u))\ge\varrho_*$. Otherwise there are models $S_k+\epsilon_kR_\gamma$ and arbitrarily late near-records with coupling at most $1/k$. Take them so late that the range of $S_k$ is $o(w_k)$. As in Lemma 3, the limit is an SR law with $Q_D(1)=1$ and $Q_D(s)\le2s^{\theta'}$. For $\kappa_+^*<\theta''<\theta'$ the maximum of $Q_D(s)s^{-\theta''}$ over $(0,1]$ is attained. Zooming to that time gives an element of $\mathcal S_{\theta''}$, a contradiction.

At a near-record $u\ge u_*$ the claim reads $Q(u)\le C\epsilon^{4/(4+\gamma)}u^{\kappa(\gamma)}$. For large $t$ choose $u\le t$ with $Q(u)u^{-\theta'}\ge\frac12\sup_{s\le t}Q(s)s^{-\theta'}$. This is a near-record, and $u\to\infty$ with $t$ by part 3, since $\theta'<\kappa(\gamma)$. Hence for all $s\le t$
$$Q(s)\ \le\ 2\Big(\frac su\Big)^{\theta'}Q(u)\ \le\ C\,\epsilon^{\frac4{4+\gamma}}\Big(\frac st\Big)^{\theta'}\Big(\frac ut\Big)^{\kappa(\gamma)-\theta'}t^{\kappa(\gamma)}\ \le\ C\,\epsilon^{\frac4{4+\gamma}}\Big(\frac st\Big)^{\theta'}t^{\kappa(\gamma)}.$$
At $s=t$ this is the upper bound. It is also (W) at time $t$ with amplitude $q=C\epsilon^{4/(4+\gamma)}t^{\kappa(\gamma)}$. Then (4.1) gives $a(t)^2\ge c\,\epsilon^{2-\frac{2\gamma}{4+\gamma}}t^{2\kappa(\gamma)}=c\,\epsilon^{\frac8{4+\gamma}}t^{2\kappa(\gamma)}$. $\square$

**What the proof uses.** The upper bound does not compute anything in the long-range phase. It says that if fluctuations ever got far above the ruler, the ruler would be invisible there, and a short-range law would have to sustain growth $t^{\kappa(\gamma)}$, which is too fast for it. The lower bound is the exact noise of the ruler inside the tube of the geodesic.

---

## 5. The Riesz decoy is a theorem

The same argument works when the ruler has a slowly varying decay. In part of the range it settles a point that the archive lists as open.

- Track 168 (§4.2) has the lower bound for noise of this kind, by Cameron–Martin and up to a wandering bound for the minimiser. It sketched the upper bound on the assumption of a uniform short-range bound below $\kappa(\gamma)$.
- Tracks 168, 174, 188 and 189 list the upper bound as unproved. Track 174 (§7.5) adds that no proved example with $\kappa_-<\kappa_+$ keeps exact shear.
- Track 286 built an oscillating covariance and showed that its noise converges to Riesz noise in each epoch. It then took the growth exponents from scaling, as did Track 305.

Theorem 2 supplies the upper bound, and hence an example that keeps exact shear. Its hypothesis is the one Track 168 made, with $\kappa_+^*$ as the uniform bound. The compactness argument provides the uniformity that was missing.

Let $V:[1,\infty)\to(0,\infty)$ be smooth with $V(1)=1$ and $-\gamma_2\le\frac{d\log V}{d\log\ell}\le-\gamma_1$, where $0<\gamma_1<\gamma_2<2$. Let $R_V$ be the noise with covariance $C_V(x)=\int_1^\infty V(\ell)\,\psi(x/\ell)\,\frac{d\ell}\ell$. (Track 286 prescribes the Fourier transform instead, with the same decays.) For large $t$ let $A(t)$ solve
$$A^2=t\,V\big((tA)^{1/2}\big).$$
The left side increases in $A$ and the right side decreases, so $A$ is unique. If $V$ has logarithmic slope $-g$ at $(tA)^{1/2}$, differentiation shows that $A$ has logarithmic slope exactly $\kappa(g)$ at $t$. Extend $A$ to small $t$ with slope $\frac12$.

**Theorem 2.** *Suppose $\kappa(\gamma_2)>\kappa_+^*$; by (E) this holds if $\gamma_2\le\frac12$. Then for every short-range $S$, including $S=0$, the model $S+R_V$ satisfies $c\,A(t)\le a(t)\le C\,A(t)$ for large $t$. If the slope of $\log V$ alternates between $-\gamma_1$ and $-\gamma_2$ on windows $[e^{v_m},e^{v_{m+1}}]$ with $v_{m+1}/v_m\to\infty$, then $\kappa_-=\kappa(\gamma_2)<\kappa(\gamma_1)=\kappa_+$.*

*Proof.* *Upper bound.* If $Q/A$ were unbounded, take near-records $u_k$ of $Q/A$. Since $A(s)/A(u)\le(s/u)^{\kappa(\gamma_2)}$, (W) holds there with exponent $\kappa(\gamma_2)$. The coupling is $u\,V(w)/Q^2$ with $w=(uQ)^{1/2}\ge(uA)^{1/2}$ at late near-records. Because $V$ decreases, it is at most $u\,V((uA)^{1/2})/Q^2=(A/Q)^2\to0$. The part of $C_V$ with ranges above $\delta w$ is at most $\gamma_1^{-1}\delta^{-\gamma_2}V(w)$, with derivatives to match, so Lemmas 2 and 3 apply. They give $\kappa(\gamma_2)\le\kappa_+^*$, a contradiction.

*Lower bound.* Now (W) holds at every large $t$ with amplitude $C\,A(t)$. Use $\hat C_V(k)\ge c\,|k|^{-2}V(1/|k|)$ in the Cameron–Martin bound. It gives $a(t)^2\ge c\,t\,V((tA)^{1/2})=c\,A(t)^2$. $\square$

This covers exponents in $[\frac13,\frac12)$. The versions of the decoy tuned to 2+1D values, with decays $0.55$ to $0.80$ and exponents $0.25$ to $0.32$, would need $\kappa_+^*<\frac14$. They remain heuristic.

---

## 6. What this says about Front 1

### 6.1 The critical ruler selects one number

Assume $0<\kappa_+^*<\frac12$. The Lean lower bound for 3D FPP limits gives the first inequality, and (E) gives the second. Let $\gamma_c=\frac{2-4\kappa_+^*}{1+\kappa_+^*}\in(0,2)$, so that $\kappa(\gamma_c)=\kappa_+^*$.

**Corollary 3.** *For every short-range $S$ and every $\epsilon>0$, the model $S+\epsilon R_{\gamma_c}$ has $\kappa_-=\kappa_+=\kappa_+^*$. Consequently, $\kappa_-(S)=\kappa_+(S)=\kappa_+^*$ if and only if $\epsilon\mapsto\kappa_-(S+\epsilon R_{\gamma_c})$ is continuous at $\epsilon=0$.*

*Proof.* The first claim is Theorem 1(3). So the function equals $\kappa_+^*$ for all $\epsilon>0$, and continuity at $0$ says $\kappa_-(S)=\kappa_+^*$. Always $\kappa_+(S)\le\kappa_+^*$. $\square$

Models with a genuine exponent are therefore dense: an arbitrarily small change of the covariance, uniformly in space, is enough. The exponent selected by the vanishing critical ruler is the same for every $S$.

Call a short-range law *cold* if its exponent is below $\kappa_+^*$. The universal form of Front 1 is that **there are no cold short-range laws**. By (2.1) the critical ruler grows on a law of exponent $\kappa$ at rate $(2+\frac{\gamma_c}2)(\kappa_+^*-\kappa)$. So cold laws are exactly the short-range laws that are unstable to it.

This universal form is stronger than Front 1 for a single model, since it also makes the exponent the same for all of them. The method forces it. Once the ruler is cut at scale $\delta w$, the remaining model is short-range but it is no longer $S$. So the threshold has to be the universal $\kappa_+^*$ and not $\kappa_+(S)$.

### 6.2 A trap reads the lower exponent

The noise ruler measures $\kappa_+^*$ from above. A different probe measures $\kappa_-(S)$ from below.

Let $V_\theta(x)=(1+|x|^2)^{-\theta/2}$ with $0<\theta<2$. Let $T^u_t$ be the passage time from $(0,0)$ to $(t,0)$ with the extra running reward $u\,V_\theta(\gamma_s)\,ds$. Concatenation at the axis makes $\mathbb E\,T^u_t$ subadditive, so
$$f_\theta(u)=-\lim_{t\to\infty}\frac{\mathbb E\,T^u_t}t=\sup_{t>0}\Big(-\frac{\mathbb E\,T^u_t}t\Big)\ \ge\ 0$$
exists. It is convex and nondecreasing in $u$. The trap *localises* at strength $u$ if $f_\theta(u)>0$. For this part assume (A6) for $S$, as proved in Lean for 3D FPP: $Q\le Ca$, and $a(s)\le C(s/t)^b\,a(t)$ for $1\le s\le t$ with some $b>0$.

**Theorem 4.** *Let $\kappa_\theta=\frac{2-\theta}{2+\theta}$. If $\kappa_-(S)<\kappa_\theta$, then $f_\theta(u)>0$ for every $u>0$. Equivalently, if $f_\theta(u)=0$ for a single $u>0$, then $\kappa_-(S)\ge\kappa_\theta$.*

*Proof.* By (A6), (W) holds at every large $t$ with amplitude $C\,a(t)$. So the minimiser of $T_t$ stays in $B_{Hw}$, $w=(t\,a(t))^{1/2}$, with probability at least $\frac12$. Evaluating $T^u_t$ on it gives, for every such $t$,
$$f_\theta(u)\ \ge\ c\,u\,w(t)^{-\theta}-C\,\frac{a(t)}t .$$
The ratio of the two terms is a constant times $u\,t^{1-\theta/2}a(t)^{-(1+\theta/2)}$. If $a(t)\le t^{\kappa'}$ along a sequence with $\kappa'<\kappa_\theta$, this ratio is at least $u\,t^{(1+\theta/2)(\kappa_\theta-\kappa')}\to\infty$. $\square$

**Corollary 5.** *Let $S$ satisfy (A6). Suppose that for every $\theta<2$ with $\kappa_\theta<\kappa_+^*$ there is $u>0$ with $f_\theta(u)=0$. Then $\kappa_-(S)=\kappa_+(S)=\kappa_+^*$.*

The two probes see opposite ends for a structural reason. Localisation needs *one* favourable scale, and subadditivity then makes the gain permanent, so the trap detects the smallest exponent. The noise ruler loses only if fluctuations can outrun it, so it detects the largest. An exponent $\kappa$ corresponds to decays $\gamma=\frac{2-4\kappa}{1+\kappa}$ and $\theta=\frac{2(1-\kappa)}{1+\kappa}$, which satisfy $3\theta=2(1+\gamma)$. At $\kappa=0.24$ they are $\gamma\approx0.84$ and $\theta\approx1.23$.

Corollary 5 states the lower half as a delocalisation problem. Its hypothesis mentions no exponent of $S$, only the sign of a convex function: $\mathbb E\,T^u_t\ge0$ for all $t$, for one small $u$. I did not prove it.

*A circularity to avoid.* The natural attempt is a recursion over scales, showing that the gain from the trap stays a small multiple of $a(t)$. That recursion needs the trap to be weak at every scale, which means $a(t)\ge t^{\kappa_\theta}$, the conclusion we want. So it can only give the converse of Theorem 4: traps with $\kappa_\theta<\kappa_-(S)$ do not localise when weak. Even that needs a uniform bound on how often a near-minimiser can visit a given line, which I do not have for $d_\perp=2$. A proof of the lower half must establish delocalisation without assuming growth.

---

## 7. Why it stalls

**1. Rulers can only speed growth up.** If $\hat C(k)\sim A|k|^{\gamma-2}$ as $k\to0$ with $\gamma<2$, then $A\ge0$ by Bochner's theorem. The conserved amplitude has one sign, and it acts only on laws that grow more slowly than its mark. A probe that destabilised *hot* laws would give the missing half. The only candidate I found is long-range hopping, a jump of length $|x|$ at cost $|x|^\sigma$. It is relevant exactly when $\kappa>\frac\sigma{2-\sigma}$. But hops also break the relation $w^2=ta$ on which every estimate here rests, and no upper bound on $a$ follows.

**2. Removing the ruler is a singular limit.** Let $t_\times(\epsilon)$ be the first $t\ge1$ with $\epsilon^2t^{1-\gamma_c/2}a_S(t)^{-(2+\gamma_c/2)}\ge1$. By (2.1),
$$\kappa_-(S)=\kappa_+^*\quad\Longleftrightarrow\quad\frac{\log t_\times(\epsilon)}{\log(1/\epsilon)}\to\infty\ \text{ as }\epsilon\to0 .$$
On a law with exponent $\kappa<\kappa_+^*$ the crossover comes at a finite power, $\epsilon^{-2/\lambda}$ with $\lambda=(2+\frac{\gamma_c}2)(\kappa_+^*-\kappa)$. Theorem 1 describes $S+\epsilon R_{\gamma_c}$ after $t_\times(\epsilon)$. The question about $S$ is what happens before. The theorem takes the two limits in the wrong order, and nothing in it is uniform as $\epsilon\to0$.

**3. The instability is transverse.** A cold law is destabilised by a perturbation outside the short-range class. A short-range model never excites that direction, so the instability is no contradiction by itself. This matches the barrier found in Tracks 268, 299 and 308 from other sides.

**4. There is no monotonicity to transport information.** One would like to compare $S$ with $S+\epsilon R$ directly. But adding independent noise to one competitor can *lower* the variance of a minimum. For independent standard normals $X,Z$ with density $f$ and distribution function $F$,
$$\frac{d}{d(\sigma^2)}\,\mathrm{Var}\big(\min(m+\sigma Z,X)\big)\Big|_{\sigma=0}=1-F(m)-f(m)\,\big(mF(m)+f(m)\big),$$
which is $-0.0119$ at $m=3$. At $\sigma=1.5$ the variance has dropped from $0.9975$ to $0.9509$.

**What would finish the universal form of Front 1.** Either of these:

- *(continuity)* $\kappa_-(S+\epsilon R_{\gamma_c})\to\kappa_-(S)$ as $\epsilon\to0$;
- *(delocalisation)* a sufficiently weak line trap $u|x|^{-\theta}$ with $\kappa_\theta<\kappa_+^*$ has zero free energy.

The first is equivalent to the claim. The second implies it, so it is at least as hard. I still think it is the better target. It concerns one thermodynamic function with convexity, monotonicity in the potential and a finite-size criterion, and it uses $d_\perp=2$ (§8.2). The circular route is marked in §6.2.

**A filter for other tracks.** Any argument that would show some short-range model growing more slowly than $t^{\kappa_+^*}$ must use exact decorrelation at infinity, since it fails for $S+\epsilon R_{\gamma_c}$ at every $\epsilon>0$. An argument that excludes cold laws may tolerate such tails. It can then be tested on $S+\epsilon R_{\gamma_c}$, where the answer is known and the only question is uniformity in $\epsilon$.

---

## 8. Tests

### 8.1 The three single-pillar decoys

A proof that worked over a decoy background would be wrong. Theorem 1 passes. Its *conclusion* fails over the first background, provably, and over the second at the scaling level. Over the third it fails if the decoy exists as described. In each case an identifiable step of the proof breaks.

| Background $S$ | Pillar dropped | What happens to $S+\epsilon R_\gamma$ | Step of the proof that breaks |
|---|---|---|---|
| `Osc-Riesz` with decays $\gamma_1<\gamma_2<\gamma$ | (A3) | The background tail beats the ruler at every large distance, so growth still oscillates between $\kappa(\gamma_2)$ and $\kappa(\gamma_1)$. This is a theorem for $\gamma\le\frac12$ (Theorem 2 with $V+\epsilon^2\ell^{-\gamma}$ in place of $V$). | Lemma 3(b). When the ruler is invisible, what remains is not short-range, and $\kappa_+^*$ does not bound it. |
| `Osc-Pareto`, `TailMod-LPP` | (A6) | Heavy tails give exponents $\frac{2+d_\perp}{2\alpha-d_\perp}$, here $\frac2{\alpha-1}$. They can exceed the mark: $\alpha=6.5$ gives $\frac4{11}>\frac13$. The ruler $\gamma=\frac12$ is then irrelevant, and an oscillating $\alpha$ still oscillates. (Scaling level, exponents from Tracks 304 and 305.) | $Q=\infty$. Lemma 1 fails, and the limit is not in $\mathcal S_\theta$. |
| `Osc-q-Shape`, Model C2 | (A4) | If the limit shape has power $q$, the scaling relation is $w^q=t^{q-1}a$ and the mark moves to $\frac{q-(q-1)\gamma}{2q+\gamma}$. At $\gamma=\frac12$ it is $\frac5{14}$, $\frac13$, $\frac4{13}$ for $q=\frac32,2,3$. When $q$ oscillates with scale, so does the exponent that the ruler imposes. (Scaling level.) The premise is in doubt. Track 312 (§7.1) has a bound for $q<2$ and numerics for $q=4$ which suggest that noise turns a microscopic cost $\lvert v\rvert^q$ into a quadratic limit shape. | §2. The relation $w=(tq)^{1/2}$ is what makes the coupling (2.1) conserved along a single exponent. |

Theorem 4 uses neither (A3) nor short range, only (A6) and shear, so it holds over `Osc-Riesz`. There it says that traps with $\kappa_\theta>\kappa_-$ localise however weak they are. The delocalisation hypothesis therefore fails on this decoy, as it must. A proof of it for short-range $S$ has to use (A3).

### 8.2 The 1+1D test

- **Nothing in the proof of Theorem 1 sees the dimension.** With $d_\perp=1$ and $0<\gamma<1$, the same proof gives the same $\kappa(\gamma)$, with the one-dimensional number $\kappa_+^*(1)$ as threshold. It uses neither planarity nor the identity $2H=1$. The solvable limits are short-range laws with $Q(s)=s^{1/3}$, so $\kappa_+^*(1)\ge\frac13$. Hence *every* planar short-range model of the kind in §1.1, solvable or not, acquires a true exponent under an arbitrarily small ruler with $\kappa(\gamma)\ge\kappa_+^*(1)$.
- **It does not explain the value $\frac13$.** Theorem 1 takes the threshold as given. Short-range noise is itself a ruler, with $\gamma=d_\perp$. For $d_\perp=1$ this gives the classical floor $4\kappa_-+\kappa_+\ge1$, for $d_\perp=2$ it gives nothing. Short-range growth in $2+1$ dimensions carries no ruler of its own, which is why Front 1 is hard there.
- **Corollary 5 does see the dimension.** In $1+1$D a line trap with $\theta>1$ acts like a short-range trap, which is exactly marginal at $\kappa=\frac13$. In solvable models it localises at every strength (the slow-bond theorem of Basu, Sidoravicius and Sly, cited from memory). So the hypothesis fails for these models although $\kappa_-=\kappa_+=\frac13$. For $d_\perp=2$ a short-range trap has mark $\kappa_2=0$, strictly below the true exponent, and there is room. The delocalisation route is therefore not dimension-blind, and it is not a necessary condition in general.

---

## 9. Numerical check

This is a sanity check of Theorem 1, not evidence used in its proof. The model is the lattice polymer $h_{t+1}(x)=\min_{|e|\le1}h_t(x+e)+\eta_t(x)$ on a torus. The ruler noise has covariance $(1+|x|^2)^{-\gamma/2}$. Its spatially constant mode only adds an independent Brownian motion, so I left it out of the simulation and added its variance back exactly. Slopes are of $\log a(t)$ against $\log t$, with jackknife errors over samples.

| $d_\perp$ | box | background | ruler $(\epsilon,\gamma)$ | predicted | measured slope, early window | late window | $a$ at last time |
|---|---|---|---|---|---|---|---|
| 1 | 8192 | near-Gaussian | none | 1/3 | 0.325 ± 0.006 on [256, 1024] | 0.335 ± 0.010 on [1024, 4096] | 13.46 ± 0.20 |
| 1 | 8192 | exponential | none | 1/3 | 0.268 ± 0.006 on [256, 1024] | 0.299 ± 0.009 on [1024, 4096] | 4.53 ± 0.06 |
| 1 | 8192 | near-Gaussian | (1, 0.3) | 0.395 | 0.388 ± 0.008 on [256, 1024] | 0.413 ± 0.012 on [1024, 4096] | 39.58 ± 0.55 |
| 1 | 8192 | exponential | (1, 0.3) | 0.395 | 0.406 ± 0.010 on [256, 1024] | 0.406 ± 0.012 on [1024, 4096] | 37.43 ± 0.53 |
| 1 | 8192 | near-Gaussian | (1, 0.1) | 0.463 | 0.458 ± 0.006 on [256, 1024] | 0.454 ± 0.008 on [1024, 4096] | 54.42 ± 0.49 |
| 2 | 512 | near-Gaussian | none | about 0.24 | 0.194 ± 0.002 on [22, 90] | 0.205 ± 0.006 on [90, 362] | 3.33 ± 0.03 |
| 2 | 512 | exponential | none | about 0.24 | 0.029 ± 0.001 on [22, 90] | 0.046 ± 0.001 on [90, 362] | 1.196 ± 0.002 |
| 2 | 512 | near-Gaussian | (1, 0.5) | 0.333 | 0.340 ± 0.005 on [22, 90] | 0.341 ± 0.009 on [90, 362] | 10.75 ± 0.16 |
| 2 | 512 | exponential | (1, 0.5) | 0.333 | 0.349 ± 0.006 on [22, 90] | 0.331 ± 0.011 on [90, 362] | 10.01 ± 0.14 |
| 2 | 512 | none | (1, 0.5) | 0.333 | 0.369 ± 0.008 on [22, 90] | 0.357 ± 0.015 on [90, 362] | 9.99 ± 0.18 |
| 2 | 512 | near-Gaussian | (2, 0.5) | 0.333 | 0.355 ± 0.008 on [22, 90] | 0.349 ± 0.011 on [90, 362] | 20.14 ± 0.31 |
| 2 | 512 | near-Gaussian | (1, 0.3) | 0.395 | 0.372 ± 0.007 on [22, 90] | 0.381 ± 0.009 on [90, 362] | 12.80 ± 0.13 |
| 2 | 512 | Riesz, decay 0.3 | (1, 0.5) | 0.375 now, 0.395 as $t\to\infty$ | 0.386 ± 0.009 on [22, 90] | 0.370 ± 0.009 on [90, 362] | 15.31 ± 0.23 |
| 2 | 1024 | near-Gaussian | (1, 0.5) | 0.333 | 0.335 ± 0.010 on [45, 181] | 0.330 ± 0.023 on [181, 724] | 13.46 ± 0.37 |
| 2 | 1024 | Riesz, decay 0.3 | (1, 0.5) | 0.375 now, 0.395 as $t\to\infty$ | 0.387 ± 0.008 on [22, 90] | 0.359 ± 0.016 on [90, 362] | 15.26 ± 0.20 |

- **One ruler, very different backgrounds.** In $2+1$D the two short-range backgrounds alone reach $a=3.33$ and $1.20$ at $t=362$, with apparent slopes far apart and still far from asymptotic. With the same ruler they reach $10.75\pm0.16$ and $10.01\pm0.14$, and both slopes are close to $\frac13$. The amplitudes need not agree exactly, because the lattice backgrounds have different effective kinetic terms.
- **Amplitude law.** Doubling $\epsilon$ multiplies $a$ by $1.87\pm0.04$. Theorem 1 predicts $2^{8/9}=1.85$.
- **The decoy.** Over a Riesz background of decay $0.3$ the same ruler does not pull the slope down to $\frac13$. The late slope is $0.370\pm0.009$. It is also below the asymptotic value $0.395$, because the two tails are still comparable at these times. The curve $A(t)$ of Theorem 2 for the sum of the two tails has slope $0.375$ on this window (`theorem2_curve.py`).
- **Limits of the check.** The transverse scale $(ta)^{1/2}$ only reaches about $60$ to $100$ in $2+1$D. The runs cannot test the asymptotic claims, and the largest box has only 7 or 8 samples.

---

## 10. Literature, novelty, dropped routes

**Known before, in the literature.** Physicists predicted the exponents $\frac{2-\gamma}{4+\gamma}$ and the threshold $\gamma=\frac12$ in $1+1$D by renormalisation arguments (Medina, Hwa, Kardar and Zhang 1989; [Janssen, Täuber and Frey 1999](https://arxiv.org/abs/cond-mat/9808325)). [Lacoin 2011](https://arxiv.org/abs/0912.3732), Theorem 1.6, proves the lower bound $t^{3/(4+\gamma)}$ on transverse displacement for a Brownian polymer at positive temperature. The Cameron–Martin step here is in the same spirit. Comparing long-range and short-range fixed points through a conserved coupling goes back to Sak's work on spin models (from memory).

**Known before, in this archive.** The scaling picture is old. Track 21 added a small Riesz noise to a hypothetical fixed point and read off the crossover to $\kappa(\gamma)$. Track 48 computed the rate in (2.1), and Track 64 the critical decay $\gamma_c$. Track 168 has the lower bound and the conditional upper bound described in §5.

**New here, as far as I can tell.** A proof of the upper bound in Theorem 1, for every short-range background and with no fixed point assumed, and with it exact exponents and two-sided constants; Theorem 2; the use of a vanishing long-range tail to select $\kappa_+^*$, with the equivalence in Corollary 3; Theorem 4 and the delocalisation form of the lower half. A short literature search and a search of the earlier tracks found none of these. The search was not exhaustive.

**Not carried out.** Isotropic 3D FPP. A density with covariance $|z|^{-\Gamma}$ on $\mathbb R^3$ integrates along a path to a transverse covariance $|x|^{-(\Gamma-1)}$. So one expects $\kappa=\frac{3-\Gamma}{3+\Gamma}$ for $1<\Gamma\le\frac32$. Slab independence and shear are then only asymptotic, and I have not redone the lemmas in that setting. Track 312 (Theorem 6) proves a complementary result for the isotropic metric itself. With decays $\Gamma<1$ it realises every profile of exponents in a compact part of $(\frac12,1)$, a range where the geometry of the geodesic plays no role.

**Routes tried and dropped.**

- *Topological fixed points for spliced laws.* The index and homotopy ideas are already in Tracks 52 and 133. They could give an exact self-similar law, not uniqueness of the exponent, and they need a uniform lower power for spliced laws.
- *A renormalisation fixed point at the level of functionals of white noise.* Impossible for short-range laws. By Tsirelson's theory (from memory), a noise that is a measurable factor of white noise with the same time slabs is classical, while short-range limits are black (Track 299).
- *Exact concavity in the noise amplitude* (convexity theorems for Gaussian measure). True, but it acts on the time constant, of order $t$, which swamps $a(t)$.
- *Three-scale form of (OU).* To get $\kappa_-=\kappa_+$ it is enough to prove $a(n)\,a(nM^2)\le C\,a(nM)^2$ for all $n,M$. This says that $\log a(e^v)$ is approximately midpoint concave, so it is within a constant of a concave function (Hyers–Ulam stability, from memory). It is a cleaner target than (OU), but I have no proof.

---

## 11. Reproducibility

Scripts and output are in `round24/track311/`. The simulations ran one at a time on a single core at low priority, about ten minutes in total. Compile with `g++ -O3 -march=native -ffast-math -o ruler ruler.cpp`.

- `ruler.cpp`, `run_all.sh`, `analyse.py`, `table.py`, `theorem2_curve.py`, `assemble.py`, `results.txt`, `summary.txt`: the simulations of §9.
- `threshold_arith.py`: exact rational checks of every exponent identity and decoy value quoted here.
- `min_variance.py`: the formula and the numbers in §7, item 4.
- `assemble.py` writes §9 directly from `results.txt`; `check_report.py` scans the report for formatting errors.
