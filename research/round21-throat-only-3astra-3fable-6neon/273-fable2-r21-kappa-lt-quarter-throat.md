# Track 273 — Direct attack on $\kappa_+<1/4$ (or $2/7$) in 3D FPP

## 0. Verdict

**Neither $\kappa_+<1/4$ nor $\kappa_+<2/7$ is proved here.** I did not find a mechanism that produces a numerical exponent beyond the qualitative $\kappa_+<1/3$.

What this report contains:

1. **Four new rigorous statements with complete proofs** (Section 2). They are exact structural facts about the cut-plane problem in two transverse dimensions. None of them bounds $\kappa_+$. The most substantial is a conservation law for the mixed Monge–Ampère measure of the two tilted profiles (Theorem 4), which exists only for $d_\perp=2$. One of them (Proposition 3) is a negative result: it rules out every proof strategy of the form "one factor $a(r)$ per transverse coordinate".
2. **One scaling identity** (Section 3) that turns both targets into a single geometric number. It is a reading of the base covariance-derivative identity as an equality of exponents; one step in it is heuristic and is marked.
3. **One single-core numerical falsification test** of that identity (Section 4). It does not falsify it, and it cannot resolve $1/4$ from $7/29$.
4. **The exact remaining obstacle** (Section 5) and the routes I tried and discarded (Section 6).

Base results (directed limits, shear covariance, the collision law, the covariance-derivative identity with conditional cancellation) are used as given and were not re-audited.

## 1. Setting

$D$ is a subsequential directed limit of smooth isotropic 3D FPP, $D_{s,t}(x,y)=\frac{|x-y|^2}{2(t-s)}+S_{s,t}(x,y)$ with $x,y\in\mathbb R^2$. Properties used:

- **(C)** composition $D_{s,u}(x,z)=\min_y\{D_{s,t}(x,y)+D_{t,u}(y,z)\}$, with minimizers attained and almost surely unique for fixed endpoints;
- **(L)** independent, stationary time layers;
- **(G)** shear covariance: on each layer $\{S_{s,t}(x+c,y+c')\}_{x,y}$ has the law of $\{S_{s,t}(x,y)\}_{x,y}$ for all $c,c'\in\mathbb R^2$;
- **(O)** invariance under rotations and reflections of $\mathbb R^2$;
- **(T)** stretched-exponential tails for $S$ on unit cells and for positions of minimizers.

Write $a(h)$ for the standard deviation of $D_{0,h}(0,0)$ and $w(h)=\sqrt{h\,a(h)}$. In a law selected for $\kappa\in\{\kappa_-,\kappa_+\}$, $a(h)=h^{\kappa+o(1)}$.

**Cut-plane objects.** $H(y)=D_{-1,0}(0,y)$, $G(y)=D_{0,1}(y,0)$, and $G'$ is built from an independent copy of the layer $[0,1]$. Put $F=H+G$, $F'=H+G'$, $Y=\arg\min F$, $Y'=\arg\min F'$, and $p(r)=\mathbb P(|Y-Y'|\le r)$. The collision law reads $p(r)=r^{\theta+o(1)}$ with

$$\theta=\frac{2-4\kappa}{1+\kappa}=2-3\alpha,\qquad \alpha=\frac{2\kappa}{1+\kappa}\ \ (\text{spatial roughness: } a\asymp w^{\alpha}).$$

Targets: $\kappa<1/4\iff\theta>4/5\iff\alpha<2/5$; $\kappa<2/7\iff\theta>2/3\iff\alpha<4/9$.

A remark that organises everything below. With $h(r)$ defined by $w(h)=r$, the collision law is $p(r)\asymp h/a(h)^2$. Hence

$$\kappa\le\frac1{j+2}\iff p(r)\lesssim a(h(r))^{\,j}:\qquad j=1\ (1/3),\quad j=\tfrac32\ (2/7),\quad j=2\ (1/4).$$

So $1/4$ is exactly the statement "a collision costs two independent near-ties of size $a$", the old $1/(d_\perp+2)$ guess. Proposition 3 shows why that picture cannot be made into a proof.

## 2. Rigorous results

### Theorem 1 (the tilt field is stationary)

For $v\in\mathbb R^2$ let

$$\mathcal M(v)=\min_y\{F(y)-2\langle v,y\rangle\}+|v|^2,\qquad Y(v)=\arg\min_y\{F(y)-2\langle v,y\rangle\},$$

and define $\mathcal M',Y'$ from $F'$. Then the field $\big(\mathcal M(v),\mathcal M'(v),Y(v)-v,Y'(v)-v\big)_{v\in\mathbb R^2}$ is stationary under $v\mapsto v+w$ for every $w\in\mathbb R^2$. For each fixed $v$ the minimizers are almost surely unique.

**Proof.** Fix $w$. Define new layer corrections by $\widetilde S_{-1,0}(x,y)=S_{-1,0}(x,y+w)$, $\widetilde S_{0,1}(y,z)=S_{0,1}(y+w,z)$, $\widetilde S'_{0,1}(y,z)=S'_{0,1}(y+w,z)$. By (G) each has the law of the original layer, and by (L) the triple has the law of the original triple. Let $\widetilde F,\widetilde F'$ be built from the new layers with the unchanged kinetic terms. Then

$$\widetilde F(y)=|y|^2+S_{-1,0}(0,y+w)+S_{0,1}(y+w,0)=F(y+w)-2\langle y,w\rangle-|w|^2,$$

and the same for $\widetilde F'$. Therefore, substituting $y'=y+w$,

$$\min_y\{\widetilde F(y)-2\langle v,y\rangle\}+|v|^2=\min_{y'}\{F(y')-2\langle v+w,y'\rangle\}+2\langle v+w,w\rangle-|w|^2+|v|^2=\mathcal M(v+w),$$

and the minimizer of the left side is $Y(v+w)-w$. Since $(\widetilde F,\widetilde F')$ has the law of $(F,F')$ as a pair of random functions, the field built from it has the law of the original field; this is the claim. Uniqueness at fixed $v$ reduces by stationarity to $v=0$, which is (C). $\square$

**Corollary 1.** (a) $\mathbb P(|Y(v)-Y'(v)|\le r)=p(r)$ for every $v$. (b) The random measure $\mathrm{MA}(B)=|\{v:Y(v)\in B\}|$ (Lebesgue measure of tilts whose minimizer lies in $B$) is stationary with intensity exactly one: $\mathbb E\,\mathrm{MA}(B)=|B|$.

*Proof.* (a) is immediate. For (b), $\mathrm{MA}(B+w)=|\{v:Y(v+w)-w\in B\}|$ has the law of $\mathrm{MA}(B)$ jointly in $B$, and by Fubini $\mathbb E\,\mathrm{MA}(B)=\int\mathbb P(Y(0)+v\in B)\,dv=|B|$. $\square$

$\mathrm{MA}$ is the Monge–Ampère measure of the convex envelope $\phi$ of $F/2$: with $\psi(v)=\sup_y\{\langle v,y\rangle-F(y)/2\}$ one has $Y(v)\in\partial\psi(v)$ and $v\in\partial\phi(y)\iff y\in\partial\psi(v)$, so $\mathrm{MA}(B)=|\partial\phi(B)|$.

### Proposition 2 (collisions are maximal at equal tilt)

Let $\mathcal B$ be the partition of $\mathbb R^2$ into squares of side $r$ with an independent uniform random offset, and $\bar p_r=\mathbb P(Y,Y'\text{ in the same square})$. Then for all $v,v'$,

$$\mathbb P\big(Y(v),Y'(v')\text{ in the same square}\big)\le\bar p_r\le p(\sqrt2\,r),$$

and consequently

$$\mathbb E\,\mathrm{MA}'\big(B_{r/2}(Y)\big)=\int_{\mathbb R^2}\mathbb P\big(|Y(0)-Y'(v')|\le r/2\big)\,dv'\ \le\ C\,M^2\,p(\sqrt2\,r)+\mathbb P\big(|Y|+|Y'|>M-r\big)\quad\text{for every }M\ge1 .$$

By (G) on the future layer alone, tilting $G'$ by $v'$ has, given $H$, the law of moving the future endpoint by $2v'$. So the first inequality says: *two geodesics with a shared past and independent futures collide most often when their future endpoints coincide.*

**Proof.** Given $H$, $Y(v)$ is a function of $G$ and $Y'(v')$ of $G'$, so they are conditionally independent. With $\mu^v_H(B)=\mathbb P(Y(v)\in B\mid H,\mathcal B)$,

$$\sum_{B\in\mathcal B}\mathbb P(Y(v)\in B,Y'(v')\in B)=\mathbb E\sum_B\mu^v_H(B)\mu^{v'}_H(B)\le\tfrac12\mathbb E\sum_B\big(\mu_H^v(B)^2+\mu_H^{v'}(B)^2\big).$$

By Theorem 1, $\mathbb E\sum_B\mu^v_H(B)^2$ is the same-square probability of $(Y,Y')$ for the partition $\mathcal B-v$, which has the law of $\mathcal B$. This gives the first inequality; the second is the diameter of a square. For the integral, the identity is Fubini. Two points within $r/2$ share a square with probability at least $1/4$ under the random offset, so the integrand is at most $4\bar p_r$ everywhere. On $|v'|>M$ the event forces $|Y|>(M-r)/2$ or $|Y'(v')-v'|>(M-r)/2$, and $Y'(v')-v'$ has the law of $Y'$; integrate using (T). $\square$

### Proposition 3 (a strip collision already has the full collision exponent)

For every unit vector $e$,

$$\frac2\pi\,r\int_r^\infty\frac{p(\rho)}{\rho^2}\,d\rho\ \le\ \mathbb P\big(|\langle Y-Y',e\rangle|\le r\big)\ \le\ r\int_r^\infty\frac{p(\rho)}{\rho^2}\,d\rho .$$

In particular $\mathbb P(|\langle Y-Y',e\rangle|\le r)\ge\frac1\pi\,p(r)$, and if $p(\rho)\le C\rho^{\theta}$ on $(0,1]$ with $\theta<1$ then $\mathbb P(|\langle Y-Y',e\rangle|\le r)\le C'r^{\theta}$.

**Proof.** By (O) the law of $Y-Y'$ is rotation invariant, so with $R=|Y-Y'|$ and an independent uniform direction, $\mathbb P(|\langle Y-Y',e\rangle|\le r)=\mathbb E\,\beta(r/R)$, $\beta(u)=\frac2\pi\arcsin\min(1,u)\in[\frac2\pi\min(1,u),\min(1,u)]$. Integration by parts gives

$$\mathbb E\min(1,r/R)=p(r)+r\int_r^\infty\rho^{-1}\,dp(\rho)=r\int_r^\infty\rho^{-2}p(\rho)\,d\rho .$$

The lower bound $\frac1\pi p(r)$ uses $\rho\in[r,2r]$ and monotonicity of $p$. The upper bound under $p\le C\rho^\theta$ is $r\int_r^1\rho^{\theta-2}d\rho+r$. $\square$

**Consequence.** $\theta<1$ is exactly $\kappa>1/5$. In that range, conditionally on the two midpoints lying in a common strip of width $r$, they lie in a common disc of radius $r$ with conditional probability $r^{o(1)}$. There is no independent second coordinate. Any argument of the type "a one-coordinate bound $\lesssim a(r)$, applied once per transverse coordinate" (which would give $p\lesssim a^2$ and $\kappa\le1/4$) must fail at its second application. The trivial inclusion that such an argument would rest on is still true: the slope cell $\partial\phi'(y)$ of a hull vertex is contained in the product of the slope windows of the two restrictions of $F'/2$ to the coordinate lines through $y$. Proposition 3 shows the two windows are almost perfectly dependent.

### Theorem 4 (conservation of mixed Monge–Ampère mass; $d_\perp=2$ only)

Let $\phi,\phi'$ be the convex envelopes of $F/2,F'/2$. For convex functions on $\mathbb R^2$ define the mixed measure by polarization, $\widetilde{\mathrm{MA}}(\phi,\phi')=\frac12\big(\mathrm{MA}_{\phi+\phi'}-\mathrm{MA}_\phi-\mathrm{MA}_{\phi'}\big)\ge0$. Then $\widetilde{\mathrm{MA}}(\phi,\phi')$ is a stationary random measure of intensity exactly one:

$$\mathbb E\,\widetilde{\mathrm{MA}}(\phi,\phi')(A)=|A| .$$

This holds for every coupling of two profiles for which the joint field of Theorem 1 is stationary; the value one does not depend on how correlated $F$ and $F'$ are. Moreover every common atom carries mixed mass at least the area of the overlap of the two slope cells:

$$\widetilde{\mathrm{MA}}(\phi,\phi')(\{y\})\ \ge\ \sqrt{|\partial\phi(y)|\,|\partial\phi'(y)|}\ \ge\ |\partial\phi(y)\cap\partial\phi'(y)| .$$

Consequently, writing $\mathsf X$ for the intensity of the part of $\widetilde{\mathrm{MA}}(\phi,\phi')$ not carried by common atoms,

$$\mathbb P(Y=Y')\ \le\ 1-\mathsf X .$$

When the hull vertex sets are locally finite, $\phi,\phi'$ are piecewise affine on two triangulations $\mathcal T,\mathcal T'$ of the cut plane, and the part of the mixed measure off the common vertices is carried by the transversal crossings of an edge $\epsilon$ of $\mathcal T$ with an edge $\epsilon'$ of $\mathcal T'$, with mass $\frac12|j_\epsilon\times j_{\epsilon'}|$, where $j_\epsilon$ is the jump of $\nabla\phi$ across $\epsilon$. Thus

$$\mathbb E\Big[\sum_{y\ \mathrm{common\ vertex\ in}\ A}V\big(\partial\phi(y),\partial\phi'(y)\big)+\sum_{\epsilon\cap\epsilon'\in A}\tfrac12\,|j_\epsilon\times j_{\epsilon'}|\Big]=|A|,$$

with $V$ the mixed area. *Collisions are exactly the mixed mass that fails to be spent on crossings of the two hull triangulations.*

**Proof.** *Nonnegativity.* For smooth convex functions the density of the mixed measure is $\frac12(\phi_{11}\phi'_{22}+\phi_{22}\phi'_{11}-2\phi_{12}\phi'_{12})\ge0$, the mixed discriminant of two nonnegative matrices. Monge–Ampère measures are weakly continuous under locally uniform convergence of convex functions, so the inequality passes to general convex functions by mollification.

*Stationarity.* By Theorem 1 and Legendre duality the set-valued fields $\partial\phi(y)-y$ and $\partial\phi'(y)-y$ are jointly stationary in $y$, and $\partial(\phi+\phi')=\partial\phi+\partial\phi'$ for finite convex functions. So all three Monge–Ampère measures are jointly stationary.

*Intensities.* Let $\chi$ be a finite convex function on $\mathbb R^2$ and $\lambda>0$, and suppose every $g\in\partial\chi(y)$ with $|y|\le R$ satisfies $|g-\lambda y|\le M$. Then

$$B_{\lambda R-M}\ \subset\ \partial\chi(\overline{B_R})\ \subset\ B_{\lambda R+M}.$$

The right inclusion is the hypothesis. For the left, let $|p|<\lambda R-M$ and let $y^*$ minimize $\chi-\langle p,\cdot\rangle$ on $\overline{B_R}$. If $|y^*|=R$, the first-order condition gives $g\in\partial\chi(y^*)$ and $t\ge0$ with $g-p=-t\,y^*/R$, so $|g-\lambda y^*|=|p-(t+\lambda R)y^*/R|\ge\lambda R-|p|>M$, a contradiction. So $y^*$ is interior and $p\in\partial\chi(y^*)$. Apply this with $\lambda=1$ to $\phi$ and $\phi'$ and with $\lambda=2$ to $\phi+\phi'$, with $M=M_R$ the largest displacement $|g-y|$ over $|y|\le R$ for $\phi$ and $\phi'$ (and $2M_R$ for the sum). By (T), $\mathbb E M_R^2=o(R^2)$. Hence $\mathbb E\,\mathrm{MA}_\phi(B_R)/(\pi R^2)\to1$, likewise for $\phi'$, and $\mathbb E\,\mathrm{MA}_{\phi+\phi'}(B_R)/(\pi R^2)\to4$. A stationary random measure with finite mean has $\mathbb E\mu(A)=c|A|$, so the intensities are $1,1,4$ and the mixed intensity is $(4-1-1)/2=1$.

*Common atoms.* $\mathrm{MA}_{\phi+\phi'}(\{y\})=|\partial\phi(y)+\partial\phi'(y)|\ge\big(|\partial\phi(y)|^{1/2}+|\partial\phi'(y)|^{1/2}\big)^2$ by Brunn–Minkowski for compact convex sets. Subtract the two single masses and halve. The last inequality is $\sqrt{|K||K'|}\ge|K\cap K'|$.

*Collision bound.* For almost every $v$ the minimizers are unique and $Y(v)=Y'(v)=y$ iff $v\in\partial\phi(y)\cap\partial\phi'(y)$. So $\sum_{y\in A}|\partial\phi(y)\cap\partial\phi'(y)|=|\{v:Y(v)=Y'(v)\in A\}|$, whose mean is $|A|\,\mathbb P(Y=Y')$ by Theorem 1 and Fubini. It is dominated by the common-atom part of the mixed measure on $A$, whose mean is $(1-\mathsf X)|A|$.

*Piecewise affine case.* The measure $\mathrm{MA}_{\phi+\phi'}$ is carried by the vertices of the overlay of $\mathcal T$ and $\mathcal T'$. At a vertex of $\mathcal T$ interior to a triangle of $\mathcal T'$ the function $\phi'$ is affine, so the mass equals that of $\mathrm{MA}_\phi$ and the mixed mass is zero. At a transversal crossing the gradient image of a neighbourhood is the parallelogram spanned by $j_\epsilon,j_{\epsilon'}$, of area $|j_\epsilon\times j_{\epsilon'}|$, while $\phi,\phi'$ separately carry no mass there. At a common vertex the mixed mass is the mixed area by definition. $\square$

**Scope of Theorem 4.** In the continuum limit $\mathbb P(Y=Y')=0$, so the collision bound is informative only after the cut is discretized (midpoints restricted to a lattice of mesh $r$, for which Theorem 1 holds with $w$ in that lattice and the same proof gives the statement with $A$ a fundamental cell). I did not prove that the lattice-restricted coincidence probability is comparable to $p(r)$. More importantly, the identity is a sum of nonnegative terms equal to one at every scale. It contains no information on how fast the common-atom share decays with the mesh, which is the exponent $\theta$. It is an exact two-dimensional bookkeeping law, not a bound.

## 3. The scaling identity: what $1/4$ and $2/7$ mean geometrically

This section reads the base covariance-derivative identity as an equality of exponents. Steps (i)–(iii) are the base's; step (iv) is heuristic.

Take two initial penalties, one centred at $0$ and one at $\varrho\in\mathbb R^2$, free terminal position, minima $\Phi_0,\Phi_\varrho$ with minimizing paths $P,Q$, and $W_*=\Phi_0-\Phi_\varrho$. For a mesh $h=1/N$, a unit vector $e$, and $\dot\Phi_i=e\cdot(2Q_{ih}-Q_{(i-1)h}-Q_{(i+1)h})/h$ (the bend of $Q$ at the $i$-th node):

- **(i)** $\ \Sigma:=-\partial_{e}\,\mathrm{Cov}(\Phi_0,\Phi_\varrho)=\sum_i\mathbb E[\Phi_0\dot\Phi_i]$, and the left side does not depend on $h$;
- **(ii)** $\ \mathbb E[\dot\Phi_i\mid\Phi_\varrho,\text{time exterior}]=0$, hence $\mathbb E[\Phi_0\dot\Phi_i]=\mathbb E[W_*\dot\Phi_i]$;
- **(iii)** the $i$-th term vanishes unless, at that node, the entrance of the winning path is within $w(h)$ (up to logarithms) of the region where the other penalty wins; there $|\dot\Phi_i|\lesssim w(h)/h$ and the relevant lag window has length $\lesssim a(h)$. Summing absolute values gives the base bound $|\Sigma|\lesssim w(h)a(h)/h=h^{(3\kappa-1)/2+o(1)}$, which is the proof of $\kappa\le1/3$.

For $\kappa<1/3$ the bound in (iii) diverges as $h\to0$ while $\Sigma$ is fixed. At separation $|\varrho|\asymp w(s)$ one has $|\Sigma|\asymp a(s)^2/w(s)$ on average over a dyadic range of $|\varrho|$, because $\mathrm{Var}(\Phi_0-\Phi_\varrho)\asymp a(s)^2$. Therefore the ratio of the signed sum to the bound in (iii) is

$$\frac{|\Sigma|}{w(h)a(h)/h}\ \asymp\ \frac{g(h)}{g(s)},\qquad g(h)=\frac{w(h)}{a(h)^2}=\sqrt{\frac{h}{a(h)^3}}\ ,\qquad\text{i.e.}\quad\Big(\frac{w(h)}{w(s)}\Big)^{1-2\alpha+o(1)} .$$

This much is rigorous given the base estimates: it is a lower bound on how much sign the terms in (i) must retain.

- **(iv) (heuristic)** The unsigned sum is of the order of the bound in (iii), and the sign of a term is the cosine of the angle between $e=\hat\varrho$ and the direction in which the two paths approach each other at separation $w(h)$ just before they merge (equivalently, the normal of the competition interface at the merge point at that resolution). In one transverse dimension the paths are ordered and the cosine is one.

Accepting (iv):

$$\boxed{\ \mathbb E\cos\angle\big(\hat\varrho,\ \hat\delta_{\rm merge}(\rho)\big)\ \asymp\ \Big(\frac{\rho}{|\varrho|}\Big)^{\omega},\qquad\omega=1-2\alpha=\frac{1-3\kappa}{1+\kappa}\ }$$

where $\hat\delta_{\rm merge}(\rho)$ is the direction of the separation vector of the two geodesics when they are at distance $\rho$ on their final approach.

| $\kappa$ | $1/3$ | $2/7$ | $1/4$ | $7/29$ | $1/5$ |
| --- | --- | --- | --- | --- | --- |
| $\omega$ | $0$ | $1/9$ | $1/5$ | $2/9$ | $1/3$ |
| cosine retained per halving of separation, $2^{-\omega}$ | $1$ | $0.926$ | $0.871$ | $0.857$ | $0.794$ |
| rms rotation per halving if the direction diffuses, $\sqrt{2\omega\ln2}$ | $0^\circ$ | $22.5^\circ$ | $30.2^\circ$ | $31.8^\circ$ | $38.9^\circ$ |

So, in this reading:

- $\kappa_+<1/3$ because in two transverse dimensions the approach direction of two merging geodesics is not frozen; this is the Braids cancellation.
- $\kappa_+<2/7$ is the statement that the approach direction loses more than $7.4\%$ of its correlation each time the separation halves; $\kappa_+<1/4$ needs more than $12.9\%$; the conjectured $7/29$ corresponds to $14.3\%$.
- The margin between $1/4$ and the conjectured truth is $1.6^\circ$ of rms rotation per halving.

A companion heuristic, under the additional assumption that the same angular exponent holds at typical points of the interface: the set where the difference of the two source profiles is not locally constant has codimension $\alpha$, a single-lag competition interface in the cut plane has dimension $d_1=2-2\alpha$, and $\kappa=(2-d_1)/(2+d_1)$. Then $\kappa<1/3,\,2/7,\,1/4$ correspond to $d_1>1,\,10/9,\,6/5$. I did not test this.

## 4. Numerical falsification test of the boxed law

**Model.** Zero-temperature directed polymer in $2+1$ dimensions: sites $(t,x)$, $x$ on a $256\times256$ torus, five moves per step (stay or one of four unit steps), i.i.d. Exp(1) site weights, flat start, $T=3000$ steps, 16 independent environments. Single core, `nice -n 19`, no OpenMP. Code `angle.cpp`, aggregation `agg.py`, raw output `run1.out` in the track273 folder.

**Measurement.** For two sinks at separation $a$ on the final plane, follow both backward geodesics until they coalesce. For $\rho=a/2^j$ record the direction of the separation vector at the last time before coalescence at which the separation is at least $\rho$. Report $\cos_1=\mathbb E\cos(\text{angle to }\hat a)$, the second harmonic $\cos_2$, and "step", the mean cosine between the directions at consecutive scales $\rho$ and $2\rho$. Standard errors are across the 16 environments (pairs inside one environment are strongly correlated). Pairs that do not coalesce within $T$ are discarded: 18%, 30%, 51% for $a=16,32,64$.

| $a$ | $\rho$ | $\cos_1$ | $\cos_2$ | step | $-\log_2(\text{step})$ |
| --- | --- | --- | --- | --- | --- |
| $(32,0)$ | 16 | $0.592\pm0.016$ | $0.197\pm0.027$ | $0.814\pm0.010$ | 0.30 |
| | 8 | $0.495\pm0.011$ | $0.097\pm0.021$ | $0.820\pm0.006$ | 0.29 |
| | 4 | $0.388\pm0.014$ | $0.037\pm0.023$ | $0.826\pm0.011$ | 0.28 |
| | 2 | $0.349\pm0.018$ | $0.041\pm0.031$ | $0.835\pm0.011$ | 0.26 |
| $(23,23)$ | 16.3 | $0.623\pm0.014$ | $0.243\pm0.036$ | $0.816\pm0.010$ | 0.29 |
| | 8.1 | $0.502\pm0.016$ | $0.092\pm0.033$ | $0.826\pm0.009$ | 0.28 |
| | 4.1 | $0.387\pm0.022$ | $-0.054\pm0.031$ | $0.822\pm0.009$ | 0.28 |
| $(64,0)$ | 32 | $0.727\pm0.020$ | $0.332\pm0.049$ | $0.815\pm0.017$ | 0.30 |
| | 16 | $0.582\pm0.036$ | $0.142\pm0.050$ | $0.828\pm0.018$ | 0.27 |
| | 8 | $0.495\pm0.028$ | $0.048\pm0.036$ | $0.801\pm0.017$ | 0.32 |
| | 4 | $0.375\pm0.028$ | $0.012\pm0.042$ | $0.808\pm0.021$ | 0.31 |

The mean sine is zero within errors in every row, as reflection symmetry requires. Axis and diagonal separations agree.

**What it shows.**

- The approach direction decorrelates as a power of the separation, with a scale-independent factor $0.82\pm0.01$ per halving, i.e. an exponent $0.27$–$0.30$. The second harmonic decays roughly four times faster in the exponent, consistent with diffusion of the angle, at about $36^\circ$ rms per halving.
- The prediction from $\kappa=7/29$ is $0.857$ per halving (exponent $0.222$). The measured decorrelation is faster. It lies on the favourable side of both thresholds ($0.871$ for $1/4$, $0.926$ for $2/7$).

**What it does not show.**

- It is not a sharp test of the boxed law. The measured quantity is the unweighted geometric direction; the identity involves the bend weighted by lag windows. The two need not have the same exponent.
- The system is far from asymptotic. The height variance in the same runs grows from $1.14$ at $t=16$ to $1.74\pm0.05$ at $t=2048$, a local exponent $2\kappa_{\rm eff}\approx0.14$ at the largest times (about $0.33$ after subtracting a constant offset), against the expected $0.48$. An effective $\kappa_{\rm eff}\approx0.22$ at these scales would give $\omega=0.28$, which matches the measurement, but this is a consistency remark, not a fit.
- It cannot separate $1/4$ from $7/29$: that needs the per-halving factor to $\pm0.005$ in the asymptotic regime, on the weighted quantity.

## 5. The exact remaining obstacle

**Statement.** In the $\kappa_+$-selected directed limit, bound the signed sum in (i) by the unsigned bound in (iii) times $h^{\omega_0}$ along a sequence $h\downarrow0$. Then $\kappa_+\le(1-2\omega_0)/3$ by the base argument with the extra factor. The targets are $\omega_0>1/14$ (for $2/7$) and $\omega_0>1/8$ (for $1/4$), in the time variable $h$; in the separation variable these are $1/9$ and $1/5$.

**Why it is not closed.** Every tool available in the base, and every one I constructed, is of one of two kinds.

- *Exact identities from symmetry*: the variance/collision identity, shear covariance and its consequences (Theorem 1, Corollary 1, the degree and mixed-mass laws of Theorem 4, the signed-area identities of the base). Each fixes a total and is scale-free. Combined, they reproduce $\theta=2-3\alpha$ and the boxed law, i.e. they relate exponents to each other consistently, but they never produce a second independent equation for $\alpha$. I checked this for the energy martingale, the momentum (endpoint-gradient) martingale, the third cumulant, and the mixed Monge–Ampère mass; in each case the identity is satisfied identically by the scaling ansatz for every $\kappa$.
- *Positive-probability constructions* (resampling, forced meetings, exchanging two separated paths): these give a rotation of the approach direction with some probability $c>0$ per block of scales, with $c$ and the block length not quantified. That is the Braids exponent, and it cannot be pushed to a number: reaching $2/7$ needs, for some scale ratio $K$, re-randomization of the direction with probability at least $1-K^{-1/9}$ across a factor $K$ in separation, and the rate at which this probability tends to one as $K\to\infty$ is the unknown exponent itself.

The same circularity appears on the collision side: $p(r)$ is a persistence probability, a product over scales of per-scale survival factors, equal to $2^{-(1-2\kappa)}$ per dyadic time scale: $0.794$ at $1/3$, $0.743$ at $2/7$, $0.707$ at $1/4$, $0.699$ at $7/29$. A proof of $2/7$ must certify a per-scale constant to within $0.05$; a proof of $1/4$ to within $0.008$ of the conjectured truth. No soft argument does that.

**What would close it.** One of:

1. an exact identity for a *second angular harmonic* of the approach direction (the base identity is the first harmonic, generated by translations of a source); if the angle diffuses, the second harmonic has exponent $4\omega$, and an independent evaluation of it would determine $\omega$. I looked for a symmetry generating it and found none (Section 6, twist and strain);
2. a monotonicity in scale of the per-halving cosine together with one explicit evaluation at a solvable scale;
3. a lower bound $d_1>10/9$ (or $6/5$) on the dimension of the competition interface together with a proof of the dimension formula of Section 3.

I have no proof of any of the three.

## 6. Routes tried and discarded

- **Product over transverse coordinates** ($p\lesssim a^2$). Dead by Proposition 3 whenever $\kappa_+>1/5$.
- **Monge–Ampère cross-correlation.** $p(r)$ is, up to the one-sided bound of Proposition 2, the mass that the Monge–Ampère measure of $F'$ gives to the $r$-ball around the minimizer of $F$. Convex geometry gives area $\le$ product of widths and Brunn–Minkowski, which lead back to Proposition 3 and Theorem 4. No inequality in the needed direction.
- **Time-dependent rotations ("twist").** The map $(t,x)\mapsto(t,R_{\theta(t)}x)$ would give an angular-momentum identity with a magnetic term $\dot\theta\,(X\times\dot X)$ in the action. It is not a symmetry of the prelimit: the required compensating time shift $U$ must satisfy $\nabla_xU=-\dot\theta\,Jx$, and $Jx$ has curl $2$. The holonomy around a loop of area $w^2$ is of order $a$, the fluctuation scale, so it cannot be neglected. Whether the limit nevertheless has this covariance is open; I could not derive it from (C), (L), (G), (O). Even if true it carries the same dimensional content as shear ($w^2/h\asymp a$) and yields no new exponent relation; applied to the two-source covariance it gives $0=0$ by reflection symmetry.
- **Area-preserving strain** as a generator of the second harmonic. It relates the isotropic model to models with anisotropic kinetic term, not to itself.
- **First-moment (hierarchical) bound on co-minimality**, which gives $\theta\ge2/3$ for Gaussian surrogates. It depends on the lower tail. With the true lower-tail exponent $1/(1-\kappa)$ in place of the Gaussian $2$, the same first-moment computation with independent siblings gives a co-minimality exponent $1-2^{\beta-1}c_2(\beta)$ per logarithm of the number of siblings, $c_2=(\lambda^\beta+2)/(1+\lambda)^\beta$, $\lambda=2^{1/(\beta-1)}$; at $\beta=4/3$ this is $0.21$ instead of the Gaussian $1/3$, i.e. $\theta\approx0.42<1/2$. So that route does not even recover $1/3$ for the true tails.
- **Hypercontractive / $L^1$–$L^2$ inequalities at block scale.** They see only the smallness of block influences, not their geometry, and gain logarithms.

## 7. Summary of status

| Item | Status |
| --- | --- |
| $\kappa_+<1/4$ | not proved |
| $\kappa_+<2/7$ | not proved |
| Theorem 1, Corollary 1, Propositions 2–3, Theorem 4 | proved here from (C), (L), (G), (O), (T); none bounds $\kappa_+$ |
| Lower bound $g(h)/g(s)$ on the retained sign in the base identity | follows from the base estimates |
| Boxed angular law and the table of thresholds | scaling-level; step (iv) heuristic |
| Interface dimension $d_1=2-2\alpha$ | heuristic, untested |
| Numerics | one run, pre-asymptotic, does not falsify the boxed law, does not resolve $1/4$ |
