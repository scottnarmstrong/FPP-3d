# Track 310 (Round 24, `Opus 5.6-max`): Polylogarithmic comparison bounds and the bulk envelope $(\mathrm B^*_{\rm upper})$ in 3D FPP

## 0. Verdict

**The target is not proved.** I have no proof of $a(mn)\le C(\log n)^p\,a(m)a(n)$, of the reverse inequality, of either one restricted to comparable $m$ and $n$, or of $(\mathrm B^*_{\rm upper})$. Both $\underline\kappa=\overline\kappa$ and $\kappa_-=\kappa_+$ stay open in 3D.

Every method named in the mandate either stops at $\sqrt{n/\log n}$ or reduces to a covariance inequality that I cannot prove. The results are these.

| # | Result | Status |
|---|---|---|
| Thm. 1 | **How much loss is allowed.** Suppose $a(mn)\le e^{\theta(\log mn)}a(m)a(n)$ holds just for $n\le m\le n^{1+\varepsilon}$. Then $\lim\log a(n)/\log n$ exists as soon as $\int^\infty\theta(t)t^{-2}dt<\infty$. With $N=mn$, a loss of $\exp(\log N/(\log\log N)^{1+\delta})$ is harmless and a loss of $\exp(\log N/\log\log N)$ is not. The exact condition for $\kappa_-=\kappa_+$ is given too. | Proved. The core is de Bruijn–Erdős |
| Thm. 2 | **Localisation is automatic for limits.** Every continuum limit satisfies the unit-cell and corridor bounds that Track 302 had to assume, at the true scale $a_D$ and uniformly over $\mathcal R$. The sub-scale entropy blow-up cannot occur there. | Proved from base-package facts, which already contain part of it |
| Thm. 3 | **No relaxed comparison holds graph by graph.** On certain equal-length series-parallel graphs with zero offsets and log-concave weights, a map $\varphi$ with $c\le\varphi'\le1$ *multiplies* the standard deviation by at least a constant times $N^{c_1}$, where $N$ is the number of edges and $c_1>0$. | Proved, for large branching number |
| Thm. 4 | **Gaussian lattice sheets.** Finite range bounds the noise covariance by polylog times white noise. The envelope then follows from a bound on how far the variance can *drop* while the noise is whitened. | Proved reduction. The bound itself is open |
| Prop. 5 | **Exact identity** for the white-in-time Gaussian model: $\log\frac{a(mM)^2}{a(m)^2a(M)^2}$ is an integral of two variance shares. No Gaussian approximation of blocks is needed. | Proved. The estimate needed on the shares is equivalent to $\kappa_-=\kappa_+$ |
| Thm. 6 | **I.i.d. weights.** Light-tailed laws can be compared with loss $n^{o(1)}$ if $\mathrm{Cov}(T,\sum_{e\in\gamma^*}\varphi(X_e))\ge-\Lambda\mathrm{Var}(T)$ for all nondecreasing 1-Lipschitz $\varphi$, with $\Lambda=o(\log n/\log\log n)$. | Proved reduction. The covariance bound is open |
| Prop. 8 | $L^1$–$L^2$, log-Sobolev and $T_2$ inequalities cannot beat $\mathrm{Var}(T)\lesssim n/\log n$ without geometric input: a tribes-type graph attains it. | Proved. Folklore example |
| Thm. 9 | **$(\mathrm B^*_{\rm upper})$ asks for far more than the exponent.** For $d_\perp=1$ it would give $\sigma(T_M)\ge M^{1/3}(\log M)^{-C}$ for Laplace weights on the planar lattice. For $d_\perp=2$ it would force the Laplace lattice to grow at least like $M^{\kappa_+-o(1)}$, with $\kappa_+$ taken from the isotropic model. | Proved, using cited results on the directed landscape |

**What this changes for Front 1.**

1. *Polylog is more than is needed.* For the pointwise exponent, comparable block lengths and the much larger loss in Theorem 1 are enough.
2. *$(\mathrm B^*_{\rm upper})$ should be dropped as a target.* It compares two different models, so it contains a universality statement. There is also a gap in the way Track 302 deduces the exponent from it (Section 8.3). The right comparison is between two limits of the *same* model.
3. *Unit-cell suprema are not the obstacle.* For continuum limits they are controlled. The obstacle is purely the variance comparison.
4. *Any proof must use spatial homogeneity.* Track 286 had shown this for comparisons with loss below order $\sqrt{\log N}$. By Theorem 3 it holds for every loss $N^{o(1)}$.
5. *What is missing is a one-sided bound on an integrated covariance*, stated exactly in Section 10. In every homogeneous test I ran, the relevant covariances were positive or within one standard error of zero. By Section 11.2 such small-size evidence is weak.

Credits and overlaps with earlier tracks are in Section 12. Facts marked "base package" are quoted from the verified package and were not re-audited.

---

## 1. Setting and notation

$\sigma(Z)$ is the standard deviation of $Z$, $\log$ is natural, and $x^-=\max(-x,0)$.

**Base model.** This is the smooth isotropic Gaussian model on $\mathbb R^3$ of the base package, normalised to time constant one, with $a(n)=\sigma(T(0,ne_1))$. $\mathcal R$ is the compact set of its directed scaling limits $D=(D_{s,t}(x,y))$, $s<t$, $x,y\in\mathbb R^2$. For $D\in\mathcal R$ put $a_D(t)=\sigma(D_{0,t}(0,0))$, so $a_D(1)=1$. Along the sequence defining $D$, $a(tn)/a(n)\to a_D(t)$. From the base package (`Scaling.md`, `Indices.md`):

$$c(t/s)^{50/1099+\varepsilon}\le\frac{a_D(t)}{a_D(s)}\le c^{-1}(t/s)^{1/3-\varepsilon}\quad(0<s\le t),\qquad\text{and some }D_+\in\mathcal R\text{ has }a_{D_+}(t)\ge t^{\kappa_+}\ \ (t\ge1). \tag{1.1}$$

**Indices.** $\underline\kappa$ and $\overline\kappa$ are the lower and upper limits of $\log a(n)/\log n$. The uniform indices $\kappa_-\le\underline\kappa\le\overline\kappa\le\kappa_+$ measure the slowest and fastest sustained growth of $a(N)/a(n)$.

**Targets.** $(\mathrm{OU}_{\log})$ is $a(mn)\le C(\log n)^pa(m)a(n)$ for all $m,n\ge2$. $(\mathrm{OU}'_{\log})$ is $a(mn)\ge c(\log n)^{-p}a(m)a(n)$. By Track 304 Theorem 1, either one gives the pointwise exponent, and both together give $\kappa_-=\kappa_+$.

**Composition.** For a sheet $E(x,y)$ and independent copies $E^{(1)},E^{(2)},\dots$ put
$$\mathcal T_ME=\min_{0=y_0,y_1,\dots,y_M=0}\ \sum_{i=1}^ME^{(i)}(y_{i-1},y_i).$$

**Lattice.** $T_M(X)$ is the same minimum over $y_i\in\mathbb Z^{d_\perp}$ with steps in a fixed finite set and i.i.d. weights $X$. $T_M(L)$ is the case of standard Laplace weights.

---

## 2. How much loss a multiplicative inequality may have

**Theorem 1.** Let $\phi:[0,\infty)\to\mathbb R$ satisfy $|\phi(u)-\phi(v)|\le C_0(1+|u-v|)$, and let $\theta\ge0$ be nondecreasing.

- **(a)** Suppose $\int_1^\infty\theta(t)t^{-2}dt<\infty$ and, for some $\varepsilon>0$ and $u_0>0$,
$$\phi(u+v)\le\phi(u)+\phi(v)+\theta(u+v)\qquad\text{whenever }u_0\le u\le v\le(1+\varepsilon)u. \tag{2.1}$$
Then $\kappa=\lim_{u\to\infty}\phi(u)/u$ exists, and $\phi(u)\ge\kappa u-2u\int_{2u}^\infty\theta(t)t^{-2}dt$ for $u\ge u_0$. The same holds with both inequalities reversed.
- **(b)** The integral condition is sharp, even for two-sided inequalities at all scales and for functions with nearly constant slope. If $\int_1^\infty\theta(t)t^{-2}dt=\infty$, then for every $\kappa$ and $\delta>0$ there is a locally Lipschitz $\phi$ with slopes in $[\kappa-\sqrt2\delta,\kappa+\sqrt2\delta]$ and
$$|\phi(u+v)-\phi(u)-\phi(v)|\le\delta\,\theta(u+v)\quad\text{for all }u,v\ge1,\qquad\liminf\frac{\phi(u)}u=\kappa-\delta<\kappa+\delta=\limsup\frac{\phi(u)}u.$$
- **(c)** Squares alone are not enough: some $\phi$ of bounded slope satisfies $\phi(2u)=2\phi(u)$ exactly, while $\phi(u)/u$ has no limit.
- **(d)** Let $\kappa_\pm$ be the uniform indices of $a=e^{\phi(\log\cdot)}$. Then
$$\kappa_-=\kappa_+\iff\lim_{v\to\infty}\frac1v\limsup_{u\to\infty}|\phi(u+v)-\phi(u)-\phi(v)|=0. \tag{2.2}$$
If only $\limsup_{u\to\infty}[\phi(u+v)-\phi(u)-\phi(v)]\le o(v)$, then $\lim\phi(u)/u$ exists and equals $\kappa_+$. If only the $\liminf$ is at least $-o(v)$ (the supermultiplicative side), the limit exists and equals $\kappa_-$.

*In terms of $a$.* Take $\phi(u)=\log a(e^u)$. In the base model the Lipschitz hypothesis follows from the growth bounds. Then (2.1) reads $a(mn)\le e^{\theta(\log mn)}a(m)a(n)$ for $n\le m\le n^{1+\varepsilon}$.

- A polylog loss $\theta(t)=p\log t+C$ gives $a(n)\ge c\,n^\kappa(\log n)^{-p}$.
- The loss $\exp(\log N/(\log\log N)^{1+\delta})$, $N=mn$, is still allowed.
- The loss $\exp(\delta\log N/\log\log N)$ is not allowed, however small $\delta$ is. In (b), $\kappa=0.25$ and $\delta=0.04$ keep all slopes inside the proved window $(50/1099,1/3)$, so the known growth bounds do not help.
- Condition (2.2) tolerates any loss $e^{o(\log n)}$, provided it depends only on the *smaller* factor $n$ and holds for all large $m$.

*Proof of (a).* Put $\psi(u)=\phi(u)/u$, which is bounded on $[1,\infty)$, and $E(u)=\sum_{j\ge1}\theta(2^ju)/(2^ju)$. Since $\theta$ is nondecreasing,
$$\int_{2^ju}^{2^{j+1}u}\theta(t)t^{-2}dt\ \ge\ \theta(2^ju)\Big(\frac1{2^ju}-\frac1{2^{j+1}u}\Big)=\frac{\theta(2^ju)}{2\cdot2^ju},\qquad\text{so}\quad E(u)\le2\int_{2u}^\infty\theta(t)t^{-2}dt\to0.$$
Taking $u=v$ in (2.1) gives $\psi(2u)\le\psi(u)+\theta(2u)/(2u)$, that is, $\psi(2u)+E(2u)\le\psi(u)+E(u)$ for $u\ge u_0$. Hence $\ell(u)=\lim_k\psi(2^ku)$ exists for every $u>0$, with $\ell(2u)=\ell(u)$ and $\ell\le\psi+E$ on $[u_0,\infty)$.

The hypothesis on $\phi$ gives $|u\ell(u)-v\ell(v)|\le C_0|u-v|$, so $\ell$ is continuous. For $u\le v\le(1+\varepsilon)u$ apply (2.1) to $2^ku,2^kv$ and divide by $2^k$. Since $\theta(t)/t\to0$,
$$\ell(u+v)\le\frac{u\,\ell(u)+v\,\ell(v)}{u+v}. \tag{2.3}$$
By continuity and invariance under doubling, $\ell$ attains its maximum. Let $Z$ be the closed set where it does, and let $w\in Z$. For $u\in[\frac w{2+\varepsilon},\frac w2]$ the pair $(u,w-u)$ is admissible in (2.3). A weighted mean of two values that are at most the maximum equals the maximum, so both $u$ and $w-u$ lie in $Z$. Thus $Z$ contains a neighbourhood of $w/2$, and by doubling a neighbourhood of $w$. So $Z$ is open, closed and nonempty in $(0,\infty)$, and $\ell\equiv\kappa$. The functions $u\mapsto\psi(2^ku)$ are equicontinuous on $[1,2]$ up to an error $O(2^{-k})$, so the convergence is uniform there and $\psi(u)\to\kappa$. Finally $\kappa=\ell(u)\le\psi(u)+E(u)$. The reversed version follows by applying this to $-\phi$. $\square$

*Proof of (b).* Let $\tilde\theta(t)=\min(\theta(t),t)$. Its integral against $t^{-2}$ still diverges. This is clear if $\theta(t)\le t$ for large $t$. Otherwise there are arbitrarily large $t_i$ with $\theta(t_i)>t_i$, and then $\tilde\theta(t)\ge t/2$ on $[t_i,2t_i]$, so each such interval contributes at least $\frac12\log2$. Put $\Theta(u)=\int_1^u\tilde\theta(t)t^{-2}dt$ and
$$\phi(u)=u\,(\kappa+\delta\sin\Theta(u)).$$
Then $\phi'=\kappa+\delta\sin\Theta+\delta\frac{\tilde\theta(u)}u\cos\Theta$ with $\tilde\theta(u)/u\le1$, so $|\phi'-\kappa|\le\sqrt2\delta$. Moreover
$$|\phi(u+v)-\phi(u)-\phi(v)|\le\delta u\int_u^{u+v}\frac{\tilde\theta}{t^2}dt+\delta v\int_v^{u+v}\frac{\tilde\theta}{t^2}dt\le\delta\,\tilde\theta(u+v)\Big[\frac v{u+v}+\frac u{u+v}\Big]=\delta\,\tilde\theta(u+v).$$
Since $\Theta$ is continuous and tends to infinity, $\phi(u)/u$ oscillates between $\kappa\pm\delta$. $\square$

*Proof of (c).* Take $\phi(u)=u(\kappa+\delta\sin(2\pi\log_2u))$. $\square$

*Proof of (d).* Let $A(v)=\limsup_{u\to\infty}[\phi(u+v)-\phi(u)]$ and $B(v)=\liminf_{u\to\infty}[\phi(u+v)-\phi(u)]$. $A$ is subadditive and $B$ is superadditive. Iterating a strict inequality $\phi(u+v)-\phi(u)\le bv$ shows $\kappa_+=\lim A(v)/v$, and likewise $\kappa_-=\lim B(v)/v$. Let $R(v)$ be the $\limsup$ in (2.2). If $R(v)=o(v)$, then $A(v)-B(v)\le2R(v)=o(v)$, so $\kappa_+=\kappa_-$. Conversely, if $\kappa_\pm=\kappa$, then $A(v)$, $B(v)$ and $\phi(v)$ are all $\kappa v+o(v)$, so $R(v)=o(v)$. In the first one-sided case $A(v)\le\phi(v)+o(v)$, hence $\kappa_+\le\liminf\phi(v)/v\le\limsup\phi(v)/v\le\kappa_+$. The second is symmetric. $\square$

**Corollary (what a counterexample must look like).** Suppose $\lim\log a(n)/\log n$ does not exist. Then for every $\varepsilon>0$ and every $\theta$ as in (a) there are arbitrarily large pairs $n\le m\le n^{1+\varepsilon}$ with $a(mn)>e^{\theta(\log mn)}a(m)a(n)$, and also arbitrarily large pairs with $a(mn)<e^{-\theta(\log mn)}a(m)a(n)$.

This is the contrapositive of (a) in its two versions. A model without an exponent violates multiplicativity in both directions, infinitely often, at comparable block lengths, and by more than any power of $\log(mn)$.

**Remark (form of the loss).** The function $\phi(u)=\kappa u+\delta\log u\,\sin(u/\log u)$ satisfies $|\phi(u+v)-\phi(u)-\phi(v)|\le3\delta\log(u+v)$. This is a two-sided inequality with loss polylog in $mn$. Its slope nevertheless oscillates between $\kappa\pm\delta$ on intervals of length of order $\log u$, so $\kappa_\pm=\kappa\pm\delta$. For the uniform indices, the loss must be measured by the smaller factor.

**Remark (same condition on $\mathcal R$).** By compactness, $\sup_{D\in\mathcal R}a_D(M)=\limsup_ma(mM)/a(m)$, and similarly for the infimum. So
$$\kappa_-=\kappa_+\iff\sup_{D,D'\in\mathcal R}\frac{a_D(M)}{a_{D'}(M)}=M^{o(1)}\quad(M\to\infty). \tag{2.4}$$

---

## 3. Unit-cell suprema and confinement are automatic for limits

Track 302 Theorem 5.2 assumes that rescaled blocks can be truncated to a bounded unit-cell supremum and a bounded spatial range. Its Theorem 4.2 shows why this matters: one-point tail bounds alone do not control the supremum over a unit cell. Here I show that the composition law itself supplies the control.

### 3.1 Hypotheses

Let $d=d_\perp\ge1$, and let $D=(D_{s,t}(x,y))$, $s<t$, $x,y\in\mathbb R^d$, be a random field, continuous in all variables. Put
$$a(t)=\sigma(D_{0,t}(0,0)),\qquad w(t)=\sqrt{t\,a(t)},\qquad A_{s,t}(x,y)=D_{s,t}(x,y)-\frac{|x-y|^2}{2(t-s)}.$$

- **(S1) Composition.** Almost surely $D_{s,t}(x,y)=\min_z[D_{s,r}(x,z)+D_{r,t}(z,y)]$ for all $s<r<t$, and any two points $(s,x),(t,y)$ are joined by a geodesic, that is, a continuous path along which $D$ is additive.
- **(S2) Time slabs.** Restrictions of $D$ to disjoint time intervals are independent, and the law is invariant under time shifts.
- **(S3) Exact shear.** For all $\alpha,v\in\mathbb R^d$ the field $A_{s,t}(x+\alpha+sv,\,y+\alpha+tv)$ has the law of $A$, jointly in $s<t$ and $x,y$. In particular each $A_{s,t}$ is stationary in $x$ and in $y$ separately.
- **(S4) One-point tails.** $\mathbb P(|A_{0,t}(0,0)|\ge r\,a(t))\le C_1e^{-c_1r^\gamma}$ for all $t>0$, $r\ge0$.
- **(S5) Growth.** $c_2(t/s)^{\kappa_0}\le a(t)/a(s)\le C_2(t/s)^{1/2}$ for $0<s\le t$, with some $0<\kappa_0\le\frac12$.

The length of a path $\gamma$ is $\ell(\gamma)=\sup\sum_iD(\gamma(t_{i-1}),\gamma(t_i))$ over partitions. Refining a partition increases the sum, by (S1). For a chord from $(s,x)$ to $(t,y)$ let $\mathcal K_\rho(x,y)$ be the set of space-time points at spatial distance at most $\rho$ from the straight chord, and let $D^\rho_{s,t}(x,y)$ be the infimum of $\ell(\gamma)$ over paths in $\mathcal K_\rho(x,y)$.

- **(S6) Separated corridors.** If the corridors of two finite families of chords over a common slab have positive distance, the two families of values $D^\rho$ are independent.

For $D\in\mathcal R$ these hold with $d=2$, $\gamma=1$, $\kappa_0=50/1099$ and constants depending only on the model (base package: `Scaling.md`, `ShearInvariance.md`, `Directed.md`; (S6) is axiom (A3) of the brief, see the caveat in Section 12). For minus the directed landscape, with space rescaled by $\sqrt2$, they hold with $d=1$, $\gamma=3/2$, $\kappa_0=1/3$: see [DOV] for (S1)–(S5) and Lemma 10 for (S6).

### 3.2 Statement

**Theorem 2.** Assume (S1)–(S5). There are $C,c>0$, depending only on $d$ and the constants above, such that for all $t>0$, $r,\rho\ge0$ and $x_0,y_0\in\mathbb R^d$:

- **(a)** $\displaystyle\mathbb P\Big(\sup_{|x-x_0|\le w(t),\,|y-y_0|\le w(t)}|A_{0,t}(x,y)|\ge r\,a(t)\Big)\le Ce^{-cr^\gamma}.$
- **(b)** With probability at least $1-Ce^{-c\rho^{2\gamma}}$, every geodesic from $(0,x)$ to $(t,y)$ with $|x-x_0|\le w(t)$, $|y-y_0|\le w(t)$ stays in the corridor $\mathcal K_{\rho w(t)}(x,y)$.
- **(c)** Assume (S6) too. For $m>0$ let $\hat E_m(x,y)=D_{0,m}(w(m)x,w(m)y)/a(m)=\frac12|x-y|^2+\hat A_m(x,y)$, so that $\sigma(\mathcal T_M\hat E_m)=a(mM)/a(m)$. Put $\rho_M=C(\log M)^{1/(2\gamma)}$, $K_M=C(\log M)^{1/\gamma}$ and
$$\hat E_m^{\rm tr}(x,y)=\tfrac12|x-y|^2+\mathrm{clip}_{K_M}\Big(\frac{D^{\rho_Mw(m)}_{0,m}(w(m)x,w(m)y)}{a(m)}-\tfrac12|x-y|^2\Big),\qquad\mathrm{clip}_K(z)=\max(-K,\min(K,z)).$$
Then $\hat E_m^{\rm tr}$ is exactly stationary and shear-invariant, $|\hat A^{\rm tr}_m|\le K_M$ everywhere, and families of chords whose $\rho_M$-corridors have positive distance carry independent values. For $M\ge M_0$, with $M_0$ depending only on the constants,
$$|\sigma(\mathcal T_M\hat E_m)-\sigma(\mathcal T_M\hat E_m^{\rm tr})|\le\frac1M\qquad\text{for all }m>0. \tag{3.1}$$

So the truncation hypotheses of Track 302 Theorem 5.2, with spatial range read by corridors (Section 8.1), hold automatically for time-one sheets of $\mathcal R$. The example $E^{(D)}$ of its Theorem 4.2 has unit-cell supremum of order $D$ with probability bounded below. For large $D$ it therefore cannot be the time-one sheet of any field satisfying (S1)–(S5) with fixed constants.

### 3.3 Proof of (a)

By (S3) take $x_0=y_0=0$, and write $w=w(t)$.

*Upper bound for $A$.* Let $\tau_j=2^{-j}t/3$, $i_j=\lceil(1+\kappa_0)j/2\rceil$ and $\mathcal G_j=2^{-i_j}w\,\mathbb Z^d$. These grids are nested. For $x\in\mathcal G_J$ with $|x|\le w$ put $x^{(J)}=x$ and let $x^{(j-1)}$ be a nearest point of $\mathcal G_{j-1}$ to $x^{(j)}$, with a fixed tie rule. Then $|x^{(j)}-x^{(j-1)}|\le\sqrt d\,2^{-i_{j-1}}w$ and $|x^{(j)}|\le Cw$. Define $y^{(j)}$ in the same way. By (S1),
$$D_{0,t}(x,y)\le D_{0,\tau_J}(x,x)+\sum_{j=1}^JD_{\tau_j,\tau_{j-1}}(x^{(j)},x^{(j-1)})+D_{\tau_0,t-\tau_0}(x^{(0)},y^{(0)})+\sum_{j=1}^JD_{t-\tau_{j-1},t-\tau_j}(y^{(j-1)},y^{(j)})+D_{t-\tau_J,t}(y,y).$$
The step at level $j$ has duration $\tau_j$, so its kinetic cost is at most $C2^{-(1+\kappa_0)j}w^2\cdot2^j/t=C2^{-\kappa_0j}a(t)$. The middle term has kinetic cost at most $Ca(t)$. The kinetic costs add up to at most $Ca(t)$.

At level $j$ the noise terms are values of $A$ over duration $\tau_j$ (or $t/3$ in the middle), taken from a set of at most $C2^{di_j}$ values, because $x^{(j)}$ determines $x^{(j-1)}$. This count includes the end terms at $(x,x)$ with $x\in\mathcal G_j$. Let $r_j=(r^\gamma+K(j+1))^{1/\gamma}$. By (S4), the probability that some value at some level exceeds $r_j\,a(\tau_j)$ is at most $\sum_jC2^{di_j}e^{-c_1r^\gamma-c_1K(j+1)}\le Ce^{-c_1r^\gamma}$ if $K=K(d,c_1)$ is large. Otherwise, by (S5), the noise terms add up to at most
$$\sum_jCr_j2^{-\kappa_0j}a(t)\le C(1+r)a(t),$$
for all $J$ and all $x,y\in\mathcal G_J$ in the ball at once. By continuity and density this bounds $D_{0,t}$, hence $A_{0,t}\le D_{0,t}$, on the whole pair of balls. No control of $D$ at duration zero was used.

*Lower bound for $A$.* By (S1), $D_{0,t}(x,y)\ge D_{-t,2t}(0,0)-D_{-t,0}(0,x)-D_{t,2t}(y,0)$. The first term is at least $-Cr\,a(t)$ off an event of probability $C_1e^{-c_1r^\gamma}$. The other two are controlled by the upper bound just proved. The kinetic part of $D_{0,t}(x,y)$ is at most $2a(t)$. Renaming constants gives (a). $\square$

### 3.4 Proof of (b)

A shear changes $D$ by a term that depends only on endpoints and is additive along chains. So it maps geodesics to geodesics and chords to chords, and by (S3) we may take $x_0=y_0=0$.

*Midpoint.* Let a geodesic from $(0,x)$ to $(t,y)$ pass through $z$ at time $t/2$, and let $q=(x+y)/2$. Comparing it with the route through $q$ and using $|x-z|^2+|z-y|^2=\frac12|x-y|^2+2|z-q|^2$,
$$\frac{2|z-q|^2}t\le A_{0,t/2}(x,q)+A_{t/2,t}(q,y)-A_{0,t/2}(x,z)-A_{t/2,t}(z,y).$$
Cover $\mathbb R^d$ by balls of radius $w(t)$ centred at points $z_k$ of a grid of that spacing. Let $R_k$ be the sum of the suprema of $|A_{0,t/2}|$ and $|A_{t/2,t}|$ when the middle point runs over the $k$-th ball and the end point over $|x|\le w(t)$, resp. $|y|\le w(t)$. Let $R_0$ be the analogous quantity for $|q|\le w(t)$. By (a), (S3) and (S5), $\mathbb P(R_k\ge r\,a(t))\le Ce^{-cr^\gamma}$. If $|z-q|\ge\rho w(t)$ with $\rho\ge6$ and $z$ is in ball $k$, then $|z_k|\ge(\rho-2)w(t)\ge4w(t)$ and $|z-q|\ge\frac12|z_k|$, so $R_0+R_k\ge\frac12(|z_k|/w(t))^2a(t)$. Summing over $k$,
$$\mathbb P(\text{some such midpoint is at distance}\ge\rho w(t)\text{ from }q)\le\sum_{|z_k|\ge(\rho-2)w(t)}Ce^{-c(|z_k|/w(t))^{2\gamma}}\le Ce^{-c\rho^{2\gamma}}. \tag{3.2}$$

*All times.* For $i\ge0$ let $t_i=2^{-i}t$ and $\beta_i=\frac1{13}\rho\,2^{-i/8}w(t)$. Suppose that at every level $i$ and on every dyadic interval of length $t_i$ the geodesic's midpoint is within $\beta_i$ of the midpoint of the chord joining its values at the two ends. Successive piecewise-linear interpolations then differ by at most $\beta_i$, and $\sum_i2^{-i/8}<12.1$, so the geodesic stays within $\rho w(t)$ of its chord.

It remains to bound the failure probability at level $i$, given that earlier levels succeeded. The values of the geodesic at the ends of the $2^i$ intervals then lie in the ball of radius $(\rho+1)w(t)$. By (S5), $w(t)/w(t_i)\le C2^{3i/4}$, so $(C\rho2^{3i/4})^{2d}$ pairs of balls of radius $w(t_i)$ cover all possible pairs of end points. Also $\beta_i\ge c\rho2^{3i/8}w(t_i)$. Apply (3.2) to each pair of balls, with arbitrary centres by (S3):
$$\sum_{i\ge0}2^i(C\rho2^{3i/4})^{2d}\,C\exp(-c\rho^{2\gamma}2^{3\gamma i/4})\le C'e^{-c'\rho^{2\gamma}}. \qquad\square$$

### 3.5 Proof of (c)

A shear maps corridors to corridors, so exact stationarity and shear invariance of $\hat E_m^{\rm tr}$ follow from (S3). The bound $|\hat A_m^{\rm tr}|\le K_M$ is built in, and the independence is (S6). On compact families of paths $\ell$ is an increasing limit of continuous functionals, so $D^\rho$ is measurable.

Work in units $w(m),a(m)$. Let $G$ be the event that in each of the $M$ slabs and for all $x,y\in[-M^2,M^2]^d$, every geodesic from $x$ to $y$ stays in its $\rho_M$-corridor and $|\hat A_m(x,y)|\le K_M$. There are at most $M(CM^2)^{2d}$ pairs of unit cells to check. By (a) and (b), $\mathbb P(G^c)\le M^{-12}$ if the constant in $\rho_M,K_M$ is large. On $G$ the two sheets agree on the box.

- *Original sheet.* If the optimal chain leaves the box, the geodesic from $(0,0)$ to $(mM,0)$ deviates by $M^2w(m)\ge cM^{5/4}w(mM)$. By (b) this has probability at most $Ce^{-cM^{5\gamma/2}}$.
- *Truncated sheet.* Its minimum is at most $MK_M$. A chain reaching distance $M^2$ and returning to $0$ satisfies $\sum|\Delta_i|^2\ge(2M^2)^2/M$, so it costs at least $2M^3-MK_M>MK_M$ for large $M$. The optimal chain never leaves the box.

So the two minima differ with probability at most $2M^{-12}$. The original one has $L^4$ norm at most $Ca(mM)/a(m)\le CM^{1/2}$, and the truncated one is bounded by $MK_M$. Therefore
$$|\sigma(\mathcal T_M\hat E_m)-\sigma(\mathcal T_M\hat E_m^{\rm tr})|\le\|\mathcal T_M\hat E_m-\mathcal T_M\hat E_m^{\rm tr}\|_4\,(2M^{-12})^{1/4}\le CK_MM^{-2}\le\frac1M.\qquad\square$$

**Limits of the theorem.** It concerns continuum limits. For $\mathbb Z^3$ at finite block length $m$, exact shear invariance fails and the curvature of the limit shape is not known, so the block-localisation hypothesis of Track 302 remains an assumption there. The theorem also says nothing about comparing variances.

---

## 4. A relaxed comparison cannot hold graph by graph

For a finite graph $\mathcal G$ with two terminals and a law $\nu$, let $T_{\mathcal G}(X)=\min_\gamma\sum_{e\in\gamma}X_e$ over terminal-to-terminal paths, with i.i.d. weights $X_e\sim\nu$. For $x_0>0$ let $\varphi$ be the odd function with
$$\varphi'(x)=\max(e^{-|x|},e^{-x_0}),\qquad\text{so that}\quad e^{-x_0}\le\varphi'\le1. \tag{4.1}$$
If $X$ is standard Laplace, then $\varphi(X)$ has density $\frac12$ on $[-y_0,y_0]$, $y_0=1-e^{-x_0}$, and exponential tails outside. It is symmetric and log-concave, and it converges in $L^2$ to $\mathrm{Unif}[-1,1]$ as $x_0\to\infty$. The map $\varphi$ only contracts, and by a bounded factor.

**Theorem 3.** There are absolute constants $x_0,b_0$ such that for every integer $b\ge b_0$ there are series-parallel graphs $\mathcal G_j$ with $N_j\to\infty$ edges, in which all terminal-to-terminal paths have the same number of edges, and
$$\sigma\big(T_{\mathcal G_j}(\varphi(X))\big)\ \ge\ c_b\,N_j^{\,c_1}\ \sigma\big(T_{\mathcal G_j}(X)\big),\qquad c_1=\frac{\log(10/7)}{2\log(2b)}>0, \tag{4.2}$$
where the weights $X_e$ are i.i.d. standard Laplace.

So an inequality $\sigma(T_{\mathcal G}(\varphi(X)))\le\Lambda_N\,\sigma(T_{\mathcal G}(X))$ that is uniform over equal-length graphs with $N$ edges needs $\Lambda_N\ge cN^{c_1}$. This is so even for zero offsets, log-concave laws and maps of bounded distortion. Any proof of a relaxed comparison on $\mathbb Z^d$ must use spatial homogeneity in an essential way. Track 286 Theorem 4 had shown failure by a factor of order $\log N$ in the variance, with a map that is flat on an interval. The mechanism is the same: $\varphi$ changes which of two parallel branches is optimal. New here are the power of $N$ and a map with $\varphi'$ bounded below.

*The graph.* Let $H_0$ be an edge, and let $H_j$ be two parallel copies of a series of $b$ copies of $H_{j-1}$. All paths in $H_j$ have $\ell=b^j$ edges, and $H_j$ has $(2b)^j$ edges. Let $Q_j$ be a chain of $\ell$ stages, of which $\lfloor w\ell\rfloor$ are double edges and the rest single edges, with $w=1.8/\sqrt{\pi b}<1$. Join $H_j$ and $Q_j$ in parallel. Then $N_j=(2b)^j+\ell+\lfloor w\ell\rfloor\le3(2b)^j$.

*Step 1: uniform normal approximation.* Let $\delta_b$ be the supremum, over all log-concave laws with mean $0$ and variance $1$, of the $W_2$ distance between $(X_1+\dots+X_b)/\sqrt b$ and a standard normal $Z$. Then $\delta_b\to0$. Otherwise there would be $b_k\to\infty$ and laws $\mu_k$ at distance at least $\eta>0$. By Berry–Esseen, with uniformly bounded third moments, the normalised sums converge weakly to $Z$. Their fourth moments are bounded, so they converge in $W_2$, a contradiction.

*Step 2: the diamond branch.* Sums of independent log-concave variables are log-concave. So is the minimum of two independent copies, because its density is $2f(1-F)$, a product of log-concave functions. Hence $T_{H_j}$ is log-concave for both weight laws. Let $\mu_j,s_j$ be its mean and standard deviation. With $S=b\mu_{j-1}+\sqrt b\,s_{j-1}\hat S$ and an independent copy, $T_{H_j}=\min(S,S')$. For normal $Z,Z'$ one has $\mathbb E\min(Z,Z')=-\pi^{-1/2}$ and $\mathrm{Var}(\min(Z,Z'))=1-\frac1\pi<0.682$. Replacing $\hat S,\hat S'$ by normals changes the minimum by at most $\sqrt2\delta_b$ in $L^2$. So for $b\ge b_0$
$$s_j^2\le0.7\,b\,s_{j-1}^2,\qquad\big|\mu_j-b\mu_{j-1}+\pi^{-1/2}\sqrt b\,s_{j-1}\big|\le\sqrt2\,\delta_b\sqrt b\,s_{j-1}. \tag{4.3}$$
Dividing the second relation by $b^j$ and summing, the first term dominates the others by a factor of order $\sqrt b$. With $s_0=\sigma(\nu)$ and uniformly in $j\ge1$,
$$-\frac{\mu_j}{b^j}=\frac{\sigma(\nu)}{\sqrt{\pi b}}\big(1+O(\delta_b+b^{-1/2})\big),\qquad s_j^2\le\sigma(\nu)^2\,\ell^{\,1-\log(10/7)/\log b}. \tag{4.4}$$

*Step 3: the chain branch.* For symmetric $\nu$ put $m(\nu)=\frac12\mathbb E|X-X'|$, so that $\mathbb E\min(X,X')=-m(\nu)$. Then
$$\mathbb E\,T_{Q_j}=-\lfloor w\ell\rfloor\,m(\nu),\qquad\mathrm{Var}(T_{Q_j})\ge(1-w)\,\ell\,\sigma(\nu)^2. \tag{4.5}$$

*Step 4: the two laws select different branches.* After multiplying the means per unit length by $-\sqrt{\pi b}$, the two branches are compared through $\sigma(\nu)$ and $1.8\,m(\nu)$.

| law | $\sigma(\nu)$ (diamond) | $1.8\,m(\nu)$ (chain) | lower mean |
|---|---|---|---|
| Laplace | $\sqrt2=1.4142$ | $1.8\cdot\frac34=1.35$ | diamond |
| $\mathrm{Unif}[-1,1]$, limit of $\varphi(X)$ as $x_0\to\infty$ | $1/\sqrt3=0.5774$ | $1.8\cdot\frac13=0.6$ | chain |

Fix $x_0$ so large that the strict inequality in the second row holds for $\varphi(X)$ with a margin of $0.01$, then $b_0$ so large that the errors in (4.4) are smaller than the margins. For $j$ large the means of the two branches differ by at least $c_b\ell$, with opposite signs for the two laws.

*Step 5: conclusion.* Both branch values are log-concave with standard deviation at most $C\sqrt\ell$, so each deviates from its mean by $\frac12c_b\ell$ with probability at most $Ce^{-c\sqrt\ell}$. Hence $T_{\mathcal G_j}$ equals the branch of lower mean up to an error $C\ell e^{-c\sqrt\ell}$ in $L^2$. By (4.4) and (4.5),
$$\sigma(T_{\mathcal G_j}(X))\le C\,\ell^{\frac12-\frac{\log(10/7)}{2\log b}},\qquad\sigma(T_{\mathcal G_j}(\varphi(X)))\ge c\,\ell^{\frac12}.$$
The ratio is at least $c\,(10/7)^{j/2}$, and $j\ge\log(N_j/3)/\log(2b)$. $\square$

Numerically the same graph shows the effect at $b=4,8,16$ (Section 11.1). The theorem itself needs $b\ge b_0$.

---

## 5. Gaussian sheets: finite range, whitening, and the missing bound

### 5.1 Lattice sheets

Let $\mathcal S\subset\mathbb Z^d$ be a finite step set and $h:\mathcal S\to\mathbb R$ any offset. For $i=1,\dots,M$ let $X_i=(X_i(x,s))_{x\in\mathbb Z^d,s\in\mathcal S}$ be independent copies of a centred Gaussian field with $\mathbb E X_i(x,s)^2\le K^2$ and
$$\mathrm{Cov}(X_i(x,s),X_i(x',s'))=0\quad\text{if }|x-x'|_\infty>R. \tag{5.1}$$
Put $T_M(X)=\min\sum_{i\le M}[h(y_i-y_{i-1})+X_i(y_{i-1},y_i-y_{i-1})]$ over chains from $0$ to $0$ with steps in $\mathcal S$. Let $\xi$ be white noise, that is, i.i.d. $N(0,1)$ variables indexed by $(i,x,s)$, independent of $X$.

**Theorem 4.**

- **(a) Finite range gives domination by white noise.** The covariance operator of $X_i$ is at most $A\cdot I$ with $A=K^2(2R+1)^d|\mathcal S|$. So there is an independent Gaussian field $X'$ with $X+X'\overset{d}=\sqrt A\,\xi$.
- **(b) Whitening path.** For $0\le w\le1$ let $X^{(w)}=\sqrt{1-w}\,X+\sqrt{wA}\,\xi$ and $V(w)=\mathrm{Var}(T_M(X^{(w)}))$. For $0<w<1$,
$$\beta(w):=\frac{d\log V}{d\log w}=\alpha_\xi(w)-\frac w{1-w}\,\alpha_X(w), \tag{5.2}$$
where $\alpha_\xi$ and $\alpha_X$ are the covariances of $T_M$ with the contributions of $\sqrt{wA}\,\xi$ and $\sqrt{1-w}\,X$ along the optimal chain, divided by $V$. If $h=0$, then $\beta=(\alpha_\xi-w)/(1-w)$.
- **(c) An integrated bound is enough.** With $\lambda_M=\int_{M^{-3}}^1\beta(w)^-\,\frac{dw}w$,
$$\sigma(T_M(X))\le e^{\lambda_M/2}\,\sigma\big(T_M(\sqrt A\,\xi)\big)+C\sqrt{A\log M}\,M^{-1/2}. \tag{5.3}$$
- **(d) Nondegenerate noise.** If the covariance operator is also at least $I/A'$, then $X$ is the point $w_0=1/(AA')$ on the whitening path of another Gaussian field $X_0$ whose covariance operator lies between $0$ and $A\cdot I$, and
$$\sigma(T_M(X))\le(AA')^{\Lambda_0/2}\,\sigma(T_M(\sqrt A\,\xi)),\qquad\Lambda_0=\sup_{w_0<w<1}\beta_0(w)^-,$$
where $\beta_0$ is (5.2) for $X_0$.

Here $C$ depends only on $d$, provided the steps have length at most $M$. If $K$, $R$ and $|\mathcal S|$ are polylogarithmic in $M$, then so is $A$. The envelope holds with loss $M^{o(1)}$ as soon as $\lambda_M=o(\log M)$. Under (d), with $A'$ polylogarithmic too, it is enough that $\Lambda_0=o(\log M/\log\log M)$.

*Proof.* (a) This is Schur's test: the absolute row sums of the covariance are at most $A$. Then $A\cdot I-\mathrm{Cov}(X)\ge0$ is the covariance of $X'$.

(b) Only finitely many variables matter. For $0<w<1$ their joint law is nondegenerate and distinct chains use distinct sets of variables, so the optimal chain is unique almost surely. In the coupling by fixed $(X,\xi)$, $T_M(X^{(w)})$ is locally Lipschitz in $w$ with integrable constant, and its derivative is
$$\partial_wT=\frac{S_\xi}{2w}-\frac{S_X}{2(1-w)},$$
where $S_\xi,S_X$ are the two contributions along the optimal chain. Hence $V'=2\,\mathrm{Cov}(T,\partial_wT)=\frac{\mathrm{Cov}(T,S_\xi)}w-\frac{\mathrm{Cov}(T,S_X)}{1-w}$, which is (5.2). For $h=0$, $S_X+S_\xi=T$ and $\alpha_X=1-\alpha_\xi$.

(c) Put $w_0=M^{-3}$. Integrating (5.2) from $w_0$ to $1$ gives $V(w_0)\le e^{\lambda_M}V(1)$. Also $|T_M(X^{(w_0)})-T_M(X)|\le\sum_i\max|X_i^{(w_0)}-X_i|$, the maximum being over the $M^{O(1)}$ relevant variables, and $|\sqrt{1-w_0}-1|\le w_0$. Since $K^2\le A$, the $L^2$ norm of the right side is at most $CM\sqrt{\log M}\,(w_0K+\sqrt{w_0A})\le C\sqrt{A\log M}\,M^{-1/2}$.

(d) Put $w_0=1/(AA')$. Then $\Sigma_0=(\mathrm{Cov}(X)-w_0A\cdot I)/(1-w_0)$ is nonnegative and at most $A\cdot I$. So $X\overset d=\sqrt{1-w_0}\,X_0+\sqrt{w_0A}\,\xi$, where $X_0$ has covariance $\Sigma_0$. Integrating (5.2) for $X_0$ from $w_0$ to $1$ loses at most the factor $w_0^{-\Lambda_0}$ in the variance. $\square$

**What is known about the sign of $\beta$.** In general $\beta$ can be negative, so $\lambda_M=0$ must not be assumed. Adding independent Gaussian noise can lower the variance of a min-plus composition (Track 191 Proposition 5.2, Track 303 Theorem 3). This happens even inside block laws of white-in-time FPP (Track 285 Theorem 1 and Corollary 1.1), and by an unbounded factor for sheets with deep narrow spikes (Track 285 Theorem 2). What (5.3) needs is that the *accumulated* drop over the $3\log M$ units of $\log w$ is $e^{o(\log M)}$. The trivial bound on $\beta^-$ is a power of $M$. In every homogeneous lattice run I made with range-limited noise, $\beta$ was positive and nearly independent of the length (Section 11.3).

### 5.2 White-in-time model: an exact identity without Gaussian approximation of blocks

Rescaled blocks are not Gaussian, so Theorem 4 does not apply to them directly. For the white-in-time model there is a way around this. Let $\mathcal C$ be a smooth covariance of finite range on $\mathbb R^d$ and let
$$D^{(\mathcal C)}_{0,t}(x,y)=\inf_{\gamma(0)=x,\ \gamma(t)=y}\int_0^t\Big(\tfrac12|\dot\gamma|^2ds+W(ds,\gamma(s))\Big),$$
with $W$ Gaussian, white in time and with spatial covariance $\mathcal C$. Put $a(t)=\sigma(D^{(\mathcal C)}_{0,t}(0,0))$.

**Proposition 5.** Let $\mathcal C_m(z)=\frac m{a(m)^2}\,\mathcal C\big(\sqrt{m\,a(m)}\,z\big)$.

1. $\dfrac{a(mM)}{a(m)}=\sigma\big(D^{(\mathcal C_m)}_{0,M}(0,0)\big)$, while $a(M)=\sigma\big(D^{(\mathcal C)}_{0,M}(0,0)\big)$.
2. For $0<\theta<1$ use the noise $\sqrt\theta\,W_{\mathcal C}+\sqrt{1-\theta}\,W_{\mathcal C_m}$ with independent parts. Let $\alpha_{\mathcal C}(\theta)$ and $\alpha_m(\theta)$ be the covariances of the minimal cost over $[0,M]$ with the two noise contributions along the minimiser, divided by its variance. Then
$$\log\frac{a(mM)^2}{a(m)^2\,a(M)^2}=\int_0^1\Big[\frac{\alpha_m(\theta)}{1-\theta}-\frac{\alpha_{\mathcal C}(\theta)}\theta\Big]d\theta=:J(m,M). \tag{5.4}$$
3. For this model $\kappa_-=\kappa_+$ if and only if $\limsup_{m\to\infty}|J(m,M)|=o(\log M)$ as $M\to\infty$. If only $\limsup_{m\to\infty}J(m,M)\le o(\log M)$, the pointwise exponent exists and equals $\kappa_+$. If only $\liminf_{m\to\infty}J(m,M)\ge-o(\log M)$, it exists and equals $\kappa_-$.

*Proof.* 1. Substitute $s=ms'$ and $\gamma=\sqrt{m\,a(m)}\,\gamma'$ and divide by $a(m)$. The kinetic term keeps its form, and the noise covariance becomes $\mathcal C_m$. This is Track 285 (1.1). 2. As in Theorem 4(b), the derivative of the log variance in $\theta$ is $\alpha_{\mathcal C}/\theta-\alpha_m/(1-\theta)$. This is Track 304 (3.6). The variance is $a(mM)^2/a(m)^2$ at $\theta=0$ and $a(M)^2$ at $\theta=1$, and it is continuous on $[0,1]$. Integrate. 3. This is Theorem 1(d) with $u=\log m$ and $v=\log M$. The regularity needed there comes from the growth bounds for this model quoted in the brief, $\frac15\le\kappa_-\le\kappa_+<\frac13$. $\square$

So the problem is *exactly* a comparison of two Gaussian white-in-time models, with no approximation. Covariance domination in the sense of Theorem 4(a) does not help here. For $d=2$ the Fourier transforms satisfy
$$\hat{\mathcal C}_m(k)=a(m)^{-3}\,\hat{\mathcal C}\big(k/\sqrt{m\,a(m)}\big).$$
So $\mathcal C\le A\,\mathcal C_m$ needs $A\ge a(m)^3$, a power of $m$, because of $k=0$, and $\mathcal C_m\le A\,\mathcal C$ fails at high frequency. Large-scale and small-scale noise are traded against each other. A proof has to show that the trade balances up to $e^{o(\log M)}$.

---

## 6. I.i.d. weights: one covariance inequality gives the relaxed comparison

Let $\Gamma$ be a finite set of paths with $n$ edges each, and let $X_e$ be i.i.d. with a density and finite variance. Let $\gamma^*$ be the almost surely unique optimal path and $T=\sum_{e\in\gamma^*}X_e$. For a function $g$ put
$$G_g=\sum_{e\in\gamma^*}g(X_e),\qquad N_{>c}=\#\{e\in\gamma^*:X_e>c\}.$$
Say that $(\mathrm{COV}_\Lambda)$ holds for the law of $X$ if
$$\mathrm{Cov}(T,G_\varphi)\ \ge\ -\Lambda\,\mathrm{Var}(T)\qquad\text{for every nondecreasing 1-Lipschitz }\varphi. \tag{6.1}$$

**Theorem 6.**

- **(a)** The smallest $\Lambda$ in (6.1) is $\Lambda^*=\frac1{\mathrm{Var}(T)}\int\mathrm{Cov}(T,N_{>c})^-dc$, while $\int\mathrm{Cov}(T,N_{>c})\,dc=\mathrm{Var}(T)$. Hence $|\mathrm{Cov}(T,G_g)|\le(1+2\Lambda^*)\mathrm{Var}(T)$ for every 1-Lipschitz $g$, monotone or not.
- **(b)** Let $\varphi$ be increasing and $C^1$ with $e^{-B}\le\varphi'\le e^B$, and let $\varphi_s(x)=\int_0^x(\varphi')^s$. If $(\mathrm{COV}_\Lambda)$ holds for the laws of $\varphi_s(X)$, $0\le s\le1$, then
$$\Big|\log\frac{\mathrm{Var}(T(\varphi(X)))}{\mathrm{Var}(T(X))}\Big|\le2(1+2\Lambda)B. \tag{6.2}$$
If moreover $\varphi'\le1$, then $\sigma(T(\varphi(X)))\le e^{\Lambda B}\,\sigma(T(X))$.

*Proof.* (a) Since all paths have $n$ edges, additive constants in $\varphi$ do not matter, and $\mathrm{Cov}(T,G_\varphi)=\int\varphi'(c)\,\mathrm{Cov}(T,N_{>c})\,dc$. The infimum over $0\le\varphi'\le1$ is $-\int\mathrm{Cov}(T,N_{>c})^-dc$. The choice $\varphi(x)=x$ gives the second identity. If $|g'|\le1$, the covariance is at most $\int|\mathrm{Cov}(T,N_{>c})|dc=\mathrm{Var}(T)+2\int\mathrm{Cov}(T,N_{>c})^-dc$.

(b) Put $Y=\varphi_s(X)$ and $V(s)=\mathrm{Var}(T(\varphi_s(X)))$. The minimum is Lipschitz in $s$ with square-integrable constant, and the optimal path is almost surely unique for each $s$. So $V'(s)=2\,\mathrm{Cov}(T,G_{g_s})$ under the weights $Y$, with $g_s(\varphi_s(x))=\partial_s\varphi_s(x)$. Then $g_s'(\varphi_s(x))=\log\varphi'(x)$, which lies in $[-B,B]$. By (a), $|V'|\le2B(1+2\Lambda)V$. If $\varphi'\le1$, then $-g_s$ is nondecreasing and $B$-Lipschitz, so $V'\le2\Lambda BV$. $\square$

**What this gives.** After the truncation of Track 302 Theorem 1, two laws with regular densities whose tails are both of stretched-exponential type are related by a map with $B=O(\log\log n)$. This covers Gauss and Laplace, but not $\mathrm{Unif}$, whose quantile density differs by a power of $n$. For such pairs the relaxed comparison holds with loss $n^{o(1)}$ if $\Lambda=o(\log n/\log\log n)$, and with polylog loss if $\Lambda$ is bounded. This is Wall 1 of Track 304. It compares i.i.d. laws with each other. It does not by itself compare blocks with i.i.d. weights (Wall 2).

**How far $(\mathrm{COV}_\Lambda)$ is from being known.**

- $\Lambda^*=0$ is Track 301's criterion for exact variance monotonicity. It fails on a small symmetric torus through bridge compensation (Track 303 Theorem 2). So some $\Lambda>0$ must be allowed, and a bounded one would be harmless.
- On the graphs of Theorem 3, (b) forces $\sup_s\Lambda^*(\varphi_s(X))\ge(c_1\log N-C)/x_0$. So $\Lambda^*$ is not bounded graph by graph.
- What finally matters is only the integral of $V'/V$ over $s$. It is $O(\log n)$ for free, since $V$ stays between fixed powers of $n$, and one needs $o(\log n)$ from above. The gap looks small in this form. But by Theorem 3 the trivial order is attained on suitable graphs, so the gain cannot come from an argument that ignores the geometry.

**Proposition 7 (what can be said a priori).** Let $\Lambda^*$ be as in Theorem 6.

1. If $\|\max_{\gamma\in\Gamma}\sum_{e\in\gamma}|X_e|\|_2\le Bn$, then $\Lambda^*\le Bn/\sigma(T)$.
2. Suppose in addition that $1\le\sigma(T)\le n$, that $\mathbb P(|T-\mathbb ET|\ge r\sigma(T))\le Be^{-r^\gamma/B}$, and that for all nondecreasing 1-Lipschitz $\varphi$ with $\varphi(0)=0$ and $0<h\le1$ the values $T_{\pm h}=T(X\pm h\varphi(X))$ satisfy $\sigma(T_{\pm h})\le B\sigma(T)$ and $2\,\mathbb ET-\mathbb ET_h-\mathbb ET_{-h}\le Bnh^2$. Then $\Lambda^*\le C(\log n)^{1/\gamma}\sqrt{n/\sigma(T)}$.

*Proof.* 1. With $\varphi(0)=0$ one has $|G_\varphi|\le\sum_{e\in\gamma^*}|X_e|$. Use Cauchy–Schwarz. 2. For fixed $X$ the map $h\mapsto T_h$ is concave with derivative $G_\varphi$ at $0$, so
$$0\le Z:=G_\varphi-\frac{T_h-T}h\le\frac{2T-T_h-T_{-h}}h.$$
First, $|\mathrm{Cov}(T,(T_h-T)/h)|\le(1+B)\sigma(T)^2/h$. Next, split $\mathbb E[(T-\mathbb ET)Z]$ according to whether $|T-\mathbb ET|$ exceeds $K\sigma(T)(\log n)^{1/\gamma}$. This gives $|\mathrm{Cov}(T,Z)|\le K\sigma(T)(\log n)^{1/\gamma}Bnh+n^{-1}$ for $K$ large, because $\|Z\|_2\le2Bn$. Choose $h=\sqrt{\sigma(T)/n}$. $\square$

The bound on $2\,\mathbb ET-\mathbb ET_h-\mathbb ET_{-h}$ is a curvature bound for the mean, uniform in $\varphi$, and is not known for lattices. *For one fixed $\varphi$ it is free at almost every law of the family.* Let $T_n(\lambda)$ be the passage time from $0$ to $ne_1$ with weights $X+\lambda\varphi(X)$, let $\mu(\lambda)$ be the time constant and $e_n=\mathbb ET_n-n\mu\ge0$. As a minimum of affine functions, $T_n(\lambda)$ is concave in $\lambda$, and so is $\mu$. By Alexandrov's theorem $\mu$ is twice differentiable at almost every $\lambda$, and there
$$2\,\mathbb ET_n(\lambda)-\mathbb ET_n(\lambda+h)-\mathbb ET_n(\lambda-h)\le2e_n(\lambda)+C_\lambda nh^2 .$$
With $h=\sqrt{e_n/n}$ this is at most $C_\lambda'nh^2$. When $e_n$ is comparable to $\sigma(T_n)$, this is what the proof uses. The bound $\sigma(T_{\pm h})\le B\sigma(T)$ remains an assumption.

In every case the resulting bound on $\Lambda^*$ is a power of $n$, far from $o(\log n/\log\log n)$.

**The same step for the mean defect.** Let $T_n$ be the passage time from $0$ to $ne_1$ and $b_n=2\,\mathbb ET_n-\mathbb ET_{2n}$. For weights $X+\lambda g(X)$, $|\lambda|\le\frac12$, with $g$ smooth and 1-Lipschitz, one has $\frac d{d\lambda}b_n=2\,\mathbb EG_{g,n}-\mathbb EG_{g,2n}$. So an inequality $|2\,\mathbb EG_{g,n}-\mathbb EG_{g,2n}|\le\Lambda_nb_n$ for all 1-Lipschitz $g$ and all these laws bounds the change of $\log b_n$ by $2\Lambda_n|\lambda|$. But this inequality is itself out of reach. Suppose it held with $\Lambda_n=n^{o(1)}$, and $b_n\le n^{1-c}$. Then $\mathbb EG_{g,2^k}/2^k$ would converge uniformly in $\lambda$, and the time constant would be a $C^1$ function of $\lambda$. By concavity it is differentiable off a countable set. Convergence of the empirical weight distribution along geodesics is known for dense classes of laws [Bates], not for every law.

---

## 7. What the functional-inequality methods give

**Proposition 8 (tribes in series).** Let $\mathcal G_{k,h}$ consist of $k$ stages in series, each made of $2^h$ parallel chains of $h$ edges. All paths have $n=kh$ edges.

1. For fair $\{0,1\}$ weights, $\frac3{16}k\le\mathrm{Var}(T)\le k$, and flipping one weight changes $T$ with probability at most $C2^{-h}$.
2. For standard normal weights, $ck\le\mathrm{Var}(T)\le Ck$, and each edge lies on the optimal path with probability exactly $2^{-h}$.

With $k=2^h$ this gives $\mathrm{Var}(T)\asymp n/\log n$, while all influences are at most $C(\log n)/n$.

*Proof.* 1. Let $M$ be the value of a stage. Then $p=\mathbb P(M\ge1)=(1-2^{-h})^{2^h}\in[\frac14,\frac1e]$. Truncating $M$ at $1$ is a contraction, so $\mathrm{Var}(M)\ge p(1-p)\ge\frac3{16}$. For $2\le r\le h$, $\mathbb P(M\ge r)\le\exp(-\sum_{i<r}\binom hi)\le e^{-1-h}$, so $\mathbb EM^2\le e^{-1}+h^2e^{-1-h}<1$. An edge $e$ matters only if the other weights of its chain add up to some $q$ while all other chains are at least $q+1$. This has probability at most $2^{1-h}\big(1+\sum_{q\ge1}\binom{h-1}qe^{-\frac12\binom hq}\big)\le C2^{-h}$. 2. A stage is $\sqrt h$ times the minimum of $2^h$ independent standard normals. Its variance is positive for every $h$ and tends to $h\cdot\frac{\pi^2}{12\,h\log2}=\frac{\pi^2}{12\log2}$. By symmetry the optimal chain is uniform among the $2^h$ chains of its stage. $\square$

The product Gaussian measure satisfies the Poincaré, log-Sobolev, $T_2$ and Talagrand $L^1$–$L^2$ inequalities with dimension-free constants. So these inequalities, together with path length $n$ and polynomially small influences, cannot give more than $\mathrm{Var}(T)\le Cn/\log n$. A better bound needs information about the geometry of the lattice.

| Method | What it gives for blocks | Where it stops |
|---|---|---|
| Hypercontractivity and $L^1$–$L^2$ superconcentration on blocks | $a(mn)\le C\sqrt{n/\log n}\;a(m)$, Track 304 Theorem 3(1) | By Proposition 8, optimal for these inputs. The missing factor is a power of $n$ |
| $T_2$ and entropy transport for unit-cell suprema | Fluctuations of cell suprema at scale $\sqrt t$, since costs are $\sqrt t$-Lipschitz in the noise | The true scale is $a(t)\ll\sqrt t$. Not needed: Theorem 2(a) reaches the true scale by chaining from one-point tails |
| Ornstein–Uhlenbeck flow, overlap of geodesics | $\mathrm{Var}(T)=\int_0^\infty e^{-s}\,\mathbb E\langle K\mathbf 1_{\gamma_0},\mathbf 1_{\gamma_s}\rangle ds$ for noise covariance $K$ | An identity for one model. Comparing two models means comparing overlaps along the whole flow, which is the share comparison in (5.2) and (5.4) |
| Gaussian interpolation between sheets | Theorem 4 and Proposition 5 | A bound on the negative part of $\beta$, or on $J(m,M)$ |
| Lindeberg exchange of blocks, one at a time | Each exchange changes $\mathrm{Var}(T)$ by $2\,\mathrm{Cov}(T,\delta_i)+\mathrm{Var}(\delta_i)$, $\delta_i$ being the change of $T$ | Cell bounds give only $\lvert\mathrm{Cov}(T,\delta_i)\rvert\le\sigma(T)\cdot$polylog, hence a sum of order $M\sigma(T)$. One needs $o(\log M)\,\sigma(T)^2$ |
| Exchange of weight laws | Theorem 6 | $(\mathrm{COV}_\Lambda)$ |

The Lindeberg row cannot be repaired by better error terms. Between two exact-scaling laws with exponents $k,k'$, exchanging all $M$ blocks changes $\log\mathrm{Var}$ by exactly $2(k'-k)\log M$ (Track 308 Theorem 4). The total is small only if the exponents already agree.

---

## 8. How strong is $(\mathrm B^*_{\rm upper})$?

### 8.1 The statement and its first hypothesis

$(\mathrm B^*_{\rm upper})$ (Track 302 Section 5.2) asks for $C,p$ such that $\sigma(\mathcal T_M\hat E)\le C(\log M)^p\sigma(T_M(L))$ for all $M\ge2$ and all stationary, shear-invariant sheets $\hat E=\frac12|x-y|^2+\hat A$ that are

- (i) spatially independent at range $R_M\le C_0(\log M)^\alpha$, and
- (ii) bounded on unit cells by $C_1(\log M)^{1/\gamma}$.

Read literally, (i) says that $\hat A(x,y)$ and $\hat A(x',y')$ are independent once $(x,y)$ and $(x',y')$ are far apart in $\mathbb R^{2d}$. Rescaled blocks should not be expected to have this property, because chords with a common starting point share the noise near it. For the directed landscape it fails: $y\mapsto\hat A(0,y)$ is an Airy$_2$ process up to scaling, with covariance of order $|y|^{-2}$ at large distance. The reading that fits blocks is by corridors: families of chords whose corridors of width $R_M$ have positive distance are independent. Theorem 2(c) supplies exactly this, and I use this reading.

### 8.2 It implies strong lower bounds for the Laplace lattice

**Theorem 9.** Assume $(\mathrm B^*_{\rm upper})$ with (i) read by corridors.

- **(a)** For $d_\perp=1$, with $\gamma=\frac32$ and $\alpha=\frac13$, it implies $\sigma(T_M(L))\ge c(\log M)^{-p}M^{1/3}$ for i.i.d. Laplace weights on $\mathbb Z_+\times\mathbb Z$.
- **(b)** For $d_\perp=2$, with $\gamma=1$ and $\alpha=\frac12$, it implies $\sigma(T_M(L))\ge c(\log M)^{-p}M^{\kappa_+}$ for i.i.d. Laplace weights on $\mathbb Z_+\times\mathbb Z^2$, where $\kappa_+$ is the upper index of the *base model*.

*Proof.* (a) Let $D$ be minus the directed landscape, rescaled as in Section 3.1. It satisfies (S1)–(S6), and $a(t)=t^{1/3}a(1)$. By Theorem 2(c) with $m=1$, the truncated sheet satisfies (i) and (ii), and $\sigma(\mathcal T_M\hat E^{\rm tr}_1)\ge M^{1/3}-M^{-1}$ for $M\ge M_0$. Apply $(\mathrm B^*_{\rm upper})$. For $M<M_0$ adjust $c$. (b) Use the law $D_+\in\mathcal R$ of (1.1) instead. Then $\sigma(\mathcal T_M\hat E^{\rm tr}_1)\ge M^{\kappa_+}-M^{-1}$. $\square$

For planar first-passage percolation with general weights the published lower bound on the variance is logarithmic ([NP]; [2511.06166] still describes it as the best available). I know of power lower bounds only under curvature assumptions (see the survey [ADH]). The campaign's own draft on planar universality (Track 161), if correct, would give the analogue of (a) for nearest-neighbour planar last passage percolation by planar arguments. $(\mathrm B^*_{\rm upper})$ would give it without planarity. Conclusion (b) transfers an exponent from the isotropic model to a lattice model. Since $\kappa_+>50/1099$, it includes power-law growth of fluctuations on the lattice in dimension three, where I know of no lower bound that grows with $M$.

This does not make $(\mathrm B^*_{\rm upper})$ false. KPZ universality predicts that it is true. But it is a universality statement across models, and existence of the exponent for one model does not need that.

### 8.3 A gap in the deduction from it

Track 302 Theorem 5.2(2) applies $(\mathrm B^*_{\rm upper})$ to rescaled blocks of the Laplace lattice, to get $a(mM)\le C(\log M)^pa(m)a(M)$ for that lattice. The hypotheses are not met there: $(\mathrm B^*_{\rm upper})$ requires exact shear invariance and the exact offset $\frac12|x-y|^2$, and a lattice block has neither at finite $m$. For limits of the base model the hypotheses do hold, by Theorem 2. But then the reference $T_M(L)$ is a different model. One gets $\sup_{D\in\mathcal R}a_D(M)\le C(\log M)^p\sigma(T_M(L))$, and nothing follows about $\kappa_-$ or $\underline\kappa$ without a matching lower bound on $\inf_{D\in\mathcal R}a_D(M)$ in terms of the same reference.

### 8.4 The comparison that is needed

By (2.4), the following is *equivalent* to $\kappa_-=\kappa_+$ for the base model:
$$\sigma(\mathcal T_ME)\le M^{o(1)}\,\sigma(\mathcal T_ME')\qquad\text{for all time-one sheets }E,E'\text{ of laws in }\mathcal R. \tag{8.1}$$
Both sides are limits of the same model, both are exactly shear-invariant, and Theorem 2 localises both. I recommend (8.1), or its white-in-time version in Proposition 5, instead of $(\mathrm B^*_{\rm upper})$.

### 8.5 Separated corridors in the directed landscape

**Lemma 10.** Minus the directed landscape satisfies (S6).

*Proof.* By scaling the slab is $[0,1]$. Let $K_1,K_2$ be the unions of the closed corridors of the two families. Their time slices $K_1(s),K_2(s)$ are at distance at least $3\delta>0$. I use two facts from the literature. First, rescaled exponential last passage values and geodesics converge jointly in law to those of the directed landscape, for any finite set of endpoint pairs [DV]. Second, $\inf A_{s,t}(x,y)>-\infty$ almost surely over $0\le s<t\le1$ and $x,y$ in a compact set [DOV].

*Step 1: short increments decouple.* Let $\tau=1/n$ and let $\mathcal G\subset\mathbb R$ be a finite grid. Let $\mathcal I_i$ be the set of pairs $e=((k\tau,z),((k+1)\tau,z'))$ with $z,z'\in\mathcal G$, $|z-z'|\le\tau^{1/3}$ and $z$ within $\tau^{1/4}$ of $K_i(k\tau)$. Let $B^N$ be the event that some rescaled prelimit geodesic for $e\in\mathcal I_1\cup\mathcal I_2$ reaches distance $\delta$ from its starting point $z$. By convergence of geodesics, $\limsup_N\mathbb P(B^N)$ is at most the probability of the same event for the limit. There the geodesic must deviate from its chord by at least $\delta/2$. All endpoints lie in polynomially many (in $1/\tau$) pairs of cells of size $w(\tau)=c\tau^{2/3}$. By Theorem 2(b) with $\gamma=\frac32$, which uses only (S1)–(S5), this probability is at most $\varepsilon_\tau=C\tau^{-C}\exp(-c\,\delta^3\tau^{-2})$, whatever the grid.

Outside $B^N$ the values for $\mathcal I_1$ and for $\mathcal I_2$ coincide with values restricted to disjoint regions, which use disjoint sets of independent weights. So the joint law of all these values is within $3\,\mathbb P(B^N)$, in total variation, of the product of its two marginals. Total variation is lower semicontinuous under weak convergence. Hence the law of $(D(e))_{e\in\mathcal I_1\cup\mathcal I_2}$ is within $3\varepsilon_\tau$ of the product of the laws of its two parts.

*Step 2: restricted costs are limits of functions of short increments.* Since $D$ is continuous on $\{s<t\}$, the grid can be chosen so fine that, with probability at least $1-\tau$, moving endpoints by one mesh changes the values over duration $\tau$ by at most $\tau^2$ in a large fixed box. Let $K$ be the corridor of one chord $(x,y)$ and let $L_\tau$ be the minimum of $\sum_kD(e_k)$ over chains of consecutive pairs in $\mathcal I$, built from $K$, from a grid point nearest $x$ to one nearest $y$. I claim that $L_\tau\to D^K(x,y)$ in probability.

Path length is additive under concatenation, and by the second fact every piece has length at least $-R$ for a finite random $R$. So $\ell(\gamma)\le\Lambda$ implies $D(\gamma(s),\gamma(t))\le\Lambda+2R$, hence $|\gamma(t)-\gamma(s)|^2\le2(t-s)(\Lambda+3R)$. Paths of bounded length are equicontinuous.

*Upper bound.* $D^K(x,y)$ is finite: concatenate geodesics between points of the chord at a fine mesh, which stay in $K$ by Theorem 2(b). Take $\gamma$ in $K$ with $\ell(\gamma)\le D^K(x,y)+\eta$ and round $\gamma(k\tau)$ to the grid. For small $\tau$ the steps are at most $\tau^{1/3}$, so the chain is admissible and $L_\tau\le\ell(\gamma)+n\tau^2=\ell(\gamma)+\tau$.

*Lower bound.* Join consecutive points of the optimal chain by geodesics. For small $\tau$ these geodesics stay in a fixed box, by Theorem 2(b). This gives a path $\gamma_\tau$ of length $L_\tau$, which is bounded by the previous step. By equicontinuity a subsequence converges uniformly to a path $\gamma$ from $x$ to $y$, and $\gamma$ lies in the closed set $K$. For any fixed partition the sums of $D$ along $\gamma_\tau$ are at most $L_\tau$ and converge to the sum along $\gamma$. So $D^K(x,y)\le\ell(\gamma)\le\liminf L_\tau$.

*Step 3.* The restricted costs of the two families are limits in probability of functions of the two parts in Step 1, whose joint law is within $3\varepsilon_\tau\to0$ of a product. So they are independent. $\square$

---

## 9. Tests against the known counterexamples

The decoys are:

- **Riesz**: the oscillating long-range noise $\Gamma_{\rm osc}$ of Track 286 Theorem 2, which has $\underline\kappa<\overline\kappa$;
- **Pareto**: the i.i.d. model `TailMod-LPP` with alternating tail index of Track 304 Theorem 2, also with $\underline\kappa<\overline\kappa$;
- **Bridge compensation**: Track 303 Theorem 2, a negative covariance $\mathrm{Cov}(T,N_{>c})$ on a small symmetric torus;
- **Sub-scale entropy**: the sheets $E^{(D)}$ of Track 302 Theorem 4.2;
- **$q$-shape**: models without exact quadratic shear, the third decoy listed in the brief.

| Statement | Riesz | Pareto | Bridge compensation | Sub-scale entropy | $q$-shape |
|---|---|---|---|---|---|
| Hypothesis (2.1) of Theorem 1 | Fails, as it must, and by a fixed power (see below) | Fails, as it must, and by a fixed power (see below) | No conflict: it changes constants at bounded size | No conflict | Fails for the oscillating version |
| Theorem 2 | Excluded by (S6) | Excluded by (S4) | Not relevant: no variances are compared | Excluded. This is the content of (a) | Excluded by (S3) |
| Theorem 4 | Fails in (a): the constant $A$ is a power of $M$, see below | Excluded: not Gaussian | Shows that a negative part of $\beta$ must be allowed | Impossible on a unit lattice. In the continuum it returns as the high-frequency mismatch in Section 5.2 | Passes for each fixed offset $h$. The shape enters only when blocks are rescaled |
| Theorem 6 | Excluded: not i.i.d. | $B\asymp\log n$, so the loss is a power of $n$ | Forces $\Lambda^*>0$. Harmless while $\Lambda=o(\log n/\log\log n)$ | Impossible on a unit lattice | Not tested: zero offsets are assumed |
| Proposition 5, estimate on $J$ | Fails for $\Gamma_{\rm osc}$. So a proof must use finite range | Excluded: Gaussian | No conflict | No conflict: blocks satisfy Theorem 2 | Excluded: the kinetic term is exactly quadratic |
| $(\mathrm B^*_{\rm upper})$ | Excluded by (i) | Excluded by (ii) | No conflict | Excluded by (ii) | Excluded by shear invariance |

The table shows only that no known example contradicts the open bounds on $\lambda_M$, $\Lambda$ and $J$. It is not evidence for them.

*Riesz in Theorem 1.* Epochs of $\Gamma_{\rm osc}$ are super-exponentially long. If $\phi$ has slope $\kappa_1$ up to a large $u$ (earlier epochs contribute $o(u)$) and slope $\kappa_2$ on $[u,2u]$, then $\phi(2u)-2\phi(u)=(\kappa_2-\kappa_1)u+o(u)$. So $a(n^2)/a(n)^2=n^{\kappa_2-\kappa_1+o(1)}$ along a subsequence, with either sign.

*Pareto in Theorem 1.* Put $\psi(u)=\log a(e^u)/u$. Track 304 gives $\psi\le0.675+o(1)$ at $u=\frac{20}{0.35}U_k$ for odd $k$. The conditions in its proof for even $k$ hold for all $u\in[446U_k,999U_k]$, so $\psi\ge0.940-o(1)$ on that whole range. Since $U_{k+1}\sim1000U_k$, starting at the odd point and doubling $13$ times lands in the next even range. So some doubling raises $\psi$ by at least $0.265/13-o(1)>0.02$, and $a(n^2)\ge n^{0.04}a(n)^2$ for infinitely many $n$. In the other direction $6$ doublings suffice, and $a(n^2)\le n^{-0.08}a(n)^2$ for infinitely many $n$.

*Riesz in Theorem 4.* If the covariance decays like $|x|^{-\eta}$ with $\eta<d$, testing it on the constant function of a box of side $\ell$ shows that $A\ge c\,\ell^{d-\eta}$. Finite range is used exactly here.

---

## 10. What remains open

**(O1) Share balance for the white-in-time Gaussian model.** Show that
$$\limsup_{m\to\infty}J(m,M)\le o(\log M)\qquad(M\to\infty)$$
for the integral in (5.4), or the companion lower bound $\liminf_mJ(m,M)\ge-o(\log M)$. Either one gives the pointwise exponent. Both together are equivalent to $\kappa_-=\kappa_+$. Only the integral over $\theta$ matters, and bounded or even slowly growing imbalance is allowed. Finite range must be used, because $\Gamma_{\rm osc}$ violates the bound.

**(O1$'$) The same for lattice sheets.** Show $\lambda_M=o(\log M)$ in (5.3), uniformly over homogeneous Gaussian sheets with polylog range and size. This is a cleaner test problem, since both ends of the path live on the same lattice.

**(O2) The covariance bound for i.i.d. weights.** Show $(\mathrm{COV}_\Lambda)$ on the homogeneous lattice for light-tailed laws, with $\Lambda=o(\log n/\log\log n)$. Then such laws would share the same $\underline\kappa$ and the same $\overline\kappa$. It would not by itself give existence of the exponent.

**(O3) Only for $(\mathrm B^*_{\rm upper})$.** Compare true block sheets, which are rough and not Gaussian, with Gaussian lattice sheets, with loss $M^{o(1)}$. By the argument of Theorem 9, (O1$'$) and (O3) together would already give fluctuations at least $M^{1/3-o(1)}$ for i.i.d. Gaussian weights in the plane. This indicates how hard the pair is, and it is why I recommend dropping this target.

**Common core.** In each case the unknown is the sign, or the size of the negative part, of a covariance between the passage time $T$ and a local functional summed along the optimal path. Correlation inequalities do not decide it: $T$ is monotone in the weights, but the functional depends on which path is optimal, so it is not. Theorem 3 shows that the covariance can be negative enough to cost a power of $N$ when two phases compete at the largest scale. On a homogeneous lattice the competition should happen at every scale with comparable strength, and what is missing is a proof that this averages out.

**Dimension-blind test of the brief.** None of (O1)–(O3) refers to planarity or to the conserved diffusivity $2H=1$ of the planar case, and all of them make sense for $d_\perp=1$. A proof of (O1) should be tried there first, without using either.

---

## 11. Numerical checks

All runs used one core at lowest priority, without parallel threads. The largest (Section 11.2) took 10 min 13 s, and the others were shorter. These are sanity checks of the identities and of the constants in Theorem 3. The sizes are far too small to say anything about large-scale behaviour. Numbers in parentheses are standard errors in units of the last digit.

### 11.1 The two-phase graph of Theorem 3

These numbers come from grid iteration of the densities, not from sampling. The chain branch is taken as normal with its exact mean and variance. $R_b(\nu)$ is the saving per unit length of the infinite diamond divided by $m(\nu)$. The two laws select different branches when $w$ lies between the two values.

| $b$ | $R_b$(Laplace) | $R_b$($\mathrm{Unif}$) | largest variance ratio $s_j^2/(b\,s_{j-1}^2)$, Laplace | $w$ used |
|---|---|---|---|---|
| 4 | 0.9048 | 0.8315 | 0.745 | 0.867 |
| 8 | 0.5259 | 0.4856 | 0.711 | 0.506 |
| 16 | 0.3338 | 0.3077 | 0.697 | 0.320 |
| 64 | 0.1482 | 0.1362 | 0.687 | – |

With $x_0=4$, $R_b$ of $\varphi(X)$ agrees with that of $\mathrm{Unif}$ to $10^{-4}$. The proof uses $s_j^2\le0.7\,b\,s_{j-1}^2$, which holds numerically from $b=16$ on.

Ratio $\sigma(T(\varphi(X)))/\sigma(T(X))$ with $x_0=4$:

| $b$ | $j=1$ | first level with ratio above 1 | largest level computed | slope in $\log N$ at the end |
|---|---|---|---|---|
| 4 | 0.385 | 1.077 at $j=7$, $N=2.1\cdot10^6$ | 3.465 at $j=14$, $N=4.4\cdot10^{12}$ | 0.080 |
| 8 | 0.398 | 1.078 at $j=6$, $N=1.7\cdot10^7$ | 2.190 at $j=10$, $N=1.1\cdot10^{12}$ | 0.064 |
| 16 | 0.404 | 1.160 at $j=6$, $N=1.1\cdot10^9$ | 1.671 at $j=8$, $N=1.1\cdot10^{12}$ | 0.053 |

For a single edge the ratio is about $0.41$. For $b=4$ the contraction looks harmless until $N\approx10^6$, and then the power law takes over.

### 11.2 The covariance inequality (6.1) on homogeneous lattices

Directed lattices with $3$ neighbours for $d_\perp=1$ ($n=16,\dots,256$) and $5$ neighbours for $d_\perp=2$ ($n=8,\dots,64$). Five weight laws: Laplace, normal, $\mathrm{Unif}[-1,1]$, $\mathrm{Exp}-1$ and $1-\mathrm{Exp}$. Between $5\cdot10^4$ and $4\cdot10^5$ samples per case. The range of the weights was cut into 16 bins, and for each bin the covariance of $T$ with the part of $T$ from that bin was estimated.

- None of the $720$ covariances was negative. The smallest was $2.1$ standard errors above zero.
- For the mean-defect version none of the $560$ corresponding quantities was negative. The smallest was $2.4$ standard errors above zero.
- A random search over $400$ piecewise-linear quantile functions for $d_\perp=1$, $n=32$ and $250$ for $d_\perp=2$, $n=16$ found no negative covariance. The smallest were $3.0$ and $2.1$ standard errors above zero.

**This is weak evidence, and here is a control.** I ran the same estimator on the graph of Theorem 3 with $b=4$. By the growing ratio in Section 11.1, (6.1) with bounded $\Lambda$ must fail there for large $N$. With the law $\varphi_s(X)$ of Theorem 6(b) at $s=0.2$:

| level | edges $N$ | estimated $\Lambda^*$ | most negative covariance, in standard errors |
|---|---|---|---|
| 4 | $4.6\cdot10^3$ | 0 | none negative |
| 5 | $3.5\cdot10^4$ | 0.104 | $-12.6$ |

At level 6 ($N=2.7\cdot10^5$) and $s=0.4$ the estimate is $0.148$, at $-8.8$ standard errors. So a graph on which the comparison fails by a power of $N$ looks perfectly positive at a few thousand edges.

### 11.3 The whitening slope $\beta$ of Theorem 4

Zero offsets. $X$ is box-filtered Gaussian noise of range $R$. The slope is $\beta=(\alpha_\xi-w)/(1-w)$.

| $d_\perp$, $n$, $R$ | $w$ | $\beta$ |
|---|---|---|
| 1, 128, 8 | 0.0062, 0.0361, 0.1111, 0.3333, 0.6667 | 0.019(2), 0.104(5), 0.229(6), 0.456(8), 0.644(9) |
| 2, 32, 4 | 0.0062, 0.0588, 0.2, 0.5 | 0.048(2), 0.286(5), 0.581(5), 0.763(6) |
| 1, $n=32,64,128$, 16 | 0.0062 | 0.042(2), 0.043(1), 0.042(2) |
| 2, $n=16,32,64$, 8 | 0.0078 | 0.161(4), 0.146(4), 0.139(8) |

*Consistency check of (5.2).* Integrating $\beta$ over $\log w$ between neighbouring values in the first row, with exponential interpolation, gives $0.088$, $0.178$, $0.362$, $0.378$. The directly measured changes of $\log V$ are $0.093$, $0.174$, $0.375$, $0.371$.

I also added rough noise to smooth noise in the presence of a kinetic cost. The share of the rough part was positive in all runs except one, where the smooth noise had range $100$: there it was $-0.0004(5)$.

### 11.4 The functions in Theorem 1, the stages in Proposition 8, and the target itself

- *Theorem 1(b)*, $\theta(t)=t/\log t$, $\kappa=0.25$, $\delta=0.04$: the largest defect divided by $\theta(u+v)$ was $0.031$ (bound $0.04$), and slopes stayed in $[0.228,0.292]$. For the example with polylog loss the largest defect divided by $\log(u+v)$ was $0.115$ (bound $0.12$).
- *Proposition 8*: for $h=1,2,3,5,8$ the stage variance with fair bits was $0.1875$, $0.2255$, $0.2346$, $0.2339$, $0.2326$, and it stays near $0.2325$ up to $h=40$.
- *The ratio $a(n^2)a(1)/a(n)^2$*, from the runs of Section 11.2:

| | Laplace | normal | $\mathrm{Unif}[-1,1]$ | $\mathrm{Exp}-1$ | $1-\mathrm{Exp}$ |
|---|---|---|---|---|---|
| $d_\perp=1$, $n=16$ | 0.898(3) | 0.967(4) | 0.982(3) | 1.227(6) | 0.694(3) |
| $d_\perp=2$, $n=8$ | 0.851(4) | 0.903(4) | 0.888(3) | 0.981(6) | 0.671(3) |

---

## 12. Credits, caveats, references

**Earlier tracks.**

- The Fekete step with loss $e^{o(\log M)}$ for all block lengths is in Tracks 191 (Theorem 5.1) and 204. The distinction between pointwise and uniform indices is Track 304 Theorem 1. For the pure subadditive lemma, [FR] already restricts to $n\le m\le2n$ and shows that the integral condition is necessary. What I add in Theorem 1 is an arbitrarily narrow window $n\le m\le n^{1+\varepsilon}$, sharpness for two-sided inequalities with nearly constant slope, and (2.2). I did not find these in the reports I searched, but I did not search exhaustively.
- For Theorem 2(a) the base package already has uniform exponential moments of cell suprema for all laws in its class (`ScaledMoments.md`), and path confinement along records and for fixed centres (`CanonicalConfinement.md`, `RecordConfinement.md`). For $\gamma=1$ the tail $e^{-c\rho^2}$ in (b) agrees with the Gaussian tail there. New here are the argument from (S1)–(S5) alone, confinement of the whole path uniformly over cells, and the truncated sheet with (3.1).
- Proposition 5 combines Track 285 (1.1) with Track 304 (3.6). New are the exact closing condition in part 3 and the observation that no Gaussian approximation is needed.
- Theorem 6 extends the criterion of Track 301 Theorem 1 from $\Lambda=0$ to general $\Lambda$.
- Failure of variance comparison with constant 1 is due to Tracks 191, 285, 286 and 303. Theorem 3 upgrades failure on general graphs to a power.

**Caveats.**

- Theorem 3 is proved for $b\ge b_0$ with $b_0$ not computed. The cases $b=4,8,16$ are numerical.
- Theorem 9(a) and Lemma 10 rest on [DOV] and [DV], which I cite from memory of their main statements and did not re-derive.
- For $\mathcal R$ I take (S6) from axiom (A3) of the brief. The file `SpatialIndependence.md` states it for rational times and for limits along the package's record sequences. By continuity of $D$, path lengths over rational partitions determine the restricted costs. The extremal law $D_+$ is quoted from `Indices.md`.
- The hypotheses in part 2 of Proposition 7 are assumptions for lattices, except as noted after its proof.

**References.**

- [ADH] A. Auffinger, M. Damron, J. Hanson, *50 years of first-passage percolation* (survey), [arXiv:1511.03262](https://arxiv.org/abs/1511.03262).
- [Bates] E. Bates, *Empirical measures, geodesic lengths, and a variational formula in first-passage percolation*, [arXiv:2006.12580](https://arxiv.org/abs/2006.12580).
- [dBE] N. G. de Bruijn, P. Erdős, *Some linear and some quadratic recursion formulas* I, II (1951–52).
- [DOV] D. Dauvergne, J. Ortmann, B. Virág, *The directed landscape*, [arXiv:1812.00309](https://arxiv.org/abs/1812.00309).
- [DV] D. Dauvergne, B. Virág, *The scaling limit of the longest increasing subsequence*, [arXiv:2104.08210](https://arxiv.org/abs/2104.08210).
- [FR] Z. Füredi, I. Z. Ruzsa, *Nearly subadditive sequences*, Acta Math. Hungar. 161 (2020), [arXiv:1810.11723](https://arxiv.org/abs/1810.11723).
- [NP] C. M. Newman, M. S. T. Piza, *Divergence of shape fluctuations in two dimensions*, Ann. Probab. 23 (1995).
- [2511.06166] [arXiv:2511.06166](https://arxiv.org/abs/2511.06166), for the status of variance lower bounds in planar first-passage percolation.
- Campaign reports: Tracks 161, 191, 204, 285, 286, 301, 302, 303, 304, 308.

**Files** (all in `track310/`): `n1_diamond.py`, `n1b_twophase.py`, `n1c_run.py` with output `n1c_out.txt` (11.1); `n1d_control.c` (control in 11.2); `n2_cov.c`, `run_n2.sh`, `n2_signif.py`, `n2_signif.txt`, `n2b_adv.c`, `n2b_d1.txt`, `n2b_d2.txt` (11.2); `n3b_whiten.c`, `n3b_out.txt`, `n3_twoscale.c`, `n3_deriv.c`, `n3c_smooth.c` (11.3); `n4_n5.py`, `n6_ratio.py` (11.4); `n7_consistency.py` (consistency check in 11.3).
