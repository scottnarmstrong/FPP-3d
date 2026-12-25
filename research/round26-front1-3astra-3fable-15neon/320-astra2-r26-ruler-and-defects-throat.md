# Track 320 · A centered line defect and an isotropic long-range ruler

The same bounded random field can be used in a cylinder or throughout space. In a cylinder of radius $R$, the critical amplitude of a **centered** perturbation with correlation length $R$ is
$$
                         u_c(R)\asymp \mathsf c(R)^{3/4}.
\tag{1}
$$
There is an exact limiting experiment on the binding side. As $R\to\infty$, $u\downarrow0$, $u/u_c(R)\to\infty$, the gain divided by $u^{4/3}$ tends to a strictly positive constant determined by the added field alone. On the other side the gain vanishes identically. The unbinding estimate works for a sum over **all** dyadic radii with a separate small constant times $\mathsf c(R)^{3/4}$ allowed at each radius. The changes need not be paid for by a summable sequence of fractions of these allowances.

Thus the isotropic covariance power $\Gamma$ and the deterministic trap power $\theta$ are related by $\Gamma=3\theta/2$ in an actual perturbation theorem. For the spatially homogeneous sum I prove an undirected version of the ruler theorem, including equal **uniform** indices for marks strictly above a universal ceiling $K<1/3$. At the ceiling I get the pointwise exponent and the upper index. The proof uses conditional expectations of confined costs. It does not require the speed of a truncated environment to approximate the true speed to fluctuation accuracy.

**The original equality remains open.** The most direct estimate is Theorem 4 in Section 8. Start the noise at the width of a base trip $m$ and measure the relative response of the standard deviation at $Mm$. With the mark set to the original $\kappa_+$, I obtain
$$
 \kappa_+-\kappa_-
 \le {4\over 3+\Gamma}\liminf_{M\to\infty}
        {\log(1+\mathcal L_{\kappa_+}(M))\over\log M},
 \qquad \Gamma={3(1-\kappa_+)\over1+\kappa_+}.
$$
Here $\mathcal L$ is a one-sided sensitivity to amplitude, finite at each fixed dilation. I have no subpower estimate on it. Theorem 5 gives an explicit calibration at $\Gamma=3/2$ that works at every base distance and every large dilation, even for an amplitude tending to zero. Theorem 6 reduces the comparison at $\kappa_+$ to a bounded probability. Take two independent trips in each medium and ask which pair has the smaller time difference. A split of the indices forces the perturbed pair's chance to become arbitrarily small at late bases for **every** large dilation.

The separate consequence in Section 6 is a two-scale comparison involving only centered defect speeds. If the indices differ, at every intermediate mark and every sufficiently large dilation, one can take arbitrarily large initially unbound cylinders to any prescribed fraction of the limiting Gaussian gain, while other initially critical cylinders remain completely unbound. Ruling out even one such response along an unbounded sequence of dilations would suffice at that mark. I obtain no improved numerical lower bound for the unperturbed exponent.

## 1. Models, inputs and statements

Take the time-constant-one medium of *Defects v1*. Thus $\rho=h(f*\mathcal W)$ on $\mathbb R^3$, with nonnegative nonzero smooth radial unit-ball kernel $f$, white noise $\mathcal W$, and bounded strictly positive $C^2$ response $h$ bounded away from zero, with bounded first two derivatives and first derivative of strict constant sign. Write $x=(x_1,x_\perp)$, $T$ for the infimum of $\int\rho\,ds$ and
$$
 a(n)=\mathop{\rm sd}T(0,ne_1),\qquad w(n)=\sqrt{na(n)}.
$$
I use $\kappa_-,\kappa_+$ for the supremal lower and infimal upper powers in comparisons of $a(N)/a(n)$ with powers of $N/n$, up to constants, for all $N\ge n$ sufficiently large. Write $\underline\kappa,\overline\kappa$ for the pointwise lower and upper logarithmic exponents. A statement about just one fixed power trap generally concerns $\underline\kappa$.

The original-model inputs from Sections 2, 4 and 5 of `papers/defects-v1/defects.tex` are as follows.

* For some $50/1099<\beta_0\le\beta_1<1/3$, the two ratio inequalities hold with powers $\beta_0,\beta_1$. Also $\|T(0,ne_1)-n\|_{\psi_1}\le C a(n)$, where $\|Z\|_{\psi_1}=\inf\{b>0:\mathbb E e^{|Z|/b}\le2\}$.
* For every fixed $k$ and error probability $\xi>0$, there is a $\delta>0$ such that in a longitudinal interval of length $n$, if three points $p,z,q$ are within $\delta w(n)$ of the axis and $T(p,z)+T(z,q)\le T(p,q)+\delta a(n)$, then $z_1$ is within $n/k$ of $p_1$ or $q_1$. This holds simultaneously with probability at least $1-\xi$ for large $n$. This is the finite-scale consequence of line polarity, Theorem D(1).
* The confinement cost per unit distance in the cylinder of radius $w(n)$ is comparable to $a(n)/n$ (Theorem B). The deterministic additive trap $W$ has zero gain if $W\le\varepsilon_1\mathsf c$, and binds if $W(R)>\mathsf c(R)$ somewhere, subject to the boundedness convention of that theorem.

The homogeneous construction takes its mark and the idea of testing a record with a weak tail from Track 311, `research/round24-front1-opus56-max/311-opus56-wildcard-new-framework-throat.md`. Section 7 specifies the additional directed-law inputs. The local estimates there adapt the box and row arguments of Sections 2–3 of `papers/braids-v1/braids.tex`. These are mathematical proofs from the stated inputs. The new arguments have not been formalized.

For large $R$ choose any $n_R$ with $w(n_R)=R$. Such choices exist by continuity and divergence. Eliminating the time ratio in the growth bounds gives, for $R\ge r\gg1$,
$$
 c(R/r)^{-d_0}\le {\mathsf c(R)\over\mathsf c(r)}
       \le C(R/r)^{-d_1},\qquad
 d_i={2(1-\beta_i)\over1+\beta_i},\quad 1<d_1\le d_0<2 .
\tag{2}
$$
Indeed $R/r=(N a(N)/(n a(n)))^{1/2}$ and the cost ratio is comparable to $(a(N)/a(n))/(N/n)$ for $N=n_R,n=n_r$. A reversed ordering forces both ratios to be bounded above and below. Bounded radii down to one can be included by monotonicity and positivity of $\mathsf c$.

### The random field

Fix nonnegative smooth radial kernels $g,j$ of compact support in the unit ball, positive near zero, with $\int j=1$. Independently of the background, let
$$
 X=j*\tanh(g*\mathcal B)
$$
where $\mathcal B$ is white noise in three dimensions. Write $X_R$ for independent copies, one per radius used. Then $X$ is centered, isotropic, bounded by one, and has bounded derivatives of each fixed order, deterministically. Its dependence range is at most four. Each value is increasing in the driving white noise. Its covariance $C_X$ is nonnegative, vanishes outside a ball and is positive near zero. For the last claims, condition on finite grid averages of white noise and use the product association inequality, then refine. Nonconstancy follows by translating the noise by a strictly positive function on the determining ball. The outer convolution gives the deterministic derivative bounds. This particular construction allows us to use the same noise in both theorems.

Take a smooth radial $0\le\phi\le1$ in the transverse plane, supported in $B_1$ and equal to one on $B_{1/3}$. The localized density and gain are
$$
 \rho_{\bf u}(x)=\rho(x)\left(1+\sum_R u_R\phi(x_\perp/R)X_R(x/R)\right),
 \qquad G({\bf u})=1-\lim_{m\to\infty}{\mathbb E T^{\bf u}(0,me_1)\over m}.
\tag{3}
$$
Take one real radius $R\ge1$ or the dyadic radii $2^j$, $j\ge0$, with $\sum_R |u_R|\le1/2$. For a single radius write $G_R(u)$. Limits follow by axial stationarity and subadditivity. Averaging over any subset of the fields can only increase the expected passage time, by the infimum inequality. Thus $G({\bf u})\ge G_R(u_R)\ge0$. At one radius $G_R$ is even, convex and Lipschitz on $[-1/2,1/2]$. For Lipschitz continuity use the deterministic length bound for minimizers. Let $u_c(R)$ be the largest zero in $[0,1/2]$.

**Theorem 1 (centered defects).** There is $e>0$ such that
$$
 |u_R|\le e\,\mathsf c(R)^{3/4}\quad\text{for every }R
                  \quad\Longrightarrow\quad G({\bf u})=0 .
\tag{4}
$$
There is a constant $\Pi\in(0,\infty)$, depending only on $X,\phi$, such that
$$
 R\to\infty,\quad u\to0^+,\quad u/\mathsf c(R)^{3/4}\to\infty
         \quad\Longrightarrow\quad G_R(u)/u^{4/3}\to\Pi .
\tag{5}
$$
In particular (1) holds. The proof of (5) uses sublinearity of the background errors in the new units. It needs no assumption of a common growth exponent.

**Theorem 2 (homogeneous ruler).** Drop $\phi$ in (3) and put $u_R=\epsilon R^{-\Gamma/2}$ at every dyadic radius. Use $1<\Gamma<3$, $\epsilon>0$ with $\sum_R u_R\le1/2$, and write
$$
 k={3-\Gamma\over3+\Gamma},\qquad A(t)=\epsilon^{4/(3+\Gamma)}t^k .
\tag{6}
$$
With $S$ denoting a background model and $S_\epsilon$ the perturbed one, there is a model-independent $K$ with $\kappa_+(S)\le K<1/3$ for every original background $S$. For $k>50/1099$, the standard deviation $a_\epsilon$ of the new metric satisfies
$$
 a_\epsilon(t)\gtrsim A(t),\qquad
 50/1099<\kappa_-(S_\epsilon)\le\kappa_+(S_\epsilon)\le\max(K,k).
\tag{7}
$$
If $k>K$, then $a_\epsilon(t)\asymp A(t)$ for all sufficiently large $t$. If $k=K$, then $\underline\kappa(S_\epsilon)=\overline\kappa(S_\epsilon)=\kappa_+(S_\epsilon)=K$. At $k=K$ the uniform lower index is left open. In particular every $1<\Gamma\le3/2$ gives the two-sided comparison. The threshold distance may depend on $\epsilon$. The ceiling used here is defined by a directed-law class in Section 7. I do not identify it with the supremum for a smaller class of realizable limits.

For $|x|\gg1$ the covariance of the independent multiplier is comparable to $\epsilon^2 |x|^{-\Gamma}$. This follows by summing $R^{-\Gamma}C_X(x/R)$ and using the lower bound near zero. This ruler is smooth, isotropic, bounded and multiplicative. It is a dyadic realization of the covariance power. No assertion about an arbitrary Gaussian perturbation inside $h$ is needed.

## 2. A signed integral on a path selected after seeing the field

The difficulty in (4) is that a sign cancellation computed on an independent path says little about an optimizer. We need a bound **simultaneously on every subarc**, allowing one charge for the excess length of the entire curve. The length here is the original random metric length. This choice accounts for the multiplicative form of (3).

Fix a large $n$, write $a=a(n)$ and $w=w(n)$. Constants in this section may depend on fixed box and length factors. Use a center on the axis as origin, translating the noises accordingly. For $r$ the band radius put $W=\max(w,r)$. Consider any rectifiable curve with original cost $L\le Cn$, endpoints in $|x_1|\le Cn,\ |x_\perp|\le C W$, and $L\le C|p-q|$. Orient it so $d=q_1-p_1\ge0$, parametrize by original cost $\tau\in[0,L]$, and put $D=L-d$. Write
$$
 I_r(J)=\int_J \phi(x_\perp(\tau)/r)\,X_r(x(\tau)/r)\,d\tau
$$
for a subinterval $J$. We give the estimates for $c_*w\le r\le n$ with any fixed $c_*>0$.

### A simultaneous bound for the background

There is a nonnegative $U$ with $\|U\|_{\psi_1}\le C$, determined inside a ball of radius $C'n$ for curves in the stated box, such that for $s=2^{-j}n$, $j\ge0$, and $|x-y|\le C s$ in that ball of interest,
$$
 T(x,y)\ge y_1-x_1+c {|y_\perp-x_\perp|^2\over s}
  -C a\,2^{-j\beta_0}
       \big[U+1+j+\log(2+(|x_\perp|+|y_\perp|)/w)\big].
\tag{8}
$$
At $s=n$ the upper bound holds with $+C|y_\perp-x_\perp|^2/n$ and a positive error when $y_1-x_1\ge c n$. We will also use
$$
 L\,(T(p,q)-d)_+
 \le C\big[W^2+n a(1+U+\log(2+W/w))\big]
\tag{9}
$$
for $L\le C|p-q|$ and the endpoint bounds above.

Here are details of the box argument. At a large scale $s$ cover by axial intervals of length $s/32$ and transverse squares of side $w(s)$. For a pair of boxes within $Cs$ extend the first center backwards and the second forwards along the axis by $(2C+4)s$. Join the two extended points. The resulting length exceeds the axial projection by at least $c|\Delta x_\perp|^2/s-Ca(s)$ for any given pair in the boxes. Subtract the costs of access from the extended points. Uniformly over one end box the access cost above its axial projection has positive part of $\psi_1$ norm $O(a(s))$. To see this, subdivide the end box dyadically in all three coordinates. At generation $i$ move the subbox centers toward the access point by an axial distance $B2^{-i}s$, with $B$ fixed larger than twice the initial longitudinal box length in $s$ units and smaller than the access distance in those units. The initial link is axial. Successive links have forward projection comparable to $2^{-i}s$ and transverse length at most $C2^{-i}w(s)$. Their excess lengths sum to $O(a(s))$. The maximum absolute difference between cost and Euclidean length in generation $i$ has norm at most $C(i+1)2^{-i\beta_0}a(s)$ by the point bound and the $O(2^{3i})$ choices. Stop at bounded length and use ellipticity. Reverse this construction at the other end. This proves the claimed lower estimate for one pair. For the upper estimate at positive longitudinal separation comparable to $s$, shorten by a small fixed fraction at both ends, using finer axial boxes if needed, and add the access costs. In particular this gives the upper estimate with $s$ comparable to $d$ whenever $d\gtrsim W$ and $d$ is large.

There are polynomially many pairs in $2^j$ and $2+ (|x_\perp|+|y_\perp|)/w$ in dyadic aperture classes, since $w/w(s)\le C2^{j(1+\beta_1)/2}$. An exponential union bound gives the displayed logarithms with an additive random $U$. For bounded or smaller $s$, absorb $O(s)$ using $a(n)(s/n)^{\beta_0}\gtrsim s$. All point distances used are local by ellipticity. For (9), if $d\lesssim W$ use the deterministic bound. Otherwise take a dyadic $s\asymp d$ (using $s=n$ for $d>n$), multiply the upper estimate by $L\lesssim d$ and use $\sup_j (1+j)2^{-j\beta_0}<\infty$.

### A partial integral bound

Let $F(v,z)=\phi(z)X_r(v,z)$, including any translation of the axial argument. For every $j\ge0$, every interval $J'\subset[-C n,C n]$ of length at most $2^{-j}n$, and every transverse $z$,
$$
 \left|\int_{J'} F(v/r,z)\,dv\right|
 +\left|\int_{J'} \nabla_z F(v/r,z)\,dv\right|
 \le C Z_r(1+j)\sqrt{2^{-j}n r},
 \qquad \mathbb E\exp(cZ_r^2)\le C .
\tag{10}
$$
For a fixed interval of length $l$ and fixed $z$, the integral has sub-Gaussian scale $C\sqrt{lr}$ by cutting into pieces of length $r$, coloring with a fixed number of independent classes and using the bounded-variable exponential inequality. For $l<r$ use the deterministic bound. The same proof for increments in $z$ gains the factor $|z-z'|$ by bounded second derivatives. On a dyadic transverse net of mesh $2^{-i}$ covering the support, compare each point with its parent and allow $(1+i+j)2^{-i}$ times the scale. Union over $O(2^{2i+j})$ tests at level $i$ for dyadic intervals of length $2^{-j}n$ gives a single sub-Gaussian coefficient. Sum in $i$ and use the decomposition of an arbitrary interval into at most two dyadic intervals of each smaller size, allowing a fixed factor for the box. This proves (10). The translation above is fixed for the box and the random bound uses only the noise at longitudinal distances $O(n)$ from the box.

### Using the two bounds

Put $K_0=1+U+LD_+/W^2$. Uniformly for the curves in question,
$$
 \sup_J |I_r(J)|
 \le C\sqrt{nr}\left[ Z_r\sqrt{K_0}+\sqrt{r/n}\,K_0\right].
\tag{11}
$$
More precisely the second term bounds the error of replacing $x_1(\tau)$ by $p_1+\tau$, and the terms of dyadic levels $j\ge m$ after replacement are bounded, in $\sqrt{nr}$ units, by
$$
 C Z_r\sqrt{K_0}\sum_{j\ge m}(1+j)^2 2^{-j\beta_0/2}.
\tag{12}
$$

To prove this let $M=2+\sup|x_\perp|/W$. Apply (8) at scale $n$ to two pieces split at any point, using $s\asymp L$ instead if $L<n$ to obtain a transverse penalty $c|\Delta x_\perp|^2/L$. The factors $2^{-j\beta_0}(1+j)$ are bounded. Hence
$$
 M^2\le C[1+LD_+/W^2+(na/W^2)(1+U+\log(2+W/w)+\log M)] .
$$
Absorb $\log M$ and use $W\ge w$, giving $M^2\le C K_0$. Applying the longitudinal part of (8) to the initial and final pieces gives
$$
 |x_1(\tau)-p_1-\tau|
 \le D_++ C a(1+U+\log(2+W/w)+\log M).
$$
Multiplying by $CL/r$ proves the replacement estimate since $W/r$ is bounded.

For the remaining integral freeze $z=x_\perp/r$ at successive left endpoints of the mesh of size $2^{-j}n$, with a final incomplete interval. If the mesh size $s$ is at most $L$, summing (8) over its pieces gives
$$
 \sum|\Delta x_\perp|^2
 \le C s\left[D_++C(L/s)a\,2^{-j\beta_0}
              (1+U+j+\log(2+W/w)+\log M)\right].
$$
By Cauchy–Schwarz the sum of absolute changes in $z$ is at most
$C\sqrt{K_0}(1+j)^{1/2}2^{j(1-\beta_0)/2}$. This includes the case of one incomplete piece by the bound on $M$. Use (10) on each half mesh interval intersected with $J$, by the mean value formula in $z$, and sum. The coarsest mesh has only boundedly many intervals. Continuity gives the integral in the limit. This proves (11)–(12), including the subarc assertion.

For later use put $E=L-T(p,q)\ge0$. By (9),
$$
 K_0\le C(1+U+E/a).
$$
Consequently for any deterministic collection of coefficients on $r\ge c_* w(n)$ satisfying (4) with small parameter $e$, there is a **local** variable $V_n\ge1$, $\|V_n\|_{\psi_1}\le C_{c_*}$, with
$$
 \sup_J\left|\sum_{r\ge c_*w(n)}u_r I_r(J)\right|
                  \le e C_{c_*}\,[a(n)V_n+E].
\tag{13}
$$
Indeed use $Z_r\sqrt{K_0}\le(Z_r^2+K_0)/2$. At $r=w$ the allowance times $\sqrt{nr}$ is comparable to $e\,a$. At larger radii the relative weights are bounded by $C(r/w)^{1/2-3d_1/4}$ by (2), a summable dyadic series. For $r>n$ use the deterministic $Cn\le C\sqrt{nr}$, so no distant noise is needed for $V_n$. Any deterministic subcollection satisfies the same estimate, with the same dominating variable. This proof works also for a single nondyadic radius.

## 3. Unbinding with a full allowance on every scale

Here is the induction for (4). A perturbed minimizer and each of its subarcs have Euclidean length and original cost at most $\Lambda$ times their endpoint distance, for a fixed $\Lambda$. Write $I(\gamma)$ for the total signed perturbation integrated against original length. Optimality gives
$$
 E(\gamma)\le |I(\gamma)|+|I(\gamma^0)| ,
\tag{14}
$$
where $\gamma^0$ is an original minimizer with the same endpoints. The second term is essential for a centered defect.

For each longitudinal interval $J$ of length $n$ we construct a variable $B_J$ which bounds $|I|$ on **every subarc** of every original or perturbed minimizer with endpoints in $J\times B_{\delta w(n)}$. It depends only on the underlying noises with longitudinal coordinate in $J+[-C_* n,C_* n]$ in physical units. Here $C_*$ is a fixed geometric constant independent of the dilation $k$ below. We require
$$
                          \|B_J\|_{\psi_1}\le\eta a(n).
\tag{15}
$$
The variables bound the signed perturbation on subarcs even when the latter leave the parent cylinder. We construct them from local measurable tests.

Pass from $\ell$ to $n=k\ell$, for a large fixed integer $k$. Tile the longitudinal range that a curve can reach by intervals of length $\ell/4$, with a child window of length $\ell$ centered on each tile. There are at most $Ck$ children. The inner region has transverse radius $\delta w(\ell)$. All bands of radius at most this are supported there. The others satisfy (13) with $c_*=c\delta k^{-(1+\beta_1)/2}$ by the growth bound. Denote the resulting outer bound by
$$
                      A+e C_{k,\delta}E,\qquad
 A=e C_{k,\delta}a(n)V_n.
$$

On any subarc, start at its first inner visit, choose the window centered on the tile of that visit and take the piece through its last inner visit in the window. Repeat on the remainder. For precision, after the last visit time $t_*$ use the first inner visit at a time $\ge t_*$ with longitudinal distance at least $\ell/4$ from the starting visit of that piece, if one exists. The new start can equal $t_*$ when that point is already far from the old start. Any inner visit left over must be outside the previous window and hence at distance at least $3\ell/8$. Thus all omitted gaps are free of inner contributions, apart from endpoints of zero length. A piece can be a singleton. Starting visits are separated in curve length by at least $\ell/4$. There are at most $Ck$ pieces, and any one window is used at most $C$ times, since the subarc between the first and last starts in the same tile has length at most $C\ell$ by the chord bound and $\delta w(\ell)\le\ell$. Each piece is controlled by its child, each gap by (13). Consequently, for either type of minimizer, every subarc has absolute signed perturbation at most
$$
                 C\sum_i B_i+Ck A+ e C'_{k,\delta}E .
$$
For an original minimizer $E=0$. For a perturbed one apply (14) and absorb the last term by taking $e C'_{k,\delta}<1/4$. With fixed geometric $C$ we have a crude bound on both the absolute perturbations and the full excess,
$$
                         B^*=C\sum_i B_i+Ck A .
\tag{16}
$$

Take a fixed enlarged interval of length $C_0 n$ containing the entire reach of such paths. Apply Theorem D(1) with integer parameter at least $C_0 k$, on that interval with exceptional probability $\xi$. Choose $\delta$ small enough for both parent endpoints and all inner visits to fit the theorem at this enlarged scale, by the growth bounds. On its good event, if $B^*\le c_{k,\delta}a(n)$ with $c_{k,\delta}>0$ sufficiently small, all inner visits lie longitudinally within $\ell$ of one of the two endpoints. Indeed their unperturbed triangle deficits are bounded by the full excess. Only a fixed number of tiles can then have starting visits. Repeating the bound for the pieces and gaps, and using (14) on the good event for both curves, improves the subarc bound to
$$
                           C\max_i B_i+C A.
\tag{17}
$$
The geometry test can be defined by the actual triangle inequalities for triples in the enlarged tube, using a countable approximation with closed constraints or a compact minimum of the deficit on the forbidden triples with longitudinal distances at least $2\ell$. In the latter version replace $\ell$ by $2\ell$ in the good-event conclusion, which only changes fixed counts. Its failure probability is at most $\xi$, and it uses only the original noise within $O(n)$ by ellipticity.

Define $B_J$ by (17) on this good event and (16) otherwise. Every child is within $O(n)$ of $J$ and has dependence radius $C_*\ell$, so induction gives the asserted locality by choosing $C_*$ large and $k\ge4$. For an infinite hierarchy of bands it is important here that (13) used a deterministic bound above $n$. The geodesics themselves can depend on arbitrarily remote noise.

For clarity, let $Y_i=B_i/(\eta a(\ell))$, $\tau=\sup a(\ell)/a(k\ell)\le C k^{-\beta_0}$. Child windows split into a fixed number $m$ of independent residue classes. The normalized crude and improved bounds are at most
$$
        C\tau\sum_iY_i+bV_n,\qquad C\tau\max_iY_i+bV_n,
 \qquad b=C_{k,\delta}''e/\eta .
$$
Take $k$ so large that $4Cm\tau<1$ and $(2Ck)^{2C\tau}<1.1$. Then $\mathbb E e^{2C\tau\max Y_i}\le(2Ck)^{2C\tau}$ by Jensen, and $\mathbb E e^{4C\tau\sum Y_i}\le 2^{4C\tau Ck}$ by Hölder over the colors and independence within colors. Choose $\xi$ so small that $(2\xi)^{1/2}2^{C\tau Ck}<1/4$, then choose the geometry parameters and a large starting length $\ell_0$. Choose $\eta$ small and $e/\eta$ sufficiently small for Markov's inequality in (16) to give $\mathbb P(B^*>c_{k,\delta}a(n))\le\xi$ and for $\mathbb E e^{4bV_n}\le1.1$. Cauchy–Schwarz on the good event and Hölder with exponents $2,4,4$ on its complement now give $\mathbb E e^{B_J/(\eta a(n))}<2$. At $\ell_0\le n\le k\ell_0$ use the deterministic bound $C n\sum |u_R|\le C'e n$ and decrease $e$ once more. This proves (15) at every larger length. By (14) or direct evaluation, $|\mathbb E T^{\bf u}(0,ne_1)-\mathbb E T(0,ne_1)|\le\mathbb E B_{[0,n]}=o(n)$. This proves (4).

## 4. The limiting gain when the band dominates

Set
$$
 N=u^{-2/3},\qquad n=RN,\qquad q=R/N=R^2/n=u\sqrt{nR}.
\tag{18}
$$
Under (5), $n/n_R=(\mathsf c(R)^{3/4}/u)^{2/3}$ up to fixed factors, hence $w(n)/R\to0$, $a(n)/q\to0$, and $q\to\infty$. Conversely these first two vanishing ratios imply $u/\mathsf c(R)^{3/4}\to\infty$ by (2) and the growth bounds. All limits below are along arbitrary such sequences. Space transverse to the axis is measured in units $R$, time in units $n$ and cost above longitudinal displacement in units $q$.

Define a two-sided Brownian field $B(v,z)$, $B(0,z)=0$, with independent increments on disjoint temporal intervals and covariance per unit time
$$
 C(z,z')=\phi(z)\phi(z')\int_{\mathbb R}
                         C_X((s,z-z'))\,ds .
\tag{19}
$$
On an absolutely continuous $y$ with square integrable derivative on $[s,t]$, define
$$
 \mathcal I_B(y)=B(t,y(t))-B(s,y(s))
                     -\int_s^t\nabla B(v,y(v))\cdot\dot y(v)\,dv ,
 \qquad
 \mathcal H_B(y)=\tfrac12\int_s^t|\dot y|^2+\mathcal I_B(y).
\tag{20}
$$
The field has a version continuous in time with continuous spatial derivatives through order two on compact sets, as also follows from the convergence below. This definition permits paths depending on the entire field. Let $P_b$ be the supremum of $-\mathcal H_B$ on $[0,b]$ from zero to zero. Let $F_b$ be the supremum on all subintervals of $[0,b]$ with endpoints in the closed unit disk, including the zero value for a degenerate interval. The constant in (5) is
$$
                   \Pi=\lim_{b\to\infty}\mathbb E P_b/b
                      =\lim_{b\to\infty}\mathbb E F_b/b .
\tag{21}
$$

Here is a proof of (21). On a fixed time box (20) bounds the negative action by a constant times $\sup |B|+ b\sup|\nabla B|^2$ after absorbing half the kinetic energy. These random variables have finite means by (10) and the limit argument below. Polygonal approximation makes all the suprema measurable. Pinned expected gains are superadditive. The free gains are subadditive under splitting, since on either side pieces before the first or after the last visit to the disk can be discarded. Such pieces have zero noise integral and nonnegative kinetic energy. On the other hand
$$
        \mathbb E F_b\le \mathbb E P_{b+2}+C(1+\sqrt{b+2}).
\tag{22}
$$
Place the free interval inside $[1,b+1]$. Join each free endpoint to zero by a unit straight trip and wait at zero on the remaining initial and final intervals. The added kinetic cost is at most one. The absolute noise cost of these extensions is bounded by $C(\sup|B|+\sup|\nabla B|)$ on $[0,b+2]$ by (20), of mean $O(\sqrt{b+2})$ by Brownian scaling. This also covers a free gain of zero by waiting throughout. Thus (21) follows by subadditivity and superadditivity, with local boundedness to handle real durations. Positivity follows already at a fixed duration. Compare the zero path with a deterministic path spending a positive interval outside the disk and returning. The difference of their Gaussian integrals has positive variance from that interval. Taking the better of these two gains has strictly positive expectation, since the zero path has mean gain zero.

### Convergence on a fixed box

The primitive
$$
 B_N(v,z)=N^{-1/2}\int_0^{Nv}\phi(z)X_R(l,z)\,dl
$$
converges on bounded time intervals to (19) in the topology of uniform convergence including two spatial derivatives. For finite-dimensional distributions, integrate any linear combination on finitely many disjoint time pieces. Separate blocks of length $N^{1/4}$ in the unscaled variable by gaps of length five. The normalized omitted variance is $O(N^{-1/4})$ plus the vanishing end corrections by finite range. The independent block terms are uniformly $O(N^{-1/4})$ after normalization. Their variance tends by direct integration to (19) and its differentiated versions. The independent triangular array central limit theorem applies. The proof of (10) applies to each of the first three derivatives. It gives tightness in time by the dyadic modulus and in space by the next derivative. This also proves the moment assertions just used.

For comparison with the physical metric write
$$
 F_b^{(n)}={1\over q}\sup_{p,q'\in[0,bn]\times B_R}
                  \{q'_1-p_1-T^{u}(p,q')\},\qquad
 P_b^{(n)}={bn-T^u(0,bne_1)\over q}.
\tag{23}
$$
Here $T^u$ uses one band. We shall prove
$$
 \limsup\mathbb E F_b^{(n)}\le\mathbb E F_b,\qquad
 \liminf\mathbb E P_b^{(n)}\ge\mathbb E P_b .
\tag{24}
$$
Only fixed $b\ge1$ is needed.

For the free supremum orient a maximizing curve with $d\ge0$, possible by reversal. A zero-length path is allowed. Since its gain is nonnegative, (11) gives
$$
 {D_+\over q}\le C_b Z_R\sqrt{1+U+C_b D_+/q}
                  +C_b N^{-1/2}(1+U+C_b D_+/q).
$$
Hence $D_+/q\le C_b(1+U+Z_R^2)$. Also $D_-/q=o_{\mathbb P}(1)$ by (8), as
$$
             {a(n)\over q}\left(1+\log(2+R/w(n))\right)\to0 .
\tag{25}
$$
Here $D_-=\max(-D,0)$. These bounds and (11) give uniform integrability of $F_b^{(n)}$. The maximizing curves have transverse positions bounded in $R$ units in probability, by the bound on $M$ in Section 2. In original cost parametrization,
$$
          \sup_\tau |x_1(\tau)-p_1-\tau|=O_{\mathbb P}(q).
\tag{26}
$$
The signed integral divided by $\sqrt{nR}$ is approximated by the left-endpoint sums of $B_N$ along the transverse path in time $v=(p_1+\tau)/n$. The replacement error is $O_{\mathbb P}(N^{-1/2})$, and (12) controls the fine scales uniformly.

We give the kinetic argument explicitly. The same two-box lower bound used in (8) gives, if the longitudinal difference is bounded below by $c n$ and the endpoints are in a fixed multiple of this box,
$$
 T(x,y)\ge |x-y|-o_{\mathbb P}(q)
\tag{27}
$$
uniformly. For this stronger form, use the line through the two box centers, extend along it, and project the access links onto that line. The center slope is $O_b(R/n)$ and the axial box length must be at most $c' n\,w(n)/R$ to keep the transverse distance from the center chord $O(w(n))$. Choose this latter length, with $c'$ small depending on the longitudinal gap, and transverse side $w(n)$. The access construction after rotation works because the transverse sizes are $O(w(n))$ and the longitudinal sizes at most a small fraction of $n$. The difference between the true length and its projection is $O(a(n))$. For example, there are $O_b((1+R/w(n))^3)$ boxes when the gap is bounded below by a fixed positive multiple of $n$, with a constant also depending on that multiple. The number of pairs is polynomial in $2+R/w(n)$, so (25) pays for the union. Shortening instead gives the matching upper bound. In particular for fixed positive limiting longitudinal separation, the scaled excess of the original distance converges uniformly on bounded boxes to the quadratic kinetic cost by Taylor expansion and $R/n\to0$.

For any subarc of original length $l$ use (8) on the complementary pieces at scale $n$, and on that subarc at scale comparable to $l$. It gives
$$
 {|\Delta x_\perp|^2\over R^2}
       \le C_b\,{l\over n}\left({D_+\over q}
            +{a(n)\over q}\,[1+U+\log(2+MR/w(n))]\right).
\tag{28}
$$
The case $l>n$ uses the fixed box factor. This is equicontinuity, with constant extension past the two ends of the cost interval. Passing to a uniformly convergent subsequence of paths, their time domains converge by (26) to $[s,t]\subset[0,b]$. For any fixed partition strictly inside a nondegenerate limiting interval, (27) on the intervening pieces and (8) on the two end pieces imply
$$
              \liminf D/q\ \ge\
                 \sum_i {|y(v_{i+1})-y(v_i)|^2\over2(v_{i+1}-v_i)} .
$$
Exhaust the ends and refine. The supremum is the Dirichlet energy with factor $1/2$, by weak compactness of the derivatives of the polygonal interpolants and Cauchy–Schwarz in the reverse direction. Thus the limit path is admissible in (20). At each fixed mesh the noise sums converge by uniform convergence and (26), and their tails vanish by (12). For a finite-energy limit path the sum limit is (20), by ordinary summation by parts and absolute continuity. On a collapsing interval (28) and the same finite-mesh argument give zero noise gain.

These subsequence statements may be made on an almost sure representation of a weakly convergent subsequence of the primitives, paths, endpoints, bounds $U,Z_R,D/q$ and the errors in (27) on countably many boxes with rational positive gap and integer aperture, using (25)–(28). Maximizers can be chosen measurably by compactness of bounded-length constant-speed parametrizations and lower semicontinuity of weighted length, or by measurable selection on the completed space. Reparametrization by original cost is measurable by inversion of the accumulated length. This proves the first inequality of (24).

For the second, fix any finite list of polygonal competitors for $P_b$, and connect their prescribed vertices in physical units by original minimizers. Each segment has $D/q$ converging to its kinetic cost by (27) and its upper counterpart. The bound (28) gives tightness. Every subsequential transverse limit on that segment must be its chord, since its energy is at most the energy of the chord. Thus (11)–(12) give joint convergence of the signed integrals to those of the competitors. Uniform integrability follows from (9), (11) and the two-box estimates for these finitely many fixed segments. Taking the best competitor and then exhausting rational polygonal paths proves the second inequality by monotone convergence after including the zero path. Polygonal density in energy and continuity of (20) under strong $H^1$ convergence justify the exhaustion.

## 5. From a bounded window to an infinite route

Subadditivity immediately gives $\liminf G_R(u)/u^{4/3}\ge\mathbb E P_b/b$, since $q/n=u^{4/3}$. An upper bound requires care. A free crossing of an entire infinite transverse plane would have arbitrarily many opportunities far from the defect. Instead group visits to the **support**.

Hold $b,n,R,u$ fixed first and take a minimizing curve from zero to $mbn e_1$. Cover the cylinder by closed longitudinal blocks of length $bn$ indexed by integers. At the first contact choose a block containing it, and take the piece through the **last** contact in that block. Continue from the first subsequent contact in the remaining blocks. At a shared boundary a zero gap is possible. Only finitely many blocks can occur by ellipticity. Every used block is retired permanently. In particular visits out of their natural order cause no multiplicity. A piece has gain, measured as signed axial displacement minus perturbed cost, at most $q F_{b,i}^{(n)}$, the translate of (23) on its block. All gaps have unperturbed cost. The two endpoints are contacts.

For a gap starting in block $i$ and of absolute longitudinal displacement $l$, its gain is at most
$$
 C_b a(n)\,[1+\log(2+R/w(n))+U_i]\,(1+l/n)^\alpha ,
 \qquad \beta_1<\alpha<1,\quad \sup_i\|U_i\|_{\psi_1}\le C_b.
\tag{29}
$$
Indeed use the axial lower bound (8) at scales $2^j n$ with $j\ge0$, covering all endpoint pairs in the cylinder with $l\le2^jn$. In this application drop the transverse penalty. The access boxes cover an aperture of at most $C_b(1+R/w(n))$ in width units and a bounded number of longitudinal units. The argument for (8) needs no bound on the transverse location if the two individual ends are far apart. For clarity, $R\le n$ here so the endpoint distance is always $O_b(2^jn)$. Pay an additional $C_b j$ in the exponential union bound, and use $a(2^jn)\le C2^{j\beta_1}a(n)$. This proves (29).

There are at most $C_b m$ possible indices, each charged at most once for an outgoing gap, and $\sum l\le C mbn$. Hölder with exponents $1/(1-\alpha),1/\alpha$ and Jensen thus bound the expected total gap gain from above by
$$
                 C_b m a(n)[1+\log(2+R/w(n))].
\tag{30}
$$
No independence of chosen blocks is used.

The expected charge for pieces with index outside $[0,m-1]$ is $o(m)$ for fixed $b,n,R,u$. Here are details. Along the axis, the subadditive ergodic theorem on integer translates of length $bn$ gives convergence of cost per length to the deterministic speed $\mu_u>0$, almost surely and in probability, also for negative direction. The environment is mixing along the axis by finite range. A contact at $z$ with $z_1/(mbn)$ outside $[-\delta,1+\delta]$ would force a sum of the costs to and from $(z_1,0)$ no larger than the direct cost plus $O(R)$ by ellipticity. Uniformly on the deterministic bounded range of these rescaled coordinates, both costs divided by $mbn$ differ in probability by $o(1)$ from $\mu_u|z_1/(mbn)|$ and $\mu_u|1-z_1/(mbn)|$. Use a finite net, stationarity for the second cost and the deterministic endpoint Lipschitz bound. The sum then exceeds the direct cost by at least $2\delta\mu_u-o(1)$ in these units. The probability of such a contact tends to zero. Each free gain is bounded by $bn$ in physical units. Count the blocks in the two remaining strips and then let $\delta\downarrow0$.

It follows on sending $m\to\infty$ that
$$
 {G_R(u)\over u^{4/3}}\le {\mathbb E F_b^{(n)}\over b}
             + C_b {a(n)\over q}[1+\log(2+R/w(n))].
$$
Now use (24)–(25) and finally (21). This proves (5). If the upper comparison in (1) failed, along a sequence of diverging $R$ one could choose zeros $u\downarrow0$ with $u/\mathsf c(R)^{3/4}\to\infty$, contradicting (5). The lower comparison follows from (4). In particular $0<u_c(R)<1/2$ for all large radii.

## 6. The comparison that would give equality

The exponent of the critical amplitude as a function of radius is governed by
$$
 p(b)={3(1-b)\over2(1+b)},\qquad \Gamma(b)=2p(b),\qquad
 \theta(b)=4p(b)/3.
$$
For the radially localized random sum with amplitudes $\epsilon R^{-\Gamma/2}$ at dyadic $R$, (1), (4) and independence give
$$
 \exists\epsilon>0:\ G({\bf u})=0
 \quad\Longleftrightarrow\quad
 \inf_{R\ge1} R^{2\Gamma/3}\mathsf c(R)>0 .
\tag{31}
$$
Indeed a zero forces every individual gain to vanish, dyadic interpolation uses monotonicity of $\mathsf c$, and the converse uses (4). Thus the centered random perturbation and the deterministic power trap at $\theta=2\Gamma/3$ have exactly the same weak unbinding test. The square-root cancellation and the optimization in (11) are what make this statement possible. Taking absolute values of the random potential before minimization would give the wrong power.

For the uniform indices the following stronger consequence separates a response to a **single dilation** from the all-scale hypothesis. For $M>1$, $b\in(0,1/3)$ and $r\ge1$, set
$$
 H_M(r,b,u)={G_{Mr}(u M^{-p(b)})\over(u M^{-p(b)})^{4/3}},
 \quad 0<u\le u_c(r).
\tag{32}
$$
This experiment uses time constants only. All starts are unbound. The number $\Pi$ in its calibration uses no original passage-time input.

**Theorem 3.** If $\kappa_-<b<\kappa_+$, fix any $0<h<\Pi$. For **every sufficiently large** $M$ both of these occur at arbitrarily large $r$:

1. $H_M(r,b,u_c(r))=0$.
2. $H_M(r,b,u)=h$ for some $0<u\le u_c(r)$, and the response at $u_c(r)$ can be made within any prescribed tolerance of $\Pi$ by taking the threshold for $M$ sufficiently large.

If $b<\kappa_-$, for every sufficiently large $M$ all sufficiently late starts have zero response for every allowed $u$. If $b>\kappa_+$, the response at $u_c(r)$ tends to $\Pi$ as $M,r\to\infty$.

**Proof.** By (1)–(2) and the definition of the uniform indices, the lower and upper uniform powers for $u_c(r)/u_c(Mr)$ are exactly $p(\kappa_+)$ and $p(\kappa_-)$. For the reverse implication in this change of variables, set $R=w(N)$, $r=w(n)$ in a power comparison. The ratio is comparable to $((N/n)/(a(N)/a(n)))^{3/4}$, and $M^2=(N/n)(a(N)/a(n))$. Solving gives the asserted inverse, with bounded ratios absorbed in constants.

For any $M>1$, the limsup over $r\to\infty$ of $u_c(r)/u_c(Mr)$ is at least $M^{p(\kappa_-)}$, and the liminf at most $M^{p(\kappa_+)}$. Otherwise iterate the strict improvement at this single dilation, absorbing a final bounded factor by (2). Thus in the interior case one can find arbitrarily late ratios of the new amplitude to $u_c(Mr)$ at most $2M^{p(\kappa_+)-p(b)}$, and others at least $\tfrac12 M^{p(\kappa_-)-p(b)}$. The former give exact zeros. Along the latter the amplitude tends to zero and the ratio diverges as $M,r\to\infty$. Equation (5) applies along every such sequence. Continuity in $u$ and the zero interval at the origin give every intermediate $h$. Outside the index interval the strict power comparisons give the stated uniform versions. $\square$

A sufficient estimate for equality can now be given without $\mathsf c$, $a$ or a near-geodesic hypothesis on the smaller scales. For every $b<\kappa_+$ arbitrarily close to it, find an unbounded sequence of $M$ for which, at all sufficiently large $r$,
$$
          G_r(u)=0,\quad 0<u\le1/2
       \quad\Longrightarrow\quad
          G_{Mr}(uM^{-p(b)})\ne \tfrac12\Pi (uM^{-p(b)})^{4/3}.
\tag{33}
$$
Even exclusion of this one level suffices. By continuity this is a strict upper test. Its failure in the split case is quantitative on both sides. Proving (33) from spatial independence remains the missing comparison. Theorem 1 is useful here because the reference value in (33) is the fully optimized gain of a prescribed Gaussian field, with no background left in it.

For the pointwise question one may omit the calibration by $u_c(r)$. At any $b\in(\underline\kappa,\overline\kappa)$ the response $G_R(R^{-p(b)})R^{4p(b)/3}$ has subsequences equal to zero and subsequences tending to $\Pi$. Substitute $R=w(n)$ along the two pointwise exponent sequences in (1), then use (5). This explains why a subsequence of large original fluctuations supplies genuine unbound bands but cannot by itself pay for all radii in (31).

## 7. A homogeneous isotropic ruler

Here the perturbation fills all of space. The main point is to recover the full directed short-range hypotheses when the contribution of the large bands is small. A pointwise estimate on an independently chosen path would not pass the pressure or disjoint-occurrence tests.

Normalize the perturbed metric by its own time constant $\mu$, bounded above and below by deterministic ellipticity constants. Call this metric $T_*$ and put
$$
 Q(t)=\max(1,\|T_*(0,te_1)-t\|_{\psi_1}),\quad
 W(t,q)=\sqrt{tq},\qquad
 \eta(t,q)={\epsilon^2 t W(t,q)^{1-\Gamma}\over q^2}
           =\left({A(t)\over q}\right)^{(3+\Gamma)/2}.
\tag{34}
$$
Write $a_*(t)=a_\epsilon(t)/\mu$. The same notation with $\epsilon=0$ is allowed. All constants in the proof may depend on the fixed model and $\Gamma$. The noise law is an ergodic factor of a product of white noises. The subadditive ergodic theorem gives the speed, and ellipticity gives $Q(t)=o(t)$ by bounded convergence at each fixed Laplace parameter for the normalized error divided by $t$. The function $Q$ is continuous by the endpoint Lipschitz bound.

### 7.1 Directed-law inputs and definition of the ceiling

Here are the two additional inputs, specified so the use of the upper estimate is restricted to its actual directed hypotheses. Put $\rho_0=1/100$, $b_0=50/1099$. Use the following conditions on the law of a rational-time cost field $D$ in two transverse dimensions, continuous in the two spatial endpoints. They are the conditions of `SlowBase` in `lean/FPP3/Slow/SlowLaw.lean` and `ScaledModel` in `lean/FPP3/Braids/ScaledModel.lean`, with $\rho=\rho_0$.

1. The minimum composition law holds simultaneously. The correction $S=D-|x-y|^2/(2(t-s))$ has a random linear spatial envelope on bounded time intervals and tends to zero locally uniformly at short durations.
2. There are time and spatial stationarity, affine shear symmetry of $S$, independence on disjoint time interiors, and positive association of the costs. Translates at pairwise diverging spatial distances converge jointly to independent copies.
3. Spatial action data in separated sets are independent. For a countable union of tests on pairs of paths with compact joint constraints, bounded positions and square-root moduli and strictly separated space-time graphs per test, imposing continuous upper budgets on their actions is at most as likely in one field as in two independent copies. The action is the supremum of partition sums, using rational points of the relevant rational interval. Paths with the indicated modulus are identified with their continuous extensions.
4. The axial costs $Z_s=D_{0,s}(0,0)$ have all absolute exponential moments uniformly on compact duration intervals in $(0,\infty)$, $\mathbb E Z_s\ge0$, $\mathbb E e^{|Z_1|}=2$, and $\|Z_s\|_{\psi_1}\le s^{\rho_0}$ for $s\le1$.
5. For every duration $s$, cube side $l>0$ and $\lambda>0$, set $C_j=l(j+[-1/2,1/2]^2)$ and $Y_j=\min_{C_0\times C_j} D_{0,s}$. Then
$$
                     1\le\sum_{j\in\mathbb Z^2}\mathbb E e^{-\lambda Y_j}<\infty .
\tag{35}
$$

The result `finite_past_obstruction` in `lean/FPP3/Growth/PastWindow.lean` supplies $\beta<1/3$ and $H>1$ excluding $\|Z_s\|_{\psi_1}\le s^\beta$ throughout $[1/H,1]$ in this class. The result `finite_future_obstruction` in `lean/FPP3/Slots/Exclusion.lean` supplies $D_0>1$ excluding $\|Z_s\|_{\psi_1}\le2s^{b_0}$ throughout $[1,D_0]$. The tests in the inputs are at rational durations. These two exclusions are used as supplied theorems, with no transfer of the finite-range conclusion to another model by assumption.

Define
$$
 K=\sup\{b\ge\rho_0:\ \text{some such law has }
                    \|Z_s\|_{\psi_1}\le s^b\ (0<s\le1)\}.
\tag{36}
$$
The past exclusion gives $K\le\beta<1/3$. Nonemptiness and the comparison with the original upper index follow below.

### 7.2 Removing the long bands by conditioning

Use a record length $L\to\infty$, $q=Q(L)$, $W=\sqrt{Lq}$, satisfying
$$
 Q(v)\le q(v/L)^{\rho_0}\quad(1\le v\le L),\qquad
                         \eta(L,q)\to0 .
\tag{37}
$$
In particular $q\ge L^{\rho_0}$. Call these weak records. We prove that the costs with time, space and cost units $L,W,q$, after subtracting longitudinal displacement, have subsequential limits satisfying 1–5. We give details of the estimates affected by the long-range perturbation and of the passage to the hypotheses.

Condition on the background and all bands with $R\le H_0$, writing $\mathcal F$ for this information. For a deterministic list of $m$ pairs of endpoints, or pairs of compact endpoint cells, let $Y_i^*$ denote physical costs, possibly minus fixed constants. Constraints to a closed convex region containing the relevant endpoints are allowed. Assume all minimizing curves have length $\le C l$ and stay longitudinally within $C l$ of the $i$th plane of a grid of spacing $l$. This holds for unrestricted moderate-slope steps and for their convex restrictions by ellipticity. For any signs, conditionally on $\mathcal F$,
$$
 \mathbb E\left[\exp\!\left(z\sum_i\pm(Y_i^*-\mathbb E[Y_i^*|\mathcal F])\right)
                                \,\middle|\,\mathcal F\right]
             \le \exp(C z^2 m\epsilon^2 l H_0^{1-\Gamma}),\qquad H_0\ge1 .
\tag{38}
$$
A single cost does not require the grid assumption. In applications to the normalized metric these costs have already been divided by the fixed speed, which only changes the deterministic constant.

Indeed each minimizing arc has length in any ball of radius $R$ at most $C\min(l,R)$ by replacing between the first and last visits by a chord. For the full list the length in such a ball is $\le C R$ since only $O(1+R/l)$ planes contribute. Translating the dimensionless white noise at scale $R$ by a Cameron–Martin vector $h_R$ changes its field at $x/R$ by at most
$((j*g)*|h_R|)(x/R)$. For the sum of physical costs use minimizing curves before the shift for positive terms and after it for negative terms, then reverse for the other direction. The squared $L^2$ norm of the resulting integrated kernel is bounded by $C ml R$, since the kernel autocorrelation is bounded and zero at distance greater than $4R$ in physical space. Including the multiplier gives squared Lipschitz constant $C ml\epsilon^2 R^{1-\Gamma}$. Sum over $R>H_0$ and use the Gaussian Lipschitz exponential inequality. Equivalently first apply the finite-dimensional inequality to conditional averages on growing finite sets of orthonormal Gaussian coordinates, which inherit the translation bound, and then use martingale convergence. This proves (38).

For $H_0=\delta W$ with any fixed $\delta>0$, a single step $l\asymp L$ satisfies $\mathbb E|Y^*-\mathbb E[Y^*|\mathcal F]|^2/q^2\le C_\delta\eta(L,q)$. That mean is an increasing function of the short noises local to the admissible region enlarged by $2H_0+1$. Reverse the sign of the background white noise initially if $h$ is decreasing. Crucially this conditioning retains the true mean correction, even if optimizing the deleted bands has a systematic effect on it.

### 7.3 Box estimates and compactness at records

Here and below write $Q_s=q(s/L)^{\rho_0}$ and $W_s=\sqrt{s Q_s}$. First, for $s\le c L$ and any fixed moderate slope bound, the error above Euclidean length on a pair of transverse boxes of side $W_s$ separated longitudinally by $s$ has $\psi_1$ norm at most $C Q_s$, with the supremum of the **absolute** error inside the norm. Use the center chord direction in the access construction of (8), extending for the lower bound and shortening for the upper. Choose $c$ small enough that the extended distances are at most $L$. The generation norms now sum as $\sum(i+1)2^{-i\rho_0}Q_s$, by (37). Only $s$ with fixed positive $s/L$ and large $L$ are needed for this assertion. The same proof allows longitudinal boxes of length $cs$ parallel to the center chord and transverse thickness $O(W_s)$.

For fixed endpoints at distance $d\asymp L$ we next get all absolute exponential moments of $(T_*-d)/q$ uniformly, for $d/L$ in any fixed compact positive range. Split the chord into $m$ equal steps of length $l=d/m$, where $m$ is a large fixed integer. For the lower tail cut at successive first hits of perpendicular grid planes, and cover each plane by cells of side $W_l$. A moderate jump $j$ of cell centers, $|j|W_l\le B l$, has free step cost $Y^*$ satisfying
$$
 Y^*\ge l+Q_l(c|j|^2-C)-Z,\qquad \|Z\|_{\psi_1}\le C Q_l .
$$
Choose $B$ large enough that for larger jumps the lower bound $l+c|j|W_l$ is deterministic. Use the appropriate lower bounds in the chain. For a fixed label list, apply (38) with $H_0=W$ and $z=\theta/Q_l$ for small fixed $\theta$. Its extra exponential factor tends to one for fixed $m$ by (37). The conditional means use short noise only within $O_B(l)$ of their planes, since $W=o(l)$. They are independent in each of a fixed number $d_*$ of residue classes. Hölder over these classes and conditional Jensen bound the remaining moment by
$$
              \prod_i \big(\mathbb E e^{d_*\theta(l-Y_i^*)/Q_l}\big)^{1/d_*}
                     \le\prod_i C e^{-c|j_i|}.
$$
Here a deterministic large-jump bound is used as $Y_i^*$ when applicable. Summing over the lists gives a bound $2C^m$ for large $L$. For the upper tail use the fixed point steps on the chord and (38) with positive sign. Since $q/Q_l=(mL/d)^{\rho_0}$, $m$ can be chosen for any prescribed parameter. No limit in $m$ at fixed $L$ is taken in this estimate.

This gives the all-parameter box bound for $s/L$ in compact positive ranges as well. Use access links of length $\delta s$ for both shortening and extension, with $\delta$ small fixed depending on the exponential parameter. The links' random errors have norms $C\delta^{\rho_0}Q_s$ and the deterministic excess is $O_\delta(Q_s)$ for width $W_s$ by the same tree construction. Indeed the transverse width can exceed $W_{\delta s}$ here, but the dyadic link lengths are still comparable to $2^{-i}\delta s$ for large $L$. For boxes of longitudinal size a small fixed fraction of $s$ the original single-parameter construction applies, using the improved point estimate at the finitely many top generations above $L$. In particular at $s/L\le1$ the single-parameter cell estimate has constant independent of the fixed ratio, by the first construction at small ratios.

We detail a useful confinement argument that will also apply without $\eta\to0$. Suppose only $Q(v)\le q(v/L)^\rho$ for $1\le v\le L$, with fixed $\rho>0$, $q=o(L)$ and $q\ge L^\rho$. For a fixed chord of length $L$ work in its axial direction. Take a small fixed fraction $l=c L$ so all access distances for pairs at distance $\le l$ are within $L$. The proof of (8), using this one scale, yields for all such pairs in a fixed ball of radius $C L$
$$
 T_*(x,y)\ge y_1-x_1+c'|y_\perp-x_\perp|^2/L
 -C' q[1+U+\log(2+(|x_\perp|+|y_\perp|)/W)],
\tag{39}
$$
with $\|U\|_{\psi_1}\le C'$. Any minimizing curve has deterministic length $O(L)$. Split it at its maximal transverse departure and subdivide both portions into pieces of length at most $l$ with bounded total count. Summing (39) and using Cauchy–Schwarz gives
$H^2\le C(1+U+|T_*-L|/q+\log(2+H))$ for the maximum departure $HW$. Thus it is confined with failure probability $C e^{-c H^2}$. The argument works simultaneously over endpoint cells of side $W$ given the preceding box upper estimate. At a fixed positive time ratio and bounded physical slopes apply it in the center chord direction with the corresponding box estimates. In particular at any small fixed scaled step $s\le1$ the transverse error about the center line has this tail in units $s^{(1+\rho_0)/2}W$, with uniform constants as $s$ decreases after the limit in $L$.

Define the rescaled costs
$$
 D^L_{a,b}(x,y)=q^{-1}\big[T_*((La,Wx),(Lb,Wy))-L(b-a)\big].
$$
The Euclidean correction converges to $|x-y|^2/(2(b-a))$ locally uniformly. For fixed time pairs with positive duration there is spatial tightness on compact sets. Indeed confine the paths first, and compare the two final endpoints using the crossing of a common plane at scaled time $\delta$ before the earlier endpoint. On the bounded window, the maximum absolute random error of the short connections in $q$ units has norm at most $C_H\delta^{\rho_0}\log(2/\delta)$ by covering with polynomially many cells. For two deterministic final times differing by at most $\delta/2$, the change in kinetic cost is at most $C_H(|\Delta y|/\delta+|\Delta b|/\delta^2)+o(1)$. Use either crossing as a competitor for the other endpoint. The initial comparison is identical with time reversed. First letting endpoint differences vanish and then $\delta\downarrow0$ gives the spatial modulus in probability and also comparison between any deterministic converging time pairs. The argument works uniformly for the spatial endpoints in a compact set.

Extract jointly at all rational time pairs. Composition passes by the confinement just proved and the exact cutting identity for unrestricted distances at every intermediate plane. Translations pass directly. Rotation by angle $|v|W/L$ towards a transverse vector $v$ sends scaled points to $(t+O(q/L),x+vt+o(1))$ on bounded sets. Apply the moving endpoint comparison after subtracting **Euclidean** length to obtain affine shear symmetry. The origin moments, normalization and short-duration bound pass by uniform integrability and (37).

For the stated regularity, the cell bounds and a union bound give simultaneously on all consecutive dyadic steps of length $s$ on a compact time interval
$$
 |S_{a,a+s}(x,y)|\le C(\omega)s^{\rho_0}
       [1+|\log s|+\log(2+|x|+|y|)] .
$$
For a dyadic-endpoint interval compose its maximal dyadic steps, at most two of each length per unit interval. The chord gives the upper estimate. If the sum of step kinetic costs exceeds the chord cost by $E$, all nodes are within $\sqrt{2(b-a)E}$ of the chord by Cauchy–Schwarz on the centered velocity. The additional $\log(2+E)$ in the summed error is absorbed by $E/2$ and a random constant times $(b-a)^{\rho_0}$ for short durations. The resulting bound with the same logarithms yields the linear envelope and small correction. For rational time pairs approximate by dyadics. The moving endpoint comparison passes to fixed rational pairs by joint convergence and gives convergence in probability as the dyadics approach them. A diagonal almost sure subsequence extends the bounds to all rational pairs. In particular the regularity used by the directed inputs holds.

Here are details on the real-time extension used below. On a bounded time and endpoint window with duration at least $d>0$, any minimizing position at a rational split has bounded norm uniformly over the split. Indeed the split kinetic excess is at least a constant times the squared distance to the chord there, while the error grows at most logarithmically in that norm. For rational endpoints changed by at most $h$ in time and space use a common rational cut at distance comparable to $h^{1/3}$ from the moving end. On either bounding competitor, changing the short kinetic term costs $O_\omega(h^{1/3})$ by its derivatives on the bounded positions, and both short errors are $O_\omega(h^{\rho_0/3}(1+|\log h|))$. This gives uniform continuity there. The extension preserves composition by the same compact bound and preserves all distributional symmetries and independence by approximation.

### 7.4 Independence, separated witnesses and pressure

Time intervals separated by a positive gap can be subdivided into rational steps much shorter than the gap. For finitely many fixed evaluations on these steps, the conditional means with $H_0=W$ use disjoint short noises across intervals by ellipticity. Their approximation error tends to zero by (38). Use dense evaluations and compose. At a shared boundary shrink the intervals first and use the moving endpoint comparison. This proves independence for arbitrary finite families of disjoint time interiors. Positive association passes from finite-dimensional monotone white-noise approximations to the law of the field. More explicitly, on finite lists use conditional expectations of bounded increasing tests given refining cell integrals of the noises. The remaining Gaussian residual is independent of the integrals, whose increase raises the density pointwise, so the conditional tests are increasing. Pass to the field using bounded continuous increasing tests. This gives association also for measurable lower events on the countable evaluation product. Indeed a compact subset of a lower event has closed downward closure there, and its indicator is the decreasing limit of continuous decreasing functions of distance in the bounded product metric. Use inner regularity. Order on dense evaluations determines field order.

For spatial localization fix an accuracy distance $\delta>0$ in scaled coordinates. For a fine rational subdivision into steps of length $s$ consider all endpoint pairs in a bounded window with transverse displacement $\le c_0\delta$. Restrict the physical costs on each step to convex neighborhoods of the respective scaled segments of radius $\delta$ in space-time (pulled back by the linear scaling). For small fixed $s$ and then large $L$, the probability of changing even one of them is at most
$$
                        C s^{-C}\exp(-c\delta^2/s^{1+\rho_0}).
\tag{40}
$$
Indeed use the simultaneous cell confinement from (39). Longitudinal excursions from the time interval of a step are at most $Cs$ in scaled units by ellipticity, so extension of the center line over those excursions contributes at most $C c_0\delta$ transversely. Take $c_0$ small. The bound includes all steps. For a **fixed finite** list of these restricted values, project with $H_0=\delta' W$ for a sufficiently small fixed $\delta'$ relative to the required separation. Equation (38) permits this since the regions are convex and the slope tends to zero for each fixed step. The resulting scaled values differ from the restricted ones by $o_{\mathbb P}(1)$, and are monotone in short noises in their enlarged regions.

For two separated spatial sets use these projections on any finite collection of sufficiently fine levels and finitely many evaluations in each set. Choose $\delta,\delta'$ so the two determining regions are separated. For bounded continuous tests of the finite vectors the error from independence in the limit is at most a constant times the sum of (40) over those levels for tests bounded by one. Indeed compare the joint distribution and both marginals with the projected restricted versions. The small projection errors disappear for fixed tests by tightness of the unrestricted values on the event of agreement. By regularity the same bound holds in total variation of the limiting finite vectors against product law. Pass to countably many dense spatial evaluations, then to every level starting at a fixed sufficiently fine one. A bounded square-root-modulus path has increments below the cutoff on every sufficiently fine subdivision. The actions are determined by these fine costs alone by refinement. For compact path constraints, minima of increasing continuous partition sums converge to the minimum of the supremum by compactness, so the same information determines the action sublevel tests. Use nested rational subdivisions exhausting the rational partition points, or dyadics on each rational interval and continuity at rational times. For the latter, continuity on every compact positive duration window follows also directly from composition and the short-error bound, by the common-plane comparison, with the short kinetic terms controlled by polynomial bounds on the crossing positions. Exhaust bounded windows and finite lists of intervals, sending the initial mesh size to zero. This proves spatial independence. The identical argument for finitely many widely separated translates of bounded windows, or confinement of their finitely many evaluations in disjoint growing balls, proves mixing of all finite orders. In the latter argument take a fixed large ball first, then the separation large, and finally let the ball radius tend to infinity.

Here are details for the pair comparison, where simple decorrelation of two fixed regions would be insufficient. Take a finite family of compact constraints on pairs of paths as in item 3, with a common strictly positive graph separation and common square-root bound. On a fine nested rational mesh, take finite nets **in each compact constraint**, and test the two sums against their continuous path budgets with slack $\zeta>0$. Use open tests for passage to the approximating metrics. For a fixed finite net, (40) and (38) permit replacement by the projected restricted costs with a further slack $\zeta$, incurring (40) and a vanishing error. For each tested pair the coordinate sets on the two sides are disjoint by separation, with $\delta,\delta'$ chosen small. A union of matched pairs of decreasing events with this property has probability at most that for two independent copies with the same matching. To prove this for finitely many independent scalar coordinates, split a shared coordinate into two copies while freezing the rest. The union is constant or a union of one decreasing event in the first scalar and one in the second, since no matched pair uses it twice. In the shared version these events are nested. Splitting can only increase the union probability. Iterate. For the white noises approximate each side event by thresholding at $1/2$ its conditional probability given fine cell integrals in the determining regions enlarged by a further arbitrarily small margin. These approximations are monotone, converge in probability, and use disjoint coordinate sets for matched pairs once the cells are small. This proves the claimed comparison.

Undo the projections in the independent copies, removing restrictions which can only lower the costs, and pass to the limit with closed thresholds and total slack $3\zeta$. At each fixed mesh exhaust the finite nets on the open side, bounding the other side by the full compact constraints. The localization error (40) did not count the nets. Refine the mesh and use compactness on the closed side, since each refined sum dominates every coarsening by composition. The budget limits follow from continuity. Meshes can include successively every rational time on each interval, with comparable step lengths at each level, by using successively divisible equal subdivisions. This proves the desired inequality on sending $\zeta\downarrow0$ and then exhausting countable families. It also explains why the projection error is only needed on finite lists.

Finally fix $s,l,\lambda$ in (35). In physical units take steps $sL$, cells $lW$, and write $Y_j^L$ for the unrestricted free cost minus $sL$ divided by $q$, with a deterministic lower bound from ellipticity in place of the cost for jumps steeper than a fixed sufficiently large slope. For $m$ such steps and a fixed list use (38) at $H_0=W$, then the same residue classes and conditional Jensen as before. Cutting at successive hits and summing yields
$$
 \mathbb E\exp\left({\lambda(msL-T_*(0,msLe_1))\over d_*q}\right)
 \le e^{C_{s,\lambda}m\eta(L,q)}
       \left[\sum_j(\mathbb E e^{-\lambda Y_j^L})^{1/d_*}\right]^m .
\tag{41}
$$
The integer $d_*$ depends only on the slope cutoff and ellipticity, and works for every fixed $s,l$ at sufficiently large $L$. Take $m$th roots and send $m\to\infty$ **before** the weak-record limit. Jensen and the speed give a lower limit at least one on the left. The all-parameter box bounds yield summable domination $C e^{-c|j|}$ by the quadratic penalty at moderate slopes and the deterministic linear penalty beyond. Thus (41) gives $\sum_j(\mathbb E e^{-\lambda Y_j})^{1/d_*}\ge1$ at every duration.

To remove $d_*$ set $p_j=\mathbb E e^{-\lambda Y_j}$. If $\sum p_j<1$, then for some $\alpha>0$ also $\sum e^{\alpha|j|}p_j<1$. By composition and independent slabs, the same weights at duration $ks$ are bounded by the $k$-fold convolution of $p$. Each is therefore at most $e^{-\alpha|j|}(\sum e^{\alpha|i|}p_i)^k$. Summing their $1/d_*$ powers gives a quantity tending to zero. This contradicts the preceding lower bound at $ks$ and proves (35).

This finishes the weak-record lemma. In applications to durations tending to a positive constant, the moving endpoint argument and uniform exponential bounds give convergence of all point moments, including at a varying bounded positive Laplace parameter.

### 7.5 A lower bound for the full band response

For any $q=o(t)$ with $Q(v)\le q(v/t)^\rho$ for $1\le v\le t$ and fixed $\rho>0$, set $W=\sqrt{tq}$. Then
$$
                       a_*(t)^2\ge c\epsilon^2 t W^{1-\Gamma}.
\tag{42}
$$
No smallness of $\eta$ is assumed. By (39) all minimizing paths stay in the transverse cylinder of radius $C W$ with probability at least $7/8$. Use the dyadic band $W\le R<2W$. Translate its white noise, in dimensionless coordinates, by the unit vector proportional to the indicator of
$$
               [-3,t/R+3]\times B_{C+3}.
$$
The normalizing factor is comparable to $(R/t)^{1/2}$. The directional derivative of the multiplier is nonnegative everywhere. In the part of the cylinder over $[0,t]$, it is at least $c_B \epsilon R^{-\Gamma/2}(R/t)^{1/2}$ wherever $|g*\mathcal B_R|$ is bounded by $B$ throughout the unit neighborhood in scaled coordinates. Take $B$ so large that with probability at least $7/8$ the longitudinal coordinates good for **every** transverse point of that section have length at least $t/2$. This follows by stationarity, the almost sure boundedness on the fixed compact cross section thickened by one, Fubini and Markov. Any crossing of the confined cylinder has arclength at least $t/2$ above these good coordinates by projection.

For precision, condition on the orthogonal complement of this Gaussian direction. The normalized passage time as a function of its scalar coordinate is Lipschitz and hence differentiable almost everywhere. At a differentiability point its derivative is that along any minimizing curve, by testing that curve at positive and negative increments. The background multiplier is bounded below. Gaussian integration by parts and the probability of the two good events give covariance with the unit Gaussian at least $c\epsilon R^{-\Gamma/2}\sqrt{tR}$. Cauchy–Schwarz proves (42).

### 7.6 From records to indices

First $K\ge\kappa_+(S)$ for every original model. In that case $Q\asymp a$ at large distances by the inputs. For any $\rho_0<b<\kappa_+(S)$ take arbitrarily large ratios $Q(v)/[Q(u)(v/u)^b]$, $v\ge u\to\infty$, and take a maximizer of $Q(s)/s^b$ on $[u,v]$. To ensure it is a $\rho_0$-record as well, start instead at a maximizer $u'$ of $Q(s)/s^{\rho_0}$ over $[1,u]$. By the lower power bound $u/u'$ is bounded and $Q(u')\asymp Q(u)$. The new $b$-maximizer $L$ satisfies $L/u'\to\infty$ by the bounded-ratio estimates, and is a $\rho_0$-record. It is weak since $\epsilon=0$. Passing its $b$-bound at each fixed shorter duration to the limit gives $K\ge b$.

Now fix $\epsilon>0$ and $k>b_0$. With $D_0$ from Section 7.1 choose
$$
            b_0<\alpha<k,\qquad D_0^{\alpha-b_0}<2 .
$$
For $t\ge1$ define the majorant
$$
           B(t)=t^\alpha\max_{1\le v\le t} Q(v)/v^\alpha .
$$
It is $o(t)$ because $Q(t)=o(t)$ and $\alpha<1$. Use (42) at $q=B(t)$, and $a_*(t)\le\sqrt2 Q(t)$. This gives
$$
      {a_*(t)^2\over B(t)^2}\ge c\left({A(t)\over B(t)}\right)^{(3+\Gamma)/2},
       \qquad B(t)\gtrsim A(t).
\tag{43}
$$
In fact
$$
                              a_*(t)\asymp B(t).
\tag{44}
$$
Otherwise take a sequence with $a_*(t)/B(t)\to0$. Then $B(t)/A(t)\to\infty$. Let $v$ be a maximizing time in $B(t)$. We have $v\to\infty$ since $k>\alpha$, and $Q(v)/A(v)=(B(t)/A(t))(t/v)^{k-\alpha}\to\infty$. Thus $v$ is a weak $\rho_0$-record. If $t/v\ge D_0$ infinitely often, the limiting law at $v$ satisfies $\|Z_s\|_{\psi_1}\le s^\alpha\le2s^{b_0}$ for $1\le s\le D_0$, contradicting the future exclusion.

For the other case pass to $t/v\to z\in[1,D_0]$. The limiting axial cost at $z$ has positive variance. To see this, extend to real times by the composition and continuity argument of Section 7.3. If this cost were constant, stationarity and shear would make the whole duration-$z$ sheet the kinetic cost plus a constant $c\ge0$. At every integer multiple $mz$ the correction would be $mc$. Inequality (35) holds at those durations by approximation using the box bounds. If $c>0$, the sum there is at most $C(1+m)e^{-\lambda mc}$ at fixed cell side and parameter, impossible. If $c=0$, a negative unit axial cost of positive probability could be repeated independently $\lfloor mz\rfloor$ times. The remaining duration at most one has a uniformly bounded upper quantile and is independent (omit it if zero), a contradiction for large $m$. Hence the unit axial cost is nonnegative, and then the whole unit correction is nonnegative by shear and continuity. By normalization there is a small cube about zero on whose product this correction is strictly positive with positive probability $p$. At duration $m$ the zero-cost routes must be constant in space across all unit cuts, since both kinetic terms and corrections are nonnegative. For the row starting at that cube at most nine touching cubes can have zero minimum, each with probability at most $(1-p)^m$. Sending $\lambda\to\infty$ in (35) by domination at $\lambda=1$ contradicts this for large $m$. This proves positive variance. Moment convergence at moving durations now contradicts $a_*(t)/B(t)\to0$, proving (44).

For $\gamma>\max(K,k)$ there is a uniform upper power $\gamma$. Otherwise as in the original-model comparison choose $u\le t$ with $u\to\infty$ and $Q(t)/[Q(u)(t/u)^\gamma]\to\infty$. We can use $Q$ by (44). Start at the maximizer $v$ in $B(u)$, so $Q(v)(u/v)^\alpha\asymp Q(u)$. Take $L$ maximizing $Q(x)/x^\gamma$ on $[v,t]$. Then
$$
           {Q(L)\over Q(v)(L/v)^\gamma}\to\infty,\qquad
           Q(v)\gtrsim A(v).
$$
Hence $L$ is a weak $\rho_0$-record. If $L/v$ stays bounded, then $v$ is not necessarily weak. In that case take instead the limiting sheet at $L$. Along a subsequence $v/L\to z>0$, and $Q(v)/Q(L)\to0$, so that sheet has identically zero axial cost at $z$. This contradicts the positive variance argument above, which works at every $z>0$. Thus $L/v\to\infty$, and its past bound gives $K\ge\gamma$, impossible. Together with (43)–(44), which give the lower power $\alpha$ by the definition of $B$, this proves (7).

For $k>K$, if $Q(t)/A(t)$ is unbounded, take record maxima of this ratio on $[1,t]$ tending to infinity. They are weak records with past power $k$, contradicting $K<k$. This gives the two-sided comparison. At $k=K$ the pointwise lower bound and upper index in (7) give exactly the three asserted equalities. This completes Theorem 2.

## 8. Starting the ruler at a moving base scale

For the original equality there is a more direct use of the argument. One can start the perturbation at the **actual width of any starting distance**, even if the mark is below $K$. This avoids a comparison between two universal classes. Fix any
$$
      b_0<k<1/2,\qquad \Gamma={3(1-k)\over1+k},\qquad \chi={4\over3+\Gamma}.
$$
At a large real base distance $m$, put $a_m=a(m)$, $R_0=w(m)$, and take independent copies of $X$ on radii $R_j=2^j R_0$. Write $\widetilde a_{m,\lambda}$ for the standard deviation of the unnormalized metric with density
$$
 \widetilde\rho_{m,\lambda}(x)=\rho(x)
 \left[1+\lambda (a_m/m)^{3/4}
              \sum_{j\ge0}2^{-j\Gamma/2}X_{R_j}(x/R_j)\right],
                \qquad 0\le\lambda\le1 .
\tag{45}
$$
This perturbation tends uniformly to zero even with $\lambda=1$. The first coefficient in (45) is comparable to $\lambda u_c(R_0)$ by (1).

**Theorem 4 (uniform lower bound and quantitative continuity test).** For some $\alpha>50/1099$, all sufficiently large $m$, all $M\ge1$ and all $0\le\lambda\le1$,
$$
 {\widetilde a_{m,\lambda}(Mm)\over a_m}
       \ge c\max\{M^\alpha,\ \lambda^\chi M^k\}.
\tag{46}
$$
The constant is independent of all three parameters. At each fixed $M$, for all sufficiently large $m$ depending on $M$,
$$
 \left|\widetilde a_{m,\lambda}(Mm)-a(Mm)\right|
                  \le C_M\lambda a(Mm).
\tag{47}
$$
Define the one-sided sensitivity
$$
 \mathcal L_k(M)=\limsup_{m\to\infty}
     \sup_{0<\lambda\le1}
       {(\widetilde a_{m,\lambda}(Mm)/a(Mm)-1)_+\over\lambda}.
\tag{48}
$$
If $k>\kappa_-$, then for every sufficiently large real $M$,
$$
                    \mathcal L_k(M)\ \ge\ c'\,M^{(k-\kappa_-)/\chi}.
\tag{49}
$$
In particular at the **model's own upper index** $k=\kappa_+(S)$,
$$
 \boxed{\quad \kappa_+-\kappa_-
     \le \chi\,\liminf_{M\to\infty}{\log(1+\mathcal L_k(M))\over\log M} .\quad}
\tag{50}
$$
The bound at $k=\kappa_+$ uses no lower estimate on $a(Mm)/a_m$ at this power. It applies even if the two absolute logarithmic exponents coincide.

### The envelope estimate for (46)

Use the notation $Q,B,a_*$ of Section 7 for (45), divided by its own speed. Fix $b_0<\alpha<\min(\beta_0,k)$ with $D_0^{\alpha-b_0}<2$. The parameters $m,\lambda$ may vary along any sequence with $m\to\infty$. The speed differs from one by $O((a_m/m)^{3/4})$ by deterministic comparison, uniformly in $\lambda$. Thus $Q$ converges locally uniformly to the original radius function, and $Q(s)/s\to0$ along every $s\to\infty$ in these sequences. The latter follows from the same deterministic comparison with the original normalized metric. The envelope $B(s)$ is also $o(s)$ along them, by splitting its maximum at a fixed large distance. Maximizers in $B(t)$ for $t\ge m$ must tend to infinity. Otherwise local uniform convergence contradicts the unboundedness of the original $Q(v)/v^\alpha$.

The replacement for $\eta(s,q)$ is
$$
 J(s,q)=\lambda^2(a_m/m)^{3/2}\,
          {sR_0\over q^2}\,
          \max\{1,\sqrt{sq}/R_0\}^{1-\Gamma}.
\tag{51}
$$
All weak-record arguments of Sections 7.2–7.4 hold if $J(s,Q(s))\to0$ at the records. Indeed in (38) the variance factor per unit length is now bounded by
$$
 C\lambda^2(a_m/m)^{3/2} R_0
                      \max(1,H_0/R_0)^{1-\Gamma}.
$$
For $H_0=\delta W$ this differs from the factor at $W$ by at most a constant depending on $\delta,\Gamma$. If $H_0<R_0$ the projection retains just the background, still local. Ellipticity, all geometric bounds and the coordinate monotonicity are uniform. The proof of (42) likewise uses the first radius at least $W$, or $R_0$ if larger. At $t\ge m$ this radius is $o(t)$ along the sequences in use. The good cylinder argument uses a cross section no bigger in the band's own units than before. We obtain
$$
                 a_*(t)^2/B(t)^2\ \ge\ c J(t,B(t)).
\tag{52}
$$

The key monotonicity here is deterministic. Along $q(s)=B(t)(s/t)^\alpha$, the function $J(s,q(s))$ is nondecreasing. Below the cutoff its power is $1-2\alpha>0$. Above the cutoff the power is $(3+\Gamma)(k-\alpha)/2>0$. Suppose $a_*(t)/B(t)\to0$ along a sequence $t\ge m$. By (52), $J(t,B(t))\to0$, and at the maximizing $v\le t$ in $B(t)$ also $J(v,Q(v))\to0$. This gives exactly the weak record needed for the proof of (44), including when $v<m$. If $t/v\ge D_0$ the future exclusion applies, and if $t/v$ is bounded the positive variance argument applies. Thus $a_*(t)\asymp B(t)$ uniformly for $t\ge m$.

Now put $t=Mm$ and $x=B(t)/a_m$. Since $a_*(t)\le\sqrt2 B(t)$, (51)–(52) imply
$$
                  \lambda^2 M x^{-2}\max(1,\sqrt{Mx})^{1-\Gamma}\le C .
$$
For $Mx\le1$ this gives $x\gtrsim\lambda\sqrt M$ and for $Mx\ge1$ it gives $x\gtrsim\lambda^\chi M^k$. This first gives a lower bound by the smaller of those two quantities, in particular $a_*(m)\gtrsim\lambda a_m$ at $M=1$. The sequential contradiction establishes uniform constants for all sufficiently large bases. We finish (46) just below using (47) only at $M=1$.

### Proof of (47)

Here the distinction between an estimate at fixed dilation and its growth with dilation matters. Put $n=Mm$. In the proof of (10) remove the compact cutoff $\phi$ and cover the transverse plane by unit squares in the band's coordinates. A union bound over the squares replaces $Z_r$ on $|z|\le H$ by $C(Z_r+\sqrt{\log(2+H)})$ simultaneously for $H\ge1$, with the same sub-Gaussian tail for $Z_r$. At $m$ sufficiently large and $M$ fixed, all $r=R_j$ satisfy $r\ge c_M w(n)$, by the original growth bounds. On the endpoint problem $0,ne_1$, the aperture in band coordinates for any relevant curve is at most $C_M\sqrt{K_0}$ by Section 2. Thus (11) applies with its first bracket term replaced by
$$
             C_M\big[Z_r+\sqrt{\log(2+K_0)}\big]\sqrt{K_0}.
$$
This is at most $\delta K_0+C_{M,\delta}(1+Z_r^2)$ for arbitrary fixed $\delta>0$. Both original and perturbed geodesics satisfy the required chord and length bounds. The variables in (8)–(12) can all be taken on the joint environment before the choice of those paths. The weights in the sum of (11), after dividing by $\lambda a(n)$, are
$$
        {(a_m/m)^{3/4}\sqrt{nR_j}\,2^{-j\Gamma/2}\over a(n)}
                  ={\sqrt M\, a_m\over a(n)}\,2^{-j(\Gamma-1)/2}.
$$
They have bounded sum for fixed $M$. The weighted sum of the additional factors $\sqrt{R_j/n}$ over $R_j\le n$ tends to zero by dominated convergence. Larger radii use the deterministic length bound as before. Using $K_0\le C(1+U+E/a(n))$, first choose $\delta$ small and then $m$ large to obtain, simultaneously on the relevant paths,
$$
                |I(\gamma)|\le \lambda\, [C_M a(n)V+E(\gamma)/4],
                    \qquad \|V\|_{\psi_1}\le C_M .
$$
Apply (14) and test each metric on the other's minimizing curve. This gives $\|\widetilde T-T\|_2\le C_M\lambda a(n)$ under the displayed coupling. Centering is an $L^2$ contraction, proving (47).

### Completing (46) and proving (49)

Apply (47) at $M=1$ for $\lambda\le 1/(2+2C_1)$, where $C_1$ is its constant. Then $\widetilde a_{m,\lambda}(m)\ge a_m/2$. For the remaining $\lambda$ use $a_*(m)\gtrsim\lambda a_m$ above. Thus $B(m)\gtrsim a_m$ throughout the amplitude range. By construction $B(Mm)\ge M^\alpha B(m)$, so $x\gtrsim M^\alpha$. When $Mx\le1$ this bounds $M$ by a constant and hence $x\gtrsim\lambda^\chi M^k$ as well. When $Mx\ge1$ the latter bound was already proved. The comparison with $B$ and the speed bounds now give (46).

For every fixed $M>1$ there are arbitrarily large $m$ with $a(Mm)/a_m\le 2 M^{\kappa_-}$ by the single-dilation iteration used in Theorem 3. Use
$$
                     \lambda=C_2 M^{-(k-\kappa_-)/\chi}.
$$
This is at most one for large $M$. The second entry of the maximum in (46) is $C_2^\chi M^{\kappa_-}$. Choose $C_2$ fixed and large so the perturbed deviation is at least twice the original along those bases. Substitution in (48) proves (49) and hence (50).

The unresolved issue can be narrowed further than a bound on a derivative. For $k=\kappa_+$ it would suffice that for every sufficiently small fixed $\delta>0$ there are arbitrarily large $M$ with
$$
 \limsup_{m\to\infty}
       {\widetilde a_{m,M^{-\delta}}(Mm)\over a(Mm)} <2 .
\tag{53}
$$
Indeed, a gap permits any $\delta<(k-\kappa_-)/\chi$ and forces that limsup to diverge at least as a positive power of $M$ by (46). This only tests one vanishing amplitude at each dilation. It makes no demand on the derivative at zero or on the exponents of a fixed perturbed medium. Equation (47) proves continuity for each fixed dilation. Its constant comes from estimating absolute changes on the two optimizing paths and does not give (53). A bound on the growth of the **centered** response in (53), or the loss of the Gaussian gain in (33), would complete the comparison. Neither is proved here.

### An explicit calibration with a vanishing tail

There is also a version that uses neither unknown index in setting the mark. It gives a necessary and sufficient comparison of relative responses, with a matching upper bound in the perturbed models.

**Theorem 5.** In (45), for every $\beta>K$ and uniformly in $M\ge1$, $\lambda\in[0,1]$ and all sufficiently large $m$,
$$
        \widetilde a_{m,\lambda}(Mm)
              \le C_\beta\,a_m\max\{M^\beta,\lambda^\chi M^k\}.
\tag{54}
$$
In particular take $k=1/3$, $\Gamma=3/2$, $\chi=8/9$, and $\lambda_M=1/\log(eM)$. Then
$$
     \widetilde a_{m,\lambda_M}(Mm)
         \asymp a_m\, M^{1/3}[\log(eM)]^{-8/9}
\tag{55}
$$
uniformly at large bases and large dilations. Set
$$
 D(M,m)={\widetilde a_{m,\lambda_M}(Mm)\over a(Mm)}.
$$
The two relative responses satisfy the exact identity
$$
 \kappa_+-\kappa_-=
  \lim_{M\to\infty}
    {1\over\log M}
     \log\!\left({\limsup_{m\to\infty} D(M,m)
                       \over\liminf_{m\to\infty} D(M,m)}\right).
\tag{56}
$$

**Proof.** Let $f(x)=\max(x^\beta,\lambda^\chi x^k)$ on $x\ge1$. Then $f(1)=1$ and $f(x)/x^\beta$ is nondecreasing, including when $k<\beta$. From the uniform envelope comparison after (52) and (47) at $M=1$, $B(m)\le C a_m$. Suppose (54) fails along a sequence $m\to\infty$. Maximize $Q(v)/(a_m f(v/m))$ over $m\le v\le Mm$ at $L$. Its value tends to infinity by $a_*\le\sqrt2 Q$. The ratio $L/m$ tends to infinity as well. Indeed (47) is uniform on every fixed compact range of dilations, since the width ratios and sums of the displayed weights in its proof are uniformly bounded there and $R_0/n\to0$ uniformly. The envelope comparison gives the same compact-range bound on $Q(v)/a_m$.

For $m\le v\le L$ maximality gives $Q(v)/Q(L)\le(v/L)^\beta$. For $1\le v\le m$ use $Q(v)\le C a_m(v/m)^\alpha$ and $Q(L)\gg a_m(L/m)^\beta$ to obtain the record bound with $\rho_0$ for all late members. In (51) we have $\sqrt{LQ(L)}/R_0\to\infty$ and
$$
 J(L,Q(L))=
    \left({\lambda^\chi (L/m)^k a_m\over Q(L)}\right)^{(3+\Gamma)/2}
                      \longrightarrow0.
$$
The weak-record lemma therefore produces a law in (36) with past power $\beta$, a contradiction. This proves (54). Choose $K<\beta<1/3$ and combine with (46). At the stated $\lambda_M$ the second entry in (54) is eventually larger than the first and agrees with the second lower term in (46). This gives (55).

For completeness set $l(M)=\liminf_m a(Mm)/a_m$ and $u(M)=\limsup_m a(Mm)/a_m$. They are positive and finite by the original power bounds. The single-dilation iteration yields $l(M)\le M^{\kappa_-}$ and $u(M)\ge M^{\kappa_+}$. For every $\delta>0$ the two defining uniform powers give $l(M)\ge c_\delta M^{\kappa_--\delta}$ and $u(M)\le C_\delta M^{\kappa_++\delta}$. By (55) the ratio in (56) is comparable to $u(M)/l(M)$, proving the limit. $\square$

The distinction between (53) and (56) matters for the original problem. Equation (56) allows the relative responses at **all** bases to diverge as a power, and asks whether their spread has subpower growth. Equation (53) would bound a response itself, at a weaker mark. The step that remains is to compare how much centered fluctuation the same added field induces relative to the old metric at different starting distances. Neither the absolute upper bound (54) nor the zero mean of each added band compares those relative effects.


## 9. A comparison using four trips

One can discard magnitudes as well as derivatives in the last step. Fix $k$ as in (45). For $t=Mm$ take four independent trips of length $t$, two in (45) and two in the original model. Denote the probability of the indicated ordering by
$$
   p_k(m,M,\lambda)=
     \mathbb P\big\{|\widetilde T_1-\widetilde T_2|
                              \le |T_3-T_4|\big\}.
\tag{57}
$$
Differences remove the change in speed. The perturbation is always calibrated at $m$, with no observation of $a(Mm)$ required.

**Theorem 6.** For $m\to\infty$ with arbitrary $M\ge1$ and $0\le\lambda\le1$, one has
$$
 p_k(m,M,\lambda)\longrightarrow0
 \quad\Longleftrightarrow\quad
 {\widetilde a_{m,\lambda}(Mm)\over a(Mm)}\longrightarrow\infty .
\tag{58}
$$
In particular let $k=\kappa_+$ and $\lambda_M=1/\log(eM)$. If the indices differ, then
$$
            \lim_{M\to\infty}\liminf_{m\to\infty}
                              p_k(m,M,\lambda_M)=0 .
\tag{59}
$$
For each fixed $M$ the inner lower limit is strictly positive. To settle equality it therefore suffices to keep the probability above **any** fixed positive number for all late bases along an unbounded sequence of dilations. One may also take $\lambda_M=M^{-\delta}$ and require this for arbitrarily small fixed $\delta>0$. No monotonicity of the variance under addition of noise is built into this test.

### A uniform small-interval estimate

We prove, with the normalization of (45), for every sequence $m\to\infty$, $t\ge m$, $\lambda\in[0,1]$, $h\downarrow0$,
$$
 \sup_x\mathbb P\{T_*(0,te_1)\in[x,x+h a_*(t)]\}\longrightarrow0 .
\tag{60}
$$
Pass to subsequences according as $J(t,B(t))$ tends to zero or stays bounded away from zero.

In the latter case repeat the one-coordinate proof of (42). For any $\delta>0$ the two good events can have simultaneous probability at least $1-\delta$ by choosing a larger confinement constant and then a larger derivative cutoff. On that event the derivative with respect to the unit Gaussian coordinate is at least $c_\delta B(t)\sqrt{J(t,B(t))}$, at differentiability points. This is at least a fixed positive multiple of $a_*(t)$ along the subsequence. Conditionally on the other coordinates, the passage value is nondecreasing and Lipschitz. On the inverse image of an interval of length $h a_*(t)$ the integral of its derivative is at most that length, by absolute continuity. The part with derivative at least $c'_\delta a_*(t)$ thus has conditional Gaussian probability at most $C_\delta h$. Add $\delta$ and then let it decrease.

Suppose now that $J(t,B(t))\to0$. Take the maximizing $v$ for $B(t)$ as in Section 8. This is an $\alpha$-record, $v\to\infty$, and $J(v,Q(v))\to0$. The finite future exclusion gives $t/v<D_0$ eventually. Extract a limit $D$ at $v$ and $t/v\to z\in[1,D_0]$. We prove that $D_{0,z}(0,0)$ has no atoms.

First, the law has arbitrarily small durations $s$ at which a two-step trip admits a strictly better midpoint than zero with probability uniformly bounded below along a sequence. We justify the uniformity, which matters here. For an individual weak-record limit, a trip of two unit steps has such a strict improvement with positive probability. If it did not, the stationary field
$$
       U(x)=S_{0,1}(0,x)+S_{1,2}(x,0)
$$
would satisfy $U(y)-U(x)\ge-|y-x|^2$ for all $x,y$ simultaneously by stationarity and continuity. Stationarity here uses independent slabs and separate shears fixing the two outer endpoints. Subdivide a segment and reverse it to see that $U$ is constant. By independence each of the summands then has zero increment variance, and by stationarity each increment is zero almost surely. By spatial translations and symmetry under time reversal, or by applying this to both summands and using their common slab law, the whole unit correction is constant in both spatial variables. Mixing makes this random constant deterministic, contrary to the positive variance proved in Section 7.6.

To transfer this assertion to small times **in the same $D$**, fix $d\in(0,1)$. In the approximating sequence at $v$, maximize $Q(x)/x^{\rho_0}$ over $[1,dv]$ at $r$. The ratio $Q(dv)/Q(v)$ tends to a strictly positive number by moving-duration convergence and positive variance. The $\alpha$-record bound at $v$ yields
$$
         (r/v)^{\alpha-\rho_0}\ \ge\ d^{-\rho_0}Q(dv)/Q(v).
$$
Hence $r/v$ is bounded away from zero at fixed $d$. Also $Q(r)/Q(v)$ is bounded below. Formula (51) gives $J(r,Q(r))\to0$, since changing the two arguments by bounded factors changes $J$ by bounded factors. Extract $r/v\to s_d\in(0,d]$. The rescaled law of $D$ at $s_d$, dividing costs by $\|D_{0,s_d}(0,0)\|_{\psi_1}$ and using the preserving spatial scale, is itself a weak-record limit by the moving-duration comparison. This uses $Q(r)\to\infty$, so that the floor at one in $Q$ is immaterial.

Take $d\downarrow0$ through a sequence. These rescaled laws have a converging subsequence to a weak-record limit on any finite list of unit slabs. Indeed choose a diagonal sequence of the physical records $r$ with $m,r\to\infty$, $J(r,Q(r))\to0$, and laws on the first two spatial sheets approximating the specified rescaled laws within $o(1)$ in a metric for weak convergence. Apply the weak-record lemma to this diagonal sequence. The event of strict improvement at some midpoint is open in the two sheets, being a countable union of strict tests at rational spatial points. The preceding unit-step argument in the diagonal limit gives a fixed positive lower bound along a subsequence. Undoing the units gives the claimed sequence $s\downarrow0$.

Second, an atom of a point cost forces the straight midpoint at every fixed interior cut on the atom event. More precisely, for $0<r<z$ the cost has the representation
$$
    \min_x\{U_r(x)+c_r|x|^2\},\qquad
    c_r={z\over 2r(z-r)},
$$
with $U_r$ stationary by the two independent shears. For a fixed realization consider the minimum with $|x|^2$ replaced by $|x-y|^2$. As a function of $y$ it is locally Lipschitz by coercivity and the envelope. At almost every $y$ of a fixed level set its gradient exists and is zero, by differentiability and the density theorem. At such a point every minimizing $x$ has $2c_r(y-x)=0$, by testing this same competitor at nearby arguments. Integrate over a bounded set of translations and use stationarity to obtain the assertion at $y=0$. Thus on a putative atom, simultaneously at countably many prescribed cuts all minimizing positions must equal zero.

For each of the above short durations $s$, cut $[0,z]$ at the multiples of $s$ it contains. The finite composition minimum is attained by coercivity. On the atom event all its cut positions vanish, so in each of $\lfloor z/(2s)\rfloor$ independent two-step blocks there can be no strict improvement at the midpoint. The probability is at most $(1-c)^{\lfloor z/(2s)\rfloor}$ along the sequence, a contradiction. This proves atomlessness. Weak convergence to this atomless variable, positive limiting variance and convergence of second moments imply (60). Indeed tightness rules out interval centers tending to infinity in the record units after subtracting the longitudinal duration, and a converging sequence of centers would give an atom.

### Proof of the four-trip test

If the ratio in (58) diverges, restrict $|T_3-T_4|$ to at most $C a(t)$, at cost at most $2/C^2$ in probability. Condition on $\widetilde T_2$ and apply (60) to the independent $\widetilde T_1$. Send $C\to\infty$.

Conversely, on any subsequence with the ratio bounded by $L$, the original difference exceeds $a(t)$ in absolute value with probability bounded below. Its second moment is $2a(t)^2$ and its fourth is $O(a(t)^4)$ by the original $\psi_1$ bound, so this follows from Cauchy–Schwarz. A centered perturbed cost lies in $[-2L a(t),2L a(t)]$ with probability at least $3/4$. Cover this interval by at most $2+4L$ disjoint bins of width at most $a(t)$, enlarging $L$ to at least one. Two independent copies fall in a common bin with probability at least $(3/4)^2/(2+4L)$. Independence of the four trips proves the reverse implication and, with (47), positivity at fixed $M$.

Finally at every large $M$ choose arbitrarily late bases with $a(Mm)/a_m\le 2M^{\kappa_-}$. By (46) the ratio in (58) is at least $c M^{k-\kappa_-}/[\log(eM)]^\chi$ along those bases. If $k=\kappa_+>\kappa_-$, apply (58) diagonally to obtain (59). The same proof works for $0<\delta<(k-\kappa_-)/\chi$ with the power amplitude. The missing uniform positive probability across dilations does not follow from the fixed-dilation bound.

### Consequence for deterministic traps

In full generality, take a fixed $b_0<k<1/2$ and $\lambda_M=M^{-\delta}$, $\delta\ge0$. If
$$
          \limsup_{M\to\infty}\liminf_{m\to\infty}
                              p_k(m,M,\lambda_M)>0 ,
\tag{61}
$$
then $\kappa_-\ge k-\chi\delta$. Indeed a smaller lower index makes the ratio in (58) diverge on the low-ratio bases used above. Thus (61) would prove weak unbinding of every deterministic $V_\theta$ with $\kappa_\theta<k-\chi\delta$, by taking an intermediate uniform lower power and applying Theorem C of *Defects*. For instance at $\Gamma=3/2$, any $\delta<3/20$ in (61) would give $\kappa_->1/5$. At the original upper mark, even one positive limsup in the logarithmic-amplitude version of (61) would give equality and unbinding at all the requested strict powers. The calibration uses only $a(m)$ at the starting distance. The unresolved comparison concerns the ordering of two independent time differences after the dilation.

