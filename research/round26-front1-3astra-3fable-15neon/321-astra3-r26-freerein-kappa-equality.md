# Random shears detect the fluctuation scale in three-dimensional FPP

**Track 321 · Round 26 · Astra 3**

## Result and status

I obtain a sharp response estimate for a random change of spatial coordinates in a directed scaling limit. It shows that two different exponents in the same model would force a quantitative separation of the two shear actions. **I do not prove $\kappa_-=\kappa_+$.** The missing assertion concerns the relation between the shear actions on two different limits. All estimates below within an individual limit are unconditional given the base results specified in Section 1.

Here is the experiment. At each of a fixed number of consecutive dyadic lengths $r=2s,4s,\ldots,2^Js$, independently move each interval midpoint transversely by a centered Gaussian of standard deviation $\lambda\sqrt r/2$ per coordinate, keeping that interval’s endpoints fixed for that move. Add the linearly interpolated moves and use the exact kinetic correction. If $F$ is the passage cost over time one in a limit $D$ and $A(s)$ is the standard deviation of its time-$s$ cost, then

$$
\mathbb E (F_{\rm moved}-F)^2
 \asymp \min\left\{1,\lambda^2\frac{A(s)}s\right\}.
\tag{1}
$$

The constants are uniform even as $s$ tends to zero. At the onset of an order-one response the displacement is of order $s/\sqrt{A(s)}$. Its ratio to the transverse scale $\sqrt{sA(s)}$ is of order $\sqrt{s}/A(s)$ and tends to zero. The same estimate holds for an arbitrary finite sum of independent bands, with the **sum** of their parameters inside the minimum.

The main issue is the lower bound. Differentiating once gives the discrete kinetic energy of a geodesic. This alone gives no lower bound for a finite displacement. A small part of the spectrum could carry nearly all the derivative energy. I control the change in the gradient by comparing the second derivatives in different tent directions. When two optimal paths exchange places on an interval of length $R$, they must separate detectably at a scale close to $R$. For the convex function $|q|^2/2-F(D^q)$ of the shear coefficients, the expected second derivative in every unit direction is Lebesgue measure. Charging the change to these larger scales gives a convergent series with no loss in $s$.

One consequence concerns the whole probability space of a limit. If the two indices differ, there are random shears converging strongly to the identity on **every** $L^2$ observable of the upper-index limit, including observables of countably many independent copies. The same shears move a fixed passage time in the lower-index limit a distance bounded below in $L^2$. Thus even a measurable, nonlocal reconstruction respecting the shear actions is impossible in that direction. Section 7 quantifies the obstruction to approximate reconstruction. Section 8 constructs a stationary evolution and identifies its infinitesimal conditional covariance as a weighted length of the common geodesic segment.

## 1. Setting and inputs

Use the smooth isotropic Gaussian metric $\rho=h(f*\mathcal W)$ on $\mathbb R^3$, with the time constant normalized to one. The kernel is smooth, radial, nonnegative, compactly supported and nonzero. The response is bounded above and away from zero, is twice continuously differentiable with bounded first two derivatives, and has derivative of fixed strict sign. Write $a(n)^2=\mathbb E[(T(0,ne_1)-\mathbb E T(0,ne_1))^2]$. Work with any subsequential limit $D$ of
$$
D^n_{u,v}(x,y)=\frac{T((nu,\sqrt{na(n)}\,x),(nv,\sqrt{na(n)}\,y))-n(v-u)}{a(n)},\qquad u<v.
$$
Write

$$
K_{u,v}(x,y)=\frac{|y-x|^2}{2(v-u)},\qquad S=D-K,\qquad
A(r)^2=\mathbb E[(D_{0,r}(0,0)-\mathbb E D_{0,r}(0,0))^2],\qquad
W(r)=\sqrt{r A(r)}.
$$

I use the following base results from the question. The precise reference points in the supplied read-only tree are `lean/docs/Scaling.md`, `Directed.md`, `Indices.md` and the spatial independence and paired comparison in `papers/braids-v1/braids.tex` (the statements labeled `space` and `clone`). I list the inputs to make explicit which properties the proof needs.

* The laws are compact and closed under changing to units $r,W(r),A(r)$. We have $A(1)=1$. For fixed $0<\alpha<\beta<1/3$ and uniform constants, whenever $v\ge u>0$,

$$
c(v/u)^\alpha\le A(v)/A(u)\le C(v/u)^\beta,\qquad
\mathbb E D_{0,u}(0,0)\ge c A(u),\qquad
\|D_{0,u}(0,0)\|_{\psi_1}\le C A(u).
\tag{2}
$$

* Costs are continuous at positive durations and compose by minimization. The action $\mathcal A_D(X;I)$ of a continuous path is the supremum of the sums of successive costs over partitions of $I$. It is additive under cutting. Minimizers exist and the path for fixed endpoints is almost surely unique. The field is stationary, independent on disjoint time interiors, and $S$ is invariant in law under spatial translations varying affinely in time.
* Confined path actions in spatially separated closed regions are independent, with joint independence from the other time slabs. For the paired comparison used here, two paths with disjoint graphs on a deterministic interval, bounded positions and actions, within distance $d$ of each other uniformly, have an existence probability bounded by the corresponding probability in two independent fields, dropping disjointness and allowing the position and action bounds to increase by one and the distance by a factor two. We apply this in normalized units. Events involving paths can throughout be read in completed probability spaces, or bounded with outer probabilities using compact path sublevels.
* The sharp growth indices $\kappa_-,\kappa_+$ are the supremum of lower powers and infimum of upper powers in uniform bounds on $a(n)/a(m)$ by constant multiples of $(n/m)^p$ for all sufficiently large $n\ge m$. They are realized by limits $D_-$ and $D_+$ with $\log A_\pm(r)/\log r\to\kappa_\pm$ as $r\downarrow0$ and as $r\to\infty$. Equality of these indices implies the ordinary exponent exists.

Finite spatial range enters below through the confined action independence and disjoint occurrence comparison. Exponential integrability is used in estimates uniform over selected paths, including the summation over their possible cell lists. I give the needed version of the short-interval separation argument in Section 3, since a fixed bound on the action in record units would be insufficient here.

## 2. The shear action and the theorem

For an absolutely continuous piecewise linear displacement $u$ on $[0,1]$ vanishing at both ends, shift a path $X$ to $X+u$. The transformed field $D^u$ is specified on linearity intervals by translating the arguments of $S$ back by $u$ and adding the kinetic cost in the new coordinates. Compose across the knots. Slab independence and affine invariance preserve the law. Refining subdivisions gives $(D^u)^v=D^{u+v}$ and

$$
\mathcal A_{D^u}(X+u;I)
=\mathcal A_D(X;I)+L_u(X;I)+\frac12\int_I|u'|^2,\qquad
L_u(X;I)=\sum_{[b,c]} u'|_{(b,c)}\cdot(X_c-X_b).
\tag{3}
$$

The sum uses linearity pieces restricted to $I$. In particular no derivative of $X$ is needed.

For a dyadic interval $I$ of length $r$ let $e_I$ be its triangular tent with slopes $1/\sqrt r,-1/\sqrt r$, zero off $I$. Use both coordinate copies. These tents are orthonormal in the inner product of derivatives. Call the list at length $r$ the level $E_r$. The corresponding vector $g_r(X)$ has entries

$$
g_I(X)=\frac{2X_{\rm mid}-X_{\rm left}-X_{\rm right}}{\sqrt r}.
$$

With endpoints fixed at zero, Parseval for piecewise linear interpolation gives

$$
\sum_{r>s}|g_r(X)|^2
   = \sum_{i=1}^{1/s}\frac{|X_{is}-X_{(i-1)s}|^2}{s}.
\tag{4}
$$

All sums over lengths in this report are dyadic unless specified otherwise. For coefficients $q$ up to an arbitrary finite depth, identify $q$ with its displacement, and set $F(D)=D_{0,1}(0,0)-\mathbb E D_{0,1}(0,0)$. Then

$$
F(D^q)=\tfrac12|q|^2+\inf_X\{\mathcal A_D(X;[0,1])+q\cdot g(X)\}-\mathbb E D_{0,1}(0,0).
\tag{5}
$$

Here $g$ contains the chosen levels. The derivative at $q$ is $g(X+q)$ for an optimizer $X$ in the old coordinates whenever the optimizer is unique. This follows by testing the two minima against each other's optimizers and using compactness. In particular its law at any fixed $q$ is that of $g(X)$ at zero.

**Theorem 1.** There is an integer $J\ge1$ independent of the limit. Set $s_j=2^{-jJ}$, $j\ge1$, and $B_j=\bigcup_{s_j<r\le 2^J s_j} E_r$. Take independent standard normal coefficients $G_e$, independent of $D$, and put $U=\sum_j\lambda_j\sum_{e\in B_j}G_e e$ for any finitely supported real sequence. Then

$$
c\min(1,V)\le \mathbb E|F(D^U)-F(D)|^2\le C\min(1,V),
\qquad V=\sum_j\lambda_j^2 A(s_j)/s_j .
\tag{6}
$$

Moreover for a single band, writing $M_j=\mathbb E|g_{B_j}(X)|^2$, one has $M_j\asymp A(s_j)/s_j$ and

$$
\mathbb E|F(D^U)-F(D)|^2=\lambda_j^2 M_j(1+O(V^{1/3}))\quad (V\le1).
\tag{7}
$$

Constants in the proof may depend on the uniform inputs. The finite width $J$ permits a lower bound using the total kinetic energy without asserting that one particular grid captures a prescribed fraction of the bending.

## 3. Estimates for paths

### 3.1. Cell bounds and lists

We record details to track the uniformity needed under later changes of measure. In units $r,W(r),A(r)$ the following estimates hold uniformly. On unit durations the supremum of $|S|$ over any pair of unit spatial cubes has an exponential tail with uniform constants. On a bounded time window one has the simultaneous bound

$$
|S_{b,c}(x,y)|\le C A(l)\,[Z+\log(2/l)+\log(2+|x|+|y|)],\qquad l=c-b\le1,
\tag{8}
$$

where $Z\ge1$ has an exponential tail. In rescaled units $A(l)$ here means $A(rl)/A(r)$. Fixed larger durations cost only a fixed change of constants.

Here are derivations. For fixed times and endpoints in two cubes of side $W(l)$, shear to center both cubes at zero. For an upper bound shorten the chord at both ends by $l/16$ and connect each endpoint through successive dyadic subcube centers at time distances $2^{-i}l/16$ from that endpoint. Start with the cube center at distance $l/16$. For the lower bound extend instead and connect from outside. The sum of the kinetic costs is at most $C A(l)$, and the maximum correction on generation $i$ has exponential norm at most $C(1+i)2^{-i\alpha} A(l)$ by (2) and the number of centers. For each fixed endpoint finish the finite chain by a link from its last center. Its kinetic cost and exponential norm of its correction decay geometrically, so the link cost tends to zero almost surely. Intersect these events over a countable dense set of endpoints, then use continuity. This proves the cube assertion. For adjacent dyadic times take a union bound over levels and pairs of cubes, charging logarithms of their indices. To reach arbitrary times decompose an interval into maximal dyadic intervals, at most two per size, and use the points of its straight chord. This gives the upper estimate by composition and geometric summation. To obtain the lower estimate extend the straight chord to containing grid times of mesh comparable to $l$ and bound the whole extended chord from below. For this purpose include grid chords of one to eight steps in the same union bound. The two outer connections use the upper estimate and all kinetic terms cancel. In passing to arbitrary times for the upper estimate one can first use finite dyadic endpoints and then continuity at positive durations.

We also use that unit-duration costs on compact endpoint boxes have a spatial Hölder modulus with a random coefficient of exponential tail, allowing a logarithmic dependence on the box radius. For clarity, splitting off a time $h$ at the start, (8) and the quadratic excess show the optimizing point is within $C\sqrt{h[Z+\log(2+B)]}$ of its interpolated position for endpoints of norm at most $B$. The logarithm of the unknown point is absorbed by the quadratic term. Testing this same point with the start moved by $d\le1/4$ costs at most

$$
C\big[d(B+\sqrt{[Z+\log(2+B)]/h})+d^2/h+
          h^\alpha(Z+\log(2+B)+|\log h|)\big].
$$

Take $h=d$ and exchange the starts. The other end follows by cutting there. This also proves a modulus with a polynomial dependence on $B$, sufficient below.

For $m$ successive steps of unit duration use unit cubes $i_k\in\mathbb Z^2$ and let $V_0=\sum |i_k-i_{k-1}|^2$. The cost of each step is bounded below by $c|i_k-i_{k-1}|^2-C-U_k(i_{k-1},i_k)$, where the $U_k$ are nonnegative with a uniform exponential moment and independent over steps for any deterministic list. For a fixed starting cube, except with probability $C e^{-c(m+b)}$,

$$
\sum U_k\le cV_0/2+C(m+b)
\tag{9}
$$

simultaneously over all lists. Indeed exponentiate with a small positive parameter, sum the resulting Gaussian weights over increments and choose $C$ large. This bounds the sum of absolute step actions and $V_0$ by $C(m+b)$ plus a constant times the positive part of the total action. It also bounds the sum of squared actual increments. These assertions are unchanged for step lengths between one and four.

There are at most $\exp(Cm)$ lists from one starting cube with $V_0\le C' m$, by summing $\exp(C'm-V_0)$. For any fixed fraction $p>0$, a test using only one step and the starting cube, with sufficiently small failure probability, fails on fewer than $pm$ steps of **every** such list except with probability $C e^{-cm}$. Sum over lists and subsets of steps, using independence. In particular for paths of total action at most $m$, on all but $pm$ steps both the absolute step action and the distance of the entire piece from its starting cube are bounded by a fixed constant. First use (9) to bound most jumps and absolute step actions, then use (8) at a possible exit from a large ball about the starting cube. The kinetic cost of the exit grows quadratically while the correction bound grows logarithmically. The argument allows polynomially many initial cubes.

### 3.2. Energy from below and integrability of the bending

Let $X$ be the geodesic from zero to zero in time one. Uniformly for $s=1/N$ sufficiently small,

$$
c N A(s)\le \mathbb E\sum_{k=1}^N |X_{ks}-X_{(k-1)s}|^2/s\le C N A(s).
\tag{10}
$$

The upper bound follows from (9) in $s$-units, since the total action divided by $A(s)$ has exponential norm $O(N^\beta)$. For the lower bound work in those same units. Choose a small fixed cube size $d$. For each pair of adjacent or identical $d$-cubes the infimum of the unit cost has mean at least a fixed $c_0>0$ by (2) and the spatial modulus. For arbitrary pairs the infimum is bounded below by the negative of a variable with uniform exponential moment. All these estimates are uniform over translations.

If the sum of squared increments is at most $\epsilon N$, the total length of the list of increments is at most $\sqrt\epsilon N$. A uniformly shifted grid of mesh $d$ gives an expected total $\ell^1$ variation of its integer labels at most $C\sqrt\epsilon N/d$. To make the grid deterministic up to finitely many choices, use the $L^2$ shifts with coordinates in $\{0,d/L,\ldots,(L-1)d/L\}$, where $L$ is a fixed large integer. The mean bound increases by at most $2N/L$ by counting crossed boundaries. Hence for one grid the variation is $\le\eta N$, with $\eta$ as small as desired. For a fixed such list the step infima are independent. Using a small negative Laplace parameter, their sum is below $c_0N/4$ with probability at most $e^{-cN}$, since at most $\eta N$ labels change. The number of lists is at most $L^2\exp(o_\eta(1)N)$ up to a fixed factor, where $o_\eta(1)\to0$ as $\eta\downarrow0$. This follows by weighting each unit of variation by $e^{-b}$ and taking $b=\log(1/\eta)$. The geodesic has cost $O(N^\beta)$ in exponential norm, proving (10).

This reasoning also supplies a uniform fast crossing fact used below. If $D_{0,1}(0,0)\ge-H$ almost surely for one law, independent concatenation of $N$ equal steps implies $D_{0,1/N}(0,0)\ge-H/N$ almost surely. By symmetry and continuity the lower bound holds simultaneously for the corrected sheet of each such step. Thus the geodesic kinetic sum in (10) is at most $2(D_{0,1}(0,0)+H)$, a contradiction for large $N$. Compactness and the open event of a cost strictly below $-H$ now give a common positive probability for each fixed $H$.

We need the stronger upper estimate

$$
\mathbb E\sum_{I:\,|I|=r}|g_I(X)|^4\le C r^{-1} A(r)^2 .
\tag{11}
$$

In $r$-units, midpoint optimization against the straight midpoint bounds $|g_I|^2/A(r)$ by a constant times the sum of three local absolute correction suprema, indexed by the endpoint, midpoint and straight-midpoint cubes. The straight-midpoint cube lies in a fixed list given the endpoint cubes. Each deterministic triple therefore has tail $C e^{-cu}$ at level $u$ for this upper bound. With $n=1/r$, the total variation of all half-step cube labels along the geodesic is at most $Cn$ except with probability $C e^{-c n^{1-\beta}}$ by (9) and the total cost bound. Its moments of any fixed order $p$ are $O_p(n^p)$ by the same estimate, so the exceptional event contributes a bounded amount to (11) in normalized units.

On the variation event, $k$ marked intervals can be specified by their indices and their ordered triples of cube labels starting from the origin. There are at most $(Cn/k)^{Ck}$ possibilities, by distributing $Cn$ units of integer variation among $O(k)$ coordinates and choosing signs. The probability for a fixed choice is at most $(C e^{-cu})^k$ by independence. Summation gives expected number of marks at most $C n e^{-c'u}$ on the variation event. Indeed above $k_0=C n e^{-c'u}$ the union bound is at most $e^{-cuk/2}$ for large $u$ and sufficiently small $c'$, also when $k_0<1$. Integrate against $2u\,du$ to obtain (11).

By (4), (10) and (2) one may choose $J$ so large that the kinetic energy on mesh $2^Js$ has expectation at most half the lower bound in (10) on mesh $s$, for $s=s_j$. The upper bound in (10) holds with enlarged constant also for larger meshes. This proves the claimed bounds on $M_j$.

### 3.3. Separation of disjoint paths

Here is the form of separation used in the proof. In normalized units, on a fixed unit interval, for fixed position and action bounds $B,H$ and any $p<\infty$,

$$
\mathbb P\{\text{two disjoint paths within the bounds have }\|X-Y\|_\infty\le d\}
\le C_{B,H,p} d^p .
\tag{12}
$$

For precision, we give the exchange argument behind the affine coincidence estimate of *Braids*, using only (2) and the listed inputs so that the estimate applies at every variance-normalized scale.

First consider two independent fields. On a time block of length three and for a fixed ball of radius $B_0$, there is a finite list of choices of time subintervals on which to interchange the fields. With probability at least $1-\nu$ some choice makes the first field's minimum between **any** two endpoints in the ball at least one cheaper than every path in the new first field staying within the ball enlarged by one. The list depends only on $B_0,\nu$ and the uniform constants.

To see this, choose a large distant ball disjoint from the enlarged ball. In its inner half on the middle unit of time, select a confined path in the first field from its center to itself of cost bounded by a constant. This succeeds with probability arbitrarily close to one by (8), taking the radius first and the center second. Use only confined data for this selection. One may minimize on compact action sublevels, choosing by successive minimization of distances to a countable dense list in path space. With high probability the two outer unit connections between all given endpoints and the distant center cost at most $C_1$ each. All paths confined to the enlarged original ball have cost at least $-C_1$ with high probability. The latter bound remains valid for the recombined field when the exchange choice uses only the distant confined data, by spatial independence and the unchanged law under each fixed exchange.

Divide the middle unit into $m$ equal steps. By (9), in the corresponding smaller units at least half the steps of the selected path have bounded absolute action and bounded kinetic cost, with failure probability tending to zero. Here the selected total cost is bounded above by $O(m^\beta)$. Conditional on the first field, on each such step there is a common positive chance that the second field connects the same endpoints one smaller unit more cheaply within the distant ball. Use the fast crossing fact after (10), and the exit bound from (8) since the margin in smaller spatial units tends to infinity. The tests are independent. Exchanging on successes improves the distant route by at least $c m A(1/m)$ with high probability. This diverges. Choose $m$ large enough to beat the outer connections and the confined lower bound, and list all subsets of the $m$ steps. The failure probabilities above can each be taken below $\nu/6$.

Now divide the original unit interval into $n$ blocks of length $3z$ with $z=1/(3n)$. Use $z$-units on the blocks. The action bound becomes $O(n^\beta)$ and there are polynomially many starting cubes. By the list estimate in Section 3.1 the first path stays within $B_0$ of its block starting cube center on at least $7n/8$ blocks for a fixed large $B_0$, except with exponentially small probability. Use the exchange list there with $\nu$ sufficiently small for the same counting estimate. Refine the subdivision of each block, respecting all exchange cuts, so finely that with high probability all minimizing connections between nodes in the ball on any substep stay in the enlarged ball, in either field. Indeed exiting costs a kinetic excess at least $c/l$ for substep length $l$ by the midpoint excess formula at the exit, and (8) controls the corrections. A union bound over a fixed fine subdivision suffices. Apply the counting estimate to this test too. Thus on at least half the blocks some exchange choice improves by one on the first path's **new node sum**, since the node connections stay confined.

Select a witnessing pair before independently choosing a uniform list element on each block. With conditional probability $1-C e^{-cn}$ a fixed positive fraction of the improvements occurs. On every exchanged substep the sum of the two node costs changes by at most $C n^C(d/W(z))^{\alpha/2}$ in $z$-units, except with probability smaller than any power of $1/n$. This follows from the spatial modulus after (8) on the polynomially growing endpoint box, allowing its random coefficients to be at most $n$ and using the fixed finite subdivision. Choose $n=\lfloor d^{-b}\rfloor$ with $b>0$ sufficiently small. The error per block is then $o(1)$. The new two minimum costs sum to at most $2H-c n A(z)$ in original units. The independent random exchanges preserve the joint law, so (8) on the original endpoint box bounds this probability by less than any power of $d$. This proves the independent version. Apply the paired comparison to get (12).

We will use (12) also with growing bounds. On a unit interval, for $z\ge2$ and both position and action bounds at most $z$, there is an absolute $b_0$ such that the probability of disjoint paths staying within $z^{-b_0}$ is at most $C_p z^{-p}$ for every $p$. Divide into $m=\lceil z^{b_1}\rceil$ steps with $b_1(1-\beta)>1$. In smaller units the two total action bounds are at most $m$ for large $z$. With exponentially small exception both paths have bounded absolute step action and stay in a fixed ball about the first starting cube on some common step, by Section 3.1 and their closeness. The possible centers and steps are polynomial in $z$. Apply (12) on that step, choosing $b_0$ large enough that $z^{-b_0}/W(1/m)\le z^{-1}$. This proves the extension.

## 4. Bounds that survive a change of shear

Fix $\delta>0$ small enough that $16\delta<1/2-\beta$ and $\delta<1/32$. The following random constant will be used at points sampled by a second derivative measure, which can be singular. This is the reason for requiring uniformity under an extra shear.

**Lemma 2.** There is $K_*(D)\ge 2$ with the following properties. Use paths in the **old** coordinates optimizing (5) at any finite tent vector satisfying

$$
\|q\|_*=\sum_e |q_e|/\sqrt{A(|I_e|)}\le1 .
\tag{13}
$$

Two paths in the assertions may optimize at different such vectors. Write $k=K_*(D)$.

1. For $|v-u|\le R\le1$, $|X_v-X_u|\le k R^{-\delta} W(R)$.
2. On any interval of length at least $R/4$ on which two paths are disjoint, their distance somewhere is at least $k^{-1} R^\delta W(R)$.
3. For any dyadic $r\le R$ and any interval of length $R$, the sum of $|g_I(X)|^2$ over length-$r$ tents meeting it is at most $k R^{-\delta}(R/r)A(r)$.

One may take $R$ dyadic. There is a random $K_0(D)$ of uniformly bounded moments of all finite orders such that $K_*(D^{t e})\le K_0(D)$ for every single tent coordinate $e$ and $0\le t\le\sqrt{A(|I_e|)}$.

**Proof.** First work in $D$ with weighted norm (13) at most two. We justify the bounds uniformly over this entire set. On an interval of length $l$ subtract the chord between the two path endpoints. For a single tent functional restricted to this interval, its value on the residual is bounded by the square root of twice the discrete kinetic excess on the partition by its at most three internal knots. This is Cauchy–Schwarz and $\int |e'|^2=1$. The partition cost is bounded by the path action. By (8) the excess is therefore at most

$$
\mathcal A_D(X;I)-K_I(X_{\rm left},X_{\rm right})+
  C A(l)[Z+\log(2/l)+\log(2+B)],
\tag{14}
$$

where $B$ bounds the path positions, and $K_I$ denotes the endpoint kinetic cost. In this display and below one uses $\sup_{h\le l} A(h)\log(2/h)\le C A(l)\log(2/l)$.

On the full interval, testing against an ordinary geodesic and using (14) first gives a uniform polynomial-in-$Z$ bound on the action and on $B$. Indeed the two-step kinetic lower bound at a farthest point gives $c B^2-C(Z+\log(2+B))$ for the action, while optimality bounds it above by $C(Z+\log(2+B))$ plus $C$ times the square root of (14). The ordinary geodesic has the same bounds directly from (8).

For short intervals the weights in (13) are essential. For a restriction to length $l$, the weighted Cauchy–Schwarz factor is at most
$$
C\sup_{r\le1}\sqrt{A(r)}\min(1,\sqrt{l/r})\le C'\sqrt{A(l)}
$$
by (2). Test the tilted optimum on the interval against the ordinary geodesic with its endpoints. Both paths have positions bounded by a polynomial in $Z$ by the exit estimate, including the comparison path since its endpoints are bounded. The chord terms cancel. With $E$ the expression in (14) using a sufficiently large constant, we obtain
$$
E\le C A(l)[Z+\log(2/l)]+C\sqrt{A(l)}\sqrt E .
$$
Thus the action above kinetic cost and every two-step kinetic excess are bounded above by $C A(l)[Z+\log(2/l)]$. The midpoint deviation is at most $C W(l)\sqrt{Z+\log(2/l)}$. Telescoping the slopes of successive dyadic chords starting from the zero chord gives the modulus in assertion 1, even with a logarithmic loss in place of $R^{-\delta}$. Indeed $W(r)/r$ increases at least geometrically up to constants towards smaller scales by (2). Arbitrary increments follow by dyadic decomposition. Consequently absolute subinterval actions are bounded by $C A(l)[Z+\log(2/l)]$ after increasing the random constant polynomially.

For assertion 3 cover the relevant tents by a bounded number of dyadic length-$R$ intervals. Use (9) on their half-$r$ steps in half-$r$ units, including all possible starting cubes. Charging $C\log(2/r)+C\log(2+|i_0|)$ in $b$ and summing over grids and labels yields a simultaneous bound with an additional random constant of exponential tail. The normalized action upper bound is at most $C(R/r)^\beta[Z+\log(2/R)]$. Use $\log(2/r)\le C(R/r)\log(2/R)$ and (4) or the half-step formula to conclude.

For assertion 2 take a dyadic subinterval of length comparable to $R$ strictly inside the disjoint interval. Translate by a spatial mesh point near the first path's start and use the units of the subinterval. If the two paths remain close, their positions relative to this point and their actions are bounded by a polynomial in $Z+\log(2/R)$. In the growing-bound version of (12) take $z=L R^{-\epsilon}$ up to a constant, where $b_0\epsilon<\delta$. Outside an event of probability $C_p L^{-p}$ these bounds suffice simultaneously for all $R$, increasing the exponent on $L$ in the preliminary tail estimate if necessary. The number of subintervals and possible spatial mesh points in the bounded region is polynomial in $L$ and $1/R$. Sum the estimates with arbitrarily large $p$ to obtain assertion 2 with a random multiplier having all moments.

Finally a further shear of one coordinate as in the weighted last assertion translates both paths by the same tent and increases the allowed weighted norm to two. The translation has increment at most $C\sqrt{A(r)}\min(\sqrt r,R/\sqrt r)\le C W(R)$, and adds just one coordinate to the bending vector. Separation of the two paths is unchanged. Taking $K_*$ to be the least integer satisfying the three bounds for the weighted neighborhood proves the claim. Measurability can be taken in the universal completion by exhaustion over finite depths, bounded parameter boxes, compact path sublevels and positive disjointness distances. $\square$

## 5. A second derivative estimate uniform in the number of tents

Use all tent coordinates down to a mesh $h$ (the smallest tent has length $2h$). Write $f(q)=F(D^q)$ and
$$
H=\nabla^2\big(\tfrac12|q|^2-f(q)\big).
$$
This is a positive semidefinite matrix of locally finite measures by convexity. For a coordinate $i$ and a set of columns $E$, let $|H_{i,E}|$ denote the Euclidean total variation of the row restricted to these columns. A stationary measure's intensity below means its expected mass per unit Lebesgue volume. The law of $f$ is stationary, so $\mathbb E H$ is the identity times Lebesgue measure by testing against smooth compactly supported functions. In particular every diagonal intensity is one.

**Proposition 3.** For a fixed level $E_s$ we have
$$
\limsup_{h\downarrow0}\ \sum_{i\in E_s}
  \text{intensity of } |H_{i,E_s}|
   \le C s^{-3/2} A(s).
\tag{15}
$$

The dimension of the larger matrix is auxiliary. The estimate involves only translations in $E_s$. Extra coordinates allow us to distinguish optimizers that happen to have identical values at a few observation times.

### 5.1. Integrating a path bound against the second derivative

Mark the measure at $q$ by $K_*(D^q)$. For any $p\ge0$ and coordinate $e$ of length $r$,
$$
\text{intensity of } K_*(D^q)^p H_{ee}(dq)\le C_p r^{-\delta}.
\tag{16}
$$
In fact disintegrate $H_{ee}$ along lines parallel to $e$ by the one-dimensional second derivative formula and Fubini. On a segment of length $b=\sqrt{A(r)}$, the mark is bounded by $K_0$ of the field at the beginning of the segment. The total mass of the second derivative on its interior is bounded by $b$ plus the oscillation of the one-sided slopes of $f$. After recentering (5), these slopes are $t+g_e(X)$ with $X$ a minimizing path in the old coordinates. The bound follows from the one-sided variational formula, obtained by taking optimizer subsequences. Assertion 1 of Lemma 2 bounds $|g_e(X)|$ by $C K_0 r^{-\delta} b$ throughout. Divide by $b$, use the moments of $K_0$ and stationarity, and integrate the transverse variables. This argument also handles atoms in the one-dimensional derivative. Fixed segment endpoints have zero expected mass.

### 5.2. The directions carried by ties

We give details about the possible singular part of $H$. For a locally finite convex function $P$ on a finite-dimensional open space, the trace $\nu$ of its distributional Hessian satisfies $\nu(B(x,l))\le C l^{d-1}$ locally, by testing with a cutoff and using the local gradient bound. The matrix density relative to $\nu$ is positive semidefinite of trace one. At $\nu$-almost every point with more than one subgradient, the subgradient set is a segment and the density is the orthogonal projection onto its direction.

Here is a proof of the last assertion. The set where the subgradients contain $k+1$ affinely independent points is covered by countably many Lipschitz graphs of codimension $k$, for $k=1,2$. Group points by $k+1$ small rational balls met by their subgradients. Choose the balls so small that their center differences from the first span a $k$-plane with smallest singular value more than ten times the sum of the radii. For two points of a group, monotonicity of subgradients in both orders bounds the scalar products of their difference with each center difference by the sum of the two radii times the distance. Thus projection on the perpendicular plane has Lipschitz inverse on the group. Bounded parts admit coverings by $O(l^{-(d-k)})$ balls of radius $l$, so $k=2$ has zero trace measure. For $k=1$ the graph is locally of finite $(d-1)$-dimensional measure. At a point whose subgradient set is a segment in direction $v$, the oscillation of subgradients in any direction $w\perp v$ tends to zero on shrinking balls by local boundedness and closedness of the graph of the subdifferential. Testing the $ww$ derivative against a cutoff after subtracting the common slope gives $o(l^{d-1})$. To make the varying direction precise, the matrix density relative to $\nu$ has Lebesgue differentiation points for $\nu$-almost every center, simultaneously for its finitely many entries. On each graph $\limsup_{l\downarrow0}\nu(B(x,l))/l^{d-1}>0$ at $\nu$-almost every center, since the subset with upper density zero has zero mass by the same graph coverings, first imposing a uniform small-radius bound. Along a subsequence realizing positive density the $ww$ estimate makes the matrix vanish on $v^\perp$. This proves the assertion, including dimension one directly.

Apply this to $P=|q|^2/2-f$. At a point $q$ we can reset the origin of coefficients, using $D^q$ and paths in that field. The subgradient set, up to translation and sign, is the convex hull of $g(X)$ for optimizing paths. Indeed compactness gives the one-sided derivative in every direction as the extremum over the active paths. Compactness here also follows from (8), (13)–(14) on a neighborhood after recentering. At a segment point select paths $X,Y$ realizing its ends and put $j=g(X)-g(Y)$. Then
$$
H(dq)=\frac{jj^{\mathsf T}}{|j|^2}\,\nu(dq)
\tag{17}
$$
on this part. The mesh values of $X-Y$ determine $j$ and conversely by (4). All nonzero mesh differences are in one connected component of $\{t:X_t\ne Y_t\}$. Otherwise splice at a meeting between two such differences. The spliced path is optimal and its mesh difference is not collinear with the original difference, contradicting the segment property. This reasoning allows arbitrary additional excursions invisible on the mesh.

### 5.3. Points with a single subgradient

At these points all optimizers agree on the mesh. Fix a bound $K_*(D^q)\le k$ and fix $s$. For $h$ sufficiently small depending only on $k,s$, the entries of $H$ between two length-$s$ tents separated by at least $s$ vanish locally at such a point.

Indeed at the center all optimizers are within $2k h^{-\delta} W(h)$ of each other uniformly, up to a fixed factor from adjacent mesh cells. By compactness, optimizers for nearby parameters, pulled back to the center's coordinates, are uniformly close to this set. Choose $h$ so the distance between any two such paths is smaller than the separation threshold of Lemma 2 on an interval in the space between the tents. They meet there. All nearby parameters can be restricted to the weighted neighborhood (13), since the auxiliary dimension is finite. For any small rectangle of parameters varying the two tent coefficients, splice the minimizing paths at opposite corners at such a meeting. This gives competitors at the other two corners with the same sum of tilted actions. Splice also in the reverse direction to get equality. The quadratic term has zero mixed difference. Hence the mixed distributional derivative vanishes on a neighborhood. Second countability gives a countable subcover of the union, so there is no exceptional set depending on the point.

For the resulting matrix of bounded row width on this part, the sum of the row norms is bounded by a constant times its level trace, using $|H_{ij}|\le(H_{ii}+H_{jj})/2$ for the densities. The expected mass per unit volume from this bound is $O(s^{-1})$. The same bound holds at segment points where the excursion carrying the mesh differences has length below $s$, since only a bounded number of level-$s$ tents can contribute. On the part where the mark exceeds any fixed cutoff $k$, the general bound by $\sqrt{2/s}$ times the level trace and (16) gives at most $C_p s^{-3/2-\delta} k^{-p}$ in intensity. We can therefore first pass to fine auxiliary meshes for fixed $s,k$ and then let the cutoff grow.

### 5.4. Charging a long excursion to a coarser observation

It remains to estimate (17) for a carrying excursion of length in $(R/2,R]$, $R\ge s$. Group marks in dyadic ranges $[k/2,k]$. Constants in what follows are independent of the cutoff imposed above. Lemma 2 and the support of the mesh differences imply
$$
\#\{i\in E_s:j_i\ne0\}\le C R/s,\qquad
|j_{E_s}|^2\le C k R^{-\delta}(R/s) A(s).
\tag{18}
$$

In the middle of the excursion the paths have distance at least $k^{-1} R^\delta W(R)$ somewhere, by Lemma 2. Take a dyadic mesh
$$
l\asymp c_1 k^{-6} R^{1+8\delta}
$$
with $c_1$ small. The modulus in Lemma 2 gives $2k l^{-\delta} W(l)\le (2k)^{-1}R^\delta W(R)$ by (2), since $W(l)/W(R)\le C(l/R)^{1/2}$ and $\delta<1/32$. For $h\le l$ there is thus a detectable mesh difference on the $l$-grid, in the carrying excursion. Interpolate the differences on this grid. They vanish outside an interval of length at most $R+2l$, and they vanish at times zero and one. Their squared derivative integral is at least the squared detected height divided by $R+2l$. By (4), for the coordinate set $C_l$ of all tents of length greater than $l$,
$$
|j_{C_l}|^2\ge c k^{-2} R^{2\delta} A(R).
\tag{19}
$$

For a rank-one matrix (17) the sum of the level row norms is $|j_{E_s}|_1 |j_{E_s}|/|j|^2$ times the trace measure. Equations (18) and (19) bound this measure on the indicated part by
$$
C k^3 R^{-3\delta}(R/s)^{3/2}\frac{A(s)}{A(R)}
   \sum_{e\in C_l} H_{ee}.
\tag{20}
$$
This is a pathwise domination. If desired one can sum the right sides over possible $R$ without making a measurable selection of the pair. Keep the mark restriction. By (16) the trace on the right restricted to this mark range has intensity at most $C_p k^{-p} l^{-1-\delta}$. Sum over $k$ with $p$ large. Since $(1+8\delta)(1+\delta)+3\delta\le1+13\delta$, the resulting sum over $R$ is bounded by
$$
C s^{-3/2} A(s)\sum_{R\ge s} \frac{R^{1/2-13\delta}}{A(R)}
 \le C' s^{-3/2} A(s).
$$
Here $A(R)\ge c R^\beta$ and $1/2-13\delta>\beta$. For fixed $s$ and bounded marks we needed only finitely many auxiliary mesh requirements. Since $s^{-1}\le C s^{-3/2}A(s)$, removing the cutoff as in Section 5.3 proves (15). $\square$

## 6. From a derivative estimate to an order-one response

Fix a band $B=B_j$ and write $s=s_j$. The proof of (15) gives the same bound on the sum of the row norms with both indices in $B$, with a constant depending on $J$. Indeed the number of neighboring tents per row in Section 5.3 is now $O_J(1)$ for distances below $s$. For longer excursions sum (18) over the bounded set of lengths. If a length exceeds $R$, use assertion 3 of Lemma 2 at that length, which is at most $2^J R$. Both bounds in (18) change by bounded factors. The coarse observation (19) is unchanged.

Let $G$ be a vector of independent standard normals in $B$ and $Z_B(D)=g_B(X)$. Then
$$
\mathbb E\sum_{i\in B}|Z_i(D^{tG})-Z_i(D)|
 \le C |t| s^{-3/2} A(s).
\tag{21}
$$

To prove this, convolve $f$ in the full auxiliary parameter space with a smooth compactly supported probability density. Its gradient increment is the integral of the smoothed Hessian applied to $tG$ along the segment. At each point of the segment, conditional on $G$, stationarity replaces the smoothed Hessian in law by that at zero. Averaging the absolute scalar product of a row with $G$ therefore costs only $\sqrt{2/\pi}$ times the Euclidean row norm. The expected smoothed row norm is bounded by the intensity of its variation, plus the identity contribution. Let the mollifier shrink. Differentiability at both ends holds almost surely by fixed-trip uniqueness and conditioning on $G$, and gradients of a mollified convex function converge at differentiability points. Apply Fatou and then let the auxiliary mesh shrink. This proves (21) without any factor growing as the square root of the band dimension.

Interpolate (21) with (11), using the unchanged law of the shifted field, to obtain
$$
\mathbb E |Z_B(D^{tG})-Z_B(D)|^2
 \le C\frac{A(s)}s
         \left(|t|\sqrt{A(s)/s}\right)^{2/3}.
\tag{22}
$$
Indeed on the product of probability and counting measure we use $\int |u|^2\le(\int |u|)^{2/3}(\int |u|^4)^{1/3}$.

For clarity, let $\mu_D$ be the probability spectral measure of $F$ for the commuting tent translations. On any finite list of directions this means
$$
\mathbb E F(D) F(D^q)=\int \cos(q\cdot\xi)\,d\mu_D(\xi).
\tag{23}
$$
The covariance is continuous by (5), compactness and uniform integrability, positive definite by stationarity, and equals one at the origin. The finite-dimensional Bochner theorem and consistency give the measure on the countable coordinate product. All uses of (23) up to Section 7 take place on a finite list. Differentiation along one coordinate is valid in $L^2$. The chord of $f$ at zero is bounded between the two one-sided tangent estimates at its ends with the quadratic correction, and the gradients there have the uniform fourth moments (11) for this fixed level. Thus the almost sure derivative converges also in the difference-quotient $L^2$ sense. Taking difference quotients in (23) first gives finiteness of the second spectral moments by Fatou, and then equality by dominated convergence. In particular with $Y_B=|\xi_B|^2$,
$$
\int Y_B\,d\mu_D=M_j,\qquad
2\int Y_B(1-e^{-t^2 Y_B/2})\,d\mu_D
  =\mathbb E |Z_B(D^{tG})-Z_B(D)|^2.
\tag{24}
$$

Write $b_j=A(s_j)/s_j$. Equations (22)–(24) imply the uniform integrability estimate
$$
\int_{\{Y_B>L b_j\}}Y_B\,d\mu_D\le C b_j L^{-1/3},\qquad L\ge1 .
\tag{25}
$$
Take $t^2=1/(L b_j)$. Since $M_j\asymp b_j$, it follows that for some $c,C>0$,
$$
\mu_D\{c b_j\le Y_B\le C b_j\}\ge c .
\tag{26}
$$
This is where control of the singular second derivatives matters. A lower bound for $M_j$ alone would allow the probability in (26) to vanish.

Averaging (23) under the Gaussian law gives
$$
\mathbb E|F(D^U)-F(D)|^2
 = 2\int\left(1-\exp\left(-\tfrac12\sum_j\lambda_j^2 Y_{B_j}\right)\right)d\mu_D.
\tag{27}
$$
For one band integrate (24) in $t^2$ and use (22) to get (7). For the general lower bound suppose $V>0$. Set $p_j=\lambda_j^2 b_j/V$ and write the exponent in (27) as $-(V/2)\sum p_j Y_{B_j}/b_j$. By concavity of $x\mapsto1-e^{-Vx/2}$ the right side is at least the $p_j$-weighted mean of the single-band responses at squared coefficients $V/b_j$. Apply (26). The upper bound follows from the first moments and boundedness. This proves Theorem 1. $\square$

## 7. A comparison principle for distinct limits

### 7.1. Strong continuity on the entire field

On the probability space generated by the field in the time slab $[0,1]$, let $U_D(q)Y=Y(D^q)$ denote the shear action on $L^2$. This uses the same deterministic tent displacements for every limit. For a sequence of finite independent Gaussian experiments indexed by $n$, put
$$
V_D(n)=\sum_j \lambda_{n,j}^2 A_D(s_j)/s_j .
$$

**Corollary 4.** For every limit $D$ the following are equivalent.

* $V_D(n)\to0$.
* $\mathbb E_G\|U_D(q_n)Y-Y\|_2^2\to0$ for every $Y\in L^2$.
* The same convergence holds for $Y=F$.

The implication from the first assertion to the second holds also for the diagonal action on countably many independent copies with any independent auxiliary randomness fixed by the action.

**Proof.** Necessity is (6). For sufficiency start with a fixed trip having dyadic time endpoints and fixed spatial endpoints. At sufficiently fine levels every tent is supported inside or outside its time interval. Inside, the directional derivative is its tent bending, since the displacement fixes the trip endpoints. After the affine change of frame for the trip, the affine part contributes zero. The expected sum of squares in band $j$ is at most $C_{\rm trip} b_j$ by (9) on the trip with half-step mesh, or by subdividing its grid into successive half-steps in those units. The expected endpoint cost in those units is $O_{\rm trip}(1/A(s_j))=O_{\rm trip}(1/s_j)$. Thus (23)–(27) applied to the centered trip give convergence for the fine levels. The finitely many coarse coefficients tend to zero in probability, and continuity of the shifted costs follows by splitting at their knots, translating the endpoints and using coercivity of the intermediate minimization. The unchanged marginals give $L^2$ convergence. The two effects combine by stationarity. Bounded Lipschitz functions of finitely many such trips are dense in $L^2$ by continuity of the field and the countable generation of its sigma field. Approximation by these functions and unitarity finish the proof. The same proof works on cylinder functions of the product. $\square$

In particular, for a shear series with independent Gaussian coefficients of common standard deviation $\lambda_j$ in band $j$, the partially transformed passage times are Cauchy in $L^2$ exactly when $\sum_j\lambda_j^2 b_j<\infty$. The difference of two partial transforms has the law of the intervening shear acting on a fresh field, by stationarity. In the summable case the assertion extends to every $L^2$ observable. For $\lambda_j^2=s_j^{1-\theta}$ and $A_D(r)=r^{\kappa+o(1)}$ at zero, the criterion holds for $\theta<\kappa$ and fails for $\theta>\kappa$. No conclusion at equality is needed.

### 7.2. An order on the scale functions

Suppose $P,Q$ are two variance-normalized limits. If the single passage variable $F_P$ can be obtained arbitrarily closely in $L^2$ by observations of copies of $Q$ through a shear-equivariant coupling, then
$$
A_P(r)\le C_{P,Q} A_Q(r),\qquad 0<r\le1.
\tag{28}
$$

Here is a precise weak hypothesis, which also allows the coupling to depend on the accuracy. There exists a joint law of $P$ and countably many independent copies of $Q$, invariant under simultaneous shears, with an observation $Y$ of the copies satisfying $\|F_P-Y\|_2<\sqrt{c_*}/2$, where $c_*>0$ is the lower constant in (6) at $V=1$. Independent randomness unchanged by shear may be included in the observed system with product marginal. This **fixed** accuracy suffices. If (28) failed, by (2) there would be a subsequence of bands with $b_j(Q)/b_j(P)\to0$. Use just band $j$ with $\lambda_j^2=1/b_j(P)$. By Corollary 4 the observation moves by $o(1)$ in joint $L^2$ including the Gaussian coefficients. By invariance the moved approximation error is unchanged. The triangle inequality contradicts (6).

In particular, an equivariant measurable factor map in this direction suffices for (28). The assertion imposes no spatial locality, continuity, polynomial approximation rate or bound on the number of copies. Conversely (28) implies transfer of strong continuity for these experiments directly by Corollary 4, with no coupling required.

### 7.3. A one-sided spectral target for equality

There is a still weaker sufficient condition involving no coupling. In (23) use the same coordinate enumeration on all limits. Write $\mu_-$ for the spectral probability of the centered unit cost of $D_-$. Let $\nu_+$ be a maximal spectral type of the shear action of $D_+$ on its slab, or on countably many independent copies. Concretely, take a countable dense set of unit vectors and mix their spectral probabilities with weights $2^{-k}$ for $k\ge1$. Complex vectors can use the complex exponential version of (23).

**Theorem 5.** There is a uniform $\eta>0$ such that either $\kappa_-=\kappa_+$ or a Borel set $E$ in the space of tent frequencies satisfies
$$
\mu_-(E)\ge\eta,\qquad \nu_+(E)=0.
\tag{29}
$$
In the unequal case one can take $E$ to be an explicit limsup of events depending on one band each. Consequently equality follows if the singular mass of this one spectral probability relative to $\nu_+$ is smaller than $\eta$.

**Proof.** Under strict inequality, $b_j(D_+)/b_j(D_-)\to0$. Use the experiments of Section 7.2. Under $\nu_+$, $Y_{B_j}/b_j(D_-)\to0$ in probability by Corollary 4 and (27) applied to each vector, then dominated convergence for the mixture. Choose a subsequence on which the probabilities of exceeding the lower threshold $c$ of (26) are summable. Under $\mu_-$ these events have probabilities at least $c$. Their limsup has $\nu_+$ measure zero and $\mu_-$ measure at least $c$. Take $\eta=c$. $\square$

The same argument applies to $P,Q$ whenever $A_P/A_Q$ is unbounded near zero, by passing to a subsequence of bands. In (29) the positive lower bound is independent of how small the exponent difference is. There is also a deterministic formulation. From the Gaussian experiments at $V_-=1$, the $L^2$ displacement of $F_-$ is bounded above by two and has expected square at least $c_*$. Hence with probability bounded below its square is at least $c_*/2$. On a subsequence require simultaneously that the displacements of the first $k$ dense vectors on the upper side are at most $1/k$, an event of probability tending to one by diagonal selection. Pick a realization in the intersection for each $k$. These deterministic tent shears converge strongly to the identity on the upper system and stay away from it on the lower passage variable.

## 8. A stationary evolution of the directed field

### 8.1. Evolution by independent Brownian coefficients

The estimate also yields a stationary evolution within one field law. Use a time parameter $\tau$ distinct from the longitudinal coordinate. For every $D$ there is a stationary reversible process $(D_\tau)_{\tau\ge0}$ with one-time law $D$ and independent restrictions, as processes, to disjoint dyadic time interiors. For a fixed trip $P$ across a dyadic time interval of length $L\le1$ with any deterministic transverse endpoints, put $Z_\tau=D_\tau(P)$. Then

$$
\mathbb E|Z_\tau-Z_0|^2\asymp \min\{A(L)^2,\tau L\}.
\tag{30}
$$

There is a right derivative $d(P)$ at zero of this mean square, with $cL\le d(P)\le CL$. More precisely for $\tau L\le A(L)^2$,
$$
\left|\mathbb E|Z_\tau-Z_0|^2-\tau d(P)\right|
 \le C \tau L \left(\frac{\tau L}{A(L)^2}\right)^{1/3}.
\tag{31}
$$
The process has continuous versions for each such fixed trip on the slab $[0,1]$. We make no assertion of a Markov property for the limiting evolution.

**Construction.** At band $B_j$ put independent standard Brownian motions $B_e(\tau)$ on its coordinates and apply the displacement
$$
q_j(\tau)=b_j^{-1/2}\sum_{e\in B_j} B_e(\tau)e.
$$
The process $D^{q_j(\tau)}$ is stationary by the unchanged field law and independent increments, and reversible by symmetry of the increments. For fixed disjoint dyadic intervals, all sufficiently fine bands use disjoint sets of coefficients within the intervals and have zero displacement at their endpoints. Hence the field processes restricted to these slabs are independent.

Pass to a joint subsequence at all nonnegative rational $\tau$ by tightness of the fixed field marginal on the continuous positive-duration cost space. On the given trip the band, in coordinates local to the trip, has new mesh $s_j/L$. The coefficients in derivative-normalized tents divide by $\sqrt{A(L)}$, by the space and time change $W(L),L$. The local scale parameter for an increment of length $\tau$ is exactly
$$
\frac{\tau}{b_j A(L)}\frac{A(s_j)/A(L)}{s_j/L}
=\frac{\tau L}{A(L)^2}.
\tag{32}
$$
The band estimates hold for any sufficiently small dyadic last mesh with $J$ successive levels, since neither the energy subtraction nor the derivative argument used the residue of the level modulo $J$. Shear the endpoint chord to zero. This commutes with the perturbing translations on the corrected sheets. Equations (6) and (7), with costs multiplied back by $A(L)$, give (30) and (31) before passage to the limit, with slopes $d_j(P)\asymp L$ independent of $\tau$. The second moments pass by (2). Any two subsequential slopes must agree, by dividing the estimate by $\tau$ and sending rational $\tau$ to zero. This proves existence of $d(P)$.

For continuity one has the uniform estimate
$$
\mathbb E|Z^{(j)}_{\tau+u}-Z^{(j)}_\tau|^4\le C u^2 L^2
$$
at all sufficiently fine bands. Indeed integrate the directional derivative of (5) along the straight segment of the Gaussian increment. Jensen's inequality, stationarity conditional on that increment, and the Gaussian fourth moment bound this by $3u^2 b_j^{-2}\mathbb E|g_{B_j}(X_P)|^4$. Cauchy–Schwarz over coordinates and (11) in the trip units bound the last moment by $C L^2 b_j^2$. The directional derivative calculation holds almost everywhere along the segment by conditioning and Fubini, and the restriction of (5) is locally absolutely continuous. The fourth moment bound passes by truncation. For trips with endpoints on a dyadic time grid whose time interval is not a single dyadic cell, the same continuity bound with a trip-dependent constant follows by repeating (11) in the original grid. At each sufficiently fine level $r$ the trip comprises exactly $L/r$ full steps. In $r$-units, after subtracting the affine endpoint chord, its total cost has exponential norm $O_L((L/r)^\beta)$, the only length-dependent input of the counting proof. Thus this argument supplies the bound on a dense set of trips. Dyadic chaining on each bounded $\tau$ interval gives continuous extensions for a countable dense set of trips, first on dyadic $\tau$ and then on all rational $\tau$ by the same moment bound. For completeness, as rational times approach any real time the fields are Cauchy in probability in the compact-open metric. Otherwise a subsequential joint limit of two fields at converging times, tight by the common marginal, would disagree with positive probability while agreeing on the countable dense trips. Extend by these probability limits. This preserves the finite-dimensional laws of stationarity, reversibility and independence and yields (30)–(31) for every fixed trip as stated.

The construction permits different subsequential evolutions. It gives the same order of the initial mean-square speed per longitudinal length on **every** dyadic interval. The time to reach a sufficiently small fixed fraction of the marginal variance is comparable to $A(L)^2/L$, with the relative error in the linear approximation controlled by (31). Identifying the normalized evolution across two limiting laws would require an additional argument.

### 8.2. The Gaussian tangent and shared geodesic length

The infinitesimal evolution has a joint description for many trips. Use a countable list of fixed trips across dyadic time intervals $[m2^{-k},(m+1)2^{-k}]$, write $X_P$ for the original geodesic, and put $C_{PQ}=\{t:X_P(t)=X_Q(t)\}$ inside their common time domain. Almost surely this is empty, a singleton or a closed interval. Between any two meetings the subpaths must coincide by uniqueness for the original trip.

**Theorem 6.** The subsequence in the construction can be chosen with random measures $\sigma_P$ on the respective trip intervals such that $c\,dt\le \sigma_P\le C\,dt$ there. Jointly with the initial field and these marks, the finite-dimensional laws of
$$
\left(\frac{D_\tau(P)-D_0(P)}{\sqrt{\tau}}\right)_P
$$
converge as $\tau\downarrow0$ to a mixture of centered Gaussian vectors. Conditional on the initial field and the marks, the covariance is
$$
\Gamma_{PQ}=\sigma_P(C_{PQ})=\sigma_Q(C_{PQ}).
\tag{33}
$$
In particular the covariance is comparable to the length of the common segment, and is zero for a single meeting. The marks may involve extra randomness. I do not identify their densities as constants.

**Proof.** Write $b=b_j$ and form signed measures on the original time interval,
$$
\Gamma_{PQ,j}=\frac1b\sum_I
       g_I(X_P)\cdot g_I(X_Q)\,\delta_{\mathrm{mid}(I)},\qquad
\sigma_{P,j}=\Gamma_{PP,j},
\tag{34}
$$
where the sum uses tents in band $j$ contained in both trips and combines the two coordinate copies. For all sufficiently fine bands there are no partial tents at a trip boundary.

**Local bounds.** On each fixed dyadic interval $I_0$ contained in a trip, of length $L_0$, the total discrete kinetic energy at mesh $s=s_j$ is between $c L_0 A(s)/s$ and $C L_0 A(s)/s$ with probability tending to one. Indeed the action on the subinterval is a finite random variable, hence in smaller units is $o(L_0/s)$ almost surely by (2). The starting point is in a polynomially growing list of cubes with probability tending to one. Both (9) and the small-variation counting argument in Section 3.2 hold with exponentially small failure even after including that list of starting cubes. The same applies to the coarser mesh $2^J s$. Subtract the two energies, increasing the original fixed choice of $J$ if necessary. The identity (4) for this difference holds with arbitrary spatial endpoints since their chord energy cancels. We obtain
$$
c L_0\le \sigma_{P,j}(I_0)\le C L_0
\tag{35}
$$
with probability tending to one, with constants independent of $I_0,P$. Midpoints avoid the fixed boundaries for large $j$. For any finite dyadic partition these estimates hold simultaneously. Testing against continuous nonnegative functions by upper and lower sums shows that any subsequential weak limit of the measures satisfies the asserted density bounds almost surely. Tightness follows from the same estimates on a finite partition of the trip. The signed measures are tight too, since their total variations are bounded by $(\sigma_{P,j}+\sigma_{Q,j})/2$. In particular boundary atoms cannot occur in a limit.

**Independent trips.** For a trip with deterministic spatial endpoints and dyadic time endpoints the second moment matrix of its band vector has operator norm bounded by a constant depending on the trip, uniformly in $j$. Indeed for any deterministic unit vector $v$ supported inside the trip, the variational test at $v$ and $-v$ gives
$$
D^v(P)-D(P)-1/2\le v\cdot g_B(X_P)
       \le D(P)-D^{-v}(P)+1/2 .
$$
Stationarity and (2) give the bound. The trace is $O_P(b)$ by the energy upper bound, where the subscript denotes dependence on the fixed trip. Hence for trips in independent fields the second moment of the integral of a fixed bounded deterministic test function against (34) is $O_{P,Q}(1/b)$. To see this, condition on the second vector, apply the operator bound to the first, and take expectations using the trace of the second. Thus the cross term tends to zero in probability.

**Separated portions in the same field.** First take two deterministic trips with dyadic time endpoints whose geodesics stay in two specified disjoint closed spatial balls with positive separation, on the full durations of those trips. On this event the joint subprobability law of the paths is absolutely continuous relative to the product of their ordinary marginal path laws. Here is why the conditioning is legitimate. In each ball choose a confined minimizer from its local data, using a fixed default on failure. The two choices are independent by spatial independence. On the specified event they equal the ordinary minimizers by uniqueness. The restricted joint law is thus dominated by the product of the confined choice laws. If its density is $p(x,y)$, it is absolutely continuous also relative to the product of its own two marginals, since $p$ vanishes almost everywhere on rows or columns of zero marginal density. Each marginal is dominated by the respective ordinary path law. This proves the claimed absolute continuity. The independent calculation now transfers convergence in probability on this event, with no bound on the density.

To localize, work on a simultaneous probability-one event for the countable original trips and all auxiliary trips with dyadic time endpoints and rational spatial endpoints. Include the following consequence of (12) on every rational subinterval with integer position and action bounds. Disjoint paths with these bounds cannot have arbitrarily small uniform distance on that subinterval. This follows by sending $d$ to zero, rescaling the subinterval and taking a countable intersection.

At every interior time where two original paths differ, choose a small interval with dyadic endpoints on which they stay inside the interiors of separated rational balls. On any smaller closed interval in its interior each path agrees exactly with an auxiliary geodesic with deterministic rational endpoints on the larger interval, chosen from the countable list. Indeed approximate the two endpoints of the original subpath by rational points. Compactness, continuity of the endpoint cost and uniqueness of the subpath imply uniform convergence of the approximating geodesics. They eventually stay in the same ball. Their actions on fixed interior intervals are bounded by the total actions and the lower bounds from (8) on the complementary pieces. By the preceding consequence of (12) they meet the original path in each of two strips on opposite sides of the smaller interval. Splicing and uniqueness then give exact agreement between those meetings.

For any fixed closed dyadic test interval strictly inside the open set of disagreement, finitely many such neighborhoods cover it. Subdivide it into finitely many dyadic subintervals subordinate to this cover. There are only countably many possible finite choices of the rational data and subdivisions. On each choice the cross integral tends to zero in probability on that event by the separated-ball argument, since sufficiently fine tents respect every cut. A countable cover suffices by first retaining a finite subcollection off a set of arbitrarily small probability. On a closed dyadic interval strictly inside the agreement set the two bending vectors there are identical.

These facts imply
$$
\Gamma_{PQ,j}([0,1])-\sigma_{P,j}(C_{PQ})\longrightarrow0
\quad\text{in probability}.
\tag{36}
$$
Indeed use a fixed fine dyadic grid on the common time domain. Apart from a bounded number of grid cells meeting the ends of the contact interval or the domain, each cell is of one of the two kinds just treated. By (35) and the variation bound the omitted contribution is at most a constant times the grid mesh with probability tending to one. Then send that mesh to zero. This argument also treats an empty contact set or a singleton. Keep the contact intervals as marks along with the original field and paths in the subsequential convergence. Their joint marginal with the original field is fixed, so the limiting contact intervals are the actual ones. Weak convergence against such moving intervals is continuous at atomless limiting measures, treating the empty interval as an isolated state. Equation (36) proves the covariance formula for subsequential limits of the Gram matrices.

**Linearization.** At the $j$th stage the linear term in the increment divided by $\sqrt{\tau}$ is $b^{-1/2}G\cdot g_B(X_P)$ for a common standard Gaussian vector $G$ independent of the field. Its conditional covariance is exactly the total mass in (34). For a unit trip the mean square error before division by $\sqrt{\tau}$ is bounded by
$$
C\int \min\{(\tau Y_B/b)^2,\tau Y_B/b\}\,d\mu_D
  \le C'\tau^{4/3}\qquad(0<\tau\le1).
\tag{37}
$$
Indeed the spectral multiplier for the error at fixed $G$ is $e^{ix}-1-ix$ with $x=\sqrt{\tau/b}\,G\cdot\xi_B$. Use the Gaussian second and fourth moments and (25), or bound the minimum by $C(\tau Y_B/b)(1-e^{-\tau Y_B/(2b)})$ and apply (22)–(24). For any fixed dyadic time interval apply (32).

For a finite set of trips, joint convergence of the conditional Gaussian linear terms with the marks follows from convergence of the Gram matrices by the Gaussian characteristic function. The divided errors tend to zero in $L^2$ uniformly in sufficiently large $j$ as $\tau\downarrow0$. Thus for bounded Lipschitz tests one can first take the subsequential limit at rational $\tau$ and then let $\tau$ decrease to zero. The same bounds pass to real $\tau$ by continuity. This proves (33). $\square$

## 9. What would finish the argument

The unresolved step is a comparison **between** zoom limits of the same finite-range field. One specific target is to show that the part of the lower passage spectrum singular to the upper system has mass less than the constant in (26). It is enough to rule out singularity on the particular limsup sets of Theorem 5. Another sufficient target is the fixed-accuracy observation in Section 7.2 with $P=D_-$ and $Q=D_+$. Either would force equality by the proofs above.

There is a quantifier issue in using the microscopic common source. Weak convergence of a rescaled field tests each fixed finite set of tents. The separating shears above use bands going arbitrarily far down the same limiting field. A sequence of observations built anew at each finer resolution from a common Gaussian environment need not be a single $L^2$ observation of the upper limiting system. The argument requires the latter, or a spectral comparison that survives taking the limit. The weighted overlap formula (33) describes joint increments within a single limit and leaves this cross-limit problem open. I have no such construction.

The part that does survive uniform passage to small scales is (25). It gives a quantitative reason why a first-variation calculation detects order-one motion here. The finite-range comparison prevents a long exchange of optimizers from hiding at all coarse observation times, and the light tails control the fourth moments along the chosen path. Together these turn the infinitesimal kinetic energy into the finite random-shear response (6).

