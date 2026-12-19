# Track 193 • Sharp one-dimensional prediction and tests for the 3D fluctuation exponents

**Round 17.** The strongest conclusion is in one transverse dimension. Under the continuum inputs specified below, including Brownian stationary increments, the whole-interval conditional variation modulo affine functions is of **exact order $W^{-3/2}$** in every finite $L^p$ for $p\ge1$. This gives the strict inequality past $\beta_{\rm 1D}=1$. The first surviving coefficient has rank one. On profiles modulo constants the full spectral list through dimension $3/2$ has multiplicities $1,1,1,2$ at dimensions $0,1/2,1,3/2$. For the signed test at the transported cut of Track 138, the pointwise bound has some power **strictly greater than one**. The derivation uses Brownian structure as an intermediate theorem. Section 14 specifies the nonintegrable routes to that input and the limitation concerning Track 183's stronger formulation.

**The 3D questions remain open.** There are new exact reductions and regularity results.

* **Global indices, §§4–6.** A moving plane is specified independently of the metric. Observe all bounded action data strictly off the plane. For two explicit choices of its modulus, exact recovery or failure of recovery of a unit cost tests $\kappa_->1/5$ and $\kappa_+<1/4$, including equality cases. A family of moving points measures the entire possible gap. Equations (26)–(31) give quantitative bounds. Equation (65) states the tests using deterministic cuts alone. These results allow non-self-similar limits.
* **Wall A, §§9–12.** At a self-similar law, the gap and position integrations in Track 162 Theorem 8 can both be removed. The resulting signed measure on the actual winning site must be small even in variation. Every surviving right mode has a derivative with a density in all finite moments relative to the single winner's law. The density evolves by (55), subject to the integral constraint (56). The new regularity step is the positive-measure comparison (53).
* **Transition regularity, §13.** At fixed positive duration the law on a whole bounded output window is Lipschitz in the sup distance between initial profiles of controlled growth.

For a short reading path through the one-dimensional proof, start with §1, check the signed reversal in §2, then use §3 for sharpness. Sections 7 and 8 give the moving-cut and full-spectrum refinements. The two-dimensional parts use the scalar construction in §7.1 and can be read independently of the Brownian argument. All references to numbered tracks are to the supplied reports. Theorems below are mathematical deductions from the inputs indicated, with no numerical simulation used as proof.

## 1. A local bridge estimate at the sharp power

This section takes an adjoint identity as input. I separate its proof from what it implies. All actions here are in the minimum convention. Profiles are taken modulo additive constants. Write
$$
 T_t h(y)=\inf_x\{h(x)+D_t(x,y)\},\qquad M_t F(h)=\mathbb E F(T_t h),
 \qquad S_W F(h)=F(W^{1/2}h(\cdot/W)).
$$
The superscript $\top$ interchanges the spatial arguments of the slab. Work first in one transverse dimension with the scaling exponents of Track 183 §1. The input $\mu$ is two-sided Brownian motion of variance rate $\sigma^2>0$. Assume the stationary two-time identity
$$
 (H,T_tH)\ \overset{\rm law}=\ (-T_t^\top(-B),B),
 \qquad H,B\sim\mu
 \tag{R}
$$
where each displayed input is independent of its own slab. Assume spatial stationarity of the slab, continuity and quadratic localization of the minima, as in Track 159 §1. For the spectral conclusions use the one-dimensional version of Track 159 Theorem 7.1, (29), (33) and Corollary 7.2 as in Track 163 §3.1. The role of the Brownian input is substantive. The cut relaxation estimate is proved separately in §7.

**Theorem 1.** Suppose (R) holds. Let $F$ be any centered bounded Borel test on $[-1,1]$ unchanged by addition of any affine function. For a spatial average $G$ of a bounded Lipschitz increment cylinder as in (2) and $0<r<1$, uniformly in $t>0$,
$$
 |\langle G,M_t S_{1/r}F\rangle_\mu|
 \le C_{G,p}\|F\|_\infty r^{3/2-1/p},\qquad 1<p<\infty .
 \tag{1}
$$
For a smooth cylinder $F$ with bounded first derivatives, the bound is $C_{G,F}r^{3/2}$. The bilinear pairing integrates the product. The smooth estimate also holds for a linear second difference.

*Proof.* By (R) the test at the small end reads $B$. Subtract the chord joining its values at $-r,r$. The resulting bridge, scaled in space by $1/r$ and in height by $1/\sqrt r$, has fixed Brownian bridge law and is independent of all exterior increments and of the chord slope. Use a representative based at $-r$. Replace just this bridge by an independent copy to obtain $B'$. Then $G(-T_t^\top(-B'))$ is independent of the old centered test. Changing the bridge changes each of the finitely many backward values by at most $\|B-B'\|_\infty$, with $L^p$ norm $C_p\sqrt r$. It cannot change a value unless a selected maximizing site for
$$
 \sup_u\{B(u)-D_t(x,u)\}
$$
or its resampled counterpart belongs to $[-r,r]$. Choose the leftmost maximizer. At $x$ it has the law of $x+Z_t$ by translation, for a common displacement distribution. Use the spatial average
$$
 G(h)=\int\psi(y)G_0(h(y+x_1),\ldots,h(y+x_k))\,dy,
 \qquad \psi\in C_c^\infty(\mathbb R),
 \tag{2}
$$
where $G_0$ is invariant under common shifts. Indeed $\int |\psi(y)|\mathbb P(y+x_j+Z_t\in[-r,r])\,dy\le 2r\|\psi\|_\infty$. Integrating Hölder's inequality against $|\psi|$ proves (1).

For the endpoint use the conditional Gaussian covariance formula on the bridge. Write $b$ for the scaled bridge, $\tilde b$ for an independent copy and $b_\rho=\rho b+\sqrt{1-\rho^2}\tilde b$. Denote its covariance by
$$
 C(v,w)=\sigma^2(1+\min(v,w))(1-\max(v,w))/2,\qquad v,w\in[-1,1],
$$
extended by zero for $w$ outside the interval. Write $F=f(b(v_1),\ldots,b(v_l))$ after chord subtraction. Given the exterior and slab, the covariance with the backward probe at shift $y$ equals
$$
 \sqrt r\int_0^1\mathbb E\left[
 \sum_{i,j} f_i(b_\rho)\,(G_0)_j(X_y)\, C(v_i,U_{yj}/r)
 \ \bigg|\ {\rm exterior,slab}\right]d\rho .
 \tag{3}
$$
Here subscripts denote partial derivatives, $X_y$ is the list of backward values, $U_{yj}$ their respective maximizers, and the argument of $f_i$ indicates evaluation at the listed sites. First use smooth $G_0$. To verify the formula, split the bridge into its Gaussian regression on the finite list of interior values and an independent residual. Drop repeated sites and deterministic endpoints. Differentiate the interpolated product expectation in $\rho$ and integrate by parts in the two finite Gaussian vectors. The second derivative terms cancel, leaving the covariance matrix contracted with the two gradients. The derivative of a supremum in a direction of the regression is evaluation of that direction at the maximizing site, times $\sqrt r$. At differentiability points all maximizers have the same evaluation in these directions by the two one-sided inequalities. Lipschitz continuity in these variables gives almost everywhere differentiability and justifies smoothing and passage to the limit. Multiplying the regression by the covariance matrix gives exactly $C$. Independence at $\rho=0$ and conditional centering give (3). Integrating the absolute bound in $y$ gives the extra $2r\|\psi\|_\infty$. Mollification handles Lipschitz $G_0$. $\square$

The spatial averaging in (2) is part of the hypothesis throughout. No density estimate at a prescribed site has been used.

**Corollary 2.** Under the stated spectral hypotheses and (R), for $W=t^{2/3}\ge 2$ and the quotient $\pi$ by affine functions on the entire unit interval $[-1,1]$,
$$
 \left\|\left\|\pi_*P_t(H,\cdot)-\pi_*\mu\right\|_{\rm TV}\right\|_{L^p(\mu)}
 \le C_p W^{-3/2},\qquad 1\le p<\infty .
 \tag{4}
$$
Here $P_t$ is the unscaled transition and total variation may use the supremum over tests bounded by one. In particular this beats $d=1$ by a half power.

*Proof.* Fix $b>1$, $s>3/2$, $m/2>s$ and $1/2<a<1/2+s/m$ in the cited space $\mathcal X_{s,m}$. Use
$$
 K_W=M_{1-W^{-3/2}} S_W,\qquad K_b^n=K_{b^n}.
$$
Let $P$ project onto the spectral values of $K_b$ of modulus at least $b^{-3/2}$. Its finite-dimensional range embeds injectively in $L^1(\mu)$ by (33) of Track 159. The probes (2) separate this range. Indeed approximate the identity in $y$ and use continuity of paths, then bounded smooth cylinders determine measures. Thus finitely many of the pairings norm the range. On the complement the powers are $O(b^{-n(3/2+\epsilon)})$ in operator norm for some $\epsilon>0$. Apply (3) with $r=b^{-n}$ to each smooth affine-invariant centered cylinder. It follows that $b^{3n/2}K_b^n PF$ stays bounded. Hence $PF$ lies in the sum of ordinary eigenspaces of modulus exactly $b^{-3/2}$. This is a closed linear condition on $PF$ and extends to all bounded Borel centered quotient tests by the compactness and bounded pointwise convergence argument of Track 159 Corollary 7.2. Explicitly, $K_b$ maps bounded sequences of unit-window tests to relatively compact families and bounded pointwise convergence fixes every limit by evaluation. Invert $K_b$ on the projected range and use a functional monotone class on the quotient.

On this sum of ordinary eigenspaces the normalized powers are uniformly bounded in operator norm. The centered unit ball of tests is bounded in $\mathcal X_{s,m}$. Now (29) of Track 159 bounds the supremum by a single envelope in every finite $L^p$. A countable determining algebra gives measurable total variation. Scaling turns the result at $b^n$ into the unscaled bound at lag $b^{3n/2}-1$. At intermediate lags apply the Markov property to the conditional signed measures, then Jensen and stationarity. $\square$

## 2. Deriving (R) without a transition formula

Here is a derivation in the symmetric continuum setting. It follows the barrier interpolation of Round 14 Tracks 141 §1.2 and 156 §1.4 (their account of the transition argument in Section 15 of the planar LPP draft). I give the details because (R) includes a joint coupling and does not follow just from equality of invariant measures. Central reflection removes the need to identify the cubic current. A short Fourier argument handles switching. Sublinear barriers allow arbitrary stretched-exponential tail powers.

**Theorem 3.** Assume independent stationary time slabs with min-plus composition, spatial translation symmetry and
$$
 D_t(x,y)\ \overset{\rm array}=\ D_t(-y,-x).
 \tag{5}
$$
Assume Brownian increments are stationary for $T_t$. Assume the action, motion, separated-tube independence and quadratic correction bounds of Track 159 §1 in one dimension at $\kappa=1/3,\xi=2/3$, with any positive kinetic coefficient. Then (R) holds.

Specifically, the correction to the kinetic term for $0<t\le T$ is bounded by $U t^{1/3}(1+|\log t|+\log(2+|x|+|y|))^C$ with stretched-exponential $U$ (constants may depend on $T$). For disjoint bounded spatial intervals with positive clearance the confined actions over the slab are independent. Unrestricted optimizers confined strictly inside a tube give the same cost there. I use only bounded tubes. All estimates below are uniform for deterministic placements within a polylogarithmic box. Write $O(h^\infty)$ for a bound $O_N(h^N)$ for every fixed $N$, and $\Lambda=\log(1/h)$.

### 2.1. Observing alternating intervals of two paths

Let $(X,Y)=(B,T_h B)$ and $j=Y-X$. Each marginal has Brownian increments. With failure $O(h^\infty)$ in a fixed power of $\Lambda$ box, $|j|\le h^{1/3}\Lambda^C$ and every evaluation of $Y$ uses only starts and paths within distance $d=h^{13/20}$ of its site. Indeed comparison with the same-site start, the Brownian increment bound on dyadic distances and the kinetic correction first confine the starts to $h^{2/3}\Lambda^C$. The kinetic excess at a cut then confines the paths to that same order, increasing $C$. Here and below a power of $\Lambda$ can absorb all constants by taking a larger fixed power. Brownian bounds follow from the reflection principle on a grid and a dyadic sum. These estimates also hold for the transpose by (5).

There is an actual localized process $Y^*$ agreeing with $Y$ throughout the box except on this one exceptional event. For example compute on grid cells of length $d$ using starts and paths in the cell enlarged by $2d$ on both ends, with a fixed convention at endpoints. One may use the increments as bounded-interval path data on the separate cells. Increments of $Y^*$ on an interval and values of $Y^*-X$ there use only the confined noise and Brownian increments within $4d$ of it. Consequently bounded observations of the true variables on a fixed number of interval groups separated by $10d$ factor up to $O(h^\infty)$ in variation. This applies to intervals of positive length inside the box. It makes no assertion of exact independence for unrestricted observations.

Set $g=h^{3/5}$. On an interval $[a,b]$ of length at least $g$, record the increments $Z$ of $Y$, and optionally at either end the connectors
$$
 L=Y(a)-X(a-g),\qquad R=X(b+g)-Y(b).
$$
Uniformly in the interval, their joint law differs by $O(h^\infty)$ in total variation from
$$
 {\cal L}(Z)\otimes {\cal L}(L)\otimes {\cal L}(R)
 \tag{6}
$$
with missing factors omitted. The same approximation with the original product applies to the localized block.

To prove this, fix $|\phi(Z)|\le 1$. For the left connector write
$$
 L=j(a-g)+Y(a)-Y(a-g).
$$
Use frequencies $|u|,|v|\le\Lambda/\sqrt g$. Partition the first $l=h^{19/30}$ of the left gap starting at $a-g$ into $k$ equal cells, $k$ fixed but arbitrarily large. For the right connector use the last $l$ next to $b+g$, with $-j(b+g)$ in place of $j(a-g)$. Expand the product of exponentials of the short Brownian increments $I$ in these cells as a product of $1+(e^{iuI}-1)$ on the left and similarly on the right. Keep the two endpoint $j$ factors and the remaining increments intact. Terms using all $k$ differences on either side cost at most
$$
 C_k(\Lambda\sqrt{l/g})^k
$$
by Brownian moments. All other terms have a missing cell on each used side. Across these cells the outer factors separate from the middle up to $O_k(h^\infty)$ by localization, since $l/k\gg d$. In the middle only $Y$ increments occur, so $\phi(Z)$ factors out exactly in expectation by the Brownian marginal. Repeating with $\phi=1$ gives
$$
 \mathbb E[\phi(Z)e^{iuL+ivR}]
 = \mathbb E\phi(Z)\,\mathbb E e^{iuL+ivR}+O(h^\infty).
$$
The connectors themselves separate by localization using $L=X(a)-X(a-g)+j(a)$ and $R=X(b+g)-X(b)-j(b)$. This proves the claimed low-frequency bound in variation on the $Z$ coordinate, since $k$ can be chosen for each power.

For Fourier inversion use the localized block. In the last representations, the outer half of each $X$ gap supplies an independent Gaussian of variance $\sigma^2g/2$, independent also of $Z^*$. Hence the Fourier transform as a measure in $Z^*$ has norm at most $\exp(-\sigma^2g(u^2+v^2)/4)$. Use the localized marginal product for the same high-frequency bound. Low frequencies change by $O(h^\infty)$ upon localization. Fourier inversion now gives the density difference in the connector variables bounded in variation on the path coordinate by $O(h^\infty)$ uniformly, with only polynomial cost for the integration volume. Equivalently, convolve the joint law of the remaining variables with the independent Gaussian density and use its absolutely convergent inversion under the integral. Outside $[-1,1]^2$ use the marginal tail bounds for $X$ and $j$ and localization. This proves (6).

Next observe full cells of length $g$ in order, reading one of $X,Y$ and skipping exactly one cell at each switch. The first value is subtracted from all observations. Decisions to stop, continue or switch use only the data already read and auxiliary independent data. In this experiment we can replace both kinds of runs by independent Brownian increments, with independent connectors of their respective laws across the gaps, at cost $O(h^\infty)$ in variation.

Here are details on adaptive decisions. Localize $Y$ once for the full box. For every fixed schedule its law factors **exactly** into independent $X$ runs and $Y^*$ blocks including their incident connectors. The latter use $X$ increments only between the outer gap endpoints (with extra room beyond the box if an endpoint is free), and disjoint confined tubes. This follows from the representations using $X$ increments and $j^*$ at the inner ends. There is no cost for the number of schedules. To see it, sum the restricted product laws over transcripts, including the indicator that the decisions agree with the transcript. Given a history at the start of a new block, enumerate its possible last cells and whether an outgoing connector is needed. There are at most $2(N+1)$ choices for $N$ cells in the box. If the incoming connector belongs to this block, it is included before the first observation. For each choice, replacing this one factor by (6) costs at most its variation error against any payoff bounded by one on the remaining reference experiment. With the reference factor the weights of the possible decisions sum to one, since Brownian increments and the independent connectors can simply be read in sequence. More explicitly, backward induction gives an error at most $2(N+1)\delta+(1+2(N+1)\delta)e$ if $\delta$ bounds (6) and $e$ bounds the error for shorter suffixes. A pure $X$ run has zero replacement error. A stop at a final skipped gap can be treated as stopping before the gap. This proves the assertion since $N$ is polynomial in $1/h$. Cell data at common endpoints are counted once, or via a consistent increment convention.

By (5) the second pair
$$
 (X',Y')=(-T_h^\top(-B),B)
$$
has the law of $(-Y(-\cdot),-X(-\cdot))$ modulo a common constant. In particular its two connector laws at the respective switches are exactly the same as for $(X,Y)$, by translation. The proof just given applies with the roles of the pure and evolved runs exchanged, using reflected blocks. Thus the two adaptive observations agree up to $O(h^\infty)$ in variation.

### 2.2. A comparison of allowed shifts

Fix $T>0$. Choose a large fixed $D$ and then $\delta>0$ small enough that $2D\delta<1$. Put $p(x)=(1+|x|)^{1/2+\delta}-1$. Use two independent random prices $L_0,V_0$ with arbitrary bounded densities relative to $p+B$ and arbitrary fixed additive shifts. Independently of the small slab and of each other let
$$
 A=T_s L_0,\qquad U=-T^\top_{T-s-h} V_0,\qquad 0\le s\le T-h .
$$
Here $T_0$ is the identity. Both $A$ and $-U$ go to infinity. We need two uniform estimates on these barriers.

* On an interval of radius one about any deterministic $x$, events of their increments and a third independent Brownian path have probabilities bounded by
$$
 h^{-o(1)}\,\mathbb P_{\rm three\ Brownian}(E)^{9/10}+O(h^\infty).
 \tag{7}
$$
In fact, the optimizing starts for either evolved price on this interval are within $\Lambda^D$ of $x$ with failure $O(h^\infty)$, also for the undrifted input. To see the uniformity, translate to $x$ and subtract the input value there. The drift is uniformly Lipschitz for $\delta<1/4$. The input has Brownian increment tails up to a bounded density, and the kinetic correction grows only logarithmically with distance with a stretched-exponential multiplier. Comparing on successive doubled distances against the same-site start proves the assertion for a sufficiently large $D$ independent of $\delta$. For the restricted problem the Cameron–Martin density has $L^{10}$ norm at most
$$
 C\exp\left(C\int_{x-\Lambda^D}^{x+\Lambda^D}|p'(u)|^2\,du\right)
 \le C\exp(C_\delta(1+\Lambda^{2D\delta}))=h^{-o(1)} .
$$
Use Hölder on the joint law of the inputs and slabs, then undo the restriction under undrifted inputs. Stationarity gives Brownian output increments, also for the transpose by (5). This proves (7).
* Let $M$ be a multiple of $g$ of order $\Lambda^J$ for a sufficiently large fixed $J$ depending on $\delta$. Except with probability $O(h^\infty)$, on $|x|\ge M$ both $A(x)$ and $-U(x)$ exceed $3p(x)/4$, and both small-slab profiles have magnitude at most $p(x)/16$ in the representative with the pure Brownian path based at zero. At zero the absolute values of all four paths are bounded by $p(M)/32$. These follow by the reflection principle on doubled annuli ($p(x)^2/|x|\gtrsim |x|^{2\delta}$) and the quadratic bound. For example, an evolved price at large $x$ uses starts within $o(|x|)$ by comparison with the same-site start, and the correction is $o(p(x))$ there. The estimates hold for either small-slab pair. On $[-M,M]$ the oscillations of each path on every cell are at most $\eta=\sqrt g\,\Lambda^2$, and the two small-slab paths are within $\eta$ of each other, with the same error probability. For barrier oscillations use (7) and a union bound, and for closeness use §2.1. All height bounds used here have polynomial moment control in $M$ for every fixed moment by the same comparisons.

The length of the set of allowable common shifts $c$ is
$$
 H(X,Y)=\big[\inf(A-X)+\inf(Y-U)\big]_+
 \tag{8}
$$
for $X+c\le A,\ Y+c\ge U$. It suffices to check these on the box and use $|z|\le p(M)/4$ where $z=X(-M)+c$, at cost $O(h^\infty)$ in expectation. Indeed the inequalities at zero bound $c$, the exterior estimates make the other inequalities automatic there, and the length is bounded using just the values at zero.

Discard the barriers for which $\inf_{[-M,M]}(A-U)<40\eta$. The expected allowable length lost is $o(h)$. On the good oscillation and closeness event, some grid endpoint $x$ has gap at most $42\eta$. The possible shifts there have length at most $44\eta$. If any global shift works, the increments of $U$, the pure Brownian path and $A$ from $x$ to either side for one unit of distance are ordered up to $C\eta$ (use also closeness just beyond the box). For independent Brownian paths the probability is $O(\eta^6)$. Indeed start the three motions with successive gaps $2C\eta$. Survival of their order to time one has probability $O(\eta^3)$ on each independent side. The killed transition density on the ordered chamber is the alternating sum of the free product densities, by reflection at the first collision. Its integral is $O(\eta^3)$ by subtracting rows and taking a second difference in the three equally spaced starting points, using integrability of the first two Gaussian derivatives. Applying (7) and summing bounds the loss by
$$
 C(1+M/g)\eta^{1+54/10} h^{-o(1)}+O(h^\infty)
 =h^{33/25-o(1)}=o(h).
$$
This estimate charges only shifts satisfying the original inequalities. We set the comparison payoff to zero on discarded barriers for both experiments.

On the remaining barriers fix $z$ in the prescribed range and start reading $X$. Check the upper inequality on the observed cell and switch to $Y$ after skipping one cell if the proxy lower margin $X+c-U$ at the right endpoint is at most $10\eta$. On $Y$ check the lower inequality and use the proxy $A-Y-c$ for switching back. Only values relative to the first observation are needed. Initially the proxy is large. When it first drops to the threshold its value is at least $8\eta$ by the cell oscillation bound. Throughout the skipped cell it stays between $6\eta$ and $12\eta$. The true margin differs by at most $\eta$ and the other margin is positive by the $40\eta$ separation. The new proxy is then above $10\eta$. These bounds also show that all unchecked inequalities in observed cells hold. Hence the adaptive indicator agrees with the full test outside the exceptional events. Integrating the conclusion of §2.1 over $z$ and the barriers gives
$$
 |\mathbb E H(X,Y)-\mathbb E H(X',Y')|=o(h)
 \tag{9}
$$
uniformly in $s$.

### 2.3. Telescoping and recovery of the joint law

Let $h=T/n$. The left expectation in (9) is the value at $s$ of
$$
 I(s)=\mathbb E\big[\inf(T_s L_0-B)+\inf(B+T^\top_{T-s}V_0)\big]_+ ,
$$
since the minimum against $T_h B$ transfers the slab to the other price by transposition. The right expectation is $I(s+h)$ by the same calculation at the other end. Thus $I(0)=I(T)$. This says that (8), with $A=L_0$ and $U=-V_0$, has equal expectations for the two pairs at time $T$.

This equality extends to deterministic continuous prices in $p+o(p)$ at infinity. In the norm $\sup |f|/(1+p)$, Brownian motion has support the continuous functions vanishing at zero and of order $o(p)$. For instance approximate on a large compact by polygonal paths and control the two remaining tails by the Brownian maximal bound on doubled intervals and independence of future increments. Condition on shrinking balls and use the arbitrary additive shifts. For prices converging in that norm the coercive lower bound is uniform eventually, and the length is dominated by the constraints at zero. Finally approximate finitely many wells of heights $a_i$ at $x_i$ by $\min(n+p(x),\min_i(a_i+n|x-x_i|))$, and similarly with heights $b_j$ at $y_j$. The minima converge by continuity and coercivity, with an integrable upper bound for the length from one well on each side.

We have thus identified, by varying a common shift of the prices and differentiating the positive-part expectation from the right, the law of
$$
 \min_i(a_i-X(x_i))+\min_j(b_j+Y(y_j)).
$$
For clarity on joint recovery, include $x_0=0$ with $a_0=0$ and differentiate this same positive-part expectation on the right in $a_0$. The derivative is the probability that $X(x_i)-X(0)<a_i$ for all other indices and $Y(y_j)-X(0)\ge -b_j$ for all $j$. These probabilities determine the whole based pair. This proves Theorem 3. $\square$

## 3. The first surviving coefficient has rank one

Continue under Theorem 3 and the scaling and spectral assumptions of §1. Use the centered linear test
$$
 L_*(h)=h(0)-\tfrac12(h(-1)+h(1)).
$$
It may fail to belong to $\mathcal X_{s,m}$ since (29) controls only the negative part. We will in fact use $K_b L_*$ after one step, and justify this regularization below.

**Theorem 4.** For every fixed $b>1$ and the space in Corollary 2, the image of the centered bounded affine-invariant unit-window tests under $P$ spans exactly one dimension. The eigenvalue there is $b^{-3/2}$. There exist $\Phi\ne0$ in $\mathcal X_{s,m}$ and a bounded linear coefficient $a$ on these tests such that
$$
 \|K_b^n F-b^{-3n/2}a(F)\Phi\|_{\mathcal X_{s,m}}
 \le C b^{-n(3/2+\epsilon)}\|F\|_\infty .
 \tag{10}
$$
Normalize by $a(L_*)=1$ via regularization. Here is a formula on smooth cylinders for the coefficient. Let $W_0$ be a standard two-sided Brownian motion and let $R_0$ be independent, made of two independent radial parts of three-dimensional standard Brownian motion from zero on the two sides. Put
$$
 V=\tfrac{\sigma}{\sqrt2}(W_0-R_0),\qquad
 b_q(v)=V(v-q)-\tfrac{1-v}{2}V(-1-q)-\tfrac{1+v}{2}V(1-q).
$$
For $F$ written in chord coordinates as in (3),
$$
 a(F)=\frac{2}{\sigma^2}
 \int_{-1}^1\int_0^1\sum_i C(v_i,q)
 \,\mathbb E f_i\left(\rho b_q+\sqrt{1-\rho^2}\tilde b\right)d\rho\,dq ,
 \tag{11}
$$
where $\tilde b$ is an independent ordinary bridge of variance rate $\sigma^2$. The conclusion concerns the span reached from affine-invariant tests. Other sectors of the operator are not classified by (10).

### 3.1. A local calculation at a maximum

We will use the following elementary Brownian fact, including its independence statement. On a compact interval let the increment law of a pair $(B,A)$ be absolutely continuous with respect to two independent Brownian paths of variance rate $\sigma^2$. At the unique maximizer $U$ of $B-A$, interior almost surely, the process
$$
 r^{-1/2}(B(U+r v)-B(U)),\qquad |v|\le 2,
 \tag{12}
$$
converges in law to $V$ and the convergence holds when multiplied in expectations by any fixed bounded measurable mark on the original experiment. More precisely the limit for a bounded continuous test of (12) is its expectation under $V$ times the mean mark. Ignore the event of crossing an endpoint, whose probability tends to zero. This also applies at a global maximizer on the line when compact absolute continuity holds and the maximum is attained in a finite interval almost surely, by exhaustion.

Here is a proof. Under the reference law take the normalized difference and sum to get independent standard motions $D,E$. The sum observed about a fixed interior point has an asymptotically independent two-sided Brownian tangent, by vanishing covariance with any fixed finite list of values, Gaussian scaling and bounded approximation by cylinders. Apply this conditionally on the difference. For the difference use the decomposition at its maximum. For completeness write $p_t$ for the standard Gaussian density of variance $t$ and
$$
 k_t(u,v)=p_t(v-u)-p_t(v+u),\qquad d_t(v)=v p_t(v)/t,\qquad u,v>0 .
$$
Conditionally on the maximum height $m$ above the start, its time $s$ on an interval of length $l$, and the terminal drawdown $w$, the two drawdowns viewed outward are independent killed Brownian bridges from the entrance zero to $m,w$ of durations $s,l-s$. Their initial density factors are $d$, their intermediate factors $k$, and the normalizing denominators are $d_s(m),d_{l-s}(w)$. Indeed the joint density of fixed intermediate values and terminal value below a ceiling is the product of reflected kernels $k$ at distances from the ceiling. Differentiate in the ceiling, keeping the values fixed. On each differentiated interval the identity
$$
 (\partial_u+\partial_v)k_t(u,v)=2d_t(u+v)=2\int_0^t d_a(u)d_{t-a}(v)\,da
$$
follows by reflection and the addition of first hitting times. The term differentiating a particular interval assigns the maximum to that interval, by conditioning on the intermediate values and using the continuous independent bridge maxima. Refining the partition identifies the joint density including the maximizing time and gives the asserted disintegration, with marginal factor $2d_s(m)d_{l-s}(w)$. The maximum is unique since maxima on disjoint rational intervals have no ties by the same conditioning.

For a bridge to $m>0$ over time $s$, its law up to $u<s$ relative to the radius of three-dimensional Brownian motion from zero has density at radius $x$
$$
 \frac{k_{s-u}(x,m)}{2x d_s(m)} .
$$
The radial transition kernel is $(v/x)k_t(x,v)$ by spherical integration and its entrance density is $2v d_t(v)$. As $u\downarrow0$ the displayed density tends to one in probability and in $L^1$ by nonnegativity and unit integral. Conditioning on any additional fixed interior observations merely replaces the bridge endpoints and lengths at the first observations on each side. Scaling gives independent radial tangents independent in the limit of every such cylinder mark. Integrate over the conditioning variables, then approximate arbitrary bounded marks in $L^1$. Combining the sum and difference proves (12) under the reference law. An integrable change of density is absorbed in the mark by truncation, and external marks by conditional expectation. This proves the fact including the independence assertion.

### 3.2. Probes that turn the backward experiment into two Brownian paths

Take independent prices $g_j$ distributed as $p+B$ with bounded changes of density as in §2.2. Allow fixed level shifts. Put
$$
 G(h)=\int\psi(y)\,\mathbb E_g\,G_0\left(
 \left(\sup_x\{h(x+y)-g_j(x)\}\right)_j\right)dy ,
 \tag{13}
$$
where $G_0$ is smooth bounded with bounded derivatives and invariant under common level shifts. These probes are defined $\mu$-almost surely. They separate the projected space as in §1. In fact condition the prices near deterministic wells in the norm of §2.3 and approximate a single site for each coordinate. Bounded convergence recovers (2).

At duration one, translation by $y$ in the reversed pair allows us to keep the probes fixed and center the small bridge of $B$ at $-y$. The list in (13) becomes
$$
 X_j=\sup_u\{B(u)-A_j(u)\},\qquad A_j=T_1 g_j ,
$$
with a common slab independent of $B$. Each $A_j$ has increment law locally absolutely continuous with respect to $\mu$. Indeed restrict starts to a large compact, use absolute continuity there of the input and compare on the event that the full output agrees with the restricted one. For precision about null sets, a restriction by itself may destroy absolute continuity of the output. Instead take an event of increment probability zero under stationary evolution. For starts in $[-N,N]$ the restricted event under undrifted input has probability at most the undrifted exit probability. One must still control the change of density as $N$ increases. The following direct localization avoids any moment-rate issue.

For a fixed compact of terminals, Brownian motion plus the drift $p$ outside $[-N,N]$ can be replaced there by Brownian motion with the drift frozen at the two boundary values. The entire modified input law is absolutely continuous relative to Brownian motion by finite Cameron–Martin energy, also under any bounded reweighting. In the natural coupling the modified and original outputs agree on the compact eventually almost surely, because the drifts are nonnegative apart from fixed shifts and quadratic localization works simultaneously for every $N$. This proves the assertion. Thus (12) applies separately at each maximizer $U_j$. No joint absolute continuity of the different evolved prices is needed.

Now apply (3) at the small bridge about $-y$ with these probes. Its proof works verbatim for the suprema. All $X_j$ and $U_j$ are fixed as $y$ varies inside the expected integral. In the term indexed by $j$ substitute $q=(U_j+y)/r$. This contributes $r\,dq$ and replaces $\psi(y)$ by $\psi(rq-U_j)$. The chord-subtracted argument becomes exactly the chord about $-q$ of (12) with $U=U_j$. Using (12) with bounded marks, integrating the independent bridge, and applying dominated convergence gives
$$
 \lim_{r\downarrow0} r^{-3/2}\langle G,M_1 S_{1/r}F\rangle_\mu
 =\tfrac{\sigma^2}{2}\,a(F)\,
    \mathbb E\sum_j (G_0)_j(X)\psi(-U_j).
 \tag{14}
$$
In particular $\int_{-1}^1 C(0,q)dq=\sigma^2/2$ gives the stated normalization for $L_*$. This formula uses the field at a competition winner, with the radial component retained.

### 3.3. Spectral passage and nonvanishing

For $W=b^n$ put $c=(1-W^{-3/2})^{2/3}$. Simultaneous scaling of the stationary pair gives
$$
 \langle S_{1/c}G,K_W F\rangle_\mu
 =\langle G,M_1 S_{cW}F\rangle_\mu .
$$
Here $S_{1/c}G\to G$ in $L^2(\mu)$ by strong continuity, first for cylinders and then by density and invariance. The normalized powers applied to smooth tests are bounded in $L^2$ by §1. Consequently (14) gives the limit with the fixed probes on the left after multiplication by $W^{3/2}$. These probes norm the finite-dimensional projected space in a finite subfamily. Hence the normalized projected vectors converge. For an orbit of a finite matrix with all eigenvalues of modulus at least one, convergence forces the starting vector to be fixed, by Jordan form. All the limits are proportional by (14).

To verify nonvanishing on bounded smooth tests, take $f(u)=\sin(\lambda u)/\lambda$ on the center chord coordinate and let $\lambda\downarrow0$ in (11). To see a nonzero probe factor one can also use (2) directly. Take two distinct sites $x_1,x_2$ and $G_0(X)=\sin(\lambda(X_1-X_2))/\lambda$. For the linear $L_*$, (3) and translation give the limit
$$
 \tfrac{\sigma^2}{2}\mathbb E[\cos(\lambda(X_1-X_2))
       (\psi(-U_1)-\psi(-U_2))].
$$
The laws of the two winners are nontrivial translates of each other and cannot coincide. Choose $\psi$ separating them, then take $\lambda$ small. The same nonzero limit up to an arbitrarily small error holds for some probes (13) with $L_*$, by approximating the two sites. In detail the backward value at each site has a unique winner almost surely. For Brownian motion against an independent continuous price on a compact this follows by conditioning on the chord-subtracted path. A supremum as a function of that independent Gaussian slope is convex with at most countably many nondifferentiability points, and a tie gives distinct derivatives. Exhaust the line. The narrow wells force the maximizing pairs to converge by coercivity and uniqueness, first under deterministic approximation and then by conditioning the random prices in small balls. Thus both values and the marked sites converge, as required in the right side of (14). Together with the smooth tests above this proves nonvanishing.

For completeness $K_b L_*$ and the images under $K_b$ of smooth uniformly Lipschitz truncations converging to $L_*$ belong to $\mathcal X_{s,m}$ and converge there for the truncations. Indeed restrict starts to a dyadic $J$ as in Track 159 §7.1. On a fixed terminal window the oscillation of the restricted output is at most $C_b(J+U(1+\log J)^C)$ by comparing the same starts. This gives uniform convergence after expectation at fixed $J$ for, say, the sine truncations above. An exit at the next doubling requires a negative input excursion $\ge c_b J^2$ or $U(1+\log J)^C\ge c_b J^2$. The norm cost of the difference is at most $C_b J^{s+1-3m/2}+O_N(J^{-N})$ by the negative-part atom of §1 and stretched tails, summable for our $m,s$. Finitely many small radii cause no issue. Thus $\Phi=b^{3/2}P K_b L_*$ has the normalization in (11). Equivalently it is the limit of the projected smooth truncations. The extension from smooth tests to all bounded quotient tests follows by the same compactness argument as Corollary 2. Boundedness of $P$ gives boundedness of the extended coefficient. The complementary estimate proves (10). $\square$

**Corollary 5 (sharpness).** The left side of (4) is also at least $c W^{-3/2}$ for large $W$, even in $L^1$. Indeed by (33) of Track 159, $\|\Phi\|_1>0$. Use a fixed bounded test with $a(F)\ne0$ and (10), then monotonicity of the expected variation between the geometric times. For the leading profile one can use the more intrinsic formula
$$
 \Phi(h)=-\tfrac12\partial_x^2\,\mathbb E[T_1h(x)]\big|_{x=0}.
 \tag{15}
$$
This last identification requires spatial differentiation of the mean. It can also be read as a symmetric second-difference limit at times $1-W^{-3/2}$ along $W=b^n$, which follows directly from (10) after one regularizing step. To obtain the derivative version, one may use the endpoint-shift smoothing of Track 159 Theorem 2.1 in dimension one, or the following distributional argument on stationary inputs.

For $h\sim\mu$, translated symmetric differences at all fixed $x$ converge in $L^2(\mu)$ to $\Phi(\tau_x h)$ by stationarity. Integrate against a compactly supported smooth test and transfer the differences to that test. The mean profile converges locally in integrated $L^2$ to the duration-one mean by continuity and the correction bound. This proves the distributional identity with right side $-2\Phi(\tau_x h)$ for the second derivative of the mean. The right side is continuous in $x$ in $L^2(\mu)$ by the strongly continuous translation group, so (15) holds as an $L^2$ derivative. In particular its normalization is independent of the geometric base. No assertion about a preferred classical version for every individual input is needed.

## 4. Recovering spatial cuts from bounded confined actions

There is a useful issue of hypotheses in applying the continuum Brownian-profile argument of Round 14 Track 143. Its Definition 1.1 asks for actual rectangle swaps. The following construction works in either spatial dimension. It uses no lattice representation.

**Theorem 6.** In the continuous action setting of Track 138 §1 with $\kappa>1/5$, the metric noise on a bounded time interval is generated, up to completion, by the two independent collections of bounded open-box action data strictly on either side of a fixed spatial hyperplane. This also holds for a moving parallel plane $x_1=f(t)$ with fixed Lipschitz $f$. In particular the metric noise factors over every fixed finite rectangular grid. For the normalized nonscaling bounds of Track 176 §15, the same proof works when
$$
 \liminf_{h\downarrow0} h^{-1}q(h)^2 w(h)(1+|\log h|)^C=0
 \tag{16}
$$
for a sufficiently large motion and correction exponent $C$. At exact power scaling the exponent in this test is $(5\kappa-1)/2$.

*Proof.* First use one fixed chord on $[s,t]$, with cost $Z$. Cut this time interval into slabs of length $h$ with possibly a shorter last piece. In slab $i$ let $\mathcal A_i(u)$ be the two-sided collection of action data on bounded boxes with closure inside that slab and strictly away from $x_1=f(t)+u$, entirely on one side at a time. Use rational boxes or a countable base. Data of a path lying strictly on one side are available by subdividing each compact interior subinterval within a finite cover of open boxes and then approaching the time ends. In particular two fields sharing these data give the same cost to every minimizing segment staying strictly on that side in the first field. Here one may use the common action on compact interior subsegments and reconnect the ends. For a minimizing segment the kinetic and correction bounds on shrinking end pieces give costs tending to zero in either field by the motion estimate. This gives the needed inequality for the second unrestricted value, and also handles paths at a temporal boundary of the grid.

Independently resample slab $i$ conditionally on $\mathcal A_i(u)$ and let $Z^{(i)}$ be the resulting cost. These conditional experiments are legitimate since different time slabs are independent and the data are local to the respective slabs. The conditional Efron–Stein inequality gives
$$
 \mathbb E\,{\rm Var}(Z\mid\bigvee_i\mathcal A_i(u))
 \le \tfrac12\sum_i\mathbb E (Z-Z^{(i)})^2
 =\sum_i\mathbb E[(Z^{(i)}-Z)_+^2].
 \tag{17}
$$
For the positive part use a fixed measurable optimizer of the original chord, independent of the choice of cut. A positive contribution requires that the segment in slab $i$ touch the plane, by the preceding observation. Comparing at the same two slab endpoints costs at most $q(h)(1+|\log h|)^C$ off an event with probability $O_N(h^N)$ for every fixed $N$, uniformly in $u$, by cancellation of the kinetic terms. The original and resampled fields each have the original law. The cost difference has bounded moments and the exceptional term can be made smaller than any power. The set of $u$ giving a touch has length at most $w(h)(1+|\log h|)^C$ on the original good motion event. These uses of the estimates are for a fixed macroscopic chord. The possible shorter slab obeys the same bounds by the positive lower power exponents.

Let $\mathcal A(u)$ use the whole time interval. It includes every $\mathcal A_i(u)$. Integrate (17) on any bounded interval of offsets. The resulting upper bound for the integral of $\mathbb E\,{\rm Var}(Z\mid\mathcal A(u))$ is a constant times the expression in (16) plus a negligible error. Measurability in $u$ follows by exhaustion with finite lists from the countable base and $L^2$ projection. This proves measurability of $Z$ from $\mathcal A(u)$ for almost every offset. Intersect over countably many dense chords and use continuity. The resulting statement for the full field is translation covariant, so it holds for every fixed offset.

The two collections are independent by exhausting with bounded separated data, using slab subdivision for moving planes. For specificity, for a finite set of compact boxes on the two sides, refine time so the movement of the plane on a piece is less than a third of their minimum clearance. Then use independence of the corresponding spatially separated restricted actions on each piece, and independence across pieces. Time subdivision and passage through a common time boundary use composition of path actions, or approximation from the interior as above. The data used here are confined actions, never unrestricted costs with endpoints on one side.

To detail the grid assertion, start with time slabs and successively add spatial cuts. For a region already separated, the same conditional argument can be applied to its local data by using independence from its exterior. Indeed the full field is generated by the two sides of the new cut. For a direct simultaneous argument take all spatial offsets as variables and in (17) condition on the data in the open cells of the whole arrangement. A positive part requires a hit of at least one plane. Integrating over the vector of offsets gives the same bound times a fixed constant. This gives the assertion for almost every grid. For **prescribed spacings**, translate a fixed grid by a common vector with a density on a box. A union bound over the planes again gives the same estimate, and translation covariance removes the common vector. Independence of all open cell fields follows by finite exhaustion with positive clearance. This proves the theorem. $\square$

**Corollary 7.** At the level of metric noise Theorem 6 gives the single-cut insertion and aligned rectangle exchanges of Track 143 §1.1, for any countable list of fixed grid operations. Split the source and target grids at all faces involved in a finite operation. On interiors, translation gives identical laws for congruent cells. Independent data can thus be permuted and the field reconstructed by the almost sure measurable inverse of restriction. To check consistency, observe that on a common refinement the fine data determine the full field, and within a coarse cell they determine its data since the other cells are independent of that cell jointly with its fine data. Thus nested swaps with the same alignment commute by checking on a common refinement. The same description inserts an independent strip at a cut, translating the data on one side and retaining those on the other. Conditional renewal of a grid box given its exterior uses precisely its independent factor. For open cylinders strictly inside the swapped region one can instead condition on exterior action data. Under the exchange these data transform to the corresponding exterior data, by subdividing open sets across the grid or exhausting their interiors with boxes. Equivalently, exhaust the open cylinder by finite unions of interior grid boxes and use independent interior factors. No extra randomness supported on any of the finitely many grid faces is required. All assertions about maps here are modulo null sets on standard Borel spaces. Countably many compositions can use one common conull set.

The proof of (17) charges the cost of the old winning path only. Using the full symmetric square with a new winner depending on the offset inside the geometric integration would require extra justification. At the endpoint $\kappa=1/5$ the power is zero, so this estimate alone neither gives (16) nor excludes that exponent.

## 5. A moving spatial cut that measures the global indices

This section concerns the actual two-transverse-dimensional family $\mathcal R$ of Track 177 §1. It is independent of the Brownian input and of §§1–3. There is a converse to the variance argument for a suitably randomized moving cut. It gives a dichotomy for **exact recovery from off-cut action data**. The cut may be chosen by a single law independent of the metric, even when comparing different metrics. The lower bound uses the time spectral measure from *Spectrum*, without assuming any spatial spectral factorization.

Use $Z=D_{0,1}(0,0)$, $q(h)$ its duration-$h$ standard deviation, $w(h)=\sqrt{h q(h)}$, and $b_h=h/q(h)^2$. The inputs are *Pulses* A, B and the extremal law selection, as stated in Track 177 §1, and *Spectrum* §§2–3 (field estimates, averaged motion and single-layer changes) and the proposition in “The measure on the spectral set”. In particular for $s\le t$,
$$
 c(t/s)^\lambda\le q(t)/q(s)\le C(t/s)^\nu,\qquad 0<\lambda\le\nu<1/3 .
 \tag{18}
$$
In the temporal orthogonal decomposition of $Z-\mathbb E Z$ over the independent dyadic $h$-layers write $\mathbb P_*$ for squared norms of the components, a probability since $q(1)=1$. Let $K_h(I)$ count the occupied $h$-layers in $I$. We use precisely the following moment estimate from that proposition, for some $0<\epsilon<1$ and all dyadic $h\le l\le1$,
$$
 \sum_{|I|=l}\mathbb E_*[(b_h K_h(I))^{1+\epsilon}]
 \le C b_l^\epsilon .
 \tag{19}
$$
The sum runs over the dyadic partition. Decreasing $\epsilon$ is allowed by interpolation with the bounded total first moment.

### 5.1. Choice of cut and statement

Take $p=1$ or $2$ and let $P_p$ keep the first $p$ spatial coordinates. Fix $0<\theta<1$. Choose a random function $f:[0,1]\to\mathbb R^p$ independently of the field with
$$
 |f(s)-f(t)|\le C|s-t|^\theta,\quad \|f\|_\infty\le C,\qquad
 \sup_x {\rm density}_{f(s)-f(t)}(x)\le C|s-t|^{-p\theta}.
 \tag{20}
$$
For example sum the linear interpolants at dyadic levels $n\ge0$ of independent uniform vectors on $[-1,1]^p$ at each vertex, weighted by $2^{-n\theta}$. Splitting the sum at the separation scale proves the modulus. At a level with mesh between $|s-t|/8$ and $|s-t|/4$, one coefficient at $s$ is at least half the level weight and has zero influence at $t$. Conditioning on the remaining variables proves the density bound. Add an independent vector $u$ uniform on a sufficiently large fixed box. Its size below depends only on the family and (20).

Write $\mathcal O_r$ for the action data of bounded boxes with closure inside
$$
 \{(t,x):0<t<1,\quad |P_p x-f(t)-u|>r\}.
$$
Include $f,u$ in the information and let
$$
 V_D(r)=\mathbb E\,{\rm Var}(Z\mid\mathcal O_r).
 \tag{21}
$$
It is half the mean squared change on a conditional redraw given those data. At $r=0$ the data are all local observations strictly off the graph for $p=2$, or off the moving plane for $p=1$. By countable exhaustion $V_D(r)\downarrow V_D(0)$ as $r\downarrow0$.

**Theorem 8.** Suppose $w(l)\le C l^\theta$ at dyadic scales. Put $a=p\theta$ and $H_l=l^a/b_l$. There is a fixed $A$ sufficiently large such that for every dyadic $h$,
$$
 c\left(\sum_{h\le l\le1,\ l\ {\rm dyadic}} H_l^{-\epsilon}\right)^{-1/\epsilon}
 \ \le\ V_D(Ah^\theta)\ \le\ C\min(1,H_h).
 \tag{22}
$$
The upper bound alone holds with $C(h^\theta+w(h))^p/b_h$ in place of $CH_h$ without the width restriction. For the lower bound alone it suffices to enlarge the radius at the tested level to $A(h^\theta+w(h))$. The constants are uniform with fixed parameters and width constant. In particular $p=2$ admits **every** $0<a<1$ for every law in (18).

### 5.2. Upper bound without a logarithmic loss

First condition on the cut. In (17) take the local exterior data separately in each $h$-layer. Their aggregate is contained in $\mathcal O_r$. With $Y$ the original winning path, a positive increase under this conditional replacement requires that $Y$ touch the excluded band in the layer. The possible offsets have volume at most
$$
 C(r+h^\theta+{\rm osc}_i Y)^p.
$$
The cost of replacing at fixed old endpoints in the conditioned copy needs some care because the copy depends on the offset. Use the following argument to keep the original-path estimate.

Given all other layers, write $m_i$ for the expected value of $Z$ upon a full independent redraw of layer $i$. If original and conditional copy both miss the band, their values agree. If $Z'>Z$, the original hits, but the larger value need not hit. For this reason one cannot simply charge both deviations from $m_i$ to the old path. Instead the new correction at the old pair of sites is bounded by the coefficient of the copied slab about the old starting label times a fixed polynomial of the old oscillation, in $h$ units. We verify the needed average for these coefficients directly.

For each fixed cut one could apply Hölder and lose a small power. To avoid it, index offsets relative to the old label. In $h$ units let $j_i$ be the nearest integer label of $Y$ at the start of the layer, and for each candidate label $j$ consider the conditional copy at offset
$$
 u_j=w(h)P_p j-f(t_i)+w(h) v,
$$
where $t_i$ is the start time and $v\in\mathbb R^p$ is fixed. Conditional copies can be realized using independent auxiliary uniforms for each layer and label. For deterministic $j,v,f$ the copied layer has the original distribution. Thus the local correction bound about $j$ has a uniform stretched-exponential tail. The marked-layer lemma of *Spectrum* §3 applies to the event that this bound is large, evaluated at $j_i$. It allows marks local to each layer and does not require independence between labels in the same layer. Hence after averaging over $i$ the copied coefficient at $j_i$ has bounded moments of every order uniformly in $v,f$. The same holds for the original coefficient and $O_i={\rm osc}_iY/w(h)$ by the motion lemma there. The square of the positive increase divided by $q(h)^2$ is bounded by a fixed polynomial of these quantities times
$$
 {\bf1}\{|v|\le C(1+O_i+(r+h^\theta)/w(h))\}.
$$
Here the kinetic terms cancel. Integrating in $u$ by the indicated translation for each original label and using Hölder and the moment tails in $v$ gives an average per layer of at most $Cq(h)^2(w(h)+r+h^\theta)^p$. The conditional copies only need to be coupled for a fixed $v,f$, since we integrate expectations. Measurable kernels can also be obtained by conditioning on successively finer finite codes of the open-box data. Sum over the layers and use the trivial bound one. This proves the upper estimate.

### 5.3. A spatial mark at one occupied time

Refine the temporal orthogonal decomposition at scale $h$. In each layer $i$ we will use mutually orthogonal subspaces of the centered $L^2$ of the layer, one per selected spatial label $j$. Their elements depend only on confined action data within distance $R w(h)$ of $w(h)j$, with fixed $R$. Include also the centered orthogonal remainder and the constants. Take the tensor product of these decompositions over the finitely many layers. The squared norms define a marked spectral probability, denoted again by $\mathbb P_*$. Forgetting all marks except whether a factor is constant recovers the original temporal measure exactly.

The claim is that one can arrange, with $J_i$ the mark when present,
$$
 b_h\sum_i\mathbb P_*(J_i\text{ present})\ge c,
 \qquad |w(h)J_i|\le C .
 \tag{23}
$$
In fact let $m_i$ denote the full-layer conditional mean used above. For a uniform random layer, with probability at least $1/2$ a sufficiently large $C_0$ gives the simultaneous bounds
$$
 |Z-m_i|\le C_0 q(h),\quad |Y(t_i)|\le C_0,\quad
 {\rm osc}_iY\le C_0 w(h),\quad
 D_i(Y(t_i),Y(t_i+h))\ge-C_0q(h).
$$
These are respectively the single-layer second moment bound by conditional Jensen, macroscopic motion, and the averaged motion and correction bounds of *Spectrum*. Conditional on the time exterior of $i$, whenever this event is possible with positive probability, there is a pair of sites in an enlarged fixed-radius window in $h$ units about some allowed label $j$ for which the cost of the exterior prefix and suffix together is at most $m_i+2C_0q(h)$. At the first or last layer keep the prescribed endpoint. The label can be chosen from this exterior alone by testing infima on each closed window. The estimate follows by erasing the original segment.

For every allowed label take the event $E_{ij}$ that all pairs in its window have an available connection confined to radius $R$ in the layer's units at cost at most $-(2C_0+1)$ in those units. Its probability is bounded below uniformly. This is the confined cheap-crossing test of *Delta* §3, also obtained by a very cheap middle chord of fixed positive duration, attaching the whole bounded window in two independent end pieces with bounded costs, then enlarging the confinement radius by motion. The compact normalized family supplies uniformity by *Pulses* and the estimates in *Spectrum* §2. For the chosen label, on $E_{ij}$ we have $Z\le m_i-q(h)$, so
$$
 \mathbb E[(m_i-Z){\bf1}_{E_{ij}}\mid{\rm time\ exterior}]\ge c q(h).
$$
The centered indicator therefore detects squared projection at least $c q(h)^2$ in this conditional fiber. Color the labels by a fixed finite grid coloring so balls of one color have positive separation. Within a color their centered indicators are orthogonal by confined independence. Sum squared projections over all colors and layers and retain the best color. The total is at least $c q(h)^2/h$. Taking the one-dimensional spans of the retained indicators proves (23). This argument selects a color for the scale before drawing the moving cut. It uses no independence between arbitrary parts of a layer.

### 5.4. The lower bound by a fractional moment

Let $r=A(w(h)+h^\theta)$. A mark is counted when
$$
 |P_p(w(h)J_i)-f(t_i)-u|\le h^\theta .
 \tag{24}
$$
For $A$ sufficiently large its entire action ball over the layer then lies strictly inside the deleted band by (20). The corresponding centered factor is orthogonal to the layer's exterior observations, by separated confined independence. Moreover $\mathcal O_r$ is contained, conditional on the cut, in the join of the layer exterior data, allowing closed time ends. This follows by partitioning paths in its compact boxes at the grid times. For boxes spanning several layers the restricted action is the sum of the subactions and sublevels can be composed by compactness, as in *Braids* §3. Hence every tensor component with at least one counted mark is orthogonal to the observed $L^2$ space. The spectral probability of at least one count is a lower bound for (21), after averaging the cut. For radius $A h^\theta$ use the width hypothesis and increase $A$.

Let $N$ be the number counted on the product of the marked spectral probability and cut randomness, and set $n_0=h^a/b_h$. By (23) and the uniform offset, $\mathbb E N\ge c n_0$. Given a fixed spectral configuration, the chance of a count at $i$ is at most $C h^a$ and, conditional on this count, the chance at another marked layer $j$ is at most $C(h/|t_i-t_j|)^a$. Indeed the uniform offset gives exactly the same ball probability for every realization of $f$ since the offset box contains all tested centers with room to spare. Then (20) applies to the difference. Here the spatial locations of the marks can be completely arbitrary.

Expand $N^{1+\epsilon}=\sum_i{\bf1}_{i\ {\rm counted}}N^\epsilon$. Conditional Jensen given the count at $i$ and the spectral configuration, dyadic distance grouping and subadditivity of the $\epsilon$ power give
$$
 \mathbb E N^{1+\epsilon}
 \le C h^a\sum_{l\ge h}(h/l)^{a\epsilon}
        \sum_{|I|=l}\mathbb E_*[K_h(I^+)^{1+\epsilon}]
 \le C n_0^{1+\epsilon}\sum_{l\ge h}H_l^{-\epsilon}.
 \tag{25}
$$
Here $I^+$ includes both neighboring intervals, the $h$ term covers the diagonal and all sums of lengths are dyadic through one. The last inequality uses (19) and bounded overlap. Hölder now gives (22). $\square$

## 6. Strict tests at both endpoints by exact off-graph recovery

The logarithm in a critical power test can be handled by changing the regularity of the **cut**, leaving the decision at resolution zero. This removes a need to estimate any critical asymptotic ratio in the statement of the criterion.

Write $L(t)=1+\log(1/t)$ for $0<t\le1$. In (20) one can replace $t^\theta$ throughout by
$$
 \omega(t)=t^\theta L(t)^d,\qquad d\in\mathbb R,
$$
using weights $\omega(2^{-n})$ in the construction. Indeed the estimate by the sum of interpolant slopes on coarser levels is controlled by its final terms up to a constant by geometric growth, and the finer weights have a geometrically bounded tail. The density proof still uses just one level. Let $V_D^\omega$ denote (21) with this choice. For all $p=1,2$ and dyadic $h$ the proofs of (22)–(25) give
$$
 \begin{split}
 V_D^\omega(A(\omega(h)+w(h)))&\ge
 c\left(\sum_{l\ge h} (b_l/\omega(l)^p)^\epsilon\right)^{-1/\epsilon},\\
 V_D^\omega(A(\omega(h)+w(h)))&\le C\min\{1,(\omega(h)+w(h))^p/b_h\}.
 \end{split}
 \tag{26}
$$
In the lower bound the counted radius in (24) is $\omega(h)$, while the actual deleted band contains the full action ball. No comparison of $\omega$ to $w$ is required.

**Theorem 9 (two exact decisions).** Use just one moving plane, $p=1$, and the following two laws of its motion. Fix $d>1/\epsilon$ for the first one.
$$
 \begin{array}{ll}
 \omega_-(t)=t^{3/5} L(t)^d :
 &\displaystyle\kappa_->1/5\quad\Longleftrightarrow\quad
       V_D^{\omega_-}(0)=0\quad\text{for every }D\in\mathcal R,\\[2mm]
 \omega_+(t)=t^{1/2}/L(t) :
 &\displaystyle\kappa_+<1/4\quad\Longleftrightarrow\quad
       V_D^{\omega_+}(0)>0\quad\text{for every }D\in\mathcal R .
 \end{array}
 \tag{27}
$$
In the first forward direction the finite-width losses go to zero at a uniform power rate. In the second the losses have a common positive lower bound even at zero. In either reverse direction a single countervailing law suffices. For the first test one can avoid choosing a moment exponent altogether by replacing $L(t)^d$ by $\exp(\sqrt{\log(1/t)})$. The same dyadic sums and modulus proof apply.

*Proof.* If $\kappa_->1/5$, uniformly $q(h)\le C h^{1/5+\delta}$ for some $\delta>0$ by the definition of the index and passage to limits. In (26), $w(h)/b_h=q(h)^{5/2}/\sqrt h$ and $\omega_-(h)/b_h$ then both decay at a power rate. Conversely if $\kappa_-\le1/5$ there is a law with $q(h)\ge h^{1/5}$ simultaneously at all dyadic $h\le1$ by the compactness argument of Track 177 Corollary 17.2. For this law $b_l\le l^{3/5}$, so the first sum in (26) converges at $h=0$. Thus the conditional variance is strictly positive even after observing every bounded box strictly off the plane.

If $\kappa_+<1/4$, uniformly $q(h)\ge c h^{1/4-\delta}$ for some $\delta>0$. Hence $b_l\le C l^{1/2+2\delta}$, again giving convergence. If $\kappa_+\ge1/4$, the other compactness selection gives a law with $q(h)\le h^{1/4}$ at all dyadic scales. For this law $\omega_+(h)/b_h\le1/L(h)$ and $w(h)/b_h\le h^{1/8}$. This proves (27). $\square$

The decision is about the sigma field of action data on the open complement. It does not presume a coupling on a null surface. In fact if the loss is positive, two copies sampled conditionally independently given the complement have identical actions on every compact subbox of that complement, and different unit costs with positive probability. If the loss vanishes, **every** coupling with the same cut, the correct conditional marginals and agreement on these data has equal unit costs almost surely. This follows by conditional measurability. These conclusions make the recovery test usable with couplings that need not be conditional redraws.

**Corollary 10 (equality).** For $p=2$ and $0<a<1$ take $\omega_a(t)=t^{a/2}$. Define $\mathcal B_D$ to be the set of rational $a$ in this interval for which $V_D^{\omega_a}(0)>0$. Then
$$
 \sup\bigcup_{D\in\mathcal R}\mathcal B_D=1-2\kappa_- ,
 \qquad
 \sup\bigcap_{D\in\mathcal R}\mathcal B_D=1-2\kappa_+ .
 \tag{28}
$$
More precisely each set is an initial segment of the rationals, with possible inclusion of its right endpoint, and
$$
 \sup\mathcal B_D=\liminf_{h\downarrow0}\frac{\log b_h}{\log h}.
 \tag{29}
$$
Thus equality is equivalent to law independence of this recovery threshold, or equivalently to absence of two **distinct** rational parameters at which the zero-versus-positive decision varies across the family. For strict tests at the conjectured $7/29$, use the same construction at $a=15/29$ with the two logarithmic choices in (27), now for the squared modulus.

*Proof.* For $p=2$ we have $w(h)^2\le C h^{1+\lambda}$. If $a$ is below the liminf in (29), the sum in (26) converges geometrically. If above it, the upper bound goes to zero along a subsequence. Dyadic scales suffice by (18). The common power bounds for the indices and the two extremal laws from *Pulses* give (28). The endpoint adjustments use the same all-scales selection as in (27). $\square$

One quantitative version is especially simple. For a law with $q(h)=h^{k+o(1)}$ and $p=2$,
$$
 V_D^{\omega_a}(r)=r^{\,2(a-1+2k)_+/a+o(1)} .
 \tag{30}
$$
For $a<1-2k$ the limit is positive. For $a>1-2k$ the sum in (26) is controlled at the level of powers by the finest scale. Equality gives a subpower lower bound and the trivial upper bound. Interpolate by monotonicity. For $a=1$ the same argument works and in fact
$$
 V_D^{\sqrt{\cdot}}(r)\asymp q(r^2)^2
 \tag{31}
$$
uniformly, since $\sum_{l\ge h} q(l)^{-2\epsilon}\le C q(h)^{-2\epsilon}$ by (18). This compares finite-width reconstruction directly to the cost units without an index limit.

## 7. A pointwise bound on the signed transported cut

Return to one spatial dimension. There is a way to differentiate the bulk conclusion **without differentiating the initial price**. It uses the two-sided compatibility construction inside the first slab in Track 159 §2.2 and the product completion in its §7.1. The exceptional set in the compatibility argument has only a small power bound. We will apply the cut recursion on that set. This distinction is essential for obtaining an exponent greater than $1/2$.

Use Track 138 (9), normalized for stencil radius one,
$$
 Q_F(g)=\int\sum_i f_i((g(v+x_j))_j){\bf1}_{v+x_i>0}\,dv,
$$
for $F=f((g(x_j))_j)$ bounded $C^1$ with bounded first derivatives, invariant under affine addition. Take the initial cut at zero by translation. The initial data in units of the full horizon are $h(0)=0$,
$$
 N(h)=1+\sup_x |h(x)|/(1+|x|)^a,\qquad 1/2<a<1 .
$$
Let $Y$ be the transported cut defined by the leftmost origins as in Track 138 §3. Write
$$
 g_W(h)=\mathbb E Q_F\big(\sqrt W\,T_1h(Y+\cdot/W)\big).
$$
The corresponding original duration is $W^{3/2}$ and $N(h)$ here is exactly $N_0$ of Track 138.

**Theorem 11 (bulk-to-cut transfer).** Suppose $F^\circ$ is centered, differs from $F$ by a constant and a multiple of $L_*$, and for some $\lambda>1/2$ satisfies
$$
 |M_d S_W F^\circ(h)|\le C_F(1+N(h))^C W^{-\lambda}
 \tag{32}
$$
for every fixed $d>0$, all continuous inputs of finite $N$ and $W\ge2$. Assume the one-dimensional geometry and scalar estimates of Track 159 §§1, 2 and 7.1 used below, and the cut composition and drift of Track 138 §§3–4. Then, for every $0<\rho<\lambda-1/2$,
$$
 |g_W(h)|\le C_{F,\rho} N(h)^M W^{-\rho}
 \tag{33}
$$
with finite $M$. The transfer itself uses no Brownian law. In particular with the inputs of Theorem 4, (33) holds for **some $\rho>1$**, uniformly for bounded $C^1$ norms on fixed stencils. This is a signed result. There is no claim of such a coupling exponent for the whole marked profile.

To check the last implication, set $F^\circ=F-\mu F-a(F)L_*$. Then $Q_{F^\circ}=Q_F$ since $\int\sum_i c_i{\bf1}_{v+x_i>0}\,dv=\sum_i c_i x_i=0$ for the second-difference coefficients. By (10) after one regularizing step the $\mathcal X_{s,m}$ norm of $K_{b^n}F^\circ$ is $O(b^{-n(3/2+\epsilon)})$. Take parameters with $a<1/2+s/m<1$ and $s>3/2$, increasing $m$ and choosing $s/m$ if necessary. For $B=b^n$ a fixed small fraction of $W$ up to a factor $b$, use
$$
 M_d S_W=S_{W/B}M_{d(W/B)^{3/2}-(1-B^{-3/2})}K_B .
$$
The remaining time lies in a fixed compact subinterval of $(0,\infty)$ by choice of fraction. The envelope (29) of Track 159 and the growth bounds of Track 138 §4.1 give (32) with $\lambda=3/2+\epsilon$. Without subtracting curvature, Corollary 2's operator bound already gives all $\rho<1$.

### 7.1. The representation and the exception to be paid recursively

We give details of the use of Track 159, including which events can be conditioned on. Fix a large constant $b$, first duration $D=1-b^{-3/2}$ and remaining duration $d=b^{-3/2}$. For now $N(h)\le K$ with $K$ fixed. Use a central random mesh interval of length comparable to $\delta=W^{-\eta_0}$ (dyadic rounding) in the first duration. Here $\eta_0>0$ will be small and fixed. Use polylogarithmic start and end apertures at $W$. Write "negligible" in this section for $O_P(W^{-P})$ at any required fixed power, increasing log exponents and constants as needed.

The quantitative form of the construction we need is as follows.

1. There is an event depending on the mesh choice and first slab **outside** the thin interval, with complement $O(\delta^{c})$, $c>0$. On this event the first output on the end aperture, computed with the compact start aperture, has the representation
$$
 u(z)=\min_{c\in{\cal C}}\{B_c(h)+Z_c+R_c(z)\}.
 \tag{34}
$$
It is exact except with negligible additional probability, under a coupling. The $B_c,R_c$ are fixed given the exterior. Each active component comes with a label $\ell_c\in\{0,1\}$, fixed given the exterior and $h$, specifying whether its leftmost minimizing input site exceeds zero. If several components attain the minimum, use the smallest origin among them.
2. There are at most $\delta^{-C}$ components. The scalar vector can be replaced, at negligible additional cost in variation, by a product subprobability $\nu$ supported on a polylogarithmic box with
$$
 \|\partial_{\ell}\nu\|_{\rm TV}\le C\delta^{-C},\qquad
 \partial_\ell=\sum_c\ell_c\partial_{Z_c}.
 \tag{35}
$$
All $B_c$ and $R_c$ in (34) have polylogarithmic size on these apertures. The losses in powers of $\delta$ in this assertion can be chosen independently of $\eta_0$ and the aperture log powers for large $W$.

Here is the justification from those inputs. The end-quarter lists, shortened incoming and outgoing prices at the deleted mesh interval, included sets within the logarithmic slack, grid components and two compatibility tests in Track 159 §2.2 are all exterior data. Use the small power exceptional probability there for list and component counts and two-sided compatibility. The other end-piece and exterior correction bounds may be imposed at any fixed high power. Coverage of the actual optimizers follows by motion and comparison with the shortened optimizer at logarithmic slack, at arbitrarily high power. The near-minimum count and the witness estimate are needed only on the shortened, exterior problem. The mesh duration is a negative fixed power of $W$, so all requested apertures are logarithmic also at the mesh scale.

Specifically, (32) of Track 159 represents the whole cost array on the two apertures. Product completion gives
$$
 B_c(h)=\min_i\{\inf_x(h(x)+D_{\rm left}(x,i))+a^-_{i,c}\},
 \qquad R_c(z)=\min_j\{a^+_{j,c}+D_{\rm right}(j,z)\}.
$$
Choose the smallest optimizing $x$ in this formula for $B_c$. The completion uses legitimate routes and preserves the array for **every** $x$, so it preserves the leftmost origin, too. The shifts $a^\pm$ may use a fixed reference entrance and exit in the component. Their size bounds follow from the macroscopic durations of the exterior connections. Conditional on the exterior the restricted scalar minima factor over the separated enlargements. The step displacement and motion bounds in Track 159 §2.2 show that comparison to independent unrestricted minima fails with negligible probability, since clearance in step units is a positive inverse power of $\delta$. Apply the scalar subprobability estimate of Track 159 §2.1 to those independent minima, in step units with polynomial apertures, using a bend grid of order $(1+|\log\delta|)^2$. Returning to original units costs a factor of order $\delta^{-1/3}$ in derivative variation. Sum the product derivative bounds over the polynomial list. Clip by a smooth cutoff at a larger polylogarithmic size using the correction estimates and comparison with a zero-displacement step. This proves (35) and the representation with the two error types separated. All powers in this invocation use only polynomial list bounds, fixed power mesh geometry and the scalar estimate. This step relies on the quantitative estimates in Track 159's proof of compactness.

### 7.2. Differentiating a price that has already crossed a slab

Choose a terminal integration interval $[-L,L]$ with $L$ a large log power. It contains the final cut with distance at least two from the boundary except with negligible probability, by Track 138 §4.1. Use a much larger polylogarithmic end aperture in (34) and still larger start aperture. Extend (34) continuously outside the end aperture by clamping its argument to that interval, denoting the result by $u_Z$. On a successful coupling with the true first profile there, this extension and the true profile give the same final values and original minimizing sites for all terminals in $[-L-1,L+1]$ except with negligible probability. Indeed the original output has a sublinear growth bound with coefficient polynomial in $K$ and the correction variables by Track 138 §4.1. At the aperture endpoints the same bound holds for the extension, which is constant beyond them. Kinetic localization in the remaining fixed duration then applies to both inputs, and the original first optimization on this aperture stays inside the start aperture. The hierarchy of log powers can be chosen in the order just stated independently of the scalar cutoff.

Given the successful exterior, form the function
$$
 J(Z)=\int_{-L}^L \mathbb E_{\rm last}
 F^\circ\left(\sqrt W\,T_d u_Z(y+\cdot/W)\right)dy .
$$
On the support of $\nu$, (32) at each shifted input bounds $|J|$ by $C_F(1+\log W)^C W^{-\lambda}$. Differentiation in the direction $\ell$ moves the intercept of component $c$ at speed $\ell_c$. At each terminal argument the final value is again a finite minimum of affine functions of $Z$ after integrating out the intermediate position by minimization, with coefficients the coordinate vectors. Thus off ties its derivative equals the label of the active component. The measure $\nu$ has a density by the one-dimensional bounded variation estimate on each factor. Ties between distinct components at fixed terminal and fixed last slab are Lebesgue null. Differentiation under the integral holds almost everywhere by the deterministic Lipschitz bound, and
$$
 \left|\int \partial_\ell J(Z)\,d\nu(Z)\right|
 \le C_F(1+\log W)^C W^{-\lambda}\delta^{-C}.
 \tag{36}
$$
This is integration by parts for a Lipschitz function against a compactly supported measure with finite directional derivative, justified also by convolution.

On the good realization the derivative **inside** the expectation is
$$
 \sqrt W\int_{-L}^{L}\sum_i f^\circ_i
 \left((\sqrt W\,T_1 h(y+x_j/W))_j\right)
 {\bf1}_{y+x_i/W>Y}\,dy
 =W^{-1/2} Q_F\left(\sqrt W\,T_1h(Y+\cdot/W)\right).
$$
Here Monge and the leftmost convention identify the labels, and the final equality uses $v=W(y-Y)$ and the vanishing sum of the derivatives. On failures of the coupling or localization, the integrated derivative on the surrogate is bounded even without label monotonicity by $C_F L\sqrt W$. The missing subprobability mass is negligible. Hence these errors stay negligible after multiplication by $\sqrt W$. Only the **exterior** failure event of §7.1 has been left out of the computation. The contribution from its complement to $g_W$ is bounded for $N(h)\le K$ by
$$
 C_{F,K}(1+\log W)^C W^{1/2-\lambda+C\eta_0}.
 \tag{37}
$$
Choose $\eta_0$ so small that this is $O(W^{-\rho})$. There was no exchange of derivative and a rare-event indicator. The derivative was taken on the entire scalar product space, before estimating the comparison error.

### 7.3. Closing the recursion

The state after the first duration is
$$
 h'(x)=\sqrt b\,(T_Dh(Y_D+x/b)-T_Dh(Y_D))
$$
at its own transported cut $Y_D$. Conditional on the first slab the expected final observable is $g_{W/b}(h')$ by composition of leftmost origins and scaling. By (16) of Track 138 with $b$ large fixed,
$$
 N(h')\le N(h)/4+C_b(1+U)^C
$$
with all moments of the second term uniformly bounded. Choose $M$ so large that $b^\rho 2^{-M}<1/2$, and then $K$ so large that for $N(h)>K$ the $L^M$ norm of $N(h')$ is at most $N(h)/2$. For these inputs use the recursion on the whole event. For $N(h)\le K$ use it only on the exterior failure event. There
$$
 b^\rho\mathbb E[N(h')^M{\bf1}_{\rm failure}]
 \le C_{b,K,M}\delta^{c/2}<1/2
$$
for large $W$, by Cauchy–Schwarz. This event uses no part of the last slab. Taking the supremum of $W^\rho |g_W(h)|/N(h)^M$ gives at most a constant from (37) plus half the same supremum at $W/b$. Boundedness of $Q_F$ starts the induction. This proves (33). $\square$

In particular this addresses the *pointwise* signed estimate in Track 138 Lemma 3.3, which is stronger than an average in the size of a price step as in Track 183 (2.9). For the proof with Brownian stationary increments it beats the $o(W^{-1/2})$ target of Track 183 Theorem 2.1. It does not establish an implication from the mere existence of a derivative of a small bulk expectation to smallness of that derivative.

## 8. The whole one-dimensional spectrum through $3/2$

There is a stronger consequence for the original profile modulo constants. On $[-1,1]$ put
$$
 Y(h)=(h(1)-h(-1))/(\sigma\sqrt2)
$$
and let $H_j$ be the probabilists' Hermite polynomials, with $\mathbb E H_j(Y)^2=j!$. In this section $Y$ denotes the normalized slope coordinate and no moving cut is used. Work under Theorem 4, with a reflection-invariant transition law for the parity statement below, as in Track 138 §1.

**Theorem 12.** On $\mathcal X_{s,m}$, $s>3/2$, $m/2>s$, the entire spectrum of $K_b$ of modulus at least $b^{-3/2}$ consists of
$$
 \begin{array}{c|cccc}
 \text{eigenvalue}&1&b^{-1/2}&b^{-1}&b^{-3/2}\\ \hline
 \text{multiplicity}&1&1&1&2 .
 \end{array}
 \tag{38}
$$
All are semisimple. The last two directions at dimension $3/2$ are the odd cubic tilt response and the even curvature (15). For all bounded centered Borel increment tests on $[-1,1]$,
$$
 K_{b^n}F
 =\sum_{j=1}^3 b^{-nj/2}
       \frac{\mu(F H_j(Y))}{j!}\,U_j
    + b^{-3n/2} A(F)\Phi
    + O_{\mathcal X_{s,m}}(b^{-n(3/2+\epsilon)}\|F\|_\infty).
 \tag{39}
$$
The vectors $U_j$ have unit coefficient in this normalization, and $A$ restricts to (11) on smooth affine-invariant tests. The coefficient $A$ is a signed density on the interval with respect to $\mu$, in every finite $L^p$. Thus the expansion includes a uniform total variation remainder by the same envelope as in Corollary 2.

### 8.1. Stationarity at the boundary dimension

Write $E=P\mathcal X_{s,m}$ and $L=K_b|_E$. The identity $PM_t=P$ of Track 162 Theorem 1 holds here also at $d=z=3/2$. Indeed for centered $F$ we have $\|K_B F\|_1\to0$ as $B=b^n\to\infty$. To see this, pair with any bounded probe. Use the simultaneous scaling of §3.3 and (R) to put the probed input at fixed time distance one. The tiny observation on $B(\cdot)$ is centered and measurable on a shrinking neighborhood of zero. It tends weakly to zero in $L^2$ by the trivial Brownian germ, since its $L^2$ norm stays fixed. The same computation for general $L^2$ functions of the entire profile follows by approximation by bounded local cylinders and stationarity. The small rescaling of the probe tends strongly to the identity. Thus we have weak convergence to zero, which implies norm convergence for this orbit by finite-dimensional projection and the strictly decaying complement.

Now $K_B(M_t-I)F=(M_{t B^{-3/2}}-I)K_B F$. Against the time-averaged probes of Track 162 §1, namely $\int\rho(u)\langle G,M_u(\cdot)\rangle_\mu\,du$ with $\rho$ smooth compactly supported inside $(0,\infty)$, the bound is
$$
 tB^{-3/2}\|\rho'\|_1\|G\|_\infty \|K_B(F-\mu F)\|_1=o(B^{-3/2}).
$$
They separate $E$ by strong continuity and (33) of Track 159. The Jordan argument gives $PM_t=P$ and hence
$$
 P S_b=LP .
 \tag{40}
$$
In the last identity use $K_b=M_{1-b^{-3/2}}S_b$. Likewise $P S_c=K_c|_E P$ for $c\ge1$ by commutation, with invertible restriction (factor a sufficiently large $K_{b^n}$). Invert to cover smaller $c$. The scaled maps are strongly continuous on $E$ in $L^2$ by approximation and finite dimensionality, and commute with $L$.

We use the local density argument of Track 162 Theorem 4, which needs no strict inequality $d<z$. On every fixed ball the map $F\mapsto PF$ has coordinates with densities in all finite $L^p$. Briefly, take a second spectral expansion through an arbitrarily large dimension $D_0$. The parts through $3/2$ coincide for bounded local functions by uniqueness of the exponential-polynomial expansion in $L^1(\mu)$. Project off the faster finite modes by a bounded map on their joint finite span in $L^1$, then invert $L^n$. For a test bounded by the indicator of an event of probability $p_0$, the resulting bound is $C(1+n)^C b^{3n/2}(p_0+b^{-nD_0})$. Optimizing gives $C_\delta p_0^{1-\delta}$ for all $\delta>0$. This gives countable additivity and the asserted density bounds by testing level sets. Hence (40) extends on local tests to $L^2$ limits, defining $P$ there by density. The extension agrees on polynomial atoms by clipping, as in Track 162 §4. In detail the clips are uniformly bounded in the original atom norm at fixed radius, and $L^1$ errors can be made smaller than any chosen exponential in $n$ by choosing the clip large enough, before bounding $L^nP$ of the difference by contraction plus the complementary estimate. Invert and let $n$ increase.

### 8.2. The conditional kernel at fixed slope

For every unit-window test with $\mathbb E[F\mid Y]=0$,
$$
 PF\in\mathbb C\Phi .
 \tag{41}
$$
First take bounded smooth functions of $Y$ and of the chord coordinates, with bounded derivatives, subtracting their conditional bridge mean at fixed $Y$. The proof of (3) and (14) is unchanged because the slope is fixed in the bridge interpolation. In (11) the extra argument of $f_i$ is now
$$
 (V(1-q)-V(-1-q))/(\sigma\sqrt2),
$$
with the same $V$ that defines $b_q$. It is held fixed as $\rho$ varies. The tangent convergence (12) covers these endpoints too. Thus the limits on all probes (13) are proportional to the same functional of $G$. Section 3.3 gives (41) by finite-dimensional separation. Smooth approximation followed by conditional centering and the preceding density bound give (41) on all of $L^2$.

Put $v_j=P H_j(Y)$. Conditional on $Y$, the scaled coordinate $Y(\sqrt b\,h(\cdot/b))$ has mean $b^{-1/2}Y$ and conditional variance $1-b^{-1}$. The Hermite generating function and (40)–(41) imply
$$
 (L-b^{-j/2})v_j\in\mathbb C\Phi .
 \tag{42}
$$
For $j$ odd the right side is zero by spatial reflection, since $\Phi$ is even. For $j=2$ remove the curvature component by adding a unique multiple of $\Phi$ to $v_2$, obtaining an eigenvector $U_2$. Set $U_1=v_1$, $U_3=v_3$. For $j>3$ the scalar $b^{-j/2}$ is outside the spectrum on $E$, so $v_j\in\mathbb C\Phi$. Hermite completeness and (41) show that the entire unit-window image lies in the span of $1,U_1,U_2,U_3,\Phi$.

### 8.3. Exhaustion and nonzero tilt responses

The unit-window image of bounded tests is invariant under $K_c|_E$ for $c\ge1$ by (40), since the scaled test has smaller support. In finite dimension its image under each such invertible map equals itself. This puts all larger local windows in the same subspace by rescaling. Clipping of atoms and norm density of finite sums give the whole $E$.

For clarity one can check the three nonzero responses without taking a derivative on the noncompact state space. For $1\le j\le3$ choose a bounded function $f_j(Y)$ orthogonal to $H_i(Y)$ for $0\le i\le3$, $i\ne j$, with nonzero pairing with $H_j$. Existence follows for instance by truncating the four polynomials to a compact interval and inverting their positive Gram matrix there. Choose the indicated parity. Suppose $U_j=0$. For odd $j$, (41)–(42) would give $P f_j=0$. For $j=2$ only a possible curvature term remains. Thus
$$
 \|K_B f_j\|_{\mathcal X_{s,m}}=O(B^{-j/2-\epsilon'})
$$
for some $\epsilon'>0$. Test this at a Brownian input tilted by a fixed nonzero slope $v$. To use the space envelope, freeze the linear drift outside $[-(1+\log B)^C,(1+\log B)^C]$ at the two endpoint levels. The resulting input has envelope bounded in mean by a polylogarithm, and the changed part affects the actual tested transition with probability smaller than any prescribed inverse power by the kinetic comparison at duration $1-B^{-3/2}$. The tilted expectation would be $o(B^{-j/2})$. But by shear and stationarity it is exactly
$$
 \mathbb E f_j(Y+\sqrt2\,v B^{-1/2}/\sigma),
$$
whose Gaussian Taylor expansion has nonzero first surviving term of order $B^{-j/2}$. This contradiction proves the assertion. Reflection also separates $U_3$ from $\Phi$, so the five vectors are independent. The coefficient formula in (39) follows by expanding the conditional expectation on $Y$ in Hermite polynomials. The density assertion and uniform remainder were proved above. $\square$

The chain through the one-dimensional Wall A target is thus explicit. If the stationary Brownian law is available, a scalar bridge resampling plus finite-dimensional separation suffices for the strict inequality at $d=1$. The more detailed analysis gives an exact leading term on the quotient, the signed cut estimate and a five-dimensional expansion on the original space.

## 9. Wall A in two transverse dimensions without averaging the gap or terminal point

The scalar translation argument has a second application. Here no monotone ordering of origins is available. Instead transport **all** bounded marks, and keep the observation center fixed. This gives a pointwise version of Track 162 Theorem 8, including total variation in the origin variable. It uses no Brownian input.

Work at the self-similar law and with the inputs of Track 159 §1, including its §§2, 7, and Track 162 Theorem 8. Use $\alpha,\gamma=1-\alpha,z,\beta=2\gamma$ as there. For a real smooth bounded centered affine-invariant cylinder $F$ with bounded first derivatives, put $r=1/W$, and use deterministic $h$ with $N(h)<\infty$ as in §7 but $\alpha<a<1$ and Euclidean norm in the plane. Also allow a finite nonempty list of sites with finite prices, including zero of price zero, taking the price infinite elsewhere. Denote the unit-duration minimizers at $r x_i$ by $X_i$ and put
$$
 \mathcal D_{r,F}(h)
 =\mathbb E\sum_i f_i\left((r^{-\alpha}T_1h(r x_j))_j\right)\delta_{X_i}.
 \tag{43}
$$
This signed measure is the derivative with respect to the input price, multiplied by $r^\alpha$. Its total mass vanishes identically. Its variation takes the supremum **after** the slab expectation. It can therefore detect cancellations between different realizations of the medium.

For finite lists below, a uniform size bound means sites and prices in a fixed ball or interval, with no bound needed on cardinality. A center other than zero can be absorbed by translating the sites. For lists without a site at the origin the pointwise statements below still hold with the same boundedness convention.

**Theorem 13.** For $d=1$ or $\beta$, the following are equivalent.

1. Strict (TI) past $d$.
2. There is $\epsilon'>0$ such that for each fixed stencil and smooth test as above and some $M$,
$$
 \|\mathcal D_{r,F}(h)\|_{\rm TV}
 \le C_F N(h)^M r^{\alpha+d+\epsilon'}
 \tag{44}
$$
for continuous inputs. The bound also holds with a uniform constant for bounded lists as just specified.
3. For each fixed finite distinct list, one exposed site $z_+$ at a time, every fixed set of prices and every fixed terminal center, the mass at $z_+$ is $o(r^{\alpha+d})$ as $r\downarrow0$, for each such test. No integration in price or space, uniformity, or a common rate is required here.

In fact condition 3 only needs a countable dense set of lists, prices and centers and a determining family of smooth tests, with convergence along a common sequence in this version. At the benchmark, the powers before the strict improvement in (44) are $25/18$ and $29/18$. The latter equals $z$.

### 9.1. From prediction to arbitrary marked responses

For fixed deterministic initial data at a fixed terminal, the optimizing site is unique almost surely. One verification is to restrict to a large compact set and tilt the initial price by a vector. Differentiability almost everywhere of the concave minimum in the vector gives uniqueness for almost every tilt by Fubini. The law of the column with this linear cost added is continuous in total variation at zero by the reversed version of Track 159 Theorem 2.1 (or shear and endpoint-shift smoothing). Pass to zero and exhaust the space. This works also for finite lists. At an intermediate stage one can always use a measurable choice with lexicographic priority. For a bounded Borel mark $m$ of the start, $|m|\le1$, propagate the mark to each intermediate site by its selected minimizing origin. The final marked origin is unchanged almost surely, by composition and uniqueness at the finitely many final queries. This assertion is about selections and needs no differentiation in a discontinuous direction. The derivative interpretation of (43) initially uses bounded continuous perturbations.

Suppose (TI) holds strictly past $d$. By Track 159 Theorem 7.1 and the envelope argument of §7, for some $\lambda>d$ we have (32) with $F^\circ=F$ and $S_W F(h)=F(W^\alpha h(\cdot/W))$. We show (44) for any target power $\sigma<\alpha+\lambda$ with $\sigma>0$.

Use the same split at $D=1-b^{-z}$. The normalized intermediate state is now $h'(x)=b^\alpha(u(x/b)-u(0))$ with $u=T_D h$. For sufficiently large fixed $b$,
$$
 N(h')\le N(h)/4+C_b(1+U)^C .
 \tag{45}
$$
Indeed, with $K=N(h)$, $A=K+(1+U)^p$, $R=A^{1/(2-a)}$, kinetic absorption bounds every optimizing start at $x$ within $C(R+\sqrt A |x|^{a/2})$ of $x$. It bounds $|u(x)|$ by $C(R^2+A|x|^a)$. For $|x|\ge R$ use this directly. For $|x|\le R$ comparison at common origins bounds $|u(x)-u(0)|$ by $C R |x|+C U(1+\log(2+R))^C$. The first two bounds after rescaling cost at most $Cb^{\alpha-a}A$, and the logarithmic term is absorbed by $K/8+C_b(1+U)^C$. This is the fixed-center version of Track 138 (16).

On bounded $N$, use (34)–(35) in the plane with the component label now equal to $m$ at the selected optimizing start for $B_c(h)$. Its absolute value is at most one, so the same derivative bound holds. Use radial projection for extension off the end ball. Instead of the integrated $J$ take
$$
 J(Z)=M_{1-D} S_W F(u_Z).
$$
On the scalar box it is bounded by $C_F(1+\log W)^C W^{-\lambda}$. Differentiating under the last-slab expectation gives $W^\alpha$ times the marked sum of (43) on the good coupling. Indeed the intermediate positions can be minimized separately for each component before the minimum over components. The final site in the initial price is determined by the selected component, since the product completion is exact and the final optimizer is unique. The derivative integrates to at most $C_F(1+\log W)^C W^{-\lambda}\delta^{-C}$, and the extra coupling failures are negligible against the crude bound $C_F W^\alpha$. Divide by $W^\alpha$. Thus the successful exterior contribution is $O(W^{-\sigma})$ for a sufficiently small mesh exponent.

On the exceptional exterior, apply the recursion from §7.3 to the supremum over continuous inputs and **all** bounded marks, using (45). The propagated mark is an admissible mark given the first slab, and the new magnification is $W/b$. The large-$N$ step is identical. This proves (44). For bounded lists use one extra initial slab of fixed positive duration. For compact starts the evolved state can grow quadratically at infinity. We therefore localize once more. On a ball of radius a large log power extend by radial projection, with $N$ at most polylogarithmic outside negligible probability. The extension has a uniform lower bound up to the field's logarithmic correction, and its values at the boundary are large positive by the kinetic term for bounded starts. Consequently it changes no optimizing origins at the terminal stencil except with negligible probability. Extend the mark by the same projection. Apply the continuous-input result with a little slack in $\sigma$ to absorb these logarithms. This establishes 1 implies 2, and 2 immediately implies 3.

### 9.2. Smooth response for distinct starting sites

Pointwise little-oh need not commute with the integration in Track 162 (19). We supply the missing uniformity. This also yields the exact leading order of each fixed finite-list response along spectral subsequences.

**Lemma 14.** Fix a compact family of configurations with a positive lower bound on pairwise site distances, bounded prices and bounded observation centers. Take $t$ in a compact subinterval of $(0,\infty)$. For any fixed derivative order $k$, and the space in Track 159 §7.1 with $s$ sufficiently large and $m\gamma>s$, the row
$$
 v\longmapsto
 \mathbb E\big[(S_c v)(\tau_y \min_j\{p_j+D_t(z_j,\cdot)\})\big]
 \tag{46}
$$
has uniformly bounded price derivatives through order $k$ as a functional on that space. Here $c$ is fixed positive. The large lower bound on $s$ can be chosen independently of $m$ and the compact configuration family, allowing constants to depend on both.

*Proof.* First restrict the terminal argument to radius $R\ge2$ including the translated and rescaled observation ball. The joint law of the rows $D_t(z_j,\cdot)$ on that ball has price translation derivatives of any fixed order in variation with cost polynomial in $R$. Here are details. Split off an initial slab of length $u$ very small, restrict the joins to distance $w(u)(1+|\log u|)^C$ of their respective starts, and use independent unrestricted copies of that slab, one per site, keeping a common remaining field. For $u\le c_0 R^{-B_0}$ this surrogate agrees in law up to $O_N(u^N)$ in variation, for any required $N$ with large enough log power. Indeed all original optimizers obey the join restriction by the motion estimate after subtracting their chord speed, since the drift over time $u$ is $O(uR)$ and $uR\lesssim w(u)$ upon choosing $B_0$ large. This estimate also follows by successive doublings with the full velocity contribution $O(uR)$, as in Track 159 §1. The short connections to the allowed joins in both experiments are confined well inside disjoint fixed neighborhoods of the different sites. Compare both to the same product of confined first pieces. This gives a coupling of the entire row arrays on the terminal ball, independent of prices.

On the surrogate, translate the level of each independent first piece separately. Track 159 Theorem 2.1 on the logarithmic aperture in step units bounds every fixed order of the translated joint law in variation by $C_k u^{-C_k}$, including the cost $q(u)^{-k}$ of the change of units. These exponents can be taken independently of the logarithmic power and number of sites for fixed total order, since undifferentiated factors have mass one. Push forward by the common future minimization. Between successive dyadic values of $u$ the undifferentiated difference is $O_N(u^N)$ uniformly over all translations. Interpolation gives summable bounds on its first $k$ derivatives. For example approximate a directional derivative of order $j\le k$ by a $j$th finite difference with spacing $u^B$, incurring errors $O(u^{B-C_{k+1}}+u^{N-Bj})$. Choose $B$ then $N$, and polarize. Summing from the first scale comparable to $c_0R^{-B_0}$ gives the polynomial bound claimed.

For polynomially growing tests on the row arrays use the same proof with a weight. On bounded price ranges the supremum of the row arrays divided by $(1+R)^2$ has all moments uniformly in the approximation (use the same-site join for an upper bound and kinetic lower bounds). The negative excursion of the **anchored minimum** has better control because the trial at the anchor is bounded in all moments and the minimum on the ball is bounded below by minus a logarithmic power in $R$ times a variable with all moments, by the nonnegative kinetic term. This latter bound holds for every surrogate by the same comparisons. Consequently the atom envelope at the observation radius has all finite moments uniformly. To see the derivative estimate with constants independent of the degree in the exponent of $R$, stratify by envelope size $2^j$. The variation on that stratum of each derivative of the **translated** law is bounded by $C_{k,N}(1+R)^{C'_k}2^{-Nj}$ by interpolation of the undifferentiated mass bound at arbitrarily high moment with the order $k+1$ variation bound. In this interpolation the stratum is fixed on the already translated arrays, using the anchored minimum there. Work on a slightly enlarged compact price range and use spacing $2^{-(N+1)j}$ for the finite differences, increasing the original moment to pay the inverse powers. This gives norm derivatives by uniform approximation with clipped tests, since the tail estimates hold at one higher order too. Now sum the resulting polynomial bound on the atoms with $s>C'_k$ using the quotient norm. This proves (46). $\square$

### 9.3. From isolated prices back to prediction

If a smooth centered quotient test has $PF\ne0$ at cutoff $d$, use exactly the normalization of Track 162 (22). Take $c=2^\xi$ and let $L_a=K_a|_E$ on the finite spectral space. Along a subsequence
$$
 B_W=\|L_{W/c}PF\|\ge c_F W^{-d},\qquad
 v_W=L_{W/c}PF/B_W\longrightarrow v,\quad \|v\|=1.
$$
The uniform lower bound follows by the first nonzero dominating Jordan term and bounded intervening factors. We may start in a space with $s$ as large as required by Lemma 14 since the spectral test is valid there as well. The normalized prediction at the price list, with observation center $y$, is
$$
 \frac{\mathbb E F((W^\alpha T_1 h_p(y+x_i/W))_i)}{B_W}
 =
 T^{(1/2+W^{-z})}_{p,y}
 \left(v_W+O_{\mathcal X}(W^{-\epsilon})\right),
 \tag{47}
$$
where $T^{(t)}$ is (46) with $c=2^\xi$. This follows by the exact splitting of Track 162 (22) and its uniform spectral remainder. The right side converges locally uniformly to $T^{(1/2)}_{p,y}(v)$ by the continuous-state evaluation and envelope argument there. By Lemma 14 with $k=2$ it converges also with one price derivative, by a uniform finite difference followed by a limit of the spacing. This includes local joint continuity of the limiting derivative in the sites and center on separated configurations.

The price derivative on the left is exactly the corresponding mass of (43) divided by $r^\alpha B_W$, by uniqueness. Under condition 3 it tends to zero for each exposed site tested. Hence the limit row is constant in the exposed price. For countable data use continuity and the openness of strict exposure. Delete any exposed nonzero site by sending its price to infinity, retaining the zero trial for domination. Iterate until a single site remains. Thus at center zero the row applied to $v$ is constant over all finite price lists containing zero. As in the last paragraph of the proof of Track 162 Theorem 8, this row is evaluation of $L_{2^\xi}v$ at the list. Finite lists approximate every continuous state by steep wells, and the eigenvectors have continuous positive-time evaluation under this approximation by Track 159 (32)–(34). Consequently $L_{2^\xi}v$ is constant, and centered, hence zero. This contradicts invertibility and (33) of Track 159. The determining algebra argument closes the implication. $\square$

**Additional consequence.** For lists separated in a fixed compact set there is no loss from optimizing over the gap price in a compact interval. Equation (47) gives the differentiated leading row there. In particular any obstruction gives a fixed well experiment and an open parameter range with response of order at least $r^\alpha B_W$ along a subsequence, by nonvanishing of at least one of the continuous derivatives and uniform convergence. A concentration of all the response on progressively narrower price intervals cannot be the sole obstruction. Both the positive and negative statements refer to the signed sum in (43). Taking variations before expectation would destroy this argument.

## 10. Derivatives of slow modes are measures on winning sites

Here is a constraint on the **right** vectors, complementary to the local densities for left vectors in Track 162 Theorem 4. We stay in the self-similar plane. For this section also use Track 176 Theorem 15 on variation derivatives in duration. For deterministic $h$ let $\pi_{t,y}^h$ be the distribution of the winning origin for duration $t$ at site $y$. Write $\pi^h=\pi_{1,0}^h$ and let $\bar\pi^h$ average $\pi_{t,y}^h$ uniformly on $1/2<t<3/2$, $|y|<1$.

**Theorem 15.** Take any right vector $\Phi$ in the spectral space through dimension $d<z=2-\alpha$, including generalized vectors. Normalize in any fixed norm on that space. At each continuous input of finite $N$ its directional derivatives along bounded continuous perturbations are represented by a finite signed (possibly complex) measure $\Lambda_h$, with total mass zero. They are continuous along each such line. For $N(h)\le K$,
$$
 \begin{aligned}
 \left\|\frac{d\Lambda_h}{d\pi^h}\right\|_{L^p(\pi^h)}&\le C_{K,p},
       &&1\le p<\frac{2}{\alpha+d},\\
 \left\|\frac{d\Lambda_h}{d\bar\pi^h}\right\|_{L^p(\bar\pi^h)}
       &\le C_{K,p},&&1\le p<\infty .
 \end{aligned}
 \tag{48}
$$
In the second line the reference can also be taken with a smooth density bounded below near $(1,0)$ and supported inside the displayed region. At $d=1$ the first range extends to $36/25$ at the benchmark, and at $d=\beta$ to $36/29$, with open endpoints. The derivative measures arise as limits **in variation** of signed sums of actual optimizer distributions with bounded marks at each finite scale. The statement does not require the conditional origin distribution to have an area density.

### 10.1. Differentiated spectral approximation

We detail the argument since differentiability with respect to the input is not part of quasi-compactness in a weighted sup space. Fix the large base $b$ of (45). Work first with an arbitrarily deep spectral cutoff $A>d$ on an admissible space with $s>A$, choosing parameters with the same growth power $a$. Denote the deep projection by $P_A$, its range by $E_A$ and its finite matrix at $b$ by $L$. There is a linear section $T:E_A\to\mathcal X_{s,m}$ with $P_A T=I$ consisting of finite linear combinations of bounded smooth increment cylinders on some fixed ball. Indeed the images of such tests span by bounded pointwise convergence, the clipping of atoms and finite dimensionality, as in §8.1. No affine invariance is imposed here.

For a finite sum $G$ of these tests and fixed positive-scale evolutions $K_b$ of such tests with $P_A G=0$, every $\rho<A$ gives the estimate
$$
 \big\|\nabla_h K_W G(h)\big\|_{\rm TV}
       \le C_G N(h)^M W^{-\rho},\qquad W=b^n,\ n\ge1 .
 \tag{49}
$$
Here the notation means the measure representing bounded continuous direction derivatives. For a cylinder it is exactly $W^\alpha$ times (43) with duration $1-W^{-z}$, by uniqueness, the envelope rule for minima and bounded convergence. For $K_b$ of a cylinder use $K_WK_b=K_{bW}$. For a concatenated observable the same derivative can be computed by propagating arbitrary marks through the first slab, even though its representation as a function of the whole intervening input need not be smooth. Only the finite terminal evaluations are differentiated.

To check (49), repeat §9.1 with the first duration $1-b^{-z}$. The remaining observable on the rescaled intermediate state is $K_{W/b}G$. Its **value** is bounded by the common envelope times $C W^{-A}$ by the deep spectral expansion. This value, as a whole, is the function used in (36). Each of the finitely many terminal terms has crude directional derivative $O_G(W^\alpha)$, so negligible failures still cost negligibly. The derivative on the surrogate is with respect to the scalar values in (34), without division by $W^\alpha$ in this convention. The successful exterior cost is thus $O(W^{-A+C\eta_0}(1+\log W)^C)$. The bad event recursion is for the derivative itself, with extra factor $b^\alpha$ from the intermediate height scaling. In (45) and §7.3 choose $M$ with $b^{\rho+\alpha}2^{-M}<1/2$. This proves (49) after taking $\eta_0$ small. The proof uses the bounded derivatives and constant-shift invariance of the terminal tests only. The relevant cancellation is $P_A G=0$ for the sum, whose individual terms can have nonzero projections.

For $v\in E_A$ through dimension $d$ form
$$
 J_n(h)=K_{b^n}T L^{-n} v(h).
$$
The values converge to $v(h)$ by spectral decomposition and (29) of Track 159. The successive differences are
$$
 J_{n+1}-J_n=K_{b^n}(K_b T L^{-1}-T)L^{-n}v .
$$
The parenthesized map has image annihilated by $P_A$. Apply (49) and $\|L^{-n}v\|\le C(1+n)^C b^{nd}$. The resulting derivatives converge in variation with tail
$$
 \|\Lambda_h-\nabla J_n(h)\|_{\rm TV}
 \le C_{\eta,K,A} W^{-(A-d-\eta)},\qquad W=b^n ,
 \tag{50}
$$
for every small $\eta>0$. Convergence is uniform for $N\le K$ and the same proof allows a polynomial factor in $N$. The finite terms are continuously differentiable along any fixed bounded continuous direction. For continuity use uniqueness at the limiting input and convergence of optimizers by localization. Integrating along the line verifies the derivative of the limit, and the zero total mass follows from invariance under additive constants. Centering the state at zero after a perturbation makes no difference.

We explain why $v$ here can be any of the original slow vectors, independently of the depth of approximation. The slow projections of every bounded local test computed in two admissible spaces agree in $L^1(\mu)$ by the exponential-polynomial comparison of Track 162 Theorem 4. To obtain pointwise agreement on common continuous states of growth $a$, apply the same comparison to the scalar expansions at that state, using the pointwise envelope for each remainder. These projections span both spaces of slow vectors. Any linear relation among them is the same by injectivity in $L^1(\mu)$. Thus a fixed $v$ can be used at every finite depth. Directional derivatives from the different constructions then agree on all bounded continuous functions and hence as measures. In particular arbitrary polynomial accuracy in (50) costs a different finite list of tests for each required order.

### 10.2. Comparing to the winner at a single site

For a Borel set $B$ of origins put $p(t,y)=\pi_{t,y}^h(B)$. Uniformly for $N(h)\le K$ the pure derivatives of all fixed orders in $t$ and each coordinate of $y$ are bounded on an interior neighborhood of $(1,0)$, independently of $B$. Indeed first restrict starts to a ball of radius $(1+\log R)^H$. A minimizing site is a measurable function of the restricted column, with deterministic tie convention. Apply Track 176 Theorem 15 in duration and Track 159 Theorem 2.1 in the terminal position. Localization errors are $O_P(R^{-P})$ for each fixed required power. Derivatives of the restricted expectations cost at most powers of $R$ at every fixed order. Interpolate successive doubled restrictions as in Lemma 14. This proves the claimed separate smoothness including uniform constants.

For a nonnegative function with a bounded second derivative near an interior point the magnitude of the first derivative there is at most $C\sqrt p$ when the function is bounded by one. Test the Taylor inequality in the decreasing direction at distance proportional to $\sqrt p$. Applying this along coordinate segments gives
$$
 \sup_{|y|\le C_0/W} p(1-W^{-z},y)
 \le C_{K,C_0}\big(\pi^h(B)+W^{-2}\big).
 \tag{51}
$$
The finite-stage measure in (50) satisfies
$$
 |\nabla J_n(h)|(B)\le
 C_A(1+n)^C W^{d+\alpha}
       \sup_{|y|\le C_A/W}p(1-W^{-z},y)
 \tag{52}
$$
by the explicit cylinder formula. If $\pi^h(B)=0$, send $W$ to infinity. Otherwise take $W$ comparable to $\pi^h(B)^{-1/2}$ and $A$ sufficiently large. This gives
$$
 |\Lambda_h|(B)\le C_{K,\delta}\pi^h(B)^{1-(d+\alpha)/2-\delta}
$$
for arbitrarily small $\delta>0$. For the averaged law use instead $\sup p(t,y)\le C_{k,K}\bar\pi^h(B)^{k/(k+3)}$ on a smaller interior box. Indeed smooth with a tensor product kernel of width $l$ having moments zero through $k-1$ apart from mass one. The error by successive one-coordinate estimates is $O(l^k)$ and the smoothed value is bounded by $C l^{-3}\bar\pi^h(B)$. Optimize in $l$. In (52) take $W$ comparable to a small inverse power of $\bar\pi^h(B)$, then $k$ and $A$ large. This gives every exponent strictly below one on the averaged mass. Applying each bound to density level sets gives (48). $\square$

## 11. Removing the integrability restriction at the single winner

There is a stronger way to use the independent-block proof of Track 159 §2.3 and Track 176 §8. It upgrades the first line of (48) to **every finite $p$**. The proof needs additional information because a smooth nonnegative probability can have an isolated quadratic zero.

**Lemma 16 (relative comparison using alternative blocks).** At a fixed positive duration $t$ in a compact interval, on a spatial ball of radius at most $(1+|\log u|)^H$, denote by $m$ the law of the entire cost array. Let $m'$ be its law with a duration change and terminal shift both of magnitude at most $u$, $0<u<1/2$. For any $P_0<\infty$ there is $C$ such that for every measurable event $E$ on the array
$$
 m'(E)\le C m(E)+ C u^{P_0}.
 \tag{53}
$$
The reverse bound holds too, with the same form of constants. Constants may depend on $P_0,H$ and the compact interval. The same holds for any observation of the array, and in particular for the selected origin at a fixed terminal under a fixed price of bounded $N$, with the logarithmic aperture restriction removed from the origin experiment.

*Proof.* First change only duration from $t$ to $t+v$. Divide the **changed** duration into $k$ equal independent blocks. In each block consider the competing law obtained by shortening just this block by $v$ (lengthening if $v<0$). The comparison of each pair of block laws is on a larger polylogarithmic aperture. Its variation distance is at most $C_k u^c$ with an exponent $c>0$ independent of $k$, by Track 176 Theorem 15 or its first Hölder estimate. Integration of the derivative bound with $R=1/u$ gives for instance $c=1/2$ with constants depending on $k,H$. In the tensor product of the changed blocks, split each factor as the common part with its competitor plus a positive residual of mass at most $C_k u^c$.

The mass of the event that the product uses only residuals is at most $(C_k u^c)^k$. All remaining terms are dominated by the sum of $k$ products with **just one** factor replaced by its competitor and all the others unrestricted in their changed laws. Indeed group by the first common factor, restore all earlier factors to full mass and bound this common factor by its competitor. Apply the same restricted deterministic composition to every product. For each of the $k$ products in the sum the unrestricted result has the original duration $t$. Restricting intermediate positions in all comparisons costs $O(u^{P_0})$ by localization, with a large enough logarithmic aperture. Choose $k$ with $ck>P_0$.

For a pure terminal shift $e$, use the usual $k$ independent equal blocks and evaluate the final array at $y+e$. The competitor in any single block replaces $D(x,z)$ there by $D(x,z-e)$. On unrestricted composition this gives the original terminal argument, by translating all subsequent fields and integration variables by the same shift. The single-block variation bound follows from Track 159 Theorem 2.1, with a fixed positive exponent independent of $k$. The same product domination applies. Combine the two estimates, then interchange the roles to obtain the reverse inequality. The proof compares positive measures, so no independence after conditioning on a successful block is asserted. For a fixed price restrict starts by kinetic localization at cost $O(u^{P_0})$, and apply the same measurable selection to the compared columns. $\square$

**Theorem 17.** For the right vectors of Theorem 15, every finite $p\ge1$ satisfies
$$
 \left\|\frac{d\Lambda_h}{d\pi^h}\right\|_{L^p(\pi^h)}
 \le C_{K,p}\qquad(N(h)\le K).
 \tag{54}
$$
In fact the derivative argument applies at any fixed finite spectral depth on a sufficiently large admissible space.

*Proof.* Use (53) with $u=C_A/W$ in (52). The factor multiplying $W^{d+\alpha}$, apart from powers of the logarithm and constants, is now bounded by $\pi^h(B)+W^{-P_0}$ for arbitrary $P_0$. Take $W$ comparable to $\pi^h(B)^{-\eta}$ with $\eta>0$ small, then $A$ and $P_0$ sufficiently large. Constants that depend on the chosen depth and stencil are harmless. For zero mass send $W$ to infinity. Thus for every $\delta>0$,
$$
 |\Lambda_h|(B)\le C_{K,\delta}\pi^h(B)^{1-\delta}.
$$
Testing density levels proves (54). No comparison of $d+\alpha$ with two is now required in the derivative proof. For higher cutoffs use a section of the deep space as in §10.1 and the same base powers. The value approximation, derivative tail and comparison between different depths use no stationarity of spectral coordinates in ordinary time. $\square$

**Corollary 18 (variation derivatives have scores).** At a fixed aperture, every positive-order pure duration or terminal-translation derivative of the array law has a density in every finite $L^p$ relative to the law at the very same parameter. The same assertion holds for the origin law for $N(h)\le K$, uniformly there. In particular any fixed-aperture event of probability zero has vanishing derivatives of every order in these parameters.

*Proof.* For the $j$th derivative test the difference formula of spacing $u$ on arbitrary subevents of $E$. By (53) its absolute value is at most $C u^{-j}(m(E)+u^{P_0})$. The approximation error using a sufficiently high order stencil is $O(u^L)$ for arbitrary fixed $L$ by Track 176 Theorem 15 and Track 159 Theorem 2.1. For the origin use the localization and pure derivative bounds of §10.2. Take $u$ a sufficiently small positive power of $m(E)$ and then $L,P_0$ large. Supremizing over subevents gives the same estimate up to an absolute factor for variation on $E$. The density argument proves the claim. $\square$

This result is local in the perturbation size. It does not imply equivalence of the full laws at two fixed distinct durations, or a spatial Lebesgue density for the optimizer.

## 12. An exact transition for the derivative, with the factor $b^{-\alpha}$

We can now turn the measures into scalar observables under an ordinary stationary probability. Use the law
$$
 \nu(dh,dx)=\mu(dh)\pi^h(dx).
$$
Start with $h\sim\mu$ and expose the first slab of duration $D=1-b^{-z}$. Form $h'$ as in §9, and let $Z(u)$ be the selected first-slab origin at $u$. Independently given this experiment draw $x'\sim\pi^{h'}$. Put
$$
 x=Z(x'/b).
$$
Then $(h,x)$ and $(h',x')$ each have law $\nu$ by composition, stationarity and scaling. Denote by $\mathcal T_b$ the Markov conditional expectation of a function of $(h',x')$ given $(h,x)$. This is a one-sided observation at a prescribed **terminal** site. It has a different law from the two exterior time faces conditioned on a through winner.

**Theorem 19.** On the finite-dimensional spectral space through either Wall A cutoff, modulo constants, the map
$$
 \Phi\longmapsto s_\Phi(h,x)=\frac{d\Lambda_h^\Phi}{d\pi^h}(x)
$$
is injective into $\bigcap_{p<\infty} L^p(\nu)$, with $\mathbb E_\nu[s_\Phi\mid h]=0$. It satisfies the exact intertwining
$$
 \mathcal T_b s_\Phi=b^{-\alpha}s_{K_b\Phi}.
 \tag{55}
$$
In particular an obstruction of dimension $\Delta$ in the affine-invariant sector produces a nonzero eigenfunction with eigenvalue $b^{-(\alpha+\Delta)}$ for a common eigenvector. The scores are derivatives of scalar functions, in the precise sense of the line-integral identity
$$
 \Phi(h+g)-\Phi(h)=
 \int_0^1\int g(x)s_\Phi(h+t g,x)\,d\pi^{h+t g}(x)\,dt
 \tag{56}
$$
for bounded continuous $g$. Here use the versions at deterministic inputs from §10. In particular these integrals sum to zero around every closed polygon of bounded continuous perturbations.

*Proof.* The measure kernel is measurable by the variation limit, and measurable versions of its density can be obtained by ratios on refining finite partitions, with the usual zero conventions. To justify all stationary moments without any uniform-in-$K$ inference from (54), repeat its proof for a measurable set $B$ of pairs $(h,x)$, with sections $B_h$. In (50) the error has polynomial growth in $N$, integrable by the stationary profile bounds. In (52) dominate the finite sum of winner probabilities after integrating in $h$ by $C\nu(B)+O_P(W^{-P})$. To see this apply the product proof of (53) with the same $h$ in every comparison, restricting starts to a polylogarithmic aperture using the stationary tail bounds of *Rays*, as in Track 176 Theorem 28. Only the averaged exit probabilities are needed. Alternatively on each bounded input set use (54) directly. Optimizing as before proves every finite moment under $\nu$. The zero conditional mean follows from constant-shift invariance.

For $J_n(v)$ of §10.1 the exact identity $J_{n+1}(L v)=K_b J_n(v)$ holds. The derivative of the right side is the expected pushforward of $b^\alpha\nabla J_n(v)(h')$ under $x'\mapsto Z(x'/b)$. This follows by composing the finitely many winning sites of the terminal cylinders, as in (49). It does not use a chain rule at a nonsmooth profile with ties. Pass to the limit by (50), using the polynomial bound and (45). Thus at the level of deterministic inputs
$$
 \Lambda_h^{K_b\Phi}
 =b^\alpha\,\mathbb E\big[(Z(\cdot/b))_*\Lambda_{h'}^\Phi\big].
 \tag{57}
$$
The corresponding identity for the probability kernels omits $b^\alpha$. Taking densities gives (55). Equation (56) follows by integrating the continuous directional derivatives.

There is one point in injectivity to check. A derivative could vanish at almost every stationary input even though the stationary law has no quasi-invariance under arbitrary deterministic perturbations. The support property in Track 159 suffices here. For a fixed bounded continuous $g$, the pairing $\int g\,d\Lambda_h$ is continuous under the approximation (34) of that track with a common polynomial growth bound on the inputs. For a finite-stage term the priced minima converge at every fixed compact restriction. If the limiting optimizer is unique, one can prove convergence of its location as well. Perturb the compact price by $\pm\delta f$ for each bounded continuous $f$, use the two minimum inequalities and send $\delta$ to zero. Then remove restrictions by the common lower bound. This proves convergence of each term by bounded convergence.

In using (50) here a common **two-sided** bound is convenient. For a continuous $h$ with $N(h)<\infty$, the support approximation in Track 159 (34) gives a common lower bound only, so one further argument is necessary. For $n\ge1$ write $J_n(v)=K_b J_{n-1}(L^{-1}v)$. On inputs anchored at zero with $h(x)\ge-K(1+|x|)^a$, the intermediate state may have positive quadratic growth but can be truncated to a large radius for the terminal experiment. More explicitly, compare $\nabla J_{n+1}(v)-\nabla J_n(v)$ on this input to its value on
$$
 h_B(x)=\min\{h(x),B+(1+|x|)^a\}.
$$
For each of the finitely many terminal sites in these two terms an optimizer affected by clipping must have clipped trial cost at least $B$ plus the kinetic term and growth term minus the correction. The available trial from zero has cost controlled by the same correction bound. Thus the probability of a change is at most $C\exp(-c B^{c'})$ uniformly in $n$ and the input, by kinetic absorption and the stretched tail. Even the original minimizer cannot be at a strictly clipped site on the complementary event. The derivative formulas as signed sums of deltas give the same estimate multiplied by $C(1+n)^C b^{n(d+\alpha)}$ in variation. Take $B=(1+n)^C$ with large exponent. The clipped inputs have $N$ polynomial in $n$ uniformly at fixed $K$, so the summable difference estimate of §10.1 applies uniformly. This gives the required continuity by a uniform tail.

If the stationary score vanishes, use (34) of Track 159 from outside its exceptional set to get zero pairing at every continuous input, for each $g$. Now (56) makes the vector constant on bounded continuous inputs, and truncation with the same lower growth bound and the continuous evaluation of the slow vectors makes it constant on stationary inputs too. The embedding (33) of Track 159 proves injectivity modulo constants. $\square$

At the benchmark (55) gives the following two thresholds for the restricted derivative space.
$$
 \begin{array}{c|c|c}
 d&\alpha+d&b^{-(\alpha+d)}\\ \hline
 1&25/18&b^{-25/18}\\
 11/9&29/18&b^{-29/18}.
 \end{array}
$$
If the respective affine projection is nonzero, its invariant span contains an eigenvector and hence a score in this range. Conversely one needs to exclude only scores arising from that span. There is no spectral gap assertion for arbitrary functions in the kernel of conditional expectation given $h$. In particular the plane estimates in this report do not invoke a finite-rank assertion for the unrestricted Palm transition.

## 13. A Lipschitz estimate in total variation for the whole output window

The same scalar representation gives a further regularity statement independently of the spectral question. Use either dimension with the quantitative geometry in §7.1. In this section profiles may retain their common level. The norm on the perturbation is the ordinary uniform norm. The output observation can be any bounded Borel function of the full continuous restriction.

**Theorem 20.** Fix a positive duration and a bounded terminal ball. For two continuous inputs satisfying $|h_i(x)|\le K(1+|x|)^a$, $\alpha<a<1$, one has
$$
 \|\mathcal L(T_1h_1|_{B_1})-\mathcal L(T_1h_2|_{B_1})\|_{\rm TV}
 \le C_{K,a}\|h_1-h_2\|_\infty .
 \tag{58}
$$
The displayed normalization takes duration and radius one. The constant may depend on both before normalization. The argument applies also to starts restricted to the same fixed compact set with bounded prices. No differentiation of a Borel test is involved.

### 13.1. Two consequences of the scalar approximation

For a fixed positive slab duration let $Q$ denote its array law restricted to compact start and end balls of radii at most $n^H$, where $n$ is large and $H$ is fixed. With mesh comparable to $2^{-n}$, §7.1 gives a subprobability $Q_n$ of the form (34) **before** minimizing over the initial price. It obeys
$$
 \|Q-Q_n\|_{\rm TV}\le C_H2^{-cn},\qquad
 \left|\int [G(T h)-G(T k)]\,dQ_n\right|
 \le C_H 2^{C n}\|h-k\|_\infty \|G\|_\infty .
 \tag{59}
$$
Here $T$ uses the restricted starts, and $G$ is any bounded Borel test of the output on the end ball. Indeed translating the intercept of each component by $B_c(k)-B_c(h)$ costs the sum of the coordinate derivative variations times the sup distance. This is a finite translation inequality for bounded variation densities and does not assume uniqueness in the initial minimization. The powers $c,C$ can be taken independently of fixed $H$ by the mesh bounds in §7.1. Constants and the start of the estimates can depend on $H$. The same bounds hold for any fixed finite number of fixed positive slab durations with constants allowed to depend on those durations.

First, the unrestricted array law gives a **nearly** Lipschitz estimate on compact starts and ends. For each $\vartheta<1$ and each $\zeta>0$ the total variation change for inputs on a compact start ball of radius $R$ and observation on a fixed ball is at most
$$
 C_{\vartheta,\zeta}\exp(C_{\vartheta,\zeta}R^\zeta)
                   \|h-k\|_\infty^\vartheta .
 \tag{60}
$$
It is uniform over the sizes of the prices. To verify this, take $\lambda=\|h-k\|_\infty$ small, $n$ the integer part of $\eta\log_2(1/\lambda)$, and first suppose $R\le n^{1/\zeta}$, $R\ge2$. Split the duration into $k_0$ equal blocks, where $k_0$ is fixed below. Restrict joins to a ball of radius $n^H$ for sufficiently large $H$. The cost of this for the entire compact endpoint array is smaller than any required exponential $2^{-P n}$ by the correction and motion bounds, increasing $H$. In the product of restricted block laws write each factor as $Q_n+(Q-Q_n)$. For the term with only differences the mass in variation is at most $(C_H2^{-cn})^{k_0}$. Group all other terms by the first approximating factor, retaining full laws later. At this factor the two entering prices are at sup distance at most $\lambda$, because every earlier deterministic min-plus map is nonexpanding, including for arrays under the signed difference measures. Apply (59) and integrate the earlier absolute masses. This costs $C_{k_0,H}2^{Cn}\lambda$. Choose $\eta$ small and then $k_0$ large to get (60). The powers of $2^n$ in (59) are fixed before choosing $k_0$, since changing a fixed duration only rescales the logarithmic apertures and constants. For $R>n^{1/\zeta}$ the trivial bound gives (60) after increasing the constant. This proves the claim also for larger $\lambda$.

Second, for two successive approximations to the same compact array law, the Lipschitz constant of the output expectation against a Lipschitz test is bounded by
$$
 C_H 2^{-cn}\,{\rm Lip}(G)
 \tag{61}
$$
when using the signed difference $Q_{n+1}-Q_n$. This follows directly by min-plus nonexpansion for a fixed array and the first estimate in (59). Against a bounded test the corresponding bound is $C_H2^{C(n+1)}\|G\|_\infty$ by its second estimate. Consequently for some fixed $\vartheta<1$ sufficiently close to one and $c'>0$ the bound is
$$
 C_H2^{-c'n}\|G\|_{C^\vartheta}.
 \tag{62}
$$
Indeed approximate a function of Hölder norm one within $O(l^\vartheta)$ by a Lipschitz function of constant $O(l^{\vartheta-1})$ by infimal convolution on the sup metric. Use (61) on the approximation and (59) on its remainder with $l=2^{-Bn}$, choosing $B\vartheta>C$ and $B(1-\vartheta)<c$. Real and imaginary parts can be treated separately. These estimates work on arbitrary compact price sets in the start ball, since restriction of the minimum retains product completion. Summing (62) from a fixed sufficiently large level already proves the compact-start conclusion after splitting the experiment in half and restricting the intermediate aperture. The next step removes that restriction.

### 13.2. Removing the intermediate aperture

Fix a terminal test bounded by one. For each large dyadic $R$ write $G_R(u)$ for its expectation in the second half given intermediate price $u$, with intermediate starts restricted to $B_R$. Regard $G_R$ also as a function on larger balls by restriction. Let $u=T_{1/2}h$ with unrestricted initial price, and put $J_R(h)=\mathbb E G_R(u)$. We show that the Lipschitz constants on the specified class of $h$ of $J_{2R}-J_R$ are summable. Denote $G_{2R}-G_R$ by $G$. On $B_{2R}$ we have
$$
 \|G\|_{C^\vartheta}\le C\exp(C R^\zeta),\qquad
 |G(u)|\le C\exp(-cR^{c_1})
       \quad\text{if }\sup_{B_{2R}} |u|\le R^{3/2}.
 \tag{63}
$$
The first estimate is (60). For the second, compare the trial at zero and the kinetic price outside $B_R$ in the second half. It suffices in the second estimate to bound $u(0)$ above and $u$ everywhere below with the same threshold.

Here are details on using (59) for an unbounded start domain. At mesh $2^{-n}$ truncate the first start ball at $n^{H'}$, large enough compared with $2R$, $K$ and $n$, keeping the same end ball $B_{2R}$. Extend the notation $Q_n$ to the corresponding approximating array. For all $h$ in the class, truncation does not affect the whole output except on an event of probability at most $2^{-P n}$, uniformly in $h$, by the same-site trial and kinetic bound. For a common fixed compact set of starts use a fixed site trial instead. To prove (61) for the difference between successive levels, insert the true field on each of the two start balls for the comparison, and on the common true field the two truncated maps agree **simultaneously for all $h$ in the class** off that rare event. On the event, bound the two differences separately by nonexpansion. This proves (62) in the extended convention. The integrals against $Q_n$ converge to the required unrestricted first-slab expectation by the same coupling and (59).

Choose $n_0=\lceil R^\tau\rceil$ with $\tau>0$ small, and $\zeta<\tau$. All radii are polynomial in $n$ for $n\ge n_0$. By (62)–(63) the Lipschitz constants of the tail after $n_0$ sum to at most $C\exp(-cR^\tau)$. It remains to estimate the first term at $n_0$, where we need the small second bound in (63).

For this term choose the exterior good set in §7.1 to require existence of a realization of the deleted interval for which the representation is correct on the compact array, the scalar values lie in their prescribed typical ranges, and the true first output has
$$
 u(z)\ge -R^{3/2}/2\quad(|z|\le 2R),\qquad u(0)\le R^{3/2}/2
 \tag{64}
$$
simultaneously for the input class. The last condition is available by the kinetic lower bound with $-K(1+|x|)^a$, the zero trial and the logarithmic correction, except with probability $C_K\exp(-c R^{c_2})$. The same holds for bounded compact prices using one fixed trial. Existence can be imposed by positive conditional probability. The extra exterior discarded has probability at most the failure probability of the joint conditions on the original exterior good set. It costs $O(2^{-c n_0})$ by taking $\tau<c_2$ and using the negligible comparison errors in §7.1.

To specify the scalar ranges, in each component subtract the deterministic conditional minimum obtained with the kinetic step alone and the same two exterior prices. The absolute difference from that minimum is bounded by the supremum of the step correction on the allowed sets. In original units this is $O(2^{-n/3} n^C)$ in one dimension and $O(2^{-n\kappa}n^C)$ in the plane, off an arbitrarily small $O_P(2^{-Pn})$ error. Cut off the scalar subprobabilities smoothly at distance one from these centers, retaining the bound (59). Thus changing all scalars anywhere within their supports alters the output of the representative good realization by at most two at every site, uniformly in the initial prices. This ensures the relaxed (63) condition for both inputs and also with a fixed extra margin. In applying the translation bound to $G$, one may restrict its sup norm to the union of the possible output ranges in the two integrals. Hence the first term has Lipschitz constant at most $C2^{C n_0}\exp(-c R^{c_1})$, summable for $\tau<\min(c_1,c_2)$. The extra restriction of $Q_{n_0}$ just made is harmless in the first difference (61) since its lost mass is $O(2^{-c n_0})$. The same argument without (63)'s small factor controls one initial fixed $J_R$. Finally $J_R$ converges to the full expectation by localization. This proves (58). $\square$

## 14. Inputs, limits of the conclusions and checks for a referee

### 14.1. Which one-dimensional assertion is settled here?

The hypotheses are separated so that the prediction argument can be checked without any universality theorem. Take a planar continuum law with the symmetry and motion assumptions of Theorem 3 and the self-similar one-dimensional action and spectral inputs of Track 163 §3.1. If its stationary profile has Brownian increments, the sharp prediction statement follows by §§1–3. One only needs the zero-slope **single** invariant law. The proof of (R) in §2 supplies the coupling which an appeal to invariance alone would leave unjustified. Equation (3) and finite-dimensional separation already suffice for the upper bound. The radial path calculation is used for the finer identification. The quantitative estimate on the signed cut additionally uses the interior compatibility construction.

There are three ways to read the Brownian hypothesis in the supplied library.

* For planar undirected lattice FPP under the hypotheses of Round 14 Tracks 151–155, the relevant input for a continuum limit is precisely Track 155 Theorem 2.7, equation (2.11) at drift zero in the forward direction. Track 156 §§1.2–1.4 give the central reflection and sign conventions and discuss the separate action and transition inputs. The kinetic coefficients differ by deterministic units, harmless here.
* For the planar directed nearest-neighbor setting the corresponding input is the Property 3 assertion of Stage 2 in Round 14 Track 141 §1, under the survival and direction hypotheses there. For both lattice routes the later full transition, scaling and array-level geometry assertions are separate from Property 3. Apply the spectral conclusion only once the continuum hypotheses specified above hold. A finite-lattice prediction rate uniform in lattice scale is not asserted.
* For the abstract continuum route the input is the conclusion immediately after (1.22) of Round 14 Track 143, under its §1 hypotheses and the cited preceding steps of the continuum Brownian-profile argument. Those include its positivity and disjoint occurrence inputs, coalescence, and the geometric estimates used in the sign cancellation proof. Theorem 6 here supplies the rectangular operation on action data in the range covering one spatial dimension. It does not substitute for the sign cancellation theorem itself.

These are dependencies on earlier research reports and companion manuscripts. I have not independently certified all of their proofs. No integrable transition formula, coupled two-line invariant law, or Burke theorem is needed in this report. With the nonintegrable Brownian-profile input just specified this is a route to strict (TI) past one without exact solvability. **The stronger request to avoid using Brownian structure at any stage**, as phrased in Track 183, is still open here. The proof uses Gaussian independence on an interval and the actual bridge covariance. In particular it would be incorrect to infer Brownian increments solely from the equality of variograms. The potentially easier-to-audit conclusion requiring no profile identification is the transfer implication (32) to (33).

### 14.2. Dependency boundaries in two transverse dimensions

| Conclusion | Inputs beyond definitions and elementary probability | What remains to use it |
|---|---|---|
| (26)–(31) | *Pulses* A–C and the selection after B, *Spectrum* field, motion, marked-layer, single-layer and spectral moment estimates, confined cheap crossings as in *Delta*, Track 177 §1 and Corollary 17.2 compactness argument | Prove recovery for the first cut of (27), nonrecovery for the second, or law independence in (28) |
| Theorem 13 | Track 159 §§1, 2 and 7.1, Track 162 §§1, 7, and the quantitative exterior separation explained in §7.1 here | Prove the little-oh on signed masses at a fixed exposed site |
| (50), (54) and (55) | Same scalar construction, *Rays* tails and support approximation of Track 159, plus Track 176 Theorem 15 for duration in (53) | Exclude the indicated eigenfunctions subject to the derivative and line-integral constraints |
| (58) | Scalar construction and motion bounds alone | A fixed positive time Lipschitz estimate supplies no numerical decay exponent at large zoom by itself |

The signed stencil response, the moving graph and the derivative transition have different conditioning. In (43) the initial data are deterministic and the mark is assigned before sampling the slab. In (21) the entire local action noise outside a specified graph is observed. In (55) one observes an input and the actual site chosen by the future. None is the unrestricted two-time-face operator of Track 176 Theorems 25–27. No conclusion on bounded-window Palm finite rank follows just by changing between them.

### 14.3. An equivalent deterministic formulation of the global tests

A useful consequence of §6 is that even the averaging in the *statement* of the graph tests can be removed. Call a deterministic continuous $f:[0,1]\to\mathbb R^p$ removable for $D$ if the completed sigma field of bounded open-box actions strictly off $P_p x=f(t)$ generates the full metric on the time interval. Use every radius and no data from the graph. For a modulus $\omega$ in §6 let $\mathcal C_\omega$ consist of all deterministic paths satisfying $|f(t)-f(s)|\le C_f\omega(|t-s|)$ for some finite $C_f$. Then
$$
 \begin{aligned}
 \kappa_->1/5\quad&\Longleftrightarrow\quad
 \text{every }D\text{ admits removal of every }f\in\mathcal C_{\omega_-},\\
 \kappa_+<1/4\quad&\Longleftrightarrow\quad
 \text{each }D\text{ has some nonremovable }f\in\mathcal C_{\omega_+}.
 \end{aligned}
 \tag{65}
$$
In the second line the nonremovable path may depend on the law. For $p=2$ and $\omega_a(t)=t^{a/2}$ the supremum of parameters with some nonremovable deterministic path for $D$ is exactly the right side of (29).

*Proof.* The upper estimate of §5.2 used only the uniform offset and the modulus. For any one deterministic path integrate over bounded offset boxes. Whenever $(\omega(h)+w(h))^p/b_h$ has zero lower limit on dyadic scales, each fixed chord is measurable from the complement for almost every offset. Indeed repeat the upper estimate on its own time interval in chord units, where the modulus changes by at most a constant and the cost and width units at comparable scales are comparable by (18). Affine motion for the chord endpoints is smaller than the allowed modulus. Countably many dense chords suffice. Translation covariance of the full-field statement removes the offset as in Theorem 6. The estimates in (27) give precisely this upper test in the first forward direction and the second contrapositive direction. For the other directions, positive $V_D^\omega(0)$ gives a deterministic realization of the graph and its offset with positive conditional variance, by independence and disintegration on the countable observations. The same two arguments off the threshold prove the assertion for (29). $\square$

The two open sides of a removable moving plane carry independent confined data by the exhaustion in §4. Thus the first assertion of (65) also has a formulation by deterministic splitting of the metric noise along all such moving planes. The requirement concerns each fixed plane separately. It supplies no simultaneous assertion on an environment-dependent plane.

### 14.4. Checks that affect the powers

1. The factor $r$ in (3) after spatial integration comes from translating a **single** selected site. It does not require the chance that the entire origin map be constant on the stencil. The other factor is the bridge height $\sqrt r$.
2. In (37) the physical integral contributes $1/W$ and the derivative contributes $\sqrt W$. Consequently the cost for estimating the normalized cut observable is $\sqrt W$. In (43) there is no spatial integral, so recovering a marked mass from a derivative instead **gains** $W^{-\alpha}$.
3. At the numerical endpoints in (27), $b_h=h^{3/5}$ and $h^{1/2}$ at the respective pure powers. The sum in (26) for the first critical law is bounded by a constant times $\sum_n(1+n)^{-d\epsilon}$. For the second critical law the upper bound is $O((1+n)^{-1}+2^{-n/8})$. These opposite logarithmic choices are why the tests are strict.
4. In (53) one changes only one competing block within each product. Multiplying the overlap probabilities for all blocks while changing their durations simultaneously would compare to the wrong duration. In (57) the prefactor is $b^\alpha$ from height scaling. The conditional kernel therefore carries the inverse prefactor in (55).
5. The vanishing gradient on constants in (55) does not by itself prove injectivity modulo constants. The deterministic support approximation and summable derivative tails in §12 are needed for that step.

The central unresolved issue in 3D is quantitative. The arguments here do not decide either of the strict numerical bounds, equality of the indices, either 2+1D Wall A milestone, or bounded-window Wall B.
