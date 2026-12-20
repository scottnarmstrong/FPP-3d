# A thin layer at the junction of two directed metrics

**Track 268.** I do not prove $\kappa_-=\kappa_+$. I get a nonlinear variance estimate for composition in the case of separated exponents. It gives a local test for equality with a fixed incoming law. It suffices to show that the variance after averaging over a nearby continuation exceeds a particular area bound by an unbounded factor along some sequence.

## The experiment and the result

Write $q_D(t)$ for the axial standard deviation and $w_D(t)^2=tq_D(t)$. Use unit standard deviation at time one. Take independent layers with costs
$$
 P(x)=D_{0,s}(0,x),\qquad L(x,y)=D_{s,s+h}(x,y),\qquad
 G(y)=E_{0,u}(y,0).
$$
Here $D,E$ denote laws, which may coincide. Average over the continuation before measuring the effect of replacing the thin layer. Put
$$
 Z(P,L,G)=\min_{x,y}\{P(x)+L(x,y)+G(y)\},\qquad
 F(P,L)=\mathbb E_G Z(P,L,G).
$$
With $I=[a,2]$, $a>0$ sufficiently small, define
$$
 J_h(D,E)=\int_{I^2}\mathbb E_P\big[\mathbb V_L F(P,L)\big]\,ds\,du .
$$
Here $\mathbb V$ denotes variance, and $\mathbb E_G$ integrates only the independent future. Equivalently the integrand is half the mean square difference of the predictions for two independent fillings of the thin layer with the same past. All constants below may depend on the pair, including its exponent gap.

Call $R$ the rougher law and $S$ the smoother law if
$$
 \limsup_{t\downarrow0}\frac{\log q_R(t)}{\log t}
 <
 \liminf_{t\downarrow0}\frac{\log q_S(t)}{\log t}.                 \tag{1}
$$
Neither law has to scale exactly.

**Theorem.** Under the directed limit inputs specified below, for all sufficiently small $h$,
$$
 \begin{aligned}
 J_h(D,D)&\asymp h,                                                   &&\text{for each }D,\\
 J_h(S,R)&\asymp q_S(h)^2 w_S(h)^2=h q_S(h)^3,                      &&\text{under (1)},\\
 J_h(R,S)&\ge c q_R(h)^2,                                           &&\text{under (1)}.
 \end{aligned}                                                       \tag{2}
$$
In fact the middle line attains a lower bound valid for every continuation. Its upper bound holds before integration in $s,u$. The last line says that even averaging over the entire smooth continuation leaves at least the point fluctuation scale in root mean square.

The mechanism is a finite set of sites determined by the rough profile alone. It works simultaneously for every smoother price in a bounded Hölder ball. In the middle line two independent continuations give two independent sets. The thin layer affects both minima through common randomness only when the sets approach within a distance of order $w_S(h)$, with summable errors over larger distances. In the last line the past supplies the same set to both copies. A fast local crossing then affects a positive fraction of the continuation law.

**Consequence for the exponent.** If the two indices differ, there is a *single recurrent* $D$ and there are $E_j\to D$ in the directed limit family such that
$$
 J_h(D,E_j)\asymp_j h q_D(h)^3,\qquad
 J_h(E_j,D)\ge c_j q_{E_j}(h)^2                                         \tag{3}
$$
for all sufficiently small $h$ depending on $j$. Thus equality would follow from the following one remaining estimate. At each recurrent $D$ with a backward exponent, in some neighborhood of $D$, every $E$ satisfies
$$
 \boxed{\displaystyle
 \limsup_{h\downarrow0}\frac{J_h(D,E)}{h q_D(h)^3}=\infty .}            \tag{4}
$$
No uniformity in $E$ is needed inside the limit. The last section proves the local reduction.

## Inputs and elementary estimates

I use the compact normalized limit family, its change of units, and the one-model extremal and chain transitivity properties described at the end. For the metric I use the action and localization inputs of *Braids*, *Midpoints* and *Pairs*. The kinetic cost over duration $t$ is $K_t(x,y)=|x-y|^2/(2t)$. Confined minima are taken with the measurable compact action sublevels of the limit metrics, with value $+\infty$ when infeasible. There are uniform bounds
$$
 c(t/v)^\rho\le q(t)/q(v)\le C(t/v)^\sigma
 \quad(0<t\le v),\qquad 0<\sigma\le\rho<1/3 .
$$
In units $t,w(t),q(t)$, on bounded time windows the correction to the kinetic cost on all subintervals is bounded by
$$
 U(1+\log(2+|x|+|y|))^C
$$
with $U$ having all moments uniformly. The same holds in any fixed affine moving frame. I use independence of disjoint time layers, independence of confined action data at positive spatial separation, FKG for costs, continuous costs, minimizing paths, min-plus composition, and the exact affine shear symmetry of the correction. I use the uniform fast crossing bound $\inf_D\mathbb P(D_{0,1}(0,0)<-M)>0$ for fixed $M$, as in *Pairs*. In fact a derivation from the other inputs is given below. Time reversal for point profiles is available in this model.

For a spatial radius $r$ write $Q(r)=q(t_r)$ where $w(t_r)=r$. The choice of inverse only changes comparisons by bounded factors. Eliminating time gives
$$
 c(r/b)^{\alpha_1}\le Q(r)/Q(b)\le C(r/b)^{\alpha_0},\qquad
 \alpha_0=2\sigma/(1+\sigma),\quad \alpha_1=2\rho/(1+\rho)
 \quad (r\le b).
$$
Indeed when the times are ordered this follows by substituting $t_r/t_b=(r/b)^2 Q(b)/Q(r)$ in the power bounds. A reversal can occur only for comparable scales. By (1) choose
$$
 0<b_0<\beta<b_1<1,\qquad Q_R(r)\ge c r^{b_0},\qquad
 Q_S(r)\le C r^{b_1}\quad(0<r\le1).                                 \tag{5}
$$
This uses the increasing map $k\mapsto 2k/(1+k)$.

We record the local estimates used in the proof. A profile of duration in a compact subinterval of $(0,\infty)$ is a parabola plus a stationary correction $B$. Stationarity in the free endpoint follows by shearing about the pinned endpoint. Uniformly in the center $z$,
$$
 \left\|\sup_{|v|\le r}|B(z+v)-B(z)|\right\|_p\le C_p Q(r)
 \quad (0<r\le1).                                                     \tag{6}
$$
For small $r$, deleting a terminal layer of width $t_r$ changes a profile on a ball of radius $M\ge1$ about the origin by at most
$$
 U_\epsilon (Q(r)+t_r M^2)(1+M/r)^\epsilon,                                 \tag{7}
$$
and the final pieces to sites there stay within $U_\epsilon (r+t_r M)(1+M/r)^\epsilon$ of their endpoints. For any fixed $\epsilon>0$ the coefficients have all moments uniformly in $M,r$ and the layer law.

Here are details. On a geodesic of length $v$ a midpoint deviation $d$ from the chord costs $2d^2/v$ in kinetic excess. Subtract the direct cost and bound the three corrections in $v$ units. The logarithm of the unknown deviation can be absorbed in its square. An arbitrary interior cut of the last piece has kinetic excess at least twice the squared deviation divided by the piece duration, so the simultaneous cost bound controls the entire piece. The correction bounds in this argument use spatial apertures in units of each interval.

For a fixed terminal ball of radius $r=w(t)$ first shear the central chord to zero. At the successive lengths $v=t,2t,4t,\ldots$ let $A_v$ be the supremum of the displacement from the individual chord at distance $v$ from the terminal point, divided by $w(v)$, over the given terminal ball and all geodesics. For a halving, the midpoint estimate and Young's inequality give
$$
 A_{v/2}\le \left(\frac{w(v)}{2w(v/2)}+\varepsilon\right)A_v+C_\varepsilon(1+U_v)^{C_\varepsilon},
$$
where $U_v$ has uniformly bounded moments, without any independence requirement. In the sheared frame the two endpoints in $v$ units are within $C+A_v$ of zero. The dyadic coefficients before adding $\varepsilon$ are bounded below by a positive constant, and their unperturbed product from $v$ down to $t$ is $(t/v)w(v)/w(t)\le C(t/v)^{(1-\rho)/2}$. The products therefore still decay geometrically for sufficiently small $\varepsilon$. The top interval can be cut at the first required dyadic length between one quarter and one half of the total duration, with bounded initial moments. Iteration gives the asserted uniform moment bound. Comparing two endpoints in the last piece using the same entrance, in both directions, proves (6).

For (7) in the frame sheared to the center of each terminal ball, use a vertical last step for one inequality. For the other, the entrance lies at distance at most $V r$ from the center with $V$ having all moments. The oscillation of the earlier profile correction on this random ball is $O(Q(r))$ in every fixed moment. This follows by splitting $V$ into dyadic ranges, using (6) and Cauchy–Schwarz up to radius one and the aperture estimate beyond. The bounds for the correction and kinetic cost on the last piece are then also $O(Q(r))$ in those moments. Undoing the shear shifts the earlier comparison site by at most $C t_r M$ relative to the original vertical comparison. The earlier correction over this extra distance has moment bound $C_p Q(r)(1+t_r M/r)$ by subdividing into intervals of length $r$. The extra term is bounded by $C_p(Q(r)+t_r M^2)$ since $t_r Q(r)=r^2$. The kinetic differences are bounded by the same expression by expansion of the parabolas. Covering the ball by $r$-balls costs at most $(1+M/r)^{\epsilon}$ in any fixed moment by taking higher moments. In particular at polynomial apertures any fixed small power loss has failure probability smaller than any prescribed power of $r$.

By (5), (6) and dyadic covering, the $S$ correction has a $C^\beta$ seminorm on each unit ball with all moments uniformly in the center. Indeed at mesh $2^{-j}$ the $L^p$ bound for the maximum over the mesh is $C_p 2^{2j/p-jb_1}$, and one sums after multiplying by $2^{j\beta}$ with $p$ large. All these estimates hold with the two time directions exchanged.

## Separating nearby values inside a fresh layer

In unit layer coordinates, take a compact list of endpoints with arbitrary continuous prices and confine paths to a closed ball. On the event that a minimizing witness has a unit spatial margin and has some coordinate second difference of magnitude at least $m^{-4}$ on the equal mesh of $m$ pieces, the chance that the minimum falls in a specified interval of length $d$ is at most $C m^C d$. The bound is uniform in the prices. For a fixed vertex, coordinate and sign, translate space by a triangular function zero at the neighboring vertices and of signed height $v$ at this vertex. This preserves the medium law by independent layers and affine shear. The witness action in the transformed medium changes by
$$
 m v(2X_i-X_{i-1}-X_{i+1})\cdot e+m v^2 .
$$
Choose the sign for a decrease. Heights spaced by $4d m^3$ up to $m^{-4}/4$ give disjoint images of the event. Indeed the difference of two heights applied to the witness in one preimage would beat the allowed interval in the other. The margin keeps this trial admissible. Counting the images and summing over vertices and signs proves the bound, using the trivial bound for larger $d$.

For unrestricted geodesics with endpoints in an aperture $M$, failure of the bend test costs at most $C(1+M)^C m^C e^{-cm}$ for even $m$ large. To see the required uniform strict failure of a straight two-step minimizer, work in units of one step. If zero always minimizes the trip from zero to zero through the middle, the stationary field
$$
 U(x)=(D_{0,1}-K_1)(0,x)+(D_{1,2}-K_1)(x,0)
$$
obeys $U(y)-U(x)\ge-|y-x|^2$ simultaneously by stationarity and continuity. Subdivision makes it constant. Independence and stationarity force both summands to be constant in space almost surely, by taking variances of increments. By translation and continuity the whole unit correction is then constant. Distant vertical costs are asymptotically independent by confinement and separated action independence, contradicting variance one. Thus with positive probability a strict improvement exists, still valid for all three proposed vertices within a small radius of zero by continuity. Compactness gives a common probability and radius by a finite open cover, and shear transfers this to every straight triple. If all second differences are smaller than the threshold, the vertices stay within $C m^{-2}$ of a chord by summing differences twice. Approximate its two ends on a mesh a small constant times $w(1/m)$, then apply the strict improvement test on the $m/2$ independent pairs of steps. A union bound over the polynomial number of chords proves the claim.

The same straight triple test gives the fast crossing input. If some unit axial cost were bounded below by $-M$, concatenating $n$ independent axial trips bounds each short axial cost below by $-M/n$ almost surely. A limit in the short units then has nonnegative unit correction everywhere. To get nonnegativity at every duration, use $\lfloor n/t\rfloor$ copies of duration $t/n$ and a remainder. The remainder has essential infimum at most $Cq(1/n)$ by the moment bounds. Divide by $q(1/n)$ and pass to the limit first for rational $t$, then by continuity. Such a field dominates the kinetic cost. A geodesic of cost at most $H$ has mesh energy $\sum |X_i-X_{i-1}|^2\le 2H/m$. On a mesh of $m$ time steps approximate the positions by holding a grid site of spacing $c_0 w(1/m)$ until the distance exceeds $3c_0 w(1/m)$, then rounding anew. There are at most $C_H/w(1/m)$ changes by the bound on total variation, each with polynomially many choices in the bounded aperture. This gives $\exp(o(m))$ lists since $\rho<1$. On all but $o(m)$ disjoint pairs the list is constant. For small $c_0$ the independent strict improvement tests above rule out every list with probability tending to one. This contradicts finite action for some fixed $H$ with positive probability. Compactness and the open event of a strict fast crossing now give the uniform input.

## A finite set for all smoother prices

Let $B$ be the stationary correction of a point profile of law $R$ and duration $v$ bounded above and away from zero. For $n\ge1$ let
$$
 C_n(B)=\{y\in\overline B_n(0): B(y)\le B(z)+n|y-z|^\beta
                         \text{ whenever } |y-z|\le1\}.
$$
These are compact random sets. A minimizer of $B+f$ inside the ball belongs to $C_n$ if the local Hölder bound on $f$ is at most $n$. We will also use this for prices including the deterministic parabolas.

**Lemma.** For every finite $p$, $\mathbb E(1+\# C_n)^p\le C_p(1+n)^{C_p}$, uniformly in $v$. Moreover the expected counting measure of $C_n$ is bounded by $C(1+n)^C$ times planar Lebesgue measure. The latter remains true with a weight polynomial in $1+\# C_n$ and in
$$
 W(B)=1+\sup_z |B(z)|/(1+|z|).
$$

**Proof.** Write $Q=Q_R$. We give the covering details because an estimate at a prescribed pair of positions cannot just be summed over all positions. Choose $d>0$ so small that $(1+4d)b_0<\beta$. A layer of spatial scale $l$ means a layer of duration $t_l$ in this law. Throughout, the profile can run forward from the pinned point by time reversal.

Fix small dyadic $r$ and first assume $1\le n\le r^{-\epsilon}$ for $\epsilon>0$ sufficiently small. Delete a last layer of spatial scale $l=r^{1+4d}$, leaving the correction $B^-$ with its own parabola subtracted. By (7), with failure $O_P(r^P)$ for each $P$, on the ball of radius $n+3$,
$$
 |B-B^-|\le Q(l)r^{-\eta}
$$
where $\eta>0$ can be chosen arbitrarily small. Here $t_l=l^2/Q(l)$, so the change of parabola is absorbed for small $\epsilon$. Consider the points in the ball of radius $n$ satisfying the defining inequalities for $C_n$ with an extra tolerance $2Q(l)r^{-\eta}$. Use either $B^-$ or $B$ for the correction. Denote the two sets by $A_r^-$ and $A_r$. On success $C_n(B)\subset A_r^-$, and always $C_n(B)\subset A_r$.

We claim that for any $\delta>0$ and $P<\infty$ each of these sets can be covered by at most
$$
 C_{P,\delta}(1+n)^{C_{P,\delta}} r^{-\delta}                         \tag{8}
$$
squares of side $r/1000$, with failure at most $C_{P,\delta} r^P$. The exponent of $1+n$ in this assertion can be taken independent of $P,\delta$ as detailed below.

To prove this, consider parent radii $b$ with $r/10^5\le b\ll1$ and $n\le b^{-e}$, where $e>0$ is small and fixed and $\epsilon<e/2$. In either profile expose everything except its own last layer of spatial scale $b^{1+2d}$. In a ball of radius $2b$ the allowance for comparing any two points in the enlarged contact set, divided by this layer's cost scale, is at most
$$
 C\frac{n b^\beta+Q(l)r^{-\eta}}{Q(b^{1+2d})}\le C b^\theta            \tag{9}
$$
for some $\theta>0$. Indeed the first exponent is at least $\beta-e-(1+2d)b_0$ and the second term is bounded by $C r^{2d\alpha_0-\eta}$. Take $e,\eta$ small in that order. The estimate applies also when testing a contact point against arbitrary sites of a square within the ball.

Tile by squares of side $b^{1+\lambda}$ for fixed $0<\lambda<\min(d,\theta/10)$. Minimize the correction on each square using the exposed incoming price, subtracting the full deterministic parabola at the terminal site. Confine the final piece to a concentric closed ball of radius three side lengths. Except on an event of probability $O_N(b^N)$ for every $N$, all unrestricted winners to these squares in the relevant aperture fit with margin at least one layer space unit and have the bend used above. This follows from (7), the displacement bound, and the bend estimate with an even mesh of order $(1+|\log b|)^2$. The deterministic chord displacement $O(t_{b^{1+2d}}(n+3))$ is smaller than the side for small $e$. All apertures and the number of squares are polynomial in $b^{-1}$.

Conditional on the exposed profile, the confined minima for squares separated by ten side lengths are independent. If $k$ such squares in one parent meet the enlarged contact set, their minima differ by at most the allowance in (9), up to a constant. This follows by comparing each contact point with the minimizer in every other square. Anchor the first value and use the small interval bound on the others, with their regular witnesses. There are $O(b^{-2\lambda})$ squares per parent and polynomially many parents using a grid covering. The union bound costs at most
$$
 C_k b^{-C-2\lambda k}\big(C(1+|\log b|)^C b^\theta\big)^{k-1}.
$$
Consequently with failure $O_N(b^N)$ each parent needs at most $K_N$ child balls of radius $b^{1+\lambda}$, by bounded planar packing. One can use grid parents of radius $2b$ containing every ball of radius $b$ and cover every selected square and its ten-square neighborhood by a bounded number of child balls.

For clarity on the probability loss, start this iteration at $b_*=c(1+n)^{-1/e}r^\gamma$ with $\gamma>0$ small. If already below $r/10^5$, use a direct cover at the target scale, bounded by the initial covering cost. Otherwise use $b\mapsto b^{1+\lambda}$ until below $r/10^5$. The number of iterations is bounded in terms of $\gamma,\lambda$ alone, since $b_*\le r^\gamma$. The failures sum to $O(r^P)$ by taking $N\gamma>P$. The initial cost is $C(1+n)^{2+2/e}r^{-2\gamma}$. This proves (8) with $2\gamma<\delta$ and polynomial exponent $2+2/e$. Use the target grid squares meeting the set for a measurable cover. This changes the bound by at most a fixed factor.

Next exclude two contacts at distance in $[r,2r]$. Use the cover of $A_r^-$, determined before the deleted layer is seen. Such contacts would give two separated squares with correction minima within $C n r^\beta$ of each other in the full profile. Confine the deleted layer about each square as above. Its spatial scale $l$ is much smaller than the side, and again the loss for confinement or bends is $O_P(r^P)$, by the estimates for the entire deterministic grid. Given the earlier profile the two confined minima are independent. Their price interval in layer units has length at most
$$
 Cn r^{\beta-(1+4d)b_0}.
$$
Applying the interval bound to one and summing over the pairs in (8) proves, for some $c_1>0$,
$$
 \mathbb P\{\exists y,z\in C_n:\ r\le|y-z|\le2r\}
       \le C(1+n)^C r^{c_1}.                                         \tag{10}
$$
Take $\delta$ small compared with $\beta-(1+4d)b_0$. The polynomial in $n$ absorbs the case $n>r^{-\epsilon}$ by increasing its exponent. The same extension of (8), allowing a larger fixed polynomial exponent, is obtained by the full deterministic cover for $n>r^{-\epsilon}$.

Summing (10) downwards gives the corresponding bound for any two distinct contacts at distance at most $r$. In its absence (8) for $A_r$ bounds the count itself. For any requested moment take $\delta$ arbitrarily small in this second use of (8) while keeping $c_1$ fixed. Explicitly at $r=2^{-j}$ the tail above $C_\delta(1+n)^{C_\delta}2^{j\delta}$ is at most $C(1+n)^C2^{-jc_1}$, so choose $p\delta<c_1$. This proves the moment claim.

Finally translate the stationary correction by a vector uniform in the unit ball. Translating back carries the selected points into $C_{n+2}$, and the translated weight is bounded by a polynomial in $1+\#C_{n+2}$ and $W(B)$. Integrating the indicator of a translated Borel set for each such point costs at most its area divided by the unit ball area. The moment claim and the profile bound finish the proof. $\square$

In particular, for a rough incoming point profile held fixed, the possible minimizers against an independent smooth profile lie almost surely in a countable set determined by the incoming profile. This is simultaneous over all finite local Hölder bounds by taking the union over integer $n$. For a rough outgoing profile the same fact puts all possible sites on the independent continuation side. That distinction drives the two variance estimates.

## Upper bound with a rough continuation

Take $D=S,E=R$, write $q=q_S(h), w=w_S(h)$, and let $B$ be the correction of $G$. Set
$$
 H=Z(P,L,G)-\min_y(P(y)+G(y)).
$$
The second term drops out of the conditional variance. We retain it to keep each local measurement on scale $q$.

For dyadic integers $n\ge1$ form $H_n$ by restricting both minima to $y\in C_n(B)$, restricting $x$ and the whole final layer path to the closed ball of radius $n^4 w$ about $y$, and clipping the resulting difference to $[-n^6q,n^6q]$. For an empty set put $H_n=0$, and clip a positive infinite restricted cost to the upper endpoint. Given $P,B$, this depends on the new layer only inside the union of these balls. Put $H_{1/2}=0$ and $U_n=H_n-H_{n/2}$.

Here are details of the truncation estimate. For every $A$ we have, with $B$ held fixed,
$$
 \|U_n\|_{L^2(P,L)}\le C_A q n^{-A}
 (1+W(B)^{C_A})(1+\# C_n(B)).                                       \tag{11}
$$
Indeed, the two full incoming profiles $P$ and $P\odot L$ each have a quadratic part of uniformly positive curvature and a correction with the bounds of (6). With failure probability at most $C_N n^{-N}(1+W(B)^{C_N})$ both minima have $|y|\le c_* n$ for a sufficiently small fixed $c_*>0$, and both optimizing sites belong to $C_n(B)$. For the radius use linear growth of the corrections with random coefficients having all moments and compare with zero. For membership take $c_*$ small enough that the two parabolas together have local Lipschitz bound at most $n/2$ there for large $n$. The smooth correction has local Hölder seminorm at most $n/2$ except on a set of the stated probability, by a unit grid union bound.

For each fixed $y$ with $|y|\le n$, outside a set of probability $C_N n^{-N}$ the step changing $P(y)$ to $(P\odot L)(y)$ stays within $n^4 w$ of $y$ and changes the value by at most $n^6 q$. To check the absence of a loss depending on $h$, scale $x=y+wz$. The input correction difference divided by $q$ is bounded by $V(1+|z|)$ with $V$ having all moments uniformly. Cover the $z$-plane by dyadic balls and use (6) at radii $2^j w\le 1$, summing the norms with weight $2^{-j}$ using $\alpha_1<1$. At larger radii use the uniform translated logarithmic aperture bound. The sum of $2^{-j}(1+\log(2+2^j w))^C/q$ over $2^j w>1$ is $O(w/q)=O(1)$. The input parabola contributes a nonnegative quadratic and a linear term bounded in magnitude by $Cn|z|$. The layer costs contribute $|z|^2/2$ plus a correction at most $V'(1+\log(2+|z|))^C$ in magnitude. Taking $V,V'\le n$ bounds the minimizing $|z|$ by $C n$ and the absolute cost change by $C n^2$ in layer units. A cut at the first exit of the radius $n^4$ ball rules out that exit by the same quadratic estimate on the two subintervals, using the simultaneous correction bound centered at $y$. Constants for small $n$ are harmless.

Apply these tests to all points in $C_n(B)$, now deterministic. When they succeed, the two restricted minima have the same difference as the unrestricted ones and no clipping occurs. Thus $H_n=H$ except with conditional probability at most
$$
 C_N n^{-N}(1+W(B)^{C_N})(1+\# C_n(B)).
$$
Applying this at $n$ and $n/2$ and using the deterministic clipping bound proves (11). The estimates and the moment lemma give $H_n\to H$ almost surely and in $L^2$ by summing the differences.

Use two independent outgoing corrections $B,B'$ with the same $P,L$. The squared norm of the centered averaged difference is
$$
 \mathbb E_P\mathbb V_L(\mathbb E_B U_n)
   =\mathbb E_{B,B',P}\big[\mathrm{Cov}_L(U_n(B),U_n(B'))\big].
$$
Since $C_{n/2}\subset C_n$ for $n\ge2$, the conditional covariance vanishes if the two sets $C_n$ have distance greater than $2n^4 w$, by independence of the layer data on separated closed sets. Otherwise bound its absolute value after averaging $P$ by the product of (11) for $B,B'$. Majorize the indicator of proximity by the number of point pairs within $2n^4w$. The weighted intensity bound of the lemma gives
$$
 \mathbb E_P\mathbb V_L(\mathbb E_B U_n)
      \le C_A q^2 n^{-2A+C} w^2.
$$
Here $C$ is independent of $A$. In the proof of the intensity bound the power $W^{C_A}$ costs only a constant depending on $A$, by Cauchy–Schwarz against a fixed moment of the count. The other powers come from the aperture, count moments of fixed orders and disk area. Summing the square roots over dyadic $n$ proves the upper bound in (2). In particular there is no logarithmic loss from maximizing over the entire incoming plane.

## Two lower bounds from a favorable crossing

Now take any $D,E$ and write $q=q_D(h),w=w_D(h)$. For fixed $P,G$ let $Y$ be a measurable minimizer of $P+G$, let $Z_0=\min(P+G)$, and put $b=Z_0-\mathbb E_L Z$. The trial $x=y=Y$ gives $b\ge-Cq$. Also, writing $m(s,u)=\mathbb E Z_0$,
$$
 \int_{I^2}\mathbb E b\,ds\,du
 =\int_{I^2}(m(s,u)-m(s+h,u))\,ds\,du=O(h).
$$
The last estimate just uses bounded means on compact time ranges. Hence $\int_{I^2}\mathbb E b_+\,ds\,du\le Cq$. Fix a sufficiently large constant $M$. A positive fraction of the joint measure in $s,u,P,G$ has $b\le Mq/2$ and $|Y|\le M$. In the case $D=R,E=S$ we may further impose $Y\in C_{N_0}(B_P)$, $\# C_{N_0}(B_P)\le N_1$, for fixed sufficiently large $N_0,N_1$, where $B_P$ is the incoming correction. This follows by the same radius and smooth price bounds as above and the moment lemma.

Call the selected event in $P,G$ good. Tile by squares of side $w$ with disjoint label assignment on boundaries. For each square $i$ let $A_i$ be the event that $L(y,y)\le-Mq$ on its closure. Its probability is bounded below by $p_M>0$ uniformly. In layer units take independent first and last quarters with bounded costs between the square and its center and a sufficiently fast middle half at the center. Set $V_i=\mathbb P(A_i)-\mathbf1_{A_i}$. These centered tests satisfy
$$
 \mathbb E_L\Big(\sum_i c_i V_i\Big)^2\le C_M\sum_i c_i^2              \tag{12}
$$
for finite sums. In fact for squares at grid distance $k$ large replace their tests by events using only paths confined within $k/4$ of their centers in layer units. The resulting tests are independent and each differs with probability $O_N(k^{-N})$ by confinement for the unit square. This bounds the absolute row sums of covariances. FKG applies to the original unrestricted tests by finite approximation and continuity of costs.

For fixed $P,G$, $\mathbb E_L Z V_i\ge0$ by FKG. If the pair $P,G$ is good and $Y$ has label $i$, the trial through $Y$ gives on $A_i$ the bound $Z\le Z_0-Mq$. Thus
$$
 \mathbb E_L Z V_i\ge p_M(Mq-b)\ge p_M Mq/2
$$
in that case. Let $p_i(P)$ be the conditional probability over $G$ of this good event with label $i$, for fixed $s,u$. Pair $F$ with $\sum_i p_i V_i$ and apply (12) to obtain
$$
 \mathbb V_L F(P,L)\ge c q^2\sum_i p_i(P)^2.                           \tag{13}
$$
There are at most $C_M w^{-2}$ possible labels. Cauchy–Schwarz first over labels and then over $s,u,P$ yields $J_h(D,E)\ge c q^2 w^2$. With $R$ incoming and $S$ outgoing there are at most $N_1$ possible good labels given $P$, so the bound improves to $c q^2$. This proves both off-diagonal assertions.

## The same law on both sides

For fixed total time $T$, let $v_T(t)$ be the variance of the prediction of the axial cost through $T$ given the whole medium up to $t$. This is increasing by the martingale property. With $T=s+h+u$ the integrand of $J_h(D,D)$ is exactly
$$
 v_T(s+h)-v_T(s).
$$
At each fixed $T$ integration over the allowed $s$ gives at most $h q_D(T)^2$. Integrating over the bounded range of $T$ gives the upper bound.

For $1\le T\le 3/2$, $v_T(2a)$ tends uniformly to zero and $v_T(T-2a)$ tends uniformly to $q_D(T)^2$ as $a\downarrow0$. Indeed deleting the first or last $2a$ of the trip and keeping zero as the new endpoint changes the cost by $o(1)$ in $L^2$ by (7) and reversal. The shortened trip is independent of the first reveal or measurable at the last reveal, respectively. Choose $a<1/10$ so that the difference of these variances is uniformly positive. For small $h$ the allowed $s$ include $[a,T-h-a]$. Integrating the increment there leaves the final and initial strips of length $h$, with difference at least $h(v_T(T-2a)-v_T(2a))$. This proves the diagonal lower bound.

## Why a single recurrent incoming law suffices

Let $X$ advance log time by one in the compact directed limit family, renormalizing by the standard deviation. This is a homeomorphism. The sum of $f(D)=\log q_D(e)$ over the preceding $m$ steps is $-\log q_D(e^{-m})$. Hence its backward upper average is precisely the upper exponent at zero, denoted $k^*(D)$, by the power bounds between successive times.

Use the one-model inputs that the extreme invariant averages are $\kappa_-,\kappa_+$ and the limit family is internally chain transitive for $X$. The latter property means that for every tolerance there is a finite sequence inside the family from either prescribed point to the other, each next point within tolerance of the image of its predecessor. It follows by sampling the original rescaling curve between two late visits in the desired order, at steps tending uniformly to one in log time, and projecting to the limit family. Tightness and continuity of changes of units give the vanishing errors.

Suppose $\kappa_-<c<\kappa_+$. Form the nonempty compact invariant set
$$
 K=\overline{\{E:k^*(E)<c\}} .
$$
Nonemptiness follows by taking a backward generic point of a minimizing ergodic measure. I claim $K$ supports an invariant measure of average at least $c$. If $K$ is the whole family this follows immediately. Otherwise suppose its maximal average is strictly below $c$. There is an open neighborhood $U$ of $K$ whose closure misses some point of the family and on whose closure all supported invariant measures have averages uniformly below $c$, by compactness of probability measures. Any point whose entire backward orbit stays in $\overline U$ then has $k^*<c$ by taking empirical limits, hence belongs to $K$.

There is a neighborhood $V$ of $K$ with closure in $U$ all of whose forward iterates stay in $U$. Otherwise take points tending to $K$ and their first exits. The exit times tend to infinity by compactness and invariance. A limit of exit points lies outside $U$ with all its strictly earlier iterates in $\overline U$. Its predecessor therefore belongs to $K$, impossible. Shrink $V$ so the trapping holds for its closure. Moreover $X^j\overline V$ approaches $K$ uniformly as $j\to\infty$, since any accumulation point along such times has its whole backward orbit in $\overline U$. Choose $m$ with $X^m\overline V\subset V$. By uniform continuity every sufficiently accurate chain starting in $V$ returns to $V$ after $m$ steps and stays in $U$ in between, using the compact inclusions for these finitely many steps. Iteration contradicts chain transitivity.

A maximizing ergodic measure on $K$ now gives a recurrent point $D\in K$ with a backward exponent at least $c$ by recurrence and the ergodic theorem. Choose $E_j\to D$ with $k^*(E_j)<c$. Each pair satisfies (1), with $D$ smoother, which proves (3).

## What remains

The missing estimate is (4), the exclusion of a bounded ratio in a neighborhood of a recurrent incoming law. The diagonal ratio grows like $q_D(h)^{-3}$. For any fixed $h$ the experiment is continuous in the two laws by composition, localization and uniform integrability, using two independent continuations to express the square. Consequently the constants in a putative bound $J_h(D,E_j)\le C_j h q_D(h)^3$ valid on a common small interval must diverge as $E_j\to D$. This is consistent with the proof. In particular the finite-set argument starts using a strict power gap in (9), with no uniform bound on how small the scale must be. I cannot prevent the change in variance order from moving to arbitrarily small scales.
