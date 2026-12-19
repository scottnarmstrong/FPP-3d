# Track 138 · Conditional prediction, moving cuts and Palm screening

## Results and scope

1. **The requested centered mixture is false for the specified velocity.** For the stationary continuum metric, its mean total variation error on the unit ball is at least $c\,w(t)^{-(2-2\alpha)}$ for every sufficiently large $t$. The same lower bound holds for the droplet mixture in Track 129, equation (2.5), with the stipulated linear tilt of a fresh droplet. This applies in two transverse dimensions. The obstruction is the tower property of conditional prediction. It survives subtraction of the entire stationary bias.
2. **There is a power gain for the infrared average in one transverse dimension.** For bounded $C^1$ cylinder tests with bounded derivatives that are invariant under height and slope, I obtain a positive, unspecified exponent at $\kappa=1/3$. The proof uses the continuum disjoint-path comparison of *Braids*, part 1 of the clone lemma. It uses no formula for the stationary law, no Burke property and no integrable input. I state the geometric hypotheses explicitly. I do not infer that comparison from independence alone. The key cancellation is an exact mean-zero identity for a signed local observable seen from a moving cut. The convergence estimate uses a coupling on decreasing time scales.
3. **A conditional route to Palm rank one** uses three independent copies of a normalized Palm transition on one annulus. It gives a local test involving collisions or overlap of the six permuted product laws. A finite-state construction shows the obstruction even with smooth emissions, exact persistence and very good unpinned mixing. The transition estimate for the actual rooted landscape remains open.
4. **There is a conditional replacement for the mixture in two transverse dimensions.** From whole-ball tilt-invariant TV mixing with a strict power margin and all finite moments, §7 reconstructs the full law to higher order on every fixed finite stencil. The two coefficients in (34) are limits of centered conditional predictions of difference quotients and their pairwise products. The trace of the second coefficient is $-2$ times the time derivative of the expected height gain. The result uses the array theorem of *Orchards*. It leaves the whole-ball TV estimate modulo constants open.

The first result leaves tilt-invariant mixing possible. The second does not settle two-dimensional infrared suppression for general nonlinear local tests. In particular these results do not prove local spectral rigidity or equality of the FPP exponents.

## 1. Common setup

Use $d$ for the transverse dimension and normalize the kinetic cost to $K_l(x,y)=|x-y|^2/(2l)$. A fixed change of cost units implements this convention, with the corresponding change of slope units. Write
\[
 q(t)=t^\kappa,\qquad w(t)=t^\xi,\qquad
 \xi=(1+\kappa)/2,\qquad \alpha=\kappa/\xi,\qquad
 \theta_t=w(t)/t,\qquad \beta=2-2\alpha.
\]
Thus $\theta_t^2=t^{\kappa-1}=w(t)^{-\beta}$. In the stated two-dimensional benchmark $(\alpha,\beta)=(7/18,11/9)$. The exponent $2-3\alpha=5/6$ does not enter the lower bound.

Write $D_{s,t}=K_{t-s}+S_{s,t}$ and $T_{s,t}h(y)=\inf_x(h(x)+D_{s,t}(x,y))$. Use the following continuum inputs in the indicated parts of the proof.

* The continuous directed metric has composition, independent time slabs, space and time translations in law, reflection, parabolic shear of the entire field, and exact joint scaling with the units $(t,w(t),q(t))$. The axial cost is nondegenerate. Paths realize the costs, actions add under subdivision, bounded action sublevels with bounded endpoints are compact, and actions confined to positively separated closed spatial sets are independent. In particular the independence concerns actions of **confined paths**, even when unrestricted chord costs are correlated.
* On bounded time windows, with $l=t-s$, use the estimate from *Midpoints*, “Bounds on motion”,
\[
 |S_{s,t}(x,y)|\le U l^\kappa
 (1+|\log l|+\log(2+|x|+|y|))^C. \tag{G}
\]
Here $U\ge1$ has a stretched exponential tail. In §4 we also use the polynomial Hölder modulus there on $l\ge\delta$, $|x|,|y|\le B$, with constant polynomial in $U+B+\delta^{-1}$ and some positive Hölder exponent. A shear by a piecewise linear deterministic translation of space on successive independent slabs preserves the law after the kinetic correction. On a segment of slope $v$ the change of action for the translated path in the translated environment is $v\cdot(y-x)+l|v|^2/2$. This follows on each partition, hence for actions.
* Use a causal stationary zero-slope solution $H$ modulo constants, with spatially stationary increments, reflection symmetry and joint scaling with the metric. Put $\mathcal F_s$ equal to the past through $s$. Future metric increments are independent of $\mathcal F_s$. For §2 the minimizing origin at any fixed earlier time for a prescribed endpoint is unique almost surely. These are the stationary profile and prescribed-direction ray properties of *Rays*, Theorems A and B in the 3D setting. In particular the pullback construction gives causality and scaling. A minimizing segment can be extended by a calibrated past ray at its initial point, so uniqueness applies to intermediate positions too. We use finite moments of all orders for the supremum of anchored heights on the unit ball, as in the profile estimates of *Rays*. In §3 and §4 for a planar metric take these stationary profile and moment hypotheses directly, without needing uniqueness of minimizers.

Write $\tau_z h(x)=h(z+x)-h(z)$. For $\alpha<a<1$, put
\[
 N(h)=1+\sup_x |h(x)-h(0)|/(1+|x|)^a.
\]
The stationary $N$ has all finite moments by summing the dyadic bounds $C_p 2^{j(\alpha-a)}$ in $L^p$. All minimizations with finite $N$ over bounded terminal sets localize to compact sets by (G) and quadratic growth. All path tests below can be taken in completed sigma fields, using the closed action sublevels described in *Midpoints*. The geometric inputs are spelled out to avoid any implicit identification of the metric with a classically forced inviscid PDE.

## 2. A tower obstruction in any transverse dimension

Let $X_t$ denote the position at time $-t$ of the stationary backward minimizer ending at $(0,0)$ and let $V_t=-X_t/t$. This is precisely the velocity in Track 110, Theorem 5, carried into Track 129, equations (2.1) and (2.4). Write $\nu_t$ for its conditional law given $\mathcal F_{-t}$ and $\bar\nu_t$ for its unconditional law. The conditional law depends only on $H_{-t}$, by independence and the variational formula. The same holds for the conditional terminal increment law $P_t$. Denote the stationary increment law by $\mu$, addition of $v\cdot x$ by a superscript $v$, and the fresh increment law of $D_{-t,0}(0,\cdot)$ by $L_t$. Define
\[
 C_t=\mu+\int\mu^v(\nu_t-\bar\nu_t)(dv),\qquad
 B_t=\int L_t^v\,\nu_t(dv).
\]
Use $e_t(A,R)=\mathbb E\sup_E |(P_t-A_t)(E)|$ on increments in the radius $R$ ball, for $A=C,B$. This convention also works for the signed kernel $C_t$ of mass one.

**Theorem 2.1.** Under §1 for $0<\kappa<1$, there exist $c>0$ and $t_0<\infty$ such that
\[
 \min\{ e_t(C,1), e_t(B,1)\}\ \ge\ c\,\theta_t^2
 \qquad(t\ge t_0). \tag{1}
\]
In fact two fixed bounded cosine tests suffice for each kernel. The bound also holds in the sense of a lower bound on the $L^p$ norm of the random TV error for every $p\ge1$.

### 2.1. Producing a pin in the stationary past

Here are details ensuring that the pasts used in the proof have positive probability under the actual stationary law.

First, there are $c_0,R_0,p>0$ such that a unit zero-to-zero crossing of action $\le-c_0$ confined to the radius $R_0$ ball has probability $p$. For completeness, the pressure argument of Track 131, Lemma A1-Patch, works in all $d$. If the axial cost were nonnegative almost surely, shear, scaling and continuity would give $D\ge K$ everywhere. With probability $p_0>0$ the unit cost is strictly positive on a small closed cube about zero times itself, by nondegeneracy and continuity. Tile by translates of this cube with disjoint interiors and let $Y_j$ be the minimum cost of duration $k$ from cube zero to cube $j$. For integers $k,n\ge1$ and $z>0$, summing over cube itineraries and using time independence gives
\[
 \exp(-z\mathbb E D_{0,kn}(0,0))
 \le \mathbb E e^{-zD_{0,kn}(0,0)}
 \le \left(\sum_j\mathbb E e^{-zY_j}\right)^n .
\]
Take $n$th roots and send $n$ to infinity. The left side tends to one by scaling. Then let $z$ increase to infinity. Kinetic domination gives a summable majorant for $z\ge1$, leaving at most $3^d$ neighboring cubes. A zero-cost trip is constant at every integer cut and requires absence of the positive-cost event on all $k$ slabs. Thus $1\le 3^d(1-p_0)^k$, impossible. Confinement for some fixed radius follows from existence of continuous minimizers.

**Lemma 2.2.** For any fixed $z$ with $|z|\le1$ there are events $E_n(z)\in\mathcal F_{-1}$ of positive probability for all sufficiently large $n$ such that
\[
 \mathop{\mathrm{ess\,sup}}_{E_n(z)}
 \mathbb E[|X_1-z|^2\mid\mathcal F_{-1}]\longrightarrow0.
 \tag{2}
\]
On these events $|X_1|\le C(1+U)^C$ with $U$ from the independent last unit slab, uniformly in $n$.

*Proof.* Choose $2/(1+\kappa)<b<1/\kappa$, for instance $b=2$ throughout the benchmark range. Use the layer of duration $\tau=nl$ just before $-1$, divided into $n$ blocks of length $l=n^{-b}$. Normalize the incoming stationary height $g$ by $g(z)=0$ and require $|g(x)|\le C_0(1+|x|)^a$ for a fixed sufficiently large $C_0$. Independently require the scaled confined crossing at $z$ in every block. Given the crossings, impose two more requirements.

* On the full layer, every path outside the open ball of radius $2R_0 w(l)$ about $z$ has action at least its full endpoint kinetic cost minus the right side of (G) with a fixed large coefficient. This event uses only exterior action data. Its conditional probability is at least $3/4$ by separation and (G).
* In each block use (G) in its own scaled coordinates centered at $z$ with coefficient at most $(\log n)^C$. The conditional failure probability is at most $n\,\mathbb P(U>(\log n)^C)/p$, by block independence. Choose $C$ large.

The intersection has positive probability. Write $A=n l^\kappa=n^{1-b\kappa}$. The choice of $b$ ensures $A\to\infty$ and $\tau A\to0$ by powers.

A trial through the cheap crossings followed by the unit trip has total cost at most $-c_0 A+C(1+U)$. For the optimum, let $J$ be the kinetic sum on the blocks and the unit trip, allowing one extra split anywhere in the layer. Every node has distance at most $2\sqrt J$ from the final zero by Cauchy–Schwarz. The lower bounds on the block costs, including the split block, give
\[
 J\le C(1+U)(1+J^{a/2}+\log^C(2+J))
      + C A(\log n)^C(1+\log^C(2+J)).
\]
Indeed the scaled positions cost at most an extra $O(\log n)$ inside the logarithm, and $s^\kappa(1+|\log s|)^C$ is bounded for $0<s\le1$. Absorbing the sublinear terms gives
$J\le C(1+U)^C A(\log n)^C$, with enlarged powers. For the last term this follows by dividing by $A$ and using $\log(2+J)\le\log(2+A)+\log(2+J/A)$.

If the optimum avoids the open ball throughout, the exterior bound instead gives a total lower bound $-C(1+U)^C$ and a bound $C(1+U)^C$ on the two-term kinetic sum for the whole layer and unit trip. These follow by the same absorption with $\tau^\kappa(1+|\log\tau|)^C$ bounded. Avoidance is therefore impossible for bounded $U$ and $n$ large enough depending only on that bound. On a visit, split at the visit to get
\[
 |X_1-z|\le 2R_0 w(l)+C(1+U)^C\sqrt{\tau A}(\log n)^C .
\]
Together the two cases give the asserted domination. Truncating $U$ and then removing the truncation proves (2) uniformly. $\square$

### 2.2. The defect in the second moment

Fix a unit vector $e$ and set $m=\mathbb E(e\cdot X_1)^2$. This is finite, including higher moments, by comparing with the trial at zero and using (G) and $N(H_{-1})$. It is positive by (2) at $z=e$. Define
\[
 A_t=\mathbb E[(e\cdot V_t)^2\mid\mathcal F_{-t}]-m t^{\kappa-1}.
\]

**Lemma 2.3.** For some fixed $0<r<1$ and $d_0>0$,
\[
 \|A_t-\mathbb E[A_{rt}\mid\mathcal F_{-t}]\|_1
       = d_0\,t^{\kappa-1}. \tag{3}
\]

*Proof.* It suffices to get strict positivity at $t=1$. Indeed the conditional quantities are functions of the scaled incoming profile and the independent subsequent slabs, and the intermediate profile is obtained by composition. This gives the identity by joint scaling, including the conditional expectation.

Take $r=1-u$. On $E_n(0)$,
\[
 \mathbb E[|X_{1-u}-X_1|^2\mid\mathcal F_{-1}]
       \le C u^{1+\kappa}(1+|\log u|)^C
       =o(u) \tag{4}
\]
uniformly for $0<u<1/2$. Here is the motion estimate in detail. A cut in the unit trip bounds the squared distance to its chord divided by twice the product of the time fractions by the sum of three absolute corrections. By (G), absorbing logarithms of the cut position and using Lemma 2.2 bounds all positions by $C(1+U)^C$. On any initial subinterval of length $s\le1$, the same argument bounds the deviation at any cut from that subinterval's chord by $C(1+U)^C s^\xi(1+|\log s|)^C$. Compare average velocities on lengths $u,2u,\ldots,1$ with a last ratio at most two. The differences are bounded by these errors divided by the shorter length. Summation is geometric since $\xi<1$. Multiply by $u$, square and integrate to obtain (4).

If the norm in (3) vanished at $t=1$, the tower property would give
\[
 \mathbb E[(e\cdot X_r)^2\mid\mathcal F_{-1}]
 = r^2\mathbb E[(e\cdot X_1)^2\mid\mathcal F_{-1}]
     +m(r^{1+\kappa}-r^2). \tag{5}
\]
The last term is asymptotic to $m(1-\kappa)u$. Choose $u$ small enough that twice the bound in (4) is less than a quarter of that term. Then fix $n$ so large that twice the left side of (2) at $z=0$ is less than a quarter of the same term. The left side of (5) is less than half the term on an event of positive probability. This proves (3). $\square$

The same argument works for the trace with $|\cdot|^2$ in place of $(e\cdot\,)^2$, hence also after rotational averaging in the isotropic case.

### 2.3. Bounded tests and a bound at every lag

*Proof of Theorem 2.1.* Fix the $r$ from (3) and take $b=r^\xi/2$. Let
\[
 f(h)=\cos\{\rho[h(be/2)-h(-be/2)]\},\qquad c_f=\mu f>1/2
\]
with $\rho>0$ sufficiently small. Reflection kills the sine expectation for both $\mu$ and $L_s$. Let $Z_s=\mathbb E[\cos(\rho b\,e\cdot V_s)\mid\mathcal F_{-s}]$. Taylor's inequality with the fourth moment gives
\[
 C_s f=c_f+c_f(Z_s-\mathbb E Z_s)
      =c_f-\tfrac12 c_f\rho^2 b^2 A_s + O_{L^1}(\theta_s^4).
 \tag{6}
\]
In fact $\|Z_s-1\|_1=O(\theta_s^2)$. For the droplet case put $l_s=L_s f$. Then $B_s f=l_s Z_s$. With $a_s=\mathbb E|P_s f-B_s f|$, averaging yields
$|l_s\mathbb E Z_s-c_f|\le a_s$, hence $|l_s-c_f|\le a_s+O(\theta_s^2)$. Centering $l_s Z_s$ gives
\[
 \|P_s f-[c_f-\tfrac12 c_f\rho^2 b^2 A_s]\|_1
 \le C(a_s+\theta_s^4).
\]
The same bound for $C$ follows from (6) with $a_s=\mathbb E|P_s f-C_s f|$.

True predictions of this *same* $f$ at $t$ and $rt$ satisfy the tower identity. Subtract, contract in $L^1$, and use (3) to obtain, for either kernel,
\[
 \tfrac12 c_f\rho^2 b^2 d_0\theta_t^2
       \le C(a_t+a_{rt}+\theta_t^4). \tag{7}
\]
By scaling, $a_{rt}$ equals the error at lag $t$ for the test with separation $b/r^\xi$ and frequency $\rho r^\kappa$. Indeed scaling heights by $r^\kappa$ and positions by $r^\xi$ changes velocity by $r^{\kappa-\xi}=r^{\xi-1}$, exactly the scaling of the realized chord velocity. This works also for the subtracted unconditional law and for the fresh droplet. Both tests are supported in the unit ball. Each error is at most twice the mean TV there. Equation (7) proves (1), and Jensen gives the $L^p$ claim. $\square$

**Implications.** Equation (2.6) of Track 129 is impossible with any positive improvement in the exponent, even tested on a fixed finite stencil containing both pairs of points. This obstruction also rules out the corresponding approximation of two independent conditional profiles in mean absolute test error for the centered mixture, since its error has mean zero and Jensen bounds the one-profile error by the two-profile error. The argument does not concern a fit in which the mixing measure is allowed to be redefined. A downstream implication proved *assuming* the centered estimate is logically distinct from proving that its premise is attainable.

### 2.4. What a replacement coefficient must do

Suppose the prediction of a fixed bounded test, after subtraction of its stationary mean, is a nonzero constant times a coefficient of scaling degree $-\beta$ with $o_{L^1}(\theta_t^2)$ remainder. If the coefficient scales jointly with the past, the same subtraction and scaling force (3) for that coefficient with zero right side, for each fixed $0<r<1$. There is a natural scalar source of compatible coefficients. Set
\[
 b_t(h)=\mathbb E[T_{0,t}h(0)-h(0)],\qquad M_s f(h)=\mathbb E f(T_{0,s}h).
\]
Then $b_{s+t}=b_s+M_s b_t$. Stationarity and scaling give $\mu b_t=0$, since it is both additive and proportional to $t^\kappa$. Shear and stationary zero-mean increments give $\mu^v b_t=-t|v|^2/2$. Thus the observable $-2b_1$ detects the trace with exactly unit coefficient, and
\[
 M_t(-2b_1)=-2(b_{t+1}-b_t)
\]
is an exact compatible prediction. In the distributional time sense $M_s\partial_t b_t=\partial_t b_{s+t}$, by testing the cocycle against compactly supported time derivatives and using (G). If $b_t$ is strongly differentiable in $L^1(\mu)$ for positive time then $-2\partial_t b_t$ has the requisite homogeneity by scaling. Corollary 7.2 proves this differentiability under an additional mixing hypothesis. The cocycle gives a test for future expansions without any pointwise Hamilton–Jacobi assumption.

## 3. A one-dimensional power from the interface

Here $d=1$, $0<\kappa\le1/3$. In addition to §1 use the following specific disjoint-occurrence bound in scaled unit time. Write $P(B,h)$ for the probability of some correction $\le-h$ on some subinterval with endpoints in $[-B,B]$. The probability of two paths with disjoint space-time graphs, on possibly different subintervals in $[-B,B]$ spatially, each having action minus its own endpoint kinetic cost at most $-h$, is at most $P(B+1,h')^2$ for every $0<h'<h$. This is the first comparison of *Braids*, lemma labeled “clone”. In particular it is an explicit hypothesis if working with abstract axioms without that comparison. No quantitative separation or mixing exponent is assumed.

Let $F(h)=f((h(x_i))_{i=1}^m)$, with $|x_i|\le R_*$, $f\in C_b^1$, and $f$ invariant under addition of $(c+v x_i)_i$ for all $c,v$. Let $\sigma_s$ be the covariance spectral measure of $x\mapsto M_s(F\circ\tau_x)(H)-\mu F$, with covariance $\int e^{ikx}\sigma_s(dk)$. Existence follows from continuity and stationarity. If the convention is $\sigma_s(dk)=S_F(k;s)\,dk/(2\pi)$ the conclusion below gives the requested density average up to a constant.

**Theorem 3.1.** There exist $\epsilon_0,\delta>0$ depending on the metric and exponent such that for every $0\le\epsilon\le\epsilon_0$, $s\ge2$ and $L=w(s)^{1-\epsilon}$,
\[
 L\,\sigma_s([-1/L,1/L])\le C_F w(s)^{-\delta}. \tag{8}
\]
The bound is uniform for fixed stencil and bounded first derivatives and supremum norm. No absolute continuity or integrability of the initial covariance is required. An example in scope is $F(h)=\cos(h(-1)-2h(0)+h(1))$.

### 3.1. The cut and its signed observable

In one transverse dimension the cost is Monge. For $z_1<z_2$, $x_1<x_2$, the crossed pair of minimizing paths meets and swapping tails gives
\[
 D(z_1,x_1)+D(z_2,x_2)\le D(z_1,x_2)+D(z_2,x_1).
\]
Use the **leftmost** minimizing starting point $Z(x)$ for an input $h$. This is nondecreasing by the inequality and the tie convention. It is left continuous by compactness, continuity and minimality of the selected point. It tends to $\pm\infty$ at the corresponding ends by sublinear growth and (G). Define the terminal cut $Y(a)$ by
\[
 \{x:Z(x)>a\}=(Y(a),\infty).
\]
The convention matters when a fan of endpoints chooses the cut itself. For two successive slabs $Z_{12}(x)=Z_1(Z_2(x))$, where slab two uses the evolved input. Indeed one takes the smallest initial point over all optimal intermediate points and $Z_1$ is nondecreasing. Hence $Y_{12}(a)=Y_2(Y_1(a))$ exactly. We mark the cut, translate it to zero and subtract the height there after each step.

Define a bounded local functional on a profile $h$ by
\[
 Q(h)=\int_{\mathbb R}
 \sum_i f_i((h(v+x_j))_j)\,{\bf1}_{v+x_i>0}\,dv,
 \qquad f_i=\partial_i f .
 \tag{9}
\]
The integrand is supported on $|v|\le R_*$ because $\sum_i f_i=0$. The functional is invariant under additive affine functions since the derivatives are. Only the profile in $[-2R_*,2R_*]$ matters.

**Lemma 3.2 (flat input).** With cut initially at zero and terminal time $t>0$,
\[
 \mathbb E Q(\tau_{Y(0)}T_{0,t}0)=0. \tag{10}
\]

*Proof.* Start from $h_v(x)=vx$. Shear and translation invariance give an output distributed as the flat output at $x-tv$ plus $vx-tv^2/2$, with the starting-point map simultaneously that of the flat output at $x-tv$. Thus $\mathbb E F(T h_v)$ is constant in $v$, and $Q$ seen from the transported cut has the same expectation for every $v$. At fixed terminal sites, the minimum as a function of $v$ is concave, locally Lipschitz and differentiable almost everywhere with derivative $Z_v(x_i)$. A compact range of slopes has a common integrable bound on these origins by quadratic localization and (G). The chain rule and Fubini, or integration against a smooth compactly supported test in $v$, give
\[
 0=\mathbb E\sum_i f_i((T h_v(x_j))_j) Z_v(x_i)
 \quad\text{for almost every }v .
\]
Write $Z=\int({\bf1}_{Z>a}-{\bf1}_{0>a})\,da$. The subtracted terms cancel. The integral of absolute values after summation is bounded by $C_F(\max_i Z_v(x_i)-\min_i Z_v(x_i))$. Translate the environment by $a$. Initial data become the same slope modulo a constant, terminal sites become $x_i-a$ and the threshold becomes $Y_v(0)$. Integrate over $a$ in this translated expectation and change variable to $-a-Y_v(0)$. This is exactly (9) at the cut. The result is independent of $v$, proving (10). $\square$

The quantitative input proved in §4 is as follows. In it space, height and time at the start are in units $W=w(t),W^\alpha,t$. For a cut $a_0$ let
\[
 N_0=N\big(W^{-\alpha}(\tau_{a_0}h)(W\,\cdot)\big).
\]

**Lemma 3.3 (loss of dependence at the cut).** For $t\ge1$ and deterministic continuous $h$ with $N_0<\infty$,
\[
 \left|\mathbb E Q(\tau_{Y(a_0)}T_{0,t}h)\right|
 \le C_F(1+N_0)^C W^{-c} \tag{11}
\]
for some $c>0$. At an intermediate time with remaining spatial scale $W'\in[1,W]$, the norm defined as $N_0$ in the new units at the current cut has $p$th moment bounded by $C_p(1+N_0)^{C_p}$. The displacement over the remaining time has first absolute moment at most $C W'(1+N_0)^C$.

### 3.2. Bounded variation at the middle time

To prove (8) write $s=2t$, $W=w(t)$, and take independent initial profiles with law $\mu$. Run both through the *same* first slab of duration $t$. Let $h_0,h_1$ be the anchored middle profiles, $d_0=h_1-h_0$, $h_\lambda=h_0+\lambda d_0$, $0\le\lambda\le1$. In this section $d_0$ denotes a function, unrelated to the constant in (3). In units $W,W^\alpha$ the two middle norms have all moments uniformly by stationarity. The interpolation norms are bounded by their sum.

A useful stronger fact in these units is
\[
 |d d_0|([-RW,RW])\le W^\alpha C(1+R+J)^C,\qquad R\ge1, \tag{12}
\]
where $|d d_0|$ denotes total variation of the Stieltjes measure and $J$ has all finite moments uniformly. Indeed in scaled units all optimizing origins on $[-R,R]$ for both inputs lie in $[-B,B]$ for $B=C(1+R+J)^C$ by (G), taking $J$ to include the first slab coefficient and incoming norms. Every increment from $x$ to $y>x$ of either output lies between $D(B,y)-D(B,x)$ and $D(-B,y)-D(-B,x)$. Test the optimizer at one endpoint at the other and apply Monge. The difference of the two bounding increments telescopes along any partition, leaving just the rectangular increment of the cost, bounded polynomially by (G). This proves (12). Continuity makes the signed measure atomless.

### 3.3. Averaging the derivative

Choose a real smooth compactly supported $\phi$ of integral one with $|\widehat\phi|\ge1/2$ on $[-1,1]$, for instance a nonnegative function with sufficiently small support. Set $\phi_L(x)=L^{-1}\phi(x/L)$ with $L=w(2t)^{1-\epsilon}$. For fixed middle profiles evolve $h_\lambda$ over the fresh second slab. Write $h^+=T h_\lambda$ and $Y(a_0)$ for its cut map. Differentiating the spatial average of $F$ in $\lambda$ and integrating from zero to one gives the difference between the two terminal averages as
\[
 \int_0^1\int_{\mathbb R} D_\lambda(a_0)\,d d_0(a_0)\,d\lambda,\qquad
 D_\lambda(a_0)=\int\phi_L(x)\sum_i f_i((h^+(x+x_j))_j)
          {\bf1}_{x+x_i>Y(a_0)}\,dx . \tag{13}
\]
For justification, the terminal minimum is concave in $\lambda$, locally and globally Lipschitz on this interval by uniform localization. At differentiability points every selected minimizing origin gives the same derivative $d_0(Z)$. Apply the chain rule, write differences of $d_0$ as cut integrals and use $\sum f_i=0$. On a fixed realization all origins involved are in one compact set uniformly over $\lambda$ and the support of the spatial integral. Equation (12) and polynomial localization give integrability for the changes of order, also in $L^2$. No density for $Z$ is needed.

At a fixed cut replace $\phi_L(x)$ by $\phi_L(Y)$ in (13). The deterministic error is at most $C_F L^{-2}$ since the integrand vanishes for $|x-Y|>R_*$. The remaining term is $\phi_L(Y)Q(\tau_Y h^+)$. With $W'=W^{1/2}$ stop when the remaining time is $(W')^{1/\xi}$ and denote the current cut by $Y'$. Replacing $\phi_L(Y)$ by $\phi_L(Y')$ costs at most $C_F L^{-2} W'(1+N_0)^C$ in mean absolute value. Now condition at the stop and apply Lemma 3.3, including its moment assertion. Conditional on the middle inputs, writing $\mathbb E_2$ for integration of the second slab, this gives
\[
 |\mathbb E_2 D_\lambda(a_0)|
 \le C_F(1+N_0)^C L^{-1}
       \big(W^{-c/2}+W^{1/2}/L\big). \tag{14}
\]
The marked norm here is at most $C(1+|a_0|/W)^a$ times the sum of the two middle norms, by recentering.

For clarity, the following bounds show exactly how the polynomial factors are paid. For $|a_0|\le W^{1+\eta}$, (12) and (14) bound the $L^2$ norm of the integrated conditional expectation by
\[
 C_F W^\alpha L^{-1} W^{C_1\eta}
     (W^{-c/2}+W^{1/2}/L).
\]
On each annulus $2^j W<|a_0|\le2^{j+1} W$ outside this range (allow a partial first annulus), use $|D_\lambda|\le C_F/L$. It vanishes unless some origin of a site in the enlarged support reaches distance $2^jW$ or more. In scaled units the largest such distance, uniformly over $\lambda$, is bounded by a polynomial in the middle norms and the second slab coefficient. It has every finite moment. By (12), Hölder and Markov, the annulus contributes at most $C_{F,P} W^\alpha L^{-1}2^{-jP}$ in $L^2$ for arbitrary $P$, also after conditional expectation. Choose $\epsilon\le1/4$, then $\eta>0$ with $C_1\eta<\min(c/2,1/4)/2$, then $P$ large. This gives
\[
 \left\|\mathbb E_2\left[\int\phi_L(x)
 (F(\tau_x T h_1)-F(\tau_x T h_0))\,dx\right]\right\|_2
 \le C_F W^{\alpha-c_1}/L \tag{15}
\]
for some $c_1>0$.

Finally average over the shared first slab conditional on the two initial profiles. Jensen bounds the $L^2$ norm of the difference of the two independent spatially averaged predictions by (15). Its square is twice the variance of one prediction. That variance is $\int |\widehat\phi(Lk)|^2\sigma_{2t}(dk)$. Consequently
\[
 L\,\sigma_{2t}([-1/L,1/L])
       \le C_F W^{2\alpha-1-2c_1+\epsilon}.
\]
Take $\epsilon_0\le\min(1/4,c_1)$ and use $2\alpha\le1$. This proves Theorem 3.1 subject to Lemma 3.3. $\square$

## 4. Proof of the cut estimate

We first give the norm estimate, then a construction synchronizing two cuts, then a renewal argument. This section concerns one transverse dimension throughout.

### 4.1. The process on decreasing time scales

Start with unit remaining time, anchored $h$ and cut zero. Choose a large fixed spatial ratio $b>1$, put $\ell=b^{-1/\xi}$, $D=1-\ell\ge1/2$, and write $u=T_{0,D}h$, $Y=Y(0)$. A step sends the input to
\[
 h'(x)=b^\alpha(u(Y+x/b)-u(Y)).
\]
By composition of the cuts and independent increments, the normalized process is a homogeneous Markov chain until the remaining time is of order one in the original units. The following pathwise drift holds with $b$ fixed sufficiently large,
\[
 N(h')\le \tfrac14 N(h)+C_b(1+U)^C. \tag{16}
\]
To see this put $K=N(h)$, $A=K+(1+U)^p$, $R=A^{1/(2-a)}$, where $p$ is a sufficiently large fixed power. At every optimizer $z$ for terminal $x$, comparison with $x$ and absorption of $K|z-x|^a$ and logarithms give
\[
 |z-x|\le C(R+\sqrt A\,|x|^{a/2}),\qquad
 |u(x)|\le C(R^2+A|x|^a).
\]
For example, bound $U\log^C(2+|x|+|z|)$ by $C(1+U)^p(1+|x|^a+|z-x|^a)$ and use Young's inequality. These bounds hold uniformly for durations in $(0,1]$ in the second estimate and displacement bound, by (G). Thus $|Y|\le C R$ by testing at $\pm C'R$ with large $C'$. For $|v|\ge R$, $|u(Y+v)-u(Y)|\le CA|v|^a$. For $|v|\le R$ use the same optimizer at both endpoints, in both directions. The kinetic difference is bounded by $CR|v|$ since $D\ge1/2$, and the corrections by $CU(1+\log(2+R))^C$. After multiplying by $b^\alpha/(1+b|v|)^a$, the kinetic and far terms are at most $Cb^{\alpha-a}A$. First choose $b$ large and then absorb the logarithmic term into $K/8+C_b(1+U)^C$. This proves (16).

Iteration in $L^p$ gives all stated uniform moments at step times. A partial step of duration in $[0,D]$ has spatial magnification at most $b$ and needs only the two crude bounds on $u$ and $Y$, giving a polynomial bound on the new norm even at arbitrarily small duration. The displacement bound applied in the remaining units proves the last assertion of Lemma 3.3.

### 4.2. A short layer with two separate cheap crossings

We record the exact noise event used below. Fix a saving $M>1$, a small tolerance $\omega>0$ and two centers in a bounded interval separated by at least one. There are arbitrarily short deterministic durations $l$ on which the following simultaneous event has positive probability. Write $H=M/l^\kappa$, $r=H w(l)$, so $r\to0$. There is a fixed $\gamma>0$ independent of $M,\omega$.

1. At either center a center-to-center crossing stays within $r/8$ and has action $\le-M$.
2. In either closed radius $3r$ tube every path on any subinterval has action at least its endpoint kinetic cost minus $M+\omega$. Any two paths in that tube each with action minus kinetic cost $\le-(1-\gamma)M$ meet.
3. On every subinterval, any path avoiding the two open radius $r$ balls has action at least its kinetic cost minus
\[
 C l^\kappa(1+|\log l|+\log(2+|x|+|y|))^C \tag{17}
\]
for endpoints $x,y$. The constants can be fixed independently of the duration and $M$.

Here are details of the level selection, following *Braids*, lemmas “clone” and “fast”, and the separated trip construction in *Pairs*. They explain why a small failure probability without conditioning is insufficient. Let $p(H)=\mathbb P(D_{0,1}(0,0)\le-H)$ and $I=-\log p$. Then $cH^\chi\le I(H)\le CH^m$ for large $H$ and some $\chi,m>0$, by (G) and concatenating $\lceil (H/c_0)^{1/(1-\kappa)}\rceil$ scaled independent negative crossings from §2.1. For sufficiently small fixed $\gamma>0$ and then any sufficiently small $\zeta>0$ with $\zeta M\le\omega$, arbitrarily large levels satisfy
\[
 I((1-2\gamma)H)\ge\tfrac34 I(H),\qquad
 I((1+\zeta/2)H)\ge(1+c_\zeta)I(H). \tag{18}
\]
Indeed put $b'=1+\zeta/2$, $n=\lceil-\log(1-2\gamma)/\log b'\rceil$, $g=\log(4/3)$ and $A_j=\log I((b')^j)$. Choose the parameters so $nm\log b'<g/4$. The linear upper bound $A_j\le mj\log b'+O(1)$ gives arbitrarily late disjoint blocks of $n$ increments of sum $\le g/2$. Starting at the end of one, find the first forward increment at least $\min(g/(3n),\chi\log b'/2)$. It exists by the linear lower bound. The preceding $n$ increments sum to less than $g$, proving (18).

In unit coordinates the probability of any correction, or sum of two consecutive corrections, below $-(1+\zeta)H$ with all nodes within $3H$ is $o(p(H))$. Indeed each fixed sum has the law of the sum of independent axial costs on the given durations by shear and time independence. Append a trial on the unused duration costing at most a fixed $C$ with probability at least $1/2$. Composition bounds the probability below $-x$ by $2p(x-C)$. Discard $U>H^P$ with $P$ so large its probability is $o(p(H)^2)$. By (G), durations below $H^{-P'}$ then contribute at most one each for $P'$ large. After dropping such terms the modulus in §1 gives a polynomial net of the remaining tuples with error at most a constant. One may take a net within the permitted parameter set by choosing a representative in each occupied mesh cube. Thus (18) pays the polynomial cost. Likewise $P(3H+1,(1-3\gamma/2)H)$ is bounded by $o(p(H)^2)+CH^C p((1-2\gamma)H)$. The disjoint-path bound in §3 squares this quantity, giving $o(p(H))$ for failure of meeting. A zero-to-zero optimal trip of cost $\le-H$ exiting radius $H/8$ would at its first hit pay kinetic sum at least $cH^2$, contradicting the two-correction bound. Thus the confined crossing has probability at least $p(H)-o(p(H))$.

Scale back. The lower bound for confined actions and the meeting test in each $3r$ tube depend only on that tube, with failure $o(p(H))$. Condition on the two confined crossings. Each tube test is independent of the other crossing, so its conditional failure is $o(1)$. The exterior test is independent of **both crossings jointly** by separation from their union, with failure at most $1/4$ by (G). No independence of the overlapping lower-bound tests is needed. This proves the claimed event.

We spell out a useful consequence for arbitrary paths across the layer. Call a path confined if it stays in one closed $3r$ tube throughout. A path missing both closed $r$ balls satisfies (17). For a visiting path, split at the first hit of a closed $r$ ball, follow to the first exit to distance $3r$ or the end, and repeat starting at the next hit of either $r$ ball. All completed exits cost at least $2H^2 l^\kappa-M-\omega$ each. There are finitely many by uniform continuity. Exterior pieces have (17), and only the initial and final endpoints can be unbounded. If there is a visit with no completed exit but the path was outside the corresponding $3r$ tube before the first hit, split that exterior portion at distance $3r$. The inward trip to $r$ also pays at least $2H^2 l^\kappa$ before errors. These estimates give, for $H$ sufficiently large, the following bounds with $J_l=|y-x|^2/(2l)$ and $E_l$ the expression (17) with enlarged constants:
\[
\begin{array}{ll}
 \text{confined} & J_l-M-\omega,\\
 \text{misses both}& J_l-E_l,\\
 \text{visits but is not confined}&
            J_l/2+H^2 l^\kappa/2-M-\omega-E_l .
\end{array} \tag{19}
\]
For the last line keep half of every kinetic term for Cauchy–Schwarz across the whole layer. The other half on each completed excursion pays its own saving and intervening bounded-endpoint errors with at least $H^2 l^\kappa/2$ left. A possible final unfinished visit costs at worst one more saving. The same accounting applies to the initial inward trip. In particular $H^2l^\kappa=MH$ diverges.

### 4.3. Synchronizing the two competing sides

**Lemma 4.1.** Fix $K_0<\infty$ and the step ratio $b$ of (16). For every sufficiently large $R$ there is $p_R>0$ such that two inputs with $N\le K_0$ admit a coupling of their next steps with probability at least $p_R$ of the following event. The two normalized outputs agree on $[-R,R]$, both have $N\le C_R$, and each output $h'$ satisfies
\[
 h'(x)\ge-C_*(1+|x|)^a\quad\text{for all }x,\qquad
 h'(x)\le C_*(1+|x|)^2\quad (|x|\le R). \tag{20}
\]
Here $C_*$ can depend on $K_0,b$ but is independent of $R$.

*Proof.* We give the construction in unscaled step coordinates. Choose a desired terminal interval $[-L,L]$ with $L$ large compared with $R$ and the fixed constants below. Use three layers as in §4.2, each of length $l$, with centers
\[
 (-1,1),\qquad(-2,2),\qquad(-1,1).
\]
Use an initial ordinary slab of duration $t_0$, gaps of equal duration $d$ between layers, and a final ordinary slab of duration $D-t_0-2d-3l\ge1/4$. On each ordinary slab require (G) and the modulus with a fixed sufficiently large bound on $U$, an event of uniformly positive probability. First choose $t_0$ small, then $d$ small depending on $L$, then $M$ large, then $\omega$ small and $H$ sufficiently large along (18). All bounds are uniform over inputs anchored at zero with $N\le K_0$.

Apply a time-dependent translation rising linearly from zero to $\theta$ on the first gap, constant on layer two, falling linearly to zero on the second gap, zero elsewhere, with $|\theta|\le 1/10$. For each fixed $\theta$ this transforms an **unconditioned** field to a field of the same law. In original coordinates only the kinetic costs of the two gaps change, by the piecewise shear formula. In particular the admissible paths for any prescribed choice of tubes can be held fixed in those coordinates.

Here are the cost comparisons used for this construction.

* Write $g_i=(T_{0,t_0}h)(i)$ for $i=\pm1$. These numbers are bounded by a constant depending on $K_0$ and the ordinary bound, uniformly for $t_0\le1/8$, by the trial from $i$ and quadratic domination. For all endpoints sufficiently close to $i$, every optimizing origin has strict sign $i$. Indeed an origin on the other closed half-line pays distance at least $1/2$ and the kinetic term dominates the input growth and (G) as $t_0$ decreases. Choose $t_0$ accordingly. The values near $i$ converge uniformly to $g_i$ as the neighborhood shrinks, by localization and the modulus for this fixed $t_0$.
* For paths confined on all three layers with labels $(i,j,k)\in\{-1,1\}^3$, the minimum to $x\in[-L,L]$ is, within $3\omega+o(1)$,
\[
 -3M+g_i+
 \frac{(2j+\theta-i)^2+(k-2j-\theta)^2}{2d}
 +S_1(i,2j)+S_2(2j,k)+D_f(k,x). \tag{21}
\]
Here subscripts $1,2$ denote the original gap corrections, and $f$ the final ordinary cost. The upper bound follows from the three center trips. The lower bound follows from (19), dropping the nonnegative layer kinetic terms. The $o(1)$ is uniform as $H\to\infty$ at fixed earlier choices because all tube radii vanish and the ordinary costs have the stated modulus. The gap corrections at the centers are bounded independently of $d$ by (G).
* For clarity about paths outside these classes, in translated coordinates sum (19) and the ordinary lower bounds. If $J$ is the total endpoint kinetic sum over the seven pieces and $n_c$ counts layers missing both balls, this gives
\[
 \mathrm{cost}\ge -3(M+\omega)+n_c M+
 {\bf1}_{\text{some nonconfined visit}}\,MH/2
 +J/4-C(1+|x|)^a. \tag{22}
\]
Indeed in translated coordinates the ordinary kinetic terms are the actual endpoint costs of straight motion, with the old corrections at positions shifted by at most $1/10$. Every node is within $\sqrt{2DJ}$ of $x$. Absorb the input growth and all logarithms into $J/4+C(1+|x|)^a$. Constants are independent of $L,d,M,H$ for $\omega\le1$. Thus on the desired compact interval all optimal paths are in the classes (21), once $M$ and then $H$ are large. The same comparisons apply to the constrained constant-label trials themselves.
* In (21) the two constant labels have kinetic sums $(i+\theta)^2/d$. Every other pattern has a mismatch costing at least $(2.9)^2/(2d)$ on one gap alone. Choose $d$ small enough to exclude them throughout $[-L,L]$ using the uniform ordinary bounds there. Choose $\omega$ small and then $H$ large so the displayed error in (21) is less than one. Moreover **every** constrained constant-label optimizer saves at least $(1-\gamma)M$ relative to its endpoint kinetic cost on the last layer. Otherwise its lower bound in (21) increases by at least $\gamma M-2\omega-o(1)$ relative to the center trial. This is impossible by the choice of $M$. Existence of these constrained optimizers follows by compactness, since the center trials are finite and the initial positions localize.

Let $C_i(h,\theta,x)$ be the minimum for constant label $i$. For a fixed base field, any two such optimizers of the same label, even with different inputs, translations and endpoints, meet in layer three by §4.2. The translation is zero there and afterwards. Swapping tails at a meeting preserves the closed tube constraint. Optimality in both problems therefore implies
\[
 C_i(h,\theta,x)=C_i(h,\theta,0)+B_i(x) \tag{23}
\]
with $B_i$ independent of $h,\theta$. Indeed compare the two assignments of $x,0$ to two inputs and translations, using the swap in both directions. The actual output is the smaller of the two costs, and the leftmost initial origin is positive exactly when $C_+<C_-$. At a tie it is negative.

Set $G_h(\theta)=C_+(h,\theta,0)-C_-(h,\theta,0)$. Formula (21) shows $G_h(\theta)=4\theta/d+O(1)$ with constants independent of $L,d$ for the indicated choices. Decrease $d$ at its choice stage so that the range covers $[-1,1]$. More precisely for $\theta_2>\theta_1$,
\[
 (3/d)(\theta_2-\theta_1)
 \le G_h(\theta_2)-G_h(\theta_1)
 \le (5/d)(\theta_2-\theta_1). \tag{24}
\]
For any fixed admissible path the derivative of the gap costs is $(2i+2\theta+O(r))/d$, from the two signed displacements. Integrate and then take infima in the fixed path classes. Subtraction cancels the common integral of $2\theta/d$ and yields (24). This step avoids differentiating any random sheet in space.

Take a common unconditioned base field. On the good event, the images under the two $G_h$ of the uniform law on $[-1/10,1/10]$ both dominate $d$ times Lebesgue measure on $[-1,1]$ by (24). Couple through that common submeasure and the inverse maps, using the remaining probabilities for the residual laws. Off the good event take ordinary uniform translations. Each translation is marginally uniform conditional on the base field, so each transformed slab has precisely its unconditioned law. All choices use measurable infima and inverses of continuous strictly monotone functions. On a match, the two gaps are equal in $[-1,1]$. Equation (23) gives identical outputs modulo constants throughout the interval, including identical sign partitions.

We verify that the cut and growth bounds are uniform in the size of the interval. From (21) and (23),
\[
 B_i(x)=D_f(i,x)-D_f(i,0)+O(1),\quad |x|\le L .
\]
Thus $B_+(x)-B_-(x)=-2x/t_f+O(1+\log^C(2+|x|))$ for final duration $t_f\in[1/4,1]$. At two sufficiently large fixed opposite points the signs are forced, locating the common cut in a fixed bounded interval by monotonicity. On $[-L,L]$ the upper bound relative to the value at zero is $C(1+|x|)^2$. For the lower bound globally, (22) suffices for any missing layer or nonconfined visit, since the value at zero is at most $-3M+1.21/d+C$ and $M$ was chosen large. For paths confined in all layers, the kinetic sum of the gaps is at least $\min_i (i+\theta)^2/d-O(1)$, by the same label comparison and $r/d$ small. The early cost and gap corrections are bounded below independently of $L$, and the final cost is bounded below by $-C(1+|x|)^a$. Compare with the center trial at zero choosing the cheaper kinetic label. This proves the lower bound globally, independent of $L$. Finally a straight trip through the ordinary slabs and layers is not required for a global upper bound. We can impose on the **whole base field** (G) with a bound depending on $L$ on a positive-probability subset of the good event. A bounded-coefficient event increases to full probability as the coefficient goes to infinity. On the transformed field, use the trial at the terminal spatial coordinate in original coordinates at every cut of the seven pieces. Formula (G) and the bounded translation velocities for the fixed $d$ give $u(x)\le C_L(1+|x|)^a$. The recentering at the bounded common cut and the fixed magnification $b$ give (20) and $N\le C_R$ on choosing $L$ sufficiently large as a function of $R$. The product of the positive good-event probability and $2d$ is a uniform lower bound on matching. $\square$

### 4.4. Persistence and retries

After matching, work in the new physical coordinates with remaining duration one. Use the same future slabs until the first failed check described below. Put $R_j=R b^{j/2}/16$ after $j$ additional normalized steps. Check that the cuts have remained identical and that the anchored profiles agree on $[-R_j,R_j]$ in the current units. The initial check holds. We claim, uniformly over successfully matched pairs, that
\[
 \mathbb P(\text{ever fail})\le1/2,\qquad
 \mathbb P(\text{first fail at }j)\le C_R e^{-c j}
 \quad (j\ge1) . \tag{25}
\]

For the first assertion use (G) with a fixed large coefficient on the **whole** common remaining unit field, an event of probability at least $1/2$. This field may be sampled in advance, with only successive slabs revealed. Before failure the two evolutions are evaluations in this same field by composition, since coordinate shifts and scales are common. The following comparisons hold simultaneously at every elapsed time $s\in(0,1]$.

* All optimizers at $|x|\le R/4$ start inside $[-R,R]$. Compare the trial from zero with $|z|\ge R$. The kinetic excess is at least $|z|^2/(4s)$, dominating (20) and the two errors in (G).
* The cut stays in a fixed bounded interval independent of $R$. At $x=B>0$ compare any $z\le0$ to the trial from $\eta B>0$ using (20). The kinetic advantage of the trial is at least $(2\eta-\eta^2)B^2/(2s)+z^2/(2s)$. First choose $\eta>0$ small so it beats $C_*(1+\eta B)^2$ for large $B$, then $B$ large to absorb the logarithms and the sublinear lower-bound loss for $z$. The opposite sign is forced at $-B$ by the same argument. Choose $R$ large compared with $B$.

Within the indicated terminal interval the two fields therefore give identical values and leftmost origins. The cut is the same there and is bracketed there. The radii $b^{-j}R_j$ about this cut fit inside that interval, proving the first assertion. This argument uses the constants in (20) independent of $R$.

For the second assertion, on survival through $j-1$ use the one-step displacement estimates of §4.1. If both norms and the next slab coefficient are at most $c_2 R_{j-1}^{c_3}$ for sufficiently small $c_3>0$ and suitable $c_2>0$, all origins in $[-R_{j-1}/2,R_{j-1}/2]$ of terminal sites there are localized within the old agreement interval. More explicitly the displacement for such sites is bounded by
$C(A^{1/(2-a)}+\sqrt A R_{j-1}^{a/2})=o(R_{j-1})$
as $R_{j-1}\to\infty$ with these bounds, and the cut lies within $R_{j-1}/8$. Since $R_j/b=R_{j-1}/\sqrt b$, taking $b$ sufficiently large ensures success. The marginal moment estimates from (16), starting with $N\le C_R$, and Markov's inequality give the second assertion in (25). For this estimate one can continue common normalized noise even past the first failure to bound the unconditioned moments. The same one-step argument gives probability at most $C_{R,F}e^{-cj}$ for survival through $j$ followed by disagreement on the support of $Q$ after a final slab of unit normalized duration, when tested in original units with remaining spatial scale in $[1,b]$. For the finitely many small $j$ the constant may be enlarged.

Here are the renewal details. Use $V=1+N(h)+N(\widetilde h)$ for a pair. By (16), for any coupling with correct conditional marginals, $\mathbb E[V_{\rm next}\mid h,\widetilde h]\le V/4+C_b$. Thus outside $\{V\le K_0\}$ for fixed sufficiently large $K_0$ it is at most $V/2$. The entrance time $\tau$ satisfies $\mathbb E 2^\tau\le V$ by stopping $2^j V_j$ up to entrance and using Fatou. Use any ordinary coupling until entrance. There try Lemma 4.1, followed on a match by the checks above. A trial has probability at least $p_R/2$ of matching forever. On failure return to the bounded set and try again. All trials can be implemented with fresh randomness conditional on the present state.

Let $T$ be the number of steps to the next trial on finite failure. Uniformly over starting pairs in the bounded set,
\[
 \mathbb E[e^{c_4 T}{\bf1}_{\rm failure}]< C_R
\]
for some $c_4>0$. Indeed a failed matching step has bounded unconditional moment of the resulting $V$ by (16). For first failure after $j$ checks, Cauchy–Schwarz bounds the expected $V$ there times the failure indicator by $C_R e^{-cj/2}$ by (25) and the second moment bound. Apply the entrance estimate from that state and sum for $c_4$ small. Reducing the exponent to $c_5>0$, the same expectation is at most $1-p_R/4$ by uniform exponential integrability and the success probability. Iterating conditional expectations over finite failures shows that the time of the first match lasting forever has an exponential tail bounded by $C_R V_{\rm initial}e^{-c_5 j}$, with a possible reduction of $c_5$. Equivalently, sum the geometric bound for the exponential moments of the successive trial start times on the events that they occur. This does not require the last successful trial time to be a stopping time.

For original horizon $t$ let $n=\lfloor\log_b W\rfloor$. Run $n$ full steps followed by a last slab of duration one in the remaining units. Couple the given input with zero at the same initial cut. Except with probability $C_R(1+N_0)e^{-c n}$ there has been a match by $n/2$ surviving to $n$. On any such history use common noise on the last slab. The chance of terminal disagreement on the support of $Q$ is bounded by summing the final-step estimate following (25) over possible match times up to $n/2$. One can use the infinite chain only to estimate survival through $n$ and use a fresh final slab, so no independence from an infinite-success event is being assumed. The resulting bound is $C_{R,F}(1+N_0)^C e^{-c' n}$. Equality of anchored profiles on the required window means equality of $Q$ in the original units. Now use its boundedness and (10). This proves (11), completing Lemma 3.3 and Theorem 3.1. $\square$

### 4.5. Limits of this argument

The proof replaces an unsigned estimate on a shock by a signed average after centering at the cut. The flat identity (10) is exact for every horizon. Convergence to that mean takes place under the shared evolution in the last part of the slab. The two planar facts used in (12) and (13) are separate. One bounds variation of the middle difference, the other converts the transport of a half-line into a single cut. In two transverse dimensions the boundary of the transported set need not even be connected. Matching the values of two branches near a point does not control how boundary length samples those points. In addition, the factor $W^{2\alpha-1}$ in the last estimate of §3.3 is specific to dimension one. Replacing it by a bound for one boundary patch would require controlling the sum over patches. Thus (8) supplies neither a 3D exponent nor a TV bound for all frequencies.

## 5. Palm selection in the continuum

Here $d=2$. Take independent stationary zero-slope increments $H,G$ in the two time directions, and write $S=(H+G)/\sqrt2$. All arguments in this section concern $S$ before any attempted decomposition of other observables. Exchangeability makes $(H-G)/\sqrt2$ symmetric given $S$ but does not imply independence of its even statistics from $S$.

**Proposition 5.1 (exact survival by rooting).** In the stationary increment field, the event that the prescribed point zero minimizes $S$ on its radius $R$ ball has probability zero for every $R>0$. There is a translation-covariant locally finite process $\Pi_R$ of selected minima, of intensity $c R^{-2}$ with $0<c<\infty$, nested as $R$ increases. Under its Palm law $\pi_R$,
\[
 \pi_R(0\in\Pi_{\lambda R})=\lambda^{-2},\qquad
 \pi_R(\,\cdot\mid 0\in\Pi_{\lambda R})=\pi_{\lambda R},
 \qquad \lambda\ge1. \tag{26}
\]
The marks may include the whole jointly stationary environment with heights reanchored at the selected point.

*Proof.* The conditional density proposition in *Rays*, section on prediction, gives a nonatomic increment between any two distinct fixed sites. Independence gives the same for $S$. Take arbitrarily many deterministic sites of diameter less than $R$. At most one can minimize on its own ball, almost surely, and each has the same probability. This proves zero probability.

Select $x$ when it is the lexicographically first point minimizing on $\overline B(x,R)$. This convention is translation and positive-dilation covariant. The property is measurable, for instance by testing minima on closed subsets defined by a coordinate being at least $1/n$ smaller with all previous coordinates equal. The selected set has spacing strictly greater than $R$, since any closer pair is compared in both balls. Counts and marks are measurable by projection and enumeration on bounded sets (or by the countable sections theorem for Borel relations). Nesting is immediate. The mean counting measure is translation invariant and locally bounded, hence a constant times area. Scaling gives $c R^{-2}$.

For positivity it suffices to have a minimum on the radius-three ball strictly inside the radius-one ball with positive probability, at $R=1$. Here is an explicit verification. Use the cheap layer in Lemma 2.2 ending at the observation time for $H$ with $z=0$, **without** the final unit slab, and bound the independent $G$ on the radius-three ball by a fixed constant with positive probability. Work before subtracting the final additive constant in $H$. At zero the trial value for $H$ is $\le-c_0 A$. For $1\le |x|\le3$ a minimizing trip with a visit to the small ball and value $\le0$ has, by the very same kinetic sum estimate with terminal position bounded, $J\le C A(\log n)^C$. A visit would require distance at least $1/2$ in time at most $\tau$, impossible since $\tau A(\log n)^C\to0$. Trips with no visit have value bounded below by a uniform constant by the exterior estimate. Thus all the values in the annulus are uniformly bounded below. For large $n$ the selected minimum on the radius-three ball lies inside radius one, and is selected on its own unit ball as well. This gives $c>0$.

For a bounded measurable mark test $f$, define $\pi_R f$ by summing $f$ of the translated marks over selected points in a unit area window, taking expectation, and dividing by $cR^{-2}$. Nesting turns insertion of the survival indicator into exactly the sum for $\lambda R$. This proves (26). $\square$

A rotation-covariant tie rule is possible by applying the lexicographic convention in one independent uniformly rotated frame common to all radii. The conclusions persist. Equation (26) repairs the continuum normalization in Track 99, equation (2.1), without putting a nonperiodic field on a torus. It gives the exact Bayes multiplier $\lambda^2$ for a marked survivor. It does **not** identify the infinite-radius limit of these rooted laws with a law seen from a through geodesic. The result on exponential weighting in *Palm* and the discrete local view in *Passengers* concern different changes of law. An identification or a direct argument in the desired rooted law is required.

## 6. A conditional Palm rank theorem

The target here is the centered even $S$ sector. We give a test in terms of **permutations of three independent samples**. It uses no unknown tangent, leading eigenvector, or prior guess for a boundary observable. It also has a version testing the entire even sector jointly.

Let $X,Y$ denote inner and exterior observations under the target rooted law, including whatever space-time data are necessary. Their joint law defines the Markov contraction $P f(x)=\mathbb E[f(Y)\mid X=x]$ from $L^2(\pi_Y)$ to $L^2(\pi_X)$, with adjoint given by reverse conditioning. One can take invariant observations for the even sector. A further restriction to $S$ requires that the desired sector actually factor through these observations, with bounded maps. The construction below works on standard Borel state spaces. Write $P^0$ for the restriction to mean-zero functions.

For $m\ge2$ and a tuple $\mathbf x=(x_1,\ldots,x_m)$, make independent draws $y_i$ from $P(x_i,\cdot)$. Randomly permute the output tuple, uniformly over even permutations in experiment $+$ and odd permutations in experiment $-$. Denote the two laws by $K^\pm_{\mathbf x}$. Put
\[
 a_m(P)=\mathop{\mathrm{ess\,sup}}_{\mathbf x\sim\pi_X^{\otimes m}}
       \sup_E|K^+_{\mathbf x}(E)-K^-_{\mathbf x}(E)|,\qquad
 \eta_m(P)=\sqrt{a_m(P)a_m(P^*)}. \tag{27}
\]
For $m=3$ there are just three assignments in each experiment. An upper bound on the chance that the two experiments disagree under any coupling is an upper bound on the TV distance. In particular with atomic states the chance that all three independent outputs are distinct bounds it, by pairing permutations with a transposition of equal outputs. For continuous data one can instead use a measure-preserving exchange of the continuations of any two histories that meet inside the annulus. More precisely, if on a measurable event in the product experiment an involution preserves its probability law and changes the parity while preserving the ordered reported tuple, that event contributes equally to both experiments. Under a fair initial parity, the uncoupled mass is at most the probability of the complement. This follows by cancellation of the signed parity indicator against each reported event.

**Theorem 6.1 (one-annulus sufficient condition).** Suppose along radius ratio $\lambda$ the rooted conditional expectation in question factors, up to left and right contractions, through a product of $n=\lfloor\log_b\lambda\rfloor$ possibly different Markov transitions between successive boundary states, $b>1$. Each transition uses the actual successive marginal laws, and all maps preserve constants and centering. Suppose
\[
 \eta_3(P_j)\le\eta<b^{-2\beta} \quad\text{for each step}. \tag{28}
\]
Then the second approximation number of the centered operator is $O(\lambda^{-\beta-\delta})$ for some $\delta>0$. Thus the centered $S$ sector has at most one mode at the critical order. It has exactly one if some bounded unit-norm pairing is $\gtrsim\lambda^{-\beta}$ at that order. If the rescaled pairings have limits on a fixed test space, the limiting bilinear form has rank at most one. For the entire even sector, $\eta_4(P_j)<b^{-3\beta}$ uniformly gives the analogous at-most-two bound without assuming a prior splitting into $S$ and $D_{\mathrm{bg}}$.

There is also a version without a boundary Markov property. It suffices that the two full conditional experiments at ratio $\lambda$ satisfy
$\eta_3(P)\le C\lambda^{-2\beta-\epsilon}$, or $\eta_4(P)\le C\lambda^{-3\beta-\epsilon}$ for the whole sector. One may use the bounds for any fixed grouping of successive annuli, with $b$ the corresponding spatial factor.

*Proof.* On the $m$-fold product $L^2$ spaces, antisymmetrize the independent kernel $P^{\otimes m}$ in its outputs. The resulting signed kernel is $(K^+-K^-)/2$. Its row total variation mass is at most $a_m(P)$, using the factor $1/2$ and equality of the two masses before subtraction. Independent kernels commute with permutation of the coordinates, so the adjoint is the same construction for $P^*$. Hence the reverse variation bound is $a_m(P^*)$. To see the norm estimate even for singular kernels, take the signed joint measure by integrating the rows against the input product law. Its total variation has marginals bounded by $a_m(P)\pi_X^{\otimes m}$ and $a_m(P^*)\pi_Y^{\otimes m}$. This follows by the two disintegrations, or first testing finite partitions. Cauchy–Schwarz against this variation gives the $L^2$ operator bound $\eta_m(P)$.

On antisymmetric tensors the resulting operator is the exterior power $\bigwedge^m P$. Exterior powers compose. The subspace consisting of one constant wedged with $m-1$ mean-zero vectors is carried by $\bigwedge^{m-1} P^0$ under the isometric identification. Thus for the centered full product $T$,
\[
 \|\bigwedge^{m-1} T\|\le \prod_{j=1}^n\eta_m(P_j).
\]
For a Hilbert space operator, if its $k$th approximation number exceeds $u$, the spectral subspace of $|T|$ above $u$ has dimension at least $k$, since otherwise truncation gives rank $<k$ and error at most $u$. On $k$ orthonormal vectors in that subspace the image volume is at least $u^k$ by the Gram matrix inequality. Therefore the $k$th approximation number is at most $\|\bigwedge^k T\|^{1/k}$, without a compactness assumption. Use $k=m-1$ to conclude. For limiting pairings, each $k$ by $k$ determinant of the rescaled pairings tends to zero by the same exterior bound for fixed bounded-norm tests. A nonzero limit in the three-copy case then has rank one. The argument for a single full kernel is identical. $\square$

For the benchmark with $b=2$, the three-copy test asks for $\eta_3<2^{-22/9}$, about $0.184$. For example, in each direction it suffices that among almost every triple there is a pair of rows whose two-coordinate product and its swap have common mass at least $1-\eta$. Pair each even assignment with the odd assignment obtained by exchanging those two coordinates. This gives $a_3\le\eta$ in that direction. Individual rows having common mass at least $\sqrt{1-\eta}$ suffice for the product bound, by taking the square of the common submeasure. This test can tolerate two very different families of rows. A two-copy Doeblin bound controlling *every* pair would unnecessarily penalize the surviving mode.

**Scope of the reduction.** The factorization in Theorem 6.1 means conditional sufficiency of the successive states under the rooted measure. For example, for a killed Markov construction with survival-to-go functions $h_j$ and substochastic transition $L_j$ one must use $P_j(x,dy)=L_j(x,dy)h_{j+1}(y)/h_j(x)$ wherever $h_j=L_j h_{j+1}>0$. This formula follows by Bayes and telescopes in the product. Independent metric slabs alone do not prove sufficiency of radially sampled heights. In a non-Markov description one may use (27) directly on the inner and outer observations. The tests apply to the Palm law after selection, with both row and reverse estimates, and concern conditional probabilities of label exchange. No assertion here bounds these probabilities for the FPP landscape. A singular value gap by itself also need not produce a scale-independent choice of leading vector in the absence of convergence.

### 6.1. A sharp obstruction with a visible survival gate

The following example makes the distinction between unpinned and Palm information quantitative. It also checks the exponent in (28) at equality.

**Proposition 6.2.** There are scale chains with identical i.i.d. unpinned observations, strictly positive smooth observation densities on their state spaces, exact survival $2^{-2n}$, and respectively one or two surviving centered directions of order $2^{-n\beta}$. In the second example $\eta_3=2^{-2\beta}$ on one conditioned step. Thus the strict inequality in the sufficient test cannot in general be replaced by a weak one.

*Proof.* Let $J$ be the uniform row on three states, repeated three times, and $B$ the matrix averaging inside the partition $\{1\},\{2,3\}$. Put $a=1/4$, $\rho=2^{-\beta}$ and $0\le\tau\le\rho$. Define
\[
 K=(1-\rho)J+(\rho-\tau)B+\tau I .
\]
This is positive and symmetric stochastic. It has eigenvalues $1,\rho,\tau$ on the constant vector, the span of $(2,-1,-1)$, and the span of $(0,1,-1)$, respectively. All labels can be taken to be rotational scalars.

Draw i.i.d. uniform labels $X_0,X_1,\ldots$ and independent uniform $U_j$ on $[0,1]$. Declare the $j$th shell open if
\[
 U_j\le 3a K(X_{j-1},X_j).
\]
The right side is at most $3/4$. The gate is a deterministic function of the observations in this shell and its two boundaries. The subtransition on an open shell is exactly $aK$. With $E_n$ denoting survival through $n$ shells,
\[
 \mathbb P(E_n\mid X_0)=a^n,\qquad
 \mathbb E[{\bf1}_{E_n} f(X_n)\mid X_0]=a^n K^n f(X_0).
\]
Both endpoint marginals stay uniform under survival. Without selection the endpoint kernel is $J$ for every $n\ge1$, identical for every $\tau$. The gate-weighted centered contributions at $\tau=\rho$ equal $2^{-n(2+\beta)}$ times the two projections summed together. After selection the two singular values are $\rho^n,\tau^n$. Take $\tau=\rho/2$ and $\tau=\rho$ for the two alternatives. Smooth observations can be obtained by replacing each label by its own copy of the unit circle with an independent uniform coordinate at every draw. On this disjoint union of three circles all transition densities with respect to uniform volume are smooth and strictly positive, and the extra coordinates carry no correlation.

For three different input labels the alternating row kernel is supported on triples of distinct output labels. At each of the six such tuples the signed mass is $\pm\det K/6$, by expansion of the determinant. Repeated input labels give zero. In either direction $a_3=|\det K|=\rho\tau$. The same calculation holds after integrating the independent circle coordinates. This proves sharpness. $\square$

This is an obstruction to inference from unconditioned end-to-end predictions and persistence, even with no unpinned error at all. It is not a competing directed metric. What distinguishes the two examples is how a survival test couples adjacent boundary states. Estimate (28) asks exactly for quantitative exchange of histories under that test. For a calibrated nonzero $S$ pairing it rules out a second boundary mode without ruling out the first. Proving the exchange estimate, or obtaining another estimate that controls the same conditioned dependence, remains a separate geometric problem.

## 7. A replacement for the mixture in two transverse dimensions

The obstruction in §2 raises a separate question. Can one reconstruct slope and slope–curvature responses from tilt-invariant mixing **with a different quadratic coefficient**? The following conditional result does so. The hypothesis on the quotient remains open. This section does not use the one-dimensional proof.

Work in $d=2$, $1/5<\kappa<1/4$. Put $\gamma=1-\alpha$, so $1/2<\gamma<1$ and $\beta=2\gamma<2$. Write $\mathcal P_t F=M_t F-\mu F$ and $W=w(t)$. For a ball, quotient by the restrictions of all affine functions, using a Borel projection, for instance subtraction of the affine interpolant at three fixed noncollinear points. Assume

\[
 \left\|\sup_E|P_t^{\rm ti}(E)-\mu^{\rm ti}(E)|\right\|_{L^p}
       \le C_p W^{-\beta-\zeta}\quad(W\ge1,\ p<\infty)
       \tag{TI}
\]
on the unit ball for some $\zeta>0$. Use also the stretched exponential compact profile bound of *Rays* and Theorem C of *Orchards* on translating one face of a cost array. The particular quantitative input is that on scaled unit time and aperture $M\le(\log L)^H$, total variation norms of the order $j\ge1$ derivatives under a common terminal spatial shift or additive vertical shift are at most $C_{H,j}L^{Cj}$, with the exponent independent of $j$, on bounded parameter sets. We only use these bounds at arbitrarily small polynomial losses.

For a height-shift-invariant observable let $\partial_i F$ denote the derivative under $h\mapsto h+v\cdot x$ at $v=0$ in direction $i$, and likewise for higher derivatives. Fix a stencil of distinct sites and take increments relative to one site. Denote by $\mu_i,\mu_{ij}$ the signed derivatives of the stationary stencil law under this tilt.

**Theorem 7.1 (conditional reconstruction).** Under these assumptions there are centered random coefficients $U_t$ (vector) and $Q_t$ (symmetric matrix), measurable in the starting profile, with exact tower compatibility and scaling degrees $-\gamma,-2\gamma$ in spatial units. For each fixed stencil and some $\delta>0$,
\[
 \left\|\,\left\|P_t-\mu-\sum_i U_{t,i}\mu_i
      -\tfrac12\sum_{ij} Q_{t,ij}\mu_{ij}\right\|_{\rm TV}\,\right\|_{L^p}
       \le C_p W^{-\beta-\delta}\qquad(W\ge2,\ 1\le p<\infty).
 \tag{29}
\]
Here laws are restricted to that stencil. The coefficients are common to all stencils. There is also a smooth-test version for local observables on a whole fixed ball with three polynomially bounded tilt derivatives, with the $L^p$ bound for each test. The result gives at most one nonconstant isotropic quadratic response. It gives no TV estimate on the whole continuous profile modulo constants. It cannot replace $Q_t$ by the centered realized-velocity second moment.

We give details, since bounding the quotient separately at each fixed frequency would not justify (29).

### 7.1. Three estimates used in reconstruction

In this section a bound for all finite $p$ allows the constant to depend on $p$. Radius constants in local tests are fixed. Use the following facts.

**(i) Scaled quotient estimates.** For any affine-invariant test $A$ supported in a ball of radius $C r$, $1\le r\le W$, with $\|A\|_{L^p(\mu)}\le C_p a_r$ for every finite $p$,
\[
 \|\mathcal P_t A\|_p\le C_p a_r (r/W)^{\beta+\zeta'}
 \tag{30}
\]
for any fixed $0<\zeta'<\zeta$. Scaling gives (TI) with $W/(Cr)$ when $Cr\le W$. Apply Hölder to integration of $A$ against the difference, using variation dominated by the sum of the two laws and the TV mass to the power $1-1/m$ for arbitrarily large $m$. Hölder in the incoming profile and stationarity bound the other factor by $C_p a_r$. The remaining bounded range of $W/r$ follows by contraction.

**(ii) Smoothing in the observation position.** Fix $0<\epsilon<1$ and $N<\infty$. Let $A$ be any local height-shift-invariant test on a ball of radius $C W$ with $|A|\le C W^C(1+\sup_{|x|\le CW}|\tau_0 h(x)|)^C$, with fixed polynomial bounds. For $1\le r\le W$ put $l=r^{1-\epsilon}$. There is a compactly supported smooth signed kernel $\phi$, of integral one, depending on the required orders, such that
\[
 \left\|\mathcal P_t A-
 \mathcal P_t\int\phi_l(x) A(\tau_x h)\,dx\right\|_p
 \le C_{p,N} W^{-N},\qquad \phi_l(x)=l^{-2}\phi(x/l).
 \tag{31}
\]
To prove this, scale the slab to unit time. For all terminal sites in a fixed bounded scaled set, the incoming origins are within $(\log W)^H$ with failure $O(W^{-P})$ for arbitrary $P$ by quadratic localization and (G). Indeed the scaled incoming norm has a stretched exponential tail by dyadic summation of the compact tails, using $a>\alpha$. This is an annealed bound, sufficient in conditional $L^p$ by Jensen. The same applies uniformly for all shifts in a bounded scaled neighborhood. Restrict the initial infima to this aperture about zero, keeping it fixed as the observation moves. Clip the test at $\pm W^{C'}$ for a fixed sufficiently large $C'$ using the polynomial bound and stationary tails. The resulting errors in conditional $L^p$ are $O(W^{-N})$ by Hölder, with the failure exponent taken sufficiently large. The clipped restricted test at shift $x$ is one bounded functional of the initial profile and the terminal face translated by $x/W$. With $L=W^\nu$ for arbitrarily small fixed $\nu>0$, increasing the logarithmic aperture exponent in *Orchards* as necessary, its expected value over the slab has $j$th derivatives in physical position bounded by $C_j W^{C'-j+C\nu j}$. Choose $\nu$ with $C\nu<\epsilon/2$, then $j$ large and a kernel with all moments of positive orders below $j$ zero. Such a kernel is a finite linear combination of different dilates of one smooth bump, by the Vandermonde equations. Taylor's inequality proves (31), since $l/W\le W^{-\epsilon}$. The stationary mean is unchanged.

**(iii) Spatial concentration from temporal prediction.** Suppose a fixed local height-shift-invariant $G$ of polynomial growth is centered and $\|M_t G\|_p\le C_p W^{-s}$ for all $p$ and $W\ge1$, where $s>0$. On a square of side $l\ge1$ any deterministic weight $\psi$ of absolute value $\le l^{-2}$ satisfies
\[
 \left\|\int \psi(x)G(\tau_x H)\,dx\right\|_p
 \le C_{p,\epsilon'} l^{-\min(s,1)+\epsilon'}
 \tag{32}
\]
for every $\epsilon'>0$. The integral is over that square.

Here is a proof using confined actions. Telescope the conditional predictions of $G(\tau_x H_0)$ from lag zero to spatial scales $1,2,4,\ldots,2^j\le l$, taking the largest such scale last. The final prediction costs $O(l^{-s})$. In a difference of two successive predictions, denote the smaller lag by $u$, the larger by $v$, and $R=w(v)$. The first step has $u=0$, $R=1$. The difference has $L^p$ norm $O(R^{-s})$ and conditional mean zero given $\mathcal F_{-v}$. Replace the terminal observable in both conditional expectations by one obtained from $H_{-v}$ by restricting paths throughout the duration $v$ to a ball of radius $R(\log(2+l))^H$ about $x$. To avoid any integrability issue define this variable to be zero if the restricted output is not finite and continuous on the test window, and clip its value to $[-l^{C'},l^{C'}]$ for $l\ge2$. Equivalently one may use the restricted profile on a countable dense set with its continuous extension when one exists. Quadratic localization on the full trip and the one-cut bound of §2.2 bound all positions, uniformly over the window, by $R$ times a variable with stretched exponential tail in scaled units. Hence the replacement costs $O(l^{-P})$ in each fixed $L^p$ for any prescribed $P$, by choosing the aperture sufficiently large. Values at bounded $l$ require only the trivial bound.

The replaced difference is still conditionally centered. Given $\mathcal F_{-v}$, it is a function only of the intervening restricted slab data up to $-u$ in that ball. Indeed the remaining independent restricted data can be integrated first. Tile by squares of side comparable to $R(\log(2+l))^H$, coloring by a fixed number of residue classes so the enlarged regions of each color are positively separated. Within one color the integrals of the replaced differences are conditionally independent and centered. For even $p\ge2$ the $L^p$ norm of their sum is at most $C_p$ times the square root of the sum of their squared $L^p$ norms. For instance expand the moment, discard terms with singleton indices by conditional independence, and bound the others by Hölder and the $\ell^2$ norm. Each tile contributes at most its area fraction times $C_p R^{-s}$, using the intersection area. The square sum gives a factor at most $C\min(1,R(\log(2+l))^H/l)$. Sum over dyadic $R$ and absorb the logarithms. This proves (32) for every finite $p$.

We also need (32) multiplied inside the integral by smoothly varying random weights. If on rescaling the square to unit size the weight, after removing $l^{-2}$, has derivatives through order four bounded in every $L^p$ of the supremum norm by $C_p a_r$, and is supported inside the square away from its edges, the right side acquires just the factor $C a_r$. Expand the rescaled weight in its periodic Fourier series. The coefficient norms are $\le C_p a_r(1+|k|)^{-4}$ by integration by parts. Apply (32) to each deterministic exponential and use Hölder and summation. No independence of weight and field is needed.

### 7.2. Removing the first two slope responses

Say a test has $k$ tilt derivatives if along every tilt orbit it is $C^k$, with the test and these derivatives Borel and bounded by a fixed polynomial of the supremum of anchored heights on its fixed ball. All estimates below are uniform for common support and polynomial bounds, and linear in a common multiplicative bound on the test and derivatives.

Let $V_r(h)$ in this subsection denote the gradient at zero of $h$ convolved with a smooth compactly supported unit-mass mollifier of radius $r$. This is a profile statistic, distinct from the velocity of §2. It gains exactly $v$ on tilting by $v$. The field $x\mapsto V_r(\tau_x h)$ has on $|x|\le C r$ derivatives of order $j$ bounded in every $L^p$ of the supremum norm by $C_{p,j}r^{-\gamma-j}$, by convolution, cancellation of constants and scaling. For a test $F$ set
\[
 F_r(h)=F(h-V_r(h)\cdot{\rm id}).
\]
It is affine invariant. The following three estimates hold for tests with respectively one, two and three tilt derivatives:
\[
\begin{array}{ll}
 \|\mathcal P_t F\|_p\le C_p W^{-\gamma}
       &\text{always with one derivative},\\
 \|\mathcal P_t F\|_p\le C_{p,\eta} W^{-2\gamma+\eta}
       &\text{if }\mu\partial_i F=0\text{ for all }i,\ \eta>0,\\
 \|\mathcal P_t F\|_p\le C_p W^{-2\gamma-\delta_0}
       &\text{if also }\mu\partial_{ij}F=0\text{ for all }i,j .
\end{array} \tag{33}
\]
Here $\delta_0>0$ depends on the strict gaps and can be taken independent of $p$.

Telescope $F$ as $F_1$, the dyadic differences $F_{2r}-F_r$ up to the largest dyadic $R\le W$, and $F-F_R$. The base term satisfies (30). For the first estimate the differences and last remainder have norm $O(r^{-\gamma})$ at their respective scales by the first derivative bound and Hölder. Use (30) on each difference and ordinary contraction on the last remainder. The dyadic sum is geometric since $\beta+\zeta'>\gamma$.

For the second estimate, first replace each difference and last remainder by its spatial average as in (31) with $l=r^{1-\epsilon}$. The errors sum to $O(W^{-N}\log(2+W))$. Every averaged difference is still affine invariant, supported on a ball of radius $C r$. Expand the two terms in each difference about zero tilt. The first-order terms are products of $V_r$ or $V_{2r}$ with a centered $\partial_i F$, evaluated at the translated profile. By the first estimate already proved, (32) applies to $\partial_i F$ with $s=\gamma$. The random weight version applies to $\phi_l V_r$ and $\phi_l V_{2r}$ on a square of side a fixed multiple of $l$, with $a_r=r^{-\gamma}$. The second-order remainder costs $O(r^{-2\gamma})$ by Hölder. This bounds the averaged difference and averaged terminal remainder in every $L^p$ by
\[
 C_p(r^{-\gamma}l^{-\gamma+\epsilon'}+r^{-2\gamma}).
\]
Choose $\epsilon,\epsilon'>0$ sufficiently small for an exponent at least $2\gamma-\eta$ in $r$. Apply (30) to the **whole averaged difference**, without splitting the Taylor terms in the application of (30). The last remainder needs just contraction. Summing proves the second estimate.

For the last estimate expand to second order. Now $\partial_i F$ is centered and has zero mean first tilt derivatives. The second estimate applies to it with $s=2\gamma-\eta>1$ by choice of $\eta$. The centered $\partial_{ij}F$ satisfies the first estimate. Apply (32) with these exponents and the smooth weights given by one or two factors of $V$. Including the third-order remainder the resulting bound is
\[
 C_p\big(r^{-\gamma}l^{-1+\epsilon'}
          +r^{-2\gamma}l^{-\gamma+\epsilon'}+r^{-3\gamma}\big).
\]
Since $\gamma<1$, one can choose $\epsilon,\epsilon'$ so the exponent in $r$ exceeds $2\gamma$. Choose $2\gamma+\delta_0$ strictly below both this exponent and $\beta+\zeta'$. Equation (30) and geometric summation as before give the last estimate of (33). This argument explains the role of the two transverse dimensions in (32).

### 7.3. Canonical coefficients from small stencils

Let $D_i^r(h)=(h(r e_i)-h(0))/r$, and use $D^r$ for the column of these increments. Define
\[
 U_t=\lim_{r\downarrow0}\mathcal P_t D^r,\qquad
 Q_t=\lim_{r\downarrow0}\mathcal P_t[D^r(D^r)^\top].
 \tag{34}
\]
These limits are in every finite $L^p$. Indeed compare $r$ and $ar$ for $1/2\le a\le1$, $r\le W/2$. In units $r$ the difference of the linear tests has vanishing responses through order two. So does the difference of the quadratic tests, since the increments have zero stationary means and the Hessians agree. Their polynomial bounds are uniform in $a$. By scaling and the last bound of (33), the differences of predictions are bounded respectively by
\[
 C_p r^{-\gamma}(r/W)^{\beta+\delta_0},\qquad
 C_p r^{-2\gamma}(r/W)^{\beta+\delta_0}.
\]
Sum on dyadic scales and use the uniform intermediate-ratio comparison. This proves (34) and errors $O(W^{-\beta-\delta_0})$ at $r=1$ for $W\ge2$. It also proves exact homogeneity under scaling of the incoming landscape. Compatibility $M_s U_t=U_{s+t}$ and $M_s Q_t=Q_{s+t}$ follows by $L^p$ contraction and the semigroup identity for every fixed $r$. This is the tower identity with the initial time moved back by $s$. In particular $\|U_t\|_p\le C_p W^{-\gamma}$ and $\|Q_t\|_p\le C_p W^{-2\gamma}$ by scaling from time one.

Subtract from $F$ the polynomial
\[
 \sum_i(\mu\partial_i F)D_i^1
 +\tfrac12\sum_{ij}(\mu\partial_{ij}F) D_i^1 D_j^1.
\]
The remaining test has zero responses through order two, using $\mu D_i^1=0$. Thus (33) and (34) yield the smooth-test version of (29), with error $C_p W^{-\beta-\delta_0}$. It follows also that any choice of fixed directions or smoothed unit-scale gradients with the same linear tilt transformation and zero stationary mean gives the same limits in (34). Under rotations the limits therefore transform as a vector and a symmetric tensor. In the invariant scalar pairing the linear response vanishes and the Hessian is proportional to the identity, leaving the trace. By Lemma 2.3 and its trace version this coefficient differs from the proposed realized-chord coefficient, even after isotropic averaging.

### 7.4. Total variation on an arbitrary fixed finite stencil

For completeness the following argument addresses the passage from individual estimates to a supremum over tests. Work in $\mathbb R^m$ of increments from a reference site on the stencil. The empty increment case is immediate. Write $\lambda_t$ for the true conditional increment law given the stationary past, and fix $0<\epsilon<1$. Use a smooth compactly supported signed mollifier $\chi$ of mass one with vanishing moments of orders $1,\ldots,j-1$, with $j$ to be chosen. Put $h=W^{-\epsilon}$ in this subsection and $\chi_h(y)=h^{-m}\chi(y/h)$.

We claim that given $N$ we can take $j$ sufficiently large so that
\[
 \left\|\,\|\lambda_t-\chi_h*\lambda_t\|_{\rm TV}\,\right\|_{p}
 \le C_{p,N}W^{-N},\qquad
 \|\partial^a_y(\mu-\chi_h*\mu)\|_{\rm TV}\le C_N W^{-N}
 \quad (|a|\le2). \tag{35}
\]
The latter derivatives are in the distributional sense and are finite signed measures. Here and below the same proof works with variation mass or half variation mass.

To prove this isolate the final slab of duration $v=W^{-\nu}$ for sufficiently small $\nu>0$. At each stencil site restrict the starting locations to distance $M w(v)$ with $M=(\log W)^H$, and use independent unrestricted copies of that slab, one per site, with a common true incoming profile at time $-v$. For large $W$ the radius $2M w(v)$ balls at the sites are disjoint. The conditional law so constructed, integrated over the intervening profile given $\mathcal F_{-t}$, differs from $\lambda_t$ by $O(W^{-P})$ in $L^p$ of TV for any prescribed $P$. Indeed use as intermediate variables the minima restricted to paths confined in the disjoint larger balls and with the stated restriction on starts, assigning a default value on failure of finiteness. Their joint conditional law given the incoming profile is identical in the two constructions by independence of confined actions. The probability of any change upon restriction on either side is $O(W^{-P'})$ for arbitrary $P'$ by the scaled localization and motion bounds, since the incoming profile is stationary and independent of the last slab in each construction. To obtain the conditional bound use the tower property and Jensen on the conditional failure probabilities with $P'$ large relative to $pP$.

Call the approximate law $\lambda'_t$. Translation in an increment coordinate is implemented by vertical translation of the corresponding nonreference array, divided by $q(v)$ in scaled units. The variation norm of a derivative of total order $j$ of this translation family is at most
\[
 C_j W^{(\nu\kappa+C\nu')j}
\]
by *Orchards* with $L=W^{\nu'}$, for any fixed small $\nu'>0$, using the product of independent laws and contraction under the fixed minimization and difference map. The bound is uniform in the incoming profile and so passes through its conditional integration. This statement concerns translations of the **law**, where derivatives at other base points are translates of those at zero. Choose $\nu,\nu'$ so $\nu\kappa+C\nu'<\epsilon/2$. Taylor's inequality in variation norm gives error $C_j W^{-j\epsilon/2}$ for smoothing the approximate law. The two approximation errors cost at most $(1+\|\chi\|_1)O(W^{-P})$. This proves the first assertion for $j$ sufficiently large.

Averaging proves the order-zero assertion for $\mu$ with the same arbitrarily high accuracy. To justify stationary derivatives explicitly, repeat the construction along widths $h_n=2^{-n}h$ with $W_n=h_n^{-1/\epsilon}$. If $\mu_n=\chi_{h_n}*\mu$, write
\[
 \mu_n-\mu_{n+1}
 =\chi_{h_n}*(\mu-\mu_{n+1})-\chi_{h_{n+1}}*(\mu-\mu_n).
\]
After $|a|\le2$ derivatives the error is bounded by $C h_n^{-|a|}W_n^{-P}$ by the first assertion with target $P>N+2\epsilon$ and a correspondingly high fixed order $j$. Sum the geometric series and use distributional convergence. This gives (35) and in fact $L^1$ densities for these derivatives, as limits of smooth densities in variation. The tilt derivatives $\mu_i,\mu_{ij}$ are now the usual derivatives of translations in the specified stencil directions, with the sign determined by testing against $\partial_i F,\partial_{ij} F$. Translation differentiability in $L^1$ follows by integrating the translated first and second weak derivatives, or by the smooth approximation just constructed.

Finally, convolve the signed error in (29) with $\chi_h$. At every $y$ its density is the smooth-test error on $F_y(z)=\chi_h(y-z)$, with $L^p$ norm at most
$C_p W^{-\beta-\delta_0}h^{-m-3}$
by §7.3. Integrate over $|y|\le W^\epsilon$ by Minkowski. The cost is $C_p W^{-\beta-\delta_0+\epsilon(2m+3)}$. Outside that ball the true and stationary convolved laws have superpolynomially small tail mass in $L^p$ by the stationary moments and conditional Jensen. The stationary derivative terms there can be estimated by differentiating the kernel instead, costing at most $C h^{-2}$ times the stationary tail mass, and using the coefficient moments. Remove the convolution by (35). Choose $\epsilon(2m+3)<\delta_0/2$ and $N>\beta+\delta_0$. This proves (29). $\square$

The implication is conditional on (TI) with all finite moments and a strict power margin. The spatial concentration argument uses the norm of the **whole quotient prediction** at scale $r$, including tests whose internal separations shrink after rescaling. A bound for each fixed stencil separately would not justify (30) for the growing windows above. Conversely the aperture and derivative costs in §7.4 depend on the fixed stencil, so this is not a proof of cutoff-independent slope TV on an infinite-dimensional ball.

### 7.5. Identification of the scalar response

**Corollary 7.2.** Under the hypotheses of Theorem 7.1, $t\mapsto b_t$ from §2.4 is strongly differentiable in every finite $L^p(\mu)$ at every $t>0$, and
\[
                 -2\,\partial_t b_t=\mathrm{tr}\, Q_t. \tag{36}
\]

*Proof.* First we verify that the smooth-test conclusion applies to $b_1$ with a power margin, despite its unbounded localization radius. Let $M=(\log W)^H$ with $H$ large and $B_M(h)=\mathbb E\min_{|z|\le M}\{h(z)-h(0)+D_{0,1}(z,0)\}$. For $|v|\le2$ write $h_v=h+v\cdot{\rm id}$. By localization,
$\|B_M(h_v)-b_1(h_v)\|_{L^p(\mu)}=O(W^{-N})$ for any prescribed $N$ uniformly in those $v$, where $b_1(h_v)$ means evaluation at that profile. By shear,
\[
 B_M(h_v)=
 \mathbb E\min_{|z|\le M}\{h(z)-h(0)+D_{0,1}(z,-v)\}
            -|v|^2/2 .
\]
In this expression clip the minimum inside the expectation at $\pm W$ to get a function $J(h,v)$ including the last quadratic term. Uniformly on the same slopes the error is $O(W^{-N})$ in each finite $L^p(\mu)$ by compact tails and (G). For every order $j\ge3$, *Orchards* bounds the derivatives in $v$ on $|v|\le1$ by $C_j W^{1+C\nu j}$ with arbitrarily small fixed $\nu>0$.

Convolve $v\mapsto B_M(h_v)$ at zero with a smooth signed mass-one kernel of width $W^{-\epsilon}$ with sufficiently many vanishing moments. Call the resulting test $B(h)$. Its values at $h_v$ are the same convolution evaluated at $v$. Taylor's inequality for $J$ as in (35), taking $C\nu<\epsilon/2$, proves $\|B-b_1\|_p=O(W^{-N})$ for any desired fixed $N$ with high enough order. Also $\mu B$, $\mu\partial_i B$, $\mu\partial_{ij} B$ equal $0,0,-{\bf1}_{i=j}$ up to $O(W^{-N})$. Indeed the uniform approximation before convolution to $\mu b_1(h_v)=-|v|^2/2$ may be taken to accuracy $O(W^{-N-2\epsilon})$, and derivatives can be placed on the kernel. Here $\mu b_1(h_v)$ denotes averaging over $h$ with law $\mu$.

The tilt derivatives of $B$ up to order three are bounded by $C W^{3\epsilon}$ times a polynomial in $M$ and the supremum of the anchored profile on the radius $M$ ball, directly by differentiating the kernel. Apply §7.3 in units of space $M$, time $M^{1/\xi}$ and height $M^\alpha$, so the observation ball has radius one. The polynomial bound acquires at most another power of $M$. The two main terms have exactly their original normalizations, since each rescaled tilt derivative gains $M^{-\gamma}$ and each corresponding rescaled coefficient gains $M^\gamma$ per index. The smooth-test remainder is $O_{L^p}(W^{3\epsilon}M^C(W/M)^{-\beta-\delta_0})$. Choose $3\epsilon<\delta_0/2$ and $N$ large. By contraction and the coefficient bounds this proves
\[
 b_{t+1}-b_t=M_t b_1=-\tfrac12\mathrm{tr}\, Q_t+
                 O_{L^p}(w(t)^{-\beta-\delta_1})
\]
for some $\delta_1>0$. Scale time in units $u$ to obtain, locally uniformly for $t>0$,
\[
 b_{t+u}-b_t=-\tfrac u2\mathrm{tr}\, Q_t
                        + O_{L^p}(u^{1+\xi\delta_1}),\qquad u\downarrow0,
\]
using $\kappa+\xi\beta=1$. The maps $t\mapsto b_t$ are continuous in $L^p$ on compact positive intervals by (G), continuity of the costs, uniform localization and dominated convergence. Thus the right difference quotients converge locally uniformly to a continuous function of $t$ in $L^p$. Applying the same estimate starting at $t-u$ proves the left derivative too. $\square$

The scalar prediction in (36) is determined by the time cocycle of the metric. In particular a future proof of (TI) with the stated moment strength would identify the leading isotropic slope response without fitting a probability law for the realized slope.

## 8. What remains for the 3D program

| Question | Conclusion here | Input still needed |
|---|---|---|
| Centered and droplet mixtures of Track 129 | Theorem 2.1 gives a lower bound of order $w^{-11/9}$ at the benchmark. Both fail the strict target. | The mixing prescription itself must change. |
| Nonlinear infrared average | Theorem 3.1 gives a strict power in one transverse dimension using the stated disjoint-path comparison. | A two-dimensional replacement for the variation and single-cut arguments, or a different mechanism, is open. |
| Unpinned quadratic response | Theorem 7.1 and Corollary 7.2 give the conditional expansion, including a finite-stencil TV bound and the time derivative formula. | Prove (TI). A separate uniform estimate would be required to take a whole-profile TV limit. |
| Root selection | Proposition 5.1 gives exact survival for the nested minima process. | Identify the relevant through-geodesic law separately if using this process to model it. |
| Palm rank | Theorem 6.1 gives a sufficient bound on the conditioned exchange probabilities. Proposition 6.2 shows sharpness for general kernels. | Establish a suitable bound in the target rooted law and a nonzero critical pairing for exact rank. |

In particular the numerical margin $4/9$ for the infrared average and the exponent $11/9$ for conditional profile laws describe different tests. Even perfect cancellation for all tilt-invariant observables would leave (5) impossible. The estimates worth testing separately are the quotient prediction, the small-increment coefficients in (34), and the permutation probabilities after Palm selection.

