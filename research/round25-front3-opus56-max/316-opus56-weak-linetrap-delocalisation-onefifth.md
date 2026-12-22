# Track 316 (Round 25, `Opus 5.6-max` #4): Weak line traps do not bind in 3D FPP, and the trap criterion is the growth bound itself

## 0. Verdict

**1. Weak delocalisation is true for line defects.** Take smooth isotropic 3D FPP and lower the density by a small constant in the unit tube around an axis. The time constant along the axis does not change (Theorem 1, Corollary 2). So the zero-temperature slow-bond problem has a genuine delocalised phase in 2+1 dimensions, unlike in 1+1. The proof is for the undirected isotropic model itself, not only for its directed limits. Simulations of a 2+1-dimensional lattice model agree. They show a transition at a strength of about $0.6$–$0.7$ standard deviations of the noise, and none in the 1+1-dimensional control (§6).

**2. There is no rare-region instability.** Corollary 2 allows *any* perturbation of size at most $\varepsilon_0$ in the tube. It may be random, or chosen with full knowledge of the environment. Strong defects are also harmless if they are rare enough. So no Harris, rare-region or Lifshitz mechanism creates binding at small strength.

**3. For power laws there is an exact criterion.** Let $V_\theta(r)=(1+r^2)^{-\theta/2}$ with $0<\theta<2$, and $\kappa_\theta=\frac{2-\theta}{2+\theta}$. Then $f_\theta(u)=0$ for some $u>0$ **if and only if** $a(n)\ge c\,n^{\kappa_\theta}$ for all large $n$ (Corollary 3). With the Lean growth bound, weak traps are delocalised for $\theta\ge\frac{2098}{1149}\approx1.826$. With the companion bound $4/73$ this improves to $\theta\ge\frac{138}{77}\approx1.792$. For $\theta\ge2$ they are delocalised with no further input. Traps with $\theta\le1$ bind at every strength.

**4. No new lower bound on $\kappa_-$ follows, and point 3 is the reason.** Delocalisation at some $\theta<4/3$ is not an easier statement that implies $\kappa_->1/5$. In its uniform form it is *equivalent* to $\kappa_->1/5$ (Corollary 4). So the circularity that Track 311, §6.2 warned about cannot be avoided by a better proof of delocalisation. I also tried the modified probes suggested in the assignment (§5). None gives a non-circular bound.

**5. A weaker target remains.** At $\theta=1$ the trap always binds, but its free energy still measures the growth. A bound $f_1(u)\le Cu^p$ with $p>\frac{138}{61}\approx2.262$ would beat $4/73$, and $p>4$ would beat $1/5$, for the pointwise exponent (Proposition 11). Change-of-measure arguments stop at $p\le2$.

**Status of the proofs.** Everything marked "proved" is proved in this report from Lean-checked inputs, listed in §1.2. The new proofs are not formalised and have not been refereed.

| | Statement | Status |
|---|---|---|
| Theorem 1 | A nonincreasing trap $W$ around the axis binds if $W(H_0w_n)>C_0\,a(n)/n$ at one scale $n$. It does not bind if $W(0)\le\varepsilon_0$ and $W(w_n)\le\varepsilon_0\,a(n)/n$ at every large scale. | Proved |
| Corollary 2 | Perturbations of size $\le\varepsilon_0$ in the unit tube leave the time constant unchanged. So do rare strong ones. | Proved |
| Corollary 3 | Weak delocalisation for $V_\theta$ is equivalent to $a(n)\ge c\,n^{\kappa_\theta}$. It holds for $\theta\ge\frac{138}{77}$ and fails for $\theta\le1$. | Proved, the value $\frac{138}{77}$ given the companion bound |
| Corollary 4 | $\kappa_->1/5$ is equivalent to uniform weak delocalisation at some $\theta<4/3$. | Proved |
| Track 311, Theorem 4, for undirected 3D FPP | The exact analogue holds for the cylindrical reward $u(1+\lvert x_\perp\rvert^2)^{-\theta/2}$. This is Theorem 1(1). | Proved |
| Proposition 5 | Planar defects bind at every strength. A static set of codimension $\theta$ can fail to bind only if $a(n)\ge c\,n^{\kappa_\theta}$. | Proved |
| Proposition 11 | Size of $f_\theta(u)$ at weak coupling, and growth bounds from $f_\theta(u)\le Cu^p$. | Proved |
| Rare-region scenario | "$f_\theta(u)>0$ for all $u>0$ although $a(n)\ge c\,n^{\kappa_\theta}$." | Refuted by Corollary 3 |
| The same statements for the directed polymers of Track 311 (class S) | They follow if the limit facts of §1.2 and assumption (A6) hold for that model. | Conditional |
| Weak delocalisation for $1<\theta<\frac{138}{77}$ | Equivalent to better growth bounds. | Open |
| A non-circular bound $\kappa_->4/73$ from traps | | Not found |

### Two corrections to the brief

- **The mark of $4/73$ is $\theta=\frac{138}{77}\approx1.792$, not $\frac{142}{77}\approx1.844$.** One has $\kappa_{142/77}=\frac3{74}\approx0.0405$, which is below $4/73\approx0.0548$. So traps with $\theta$ between $\frac{138}{77}$ and $\frac{142}{77}$ would not beat the current bound. The values $\frac32\mapsto\frac17$ and $\frac43\mapsto\frac15$ are right.
- **A fixed trap gives a pointwise bound, not the uniform index.** The brief defines $\kappa_-$ by $a(N)/a(n)\ge c(N/n)^\beta$ for all $N\ge n\ge n_0$. Track 311 uses the lower limit of $\log a(t)/\log t$. If $f_\theta(u)=0$ for one $u$, then $a(n)\ge c\,n^{\kappa_\theta}$, which controls only the second quantity. The uniform index needs traps whose core is scaled with $n$, as in Corollary 4.

---

## 1. Setting and inputs

### 1.1 Notation

The model is the one in §1 of the brief. The density $\rho=\sigma(f*\mathcal W)$ on $\mathbb R^3$ satisfies $0<\sigma_-\le\rho\le\sigma_+$, $T$ is its passage time, and the time constant is 1. Write $x=(x_1,x_\perp)$ with $x_\perp\in\mathbb R^2$. For real $n\ge1$ put
$$
a(n)=\mathrm{sd}\,T(0,ne_1),\qquad m(n)=\mathbb E\,T(0,ne_1)-n\ge0,\qquad w_n=\sqrt{n\,a(n)} .
$$
So $a(n)$ is the size of the fluctuations and $w_n$ is the size of the transverse wandering.

A **trap** is a nonincreasing, left-continuous function $W:[0,\infty)\to[0,\sigma_-/2]$. It lowers the density around the $e_1$-axis to $\rho_W(x)=\rho(x)-W(|x_\perp|)$. Let $T^W$ be the passage time of $\rho_W$. By subadditivity and stationarity along $e_1$, the limit
$$
f_W=1-\lim_{n\to\infty}\frac{\mathbb E\,T^W(0,ne_1)}n=\sup_{n\ge1}\Big(1-\frac{\mathbb E\,T^W(0,ne_1)}n\Big)\ \ge0 \tag{1.1}
$$
exists. It is the gain per unit length. The trap **binds** if $f_W>0$. For $W=uV_\theta$ with $V_\theta(r)=(1+r^2)^{-\theta/2}$, write $f_W=f_\theta(u)$. This is the isotropic counterpart of the free energy in Track 311, Theorem 4. Throughout,
$$
\kappa_\theta=\frac{2-\theta}{2+\theta},\qquad\text{equivalently}\qquad \theta=\frac{2(1-\kappa_\theta)}{1+\kappa_\theta}.
$$

**The comparison behind everything.** Over a distance $n$, staying at distance $w_n$ from the axis collects a reward of order $nW(w_n)$. Leaving the trap saves of order $a(n)$. For $W=uV_\theta$ and $a(n)=n^\kappa$, the ratio of the two is $u\,n^{y_\theta}$ with
$$
y_\theta=1-\tfrac{\theta(1+\kappa)}2-\kappa=\big(1+\tfrac\theta2\big)(\kappa_\theta-\kappa). \tag{1.2}
$$
For a short-range line in $d_\perp$ transverse dimensions the exponent is $1-\tfrac{d_\perp(1+\kappa)}2-\kappa$. This equals $-2\kappa<0$ for $d_\perp=2$. For $d_\perp=1$ it equals $\tfrac{1-3\kappa}2$, which vanishes at the KPZ value $\kappa=1/3$. Theorem 1 makes this comparison rigorous.

### 1.2 Inputs

All inputs are checked in the Lean development of the archive. I give the Lean names.

1. **Growth** (`fluctuation_growth`). There are $\frac{50}{1099}<\beta_0\le\beta_1<\frac13$ with
$$c\,(n/m)^{\beta_0}\le a(n)/a(m)\le C\,(n/m)^{\beta_1}\qquad\text{for } n\ge m\ge N_0 .$$
2. **Mean and tails** (`normalized_mean_comparison`). For $n\ge N_0$ one has $c_1a(n)\le m(n)\le C\,a(n)$ and $\|T(0,ne_1)-n\|_{\psi_1}\le C\,a(n)$. Here $\|X\|_{\psi_1}=\inf\{\lambda>0:\mathbb E\,e^{|X|/\lambda}\le2\}$.
3. **Near-geodesics** (`transverse_fluctuations`). Let $|x-y|=n\ge N_0$ and $H\ge0$. Outside an event of probability at most $2e^{-H^2/C}$, every $z$ with $T(x,z)+T(z,y)\le T(x,y)+a(n)$ lies within $Hw_n$ of the line through $x$ and $y$.
4. **Limit fields** (`space_time_limits`, `DirectedLaw`). Let $\mathcal R$ be the set of all limits in law, along sequences $n\to\infty$, of
$$
\frac{T\big((ns,w_nx),(nt,w_ny)\big)-n(t-s)}{a(n)}\qquad(s<t,\ x,y\in\mathbb R^2),
$$
for locally uniform convergence. Every sequence $n\to\infty$ has a convergent subsequence, and $\mathcal R$ is compact.

For $D\in\mathcal R$ put $a_D(t)=\mathrm{sd}\,D_{0,t}(0,0)$, $m_D(t)=\mathbb E\,D_{0,t}(0,0)$, $w_D(t)=\sqrt{t\,a_D(t)}$ and
$$S_{s,t}(x,y)=D_{s,t}(x,y)-\frac{|x-y|^2}{2(t-s)} .$$
The **action** of a continuous path $X$ on $[s,t]$ is
$$A_D(X;[s,t])=\sup\sum_iD_{t_{i-1},t_i}(X_{t_{i-1}},X_{t_i}),$$
over all partitions of $[s,t]$. A **geodesic** is a path whose action on every subinterval equals the value of $D$ between its endpoints. Each $D\in\mathcal R$ has the following properties.

- (a) *Composition.* Almost surely $D_{s,u}(x,y)=\min_z\{D_{s,t}(x,z)+D_{t,u}(z,y)\}$ for all $s<t<u$, and all pairs of points are joined by geodesics.
- (b) *Symmetry.* The field is stationary in time and space, and its restrictions to disjoint time slabs are independent. The law of $S$ does not change under $(x,y)\mapsto(x+b(s),y+b(t))$ for affine $b$. This is **shear invariance**.
- (c) *Size.* $a_D(1)=1$, and $c(t/s)^{\beta_0}\le a_D(t)/a_D(s)\le C(t/s)^{\beta_1}$ for all $0<s\le t$. Also $\|D_{0,t}(0,0)\|_{\psi_1}\le C\,a_D(t)$ and $c\,a_D(t)\le m_D(t)\le C\,a_D(t)$.
- (d) *Spatial independence* (`RationalSpatialIndependence`). The actions of paths confined to two sets at positive distance are independent.
- (e) *Pair comparison* (`RationalPairComparison`). Consider the event that one field has two paths with disjoint graphs, satisfying given closed constraints and action bounds. The constraints may involve both paths jointly. The probability of this event is at most that of finding such a pair in two independent copies, one path in each, without the disjointness requirement. The Lean statement is for graphs at a fixed positive distance and countable families of constraints. The version used here follows by a countable union over distances, as in the proof of `clone_comparison`.

The family $\mathcal R$ is closed under rescaling. For $\ell>0$, the field $D^{[\ell]}_{s,t}(x,y)=a_D(\ell)^{-1}D_{\ell s,\ell t}(w_D(\ell)x,w_D(\ell)y)$ is again in $\mathcal R$.

Constants $c,C$ depend only on the model, and are uniform over $\mathcal R$. The growth bound enters the proofs only through $\beta_0>0$ and $\beta_1<1/3$. The values $\frac{50}{1099}$ and $\frac4{73}$ matter only for the numerical consequences.

---

## 2. The main theorem and what it says about the route to 1/5

> **Theorem 1.** There are $C_0,H_0,N_0\ge1$ and $\varepsilon_0\in(0,\sigma_-/2]$, depending only on the model, such that for every trap $W$:
> 1. if $W(H_0w_n)>C_0\,a(n)/n$ for some $n\ge N_0$, then $f_W>0$;
> 2. if $W(0)\le\varepsilon_0$ and $W(w_n)\le\varepsilon_0\,a(n)/n$ for all $n\ge N_0$, then $f_W=0$.

Part 1 is the exact isotropic analogue of Track 311, Theorem 4. Part 2 is the converse. Track 311, §6.2 described the recursion over scales that should prove it. It also named the missing ingredient for $d_\perp=2$, a uniform bound on how often a near-geodesic can visit a given line. Proposition 6 below supplies that bound. The proof uses no information on $\kappa_-$ beyond $\kappa_->0$.

### 2.1 Line defects

> **Corollary 2.** After decreasing $\varepsilon_0$ if necessary, the following hold.
> 1. *(Arbitrary weak perturbations.)* Let $\rho'$ be any random density on the same probability space with $|\rho'-\rho|\le\varepsilon_0\mathbf 1_{\{|x_\perp|\le1\}}$, and let $T'$ be its passage time. Then $T'(0,ne_1)/n\to1$ in $L^1$.
> 2. *(Rare strong perturbations.)* Let $\rho'=\rho-W'$ with $0\le W'\le\frac{\sigma_-}2\mathbf 1_{\{|x_\perp|\le1\}}$ random and upper semicontinuous. Suppose the pair $(\rho,W')$ is stationary along $e_1$ and has a finite range of dependence $r$. There is $\varepsilon_1(r)>0$ such that $\mathbb P(W'\not\equiv0\text{ on }\{0\le x_1\le1\})\le\varepsilon_1(r)$ implies $T'(0,ne_1)/n\to1$ in $L^1$.
> 3. *(Large tubes.)* For every $u\in(0,\sigma_-/2]$, the tube $W=u\mathbf 1_{\{|x_\perp|\le R\}}$ binds once $R\ge R(u)$.

In part 1 nothing is assumed about the independence, stationarity or adaptedness of $\rho'-\rho$. This excludes a Harris-type instability, in which randomness of the line would create binding at every strength. Part 2 excludes a Lifshitz-type instability, in which rare strong stretches would do so.

*Proof of part 1.* Let $W=\varepsilon_0\mathbf 1_{\{r\le1\}}$. Enlarge $N_0$ so that $w_n>1$ for $n\ge N_0$. Then $W(w_n)=0$, so $f_W=0$ by Theorem 1. Since $T'\ge T^W$ and $T^W\le T$, the lower bound follows from $\mathbb E(T-T^W)(0,ne_1)=o(n)$.

For the upper bound fix $H\ge1$ and let $y=(0,2Hw_ne_2)$. By input 3, with probability at least $1-2e^{-H^2/C}$ the $T$-geodesic from $y$ to $y+ne_1$ stays within $Hw_n$ of its axis. It then avoids the unit tube, so $T'(y,y+ne_1)\le T(y,y+ne_1)$. On the complement, $T'(y,y+ne_1)\le2\sigma_+n$. Joining $0$ to $y$ and $y+ne_1$ to $ne_1$ costs at most $8H\sigma_+w_n=o(n)$. Let $n\to\infty$ and then $H\to\infty$. $\square$

*Proof of part 3.* Choose $n$ with $H_0w_n=R$. Then $W(H_0w_n)=u>C_0a(n)/n$ for large $R$, and Theorem 1(1) applies. $\square$

Part 2 is proved at the end of §2.6.

### 2.2 Power laws

> **Corollary 3.** Let $\theta>0$ and $A_\theta=\inf_{n\ge N_0}a(n)\,n^{-\kappa_\theta}$. There are $c,C>0$ depending on the model and $\theta$ such that
> $$f_\theta(u)=0\ \text{ for } u\le c\min(1,A_\theta^{1+\theta/2}),\qquad f_\theta(u)>0\ \text{ for } CA_\theta^{1+\theta/2}<u\le\sigma_-/2 .$$
> In particular $f_\theta(u)=0$ for some $u>0$ **if and only if** $a(n)\ge c'n^{\kappa_\theta}$ for some $c'>0$ and all $n\ge N_0$.

*Proof.* For $w_n\ge1$ the value $V_\theta(w_n)$ is comparable to $w_n^{-\theta}=(n\,a(n))^{-\theta/2}$, and the same holds for $V_\theta(H_0w_n)$. The inequality $u(n\,a(n))^{-\theta/2}\le\varepsilon a(n)/n$ is equivalent to $a(n)\ge(u/\varepsilon)^{2/(2+\theta)}n^{\kappa_\theta}$. Insert this in the two parts of Theorem 1. $\square$

Consequences:

- **For $\theta\ge2$ weak traps are delocalised, with no further input.** Here $\kappa_\theta\le0$, and $a(n)$ is bounded below for $n\ge N_0$, so $A_\theta>0$.
- **Weak traps are delocalised for $\theta\ge\frac{2098}{1149}\approx1.826$.** This uses the Lean growth bound, since $\kappa_\theta=\frac{50}{1099}$ at that value.
- **With the companion bound $\kappa_->4/73$, they are delocalised for $\theta\ge\frac{138}{77}\approx1.792$.**
- **Traps with $\theta\le1$ bind at every strength.** Indeed $\kappa_\theta\ge\frac13>\kappa_+$, so $A_\theta=0$.
- **There is a critical decay.** Let $\kappa_*=\liminf\log a(n)/\log n$ and $\theta_c=\frac{2(1-\kappa_*)}{1+\kappa_*}$. Weak traps are delocalised for $\theta>\theta_c$, and traps bind at every strength for $\theta<\theta_c$. The bounds above give $1<\theta_c<\frac{138}{77}$. The simulations in §6.4 suggest $\theta_c\approx1.25$.

### 2.3 Why this cannot give a new bound by itself

The uniform index $\kappa_-$ of the brief needs traps whose core follows the scale. For $\varepsilon>0$ and $n\ge1$ let
$$
W_n(r)=\varepsilon\,\frac{a(n)}n\Big(1+\frac{r^2}{w_n^2}\Big)^{-\theta/2}.
$$

> **Corollary 4.** Let $0<\theta<2$.
> 1. If for some $\varepsilon>0$ and $n_0$ all traps $W_n$, $n\ge n_0$, have zero free energy, then $a(N)/a(n)\ge c\,(N/n)^{\kappa_\theta}$ for all large $N\ge n$. In particular $\kappa_-\ge\kappa_\theta$.
> 2. Conversely, if $a(N)/a(n)\ge c\,(N/n)^{\kappa_\theta}$ for all large $N\ge n$, then for small $\varepsilon$ all $W_n$ with $n$ large have zero free energy.
>
> Hence $\kappa_->\frac15$ **if and only if** the traps $W_n$ are uniformly delocalised for some $\theta<\frac43$.

*Proof.* (1) For $N\ge n$, Theorem 1(1) applied to $W_n$ at scale $N$ gives $W_n(H_0w_N)\le C_0a(N)/N$. Since $w_N\ge c\,w_n$, this reads
$$c\,\varepsilon\,\frac{a(n)}n\Big(\frac{n\,a(n)}{N\,a(N)}\Big)^{\theta/2}\le C_0\frac{a(N)}N,$$
which rearranges to $(a(N)/a(n))^{1+\theta/2}\ge c'\varepsilon(N/n)^{1-\theta/2}$.

(2) Check the hypothesis of Theorem 1(2) at each scale $N\ge N_0$. For $N\ge n$ it reduces to the same inequality with $\varepsilon/\varepsilon_0$ in place of $c'\varepsilon$, which holds for small $\varepsilon$. For $N<n$ use $W_n\le\varepsilon a(n)/n\le C\varepsilon a(N)/N$, which follows from $\beta_1<1$. The last claim follows because $\kappa_\theta>\frac15$ exactly when $\theta<\frac43$. If $\kappa_->\frac15$, choose $\theta$ with $\frac15<\kappa_\theta<\kappa_-$ and apply (2). $\square$

**This is the obstruction, in proved form.** Weak delocalisation at $\theta$ is neither easier nor harder than the growth bound with exponent $\kappa_\theta$. Feeding a known growth bound into Theorem 1(2) and reading off Theorem 1(1) returns the same exponent. Any proof of uniform delocalisation at some $\theta<4/3$ has to contain an independent proof that $\kappa_->1/5$. For a single fixed trap the same holds with the pointwise exponent.

### 2.4 Planes and other static traps

The reasoning of Theorem 1(1) needs no monotonicity. Let $W:\mathbb R^2\to[0,\sigma_-/2]$ be upper semicontinuous, lower the density by $W(x_\perp)$, and define $f_W$ by (1.1). Write $\langle W\rangle_B$ for the average of $W$ over a disc $B$.

> **Proposition 5.** For every $n\ge N_0$ and $z\in\mathbb R^2$,
> $$f_W\ \ge\ \tfrac18\,\langle W\rangle_{B(z,H_0w_n)}-C\,\frac{a(n)}n .$$
> Consequently:
> 1. a planar defect $W=u\mathbf 1_{\{|x_\perp\cdot e|\le1\}}$ binds for every $u\in(0,\sigma_-/2]$;
> 2. let $F\subset\mathbb R^2$ be such that for every $r\ge1$ some disc of radius $r$ contains the unit neighbourhood of $F$ with density at least $c\,r^{-\theta}$. If $W=u\mathbf 1_{\{\mathrm{dist}(\cdot,F)\le1\}}$ does not bind for some $u>0$, then $a(n)\ge c'n^{\kappa_\theta}$.

For the plane, the average is of order $u/w_n$, and $w_n^{-1}\gg a(n)/n$ because $a(n)^3\ll n$. So planes always bind because $\kappa_+<1/3$. They carry no information about lower bounds. Sets of codimension $\theta$ lead to the same mark $\kappa_\theta$ as the power law.

### 2.5 Proof of Theorem 1(1) and Proposition 5

Fix $H_0$ so that the exceptional probability in input 3 is at most $\frac12$ at $H=H_0$. Let $\gamma_y$ be the $T$-geodesic from $(0,y)$ to $(n,y)$. It has length at least $n$, and with probability at least $\frac12$ it stays within $H_0w_n$ of its axis. Using $\gamma_y$ as a competitor for $T^W$ gives
$$
\mathbb E\,T^W\big((0,y),(n,y)\big)\le n+m(n)-\mathbb E\int_{\gamma_y}W\,ds .
$$
The limit in (1.1) is the same along all lines parallel to the axis, since moving the endpoints costs $O(|y|)$. Hence for every $y$,
$$
f_W\ \ge\ \frac1n\,\mathbb E\int_{\gamma_y}W\,ds-\frac{m(n)}n . \tag{2.1}
$$

*Theorem 1(1).* Take $y=0$. For a trap, the integral is at least $n\,W(H_0w_n)$ with probability $\frac12$. So $f_W\ge\frac12W(H_0w_n)-C\,a(n)/n$.

*Proposition 5.* By stationarity $\mathbb E\int_{\gamma_y}W\,ds=\mathbb E\int_{\gamma_0}W(x_\perp+y)\,ds$. Average (2.1) over $y\in B(z,2H_0w_n)$. If $|x_\perp|\le H_0w_n$, then $x_\perp+B(z,2H_0w_n)$ contains $B(z,H_0w_n)$. So the average of $W(x_\perp+y)$ over $y$ is at least $\frac14\langle W\rangle_{B(z,H_0w_n)}$. The factor $\frac12$ from the probability gives the claim. $\square$

### 2.6 Proof of Theorem 1(2)

**Idea.** At every scale, near-geodesics visit a thin tube around the axis only close to their two ends. This is Proposition 6. So passing from scale $\ell$ to scale $k\ell$ multiplies the largest collected reward by a bounded number, up to the maximum over $k$ blocks. The fluctuations grow by a power of $k$. A reward that starts small compared with the fluctuations therefore stays small.

> **Proposition 6 (avoidance).** For every $k\ge4$ and $\xi>0$ there are $\delta\in(0,1]$ and $\ell_0$ such that for every $\ell\ge\ell_0$, with probability at least $1-\xi$, the following holds. Whenever $p,q,z$ lie in $\{0\le x_1\le\ell,\ |x_\perp|\le\delta w_\ell\}$ and
> $$T(p,z)+T(z,q)\le T(p,q)+\delta\,a(\ell),$$
> then $|z_1-p_1|\le\ell/k$ or $|z_1-q_1|\le\ell/k$.

This is proved in §3. We now deduce the theorem.

**Notation.** Let $\Lambda=2\sigma_+/\sigma_-\ge2$. Since $\rho_W$ is lower semicontinuous with values in $[\sigma_-/2,\sigma_+]$, $T^W$-geodesics exist, and their length is at most $\Lambda|p-q|$. For an interval $I$ of length $\ell$ put
$$
\mathcal T_I=I\times\{|x_\perp|\le\delta w_\ell\},\qquad
R_I=\max\Big\{\int_{\gamma\cap\mathcal T_I}W\,ds:\ \gamma\text{ a }T^W\text{-geodesic with both endpoints in }\mathcal T_I\Big\}.
$$
We only use $\ell$ so large that $2\delta w_\ell\le\ell$. Then two points of $\mathcal T_I$ are at distance at most $2\ell$. Three facts follow.

- (F1) Every $T^W$-geodesic, whatever its endpoints, collects at most $R_I$ inside $\mathcal T_I$. To see this, restrict it to the part between its first and last visit to $\mathcal T_I$.
- (F2) $0\le R_I\le2\Lambda W(0)\ell$, and the law of $R_I$ depends only on $\ell$. The variable $R_I$ is determined by the density within distance $2\Lambda\ell$ of $\mathcal T_I$, because a path leaving that region has $T^W$-cost at least $2\sigma_+\ell\ge\sigma_+|p-q|$. So for consecutive intervals $I_1,I_2,\dots$ of length $\ell$, the variables $R_{I_i}$ with indices in one residue class modulo $M_0=\lceil4\Lambda\rceil+3$ are independent.
- (F3) If $\gamma$ is a $T^W$-geodesic from $p$ to $q$, then its $T$-cost is $T(\gamma)=T^W(p,q)+\int_\gamma W\,ds$. Since $T^W\le T\le T(\gamma)$ between $p$ and $q$, this gives $T(\gamma)\le T(p,q)+\int_\gamma W\,ds$ and $T^W(p,q)\ge T(p,q)-\int_\gamma W\,ds$.

**One step.** Let $\ell'=k\ell$, let $I'=I_1\cup\dots\cup I_k$ be a union of consecutive intervals of length $\ell$, and put $E_\ell=2\Lambda\ell'W(\delta w_\ell)$. Let $\gamma$ be a $T^W$-geodesic with endpoints $p,q\in\mathcal T_{I'}$. Its length is at most $2\Lambda\ell'$. So it lies over at most $4\Lambda k$ intervals of the grid extending $I_1,\dots,I_k$. Let $\mathcal J$ be this fixed set of intervals. Outside the thin tubes $\mathcal T_{I_i}$ the trap is at most $W(\delta w_\ell)$. By (F1),
$$
\int_\gamma W\,ds\le\sum_{i\in\mathcal J}R_{I_i}+E_\ell,\qquad
R_{I'}\le\sum_{i=1}^kR_{I_i}+E_\ell. \tag{2.2}
$$
Let $\mathcal G$ be the event that $\sum_{i\in\mathcal J}R_{I_i}+E_\ell\le\delta\,a(\ell')$ and that the conclusion of Proposition 6 holds at scale $\ell'$ over $I'$. On $\mathcal G$, (F3) gives $T(p,z)+T(z,q)\le T(p,q)+\delta a(\ell')$ for every $z\in\gamma$. So the part of $\gamma$ inside $\mathcal T_{I'}$ lies over points within $\ell$ of $p_1$ or $q_1$. These points meet at most 8 of the intervals $I_i$. Therefore
$$
R_{I'}\le8\max_{i\le k}R_{I_i}+E_\ell\qquad\text{on }\mathcal G. \tag{2.3}
$$

**Choice of constants.** Let $\tau=\sup_{\ell\ge N_0}a(\ell)/a(k\ell)$, so that $\tau\le C\,k^{-\beta_0}$. Choose in this order:

1. $k\ge4$ with $8\tau\le1$, $2M_0\tau\le1$ and $(2k)^{8\tau}\le\frac54$. This is possible because $k^{-\beta_0}\log k\to0$.
2. $\eta=2^{-2\tau k}/16$, and then $\delta$ and $\ell_0$ from Proposition 6 with this $k$ and $\xi=\eta$.
3. $\varepsilon'>0$ with $8\Lambda k\tau\,\varepsilon'/\delta\le\eta$ and $\varepsilon'\le c_1/(8\Lambda)$, where $c_1$ is from input 2.
4. $\varepsilon_0>0$ with $2\Lambda\varepsilon_0\ell_0\le\varepsilon'a(\ell_0)\log2$, and such that for all $\ell\ge\ell_0$
$$E_\ell\le\min\big(\tfrac\delta2,\tfrac{\varepsilon'}{10}\big)a(\ell')\qquad\text{and}\qquad \Lambda\ell\,W(\delta w_\ell)\le\varepsilon'a(\ell).$$

For item 4 we need $W(\delta w_\ell)\le C_\delta\,\varepsilon_0\,a(\ell)/\ell$. After enlarging $\ell_0$, continuity gives $n\ge N_0$ with $w_n=\delta w_\ell$, that is, $n\,a(n)=\delta^2\ell\,a(\ell)$. The hypothesis gives $W(\delta w_\ell)\le\varepsilon_0a(n)/n=\varepsilon_0\,\delta^2\ell a(\ell)/n^2$. If $n\le\ell$ then $a(n)\le C\,a(\ell)$, so $n\ge c\,\delta^2\ell$. In either case $W(\delta w_\ell)\le C\delta^{-2}\varepsilon_0\,a(\ell)/\ell$.

**Induction.** *Claim:* $\|R_I\|_{\psi_1}\le\varepsilon'a(\ell)$ for all $\ell=\ell_0k^j$, $j\ge0$. For $j=0$ this follows from (F2) and item 4. Suppose it holds at $\ell$, and put $\lambda=\varepsilon'a(\ell)$, $\lambda'=\varepsilon'a(\ell')$, so that $\lambda\le\tau\lambda'$ and $E_\ell\le\lambda'/10$.

*On $\mathcal G$.* By (2.3), Jensen's inequality and $8\tau\le1$,
$$
\mathbb E\big[e^{R_{I'}/\lambda'};\mathcal G\big]\le e^{1/10}\,\mathbb E\Big(\max_{i\le k}e^{R_{I_i}/\lambda}\Big)^{8\tau}\le e^{1/10}(2k)^{8\tau}\le\tfrac54e^{1/10}.
$$

*Off $\mathcal G$.* Since $\mathbb E R_{I_i}\le\lambda$ and $E_\ell\le\frac\delta2a(\ell')$, Markov's inequality gives
$$\mathbb P(\mathcal G^c)\le\eta+\frac{2\cdot4\Lambda k\,\varepsilon'a(\ell)}{\delta\,a(\ell')}\le2\eta=\tfrac18\,2^{-2\tau k}.$$
Apply Hölder's inequality over the $M_0$ residue classes, then independence, then $2M_0\tau\le1$. This gives $\mathbb E\,e^{2\sum_{i\le k}R_{I_i}/\lambda'}\le2^{2\tau k}$. By (2.2) and Cauchy–Schwarz,
$$
\mathbb E\big[e^{R_{I'}/\lambda'};\mathcal G^c\big]\le e^{1/10}\,\mathbb P(\mathcal G^c)^{1/2}\,2^{\tau k}\le e^{1/10}\,8^{-1/2}.
$$
The two parts add up to at most $e^{1/10}(1.25+0.354)<1.78<2$. This proves the claim.

**Conclusion.** Let $\ell=\ell_0k^j$ and let $\gamma$ be the $T^W$-geodesic from $0$ to $\ell e_1$. Its length is at most $\Lambda\ell$, so it lies over at most $\Lambda+3\le3\Lambda$ intervals of length $\ell$. As in (2.2),
$$
\mathbb E\int_\gamma W\,ds\le3\Lambda\,\varepsilon'a(\ell)+\Lambda\ell\,W(\delta w_\ell)\le4\Lambda\,\varepsilon'a(\ell). \tag{2.4}
$$
By (F3) and input 2,
$$
\mathbb E\,T^W(0,\ell e_1)\ \ge\ \ell+m(\ell)-4\Lambda\varepsilon'a(\ell)\ \ge\ \ell+\big(c_1-4\Lambda\varepsilon'\big)a(\ell)\ >\ \ell .
$$
Letting $j\to\infty$ in (1.1) gives $f_W\le0$, and so $f_W=0$. $\square$

*Measurability.* Limits of $T^W$-geodesics are $T^W$-geodesics, and their arc-length measures converge, because $\rho_W$ is lower semicontinuous and bounded below. So the maximum in $R_I$ is attained, and $R_I$ is measurable for the completed $\sigma$-algebra by the projection theorem.

**Proof of Corollary 2(2).** Run the same recursion with the random $W'$ in place of $W$. Here $E_\ell=0$, since $W'$ vanishes outside the unit tube. Facts (F1)–(F3) hold as before, with $M_0$ enlarged to allow for the range $r\le\ell_0$. Only the first step changes. One has $R_I\le\Lambda\sigma_-\ell_0$, and $R_I=0$ unless $W'\not\equiv0$ within distance $2\Lambda\ell_0$ of $I$, which has probability at most $C\ell_0\varepsilon_1$. So $\|R_I\|_{\psi_1}\le\varepsilon'a(\ell_0)$ once $\varepsilon_1$ is small. $\square$

**Remark (contacts).** For the unit tube the argument also controls the time spent at the defect. Put $c_\ell=\|R_I\|_{\psi_1}$ and use $\lambda'=B\,c_\ell$ with $B=C\log k$ in the induction step. The good part is still at most $\frac54$, and the bad part is small once $\xi$ and $\varepsilon'$ are small in terms of $k$. So $c_{k\ell}\le C(\log k)\,c_\ell$. Taking $k$ large shows the following. For every $\varepsilon>0$ there is $u(\varepsilon)>0$ such that for $u\le u(\varepsilon)$ the $T^W$-geodesic from $0$ to $ne_1$ spends in expectation at most $C_\varepsilon n^\varepsilon$ in the tube.

---

## 3. Geodesics avoid the axis

Proposition 6 is proved by compactness. If it failed at larger and larger scales, some limit field $D\in\mathcal R$ would have a geodesic that starts on the axis, ends on the axis, and returns to it in between. Lemma 10 excludes this. The reason is dimension. Only finitely many distinct geodesics cross the middle of a time interval, and each has a range of dimension less than 2. A prescribed point of the plane is almost surely missed by all of them.

### 3.1 Estimates in the limit fields

> **Lemma 7.** For $D\in\mathcal R$ there is a random variable $U$ with $\mathbb P(U>\lambda)\le Ce^{-c\lambda}$, uniformly over $\mathcal R$, such that for all $0\le s<t\le1$ and $x,y\in\mathbb R^2$
> $$|S_{s,t}(x,y)|\le U\,a_D(t-s)\Big(1+\log\frac1{t-s}+\log(2+|x|+|y|)\Big).$$
> Moreover:
> 1. a path on $[0,1]$ with endpoints in $B(0,R)$ and action at most $A$ has positions, $\frac12$-Hölder seminorm and actions on all subintervals bounded by a constant $C(R,A,U)$, which is uniform over $\mathcal R$;
> 2. there is a fixed $\zeta'>\frac12$ such that geodesics on $[0,1]$ with endpoints in $B(0,R)$ are $\zeta'$-Hölder with constant $C(R,U)$. In particular their ranges have zero area.

*Proof.* By (b) and (c) in §1.2, $\|S_{s,t}(x,y)\|_{\psi_1}\le C\,a_D(t-s)$ for each fixed pair of points.

*Step 1: long time gaps.* Let $t-s\ge\frac14$ and $|x|,|y|\le2$. For $i\ge0$ let $t_i$ be the largest multiple of $2^{-i-5}$ with $t-t_i\ge2^{-i-5}$, and let $y_i$ be a point of $2^{-i}\mathbb Z^2$ nearest to $y$. Then $2^{-i-6}\le t_{i+1}-t_i\le2^{-i-4}$ and $|y_{i+1}-y_i|\le2^{1-i}$. The kinetic cost of the step from $(t_i,y_i)$ to $(t_{i+1},y_{i+1})$ is at most $2^{7-i}$. There are at most $C2^{3i}$ possible steps. The maximum of $|S|$ over them has $\psi_1$-norm at most $C(1+i)\,a_D(2^{-i})\le C(1+i)2^{-\beta_0i}$. These bounds are summable. By composition, and by continuity of $D$ as $(t_i,y_i)\to(t,y)$, we get an upper bound for $D_{t_0,t}(y_0,y)$ with bounded $\psi_1$-norm, simultaneously in $(t,y)$. Treat the starting point in the same way. There are finitely many choices for the middle step, whose duration is at least $\frac18$. This bounds $D_{s,t}(x,y)$ from above. The lower bound follows from
$$D_{-1,2}(0,0)\le D_{-1,s}(0,x)+D_{s,t}(x,y)+D_{t,2}(y,0).$$

*Step 2: all pairs.* Apply Step 1 to the fields shifted by the affine functions $b$ with $b(0),b(1)\in\mathbb Z^2$, and to the rescaled fields $D^{[\ell]}$ on the windows $[a,a+\ell]$ with $\ell=2^{-j}$ and $a\in\frac\ell2\mathbb Z\cap[0,1]$. Each application gives a variable with bounded $\psi_1$-norm. The number of triples $(j,a,b)$ with $1+j+\log(2+|b(0)|+|b(1)|)\le r$ is at most $Ce^{Cr}$. So the supremum of these variables divided by $1+j+\log(2+|b(0)|+|b(1)|)$ has an exponential tail. Every pair of points with $t-s\in(0,1]$ is covered by some triple with $\ell\le4(t-s)$. Finally $\log(1/w_D(\ell))\le C(1+j)$.

*Part 1.* Let $|X_r|=\varrho$ with $r\in(0,1)$. Splitting at $r$ gives
$$A\ge2(\varrho-R)_+^2-CU\big(1+\log(2+R+\varrho)\big),$$
which bounds $\varrho$. The actions on $[0,s]$ and $[t,1]$ are then bounded below, so the action on $[s,t]$ is bounded above. This bounds $|X_t-X_s|^2/(2(t-s))$.

*Part 2.* Let $X$ be a geodesic and let $r$ be the midpoint of $[s,s+\tau]$. Compare the cost of $[s,s+\tau]$ with the sum of the costs of its two halves. The kinetic parts differ by $\frac2\tau\big|X_r-\frac12(X_s+X_{s+\tau})\big|^2$, so
$$
\Big|X_r-\tfrac12(X_s+X_{s+\tau})\Big|^2\le C(R,U)\,\tau^{1+\beta_0}\Big(1+\log\frac1\tau\Big)\le C(R,U)\,\tau^{2\zeta'}
$$
for any fixed $\zeta'\in\big(\frac12,\frac{1+\beta_0}2\big)$. So the largest increment $\Delta_j$ over dyadic intervals of length $2^{-j}$ satisfies $\Delta_{j+1}\le\frac12\Delta_j+C2^{-\zeta'j}$, and hence $\Delta_j\le C2^{-\zeta'j}$. This is the Hölder bound. The range of $X$ is covered by $N$ discs of radius $CN^{-\zeta'}$, whose total area is at most $CN^{1-2\zeta'}\to0$. $\square$

### 3.2 Nearby paths meet, and geodesics have no interior bubbles

> **Lemma 8 (separation).** Let $D\in\mathcal R$, let $J$ be a compact interval with rational endpoints and let $M<\infty$. Almost surely there is $\delta>0$ such that any two paths on $J$ with positions and actions at most $M$ and uniform distance at most $\delta$ meet in $J$.

*Proof.* Let $\mathcal E_\delta$ be the event that there are two such paths with disjoint graphs. By pair comparison, $\mathbb P(\mathcal E_\delta)\le\mathbb P(\mathcal E'_\delta)$. Here $\mathcal E'_\delta$ is the event that two independent copies $D,D'$ have paths $X$ and $X'$, one in each, with positions and actions at most $M$ and uniform distance at most $\delta$. As $\delta\to0$, compactness (Lemma 7(1)) and lower semicontinuity of the action show the following. The events $\mathcal E'_\delta$ decrease to the event that a *single* path has action at most $M$ in both fields. Proposition A.4 in the appendix shows that this event has probability zero. So $\mathbb P(\mathcal E_\delta)\to0$. $\square$

> **Lemma 9 (no interior bubbles).** Let $D\in\mathcal R$. Almost surely, if two geodesics on $[0,1]$ meet at times $r_1<r_2$ in $(0,1)$, then they coincide on $[r_1,r_2]$.

*Proof.* The argument is that of *Midpoints*, §3.1. If the claim fails for $X$ and $Y$, replace $X$ on $[r_1,r_2]$ by $Y$. The result is a geodesic with the endpoints of $X$. So there are two geodesics that agree outside $[r_1,r_2]$ and differ at some rational time in between. It therefore suffices to show $\mathbb P(\mathfrak B)=0$ for each of countably many events $\mathfrak B=\mathfrak B(t,I_1,I_2,i)$. Here $t$ is rational, $I_1\subset(0,t)$ and $I_2\subset(t,1)$ are nontrivial compact rational intervals, $i\in\{1,2\}$, and $\mathfrak B$ is the event that two geodesics on $[0,1]$ agree on $I_1\cup I_2$ and have different $i$-th coordinates at time $t$.

For $\vartheta\in\mathbb R$ let $b_\vartheta$ be the path that is linear on $[0,t]$ and on $[t,1]$, zero at times $0$ and $1$, and equal to $\vartheta e_i$ at time $t$. Shear invariance on the two slabs gives a field $D^\vartheta$ with the same law as $D$ in which $X+b_\vartheta$ has action
$$
A_D(X;[0,1])+\vartheta\lambda X^{(i)}_t+(\text{terms depending only on }\vartheta,X_0,X_1),\qquad \lambda=\tfrac1t+\tfrac1{1-t}.
$$
So $D^\vartheta\in\mathfrak B$ if and only if there are two paths $X^\vartheta,Y^\vartheta$ with the following properties. They agree on $I_1\cup I_2$, they differ in the $i$-th coordinate at $t$, and each minimises $A_D(\cdot)+\vartheta\lambda(\cdot)_t^{(i)}$ among paths with its own endpoints. By Fubini it is enough to show that almost surely the set $\Theta$ of such $\vartheta$ is countable, since then
$$\mathbb P(\mathfrak B)=\int_0^1\mathbb P(D^\vartheta\in\mathfrak B)\,d\vartheta=\mathbb E\,\big|\Theta\cap[0,1]\big|=0 .$$

Fix one such pair for each $\vartheta\in\Theta$. Divide $\Theta$ into countably many classes as follows. First fix an integer bound $M$ on the positions and actions of $X^\vartheta$ on $I_1$ and $I_2$. Then require that the paths $X^\vartheta$ of one class are within the $\delta$ of Lemma 8 of each other on $I_1$ and on $I_2$. This needs only countably many classes, because spaces of continuous functions are separable. Let $\vartheta<\vartheta'$ belong to one class. By Lemma 8, $X^\vartheta$ and $X^{\vartheta'}$ meet at some $r_1\in I_1$ and some $r_2\in I_2$. All four paths pass through these two points. Take $P\in\{X^\vartheta,Y^\vartheta\}$ and $P'\in\{X^{\vartheta'},Y^{\vartheta'}\}$. Each can be used on $[r_1,r_2]$ as a competitor for the other. Adding the two inequalities gives
$$(\vartheta'-\vartheta)\,\lambda\,\big(P'^{(i)}_t-P^{(i)}_t\big)\le0 .$$
So the open interval between the $i$-th coordinates of $X^{\vartheta'}_t$ and $Y^{\vartheta'}_t$ lies to the left of the corresponding interval for $\vartheta$. These intervals are nonempty and disjoint, so each class is countable. $\square$

### 3.3 The axis is polar

> **Lemma 10.** Let $D\in\mathcal R$, $R<\infty$ and $0<a<b<1$. Almost surely the geodesics on $[0,1]$ with both endpoints in $B(0,R)$ have only finitely many distinct restrictions to $[a,b]$, and none of them passes through $0$ at a time in $[a,b]$.

*Proof.* Choose compact rational intervals $J_1\subset(0,a)$ and $J_2\subset(b,1)$. By Lemma 7(1) all the geodesics in question have positions and actions on $J_1$ and $J_2$ bounded by a random integer $M$, and they are equicontinuous. So their restrictions to $J_1$ and to $J_2$ are covered by finitely many balls of diameter less than the $\delta$ of Lemma 8. Two geodesics in the same pair of balls meet in $J_1$ and in $J_2$. By Lemma 9 they coincide on $[a,b]$. This proves finiteness.

By Lemma 7(2), the set $\mathcal Z\subset\mathbb R^2$ of all positions at times in $[a,b]$ of geodesics with endpoints in $B(0,R+1)$ has zero area almost surely. Let $H_z$ be the event that some geodesic with endpoints in $B(z,R)$ passes through $z$ at a time in $[a,b]$. By translation invariance $\mathbb P(H_z)=\mathbb P(H_0)$. For $|z|\le1$, $H_z$ implies $z\in\mathcal Z$. Therefore $\pi\,\mathbb P(H_0)=\int_{|z|\le1}\mathbb P(H_z)\,dz\le\mathbb E|\mathcal Z|=0$. $\square$

### 3.4 Proof of Proposition 6

Suppose the proposition fails for some $k$ and $\xi$. Then there are $\delta_j\to0$ and $\ell_j\to\infty$ such that, with probability more than $\xi$, there are $p,q,z$ as in the statement at scale $\ell=\ell_j$ with $\delta=\delta_j$, but with $|z_1-p_1|>\ell/k$ and $|z_1-q_1|>\ell/k$. By symmetry of $T$ we may take $p_1\le q_1$.

*The point $z$ lies between $p$ and $q$.* By input 2 and a union bound over lattice points, with probability tending to 1 we have $\big|T(x,y)-|x-y|\big|\le\ell^{1/2}$ for all $x,y$ in $[0,\ell]\times\{|x_\perp|\le w_\ell\}$. If $z_1<p_1-\ell/k$ or $z_1>q_1+\ell/k$, then
$$T(p,z)+T(z,q)-T(p,q)\ge\frac{2\ell}k-2\delta w_\ell-3\ell^{1/2}>\delta\,a(\ell),$$
a contradiction. So $p_1+\ell/k<z_1<q_1-\ell/k$.

*Passage to the limit.* In rescaled coordinates we have times $0\le s<r<t\le1$ with $r-s,\,t-r\ge\frac1k$ and points $x,z,y$ with norms at most $\delta_j$ such that $D_{s,r}(x,z)+D_{r,t}(z,y)-D_{s,t}(x,y)\le\delta_j$ for the rescaled passage times. For fixed $\eta>0$, the minimum of this expression over the compact set of all such times and all points of norm at most $\eta$ is a continuous functional for locally uniform convergence. Along a subsequence the fields converge to some $D\in\mathcal R$. By the portmanteau theorem, with probability at least $\xi$ the minimum vanishes for $D$. Now let $\eta\to0$ and use compactness. With probability at least $\xi$ there are $s,r,t$ with $r-s,\,t-r\ge\frac1k$ and
$$
D_{s,r}(0,0)+D_{r,t}(0,0)=D_{s,t}(0,0).
$$
Concatenating geodesics gives a geodesic on $[s,t]$ from $0$ to $0$ through $0$ at time $r$. Restrict it to an interval $[s',t']\subset[s,t]$ with rational endpoints within $\frac1{4k}$ of $s$ and $t$. The new endpoints lie in $B(0,R)$ for some random integer $R$. Lemma 10, applied on $[s',t']$ after rescaling, excludes this almost surely for all rational $s',t'$ and all integers $R$. This contradiction proves Proposition 6. $\square$

### 3.5 Remarks

**Where the dimension enters.** Only in the last step. Geodesic ranges have dimension at most $1/\zeta<2$, so they have zero area. In $d_\perp=1$ a geodesic has a range of positive length and does visit the axis. Lemma 10 is then false. This agrees with the theorem of Basu, Sidoravicius and Sly that every slow bond, however weak, changes the speed in 1+1 dimensions.

**Why rare regions do not help.** Rare favourable stretches of the axis do exist. To use one, a geodesic must return to the axis. By Proposition 6, away from the ends of the trip a return at scale $\ell$ costs at least $\delta a(\ell)$ with high probability, which is a power of $\ell$. The recursion of §2.6 shows that a reward which starts small stays a small multiple of $a(\ell)$ at every scale. So returns do not pay. In 1+1 dimensions a geodesic returns to the axis at no cost on a positive fraction of scales, and the reward accumulates.

**A quantitative version.** The proof of Proposition 6 uses compactness and gives no rate. The manuscript *Midpoints* (corollary labelled `slack`) has one for the limit fields. In units of the total length, the probability that a path with excess of order $a_D(h)$ comes within about $w_D(h)$ of a prescribed point at a fixed interior time is at most $C_\varepsilon h^{-\varepsilon}w_D(h)^2$. I did not use this, so that the proof rests only on Lean-checked inputs.

---

## 4. The exact size of the response

Corollary 3 describes which weak traps bind. The next statement gives the size of the free energy when they do. It shows that the family of weak power-law traps contains exactly the information in the function $a(\cdot)$, and nothing more. For $0<\theta<2$ put
$$
g_\theta(n)=w_n^\theta\,\frac{a(n)}n .
$$

> **Proposition 11.** Let $0<\theta<2$.
> 1. *(A bound on the free energy gives growth.)* If $f_\theta(u)\le Cu^p$ for all small $u$, with some $p>\frac2{2-\theta}$, then
> $$a(n)\ge c\,n^{\kappa_{\theta'}}\quad(n\ge N_0),\qquad \theta'=\frac{\theta p}{p-1}<2 .$$
> 2. *(Weak-coupling free energy.)* Suppose $\kappa_\theta>\kappa_+$, which holds for all $\theta\le1$. For small $u>0$ let $\ell_u$ solve $g_\theta(\ell_u)=u$. Then
> $$c\,\frac{a(\ell_u)}{\ell_u}\ \le\ f_\theta(u)\ \le\ C\,\frac{a(\ell_u)}{\ell_u}.$$

Letting $p\to\infty$ in part 1 recovers the case $f_\theta(u)=0$. For $\theta=1$ one has $\theta'=\frac p{p-1}$, so
$$
p>2\ \Rightarrow\ \text{a power lower bound},\qquad p>\tfrac{138}{61}\approx2.262\ \Rightarrow\ \text{better than }\tfrac4{73},\qquad p>4\ \Rightarrow\ \text{better than }\tfrac15 .
$$
The conclusions are for the pointwise lower exponent $\liminf\log a(n)/\log n$. If $a(n)=n^\kappa$, part 2 gives $f_1(u)\asymp u^p$ with $p=\frac{2(1-\kappa)}{1-3\kappa}$. For $\kappa\approx0.24$ this is $p\approx5.4$. So the true free energy at $\theta=1$ is far smaller than what part 1 needs.

*Proof of part 1.* By (2.1) with $y=0$, $f_\theta(u)\ge c_2u\,w_n^{-\theta}-C_2\,a(n)/n$ for $n\ge N_0$. Take $u_n=\frac{2C_2}{c_2}g_\theta(n)$, so that $f_\theta(u_n)\ge C_2\,a(n)/n$. If $u_n$ is not small, then $g_\theta(n)\ge c$, which gives the stronger bound $a(n)\ge c\,n^{\kappa_\theta}$. Otherwise the hypothesis gives $g_\theta(n)^p\ge c\,a(n)/n$. This says $w_n^{\theta p}\ge c\,(n/a(n))^{p-1}$, that is, $(n\,a(n))^{\theta'/2}\ge c\,n/a(n)$. Solving for $a(n)$ gives the claim.

*Proof of part 2.* Since $\kappa_\theta>\kappa_+$, the function $g_\theta$ decays at least like a negative power, and at most like a power. So $\ell_u$ is determined up to constant factors. *Lower bound:* take $n=K\ell_u$ with a large constant $K$, so that $c_2uw_n^{-\theta}\ge2C_2a(n)/n$. *Upper bound:* the hypothesis $W(w_n)\le\varepsilon_0a(n)/n$ of Theorem 1(2) holds for $N_0\le n\le c\,\ell_u$. So the induction of §2.6 runs up to some scale $\ell=\ell_j\asymp\ell_u$, and there $\|R_I\|_{\psi_1}\le\varepsilon'a(\ell)$. A $T^W$-geodesic from $0$ to $N\ell e_1$ lies over at most $3\Lambda N$ blocks of length $\ell$. As in (2.2), it collects in expectation at most $3\Lambda N\varepsilon'a(\ell)+\Lambda N\ell\,W(\delta w_\ell)\le CN\,a(\ell)$. By (F3), $\mathbb E\,T^W(0,N\ell e_1)\ge N\ell-CN\,a(\ell)$. Let $N\to\infty$. $\square$

**The cost of confinement.** The same quantities can be read off without any trap. For $D\in\mathcal R$ let $c_D(R)$ be the time constant of $D$ for paths confined to $B(0,R)$. The value for free paths is zero.

> **Proposition 12.** Uniformly over $\mathcal R$ and $R>0$, $c_D(R)\asymp a_D(\ell)/\ell=R^2/\ell^2$, where $w_D(\ell)=R$. Consequently, for $0\le\kappa<1$, one has $a_D(t)\ge c\,t^\kappa$ for all $t\ge1$ if and only if $c_D(R)\ge c'R^{-2(1-\kappa)/(1+\kappa)}$ for all $R\ge1$.

*Proof.* By rescaling it suffices to show $c_D(1)\asymp1$ uniformly over $\mathcal R$.

*Upper bound.* It is enough to bound the expected cost of the best path from $0$ to $0$ on $[0,1]$ inside $B(0,1)$. Let $i$ be the first integer such that all $2^i$ geodesics from $0$ to $0$ over the dyadic intervals of length $2^{-i}$ stay in $B(0,1)$. By Lemma 7 in rescaled units, $\mathbb P(i>j)\le2^jC\exp(-c2^{cj})$. On $\{i=j\}$ concatenate these geodesics. The cost is at most the sum of $2^j$ terms with bounded second moments. Summation over $j$ gives a bounded expectation.

*Lower bound.* Let $h(s)$ be the expected minimal action on $[0,s]$ of paths in $B(0,1)$ with free endpoints. This is superadditive in $s$. Connecting to $0$ over unit intervals at both ends gives $h(s)\ge m_D(s+2)-C\ge c\,s^{\beta_0}-C$. So $h(s_0)\ge1$ for some $s_0$ that is uniform over $\mathcal R$, and $c_D(1)\ge h(s_0)/s_0$.

The equivalence follows by solving $R^2=\ell\,a_D(\ell)$ for $\ell$. $\square$

So a power trap $R^{-\theta}$ competes with a confinement cost $R^{-2(1-\kappa)/(1+\kappa)}$, and the two exponents agree at $\kappa=\kappa_\theta$. The tube simulations in §6.4 measure $c_D(R)$ directly.

**Directed polymers of class S.** Track 311 works with directed polymers in Gaussian noise that is white in time. The recursion of §2.6 applies there too, with exact independence of time slabs in place of (F2). It then needs the limit facts (a)–(e) of §1.2 for the scaling limits of that model. The archive proves these for isotropic FPP, and I have not checked them for class S. So for class S the statements here are conditional on those facts and on assumption (A6) of Track 311. Theorem 1 for the isotropic model has no such condition.

---

## 5. Attempts at a non-circular bound

### 5.1 The weakest useful target

By Proposition 11, delocalisation is not needed. At $\theta=1$ the trap always binds, and any free-energy bound
$$
f_1(u)\le C\,u^{p}\quad\text{for small }u,\qquad p>\tfrac{138}{61}\approx2.262, \tag{5.1}
$$
would improve on $4/73$. The exponent $p=2$ corresponds to $\kappa\ge0$. So the question is whether one can beat a quadratic bound by a definite power, without using a lower bound on $a(\cdot)$. I found no argument that does this. The attempts are recorded below.

### 5.2 Change of measure stops below the quadratic order

In the directed Gaussian model (class S) with $1<\theta<2$, the profile $V_\theta$ is square integrable on $\mathbb R^2$. The reward $uV_\theta$ is then a Cameron–Martin shift of the noise with energy at most $Cu^2t$ up to time $t$. Let $T^0_t$ and $T^u_t$ be the passage values without and with the reward. Cauchy–Schwarz for the density gives
$$
\mathbb E\,T^0_t-\mathbb E\,T^u_t\ \le\ a(t)\,\sqrt{e^{Cu^2t}-1}. \tag{5.2}
$$
So the gain is at most of order $a(t)$ up to time $u^{-2}$. Cutting a long trip into blocks of this length suggests $f_\theta(u)\lesssim u^2a(u^{-2})$, up to logarithms. For $a(n)=n^\kappa$ this is $u^{2-2\kappa}$. The power is at most 2, while Proposition 11 needs more than $\frac2{2-\theta}>2$.

The loss has a clear source. The energy of the shift is computed along the whole line, whereas a geodesic collects only the reward it actually visits. This is the volume cap (Tier 1, Track 278) in the language of traps. The Poincaré and fractional-moment variants that I tried use the same second-moment information and give the same power.

### 5.3 Modified probes

| Probe | Outcome |
|---|---|
| Convexity of $f_\theta$ in $u$ | Gives $f_\theta(u)\le(u/u_0)f_\theta(u_0)$, that is, only $p=1$. |
| Averaging over the position of the trap | Replaces the trap by its mean over a disc, as in Proposition 5. The result is the volume cap $\kappa\ge0$. |
| Oscillating or random-sign line, amplitude $\le\varepsilon_0$ | Never binds (Corollary 2(1)). With profile $uV_\theta$, second-order gain acts like a trap with profile $u^2V_\theta^2$ (heuristic). The mark moves to $\kappa_{2\theta}$ and is again tied to growth. |
| Sparse strong defects | Never bind when rare enough (Corollary 2(2)). |
| Traps on fractal or Cantor sets of codimension $\theta$ | Same mark $\kappa_\theta$ (Proposition 5(2)). |
| Planes | Always bind (Proposition 5(1)). This uses only $\kappa_+<1/3$. |
| Several half-planes meeting along the axis | A path bound to one page behaves like a 1+1-dimensional polymer (heuristic). Its binding to the spine carries no information on $\kappa$ in 2+1 dimensions. |
| Moving trap, centre path with roughness exponent $\frac{1+\kappa'}2$ | Following the centre costs $\tau^{\kappa'}$ at scale $\tau$. The criterion then involves $\max(\kappa,\kappa')$ (heuristic). |
| Hierarchical (diamond) reference model | With $b$ segments in series and $k$ parallel branches, the linearised defect recursion has multiplier $(b/k)\,b^{-\kappa}$ relative to the fluctuations. Here $\kappa$ is again an input, and I know of no comparison with $\mathbb R^3$. |
| Trap adapted to the past | Equivalent to the collision programme. See §5.4. |

### 5.4 Adapted traps are the collision programme

The one probe that does not see a fixed line is a trap placed at a prediction $c_s$ of the geodesic, computed from the environment before time $s$. In the directed Gaussian model, let $\gamma$ be the geodesic of length $t$. The Clark–Ocone formula gives
$$
a(t)^2\ \ge\ c\int_0^t\mathbb P\big(|\gamma_s-c_s|\le1\big)^2\,ds .
$$
If the prediction succeeds with probability at least $w(t)^{-D'}$ at a positive fraction of times, and $a(t)=t^\kappa$, then
$$
\kappa\ \ge\ \frac{1-D'}{2+D'} .
$$
The thresholds are $D'<\frac12$ for $\frac15$ and $D'<\frac{65}{77}$ for $\frac4{73}$. The success probability of any prediction is at most the square root of the collision probability of the forecast, so $D'\ge D_2/2$ in the notation of the brief. Hence this criterion is a special case of the collision law in §2 of the brief (Track 177, Theorem 10.1). An adapted trap leads back to the archive's collision and forecast questions, with their known barriers. It is not a new route.

### 5.5 The three filters

No proof of $\kappa_->1/5$ is claimed here. As consistency checks:

- **(a) 3+1 dimensions.** If $\kappa(3)\approx0.186<\frac15$, the analogue of Theorem 1(1) says that the trap with $\theta=\frac43$ binds there. So any proof of delocalisation at some $\theta\le\frac43$ must use $d_\perp=2$. The proof of Theorem 1(2) uses $d_\perp=2$ only through the inequality $1/\zeta<d_\perp$, which holds in higher dimensions too. This confirms that it cannot distinguish the two cases by itself.
- **(b) 1+1 dimensions.** Lemma 10 fails there, as it should, since every line defect binds.
- **(c) Smooth Matérn fields.** They have no composition and no geodesics, so the theorem does not apply to them.

---

## 6. Numerical checks

### 6.1 Set-up

The directed model on $\mathbb Z^2\times\mathbb N$ is
$$
h_{t+1}(x)=\min_{e\in\{0,\pm e_1,\pm e_2\}}h_t(x+e)+\eta_{t+1}(x)-u\,V(x),
$$
from the axis to the axis. The noise $\eta$ is independent, nearly Gaussian (a normalised sum of four uniform variables), with mean 0 and variance 1. The trap is $V=\mathbf 1_{\{x=0\}}$ (short range) or $V=V_\theta$. All values of $u$ in one sample use the same noise. The 1+1-dimensional control is the same model on $\mathbb Z\times\mathbb N$. Every run was a single process on one core at the lowest priority. Errors are one standard error, from the bootstrap where a fit is involved.

### 6.2 Short-range line: a transition in 2+1, none in 1+1

The entries are the gain $\mathbb E\,T^0_t-\mathbb E\,T^u_t$ divided by $\mathrm{sd}\,T^0_t$. If the trap does not bind, this ratio stays small. If it binds, the ratio grows like a power of $t$. The last column is the fitted growth exponent of the ratio.

**2+1 dimensions**, 260 samples up to $t=2048$:

| $u$ | $t=64$ | $t=256$ | $t=1024$ | $t=2048$ | growth on [256, 2048] |
|---|---|---|---|---|---|
| 0.25 | 0.30 ± 0.02 | 0.27 ± 0.02 | 0.20 ± 0.01 | 0.17 ± 0.01 | -0.207 ± 0.037 |
| 0.5 | 0.78 ± 0.04 | 0.77 ± 0.04 | 0.63 ± 0.04 | 0.56 ± 0.04 | -0.137 ± 0.036 |
| 0.6 | 1.05 ± 0.06 | 1.11 ± 0.06 | 0.99 ± 0.06 | 0.93 ± 0.06 | -0.074 ± 0.035 |
| 0.7 | 1.39 ± 0.08 | 1.63 ± 0.09 | 1.67 ± 0.09 | 1.72 ± 0.11 | +0.036 ± 0.034 |
| 0.8 | 1.81 ± 0.10 | 2.40 ± 0.13 | 2.97 ± 0.15 | 3.59 ± 0.21 | +0.204 ± 0.032 |

**2+1 dimensions**, wider range of strengths, 700 samples up to $t=512$:

| $u$ | $t=64$ | $t=128$ | $t=256$ | $t=512$ | growth on [64, 512] |
|---|---|---|---|---|---|
| 0.125 | 0.128 ± 0.005 | 0.124 ± 0.005 | 0.117 ± 0.004 | 0.100 ± 0.003 | -0.131 ± 0.020 |
| 0.25 | 0.29 ± 0.01 | 0.28 ± 0.01 | 0.268 ± 0.009 | 0.228 ± 0.008 | -0.119 ± 0.020 |
| 0.5 | 0.74 ± 0.03 | 0.76 ± 0.03 | 0.76 ± 0.02 | 0.69 ± 0.02 | -0.039 ± 0.020 |
| 0.75 | 1.51 ± 0.06 | 1.75 ± 0.06 | 1.99 ± 0.06 | 2.09 ± 0.06 | +0.146 ± 0.019 |
| 1 | 2.90 ± 0.10 | 3.91 ± 0.13 | 5.35 ± 0.16 | 7.21 ± 0.20 | +0.425 ± 0.018 |
| 1.5 | 8.34 ± 0.27 | 13.57 ± 0.43 | 22.53 ± 0.62 | 36.47 ± 0.96 | +0.699 ± 0.016 |

**1+1 dimensions**, 3500 samples:

| $u$ | $t=64$ | $t=512$ | $t=2048$ | $t=8192$ | growth on [256, 8192] |
|---|---|---|---|---|---|
| 0.125 | 0.264 ± 0.004 | 0.328 ± 0.005 | 0.371 ± 0.006 | 0.413 ± 0.007 | +0.086 ± 0.007 |
| 0.25 | 0.597 ± 0.008 | 0.85 ± 0.01 | 1.10 ± 0.02 | 1.47 ± 0.02 | +0.191 ± 0.006 |
| 0.5 | 1.57 ± 0.02 | 3.15 ± 0.04 | 5.83 ± 0.07 | 12.18 ± 0.17 | +0.467 ± 0.005 |
| 1 | 5.16 ± 0.06 | 16.33 ± 0.20 | 39.02 ± 0.44 | 95.42 ± 1.29 | +0.629 ± 0.005 |

In 2+1 dimensions the ratio decreases for $u\le0.6$ and increases for $u\ge0.8$. This places the transition near $u_c\approx0.6$–$0.7$ for unit noise at these sizes. It is a finite-size estimate. In 1+1 dimensions the ratio increases at every strength tested, down to $u=0.125$.

The fraction of time spent on the axis, averaged over an interval of strengths, behaves in the same way. It is computed from differences of $\mathbb E\,T^u_t$ in $u$.

**2+1 dimensions:**

| $u$ in | $t=64$ | $t=256$ | $t=1024$ | $t=2048$ |
|---|---|---|---|---|
| [0, 0.25] | 0.0509 ± 0.0019 | 0.0142 ± 0.0006 | 0.0037 ± 0.0002 | 0.0018 ± 0.0001 |
| [0.25, 0.5] | 0.0819 ± 0.0031 | 0.0268 ± 0.0012 | 0.0082 ± 0.0004 | 0.0042 ± 0.0002 |
| [0.5, 0.6] | 0.1180 ± 0.0045 | 0.0460 ± 0.0020 | 0.0171 ± 0.0008 | 0.0098 ± 0.0005 |
| [0.6, 0.7] | 0.1454 ± 0.0052 | 0.0686 ± 0.0028 | 0.0317 ± 0.0014 | 0.0209 ± 0.0009 |
| [0.7, 0.8] | 0.1799 ± 0.0059 | 0.1033 ± 0.0037 | 0.0617 ± 0.0021 | 0.0499 ± 0.0016 |

**1+1 dimensions:**

| $u$ in | $t=64$ | $t=512$ | $t=2048$ | $t=8192$ |
|---|---|---|---|---|
| [0, 0.125] | 0.1271 ± 0.0012 | 0.0387 ± 0.0004 | 0.0171 ± 0.0002 | 0.0076 ± 0.0001 |
| [0.125, 0.25] | 0.1607 ± 0.0014 | 0.0614 ± 0.0006 | 0.0336 ± 0.0003 | 0.0193 ± 0.0002 |
| [0.25, 0.5] | 0.2341 ± 0.0017 | 0.1359 ± 0.0008 | 0.1092 ± 0.0005 | 0.0981 ± 0.0003 |
| [0.5, 0.75] | 0.3624 ± 0.0019 | 0.3034 ± 0.0009 | 0.2931 ± 0.0005 | 0.2907 ± 0.0002 |

In 2+1 dimensions the fraction falls roughly like $1/t$ for $u\le0.25$, which means a bounded number of contacts. In 1+1 dimensions it already levels off near $0.10$ for $u\in[0.25,0.5]$.

The unperturbed geodesic shows the same contrast. In 2+1 dimensions its mean number of contacts with the axis grows only from $2.32\pm0.02$ at $t=16$ to $3.11\pm0.09$ at $t=2048$. In 1+1 dimensions it grows from $4.1$ at $t=16$ to $41.7$ at $t=8192$.

### 6.3 Power laws

At $u=0$ the derivative of $-\mathbb E\,T^u_t$ in $u$ is the mean reward $\mathbb E\sum_sV_\theta(\gamma_s)$ of the unperturbed geodesic. I measured it over the middle half of the path, to remove the two ends that are fixed on the axis. The table shows its growth exponent minus that of $\mathrm{sd}\,T_t$. A negative value means that the trap loses against the fluctuations. The prediction treats $\gamma_s$ as a lattice Gaussian with the measured spread. It has no fitted parameter.

| $\theta$ | measured, [64, 512] | predicted | measured, [128, 2048] | predicted | limit $1-\theta\zeta-\kappa$ |
|---|---|---|---|---|---|
| 0.8 | +0.354 ± 0.005 | +0.354 | +0.329 ± 0.007 | +0.327 | +0.297 |
| 1 | +0.254 ± 0.006 | +0.254 | +0.223 ± 0.008 | +0.220 | +0.174 |
| 1.2258 | +0.147 ± 0.006 | +0.148 | +0.111 ± 0.009 | +0.107 | +0.035 |
| 4/3 | +0.100 ± 0.007 | +0.101 | +0.062 ± 0.009 | +0.057 | -0.032 |
| 1.5 | +0.031 ± 0.007 | +0.032 | -0.010 ± 0.010 | -0.016 | -0.134 |
| 1.7922 | -0.075 ± 0.008 | -0.073 | -0.120 ± 0.012 | -0.128 | -0.315 |

The last column is the large-$t$ limit of the prediction. It uses the effective exponents $\zeta=0.617$ and $\kappa=0.209$ measured on $[128,2048]$. At these sizes $\mathrm{sd}\,T_t$ grows more slowly than with the usual value $\kappa\approx0.24$, so all exponents in the table are effective ones.

Measured and predicted exponents agree within $0.01$. The amplitudes agree within 1–4%. Both approach their limit slowly, because the corrections are of relative order $w^{-(2-\theta)}$. At $\theta\approx1.79$ the exponent is clearly negative. At $\theta=1.5$ it is just reaching zero. At $\theta=\frac43$ the available sizes are too small to show the sign of the limit.

The direct gains at weak coupling, again divided by $\mathrm{sd}\,T^0_t$ (450 samples), are:

| $\theta$, $u$ | $t=64$ | $t=256$ | $t=1024$ | growth on [128, 1024] |
|---|---|---|---|---|
| 1.79, 0.025 | 0.122 ± 0.004 | 0.138 ± 0.005 | 0.138 ± 0.006 | +0.030 ± 0.028 |
| 1.5, 0.025 | 0.147 ± 0.005 | 0.184 ± 0.006 | 0.204 ± 0.009 | +0.103 ± 0.027 |
| 4/3, 0.05 | 0.34 ± 0.01 | 0.46 ± 0.02 | 0.56 ± 0.02 | +0.173 ± 0.027 |
| 1, 0.05 | 0.44 ± 0.02 | 0.70 ± 0.02 | 1.04 ± 0.04 | +0.305 ± 0.026 |
| 0.8, 0.05 | 0.52 ± 0.02 | 0.93 ± 0.03 | 1.57 ± 0.06 | +0.396 ± 0.026 |

**These direct data do not by themselves confirm delocalisation for power-law traps.** The gains still grow slightly at $\theta=1.5$ and $\theta=\frac43$. The ends of the path contribute, and the asymptotic exponents are not reached at $t\le1024$. What they do show is the expected ordering in $\theta$. The middle-half response above is the cleaner test, and there the measured exponents match the finite-size prediction.

### 6.4 Direct tests of Lemma 10 and Proposition 12

**Families of geodesics.** Take a grid of starting points and a grid of end points in a box of side $0.9\,t^\zeta$ around the axis. I used $\zeta=0.62$ in 2+1 dimensions and $\zeta=\frac23$ in 1+1. For all pairs at once I computed the geodesics and counted their distinct positions at time $t/2$. I also recorded whether any of them meets the axis at a time in $[t/4,3t/4]$.

| model | endpoint pairs | $t$ | samples | distinct middles | family meets the axis in the middle half |
|---|---|---|---|---|---|
| 2+1 | 25 × 25 | 64 | 2500 | 14.78 ± 0.08 | 0.747 ± 0.009 |
| 2+1 | 25 × 25 | 128 | 1200 | 14.45 ± 0.12 | 0.652 ± 0.014 |
| 2+1 | 25 × 25 | 256 | 1000 | 14.40 ± 0.13 | 0.559 ± 0.016 |
| 2+1 | 25 × 25 | 512 | 250 | 14.62 ± 0.26 | 0.464 ± 0.032 |
| 2+1 | 25 × 25 | 1024 | 50 | 14.00 ± 0.62 | 0.300 ± 0.065 |
| 2+1 | 81 × 81 | 64 | 1000 | 16.19 ± 0.14 | 0.759 ± 0.014 |
| 2+1 | 81 × 81 | 128 | 500 | 15.74 ± 0.21 | 0.650 ± 0.021 |
| 2+1 | 81 × 81 | 256 | 150 | 14.80 ± 0.37 | 0.500 ± 0.041 |
| 1+1 | 5 × 5 | 64 | 1500 | 2.62 ± 0.03 | 0.930 ± 0.007 |
| 1+1 | 5 × 5 | 256 | 1500 | 2.70 ± 0.03 | 0.905 ± 0.008 |
| 1+1 | 5 × 5 | 1024 | 1500 | 2.73 ± 0.03 | 0.919 ± 0.007 |
| 1+1 | 5 × 5 | 4096 | 1500 | 2.69 ± 0.03 | 0.915 ± 0.007 |

The number of distinct middles does not grow with $t$, as Lemma 10 asserts. In 2+1 dimensions the probability that the family returns to the axis decreases steadily, at a rate consistent with $1/a(t)$. In 1+1 dimensions it stays near $0.92$. This is the input for Proposition 6, seen directly.

**Confinement.** For paths confined to the hard-wall tube $|x_i|\le R$, I fitted the time constant $v_R=\mu+A(R+r_0)^{-\theta}$. By Proposition 12 the exponent should be $\frac{2(1-\kappa)}{1+\kappa}$.

| $d_\perp$ | range of the fit | fitted $\theta$ | $\kappa=\frac{2-\theta}{2+\theta}$ |
|---|---|---|---|
| 2 | $2\le R\le48$ | 1.250 ± 0.015 | 0.231 |
| 2 | $4\le R\le48$ | 1.210 ± 0.042 | 0.246 |
| 2 | $6\le R\le48$ | 1.300 ± 0.082 | 0.212 |
| 1 | $2\le R\le256$ | 1.010 ± 0.012 | 0.329 |
| 1 | $4\le R\le256$ | 0.990 ± 0.019 | 0.338 |
| 1 | $8\le R\le256$ | 0.950 ± 0.044 | 0.356 |

For $d_\perp=1$ the exact values are $\theta=1$ and $\kappa=\frac13$. For $d_\perp=2$ the fits agree with the usual numerical value $\kappa\approx0.24$. The errors are statistical only. On this evidence the critical trap exponent is about $1.25$, below $\frac43$. So weak traps with $\theta$ just below $\frac43$ should be delocalised. This is the numerical statement $\kappa>\frac15$ again, not independent evidence for a proof.

---

## 7. Literature and credit

**From the archive.**

- *Track 311* introduced the trap bridge and proved the implication from $f_\theta(u)=0$ to growth for directed polymers. Theorem 1(1) is the isotropic version of its Theorem 4. Its §6.2 warned of circularity. It predicted that a recursion over scales could give only the converse, and named the bound on returns to a line that this would need. Proposition 6 is that bound, and Theorem 1(2) carries out the recursion.
- *Midpoints*, §3.1 contains the argument of Lemma 9. Its counting proposition and its lemma on twin paths are stronger, quantitative versions of Lemmas 10 and 8. I reproved what is needed so that the chain starts from Lean-checked statements.
- *Braids*, §5.1 contains the exchange argument used in Appendix A. The reduction here to a single path common to two independent fields is new. It shortens the proof, because an exchange does not change the total action of a common path. The quantitative estimate in *Braids* is stronger.
- The collision law is from *Track 177*, and the volume cap is from *Track 278*.

**New here**, to my knowledge: Theorem 1(2) and Corollary 2; the equivalences in Corollaries 3 and 4; Propositions 5, 6 and 11; Proposition 12 as a theorem over $\mathcal R$; and Proposition A.4.

**Outside the archive.**

- *Physics.* Balents and Kardar predicted this picture in 1993: in three dimensions a line in a random medium is always bound to a planar defect, and has an unbinding transition from a columnar one ([arXiv:cond-mat/9303015](https://arxiv.org/abs/cond-mat/9303015)). See also [Tang and Lyuksyutov](https://scholars.hkbu.edu.hk/en/publications/directed-polymer-localization-in-a-disordered-medium-3/), [Hwa and Nattermann](https://arxiv.org/abs/cond-mat/9404031), and [Kinzelbach and Lässig](https://arxiv.org/pdf/cond-mat/9405088). Theorem 1 and Proposition 5 prove both halves for isotropic 3D FPP at weak coupling.
- *1+1 dimensions.* Every slow bond changes the speed ([Basu, Sidoravicius and Sly](https://arxiv.org/abs/1408.3464)), and the transition is of infinite order ([Sarkar, Sly and Zhang](https://arxiv.org/abs/2109.04563)).
- *Confinement.* The exponent in Proposition 12 is the finite-size velocity exponent of [Krug and Meakin](https://scilit.com/publications/5464f44d4e93653d22bf34654cb5ba6f).
- *Related rigorous work.* Inhomogeneous planar FPP ([Ahlberg, Damron and Sidoravicius](https://arxiv.org/abs/1311.4058)), directed polymers with a defect line in 1+1 dimensions ([Alexander and Yıldırım](https://arxiv.org/pdf/1402.6660)), and subcritical percolation with a line of defects ([Friedli, Ioffe and Velenik](https://www.unige.ch/math/folks/velenik/papers/FIV11.pdf)).

My searches found no earlier rigorous result on a line defect in 3D FPP or in zero-temperature 2+1-dimensional polymers. They were not exhaustive.

---

## 8. Open points and reproducibility

**Open.**

1. Does $f_1(u)\le Cu^p$ hold for some $p>\frac{138}{61}$, by an argument that does not pass through $a(\cdot)$? This is the most concrete remaining version of the trap route.
2. Weak delocalisation for $1<\theta<\frac{138}{77}$. By Corollary 3 this is the growth bound itself.
3. The size of the critical strength for the unit tube. The free energy $f(u)$ is convex and nondecreasing in $u$, so there is a single threshold $u_c\ge\varepsilon_0$, possibly beyond the range $u\le\sigma_-/2$ considered here. Theorem 1 gives no numerical value for $\varepsilon_0$.
4. Formalisation. Appendix A and §3 use only statements that are already in the Lean development for all laws in $\mathcal R$. The Lean theorem `affine_match_tail` is a stronger form of Lemma 8, but it is stated for record laws built from the hypothetical failure of the bound $\kappa_+<\frac13$. It therefore does not cover $\mathcal R$ as it stands.

**Files.** Everything is in `track316/`.

| File | Purpose |
|---|---|
| `trap2d.cpp`, `trap1d.cpp` | Pinned passage values for many strengths with common noise |
| `geo2d.cpp` | Unperturbed geodesic: contacts, spread, linear response |
| `middles.cpp` | Families of geodesics (compile with `-DDIM=1` or `-DDIM=2`) |
| `tube.cpp` | Confinement cost (compile with `-DDIM=1` or `-DDIM=2`) |
| `run_all.sh` | Builds all programs and repeats every run with its seed, one process at a time |
| `analyse.py`, `midhalf.py`, `mids.py`, `tables.py` | Statistics and tables of §6 |
| `show.py`, `tubes.py` | Quick looks at single data files |
| `threshold_arith.py` | Exact rational checks of every exponent identity in this report |
| `assemble.py`, `check_report.py` | Build this report from `src/` and `tables/`, and check its format |

All runs used one thread and `nice -n 19`. The compiled programs are not kept. `run_all.sh` rebuilds them.

---

## Appendix A. Independent fields share no path of finite action

This appendix proves Proposition A.4, the input to Lemma 8. The idea is to exchange the two fields on random time intervals. This does not change their joint law. It also does not change the total action of a path that has finite action in both. But on many blocks some exchange opens a shortcut in the first field. A common path would therefore force a very negative passage value, which is unlikely.

Throughout, $D\in\mathcal R$ and $D'$ is an independent copy. Constants are uniform over $\mathcal R$.

### A.1 Fast trips

> **Lemma A.1.** For every $H$, $\ \phi(H)=\inf_{D\in\mathcal R}\mathbb P\big(D_{0,1}(0,0)<-H\big)>0$.

*Proof.* *Step 1: $\mathbb P(D_{0,1}(0,0)<0)>0$ for each $D$.* Suppose not. By symmetry and continuity, almost surely $S_{i-1,i}(x,y)\ge0$ for all $x,y$ and all integers $i$. Since $D_{0,1}(0,0)$ has variance 1, it is not almost surely zero. So there are $\eta,l\in(0,1)$ such that each event
$$G_i(z)=\big\{S_{i-1,i}(x,y)>\eta\ \text{ for all }x,y\in B(z,2l)\big\}$$
has probability at least $\eta$.

Let $\varepsilon>0$ and suppose $D_{0,n}(0,0)\le\varepsilon n$. The positions $0=x_0,x_1,\dots,x_n=0$ of a geodesic at integer times satisfy
$$
\sum_{i=1}^n\Big(\tfrac12|x_i-x_{i-1}|^2+S_{i-1,i}(x_{i-1},x_i)\Big)\le\varepsilon n ,
$$
with nonnegative terms. So $\sum|x_i-x_{i-1}|\le\sqrt{2\varepsilon}\,n$. Define labels as follows. Put $z_0=0$. If $|x_i-z_{i-1}|\le2l$, put $z_i=z_{i-1}$. Otherwise let $z_i$ be a point of $l\mathbb Z^2$ nearest to $x_i$. Between two changes of label the path moves by at least $l$. So there are at most $\kappa_1n$ changes, with $\kappa_1=\sqrt{2\varepsilon}/l$, and the total size of the jumps is at most $4\sqrt{2\varepsilon}\,n$. The number of such label sequences is at most $e^{h(\varepsilon)n}$, with $h(\varepsilon)\to0$ as $\varepsilon\to0$.

If the label does not change at step $i$ and $G_i(z_{i-1})$ occurs, then this step contributes at least $\eta$ to the sum. That happens at most $\varepsilon n/\eta$ times. So along the label sequence of the geodesic, all but at most $\kappa_2n$ of the independent events $G_i(z_{i-1})$ fail, where $\kappa_2=\kappa_1+\varepsilon/\eta$. A union bound gives, for $\kappa_2<\frac12$,
$$
\mathbb P\big(D_{0,n}(0,0)\le\varepsilon n\big)\le e^{h(\varepsilon)n}\,(n+1)\binom n{\lfloor\kappa_2n\rfloor}(1-\eta)^{(1-\kappa_2)n}.
$$
For small $\varepsilon$ the right side tends to 0 as $n\to\infty$. But $D_{0,n}(0,0)\ge0$ has mean $m_D(n)\le Cn^{\beta_1}$, so the left side tends to 1. This is a contradiction.

*Step 2: uniformity.* Probabilities of open sets are lower semicontinuous under convergence in law. By Step 1 and compactness of $\mathcal R$, there is $c>0$ with $\mathbb P(D_{0,1}(0,0)<-c)\ge c$ for all $D\in\mathcal R$. Rescaling gives $\mathbb P(D_{0,t}(0,0)<-c\,a_D(t))\ge c$ for all $t>0$.

*Step 3: large $H$.* Concatenate $n$ independent trips from $0$ to $0$ of duration $1/n$. With probability at least $c^n$ their total cost is less than $-c\,n\,a_D(1/n)\le-c'n^{1-\beta_1}$. Choose $n$ with $c'n^{1-\beta_1}\ge H$. $\square$

### A.2 Counting block lists

For $m\ge1$ divide $[0,1]$ into $m$ blocks $I_i=[\frac{i-1}m,\frac im]$. Put $q=a_D(1/m)$ and $w=w_D(1/m)$. For a path $X$ let
$$
\Delta_i=\frac{X_{i/m}-X_{(i-1)/m}}w,\qquad A_i=\frac{A_D(X;I_i)}q .
$$

> **Lemma A.2.** There is $C_1$ such that for all $D\in\mathcal R$, $m\ge1$, $R\ge1$, $A\ge0$, with probability at least $1-C(1+R/w)^2e^{-m}$, every path with $|X_0|\le R$ and $A_D(X;[0,1])\le A$ satisfies
> $$\sum_{i=1}^m\big(|\Delta_i|^2+|A_i|\big)\le C_1\Big(m+\frac Aq\Big).$$

*Proof.* Let $z_i\in\mathbb Z^2$ be nearest to $X_{i/m}/w$ and let $v_i=z_i-z_{i-1}$, so that $|v_i-\Delta_i|\le2$. Let $U_i(z,z')$ be the maximum of $q^{-1}|S|$ over $I_i$ between points within distance $w$ of $wz$ and $wz'$. By Lemma 7 and shear invariance, $\|U_i(z,z')\|_{\psi_1}\le C$. Then
$$A_i\ge\tfrac12|\Delta_i|^2-U_i(z_{i-1},z_i)\ge\tfrac14|v_i|^2-C-U_i(z_{i-1},z_i).$$
Fix $\lambda>0$ with $\mathbb E\,e^{\lambda U_i}\le2$. For a given $z_0$, independence of the blocks gives
$$
\mathbb E\sum_{z_1,\dots,z_m}\exp\Big(\sum_i\lambda U_i(z_{i-1},z_i)-\tfrac\lambda8|v_i|^2\Big)\le\Big(2\sum_{v\in\mathbb Z^2}e^{-\lambda|v|^2/8}\Big)^m .
$$
By Markov's inequality, with probability at least $1-e^{-m}$, all lists starting at $z_0$ satisfy $\sum U_i\le\frac18\sum|v_i|^2+Cm$. There are at most $C(1+R/w)^2$ choices of $z_0$. On this event $\frac Aq\ge\sum A_i\ge\frac18\sum|v_i|^2-Cm$. This bounds $\sum|v_i|^2$, then $\sum U_i$ and the negative parts of the $A_i$, and finally $\sum|A_i|$. $\square$

### A.3 One exchange that helps

Divide $[\frac13,\frac23]$ into $j$ equal intervals $J_1,\dots,J_j$ of length $s=\frac1{3j}$. For $\sigma\subset\{1,\dots,j\}$ let $D^\sigma$ be the field that equals $D'$ on the slabs $J_k$ with $k\in\sigma$ and equals $D$ on the remaining slabs, composed across the cuts. Let $D'^\sigma$ be the field with the two roles exchanged. For each fixed $\sigma$, the pair $(D^\sigma,D'^\sigma)$ has the same law as $(D,D')$, because the time slabs are independent.

> **Lemma A.3.** For every $K\ge1$ and $p\in(0,1)$ there is $j$, the same for all $D\in\mathcal R$, such that with probability at least $1-p$ some $\sigma\subset\{1,\dots,j\}$ has the following property. For every path $X$ on $[0,1]$ that stays in $\overline B(0,K)$,
> $$D^\sigma_{0,1}(X_0,X_1)\le A_{D^\sigma}(X;[0,1])-1. \tag{A.1}$$

*Proof.* The shortcut goes through a distant ball, where exchanges do not affect the paths in $\overline B(0,K)$.

*The distant route.* By Lemma 7 there are $\varrho$ and $C_4$ such that, with probability at least $1-\frac p5$, the field $D$ has a path $\Gamma$ on $[\frac13,\frac23]$ from $v$ to $v$ that stays in $\overline B(v,\varrho/2)$ and has action at most $C_4$. By translation invariance this holds for every $v$. Fix $v$ with $|v|=K+\varrho+1$. Then $E=\overline B(v,\varrho)$ is at distance 1 from $\overline B(0,K)$. Choose $\Gamma$ to have minimal action among such paths. With probability at least $1-\frac p5$, all connections in $D$ from $\overline B(0,K)$ to $v$ over $[0,\frac13]$, and from $v$ to $\overline B(0,K)$ over $[\frac23,1]$, cost at most $C_5$ in total.

*The gain.* Write $q_s=a_D(s)$ and $w_s=w_D(s)$. By Lemma A.2, applied on $[\frac13,\frac23]$ with $j$ blocks, and since $C_4/q_s\le Cj^{\beta_1}\le j$ for large $j$, the following holds with probability at least $1-\frac p{10}$. At least $j/2$ of the intervals $J_k$ are *ordinary*: the displacement of $\Gamma$ over $J_k$ is at most $K_1w_s$, and its action is at least $-K_1q_s$. Here $K_1$ depends only on $C_1$.

Condition on $D$. On an ordinary $J_k$, consider the event that the independent field $D'$ has a path in $E$ between the same two endpoints $\Gamma_{t_{k-1}},\Gamma_{t_k}$ with action at most $A_D(\Gamma;J_k)-q_s$. By shear invariance and Lemma A.1, $D'$ has a geodesic of cost at most $-(K_1+1)q_s$ between these points with probability at least $\phi(K_1^2+K_1+1)$. By Lemma 7 this geodesic stays within $K_2w_s$ of its starting point, except with half that probability, for a suitable constant $K_2$. For large $j$ we have $K_2w_s\le\varrho/2$, so it stays in $E$. So the event has conditional probability at least $p_0>0$, independently for different $k$, with $p_0$ uniform over $\mathcal R$. For large $j$, with probability at least $1-\frac p{10}$ it occurs for at least $p_0j/4$ of the ordinary intervals. Let $\sigma$ be the set of these $k$, or $\sigma=\varnothing$ if there are fewer than $p_0j/4$. In the field $D^\sigma$ there is then a route from $v$ to $v$ over $[\frac13,\frac23]$ of action at most
$$C_4-\frac{p_0j}4\,a_D\Big(\frac1{3j}\Big)\le C_4-c\,p_0\,j^{1-\beta_1}.$$

*Paths near the origin.* Let $\Lambda(D)$ be the minimal action in $D$ of paths on $[0,1]$ that stay in $\overline B(0,K)$. By Lemma 7 there is $C_6$ with $\mathbb P(\Lambda(D)<-C_6)\le\frac p5$. The choice of $\sigma$ depends only on the actions of $D$ and $D'$ in $E$. For each fixed $\sigma_0$, the variable $\Lambda(D^{\sigma_0})$ depends only on their actions in $\overline B(0,K)$, and it has the law of $\Lambda(D)$. By spatial independence, $\mathbb P(\Lambda(D^\sigma)<-C_6)\le\frac p5$ for the random choice $\sigma$ as well.

*Conclusion.* The field $D^\sigma$ agrees with $D$ on $[0,\frac13]$ and $[\frac23,1]$. Off events of total probability less than $p$, for all $x,y\in\overline B(0,K)$,
$$
D^\sigma_{0,1}(x,y)\le C_5+C_4-c\,p_0\,j^{1-\beta_1}\le-C_6-1\le\Lambda(D^\sigma)-1
$$
if $j$ is large. This implies (A.1). $\square$

### A.4 No common path

> **Proposition A.4.** Let $D\in\mathcal R$ and let $D'$ be an independent copy. Almost surely there is no continuous path $X$ on a nontrivial compact interval $J$ with both $A_D(X;J)<\infty$ and $A_{D'}(X;J)<\infty$.

*Proof.* A path of finite action has finite action on subintervals. By rescaling, stationarity and a countable union, it suffices to take $J=[0,1]$ and to show $\mathbb P(\mathcal E_M)=0$ for every $M<\infty$. Here $\mathcal E_M$ is the event that some path $X$ has $|X|\le M$, $A_D(X;[0,1])\le M$ and $A_{D'}(X;[0,1])\le M$.

*Good blocks.* Use the $m$ blocks of A.2, and let $D^{(i)},D'^{(i)}$ be the two fields on $I_i$ in units of time $1/m$, cost $q$ and space $w$. The pairs $(D^{(i)},D'^{(i)})$ are independent, and each has the law of a field $D^{[1/m]}\in\mathcal R$ and an independent copy. We have $M/q\le CMm^{\beta_1}\le m$ for large $m$. So by Lemma A.2, with probability tending to 1, every path in the definition of $\mathcal E_M$ has $\sum(|\Delta_i|^2+|A_i|)\le2C_1m$. Then all but at most $m/8$ blocks satisfy $|\Delta_i|^2+|A_i|\le16C_1$. The number of possible label sequences $(z_0,\dots,z_m)$ is at most $e^{C_2m}$ for large $m$.

For a label $z\in\mathbb Z^2$, let $\mathcal S_i(z)$ be the event that both of the following hold.

- Every path $Y$ on $[0,1]$ with $|Y_0-z|\le1$, $|Y_1-Y_0|^2\le16C_1$ and action at most $16C_1$ in $D^{(i)}$ stays in $\overline B(z,K)$.
- The conclusion of Lemma A.3 holds for $(D^{(i)},D'^{(i)})$ and the ball $\overline B(z,K)$.

Given $p_1>0$, choose $K$ by Lemma 7 and then $j$ by Lemma A.3 so that $\mathbb P(\mathcal S_i(z)^c)\le p_1$ for all $z$. For a fixed label sequence, the events $\mathcal S_i(z_{i-1})$ are independent, so more than $m/8$ of them fail with probability at most $2^mp_1^{m/8}$. Choose $p_1$ with $2e^{C_2}p_1^{1/8}\le e^{-1}$. A union bound over label sequences shows the following. With probability tending to 1 as $m\to\infty$, every path $X$ in the definition of $\mathcal E_M$ has at least $3m/4$ *good* blocks. On a good block, $X$ stays in the ball around its label, and there is $\sigma_i^*(X)\subset\{1,\dots,j\}$ such that the exchange $\sigma_i^*$ makes the cost of the first field between the endpoints of $X$ smaller than the action of $X$, by at least $q$ in the original units. Here $K$ and $j$ do not depend on $m$.

*Random exchanges.* Choose $\sigma_1,\dots,\sigma_m$ independently and uniformly among the subsets of $\{1,\dots,j\}$, independently of $(D,D')$. Exchange the fields accordingly in all blocks. The new pair $(\widehat D,\widehat D')$ has the same law as $(D,D')$. On $\mathcal E_M$ select a path $X$ from $D$ and $D'$ in a measurable way. The action is additive over time intervals, and an exchange only moves its pieces from one field to the other. So
$$
A_{\widehat D}(X)+A_{\widehat D'}(X)=A_D(X)+A_{D'}(X)\le2M .
$$
On at least $2^{-j-1}m$ of the good blocks we have $\sigma_i=\sigma_i^*(X)$, except with probability tending to 0. Each such block saves $q$ in the first field. Therefore, with probability at least $\mathbb P(\mathcal E_M)-o(1)$,
$$
\min_{|x|,|y|\le M}\Big(\widehat D_{0,1}(x,y)+\widehat D'_{0,1}(x,y)\Big)\le2M-2^{-j-1}\,m\,a_D\Big(\frac1m\Big)\le2M-c_j\,m^{1-\beta_1}.
$$
The left side has the same law for every $m$, and it is finite almost surely. The right side tends to $-\infty$. So $\mathbb P(\mathcal E_M)=0$. $\square$

**Remark.** The exchange argument is that of *Braids*, §5.1. There, the two paths are close but not equal, so an exchange changes the sum of their costs slightly. This is controlled by a modulus of continuity and gives a quantitative estimate. Pair comparison and compactness allow us to start from a path that is exactly common to both fields, and then the sum does not change at all.
