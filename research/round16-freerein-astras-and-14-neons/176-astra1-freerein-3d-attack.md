# Track 176 · What a through geodesic transmits in two transverse dimensions

**Scope.** This is a research report on the exponent problem. I use the continuum inputs as hypotheses, including the proposed companion results. I have no proof of $\kappa_-=\kappa_+$. Results about a self-similar law do not presume that the original metric has a unique limit or even that its limit set contains such a law.

## Main findings

**For general limiting laws.** The shortest route through the report is Theorem 15, the uniform extension in Theorem 19, then §15. Fix any nonzero smooth compactly supported spatial weight $\varphi$. For a stationary zero-slope height write $X_D(t)=\int\varphi(x)[H(t,x)-H(0,x)]\,dx$. I get
$$
      \log |X_D(2^{-n})|=-\tfrac12 n\log2+
                           \tfrac32\log q_D(2^{-n})+o(n)
                         \quad\text{almost surely}.
$$
The extrema of the resulting exponents at zero are $(1+3\kappa_\pm)/2$. The proofs give an area-order covariance integral, a Gaussian limit for the temporal increments averaged over space, and an estimate for small intervals around any scalar predicted from the past. Equation (71) expresses the gap using just two measurements at one lag, with any coupling. A lower bound comparing those measurements across the extremal laws is still missing.

**For a self-similar law.** Forgetting the spatial mark on two time faces gives an exact independent-refill transition (Theorem 5). It admits a distinguished six-dimensional space. In addition to velocity and a symmetric quadratic response there is a separate scalar, the response to changing parabolic amplitude on an interior interval (Theorems 17–18). Its time density is the derivative of expected action minus one quarter of the second time derivative of expected squared position. All these expectations are taken in an ordinary fill at fixed exterior prices.

**A restriction on spectral strategies.** On those unrestricted time faces I find an open strip of genuine eigenvalues $b^{-d}$ even for formulas invariant under rotations, reversal and the face shear (Theorems 25–27). The strip contains both thresholds, and there are arbitrarily long generalized eigenvector chains. The action density itself begins such a chain. The proof uses fixed functions involving all spatial radii, even after fixing the gap. It gives more than poor approximation numbers of the full observation. It gives no slow mode of the ordinary one-height operator on its localized space and no disproof of the bounded-window sum estimate. For these distinctions see §§3, 13–14 and the ledger at the end.

**Reading the hypotheses.** The inputs below are results as stated in the supplied manuscripts and reports. The proofs require no spectral exclusion, Palm rank hypothesis or equality of the indices. The statements for the self-similar law have the additional scaling hypothesis. Sections 11 and 15 indicate where it is removed. All conclusions remain subject to the stated companion inputs and to checking the arguments here.

## 1. The tilt that keeps the meeting point fixed

Write $H,G$ for the two prices arriving at time zero from opposite sides, both in the minimization convention. Use
$$
 S=(H+G)/\sqrt2,\qquad D=(H-G)/\sqrt2,\qquad
 B_v(H,G)=(H+v\cdot x/\sqrt2,G-v\cdot x/\sqrt2).
$$
Here $D$ denotes a difference profile. I use $L$ for a directed cost array. Price profiles are taken modulo separate constants. The time exponents are $\kappa,\xi=(1+\kappa)/2$, and the space exponents are
$$
 \alpha=\kappa/\xi,\qquad \gamma=1-\alpha,\qquad
 \beta=2\gamma,\qquad z=1/\xi=1+\gamma .
$$
At $7/29$ these last four numbers are $(7,11,22,29)/18$. I work with exact scaling and $1/5<\kappa<1/4$ unless otherwise specified. The first identities need no scaling.

For the stationary pair take independent opposite stationary profiles of *Rays*, Theorem A. For the rooted pair use the counting Palm laws $\pi_R$ of Track 138, Proposition 5.1, and their local limit $\Pi$ from Track 159, Theorems 3.1 and 4.1. In particular there is no conditioning of an ordinary continuous field on a prescribed point being the minimizer with positive probability. The same local limit can be obtained from long trips, after translating the unique middle winner to zero. I use these two descriptions only where indicated.

### Theorem 1. Exact vanishing in the sum coordinate

For the difference tilt of Track 145 §1.1, the condition called (SD-0) in Track 169 §5.2 holds identically on sum tests. More precisely, the law obtained by first tilting the two ordinary stationary inputs oppositely and then taking the counting Palm law is $(B_v)_*\pi_R$. Its limit is $(B_v)_*\Pi$. For every bounded measurable sum test $F$,
$$
 \int F(S)\,d(B_v)_*\Pi=\int F(S)\,d\Pi .                         \tag{1}
$$
This holds jointly on every finite family of spatial windows, with any relative sizes and positions. It holds without independence of $S$ and $D$.

**Proof.** By the slope identity of *Rays*, the ordinary tilted pair has the indicated pushforward law. In this coupling the field of sums is identical. The selected point process, its intensity and any tie convention depending only on the sum and common independent randomness are identical. Anchoring after translation by any selected point commutes with $B_v$. Apply the counting formula and take the local limit in variation. This proves (1). The same proof works with a fixed compact admissible set and its minimizer. $\square$

In particular, push the signed expansion (1.1) of Track 145 onto $S$. The entire term integrated against $\nu_{D,\lambda}-\nu^*_{D,\lambda}$ vanishes **before** Taylor expansion. The error in the projected formula has at most its original norm by contraction of variation. If that expansion holds with exponent $\beta+\delta$, the resulting centered map from bounded sum tests to exterior $L^2$ is within $O(\lambda^{-\beta-\delta})$ of the one term
$$
        F\longmapsto ((S)_*\sigma_S)(F)\,\Theta_S(\lambda).
$$
No moment or differentiability assumption on the tilt is needed for this implication. A lower calibration and a nonzero projected row are still required for exact rank one. This calculation addresses the specific tilt in that expansion. A reweighting by a statistic of $D$ could affect $S$, and proving that the conditional law has the expansion remains a separate problem.

### Theorem 2. The exact quotient on the two time faces

At depth $t$ write $p=(h,g)$ for the prices at $-t,+t$ in one coordinate system, and $a=v/\sqrt2$. On anchored prices put
$$
 C_{t,v}p=\big(\tau_{ta}h+a\cdot x,\ \tau_{-ta}g-a\cdot x\big),
 \qquad \tau_y h(x)=h(x+y)-h(y).                              \tag{2}
$$
For prices on restricted sets translate the sets too and work modulo constants. On a filled strip let $Z$ be the physical winner and $X$ the pair of time-zero prices anchored about $Z$. With independent ordinary slabs,
$$
            \mathcal L_{C_{t,v}p}(Z,X)=\mathcal L_p(Z,B_v X).
                                                                    \tag{3}
$$
This holds for the priced trips of Track 159 (20), with arbitrary left and right prices on compact sets. It also holds with a fixed compact admissible set at the cut. For a finite union of admissible endpoint pairs one may keep both prices of the winning pair and compare only admissible pairs, using the same shifts of all labels.

**Proof.** The incoming shear identity for duration $t$ reads
$$
 T_t(h+a\cdot x)(y)\ \overset{\rm law}=\ T_t h(y-ta)+a\cdot y-t|a|^2/2.
$$
Apply it to $h(\cdot+ta)$, using spatial stationarity. Apply the reversed identity to $g(\cdot-ta)$ with $-a$. The two terminal displacements vanish and the tilts cancel in the sum. The two constant shifts are common across endpoints, using unanchored prices until selection is complete. These are joint array identities by piecewise affine shear, time reversal and independent slabs in *Braids*, “Actions and shears”. Therefore the minimizing location is unchanged in the coupling, and anchoring gives (3). For ties use the same sum rule. $\square$

On inward evolution from $t$ to $s$ the face operation remaining at $s$ is precisely $C_{s,v}$, by the same calculation with duration $t-s$. In units at $t$, its parameter is $w(t)^\gamma v$. Thus a normalized inward step of spatial ratio $b$ changes this parameter to $b^{-\gamma}$ times its old value. In particular for the disintegrations of (20), the winning-location marginals are identical, and the kernels on updated prices intertwine the two operations for almost every mark under that common marginal. This follows by testing (3) with the intermediate faces retained, on a countable generating class, then disintegrating. No uniform exceptional set over all parameters is needed.

This gives an exact reduction for terminal $S$ observations. At each finite depth the prediction is unchanged along (2), when the mark is retained. The change involves **translations on both faces**. An update based on the sum of those faces alone is not justified by this argument. At a fixed time-zero spatial exterior the joint pushforward instead shifts the observed exterior $D$ too. In either formulation one must distinguish predictions under a specified price pair from predictions averaged over its posterior.

## 2. Smoothness survives spatial Palm selection

Here is a regularity result for the **actual** selected observation. It is useful even without a mixing exponent at either threshold. Write $X$ for the anchored pair on $B_1$ under $\Pi$, $Y_b$ for the anchored pair on $|x|\ge b$ at the same time and $P_b$ for the conditional law of $X$ given $Y_b$. Let $B_h^\circ$ denote convolution in $v$ by a smooth signed kernel supported on $|v|\le h$, scaled from a fixed kernel of integral one. Its moments through an indicated finite order, except the constant, are zero. Such kernels follow by finite linear combinations of dilations of a bump. Variation of a signed law below is its total mass in absolute value.

### Theorem 3. Tilt regularity and prediction smoothing

Use the inputs of Track 159 §1, its array Theorem 2.1, the packing estimate of §3.1, Theorem 3.1 with the compact-view extension, and the far-arm localization in the proof of Theorem 4.3. Then

1. $v\mapsto(B_v)_*\mathcal L(X)$ is $C^\infty$ in variation on the whole continuous-profile ball. The same holds for any fixed ball, with the $j$th derivative bound multiplied by $R^{j\gamma}$ on $B_R$.
2. For every $\epsilon>0$, finite $p\ge1$ and $N$, one can choose the order of the kernel so that
$$
     \big\|\,\|P_b-B_{b^{-\epsilon}}^\circ P_b\|_{\rm TV}\,\big\|_p
                     \le C b^{-N}.                              \tag{4}
$$
The tilted law here changes **only** the inner pair. The anchoring of $Y_b$ is retained. The same estimate holds with any smaller bandwidth and the same scaled kernel. It also holds with the observation reduced to a sub-sigma-field of $Y_b$.

**Proof.** I give the details because tilting the entire observed pair of inner and outer windows does not prove (4).

*Finite experiment.* Fix an arbitrary accuracy $b^{-P}$. First take a zero-to-zero trip of horizon $T=b^A$, $A$ sufficiently large. At a fixed unit central strip $[-1,1]$ one can perform the following replacement with failure $O(b^{-P})$. Conditional on the exterior and an auxiliary list, the trial regions consist of at most $(1+\log b)^C$ groups of diameter at most $(1+\log b)^C$. All admissible positions on the two faces, possible middle positions and terminal queries for the inner observation in one group lie in this range. Use groups separated enough to compute each trial from a pair of independent full unit arrays on a logarithmic aperture, one incoming and one reversed. In a summand for the winning group one can keep the other scores and the action data at distance at least $b/3$ from that group's representative, independently of these arrays given the list and raw exterior, up to the stated error.

Here are explicit details of the replacement. Use the auxiliary refill of the unit strip, taking tiles meeting near visits of slack $(1+\log b)^B$ there. The horizon is polynomial, so the first packing estimate of Track 159 §3.1 applies directly with arbitrary polynomial reliability, including the motion estimate in §1. The end positions of the winning chord in either filling are within a logarithmic bound of its visit and its subarc costs are logarithmically bounded. A reconnecting trial in the other strip through the same visit pays at most another such bound, simultaneously in a polynomial aperture by the field estimate. Apply this in both directions to bound the change of the minimum. Thus the list covers the true visit for $B$ chosen after these bounds. The two arms to any point of its unit neighborhood also have logarithmically bounded final displacements. Indeed reconnect from the winning arms to bound their sum within logarithmic slack, and use motion on such paths. Enlarge the tiles by these bounds and allow queries a further unit beyond the middle tiles.

Keep face-to-middle displacements bounded by a fixed larger logarithmic distance, including for queries. This never removes the required true arms. Each allowed chord on a unit half has logarithmic motion by the kinetic comparison on the polynomial range. Merge intersecting enlarged neighborhoods, allowing enough room for this last motion, leaving separated regions. The diameter after merging is still logarithmic by the count of tiles. Restricted scores are legitimate competitors and the true winner is retained. One may minimize the arms separately with the displacement restriction at each middle site. Use compact cut sets with closed restrictions, and a default on undefined outputs. On the success event these computations give the actual continuous functions on the observed ball. Equivalently one can use countably many queries followed by continuous extension. First use confined actions and then replace by independent full arrays, charging the motion failures in both experiments. Restrictions are retained also in the independent arrays. No recovery of a losing group's unrestricted trial is needed. The list is independent of the true strip given the raw exterior. This justifies using independence from the union of the rival confined regions and far data in each summand separately. Increase the failure power before summing over groups. All aperture powers may depend on $P,A$.

For joint observations initially take $b\le |x|\le L_0$ with $L_0$ finite. To pass to $\Pi$ uniformly in $L_0$, the following order of limits avoids a dependence of aperture constants on $L_0$. Use the finite polynomial horizon above for the marginal assertion. For (4) use instead arbitrary $T\to\infty$ at fixed $b,L_0$. Use the uniform regularity estimate (16) of Track 159 at $h=1$ with its large parameter $b^{A'}$, $A'$ chosen to beat $P$ (take $T$ sufficiently large). The two-way repair just given now uses the auxiliary list for the upper trials in the true strip and the true list for the upper trials in the auxiliary strip. Each such list is independent of the other strip conditional on the raw exterior. Hence the simultaneous field estimates require only logarithmic boxes about those lists. The extra motion for logarithmic slack is the large-slack version after (16). Equivalently this is the “Restrict the competing regions” step of Track 159 §4.2 at arbitrary reliability with the large parameter in place of $t$. The margin for the unit queries follows by reconnecting the winning arms. In detail the slack bound for the queried arms can be fixed using just the true $q(1)$ motion and ordinary field bounds on the independent enlarged list, before applying large-slack motion. The initial cover of the winning visit uses no queried arms. Logarithmic powers are now independent of $T,L_0$.

By the far-arm estimate of Track 159 §4.3, the far queries can be computed using the retained far actions and raw exterior, given the location $Z$ and the two unanchored levels there. Its estimate for avoiding the root over an interval of growing length implies it for the unit time used here. The limiting superior of the error is $O(b^{-P})$, uniformly in $L_0$. First charge this error on the true experiment. Keep the same measurable output map on the replacements. Pass to the local Palm limit at fixed $L_0$ by the compact-view convergence. Exhaustion at the end works for variation distances, since finite-window sigma-fields generate the full observations.

*The two levels.* In coordinates about a group representative, let $u$ denote the middle winner of the group and write $A_0,C_0$ for its prices. Retain the anchored inner pair $X_g$. Add to the two arrays, in their terminal argument $y$,
$$
                  (v\cdot y/\sqrt2+c,\ -v\cdot y/\sqrt2-c).
$$
The group score, winner and winning indicator stay fixed. The inner variable becomes $B_v X_g$ and the levels change by $\pm(v\cdot u/\sqrt2+c)$. These statements include the displacement restrictions. Defaults can be arranged equivariantly by discarding the summand if its data are invalid, a condition invariant under the additions. The resulting sublaw on all these variables and the retained data is smooth in $(v,c)$ by Track 159 Theorem 2.1 and independence. For every fixed derivative order $j$ and every $\eta>0$ its derivatives through that order have variation at most $C_{j,\eta} b^\eta$. Indeed use the array theorem with large parameter $b^\nu$ for sufficiently small $\nu$, enlarge the logarithmic aperture exponent, and absorb the number of groups. Orders and powers here are fixed before $b\to\infty$.

The shift $c=-v\cdot u/\sqrt2$ is random. To justify cancellation, partition the bounded range of $u$ and use a representative $u_i$ on each cell. On that cell differentiate along $(v,-v\cdot u_i/\sqrt2)$. At zero the signed derivatives are restrictions of the **same** joint partial derivatives multiplied by polynomials of degree at most $j$ in $u_i$. Summing their norms therefore costs only a logarithmic factor, independently of the partition size. At other base values the same bound follows by pushing forward the derivatives at zero by this piecewise group action, since $u$ is fixed. Taylor's inequality now bounds the mass-one convolution error by $C_{j,\eta}h^j b^\eta$ with moments through $j-1$ zero. Let the mesh vanish. The laws before the far output map converge weakly on the recorded variables by continuity of addition in the two levels, so the variation bound persists by lower semicontinuity. One may fix all retained exterior data first. Only after this limit apply the far output map. This leaves both levels unchanged and smooths $X_g$ alone. The random compensation has no cost proportional to the inverse mesh.

*Conclusion.* The joint variation error is bounded by
$$
                     C b^{-P}+ C_{j,\eta} h^j b^\eta .
$$
For the conditional laws this is exactly an upper bound on the mean variation error by disintegration (one may use a countable determining algebra). The error is uniformly bounded in variation by one plus the kernel norm. Choose $P,j$ to beat $pN$, then interpolate to obtain (4). Conditioning on less information uses Jensen.

For the marginal, the polynomial-horizon approximation costs $O(T^{-c})$ in addition, absorbed by increasing $A$. Taking $b=h^{-1}$ gives any desired order of approximation by choosing the kernel accordingly. To identify derivatives of order $k$, choose the accuracy greater than $k+1$ and use the commuting-convolution identity
$$
 B_h^\circ m-B_{h/2}^\circ m
 =B_h^\circ(m-B_{h/2}^\circ m)-B_{h/2}^\circ(m-B_h^\circ m)
$$
for $m=\mathcal L(X)$. Differentiation costs $O(h^{-k})$ on the kernels. The dyadic series converges uniformly in the base tilt in variation, giving actual continuous derivatives by integration on lines. The scaling assertion follows from dilation of $\Pi$. $\square$

The result on conditional smoothing at large separation is an approximation estimate. It does not assert differentiability of a conditional law at a fixed separation. In particular it avoids passing arbitrary derivatives through the exceptional event of a far competitor.

## 3. Erasing the root and filling the gap again

The next results use the **time** exterior. They provide lower bounds without putting an unknown likelihood on the full infinite faces. The observation can be smaller than the time exterior of Track 159. It suffices to retain the two outer prices. This distinction from the spatial exterior of §2 matters.

At depths $\pm t$ in the through law write $p_t$ for the pair of prices, anchored at the spatial origin on each face. Given a fresh independent strip between the faces, optimize with these prices, and take an observation $F$ about the **new** winning point at time zero. Denote the fresh expectation by $U_t F(p_t)$. This procedure will be justified below. For now, finite trips with compact end conditions make it well defined. A common spatial translation of the two faces, followed by separate reanchoring, leaves $U_t F$ unchanged, because the observation is made relative to the new winner.

### Lemma 4. Tightness upon refilling

On a long zero-to-zero trip let $Z$ be the original winner and $Z'$ the winner when $[-1,1]$ is independently refilled. For some $c>0$,
$$
 \limsup_{T\to\infty}\mathbb P(|Z'-Z|>R)\le C R^{-c}.           \tag{5}
$$
In the root frame of $Z$, both end positions of the new winning chord are tight as well. The same holds for all the arms giving the two new prices on a fixed ball around $Z'$.

**Proof.** This is the small-refill version of Track 159 (17). Here are details of the change in scale. Use a much larger central strip $[-l,l]$ and $l$ units. The auxiliary list independent of that strip from (16) and “Restrict the competing regions” in §4.2 of Track 159 covers the near visits of both fillings with failure $O(l^{-10})$. Within the enlarged boxes use simultaneous motion at physical length one for both winners and the correction bound for both replacements. Reconnect in the other sample from time $-1$ to time $1$ through the old middle position. The cost increase is at most $(1+\log l)^C$ in physical units in both directions. The original field therefore has two visits of slack at most $u=l^{-\kappa}(1+\log l)^C$ in $l$ units, at $Z$ and $Z'$. Use Track 159 (7) on the listed logarithmic boxes, with its small time parameter $l^{-e}$ and separation $d=l^{-e\xi/2}$ in those units. The list is independent of the original strip, and the estimate is simultaneous over the boxes. One can take $e=\kappa/[8(4\xi+\kappa)]$. The bound is
$$
 C(1+\log l)^C l^{e(4\xi+\kappa)-\kappa}+O(l^{-10}).
$$
This proves (5) with $R=l^{\xi(1-e/2)}$. In particular no relation between $T$ and $R$ above a lower cutoff on $T$ enters the limiting superior. The refilled trip has the ordinary marginal law. Its unit displacements and those of its local arms about its own winner are tight by (16) and the unit reconnection argument in §2. Combine with (5). $\square$

### Theorem 5. Conditional expectation after forgetting absolute position

Let $\mathcal J_t$ be the sigma-field generated by common-translation-invariant measurable functions of $p_t$. For every bounded observation of the central time-zero prices on a fixed ball about the winner, one has
$$
        \mathbb E_\Pi[F\mid\mathcal J_t]=U_t F(p_t).             \tag{6}
$$
The independent filling on the right has an attained unique minimum almost surely. For bounded $F$ the second moment of the right side is the limit of the second moments of the corresponding finite-trip predictions, which are conditional on the raw time exterior **before translating by the winning point**. The formula extends to bounded observations also retaining the central path and its action on compact subintervals of the gap.

**Proof.** Scale to $t=1$. On the finite trip sample two independent refills conditional on the raw end prices in original coordinates. Translate by the winner of the first filling. The second filling, translated by that same vector, is still an independent ordinary field relative to the first experiment, by spatial stationarity. Arbitrary constants in the two prices have no effect. On any fixed radius restrict the second experiment to compact face sets and a compact middle set, increasing to the plane. The coupling in Lemma 4 makes the probability that truncation changes the winner, arms or requested observations tend to zero uniformly in the limiting superior. The raw face prices in the translated frame converge locally in variation by Track 159 Theorem 3.1 and its compact space-time extension. Hence every fixed restricted experiment passes to the limit, jointly with the first view. If required for recording paths, use uniqueness on the middle segment by the no-bubbles and uniqueness inputs in Track 159 §4.

For precision about attainment, the probability of agreement of the restricted winners and values at all radii between integers $m$ and $n$ tends to one as $m$ increases, uniformly in $n\ge m$, first in the finite-trip limiting superior for failure and then under the limiting law. The event uses only finitely many integer restrictions. On success it suffices that the original winning endpoints and middle position be inside the smallest restriction. Exhaust $n$, then $m$. The unrestricted infimum is the decreasing limit and is attained. For a fixed restriction, uniqueness follows conditional on the face pair by the separated-ball proof of Track 159 (7), with the prescribed middle constraint. Thus any two unrestricted minimizers agree by taking a large restriction. The same stabilization of the local queried prices uses the uniform arm bound of Lemma 4. All constructions are measurable by compact restrictions and countable exhaustion.

In particular the conditional integral for the second view is a measurable function of $p_1$, invariant under translations by translating the fresh strip. Exceptional inputs can be assigned a common default using the invariant condition of almost sure existence and uniqueness and finiteness of the required prices. The two rooted experiments are exchangeable when each is viewed about its own winner, with the same translation-invariant data on the faces. For bounded tests of these data the exchange identity passes first as a joint law of both experiments, including their two face pairs in their own frames. Indeed restrict the second winner to a bounded range, then both translated face restrictions use a fixed compact set, and remove this bound using (5). Equality of the resulting probability laws on compact exhaustions gives equality for all measurable tests of the full pairs. Replacing the first observation by the second and integrating out the fresh field proves (6).

Finally the product of the first observation with the conjugate of the second has expectation equal to the second moment of the unrooted prediction on the finite trip and to $\mathbb E_\Pi|U_1F|^2$ in the limit by (6). The same proof works with centered observations and by polarization. $\square$

This is an unweighted refill only **after forgetting the location relative to the exterior**. At a retained mark the correct kernel is still (20) of Track 159. In particular (6) gives a lower bound for prediction by the observed face pair, by conditional Jensen. It does not assert that a fresh fill conditional on the marked faces will hit the origin.

## 4. A lower bound in the genuine Palm time exterior

Let $X_r$ be the two anchored time-zero profiles on $B_r$, transported to $B_1$ and divided by $r^\alpha$. For a test $F$ of $X_r$ let
$$
 J_{i_1\cdots i_k}F=\left.\partial_{v_{i_1}}\cdots\partial_{v_{i_k}}
                 \mathbb E_\Pi F(B_v X_1)\right|_{v=0},\qquad
 T_rF=\mathbb E_\Pi[F(X_r)\mid\mathcal J_1]-\mathbb E_\Pi F(X_1).
$$
Here $\mathcal J_1$ is the smaller observation of Theorem 5. All lower bounds also apply to the two anchored prices and to the time exterior. We do not reveal the winning path in that exterior.

### Theorem 6. Transmission of every fixed tilt derivative

For every fixed integer $k\ge1$, $N<\infty$, and $\eta>0$,
$$
 r^{k\gamma}|J_{i_1\cdots i_k}F|
       \le C_{k,N,\eta} r^{-\eta}\|T_r F\|_2
             + C_{k,N,\eta}r^N\|F\|_\infty,\qquad 0<r<1/2 .     \tag{7}
$$
In particular through $\beta$, two vector and three quadratic directions are necessarily transmitted up to arbitrarily small losses in the exponent. These are lower bounds on the **pair** experiment. They do not use (1.1) of Track 145, do not assert upper bounds or actual eigenvalues, and do not count any of the five on $S$-only tests.

**Proof.** The argument uses outer strips with separate tilt parameters. Independence of those strips is important even at order two.

*An elementary score estimate.* Suppose a probability curve $m_u$ is $C^3$ in variation on $[-1,1]$ with the first three derivative norms bounded by $M\ge1$. Then $m'_0=s m_0$, $\int s\,dm_0=0$ and $\int |s|^2dm_0\le C M$. To see this, dominate the curve and its derivatives using their values at zero through order two and the integral of the variation measures of $m'''_u$. By the fundamental theorem of calculus the densities have representatives twice continuously differentiable in $u$ almost everywhere, with nonnegative values by first taking rational $u$. If $p$ is such a density and $B=\sup_{|u|\le1}|p''(u)|$, Taylor's bound with either sign gives $|p'(0)|^2\le C p(0)(p(0)+B)$. Use step $\min(1,\sqrt{p(0)/B})$ with the limiting conventions. Integrate, using $\int B\le \|m''_0\|+\int_{-1}^1\|m'''_u\|du$. This proves the assertion. It gives no corresponding bound here for $m''_0/m_0$.

*The experiment.* On the finite long trip keep the gap $[-1,1]$ free. Outside it and inside $[-3,3]$ take $k$ disjoint pairs of blocks, one on each side per pair, symmetric about zero, each of fixed positive length depending on $k$. Give the incoming and reversed outgoing block of pair $j$ its terminal face at times $-s_j,s_j$ with $1<s_j<3$. Write $a_j=u_j e_{i_j}/\sqrt2$. In coordinates about a fixed spatial center change the ordinary incoming array by
$$
         L_j(x,y)\ \longmapsto\ L_j(x,y+s_j a_j)+a_j\cdot y .       \tag{8}
$$
On the reversed block replace $a_j$ by $-a_j$. The two arrays in each pair are independent. If the prices just before this operation have already been changed to translates by $s_j a$ with tilts $a$ on the incoming side and the opposite on the outgoing side, (8) adds $a_j$ to $a$ modulo constants. Indeed minimization in $x$ gives the old output at $y+s_j a_j$ plus the displayed linear term. On any following ordinary interval of length $l$ the shift $s_j(a+a_j)$ becomes $(s_j-l)(a+a_j)$ by shear. The same calculation works on the other side. Thus the price transformation at the gap is (2) with $t=1$ and $v=\sum_j u_j e_{i_j}$. On passing through the ordinary gap there is zero residual displacement and $X_r$ acquires tilt $r^\gamma v$. Any constant from composing the tilts and translations depends on the parameters and times alone in common centered coordinates. In different groups the two centering constants in (8) cancel in the total price, and each individual centering constant cancels upon anchoring within the winning group.

We justify using this calculation on bounded arrays with estimates uniform as the trip horizon tends to infinity. Put $L_*=r^{-1}$ and fix an arbitrarily high power $P$. Use the construction of §2 on the strip $[-3,3]$ with the auxiliary list at scale three, independent of the true strip given the raw exterior. Discarding error at most $C_P L_*^{-P}$, organize the relevant trials into logarithmically many separated groups of logarithmic diameter. The log bounds refer to $L_*$. Here are details for use with several block faces.

* Allow endpoints at $\pm3$ in the enlarged boxes and middle positions in the corresponding enlarged middle tiles, within one group. For every terminal query use the same group as the winner. Restrict successive displacements on the finitely many fixed block intervals to logarithmic size, and all positions to enlarged neighborhoods of the tiles. The winning chords and queried arms obey these restrictions **with a margin exceeding any fixed constant** by (16), the auxiliary-list argument and reconnecting to the unit ball. Fix the displacement bounds before the merging distance. Allowing extra routes cannot improve on the actual unrestricted value.
* On every allowed chord the full arrays can be replaced by confined ones simultaneously except with the specified error by the correction bound and kinetic comparison. This holds also after bounded displacements of the arguments. Consequently independent arrays for the different groups compute the same output law to that accuracy. For the unmodified experiment use the same coupling conditionally on the raw exterior and list, averaging the failure probability over these data. It applies also with the gap filled independently given all connector arrays. In particular if $f$ is the expectation over the gap in this grouped experiment, centered by a fixed scalar of size at most $\|F\|_\infty$, then at zero parameters
$$
 \|f\|_2\le \|\mathbb E[F(X_r)\mid\text{raw exterior of the gap}]
                 -\text{same scalar}\|_2
                     + C_P L_*^{-P/2}\|F\|_\infty .             \tag{9}
$$
  Indeed couple the outer arrays first by confined restrictions and then the independent gap arrays. Conditional Jensen bounds the squared error by the mean squared output error. The auxiliary list uses an independent filling, so it does not change the true prediction. On excessive list size use a constant default.
* For parameters in a fixed small cube, undo the translations in (8) at the terminal faces of those blocks, and use the ordinary law under linear shear on the intervening intervals. This can be done **before** imposing restrictions by viewing each full array in coordinates translated separately at its two ends. For an ordinary interval from depth $s$ to $s-l$ with accumulated $a$, the old spatial coordinates are the new ones plus $sa,(s-l)a$ respectively. The old kinetic cost minus the new one is $-a\cdot(y-x)+l|a|^2/2$. This gives the preceding telescoping of linear terms, also for the interval on which the next (8) acts by first using $y+s_j a_j$ as its terminal argument. The paths in the old variables are now restricted by translated sets and translated displacement cutoffs. All changes in those constraints are bounded by a constant depending on $k$. The old ordinary winner and queried arms still fit on the margin event. All allowed paths still give legitimate competitors in the old arrays. To compare independent groups with the true trip use the same confinement coupling in these old coordinates. Thus the transformed expectation differs by at most $C_P L_*^{-P}\|F\|_\infty$ from the ordinary finite-trip expectation of $F(B_{r^\gamma v}X_r)$. Only the **expectations** have been compared. No differentiation of a failure probability is involved.

*Taking derivatives.* Conditional on the list and raw exterior at depth three, each pair of blocks, over all groups together, has a law curve as in the score estimate. By Track 159 Theorem 2.1, scaling the fixed blocks to unit length and using the product rule, bounds up to any fixed order cost at most $C L_*^{\eta'}$ for any $\eta'>0$. The finitely many extra product terms per derivative cost only logarithmic powers from the group count. Use a sufficiently small power of $L_*$ as the large parameter of the array theorem. At zero, the mixed derivative once in each $u_j$ is integration against the product of the $k$ scores. Conditional independence gives mean zero and $L^2$ norm at most $C L_*^\eta$ by taking $\eta'$ small. All these estimates may be used conditional on the fixed exterior, bounding the mixed derivative by Cauchy–Schwarz there and integrating. Equation (9) now bounds that derivative by its right side times $C L_*^\eta$.

For clarity, approximate the mixed derivative by a product of first forward differences of step $L_*^{-M}$ divided by $L_*^{-Mk}$. On the grouped law the error is at most $C L_*^{-M+\eta}\|F\|_\infty$ by the bounds to order $k+1$. The replacement by the ordinary tilted expectation costs $C L_*^{Mk-P}\|F\|_\infty$. At fixed $r$ pass to $T\to\infty$ on these **finitely many** expectations by Track 159 Theorem 3.1, and in (9) with scalar $\mathbb E_\Pi F(X_1)$ by Theorem 5. For the limiting ordinary tilted expectation the finite-difference error is $O(L_*^{-M}\|F\|_\infty)$ by Theorem 3. Choose $M>N+\eta+1$, then $P$ large compared with $Mk+N+2\eta$. This proves (7). $\square$

### Corollary 7. Five tests with quantitative lower bounds

Let $d_i=D(e_i)$, $i=1,2$, on the anchored unit pair. Under $B_v$ this vector increases by $v$. The five tests $d_i,d_i d_j$ for $i\le j$, multiplied by a common large smooth cutoff in $d$, have independent first and second rows after centering. Indeed the derivative matrix tends to that of the polynomials by the profile moments and $\mathbb E_\Pi d=0$ by exchange symmetry. The needed moments follow from the finite-trip comparison with logarithmic motion used for the far arms in Track 159 §4.3. Equivalently they follow from (16) and reconnection at unit duration. Invert this fixed matrix to get bounded tests dual to the five rows. On their span, for every $\eta>0$,
$$
 \|T_r F\|_2\ge c_\eta r^\eta
       \big(r^\gamma |J_1 F|+r^\beta |J_2 F|\big)                \tag{10}
$$
for all sufficiently small $r$. Here $J_1,J_2$ denote the vector and symmetric matrix, respectively. Sum (7) for the five rows and absorb the error using norm equivalence. In particular the second and fifth singular values, in the approximation-number sense for the centered Hilbert operator on the full inner pair, are at least $c_\eta r^{\gamma+\eta}$ and $c_\eta r^{\beta+\eta}$. For a rotation-invariant trace test one may average a cutoff quadratic with nonzero mean tilt Laplacian over the orthogonal group. Its Laplacian is unchanged. This supplies one scalar lower bound on the pair, with the same small loss.

The gain over just computing stationary tilt derivatives is that the right side of (7) uses the **ordinary conditional prediction at zero tilt**. A change of slope on an infinite face may be singular, and differentiating that infinite-face law would not give this estimate.

## 5. Lossless calibration using additivity along the selected path

This section changes the **inner observation**. Include the central path and action as in the compact extension of Track 159 §4. The exterior still needs only the two incoming prices. Let $X(s)$ denote the path position, $X(0)=0$, and put
$$
      W_{a,b}=X(b)-X(a),\qquad A_{a,b}=L_{a,b}(X(a),X(b)).
$$
The path is a through geodesic. In particular $W,A$ are additive, and their increments are jointly stationary by recentering at each level, as in Track 159 §4. They scale with powers $\xi,\kappa$ of time. All fixed moments on bounded intervals, including of the supremum of positions and subarc costs, are finite. For example compare to the trip of horizon $L^C$ with $C$ large for the desired failure probability $L^{-P}$ by Theorem 3.1 there. Use unit-interval motion and the correction bound in the polynomial aperture, giving logarithmic bounds, then vary $L$. It follows that $\mathbb E W=0$ by rotations and $\mathbb E A=0$ by additivity and $\kappa<1$.

### Proposition 8. The exterior sees the two additive increments

For $0<d<1$ both $\mathbb E[W_{-d,d}\mid\mathcal J_1]$ and $\mathbb E[A_{-d,d}\mid\mathcal J_1]$ are nonzero in $L^2$. The vector has a positive definite second moment matrix.

**Proof.** The same block calculation proving (7) applies at a fixed gap to a bounded smooth test of $(W_{-d,d},A_{-d,d})$. Under the deformation with velocity $a=v/\sqrt2$ the original position at time $s$ is the new position minus $sa$. The path transformation and action rule give
$$
            W\mapsto W+2da,\qquad
            A\mapsto A+a\cdot W+d|a|^2.                         \tag{11}
$$
This is also obtained by matching the path at the two translated faces and adding the kinetic difference. In the grouped proof retain the ordinary central strip to compute the path, with confined replacement as before. The deformation on that strip is a single linear shear. All parameters act on the two recorded increments by (11), so bounded smooth cutoffs of their coordinates have ordinary derivatives of the required orders by the moment bounds.

Here one needs nonvanishing for the **uncut** coordinates. To see it, use an auxiliary parameter $L_*\to\infty$ in the proof of (7), with the physical gap and $d$ held fixed. Clip a component of $W$ or the scalar $A$ smoothly at $L_*$, agreeing up to that size and bounded by $2L_*$. The proof gives the corresponding derivative bound with left side the derivative in (11), right side $C L_*^\eta$ times its centered prediction norm plus $O(L_*^{-2})$. Indeed the uniform error on bounded observations costs the extra $2L_*$, absorbed by increasing $M,P$, and the ordinary derivative bounds in the last finite-difference step are uniform by (11) and moments. If the uncut centered prediction vanished, the clipped prediction norm would decay faster than every power of $L_*$ by contraction. But a first derivative for the matching component of $W$ tends to $\sqrt2 d$, and a pure second derivative of $A$ tends to $d$. Both are nonzero. Rotation symmetry proves the matrix assertion. $\square$

### Theorem 9. Two lower bounds without exponent losses

For the small time interval $[0,h]$ let $r=h^\xi$. In the observation consisting of the two prices at depths $\pm1$,
$$
 \begin{split}
 \|\mathbb E[W_{0,h}/h^\xi\mid p_1]\|_2&\ge c\, r^\gamma,\\
 \|\mathbb E[A_{0,h}/h^\kappa\mid p_1]\|_2&\ge c\, r^\beta .
 \end{split}                                                     \tag{12}
$$
These are fixed scaled inner tests and the inequalities hold at all sufficiently small $h$. In fact either inequality holds with $\mathcal J_1$ in place of $p_1$.

**Proof.** Use outer faces at $\pm2$ and the interval $[-1,1]$. Proposition 8 and scaling give a strictly positive conditional norm $c_0$ of the total increment given $\mathcal J_2$, separately for either scalar increment or a component. For every $-1\le s\le1-h$ compare predictions before passing to the through limit. In the finite experiment the raw exterior at $s\pm1$ contains the raw exterior at $\pm2$. Conditional prediction of the increment is a function only of its two incoming prices, invariant under their common translation. Thus its norm dominates the norm of the prediction at the larger gap. Passing to the two norms uses Theorem 5 at each gap, with the original finite trip recentered at $s$ for the smaller gap. The compact-view convergence holds with these bounded differences of horizon lengths, and the proof of (5) uses the same bounds for comparable end distances. For unbounded increments one may first clip and then remove the clip on the limiting law. This proves
$$
  \|\mathbb E[I_{s,s+h}\mid\mathcal J_2]\|_2
       \le \|\mathbb E[I_{0,h}\mid\mathcal J_1]\|_2
$$
for $I=A$ or $W_i$. In particular no measurability of a winning position at $s$ with respect to the unmarked exterior has been assumed.

Partition $[-1,1]$ into $\lfloor 2/h\rfloor$ pieces of length $h$ and one leftover. By the triangle inequality and contraction the leftover costs $O(h^p)$, where $p=\xi$ or $\kappa$. Thus $c_0\le (2/h)\|\mathbb E[I_{0,h}\mid\mathcal J_1]\|_2+O(h^p)$. Divide the resulting lower bound by $h^p$ and use $(1-\xi)/\xi=\gamma$, $(1-\kappa)/\xi=\beta$. $\square$

The scalar in (12) transforms quadratically under shear. Subtracting $|W_{0,h}|^2/(2h)$ gives an invariant test but loses the additivity used in the proof. Neither (10) nor (12) would justify counting an **additional** scalar after the trace has been removed. The next question is precisely what this subtraction costs.

## 6. A shear-invariant scalar with an exact addition rule

The way to keep additivity is to correct the action by a **distributional time derivative**. The correction will use squared position inside an expectation over a fresh gap. This constructs a scalar on the two time faces, modulo a common translation. It concerns a specific prediction on those faces. The distinction from a test of $S$ on a spatial disk is essential.

For a bounded open time interval $I$ write $p_I$ for its two incoming prices. In a fresh fill let $X(s)$ denote the winning path in the coordinates of the given prices, and $dA$ its signed action increment in increasing time, used distributionally. For $f\in C_c^\infty(I)$ put
$$
 \begin{split}
 C_I(f;p)&=\mathbb E_{\rm fill}\left[
         \int_I f\,dA-\frac14\int_I f''(s)|X(s)|^2\,ds\right],\\
 \int_I f\,dA&=-\int_I f'(s) A_{a,s}\,ds,\qquad a=\inf I .
 \end{split}                                                     \tag{13}
$$
This does not require bounded variation of the action. The letter $C_I$ with interval subscript always denotes (13). A subscript consisting of a time and velocity as in (2) denotes a change of prices.

### Lemma 10. Coercivity in the through law

At every fixed $I$, for almost every price pair $p=(h,g)$ in the through law, there are $c>0,\nu>0$ and $N<\infty$ such that
$$
       h(x)+g(y)+\frac{|x-y|^2}{4|I|}
                   \ge c(|x|+|y|)^\nu-N .                      \tag{14}
$$
For $I=(-1,1)$, $c,\nu$ may be fixed. For $R\ge2$, off an event $O(R^{-c_0})$ with some $c_0>0$, the following bounds hold with fixed powers.

* The right side in (14) can use $N=R^C$, and the positive power lower bound without the subtraction (with a smaller constant) holds when $|x|+|y|>R^C$.
* On a ball of any fixed polynomial radius in $R$ the local unit oscillations of the prices, the position and subarc cost bounds of the central path on the unit strip, and the correction bounds on that strip cost at most powers of $1+\log R$. In the correction bound retain the short-duration factors as in Track 159 (1).
* For any fixed log power $B$, the pairs within $(1+\log R)^B$ of the least value of $h(x)+g(y)+|x-y|^2/4$ have logarithmically bounded displacements, and their positions are covered by at most $(1+\log R)^D$ unit tiles, for a suitable $D$.

**Proof.** First, in the anchored through law at time zero,
$$
  \mathbb P_\Pi\{\inf_{R\le |x|\le 2R}(H_0+G_0)(x)
                                    \le R^{\alpha/2}\}\le C R^{-c_0}.     \tag{15}
$$
In units of width $R$ compare the fixed enlarged view to an ordinary long trip of horizon $R^A$ by Track 159 Theorem 3.1 with the compact extension. The two visits have separation at least one, in these units, and slack $R^{-\alpha/2}$. To apply Track 159 (7) cut down first to a unit central strip using the auxiliary list at scale one, with large parameter a sufficiently large fixed power of $R$. The list and all logarithmic enlargements are independent of this strip given the raw exterior, and cover both visits off an arbitrarily small polynomial error, by (16) and the two-way repair. One can equivalently use the polynomial-horizon packing argument of §2 here. Both arms have logarithmic motion on this strip. Apply the logarithmic-box version of (7) as in the proof of (17) there, taking the short time $R^{-e}$ with $0<e(4\xi+\kappa)<\alpha/2$ and fixed separation one. The bound is $C(1+\log R)^C R^{e(4\xi+\kappa)-\alpha/2}$ plus the exceptional probabilities. This proves (15).

For the second bullet compare the view of polynomial radius in $R$ to a trip with a still larger polynomial horizon. The TV error can be taken below any required power by increasing the horizon exponent, using dilation for that view. In the finite trip the root lies in a polynomial aperture with the same reliability. The ordinary simultaneous correction bound applies there down to short times. For spatial unit oscillations and for time differences of a price over bounded times compare optimizers by reconnecting a fixed larger unit of time away. The final unit motions are logarithmically bounded by Track 159 §1, since the total chord velocities from the prescribed far endpoints are bounded on this range. This also proves a logarithmic bound for
$$
 (h+g)(x)-(H_0+G_0)(x)
$$
uniformly on that ball, with the respective anchor subtractions included. These estimates concern the actual through field, without assuming the observed cost array is ordinary after selection.

Apply these bounds and (15) on dyadic shells starting at $R$. Summing their failures gives $O(R^{-c_0})$ after decreasing $c_0$. Thus $h(x)+g(x)\ge |x|^{\alpha/2}/C$ outside a fixed multiple of $R$, and it is bounded below by a negative logarithmic power inside by nonnegativity at time zero. On each enlarged shell the change of one price from $x$ to $y$ costs at most $(1+|x-y|)$ times a logarithmic power in $2+R+|x|+|y|$ by subdivision. Start with the larger-norm endpoint, and absorb the displacement by the kinetic term. This gives the first bullet, for example with $\nu=\alpha/3$, and almost sure (14).

For the third bullet all deterministic candidate pairs are in a polynomial ball by (14) and the trial at the origin. Their displacements are logarithmic by the same subdivision and comparison with the diagonal at the same endpoint. On the simultaneous correction event, their true priced costs are within a logarithmic slack of the actual minimum. Indeed the actual minimizing endpoints are also in the ball by central motion, and the cost correction is logarithmic on every candidate. Their geodesic middle positions are within logarithmic distance of their endpoints by kinetic comparison. The packing estimate for actual near visits with this enlarged slack is (16) of Track 159 with the large-slack extension and the packing clause, choosing its log power after the slack. To pass to $\Pi$ only positions and prices on a polynomial ball and the ordinary winner there need be kept. More explicitly, on the finite trip the middle near visits on that ball satisfy the bound relative to the value at the winning point, and the event for near visits there is a function of the two rooted prices on the ball. Pass by local TV with an enlarged tile count allowing for translation of the grid. This proves the claimed covering. All assertions extend to a fixed translated time window by stationarity seen from the path, shifting the spatial origin if necessary. $\square$

### Theorem 11. The scalar is integrable, invariant and consistent

For $I=(-1,1)$, (13) defines a continuous linear map of test functions to every finite $L^p(\Pi)$, with bound $C_p(\|f'\|_1+\|f''\|_1)$. It is invariant under common spatial translations, under rotations and under the opposite face shear (2). The corresponding translations of time and scalings give the assertion on any fixed interval. It is also invariant under reversal for a time-symmetric $f$ on a symmetric gap, with the two faces exchanged.

For $J\subset I$, $f$ supported in $J$, the following is an exact consistency identity. Take a fresh fill of $I$, retaining the prices arriving at the two ends of $J$. Then
$$
                 C_I(f;p_I)=\mathbb E_{\rm fill\ I}
                                      C_J(f;p_J).               \tag{16}
$$
In particular
$$
          \|C_I(f;p_I)\|_{L^p(\Pi)}\le\|C_J(f;p_J)\|_{L^p(\Pi)}.            \tag{17}
$$

**Proof.** At fixed prices satisfying (14), all fresh positions and subarc costs have finite moments of every order by the correction bound and comparison at zero. A piecewise linear translation $u$ supported in the interior, zero at the ends, gives
$$
                \mathbb E_{\rm fill}\int_I X(s)\cdot d u'(s)=0.            \tag{18}
$$
In fact the first variation of the kinetic correction of the old winning path is $-\int X\cdot du'$ by summation by parts. The quadratic cost is deterministic. Use both signs of the trial displacement and the unchanged law of the minimum. Thus $\mathbb E_{\rm fill}X(s)$ is affine, by using triangular $u$. This also works for an endpoint-pair restriction and for the path in one of finitely many independent trial regions, multiplied by the indicator that it wins. In the latter case shear only that copy with ends fixed and apply the trial inequality to the overall minimum. For ties use a fixed selection, since the two opposite trials use the same old winner.

By (18) the mean in (13) is unchanged by subtracting any constant spatial center. On shearing by velocity $a$ about time zero the path changes to $X(s)+sa$, and $dA$ acquires $a\cdot dX+|a|^2 ds/2$. Integrating by parts, the change in (13) before taking expectations is
$$
             -\tfrac12\,a\cdot\int_I (s f(s))''X(s)\,ds .
$$
Its mean vanishes by (18). This proves invariance including the factor $1/4$. Formula (14) continues to give coercivity after the shear with the full kinetic term, by keeping part of the quadratic term to absorb linear displacement costs. Rotation and reversal follow directly. The correction is generally **not** invariant before the fresh expectation.

*Moment estimate.* A bound on the raw second moment of the distance from the old root to a new one would be unwarranted. We give the localization argument for the conditional mean. On the good price data of Lemma 10, all fixed conditional moments of the supremum of $|X|$ and of the absolute subarc costs are at most polynomial in $R$ by (14), the correction estimate in the independent field, and the trial at zero. Except with conditional probability $O_P(R^{-P})$ for any prescribed $P$, the winning endpoints have logarithmic displacement and lie in the deterministic candidate set of the third bullet for a sufficiently large fixed $B$. Indeed first truncate the fresh correction constant at a logarithmic power. Coercivity puts the minimizer in a polynomial ball and the correction there is logarithmic. Use the same estimate for the deterministic minimizing pair. The initial exponents for the polynomial moment bounds do not depend on $B$.

Cover the deterministic candidate set by the indicated tiles, merging into groups at a logarithmic distance larger than the displacement and motion bounds. Use as admissible pairs precisely the candidate pairs in each group. Each group has logarithmic diameter and lies in a separated enlargement within which all such geodesics stay, except with failure $O_P(R^{-P})$. Compute the competing group minima on independent full copies. This couples to the actual answer off that error by first using confined actions. The sum of the errors in (13) is bounded by the test norm times $O(R^{-1})$ by Cauchy–Schwarz and the polynomial moment bounds, taking $P$ large. In the copies these bounds follow also directly from the polynomial endpoint range, the log count and the ordinary corrections. All the quantities used to form the groups are functions of the prices, before filling. Covers may be taken on a fixed grid with fixed merging rules.

In the independent experiment subtract the center of the **winning group** in the squared-position term. This costs exactly zero in expectation by the group version of (18). The remaining squared position and the action increments have expected absolute values bounded by a logarithmic power, from the group diameters, candidate displacement bound and motion. Thus the conditional mean is bounded by a logarithmic power times the test norm off an event of probability $C R^{-c_0}$. Take $R$ dyadic to get every finite moment. The same proof gives the bound simultaneously on the test unit ball, since it controls the expectation of the absolute centered terms in the copies. All estimates use only the prices for defining the good set, taking the induced properties of those prices in Lemma 10.

*Tower.* At a fixed outer pair the ordinary independent subslabs allow conditioning on the two parts outside $J$. The observable on the right of (13) then uses the winning segment of the subproblem in the same coordinates. Subtracting the new root from the position in the **conditional mean** is legitimate by (18). This gives (16). To take norms, the new prices after the independent fill, translated by its new winner, have the original law on the two inner faces. This is the exchange argument of Theorem 5, with a compact inner time window retained. For details, any extra queried arm to a fixed compact space-time window about the new root stays in a tight aperture back to the outer faces by the ordinary marginal motion and reconnection estimate, just as in Lemma 4. Thus the compact restrictions in that proof still apply. The test in (16) is translation invariant, so ordinary Jensen gives (17). For $J$ off center one may translate again by the winning path at the new center time. The translation-invariant law of its prices is the same by stationarity along the through path. $\square$

## 7. Six independent responses on the time faces

In addition to (13), define a vector and a symmetric matrix
$$
 \begin{split}
 V_I(f;p)&=-\mathbb E_{\rm fill}\int f'(s)X(s)\,ds,\\
 Q_I(f;p)&=\frac12\mathbb E_{\rm fill}\int f''(s)X(s)X(s)^\top\,ds .
 \end{split}                                                     \tag{19}
$$
In particular $C_I=\mathbb E_{\rm fill}\int f\,dA-\tfrac12\mathrm{tr}\, Q_I$. All three have (16) and (17) and the moment bounds of Theorem 11. For $Q$ use (18) entrywise when subtracting the group center. For $V$ the center cancels even before taking the expectation.

Write $m_f=\int f(s)ds$. Under a common shear of velocity $a$ on the gap, the transformations are
$$
   V\mapsto V+m_f a,\qquad
   Q\mapsto Q+aV^\top+Va^\top+m_f aa^\top,\qquad C\mapsto C .     \tag{20}
$$
Indeed $\mathbb E_{\rm fill}X(s)=u+vs$ for some $u,v$, and $V=m_f v$. Substitute this mean in the cross terms of the transformed second moment. There is no identification of $Q$ with $VV^\top$ or a positive matrix.

All these tests have mean zero in the through law. In detail the mean of any one component is a distribution on smooth compactly supported time tests on the line, independent of the containing gap by (16) and exchange. It is translation invariant by level stationarity. Hence it is a constant multiple of $m_f$ (differentiate translations and take a compactly supported primitive of a test of integral zero). Under $s\mapsto hs$ with the test transported as $f(s/h)$, the actual multiplication factor is $h^\xi$ for $V$ and $h^\kappa$ for $C,Q$, using $2\xi-1=\kappa$. Neither factor agrees with $h$ for all $h$. This proves centering. In particular one should not average the absolute squared position in the old root frame and then differentiate it without justifying the interchange.

### Lemma 12. Testing a zero relation on point bridges

Fix $I=(-1,1)$ and a smooth time test with compact support there. Any linear relation among (13) and (19) holding almost surely for $p_I$ under $\Pi$ holds on every ordinary point bridge with end positions in a prescribed countable set.

**Proof.** We need both the freedom to place wells and control at infinity. First sample the outer price pair at $\pm2$ under $\Pi$, forget the root as in Theorem 5, and fill inward to $\pm1$ with independent ordinary slabs. Translation invariance of all the tests and exchange of the full refilled experiment show that the relation holds for almost every such pair of annular slabs, given almost every outer pair. Fix one outer pair with this property, with (14) at length four, and with absolute growth of each price bounded by $K(1+|x|)^a$, $\alpha<a<1$. The last bound follows by dilation on dyadic shells, the compact-view moment bound and level stationarity (or unit time reconnection to the time-zero prices). Constants here may depend on the fixed pair.

We justify the limiting price change explicitly. Evolve from the fixed pair up to distance $\delta$ from the target faces, using ordinary slabs. For a countable sequence $\delta\downarrow0$ these preliminary evolutions can use the same two ordinary fields. Fix a typical realization for which the almost sure relation still holds for the independent final $\delta$ layers for every member of the sequence, by Fubini. Write $h_\delta,g_\delta$ for the preliminary prices. They converge locally uniformly by continuity and coercivity, have a common absolute growth bound of the preceding type up to a change in $K$, and retain a bound
$$
 h_\delta(x)+g_\delta(y)+|x-y|^2/8
             \ge c'(|x|+|y|)^{\nu'}-N'.                         \tag{21}
$$
For the latter combine the two kinetic costs of lengths at most one with the displayed length-four kinetic cost. Their total duration is at most six, while the initial negative allowance in (14) is a length-eight kinetic cost. Thus a fixed fraction of the two displacement squares can be kept, paying for the spatial logarithms in the ordinary correction bound and for transferring the positive power to $x,y$. The same argument with both complete length-one arms has the same slack.

Choose target sites $x_*,y_*$ and a large fixed saving parameter $M$. In the last layers impose a cheap trip at the respective site with saving $M+h_\delta(x_*)$ or $M+g_\delta(y_*)$. Normalize each resulting price by adding $M$. Here and below a saving is the positive amount subtracted from the cost. The one-site construction is the one in Track 159 (34) and Track 162 §9.2, using *Pairs*, “Short fast trips” and the simultaneous lower estimates of “A finite list of prescribed minima”. We detail the uniformity needed for this application.

For a saving $b_*>0$ put $H_*=b_*/q(\delta)$ and $r_*=H_* w(\delta)$. The confined crossing inside radius $r_*/4$ has positive probability, and one can impose the kinetic lower tests with deficit $b_*+o(1)$ in the enlarged $3r_*$ tube as in those constructions. The error can first be chosen fixed and then sent to zero. The data avoiding the inner tube of radius $r_*$ obey the ordinary lower correction bound with a fixed large constant on an event of positive conditional probability by separated-tube independence and the relative error of the lower tests. Use the independent layers for the two faces. Equivalently take a sequence of positive-probability events as in the prescribed-minima construction with accuracy tending to zero. For each fixed $M$ make $\delta$ as small as needed. The preliminary profiles have a common modulus at the two sites. The savings may also be taken with the limiting preliminary prices, with an $o(1)$ error there.

A path missing the tube has normalized price at least $M$ plus its preliminary price evolved with the kinetic lower bound and ordinary logarithmic errors. A visit followed by an exit from the enlarged tube pays at least $2 H_*^2 q(\delta)-b_*-o(1)$ between entrance and exit, retaining half the displacement penalty if necessary with a smaller positive constant. This dominates the fixed savings. For multiple visits use the bound $C(n+2)^{1-\kappa/2}$ for the negative errors on bounded exterior pieces with $n$ completed exits, from total duration and the short-time correction bound, as in Track 162 §9.2. The initial and final unbounded pieces keep a fixed fraction of the kinetic penalty to absorb their logarithms. A final visit without exit ends within $3r_*$ and has normalized price at least $-o(1)$ by the incoming modulus and the short kinetic penalty. The crossing trial at the target attains at most $o(1)$.

For clarity, these comparisons give the following bounds along a diagonal sequence $M\to\infty$, choosing $\delta$ last. Outside the two shrinking target neighborhoods the corresponding normalized price is at least $M-C(1+|x|)^a$ separately, and when both prices are evaluated outside those neighborhoods their sum plus $|x-y|^2/8$ is bounded below by
$$
              2M+c''(|x|+|y|)^{\nu''}-C .
$$
For no visits this follows from the length-six versus length-eight calculation above with the preliminary ordinary pieces included. For a completed exit to a remote endpoint retain the kinetic cost of the final trip from a bounded site over time at most $\delta$. It dominates any required power up to one of the remote endpoint, as well as an extra fixed power of its norm to absorb the other price's possible negative growth using $|x-y|^2/8$. The exit payment pays the fixed savings before taking $\delta$ smaller. If only one final endpoint is in a target neighborhood, the other is controlled by its separate lower bound and the displacement square. These bounds have constants independent of $M$ after the diagonal choice. They yield a common (14), as well as divergence on compact sets away from the target at either end. The base point of each added constant is immaterial.

For each pair of positive-probability final-layer events choose a realization satisfying the almost sure relation. In an independent fresh gap these prices force the optimizing endpoints to $x_*,y_*$. Indeed compare with the target trials, use the common coercive bound to localize, and use the lower bounds on and off the shrinking neighborhoods. The same bound and kinetic motion give all the moment dominations for (13) and (19), uniformly over the sequence. Compactness of minimizing paths and uniqueness for the point bridge give uniform convergence of the path in the fresh field almost surely. One can use uniqueness at each rational interior cut by Track 159 (7), then continuity. The action increments on compact interior subintervals converge by the continuous array and additivity. Consequently all the conditional means converge, proving the claimed transfer. $\square$

### Theorem 13. A nonzero extra scalar and an exact rank lower bound

There is a single smooth, even, nonnegative time test $f$, compactly supported in $(-1,1)$, such that the two entries of $V$, three entries of $Q$ and scalar $C$ in (13), (19) are linearly independent in $L^2(\Pi)$ at this gap. In particular $C$ survives on the subspace invariant under rotations, time reversal and face shear. The proof does not assume a rank or mixing statement in the Palm law.

**Proof.** Take smooth cutoffs $f_n$ equal to one away from endpoint layers of width $2/n$, zero in layers of width $1/n$, with first and second derivatives bounded by $C n$ and $C n^2$. On a point bridge of displacement $2v$ the path is the linear chord plus the translated zero-end bridge by shear. The latter is centered by symmetry. Its mean squared norm at distance $u$ from an endpoint is at most $C u^{2\xi}(1+|\log u|)^C$ by endpoint motion. Thus
$$
 V(f_n)\longrightarrow 2v,\qquad
 Q(f_n)\longrightarrow 2vv^\top,\qquad
 C(f_n)\longrightarrow m_*=\mathbb E L_{-1,1}(0,0)>0 .           \tag{22}
$$
Indeed the fluctuation term for $Q$ costs $O(n^{1-2\xi}(1+\log n)^C)=o(1)$. The action integral tends to the full action by continuity at the endpoints and the moment bounds, and the kinetic contribution cancels exactly against half the trace. Positivity follows for example from the free-start lower bound in the dilation note, or from scaling and strict gain by optimizing the middle site over the forced zero midpoint. In the latter argument a prescribed midpoint is a.s. not the unique random winner by location smoothing, or one can make a nonzero midpoint strictly cheaper with positive probability by the prescribed cheap trips. Thus $2^\kappa\mathbb E L_{0,1}(0,0)<2\mathbb E L_{0,1}(0,0)$.

Test the six velocities $0,\pm e_1,\pm e_2,e_1+e_2$. The limiting matrix in (22) is invertible by elementary quadratic interpolation. So it is invertible for some fixed finite $n$. Lemma 12 proves independence at that $n$. $\square$

### Theorem 14. Six lower bounds without power losses

Let the inner observation consist of the two incoming prices at depths $\pm h$, the outer observation of those at $\pm1$, in one through sample, $0<h<1$. Either observation may be reduced to the common-translation-invariant sigma-field. Use the centered conditional operator from inner to outer in the respective $L^2$ spaces, and let $r=h^\xi$. Then
$$
                  \sigma_2\ge c r^\gamma,\qquad
                  \sigma_6\ge c r^\beta .                       \tag{23}
$$
On rotation- and time-reversal-invariant tests there are two independent scalar directions with lower bound $c r^\beta$. On additionally imposing shear invariance there is at least one with this lower bound. More precisely the last statement is witnessed by the explicit function (13), evaluated on the inner prices in inner units. Its prediction on the translation-invariant outer observation is shear invariant as a function of the outer prices. These bounds concern fixed tests after scaling. They are not obtained by using ever more distant windows of the inner observation.

**Proof.** Denote any component in (13), (19) by $B_I(f)$ and its time homogeneity by $p=\xi$ or $\kappa$. The test on the inner prices at times $\pm h$ is $h^{-p}B_{(-h,h)}(f(\cdot/h))$. By dilation the Gram matrix of the six tests is fixed, positive definite by Theorem 13. Conditional expectation on $\mathcal J_1$ is exactly
$$
                 h^{-p}B_{(-1,1)}(f(\cdot/h)) .                 \tag{24}
$$
To verify this version of (16), test against any bounded translation-invariant function of the outer prices. Replace the sample by the independent refill as in (6). The new inner prices have their original law after rerooting. Both functions discard the common spatial translation. Condition on the annuli and use (16). Moment bounds justify the unbounded tests. The same argument applies to two nested gaps with different centers.

To get a lower estimate for (24) at the prescribed center take $I=(-L,L)$ and $g(s)=f(s/L)$, with $L$ a fixed large number so $\mathrm{supp}\,g\subset[-L+1,L-1]$. The six $B_I(g)$ are independent by dilation. For any coefficients $a_j$ (one per component), define $b_j=a_j h^{1-p_j}$. By translation along the path and the tower, for every $s$ in the support,
$$
 \left\|\sum_j b_j B_{I,j}\big(h^{-1}f((\cdot-s)/h)\big)\right\|_2
 \le \left\|\sum_j a_j h^{-p_j}B_{(-1,1),j}(f(\cdot/h))\right\|_2 .
$$
Indeed predict first at the gap $(s-1,s+1)$ and then at $I$, using translation invariance of the functions to discard the spatial shift. Integrate with weight $g(s)$ and use Minkowski. The new test on the left is $g*(h^{-1}f(\cdot/h))$, converging with all derivatives to $m_f g$. Hence by the norm bounds of Theorem 11 and independence the left norm after integration is at least $c|b|$ uniformly for small $h$. This proves the claimed lower bound on every linear combination, with the appropriate column factors. The minimax principle gives (23) for small $h$, which is the claimed asymptotic statement. For intermediate $h$ one may use nested prediction and dilation, or only retain the small-$h$ conclusion.

The scalar subspace uses $C$ and $\mathrm{tr}\,Q$. Formula (20) leaves $C$ fixed, including in (24). The two components of $V$ have homogeneity giving $h^{1-\xi}=r^\gamma$ and the remaining four give $h^{1-\kappa}=r^\beta$. $\square$

## 8. Duration smoothing of a continuum cost array

There is a way to take the time derivatives in (13) and (19) as actual functions inside the gap. It uses a different parameter in the proof of Track 159 Theorem 2.1. We need regularity of the **joint cost array**, since the winning endpoints are chosen by optimization.

### Theorem 15. Smooth dependence on duration

For $0<t_0<t_1<\infty$ the probability measure
$$
          m_t=\mathcal L\big((L_{0,t}(x,y))_{x,y\in B_M}\big)
$$
on the space of continuous arrays is $C^\infty$ in variation on $[t_0,t_1]$. For every fixed $j,H$ and $\epsilon>0$ its $j$th derivative costs at most $C_{j,H,\epsilon}R^\epsilon$ if $M\le(1+\log R)^H$, $R\ge2$. Only the continuum estimates and the proof inputs of Track 159 §§1–2 are used.

**Proof.** First change the duration by $u$, $|u|\le h^A$, $h$ small dyadic and $A$ sufficiently large. On a uniform interior mesh interval of duration $h$ (or $h$ times a fixed bounded scale factor) replace just this duration by $h+u$. Keep all other pieces and concatenate in order. The full law for every such choice is the array at the new duration. In particular averaging the error over the mesh does not mix different target laws.

We spell out the comparison with Track 159 §2.2, whose estimate (4) was for a linear cost. Scale the total base time to one. The two end lists from the end quarters are **identical**, since neither end quarter changes. The exterior formed by deleting the mesh interval is identical, including all the shortened prices and their minima. In the two problems the internal layer has comparable duration. The step trial at a shortened winner, the end reconnections and the displacement bound use $q(h+u)\asymp q(h)$ and $w(h+u)\asymp w(h)$ only. Thus the same included sets, components $V,V^+$ and assignments work with the same exceptional powers after enlarging logarithmic constants. More explicitly the required slack in the shortened problem is a logarithmic multiple of $q(h)$ in either case. The component count is the unchanged shortened near-competitor estimate of *Midpoints*. The witnesses for incompatible exterior prices are the unchanged two disjoint prefixes or suffixes at nearby shortlisted positions. Inserting a zero-displacement step of the **base** length $h$ gives the same slack $q(h^{1-2\nu})$ times logarithms for the witness count of *Pairs* as in Track 159 §2.2. No witness count in a time-inhomogeneous field is required. The argument for independence uses confinement for both comparable durations. In particular each component needs only one scalar priced crossing and the map from the list of scalars to the final array is common to the two laws, including the exterior costs. These statements use the fixed logarithmic aperture convention of Track 159. The averaged exceptional probability is $O(h^c)$ for some $c>0$.

Here is the change in the scalar estimate. In base step units and after a common translation, both endpoint sets are inside $B_{h^{-C_1}}$ for a fixed $C_1$, by the component diameter bound. Couple the full arrays for step durations $1$ and $1+u/h$ in one continuous field. The positive-duration space-time Hölder bound from *Midpoints*, “Bounds on motion”, gives
$$
 \mathbb E\sup_{x,y\in B_{h^{-C_1}}}
       |L_{0,1+u/h}(x,y)-L_{0,1}(x,y)|
                       \le C h^{-C_2}(|u|/h)^\lambda
$$
with fixed $\lambda>0$. This bounds the mean absolute difference of the priced minima for **any** exterior prices. Each marginal satisfies Track 159 §2.1's good-submeasure derivative estimate uniformly by scaling, with bend mesh of order $(1+|\log h|)^2$. Convolve at width $h^D$ in the common base units. The two smoothing errors cost at most $C h^{D-C_3}$ plus a superpolynomial error, and the difference of the convolutions costs at most $C h^{-D-C_2}(|u|/h)^\lambda$. First choose $D$ and then $A$ to pay for the polynomial number of components. This proves an $O(h^c)$ comparison in variation. It does not assert that the law of a path is continuous under changing the duration.

Choosing $h\asymp |u|^{1/A}$ gives a Hölder estimate of some fixed order $c'>0$ on logarithmic apertures at $|u|^{-1}$. The powers are independent of the logarithmic aperture exponent as in Track 159 §2.2 (enlarge the fixed polynomial bounds on the component radii by a fixed small power to absorb logarithms). The argument is uniform on compact positive base durations.

To raise the order, split the interval into $k$ equal blocks. On any subset of the blocks increase the durations by $u$ each. The law at the end is exactly $m_{t+j u}$ for a subset of size $j$. For all $2^k$ compositions restrict intermediate faces to logarithmic balls, with a larger fixed exponent depending on the prescribed error power. The field bound and kinetic excess give any required power of $|u|$ for the variation error, simultaneously for all outer endpoints. The alternating sum of the truncated laws is the image of the product of the $k$ signed block differences by the same minimization map. Hence
$$
                  \|\Delta_u^k m_t\|_{\rm TV}\le C_k |u|^{k c'} .
$$
Here $k$ is fixed, and the same smaller $c'$ works for all $k$. To pass to derivatives, localize in duration on a slightly larger compact subinterval of positive times. On a frequency annulus $|\omega|\asymp N$ divide its smooth multiplier by $(e^{i c_1\omega/N}-1)^k$ with a small fixed $c_1$. The inverse kernel after $j$ derivatives costs $O_{j,k}(N^j)$ in $L^1$, with arbitrary power tails away from zero. This bounds the differentiated piece by $C_{j,k} N^{j-kc'}$ plus arbitrary negative powers in the interior. Use $k c'>j+1$. For the claimed aperture bound start these estimates at $N=R^\rho$ for any small fixed $\rho>0$, increasing the log aperture exponent as necessary. The undifferenced low-frequency part costs $C R^{\rho j}$. The uniformly converging series in variation gives the derivatives, with the original law identified by continuity. This proves the theorem. $\square$

## 9. Exact modes of the time-face transition

For the common-translation-invariant observation there is now a strengthening of Theorem 14 to an exact operator equation. In particular no rate assumption on Palm mixing is needed for the existence, linear independence or normalization of the extra scalar.

### Theorem 16. The six densities are smooth in the interior

Write $B_I(f)$ for the vector of the six tests. There are densities $b_I(s)=(v_I(s),q_I(s),c_I(s))$, smooth in $s\in I$ with values in every fixed finite $L^p$ of the through law, such that
$$
          B_I(f)=\int_I f(s)b_I(s)\,ds.                        \tag{25}
$$
In particular $v_I$ is constant in $s$. For fixed typical prices, in the interior the formulas are
$$
 \begin{split}
 v_I(s)&=\partial_s\mathbb E_{\rm fill}X(s),\\
 q_I(s)&=\tfrac12\partial_s^2\mathbb E_{\rm fill}[X(s)X(s)^\top],\\
 c_I(s)&=\partial_s\mathbb E_{\rm fill} A_{a,s}
                         -\tfrac12\mathrm{tr}\, q_I(s).
 \end{split}                                                     \tag{26}
$$
These are derivatives of ensemble means. In particular no derivative of a sampled geodesic occurs.

**Proof.** At fixed prices satisfying (14), cut the fresh gap at $s$ in a compact interior interval. The two independent arrays of lengths $s-a$ and $\sup I-s$ determine all three quantities before differentiation by minimizing over the two ends and the cut. For a truncation to bounded spatial sets this is one fixed measurable map independent of $s$. The action to the cut can be clipped first. One may use a measurable tie choice. An unrestricted unique optimizer retained by the truncation gives the original quantities. At a fixed such price pair, restrict to balls of radius $(1+\log R)^H$ with $H$ large. Coercivity, the stretched exponential correction bound and kinetic motion imply errors below $C_P R^{-P}$ for any fixed $P$ by increasing $H$, uniformly over the interior interval. Indeed the size of the winning endpoints is polynomial in the fresh field constant with a constant depending on the price pair. Clip the subcost at a still larger logarithmic power. Theorem 15 gives all fixed derivatives of the approximating means with bound $C_{j,\epsilon}R^\epsilon$. Comparing successive dyadic approximations by interpolation gives ordinary smoothness in the interior. This justifies (26) pointwise.

For the $L^p$ assertion we must avoid paying for distant group centers. Use precisely the independent group experiment in Theorem 11 at parameter $R$. Given good prices the raw moment errors of the coupling can be made $O(R^{-P})$ for any prescribed $P$ by increasing the reliability, since the raw conditional moment bounds are only polynomial in $R$. The candidate set and groups are chosen for the whole gap and do not depend on $s$. In the independent experiment center the path about its group's representative. The distributional expressions (13), (19) are unchanged by this centering by (18), **before** making any cut truncation. Compute the centered quantities
$$
       X(s)-x_g,\quad (X(s)-x_g)(X(s)-x_g)^\top,\quad A_{a,s}
$$
in the winning group $g$. Restrict the cut to a logarithmic ball about each representative and clip the subcost at a logarithmic power. Both operations together cost $O(R^{-P})$ in each mean by uniform motion and the correction bound. For the approximations, the map from the pairs of arrays to the recorded variables is again fixed, including comparison of the group scores with all original prices. Its output bound is now logarithmic, irrespective of how large the score offsets are. Theorem 15 and the product rule give bounds $C_{j,\epsilon}R^\epsilon$ for derivatives of the **means**, since the number of copies is logarithmic. Use their first and second derivatives in (26), and set the approximant to zero on bad prices.

For detail on interpolation, by running this construction at $R^D$ for a fixed sufficiently large $D$, the approximating densities $b_R$ satisfy on any compact interior interval, for arbitrary prescribed $P,j,\epsilon>0$,
$$
 \left\|B_I(f)-\int f b_R\right\|_p
       \le C R^{-P}(\|f'\|_1+\|f''\|_1),\qquad
 \sup_s\|\partial_s^j b_R(s)\|_p\le C_{j,\epsilon}R^\epsilon .
$$
For the bad prices use their polynomial probability and the $2p$ bound of Theorem 11. The freedom to take $D$ large is compatible with Theorem 15 by decreasing its exponent. Compare $b_R,b_{2R}$ after convolution at time width $R^{-1}$ on a slightly smaller interior interval. The difference at order $j$ costs $O(R^{-P+j+2})$ from the first inequality. Removing the convolution on the two smooth approximants costs $O(R^{-1+\epsilon})$ by their next derivative. Take $P>j+3$ and $\epsilon<1/2$. Dyadic summation gives the claimed smooth $L^p$ version. Its pairing with every test is (25). Testing a countable dense family and using the continuous fixed-price versions identifies the formulas also at every prescribed interior point. For example convergence in $L^p$ of localized smooth averages and almost sure convergence to the continuous fixed-price value give the same random variable. $\square$

### Theorem 17. An exact six-dimensional subspace

Let $I_1=(-1,1)$, $p=p_{I_1}$, and write $v,q,c$ for (26) at time zero on $I_1$. For $b>1$ put $h=b^{-z}$. Use the following operator $K_b^{\rm P}$ on the closed subspace of $L^2$ generated by translation-invariant functions of $p$. Given $p$, fill independently down to $\pm h$, rescale both prices to unit coordinates and evaluate the function there. Equivalently evaluate on the two prices in the through sample and predict from $\mathcal J_1$. Then these are contractions forming a multiplicative semigroup, and
$$
 \boxed{\quad K_b^{\rm P}v=b^{-\gamma}v,\qquad
              K_b^{\rm P}q=b^{-\beta}q,\qquad
              K_b^{\rm P}c=b^{-\beta}c.\quad}                   \tag{27}
$$
The six scalar entries are centered, linearly independent and in every finite $L^p$. In the rotation-invariant sector there are at least two independent quadratic-order eigenfunctions, $\mathrm{tr}\, q$ and $c$. The latter is invariant under the face shear and reversal. Among linear combinations of the six specified formulas evaluated also on sheared prices, only multiples of $c$ are shear invariant. See §14 for a necessary qualification about equivalence classes.

**Proof.** Equivalence of the two operators follows by the exchange proof of (24) for every bounded translation-invariant test. In particular the operation descends to equivalence classes and is contractive by Jensen and dilation invariance. The image is translation invariant by spatial stationarity. Successive independent annuli compose by the ordinary minimum composition and dilation. Approximation gives the statements on the closed subspace. This operator does not describe the conditional law given a prescribed winning mark.

Taking smooth delta approximations in (16), (24) is legitimate by Theorem 16 and contraction. Thus, for each component, prediction of $b_J(s)$ from the outer translation-invariant observation is $b_I(s)$ at the same physical time. Under rescaling of the smaller gap to unit size the density is multiplied by $h^{1-p_j}$, where $p_j$ is its time homogeneity in Theorem 14. This proves (27). The same argument applies with shifted inner center time.

Suppose a linear combination of unit densities vanishes. By (27) the relations split into the two homogeneities (apply one fixed $b>1$ and subtract). For each resulting relation take a smaller gap centered at any $s\in I_1$ and use the law under recentering at that level. By scaling the relation holds in that gap, with the same coefficients. Prediction then gives the relation on $b_{I_1}(s)$ for all such $s$. Integrate against the test of Theorem 13 to get a contradiction. Centering follows from (25) and centering in §7. Now (20) for densities has $m_f$ replaced by one. This proves the claimed symmetry statements for the specified representatives, including the absence of other invariant combinations in their span. $\square$

In particular the lower estimates (23) hold for every $b>1$ with $r=1/b$, directly on the six-dimensional space by norm equivalence. Differentiating (25) in the center time before predicting gives eigenvalues $b^{-\beta-jz}$ for any nonzero $j$th time derivatives of $q_I,c_I$ at the center. This last assertion is an implication only. No nonvanishing for those derivatives is needed.

## 10. Identification by changing the law on a single subinterval

The constant in (13) has a physical meaning. It is the derivative with respect to the parabolic amplitude of **one piece of the metric**. Thus it can be evaluated without differentiating any singular Palm density.

Let $F_T(p)$ be the mean priced minimum over duration $T$ at fixed prices $p=(h,g)$. For an interval $I$ of length $T$ and an interior subinterval $[u,v]$ write $F_I^{[u,v],\theta}(p)$ for the mean after changing just that independent array to
$$
          L^\theta(x,y)= e^\theta L(e^{-\theta/2}x,e^{-\theta/2}y).
$$
This sign convention is the opposite parameter to $\mathcal S_\theta$ of Track 159. Use
$$
    a(s)=\mathbb E_{\rm fill} A_{\inf I,s},\qquad
    M(s)=\tfrac12\mathbb E_{\rm fill}|X(s)|^2 .
$$
Here expectations and derivatives hold the outer prices fixed.

### Theorem 18. Exact interval response

For almost every outer pair of the through law, and also for deterministic compact prices at the outer ends,
$$
 \begin{split}
 (v-u)\partial_T F_T(p)
       &=\kappa(a(v)-a(u))-\xi(M'(v)-M'(u)),\\
 \left.\partial_\theta F_I^{[u,v],\theta}(p)\right|_{0}
       &=a(v)-a(u)-\tfrac12(M'(v)-M'(u))
         =\int_u^v c_I(s)\,ds.
 \end{split}                                                     \tag{28}
$$
In particular, at every interior time,
$$
      \partial_T F_T(p)=\kappa c_I(s)-\tfrac12\mathrm{tr}\,q_I(s),
      \qquad c_I(s)=\frac{a'(s)+\partial_T F_T(p)}{1+\kappa}.  \tag{29}
$$
The extra scalar is the amplitude response per unit time. The duration response mixes this scalar with the trace. Even though the right side of the first formula in (29) is independent of the interior time, the two terms separately could still depend on that time.

**Proof.** We include the differentiability step. The two exterior segments up to $u$ and from $v$ give random prices $P,Q$, independent of the middle array $L$. In a neighborhood of $(l,b)=(0,1)$ put
$$
          G(l,b)=\mathbb E\min_{x,y}
           \{P(e^l x)+ b L(x,y)+ Q(e^l y)\}.
$$
We will use
$$
 G_b(0,1)=a(v)-a(u),\qquad G_l(0,1)=M'(u)-M'(v).                \tag{30}
$$
The first formula follows by the envelope inequalities and uniqueness. For the second, the short-slab argument of the dilation note, “Separation of candidates” and “A convergent mean velocity”, applies to the two **outer** segments. We give details of the extension to these prices, and of the uniformity needed to approximate the list of possible positions.

First truncate the two variables to a compact ball and take finite nets. On the incoming side, with the other parts fixed, the resulting optimization is a priced minimum of $P$ on a finite set with prices independent of its final short slab, since all other variables can be minimized first. The same holds in reverse on the other side. There is no anchoring subtraction. For the incoming side at a given stretch let $Y$ be the physical winning position there and $Y_{-d}$ the position $d$ earlier. The spatial derivative in that log stretch is
$$
                   \lim_{d\downarrow0}\mathbb E\,
                              Y\cdot(Y-Y_{-d})/d .              \tag{31}
$$
The analogous derivative on the outgoing side uses $Y_{+d}$ in place of $Y_{-d}$. In (31) the division by $d$ is applied to the entire scalar product.

The following checks justify (31) even though $P,Q$ are not stationary profiles.

* The two exterior durations are bounded below. On logarithmic spatial ranges at $d^{-1}$, every optimizer of either outer price has motion at lengths $d$ and $d^{1-\delta}$ at most the corresponding width times logarithms, and reconnection at those lengths costs the corresponding cost unit times logarithms. Indeed use the kinetic bound for the far endpoint, then the velocity summation and end comparison of Track 159 §1. The endpoint prices are either compact or have a fixed power growth bound with exponent below one. These arguments hold simultaneously for the nearby slightly shorter positive durations. Thus the last-slab estimates of the dilation note hold with $P$ at its successive times. One may compare to the price at the same site one short slab earlier by a diagonal trial in one direction and by that price's end modulus and motion in the other.
* Localization is uniform as the compact truncations increase, for product nets containing zero at both inner faces. For (14) the full optimization pays three kinetic terms, with total effective length close to $T$ versus the negative allowance of length $2T$. At a common stretch the middle term in physical coordinates is $b e^{-2l}$ times its usual kinetic cost. This leaves a fixed positive fraction of the displacement squares as well as a positive power of the outer locations. The same bound holds with the last short slab deleted, using the same physical position at its ends. The correction errors grow only logarithmically in the range times a stretched exponential constant. Hence a log-power aperture and all polynomial moment estimates used at failure follow, uniformly for the common parameters. If differentiating one stretch separately, first keep the nets fixed. All uniform estimates for the sum of the partial derivatives are used **on the diagonal of equal stretches**. No uniformity at two different stretches at infinity is required.
* Delete the final duration $d$ on the incoming side. With $L_0=1+|\log d|$, keep sites within $L_0^B q(d)$ of the shortened optimum in the localization range. The partition into groups used in the dilation note is uniform in the finite prices. To recall the argument, take $w(d^{1-\delta})L_0^A$ squares and test their minima using the preceding duration $d^{1-\delta}$, with exterior prices fixed and paths confined to the tripled neighborhoods. The motion just checked gives a margin. For mutually separated squares the confined variables are independent. The bend interval bound of *Midpoints* costs $C L_0^C q(d)/q(d^{1-\delta})$ for each additional one constrained to lie within the prescribed slack of the first. A connected set of $n$ squares contains at least a constant times $n$ separated ones. Counting connected sets of a fixed sufficiently large size from the polynomial number of starting squares gives failure $O_P(d^P)$ for any prescribed $P$. The kept groups have diameter $O(w(d^{1-\delta})L_0^A)$ and separation of that order. This conditional argument does not require independence of prices in different squares.
* Use independent full copies on the groups of the last slab, by confinement. For $d/2\le d'\le3d/4$ translate each copy by a triangle of height a small parameter times its group center at the time $d'$ from the end. Use the old winner for each sign. The center-weighted difference between the velocities in (31) at $d$ and $d'$ has expectation zero by the kinetic first variation. Replacing the center by $Y$ costs $C L_0^C w(d^{1-\delta})w(d)/d=O(d^\eta)$ with $\eta>0$ for small $\delta$, by the preceding motion and failure bounds. This gives uniform convergence with power error by dyadic summation and intermediate ratios. For fixed nets the identification as a derivative follows by a linear translation separately to each moved site over duration $|\Delta l|^{1/2}$, when the sites are separated on that scale. The quadratic trial error is $O(|\Delta l|^{3/2})$ with a net-dependent constant. Use the reverse trial for the other bound. At each fixed short duration the expected product in (31) is continuous in the parameters, by uniqueness and compactness with moment domination. Uniqueness for a compact inner constraint follows as in the dilation note by comparing separated candidates in the last slab, and the same reasoning at an earlier interior cut gives the needed unique path positions. Conditional on the opposite side the terminal price is just an independent continuous price on the allowed set. The reversed argument is identical.

These checks prove the two partial derivative formulas on fixed nets. They also give a uniform error for replacing the sum of the derivatives along the common stretch by the two short products. Integrate along this stretch, take the increasing dense-net limit using the localization and fixed-duration continuity, then send $d$ to zero. This yields the common-stretch derivative, continuous locally in $(l,b)$. At $(0,1)$ the two products become $M'(u)$ and $-M'(v)$, since the expected squared displacement divided by $d$ is $O(d^\kappa L_0^C)$ and $M$ is smooth at these interior times by the fixed-price argument of Theorem 16. The same argument for $G_b$ uses the middle cost at the unique optimum and uniform integrability. This proves (30).

Finally, replacing just the middle duration by $e^r(v-u)$ changes the mean to $G(\xi r,e^{\kappa r})$ by exact scaling. Independent composition also gives $F_{T+(e^r-1)(v-u)}$. Replacing just its amplitude as specified above gives $G(\theta/2,e^\theta)$. Differentiate and use (30) to obtain (28). Differentiate in $v$, use $M''=\mathrm{tr}\,q_I$ and $2\xi=1+\kappa$, and solve for the two terms to obtain (29). $\square$

## 11. Moving an interface between different laws

This section does not require either law to be self-similar until the amplitude calculation. Use independent layers of laws $\Lambda,\Gamma$ with the common kinetic normalization. For compact end prices $p=(h,g)$, including finite lists of priced points, write
$$
 F_{t,s}^{\Lambda,\Gamma}(p)
   =\mathbb E\min_{x,z,y}\{h(x)+L^\Lambda_{0,t}(x,z)
                          +L^\Gamma_{0,s}(z,y)+g(y)\}.
$$
The second array is on an independent clock. For $t,s,u>0$ define
$$
 J^u_{t,s}(p)=\frac{F_{t+u,s}^{\Lambda,\Gamma}(p)
                       -F_{t,s+u}^{\Lambda,\Gamma}(p)}{u},
 \qquad
 J_{t,s}(p)=(\partial_t-\partial_s)F_{t,s}^{\Lambda,\Gamma}(p).        \tag{32}
$$
Positive $J^u$ means higher mean cost with the middle duration $u$ assigned to $\Lambda$. Absolute price levels cancel. In particular one may compute $J^u$ by averaging the difference of the two priced middle minima in the **same random exterior**, as in Track 171 Lemma 0.1. In this application it is important to allow a single terminal point and to keep the value of the minimum before differencing.

### Theorem 19. Exact tower and an infinitesimal calibration

For $0<t'<t$ and $0<s'<s$, evolve $h$ for time $t-t'$ in $\Lambda$ and $g$ backwards for time $s-s'$ in $\Gamma$, independently, obtaining $p'$. Then
$$
           J^u_{t,s}(p)=\mathbb E J^u_{t',s'}(p'),
 \qquad    J_{t,s}(p)=\mathbb E J_{t',s'}(p').                    \tag{33}
$$
Both functions are invariant under translations and the common shear about any fixed time on the strip, with strip length $t+s+u$ for the first and $t+s$ for the second. The first formula needs only independent composition and integrability. For the differentiated statements use the uniform continuum estimates of Track 159 §7.3. The conclusions include a stationary initial price in place of a compact initial price, with compact terminal price.

If $\Gamma$ is self-similar and $\Lambda=\Gamma^\theta$ has the amplitude convention of §10, then for compact prices
$$
        \left.\partial_\theta J^u_{t,s}(p)\right|_{\theta=0}
             =\frac1u\int_t^{t+u} c_{(0,t+s+u)}(l)\,dl .          \tag{34}
$$
This holds also at a fixed pair of typical through prices for that total length. In particular the linear response followed by $u\downarrow0$ gives precisely the scalar in (27) for centered unit faces, using $t=1-u/2,\ s=1-u/2$. This order of limits suffices.

**Proof.** Compose the two outer parts first in the two terms in (32). This proves (33) for $u>0$ including the cancellation of any reanchoring constants. A displacement $a(l-l_0)$ along a trajectory at time $l$ changes the kinetic action by $a\cdot(y-x)+|a|^2(t+s+u)/2$, by telescoping over the two independent layers. Change end prices by translating their sites accordingly and adding $a\cdot x,-a\cdot y$ at the old sites, respectively. Both minima acquire the same constant. For the derivative move the interface holding the total length fixed. The same end operation works for every position of the interface. In this proof prices at the two ends are transformed together, as in (2).

Here are details on the differentiated version. The duration result of Theorem 15 holds uniformly for the normalized family with the hypotheses of Track 159 §7.3. In its mesh proof the unchanged shortened array and the witness field belong to the same single law. The powers used for short-list diameter, local comparison and witness count may be taken exactly as in that section, with the two uniform exponents there. In step units use the law normalized at duration $h$ for both $1$ and $1+u/h$, so the cost units used in the convolution are identical and the ordinary Hölder estimate is uniform. The scalar derivative bound for the second duration uses its own units, uniformly comparable for this duration ratio. Subdivision into fixed positive blocks changes only constants. This proves the extension without a continuity estimate in variation **between** different underlying laws.

On compact positive rectangles of durations the minimum and its winning positions have moments of every order, with superpolynomially small truncation errors at log-power apertures. This follows by the kinetic bound in each layer, the correction bound, and comparison with one fixed trial. A fixed initial price bounded in absolute value by $K(1+|x|)^a$, $a<1$, is also allowed, with fixed compact end. For random stationary initial data one can use the uniform profile tails on dyadic balls from *Rays*, giving a growth constant with stretched exponential tail by taking $a$ strictly above the spatial upper power. The traps at the compact end give a positive quadratic term at infinity. For $p'$ use the same estimates on the whole four-piece concatenation. In detail the evolved terminal price is bounded below by a positive quadratic minus a random constant with stretched exponential tail and bounded above at zero with the same type of error. The initial price has a sublinear-power lower bound with random coefficient and a trial upper bound at zero, or has the same quadratic estimate as the other end.

Clip the minimum at a log power. The two central arrays on truncated sets enter by a fixed map, so Theorem 15 gives derivative bounds $C_{j,\epsilon} R^\epsilon$ for these clipped means on apertures $(1+\log R)^H$. The same bounds hold as random variables of the outside data. The errors in value tend to zero in any given finite moment faster than $R^{-P}$ by taking the aperture and clip powers large. As in Theorem 16, interpolation between successive dyadic approximations proves smoothness, also in $L^1$ of the outside data. Explicitly at order $j$ convolve the value error at width $R^{-1}$ and pay $O(R^j)$, then pay $O(R^{-1+\epsilon})$ to remove the convolution on the approximants. This justifies (33) by taking $u\downarrow0$. At fixed prices satisfying (14), the same local duration calculation applies near the prescribed total duration by the spare kinetic term.

For (34) keep the first duration $t$ at amplitude $\theta$ in both terms. Vary only the middle amplitude from zero to $\theta$, leaving the last part unchanged. Its derivative is continuous at the joint origin of the first and middle parameters. Indeed in (30) the incoming price is now produced with amplitude $\theta$ on a positive duration. The kinetic coefficient is identical and the motion, separation and velocity estimates there are uniform on this compact parameter range. At each fixed mesh and short duration the coupling by scaling the original array gives continuity by uniqueness and localization. The power bound for the remaining velocity error is uniform. Thus division by $\theta$ and passage to the limit give exactly (28) for the middle part. In this argument there is no derivative of a through law and no derivative at the boundary of the price gap. $\square$

### Theorem 20. A determining family with a one-sided transition

Use a stationary initial profile $H$ with zero mean increments, anchored at zero and independent of $\Gamma$. Stationarity here refers to spatial increments. Define, for a finite nonempty terminal price list $g$ with sites $y_i$,
$$
 \begin{split}
 D_s(H,g)&=\mathbb E\min_i\{T_s^\Gamma H(y_i)+g_i\}
                      -\mathbb E\min_i\{H_\Gamma(y_i)+g_i\},\\
 R_s(H,g)&=-\partial_s D_s(H,g).
 \end{split}                                                       \tag{35}
$$
The initial laws needed below are $H_\Lambda$ and their bounded parabolic changes of amplitude. Use $o$ for the single zero site at price zero. Then
$$
 \begin{split}
 R_s(H_\Lambda,g)&=\mathbb E_{H_\Lambda}J_{t,s}(H_\Lambda,g)
                         &&(t>0),\\
 R_s(H,g)&=\mathbb E R_{s'}(H,T_{s-s'}^{\Gamma,\rm rev}g)
                         &&(0<s'<s),\\
 D_a(H,g)-D_b(H,g)&=\int_a^b R_s(H,g)\,ds &&(0<a<b).
 \end{split}                                                       \tag{36}
$$
One may anchor the random reversed price in the second formula. All outputs are invariant under adding a constant to $g$ and under spatial translation of the list. If the integrated responses are zero for rational $a,b$ and all rational lists including $o$, then $H$ has the anchored law of $H_\Gamma$, using attraction from *Rays*. It suffices that the responses **minus their singleton responses** vanish. For $H=H_\Lambda$ the stronger family includes the absolute height switch of Track 159 (50).

**Proof.** Evolution of $H_\Lambda$ in $\Lambda$ leaves its anchored law unchanged, and the level at zero has expectation zero by the zero-current identity of *Rays*. Correlation of that level with the new profile is harmless by additivity of a common constant in a minimum. This cancels $t$ in (32) after initial averaging. The identical argument gives the finite difference $(D_s-D_{s+u})/u$ before differentiating. Composition backwards from the terminal list proves the second equation by fixing the outer duration and differentiating the remaining one. All differentiated interchanges were checked in Theorem 19. The integral identity needs only continuity and ordinary calculus. Alternatively the integrated finite differences converge to the endpoint difference by cancellation of the interior.

Subtract the singleton. The resulting functional is the expected priced minimum of **anchored** profiles minus the same functional at stationarity. To avoid any tail issue in attraction, include a site zero of price zero and vary its price between two fixed values. The difference of minima is bounded by the difference of these two prices. If all the stated differences are constant in time, this bounded difference has its stationary expectation by attraction and continuity on finite lists. Pass to time zero by continuity. The right price derivative at site zero is the probability that it is the unique winner, by bounded convergence of the one-sided quotients. With the other prices free this gives all joint strict upper orthants of $H(y_i)-H(0)$. Real lists follow from rational ones by continuity, or one can use monotone limits of orthants. This determines the law by continuity of profiles. Finally $D_s(H_\Lambda,o)=g_{\Gamma,\Lambda}(s,1)$ of Track 159, with the opposite order of the two laws in its subscripts. $\square$

### Calibration at one terminal site

In a self-similar reference law $\Gamma$, let $H^\theta=e^\theta H_\Gamma(e^{-\theta/2}\cdot)$. Its law is that of $a_\theta H_\Gamma$ with $a_\theta=e^{\theta/(1+\kappa)}$. Write $f(a)=\mathbb E T_1^\Gamma(a H_\Gamma)(0)$. Equations (35)–(36) give
$$
 D_s(H^\theta,o)=s^\kappa f(a_\theta),\qquad
 R_s(H^\theta,o)=-\kappa s^{\kappa-1}f(a_\theta).
$$
Here $f(1)=0$ and $f'(1)=-A(1)<0$ by the ray corollary and free-start lemma of the dilation note, using the secant from $a=0$. Hence
$$
      \left.\partial_\theta R_s(H^\theta,o)\right|_0
                       =\frac{\kappa A(1)}{1+\kappa}s^{\kappa-1}>0.      \tag{37}
$$
This calibration uses absolute minimum differences. Its integrated value on any fixed positive interval changes sign strictly for small opposite amplitudes. The sign persists at fixed nonzero endpoints in a neighborhood by continuity. If a rank-one estimate on the **actual** priced switches in (36) holds with this singleton component bounded away from zero in the limiting row, the intermediate value argument in Track 159 §8.4 needs no choice of an anchored test with nonzero denominator. Vanishing of all the resulting responses implies profile equality by Theorem 20. The sheet identification would then use Track 171 Theorem 1.1. Neither the rank estimate nor exclusion of first exits is implicit in this calculation.

## 12. A continuum of shear-invariant eigenfunctions on the two time faces

The six functions of (27) are far from exhausting the slow spectrum, even with rotational symmetry and exact shear invariance. I give a construction in the very same through law. It is important here to keep track of **time reversal**. The new functions will be odd under the exchange of faces.

Let $e$ be uniform on the unit circle, $\phi$ uniform on $[0,2\pi]$, independent of $e$ and everything else. For $r>0$ put
$$
             U_r(x)=r^\alpha\cos(e\cdot x/r+\phi).
$$
This is an isotropic stationary random potential of amplitude $r^\alpha$ and Lipschitz constant $r^{-\gamma}$. At a single time $s\in I=(a,b)$ insert $U_r$ in an ordinary fresh fill. Write
$$
 N_I(s,r;p)=\mathbb E\left[\min_{x,m,y}
  \{h(x)+L_{a,s}(x,m)+U_r(m)+L_{s,b}(m,y)+g(y)\}
                 -\min_{x,y}\{h(x)+L_{a,b}(x,y)+g(y)\}\right].          \tag{38}
$$
Integrate over the potential too. Thus $-r^\alpha\le N_I\le0$ by the unperturbed trial and the zero mean of the potential. For a fixed $r$ the prediction rule (16) holds with $N_I$ on both sides at any common interior time, by composition. The cost difference cancels end constants and shear corrections. Translation of the potential by any fixed vector preserves its law, including a displacement depending on the time of insertion. Hence $N_I$ is translation, rotation and face-shear invariant. Reversal sends $s$ to the reflected time.

### Lemma 21. A moving insertion

On compact subintervals of $I$, for every $1\le p_0<\infty$ the map $s\mapsto N_I(s,r)$ is smooth with values in $L^{p_0}(\Pi)$. For every $j\ge1$ and $\epsilon>0$,
$$
 \|\partial_s^j N_I(s,r)\|_{p_0}\le C_{j,\epsilon,p_0}
 \begin{cases}
 r^{\alpha-\epsilon}&0<r\le1,\\
 r^{-\gamma+\epsilon}&r\ge1 .
 \end{cases}                                                       \tag{39}
$$
There is **no** corresponding negative large-$r$ power asserted for $N_I$ itself.

**Proof.** By scaling work at the unit gap. First, for large $r$,
$$
             \|N_I(s,r)-N_I(t,r)\|_{p_0}
                          \le C_{p_0} r^{-\gamma}(1+\log r)^C .           \tag{40}
$$
Use the winning path with the insertion at $s$ as a trial at $t$ in the very same field, then reverse roles. All that changes on a path is the evaluation of $U_r$. On the good prices of Lemma 10 at $R=r^D$ for a large fixed $D$, and off an arbitrarily small polynomial failure in the ordinary fill, both optimizations stay in a polynomial ball in $R$ by (14) and the amplitude bound. On this ball the unit oscillations of $h,g$ are logarithmic. At a fixed middle site $m$, each minimizing arm has endpoint within a logarithmic distance of $m$, by comparison with the diagonal trial there, subdivision of the price change into unit steps and quadratic cost. The ordinary motion estimate then bounds motion on the whole path by another logarithmic power. The Lipschitz bound gives (40), paying for failures with the deterministic bound $2r^\alpha$. Lemma 10 permits arbitrarily large $D$, which only changes the log constants. This argument only needs that $s,t$ stay in a compact interior range.

We next show smoothness with a cruder derivative bound $C_{k,\epsilon,p_0} L^\epsilon$ at every order $k\ge1$, where $L=\max(r,1/r,2)$. In doing so one cannot apply Theorem 15 directly with a polynomial spatial aperture. The following packing observation is needed.

*Packing with a stationary price at one time.* For a parameter $R\ge L^D$ consider
$$
                         h(m)+g(m)+U_r(m) .                       \tag{41}
$$
Except with probability $O(R^{-c_0})$ in the joint law of the through prices and independent potential, its near minimizers of slack $(1+\log R)^B$ are covered by a logarithmic number of unit tiles, for each fixed $B$. Here and in this proof the constants are uniform in $r$ in the given range. All positions are in a fixed polynomial ball by (14). On a larger polynomial ball replace $h+g$ by the actual anchored sum $H_0+G_0$, incurring only logarithmic errors by the proof of Lemma 10. Minima for the latter perturbed sum stay in that ball by (15) on dyadic shells, since the oscillation of $U_r$ is at most $2 r^\alpha$. It suffices to pack near visits for that sum with enlarged slack.

Pass to the polynomial-horizon zero-to-zero trip by compact-view variation as in Lemma 10. In original coordinates the random potential translated from the root is still independent of the field, by stationarity conditional on the entire trip. This step uses random phase. To be explicit about localization in the finite trip, on the comparison event the values in the outer half of the enlarged rooted ball exceed the trial at zero by more than the slack. One can either impose a larger range estimate or use the following deterministic boxes. Cover the possible roots in the original polynomial aperture by a deterministic grid of spacing one. Around each grid point use the middle restriction to a ball of radius three quarters of the enlarged radius. The grid point closest to the true root gives the same near set up to enlargement of the slack, since it includes the smaller candidate ball and is included in the comparison ball. There are only polynomially many tests.

For each such deterministic middle restriction, condition also on the potential. Apply the proof of Track 159 §3.1 (6) at duration $(1+\log R)^E$ for large $E$. Each constrained minimizer is made of two ordinary minimizing arms to its middle point. Their motions near the middle obey the logarithmic bounds simultaneously, since the whole aperture is polynomial and the trip horizon can be chosen much larger. The bend translations on the left fix the middle point, so they leave its added price and the restriction exactly unchanged. The relative interval estimate with strictly lower images, coloring of separated boxes and comparison with the minimum over the complement therefore apply verbatim. In detail the ratio per additional square in a color is bounded by $C(1+\log R)^{C+B-E\kappa}$ for the enlarged slack exponent $B$. Take $E$ large, then a logarithmic number of squares to beat any polynomial union bound. The independent variables in a color are the confined minima with the potential **fixed**. The motion and bend events are charged by intersection as in that proof. This proves the claimed packing for (41).

*Derivative bound with log apertures.* At good data $(h,g,U_r)$ form groups from (41) at a large logarithmic slack, including all sites within that slack. These are deterministic before filling and independent of $s$. All optimizing middle sites lie there with conditional failure $O_P(R^{-P})$ for any prescribed $P$, simultaneously on the interior time range. Indeed on the polynomial ball the two minimizing arms cost $h(m),g(m)$ up to logarithmic errors by exactly the diagonal comparison in (40). Use the trial at a minimizer of (41). The initial motion and error powers are fixed before fixing the slack exponent. Enlarge by the logarithmic motion margin and merge as in Theorem 11. Restrict the middle to the indicated near set in each group and the endpoints to logarithmic neighborhoods of it, replacing the fills on the groups by independent full arrays by confinement.

To bound the output of this minimization subtract the minimum of (41), independent of $s$. The remainder can be clipped at a logarithmic power with arbitrarily small polynomial error in the original mean, by the same comparisons. In particular differentiation never pays the potentially large spatially constant contribution of the potential on a group. For the unperturbed minimum in (38) one can use the exact mean, which is independent of $s$. The two arrays in each group are on logarithmic apertures around its own center, and the map to the clipped remainder does not depend on $s$. Theorem 15 and the product rule give derivative bounds $C_{k,\epsilon} R^\epsilon$ for all positive orders. The deterministic offsets subtracted and added back need no differentiability in the data.

For precision about errors, at good data the moment bounds before clipping are polynomial in $R$ by (14), the correction bound and the bound on $U_r$. Thus the conditional errors after clipping and confinement can be made $O(R^{-P})$ for arbitrary prescribed $P$. On bad data use zero for the whole difference and charge at most $r^\alpha$ in value. Work first in the joint $L^{p_0}$ over prices and potential for the conditional means over the arrays, then integrate the potential. Taking $R=(2^n L)^D$ with sufficiently large fixed $D$ gives approximants with error $O((2^n L)^{-P})$ for any fixed desired $P$, and positive-order derivative bounds $C_{k,\epsilon}(2^n L)^\epsilon$. This uses the exponent freedom of Theorem 15 after fixing $D$. Comparing successive approximants by convolution as in Theorem 16, with width $(2^n L)^{-1}$ and $P>k+2$, proves the cruder smoothness claim. A bound on the zeroth order of a single approximant is unnecessary in the derivative estimate.

Finally for $r\le1$ use the trivial value bound, and for $r\ge1$ subtract a fixed interior value and use (40). On slightly smaller compact intervals interpolate the resulting bounds with the crude derivative estimate of arbitrarily high order. For example approximate derivative $j$ by a fixed high-order difference with step $L^{-\rho}$. The value error costs $C L^{j\rho}$ times the value bound and the remainder costs $C L^{-(k-j)\rho+\epsilon'}$ at order $k$. Take $\rho$ small and then $k$ large. This proves (39). $\square$

### Theorem 22. Continuous range of dimensions, including both thresholds

For every real
$$
                       \gamma+\alpha/2<d<z                       \tag{42}
$$
there is a nonzero centered eigenfunction $\Psi_d$ of $K_b^{\rm P}$ for **all** $b>1$, of eigenvalue $b^{-d}$. It belongs to every finite $L^p$ and has a representative invariant under common translation, rotations and the exact face shear. It is odd under time reversal. In particular these assertions apply at $d=1$ and at $d=\beta$. At $\kappa=7/29$ the interval is $(29/36,29/18)$. No finite-rank expansion through one holds on this entire rotation- and shear-invariant observation. This assertion is about the **two time faces**.

**Proof.** Put $\delta=\beta-d$. Use
$$
 \Psi_{d,I}(s)=\int_0^\infty r^\delta\,\partial_s N_I(s,r)\,\frac{dr}{r},
                  \qquad \Psi_d=\Psi_{d,(-1,1)}(0).             \tag{43}
$$
By (39) the integral is smooth with values in every finite $L^p$ for $-\alpha<\delta<\gamma$. Measurability in $r$ follows by differences of the measurable minima or their compact restrictions. One may define the function on prices by taking limits of symmetric time differences of finite integrals, passing to an almost surely converging deterministic subsequence and assigning zero at failure. All finite expressions are invariant under the stated actions, including the sign change for reversal at the center. Use the invariant domain of well-defined finite minima with the required moment bounds or take differences of coupled minima bounded by $r^\alpha$, assigning zero if the optimizing problems are ill-defined. The same choice works on the transformed prices by the kinetic shear identity. In particular the symmetry statements can be made on representatives even when a change of slope is singular on infinite faces. Reversal gives centering.

The tower for (38), exchange and contraction permit differentiating and integrating in (43). In a gap scaled down by spatial ratio $\rho$ and time ratio $\rho^z$, a physical $U_r$ in inner units is exactly $U_{r/\rho}$ in law. The physical density in (43) therefore equals $\rho^{\alpha-z+\delta}$ times its unit counterpart. Since $\alpha-z=-\beta$, prediction of the unit inner function at the outer observation gives
$$
                         K_b^{\rm P}\Psi_d=b^{-d}\Psi_d .         \tag{44}
$$
This calculation works with smaller gaps centered at any prescribed interior time.

Suppose $\Psi_d=0$. By predicting from such shifted gaps, $\Psi_{d,I}(s)=0$ for every fixed interior $s$ in $I=(-1,1)$. Integrating from $t$ to $s$ gives the almost sure relation
$$
             \int_0^\infty r^\delta
                [N_I(s,r;p)-N_I(t,r;p)]\,\frac{dr}{r}=0 .        \tag{45}
$$
It suffices to take rational $s,t$ simultaneously. This is a relation on the prices invariant under their common translation. We transfer it to the zero-end point bridge by the proof of Lemma 12. Here is the needed additional domination.

For the forced prices of that proof there is a uniform (14) and a bounded trial at the two prescribed sites after normalization. For $r\le1$ use $2r^\alpha$. For $r\ge1$ a winner with the potential has ordinary priced slack at most $2r^\alpha$. The total kinetic cost of the two straight segments to and from the middle is at most $C(1+r^\alpha+U^C)$, with $U$ a fresh correction constant having every moment. Indeed one can retain a fixed fraction of this kinetic sum by (14) and absorb the spatial logarithms by the remaining power of endpoint positions and the displacement penalties. To control any other point on the path insert that time too in the kinetic sum and use the same argument. The constants for these comparisons may depend on $s,t$ but are uniform in the forcing sequence. Thus moving the insertion on the old winning path as in (40) costs at most $C r^{-\gamma+\alpha/2}$ in expectation. This is integrable with the weight in (45) exactly in the upper range $\delta<\gamma-\alpha/2$ used here. At each fixed $r$ the minimum with and without the bounded continuous insertion converges to the corresponding point-bridge minimum by the same localization and shrinking-site estimates as in Lemma 12. Dominated convergence proves (45) on the bridge. This step explains the lower endpoint in (42).

On the zero-end bridge, the mean in (38) tends to zero as $t$ approaches the left endpoint. Indeed the old and perturbed positions there converge to zero for fixed $r$ by the endpoint motion with bounded slack, and the potential at zero has mean zero. To justify the weighted limit uniformly for $r\ge1$, the bound on motion used in the preceding paragraph can be applied on the point bridge with constants independent of $s,t$. For a direct check, any path of slack at most $2r^\alpha$ has position at any time $u$ bounded by $C(1+r^{\alpha/2}+U^C)$ by cutting only there and using the correction bound down to arbitrarily short times. The kinetic coefficient tends to infinity at the endpoint, giving the asserted convergence as well. Hence (45) says that the weighted integral of $N_I(s,r)$ on the point bridge is zero. Its integrand is nonpositive.

In fact this mean is strictly negative at every fixed interior $s$ and every $r>0$. Write $A(m)$ for the sum of the two point costs through $m$. If the mean were zero, the ordinary winner $m_0$ would remain a winner after insertion almost surely, by equality in the trial inequality. Conditional on $A$, continuity and full support of the phase and direction then give
$$
                 A(m)-A(m_0)\ \ge\ c_r\min(|m-m_0|,1)
                         \quad\text{for all }m,                 \tag{46}
$$
by maximizing the potential difference. In two transverse dimensions the projected displacement can take every value between zero and its length, so one can avoid the periodic zeros even at large distances.

For every fixed vector $v$, the function $A(m)+v\cdot m$ is in law a translated copy of $A$ plus a constant. This follows by shearing the two independent point arrays, or by completing the square in the deterministic kinetic part while the two correction fields are jointly stationary in $m$. Thus (46), with the **same** $c_r$, holds simultaneously at the respective minimizing sites for all rational $v$ almost surely. For $v$ in a fixed bounded ball all these sites lie in a common finite random ball by the correction bound. Comparing two nearby rational slopes, the change in the linear difference is at most $|v-v'|$ times the distance between their minimizing sites. By (46) the sites agree whenever the slopes are sufficiently close, uniformly on this ball. Rational chains imply that the site is the same at every rational slope. Taking larger balls gives a common site for all rational slopes, impossible by comparison with any other fixed site. This proves strict negativity and contradicts (45). Thus the eigenfunctions are nonzero. $\square$

The range in (42) is a proved inclusion. For fixed real $b>1$ distinct real dimensions give linearly independent vectors by distinct eigenvalues. In particular the shear-invariant rotation scalar at $d=\beta$ from this construction is independent of $c$ by parity. An odd function has zero conditional expectation on any reversal-fixed observation, in particular on the sum $S$ at time zero. These functions do not disprove a rank-one estimate on that sum or a spectral exclusion for the one-profile $K_b$ of Track 162. They disprove the corresponding attempt on the full unmarked time-face space with shear and rotations alone.

## 13. A continuum of **even** scalar eigenfunctions

There is a second construction. It needs no external potential. In particular time reversal does not restore a finite-rank theorem for the unrestricted space of (27). The key estimate is spatial averaging of a short time increment. It is convenient to give the estimate before constructing the eigenfunctions.

Take a smooth real radial kernel $k$ of compact support on the plane with
$$
          \int k=0,\qquad \int y\, k(y)\,dy=0,\qquad
          \int |y|^2 k(y)\,dy\ne0 .                              \tag{47}
$$
For instance subtract two different dilations of the same radial probability density. Use $k_r(y)=r^{-2}k(y/r)$. In the gap $I$, denote by $H_s,G_s$ the two evolved prices at $s$ and by $X_s$ their meeting position. Use **unanchored** values in time differences, fixing arbitrary additive constants at their respective initial faces. Write
$$
 \begin{split}
 W_r(s)&=\int k_r(x-X_s)\,[H_s(x)-G_s(x)]\,dx,\\
 B_I(s,r;p)&=\mathbb E_{\rm fill} W_r(s).
 \end{split}                                                     \tag{48}
$$
The second quantity can equally be found by predicting the first one from the translation-invariant data of $p_I$, by Theorem 5. For this use of Theorem 5 take the root at $s$, use the two possibly unequal lengths to the outer faces and first retain bounded data. The same proof applies with the two lengths in a fixed compact positive range, or use the exchange of the whole gap and the translation invariance of $W_r(s)$. Moments allow removal of clipping. Equations (47) kill constants and linear functions. Consequently (48) is invariant under the face shear and spatial motions, and changes sign under reversal with reflection of the observation time.

### Lemma 23. Spatial averaging of height changes

In the through law, uniformly for $s,t$ in a fixed bounded time interval and every finite $p_0\ge1$,
$$
               \|W_r(s)-W_r(t)\|_{p_0}
                          \le C_{p_0,\epsilon} r^{-1/2+\epsilon},
                   \qquad r\ge2 .                               \tag{49}
$$
This uses the duration estimate of Theorem 15. It does not use a conjectural exponent for one-profile screening.

**Proof.** The individual norms are bounded by $C_{p_0}r^\alpha$ by the through law seen from the path, dilation and the compact moments. Changing $X_s$ to $X_t$ in the kernel applied to $H_s-G_s$ costs $O(r^{\alpha-1})$ in the given norm. On $|X_t-X_s|\le r$ subtract the value at $X_s$, use the $L^1$ translation bound for the kernel, and apply Hölder with the path motion and the price oscillation on an enlarged ball. For the larger displacements subdivide into dyadic ranges and use motion moments of arbitrarily high order with the price bound at the enlarged radii. Since $\gamma>1/2$, it remains to estimate the spatial average of each price increment at a common center.

We give a uniform bound that permits selection of the center. Work first on the ordinary zero-to-zero trip from $-T$ to $T$, $T=r^A$ with $A$ sufficiently large. Restrict attention to deterministic grid centers $x_0$ in a ball of radius $w(T)(1+\log r)^C$, and the necessary enlargements by $O(r)$. In this proof a logarithmic power is in $r$. Take
$$
                         l=r^{z/2},\qquad w(l)=r^{1/2}
$$
and for the incoming price condition on everything up to $-l$. The starting field for this last evolution is $h=H_{-l}$. We first bound the mean of $H_s(x)-H_t(x)$ on the deterministic aperture, then its centered spatial average.

At either time, compute the price at $x$ starting from $h$ only within distance $w(l)$ times a large logarithmic power of $x$. Subtract $h(x)$ and clip the result at $q(l)$ times a still larger logarithmic power. The corresponding two **means**, given $h$, differ by at most
$$
                C_\epsilon q(l)r^\epsilon/l
                    = C_\epsilon r^{-\beta/2+\epsilon}.           \tag{50}
$$
Indeed in $l$ units the duration varies between $1+s/l$ and $1+t/l$. The cost array has the variation derivative bound of Theorem 15. The clipped minimization map is common to the two laws, including the end restriction and the price offset. This bound is uniform even for unusual values of the initial price.

For independence in space, confine the two computations also to a larger ball about $x$ and clip their **difference** at a logarithmic power in physical units. Denote the resulting bounded variable by $V(x)$. The expected change in the conditional mean from these two operations is superpolynomially small in $L^1$ of $h$, uniformly for deterministic $x$. In fact, with arbitrary prescribed polynomial reliability simultaneously on the whole aperture, the unrestricted arms to $s,t$ end within the allowed starting range at time $-l$, remain in the confinement region, and have changes from $h(x)$ within the first clips. Their prices differ by at most the last logarithmic clip. To see the first assertion use the simultaneous end motion and correction bounds of Track 159 §1 at duration $l$, with total chord displacement at most $w(T)$ times logarithms. Compare to the price at $x$ at $-l$ by diagonal extension and by the end modulus of the earlier price at scale $l$. The same argument at fixed duration gives the last clip, using a fixed earlier comparison time for both endpoints. These statements only require the ordinary trip on its polynomial aperture. The first clips bound the error even on failure. Thus by integrating with $|k_r|$ and applying Markov's inequality, (50) continues to bound the spatially integrated conditional mean up to a negligible error with any prescribed reliability simultaneously on the polynomial list of centers. There is no conditioning of the ordinary motion estimates on an atypical initial field in this argument.

Given $h$, split the integral of $k_r(x-x_0)(V(x)-\mathbb E[V(x)\mid h])$ into squares of side $w(l)$ times the confinement log power. Color with a fixed number of colors so the enlarged regions in each color are separated. The integrals for a color are independent and centered by confined action independence. There are $O(r)$ squares for each center and each summand is bounded by $C r^{-1}(1+\log r)^C$. The exponential moment inequality for independent bounded centered variables, or expansion of any fixed even moment with singleton indices absent, gives a bound $r^{-1/2+\epsilon}$ except with probability smaller than any prescribed inverse power. This permits the simultaneous test at all grid centers. No assumption on correlations of $h$ in different boxes was needed. For centers between grid points the additional error is $O(r^{-1}(1+\log r)^C)$ by translation of the kernel and the last clip. On the high-probability event $V$ gives the true difference. The reversed argument applies to $G$. Since $\beta>1$, (50) suffices.

The random path center lies in the prescribed aperture with arbitrary polynomial reliability. Transfer the resulting bound to the through law by comparing the compact space-time view on scale $r$ with this trip, choosing $A$ large for the desired power by Track 159 Theorem 3.1. The exceptional set in the through law is paid for using the higher moment bounds on $W$ and the kernel shift, given at the start of the proof. Equivalently center the convolution of the two prices separately at their own path positions and charge the shift in the through law, retaining both positions in the compact comparison. The unanchored time increments are only used inside a kernel of integral zero. This proves (49). $\square$

### Lemma 24. Differentiated spatial averages

In the interior, $s\mapsto B_I(s,r)$ is smooth with values in every finite $L^{p_0}$. For $j\ge1$ and any $\epsilon>0$ the bounds on compact interior intervals are
$$
 \|\partial_s^j B_I(s,r)\|_{p_0}\le C
       \begin{cases}
           r^{\alpha-\epsilon}&0<r\le1,\\
           r^{-1/2+\epsilon}&r\ge1 .
       \end{cases}                                                \tag{51}
$$

**Proof.** The value bound for small $r$ follows by conditional Jensen from (48) and dilation. The difference bound for large $r$ follows by the same Jensen inequality from (49), since the conditioning is on a single outer pair for all $s$. For interpolation it is enough to prove a bound by $C_j L^{C_*}$ with an exponent $C_*$ independent of $j$, $L=\max(r,1/r,2)$. There is a localization detail here because the queried price site can be a polynomial distance from the winning group.

Set $R\ge L^D$ for fixed sufficiently large $D$. Work on the good prices of Lemma 10. For the winning endpoints use just the deterministic groups of Theorem 11, with the same admissible pairs for the entire gap. Compute the path at the cut by minimizing the sum of the two subarrays at a common site in the enlarged group. This cut restriction has arbitrary polynomial reliability by motion. Make the following extra computation for **one** displacement $ry$, $y$ in the support of $k$. In a summand for winning group $i$, the query $X_s+ry$ lies in a logarithmic box about $x_i+ry$, with $x_i$ its representative. Its incoming and outgoing arms can be computed with endpoints within logarithmic distance of the query by the diagonal comparison at fixed site, since the price oscillations on the polynomial aperture are logarithmic. Use this computation also at $X_s$ and subtract the two values on each side.

For a fixed $i,y$ include this extra box, with margins, in the list of original groups, merging again if necessary. There are still logarithmically many boxes of logarithmic diameter. The restrictions on displacements and trial pairs in the original groups can be retained after merging. Compute the summand with the indicator of group $i$ winning on independent copies for separated boxes, as in Theorem 11. The ordinary and copied arrays give a coupling up to arbitrary polynomial error by confinement, since the allowed chords have logarithmic motion on this aperture. The indicator, cut choices, queried values and comparisons are a single fixed function of the two subarrays on each enlarged group. No law of a profile at a random location is differentiated. This construction may be done separately for each summand and $y$, since only means are being computed. Integrate against $k(y)\,dy$ at the end. In particular the cost in variation derivatives does not contain a count of the sites in a ball of radius $r$.

On these good events the absolute value of each price difference is at most $C(1+r)(1+\log R)^C$ by unit subdivision and the diagonal comparisons. Clip at this bound and use defaults at failed computations. At good prices the conditional raw moment bounds for charging errors are polynomial in $R$. For this last assertion one can use the global unit oscillation estimate in the proof of Lemma 10, namely a power of $\log(2+R+|x|)$ on every unit ball by the shell construction. Combine it with (14), the fresh correction estimate and the diagonal trial at the query. These bounds work also in the independent experiments on the deterministic polynomial aperture. The product rule and Theorem 15 therefore give bounds $C_{j,\epsilon}(1+r)R^\epsilon$ for positive derivatives of the approximants. At bad prices use zero, with error controlled by the higher through moments $C_{p_0}r^\alpha$ of the actual conditional mean and the small bad-set probability. Take $R=(2^n L)^D$ as in Lemma 21. For each desired order, take $D$ large for the errors and the derivative exponent small after $D$. The same convolution comparison gives the crude derivative bounds, for example with $C_*=3$ at every order (choose the convolution width $(2^n L)^{-3}$ to absorb the extra factor $1+r$). Interpolation with arbitrarily high orders as at (40) now gives (51). $\square$

### Theorem 25. An open strip of scalar spectrum after all three symmetries

Use the precise unmarked time-face operator of Theorem 17. On the complexified centered space it has point spectrum containing
$$
 \boxed{\quad b^{-d}\quad\text{for every }\
                 \beta-\tfrac12<\Re d<z,\quad b>1 .\quad}        \tag{52}
$$
The same vectors work simultaneously for all $b$. They have representatives invariant under rotations, reversal and the exact face shear. For real $d$ one obtains real vectors. These vectors belong to every finite $L^p$ and each dimension in the open strip admits generalized eigenvectors of arbitrarily high order. At $7/29$ the strip is $13/18<\Re d<29/18$. In particular both $1$ and $11/9$ are interior values.

**Proof.** Consider the vector-valued analytic function
$$
         E_I(s,\delta)=\int_0^\infty r^\delta
                                   \partial_s B_I(s,r)\,\frac{dr}{r},
       \qquad -\alpha<\Re\delta<\tfrac12 .                       \tag{53}
$$
All fixed derivatives in $\delta$ and $s$ converge locally uniformly in finite $L^p$ by (51), including the extra powers of $|\log r|$. Write $E(\delta)=E_{(-1,1)}(0,\delta)$. The spatial averaging and the extra derivative in time have opposite reversal signs, giving even parity. Invariance on representatives follows as for (43), using symmetric differences, finite integrations, and the invariant definition of (48). On any fixed price pair with (14) and the unit oscillation bounds one may also compute all finite-radius expressions by direct integration. The mean is zero by reversal of $W_r$ at its own center time and stationarity along the path. Since $B$ has the tower in (16) and scales by $\rho^\alpha$ with radius rescaled too, exactly the calculation of (44) gives
$$
                K_b^{\rm P} E(\delta)= b^{-\beta+\delta} E(\delta).
                                                                    \tag{54}
$$

The main issue is whether the analytic function is identically zero. Suppose it is. By shifted prediction as in Theorem 22, $E_I(s,\delta)=0$ for every fixed interior $s$ at this same gap. Integrating between any two rational interior times $s,t$ yields
$$
       \int_0^\infty r^\delta[B_I(s,r)-B_I(t,r)]\,\frac{dr}{r}=0 .
$$
On $\Re\delta=0$ this is the Fourier transform in $\log r$ of an integrable $L^2(\Pi)$-valued function. Uniqueness follows for instance by pairing against a countable dense subset of this separable Hilbert space and using scalar Fourier inversion after Gaussian convolution. Hence $B_I(s,r)=B_I(t,r)$ almost surely for almost every $r$. It holds for every fixed $r>0$ by continuity in $L^2$, which follows from (48), continuity of the prices, compact moments and conditional Jensen.

Transfer this relation **at fixed radius** to the zero-end point bridge by Lemma 12. The additional observations used here are the arm prices at bounded displacements from the winning site. In that proof each forced price separately is bounded below by $-C(1+|x|)^a$, $a<1$, uniformly along the sequence, and has a bounded trial at its target. The fresh cut prices therefore converge uniformly on compact sets to the point-source prices by localization and continuity. The same lower bounds and trial prices give polynomial moment domination at the bounded displacements from the fresh winner, whose location has all moments uniformly by common coercivity. This justifies the transfer with no uniform forcing estimate as $r\to\infty$.

On the bridge, the mean in (48) is
$$
     \left(\frac1{2(1+s)}-\frac1{2(1-s)}\right)
                    r^2\int |y|^2 k(y)\,dy
                  +O_s((1+\log(2+r))^C).                        \tag{55}
$$
Indeed the quadratic point prices give this exact term by (47), for every center. The cost corrections have the stated bound in expectation even at the random center by the simultaneous correction estimate and its motion moments. Take $t=0$ and $s=1/2$. This contradicts the relation for all fixed radii. Thus $E$ is not identically zero.

For every $\delta_0$ in the strip let $n$ be the first order with $E^{(n)}(\delta_0)\ne0$, finite by analyticity and connectedness. Divide $E(\delta)$ locally by $(\delta-\delta_0)^n$ and use its analytic extension $F(\delta)$. It satisfies (54) and is nonzero at $\delta_0$. The coefficient vectors $f_j=F^{(j)}(\delta_0)/j!$ satisfy
$$
              K_b^{\rm P} f_j=b^{-\beta+\delta_0}
                          \sum_{l=0}^j\frac{(\log b)^l}{l!}\,f_{j-l}.      \tag{56}
$$
Successive applications of $K_b^{\rm P}-b^{-\beta+\delta_0}$ give independence of arbitrarily long initial segments for any $b>1$. The invariances and centering pass to all these vectors by inserting the log factors in (53). Finally $d=\beta-\delta_0$ gives (52), since $\beta+\alpha=z$. $\square$

A refinement of Theorem 22 follows from the same analytic argument. Its odd family is analytic on $-\alpha<\Re\delta<\gamma$ and nonzero somewhere by that theorem. Thus the odd point spectrum includes the entire strip $\gamma<\Re d<z$, with the same generalized-vector conclusion. The smaller interval in (42) is where (43) itself was proved nonzero without dividing out possible zeros.

### Corollary 26. Which finite-rank arguments this rules out

Fix $b>1$, and consider any restriction of the unmarked conditional operator to a closed invariant subspace of the centered Hilbert space containing the even functions constructed in Theorem 25. One may for example take the closed span of the displayed vectors and their generalized vectors. Its essential spectral radius is at least $b^{-(\beta-1/2)}$. In particular no remainder of fixed finite rank subtraction on powers can have rate $O(b^{-nd_0})$ for $d_0>\beta-1/2$.

Indeed every eigenvalue in (52) has infinitely many associated generalized vectors by (56). More directly, for any real $d>\beta-1/2$ in the strip and any desired finite dimension, the first vectors in (56) span an invariant space on which the least gain of the $n$th power is at least $c b^{-nd}(1+n)^{-C}$ by inverting the triangular matrix. For any smaller rank subtraction take a unit vector in its kernel on that space. Alternatively, outside the essential spectral radius of a bounded operator the spectral points are isolated of finite algebraic multiplicity, which also proves the stated essential radius bound. The latter fact can be avoided here. For any $n$ and any finite rank approximant to the $n$th power with error below $b^{-n(\beta-1/2)}$, outside the error disk invert the error by a Neumann series. Invertibility of the full resolvent reduces to a finite-dimensional determinant analytic there, nonzero at infinity. Its zeros cannot contain the open set supplied by (52). Approximation of compact operators by finite rank in Hilbert space and the spectral radius formula on the quotient give the bound.

The witnesses are functions on the **whole** pair of time faces. The integrals (43), (53) range over arbitrarily large spatial radii in inner units. In (53) both signs of the kernel and the time derivative are important. After truncation to any fixed range of radii, (54) acquires boundary terms at the ends of that range. The construction therefore supplies no counterexample to a rank estimate on a prescribed bounded spatial window. Likewise, the lower bounds for the actual inner pair in (10) concern the two separate prices, and those five rows vanish on a sum test. Neither direction of comparison between these statements can be obtained by identifying a shifted face with an observed spatial annulus.

## 14. The critical member is explicit

Choose $\varphi$ a smooth compactly supported radial probability density, and take $k=\varphi-\varphi_2$ in (47), using the dilation convention there. There is an independent proof of nontriviality in Theorem 25, which also identifies the eigenfunction at $\delta=0$.

### Theorem 27. The action lies in arbitrarily long chains

At every interior time in the gap, in every finite $L^p$ of the through law,
$$
             E_I(s,0)=2\log 2\left(c_I(s)+\tfrac12\mathrm{tr}\,q_I(s)\right)
                      =2\log 2\ \partial_s\mathbb E_{\rm fill}A_{a,s}.
                                                                    \tag{57}
$$
In particular at the center this is nonzero and the **uncorrected** action density is the first vector of chains (56) of arbitrary length. A bounded left eigenfunctional at $b^{-\beta}$ on any space containing the first two vectors and respecting (56) must annihilate this density.

**Proof.** Write $P_r(s)$ for the expression for $W_r$ in (48) with kernel $\varphi_r$ instead of $k_r$, using common unanchored prices. Integrate the difference $W_r(s)-W_r(t)$ against $dr/r$ from $\epsilon$ to $R$. The result is
$$
      \left(\int_\epsilon^{2\epsilon}-\int_R^{2R}\right)
                 [P_r(s)-P_r(t)]\,\frac{dr}{r}.                 \tag{58}
$$
At the small end the integrand tends in finite moments to
$$
       (H_s-G_s)(X_s)-(H_t-G_t)(X_t)=2 A_{t,s},\qquad t<s,
$$
by the compact price moments, dilation at each root and the exact action rule on the through path. At the large end it tends to zero by the proof of (49). To check the latter use of a unit-mass kernel, the kernel **shift** still has integral zero, so the same estimate applies. For the common-center time increment the argument from (50) through spatial concentration applies to any fixed smooth compactly supported kernel. Passing from the finite trip requires the two levels in the same time frame. Equivalently reconstruct their difference by the two anchored prices relative to $X_s,X_t$ and the common-root change $2A_{t,s}$ above. The compact-view comparison includes exactly these data. Higher moments needed on failure cost at most $C(1+r^\alpha)$ by the same representation. This proves the claimed limit in (58).

Take conditional expectation given $\mathcal J_I$ and use the differentiated bounds (51) integrated between $t,s$. This proves the integral of (57) on each interior interval by (6) and (25)–(26). Smoothness gives (57) pointwise in time. Nonvanishing follows either from (27) or from Proposition 8 and shifted prediction. Indeed a zero density at the center would give zero predicted action increments on every interior subinterval by dilation and prediction from smaller shifted gaps. For the left eigenfunctional apply it to (56) at $j=1$, using $\log b\ne0$. $\square$

**A qualification on shear.** In (20) and (27) the transformation of $q$ and the uniqueness of $c$ as an invariant combination in that list refer to their **specified fresh-fill formulas on prices**, including transformed prices. On through data the right side of (57) has that formula, which changes under shear. The left side admits a shear-invariant formula by (53). There is no contradiction. Almost surely each initial price in the through sample is sublinear at infinity by the dyadic bound in Lemma 12. A nonzero shear gives opposite nonzero slopes at infinity. Such a law is singular to the original one, and the large-end cancellation in (58) used zero slope. In particular invariance of *some* representative on unrestricted faces by itself imposes little. On any pair obtained by applying (2) to sublinear prices one can read the slope by testing along the coordinate axes and undo (2). The substantive properties in (53) are the actual invariant finite-radius formulas before taking limits and their convergence in the untilted Hilbert space. I make no claim that every invariant closed space controlling continuity on tilted data contains these limits in its stronger norm.

The potential family and the spatial-average family are two explicit reasons to specify the domain of a proposed rank estimate. The first is reversal odd. The second survives reversal and even contains the physical action density in its analytic family. For the latter the norm of the spatial tail in (53), starting at aperture $R\ge2$, is $O_\epsilon(R^{-1/2+\Re\delta+\epsilon})$ by (51). This estimate concerns the **range of sampled displacements**, with the winning site still selected by the whole gap. It is not a bound for truncating all the face prices to a deterministic ball.

## 15. A Gaussian limit for the actual stationary height change

Here is a separate consequence of duration smoothing for the **global** problem. Return to an arbitrary normalized limiting metric $D$ of the original model and its stationary zero-slope space-time height $H$. There is no through conditioning in this section. Write $\mathcal F_u$ for the ordinary past through $u$, and put
$$
 Z_t(x)=H(t,x)-H(0,x),\qquad
 C_D(t,x)=\mathbb E[Z_t(0)Z_t(x)],\qquad
 V_D(t)=\int_{\mathbb R^2} C_D(t,x)\,dx .
$$
Here $V_D$ denotes a **spatial integral of temporal increment covariance**. All conditionings below are on height differences. Although the height itself can be normalized at time zero, only differences at times up to $u$ are used as data in $\mathcal F_u$. Use $0<k_-<k_+<1/3$ for uniform power bounds, reserving $\kappa_\pm$ for the actual indices. The extra inputs in this section are positive association of the costs from *Braids*, the nontrivial cheap crossing property in *Pulses*, stationary profile mixing by the cone proposition of *Rays*, and the uniform continuum estimates of Track 159 §7.3 used in Theorem 19. I give the probabilistic limit argument.

### Theorem 28. An area bound and the exact scaling of its coefficient

The defining integral of $V_D(t)$ converges absolutely for $t>0$. Uniformly over the normalized limits,
$$
 \int |C_D(t,x)|\,dx\le C t q_D(t)^3,\qquad
 V_D(t)=t q_D(t)^3 V_{\Phi_t D}(1),\qquad
                        0<c\le V_D(1)\le C .                     \tag{59}
$$
In particular for a real smooth compactly supported test $\varphi$, define
$$
          Z_t^{[R]}(\varphi)=R^{-1}\int \varphi(x/R) Z_t(x)\,dx .
$$
Its second moment tends to $V_D(t)\|\varphi\|_2^2$. The limit is uniform at $t=1$ over normalized laws. There is also an area-order variance bound for the static statistic $\mathbb E[Z_1(x)\mid\mathcal F_0]$ of the initial stationary profile.

**Proof.** Write $q,w$ for the units of $D$. Work first at fixed $0<t\le T_0$, allowing $T_0\ge1$. For $a\ge T_0$ let $P_a(x)=\mathbb E[Z_t(x)\mid\mathcal F_{-a}]$. We need the bound
$$
                        \|P_a(x)\|_p\le C_p t\,q(a)/a .            \tag{60}
$$
In $a$ units the two expected prices are evaluated at durations $1+t/a$ and $1$ with the same stationary starting data. Anchor at the query. The derivative of the expected price at positive duration has every finite moment uniformly, by the clipped log-aperture approximation in Theorem 19 with one stationary price, one point and a single law. For clarity, at aperture $(1+\log R)^H$ clip the value at a larger log power. The value error in any fixed moment costs $O(R^{-P})$ by the stationary growth bound and the fresh kinetic correction. Variation derivatives of the clipped expectation cost $C_{j,\epsilon}R^\epsilon$ by Theorem 15 in the varying normalized laws. Interpolation of successive dyadic approximations gives a bounded first derivative. This proves (60), also for stationary data in a compact interval of such durations. The price constant at $-a$ cancels.

Decompose orthogonally into the recent difference $Z_t-P_{T_0}$ and the differences
$$
              Y_a=P_a-P_{2a},\qquad a=2^j T_0,\quad j\ge0.       \tag{61}
$$
The limiting past term vanishes by (60). Orthogonality between different time ranges holds also at different spatial sites. For every $N$ we have
$$
   |\mathbb E Y_a(0)Y_a(x)|\le C_N
                (t q(a)/a)^2(1+|x|/w(a))^{-N}.                  \tag{62}
$$
We detail why the spatial estimate can retain the small factor in (60). Starting with $H$ at $-2a$, the variable $P_a$ is a function of the slab from $-2a$ to $-a$ and of that initial price. In $a$ units it is the difference of two expected prices from the new input with time separation $\Delta=t/a$. Approximate it using only positions within distance $L$ of the query in those units and only confined actions of the exposed slab. First compute a starting profile at $-a$ on a small subball of radius $L/8$ using the initial data on a larger ball and confinement in radius $L$. In the two independent-future expectations restrict the minimizing start to that subball. Subtract the same new height at the query and clip at a large polynomial in $L$. The replacements agree with the original calculations except on events of probability smaller than every inverse power of $L$. Indeed the stationary growth bound on dyadic shells, simultaneous correction estimates and the kinetic comparison at duration one confine all required optimizers, uniformly for the query subball. At the boundary of the smaller subball the distance to the confinement boundary is still of order $L$. One may use a bounded default for confined prices failing the chosen polynomial bounds. Errors in the conditional means at either duration separately are $O_N(L^{-N})$ in any fixed moment, by Jensen and the ordinary moment estimates.

To retain the factor $\Delta$ we need a local approximation to the unrestricted derivative. This does not require differentiating the confined law. For $L\ge 2$ compute the local approximation to the derivative by a fixed forward difference of step $L^{-M}$ of the two localized **values**, at durations $u$ and $u+L^{-M}$ in unit coordinates. Its difference from the corresponding unrestricted difference is $O_N(L^{-N})$ for any $N$ after increasing the value accuracy by $M$. The unrestricted difference approximates the unrestricted derivative to order $O(L^{-M})$ in each fixed moment by the uniform second derivative bound used in (60). Integrate this local derivative approximation from $1$ to $1+\Delta$. It uses only the confined exposed data, given the past, and the approximation error is $O_N(\Delta L^{-N})$ by taking $M>N$. This latter argument suffices for (62).

Center that local variable conditionally on $\mathcal F_{-2a}$ and multiply back by $q(a)$. The target after centering is exactly $Y_a$. The approximants at distance greater than $2L w(a)$ are conditionally independent and centered. Apply Cauchy–Schwarz to the errors and use (60) to prove (62). For the recent difference the same proof at fixed scale needs just value localization and conditional centering, with all moments bounded. In particular its covariance has arbitrarily high polynomial decay. If $t$ is small the recent constants in this proof need not give the right power of $t$, since we will rescale the final result.

The integrated bound for a term of (61) is at most
$$
                     C t^2 q(a)^2 w(a)^2/a^2
                         =C t^2 q(a)^3/a .                      \tag{63}
$$
It is summable uniformly for the dyadic sequence because $3k_+<1$. This proves absolute convergence and uniform spatial tightness of the covariances at $t=1$, by treating a fixed finite part first. The same proof applies to $\mathbb E[Z_1\mid\mathcal F_0]$ by replacing the recent difference with $\mathbb E[Z_1\mid\mathcal F_0]-P_1$, using the exposed slab $[-1,0]$ and integrating out the independent future. The spatial-average assertion follows by integrating the covariance against $\int \varphi(u)\varphi(u+x/R)\,du$.

For positivity split off $Z_1-\mathbb E[Z_1\mid\mathcal F_0]$. Its covariance is integrable by the recent-slab estimate and nonnegative everywhere. Indeed at fixed starting profile the two heights are increasing functions of the cost array, by finite approximations to the minimum. Apply positive association and then integrate over the profile. Its point variance is positive, since even the trial at the origin has arbitrarily negative support and the value is finite. Continuity gives a positive integral. The remaining prediction has nonnegative integral by the spatial variance formula, with cross terms zero. The lower bound is uniform. To see this, the point variance of the fresh difference is half the mean square difference of the values in independent fills with the same initial profile. This is continuous on the compact family by stationary profile continuity, independent sampling, localization and uniform integrability. The uniform modulus in quadratic mean in the spatial argument follows in the same way, or from the ordinary height modulus and conditional contraction. Thus a fixed small disk gives the uniform lower bound. Finally the stationary height in units at $t$ has the stationary law in $\Phi_t D$. Changing variables gives the middle identity of (59), using $w(t)^2=tq(t)$. This proves all assertions. $\square$

### Theorem 29. A Gaussian process in time, white in the spatial test coordinate

For every finite list of spatial tests the processes $Z^{[R]}(\varphi)$ converge on compact time intervals, as $R\to\infty$, to a centered continuous Gaussian process with covariance
$$
     \langle\varphi,\psi\rangle_{L^2}
                   \frac{V_D(t)+V_D(u)-V_D(|t-u|)}2,\quad t,u\ge0.       \tag{64}
$$
Here $V_D(0)=0$. Along $D_n\to D$ in the normalized family and $R_n\to\infty$ the same assertion holds with limit (64) for $D$. In particular the unit-time normal approximation divided by $\|\varphi\|_2\sqrt{V_D(1)}$ for $\varphi\ne0$ is uniform over this family. If $D$ is self-similar the temporal process for a fixed test is a constant multiple of fractional Brownian motion of Hurst exponent
$$
                              \mathcal H=(1+3\kappa)/2 .          \tag{65}
$$
The field being averaged here is the **actual change of stationary height**. The space-time white noise of *Flux*, Theorem A, concerns the error after subtracting the short-time prediction and integrating also in time. The temporal covariances in (64) retain the predictable part.

**Proof.** Fix a real linear combination of finitely many times and tests. Use the same $T_0$ and time intervals in (61) for all of them. The recent difference is centered conditionally on the past at $-T_0$ and uses the independent slab up to the largest observation time. Each earlier difference is centered conditionally at the earlier of its two times and uses the next independent slab. By (63) the sum past any fixed cutoff has spatially normalized second moment tending to zero with the cutoff, uniformly in $R$ and the law, by orthogonality. This holds for any compactly supported smooth weights by Cauchy–Schwarz on their translates. Keep finitely many time slabs initially.

For each retained difference approximate by bounded local calculations as in (62), including the exact conditional centering of each approximation. For a fixed slab and fixed list of times, the value localization alone works, since we no longer need a factor uniform as $a\to\infty$. The spatially normalized mean square errors tend to zero uniformly in $R$ as the locality radius tends to infinity. To verify this, for an approximation of radius $L$ use the pointwise error $O_N(L^{-N})$ for covariance out to distance $4L$ in the corresponding units. Beyond this range compare the true term at each site to an approximation with radius one quarter of the separation, retaining the original radius-$L$ approximation in the error. The two local differences are conditionally centered with disjoint action data. Cauchy–Schwarz bounds the remaining covariance by arbitrary inverse powers of the separation. Integrate. All these estimates are uniform for the fixed finite list of slabs.

For one fixed approximation, condition on the past of its slab. After centering, the bounded field has a fixed finite dependence range given that past. Its conditional variance after integration with the rescaled weights concentrates around its deterministic mean. Indeed the conditional covariance between $x$ and $x+y$ is zero for $|y|$ above a fixed bound. For each remaining $y$ it is a bounded function of the anchored initial profile on a fixed ball around $x$. This uses the localization of the initial price too, and clipped quantities expressed as differences from the initial price at the query. Integrate in $x$ with weights $R^{-2}\varphi(x/R)\psi((x+y)/R)$. The variance of that integral tends to zero by the spatial mixing estimate of *Rays*, §5, on anchored fixed balls. Explicitly, in the double integral the region of separations below $M$ costs $O_M(R^{-2})$, and on its complement the covariance is uniformly small as $M\to\infty$. Integrate over bounded $y$. For the varying-law version the fixed-ball mixing is uniform by the uniform cone estimate with confined approximations, as in the proof of that mixing estimate.

Here are details of the conditional Gaussian approximation. In the observation box take squares of side $R^{1/4}$ separated by corridors wider than the dependence range. The discarded region has area $o(R^2)$ and hence conditional normalized variance $o(1)$ by boundedness and finite range. The retained centered integrals divided by $R$ are conditionally independent and bounded in absolute value by $C R^{-1/2}$. Their total conditional variance is uniformly bounded. Expanding their characteristic functions through order two, the sum of absolute third moment errors tends to zero, bounded by the maximum size times the total variance. Multiplication gives a Gaussian characteristic function with that conditional variance, with error tending to zero in $L^1$. Replace the variance by its deterministic mean using the concentration just proved. Starting at the most recent slab, all earlier terms are measurable at its initial time. Successive conditional expectations thus give the characteristic function of a centered normal variable of the summed deterministic variance, up to $o(1)$. The approximation in mean square permits removal of the local and temporal cutoffs. This proof allows a changing deterministic variance at each approximation step.

The variance of the original combination converges by (59) and polarization. For two times the spatial cross covariance of their increments is even in the separation by rotation through $\pi$, and the reversed order equals it by stationarity in space. The covariance of their difference is that of an increment of length $|t-u|$. This gives (64). For varying laws, compact covariance convergence follows by profile continuity, independent slab evolution, localization and uniform moments. The uniform tail in (62)–(63) proves continuity of the integral at each positive time. Finally stationarity of temporal increments and (59) imply a bound $C|t-u|^{1+3k_-}$ on the second moment of every tested process increment for $|t-u|\le1$, uniformly in $R$. On the dyadic time grid the expected square of the maximum increment at level $j$ is at most $C 2^{-3k_-j}$. Summing the square roots on finer grids gives the usual uniform modulus in probability, proving tightness in the continuous topology. For exact scaling, (59) yields $V_D(t)=V_D(1)t^{1+3\kappa}$ and identifies (65). $\square$

### Theorem 30. A scalar path statistic realizing the two indices

Use any **one** nonzero smooth compactly supported real test $\varphi$ and the continuous trace
$$
                    X_D(t)=\int\varphi(x) Z_t(x)\,dx .
$$
Define the exponent at zero using $O(t^h)$ with no subtraction of a polynomial, and write $\underline k_0(D)=\liminf_{t\downarrow0}\log q_D(t)/\log t$. Then
$$
 \boxed{\quad \sup\{h:X_D(t)=O(t^h)\text{ as }t\downarrow0\}
                 =\frac{1+3\underline k_0(D)}2\quad\text{a.s.}\quad}      \tag{66}
$$
The infimum and supremum of the right side over the normalized limit set are $(1+3\kappa_-)/2$ and $(1+3\kappa_+)/2$, respectively, both attained. Thus if the indices are different, two such scalar traces are mutually singular already on every sufficiently short time interval, witnessed by a single event in the germ at zero. A sufficient condition for equality is that the two backward extremizers below have scalar trace laws with a common nonzero component at the germ. Equality of the germ laws would be a stronger requirement.

**Proof.** Set $\sigma_D(t)=w_D(t)q_D(t)=\sqrt{t q_D(t)^3}$. By changing units,
$$
             X_D(t)/\sigma_D(t)
              \ \overset{\rm law}=\ Z_1^{[1/w_D(t)]}(\varphi)
                                   \quad\text{in }\Phi_t D.       \tag{67}
$$
Thus the small-time law divided also by $\|\varphi\|_2\sqrt{V_{\Phi_t D}(1)}$ is asymptotically standard normal. In particular along any sequence $t_n\downarrow0$ and $\epsilon_n\downarrow0$, the probability of $|X_D(t_n)|\le\epsilon_n \sigma_D(t_n)$ tends to zero. This uses only compactness, Theorem 29 and the uniform positive variance.

By (59) the second moment of a temporal difference of length $u$ is bounded by $C\sigma_D(u)^2$. Subdivide $[0,t]$ dyadically. At level $j$ the maximum grid increment has $L^2$ norm at most $C 2^{j/2}\sigma_D(t2^{-j})\le C' 2^{-3k_- j/2}\sigma_D(t)$. Sum and use continuity. Along dyadic $t$ the supremum up to $t$ is therefore almost surely $O(t^{-\epsilon}\sigma_D(t))$ for each $\epsilon>0$ by Chebyshev and summability. This proves the lower bound on the exponent in (66). For $h$ strictly above the displayed value take a sequence realizing the lower limit in $\underline k_0(D)$. Then $t_n^h/\sigma_D(t_n)\to0$. For any fixed integer $C$ the event that $|X_D(t_n)|\le C t_n^h$ eventually has probability zero by (67). Countable exhaustion proves the upper bound.

For completeness let $T=\Phi_2$ on the compact normalized limit set and $f(D)=\log q_D(2)$. The map $T$ is a homeomorphism with inverse $\Phi_{1/2}$ by change of units. By the extremal selection formula of *Rays*, Theorem C, the minimum and maximum of the $n$-step sums of $f$ divided by $n\log2$ tend to the indices. The range of the corresponding **backward** sums is identical for every $n$ by surjectivity. They are $-\log q_D(2^{-n})$. Bounded-ratio interpolation follows from the uniform powers. To see attainment without a pointwise ergodic argument, for the maximum take orbit segments whose average approaches the maximum. Subtract the limiting maximum per step minus $\epsilon$ from each entry, in backward order. The total is at least $n\epsilon/2$ for large $n$. Start just after a minimum partial sum including the initial zero. All subsequent prefixes have nonnegative sums, and their available length tends to infinity by boundedness. Take a compact limit of starting states and then let $\epsilon$ decrease to zero, preserving each fixed prefix inequality. This gives a state whose backward averages converge to the maximum by the uniform upper bound. Apply the same proof to $-f$. This proves attainment and the claimed germ separation. $\square$

In particular (66) is a criterion about a single time series obtained by spatial averaging. It does not claim that black noise or independence of the errors in *Flux* forces agreement of that series for different scaling limits. Even in the self-similar case (65) retains the unknown exponent. The area bound in Theorem 28 for the single static prediction is insufficient for Track 162 Theorem 11, which requires a determining family of affine-invariant profile tests.

### Theorem 31. Uniform small intervals, even with a prediction from the past

For the trace of Theorem 30 there are $c>0,C<\infty$ such that for every normalized $D$, every $\mathcal F_0$-measurable scalar $Y$, $0<t\le1$ and $\epsilon\ge0$,
$$
             \mathbb P\{|X_D(t)-Y|\le\epsilon\sigma_D(t)\}
                              \le C(\epsilon+t^c).               \tag{68}
$$
In particular for each fixed law, almost surely,
$$
 \log|X_D(2^{-n})|=\tfrac12\log(2^{-n})
                       +\tfrac32\log q_D(2^{-n})+o(n).          \tag{69}
$$

**Proof.** By (67) it suffices to prove a bound $C(\epsilon+R^{-c'})$ for the unit-duration spatial average with an arbitrary past-measurable center in the same units. Only the fresh centered difference matters, since its conditional mean may be absorbed into the center. Denote the unit increment by $Z(x)$.

Localize the uncentered $Z(x)$ using only the initial profile relative to $x$ on a ball of radius $L=(1+\log R)^B$ and fresh action data confined there. Use a smaller starting ball and clip at a large logarithmic power. By taking $B$ and the clip power large, this changes $Z(x)$ in $L^2$ by $O(R^{-10})$ uniformly in $x$, by kinetic comparison, the stretched exponential growth bounds and diagonal trial. Center the localized variable conditionally on the past to obtain $\widetilde Z(x)$. Its weighted normalized integral differs from the original fresh centered integral in $L^2$ by $O(R^{-9})$ by Minkowski. Its conditional variance $S_R$ has expectation bounded below by a positive constant for large $R$, by the fresh variance proof of (59), applied directly to that term. This includes signed $\varphi$, since the limiting factor is $\|\varphi\|_2^2$ and the fresh covariance tails are uniform.

In fact $S_R$ is bounded below by a fixed positive number except with probability $O(R^{-c_1})$. To verify the rate in the conditional variance argument of Theorem 29, each covariance integrand uses initial anchored data in a ball of radius $3L$ and is bounded by a logarithmic power. The integration over relative displacements of length at most $2L$ costs only logarithmic powers. In the variance of this double integral the pairs of base sites separated by less than $R^{1/2}$ contribute $O(R^{-1}(1+\log R)^C)$ after normalization. For larger separations the total variation mixing error is $O(R^{-c_2})$ even on these logarithmic balls. Indeed put the ball of radius $3L$ in unit coordinates by the uniform powers, then use the cone proposition of *Rays* at parameter $R^{1/8}$ and a common destination at depth $8R^{1/8}$ above each center in those units. The two sets of finite arms remain inside disjoint balls of radius $R^{1/2}/3$ in the original coordinates except with superpolynomially small probability, by the upper width power and motion. Their anchored increments recover the respective stationary profiles except with the cone failure probability. Use confined independence as in *Rays*, §5. This proves the claimed polynomial variance bound and the lower probability estimate by Chebyshev.

Condition on the past. Keep squares of side $R^{1/4}$ with corridors of width $4L$, intersecting the support of the rescaled weight. The omitted conditional variance is $O(R^{-1/4}(1+\log R)^C)$ by the deterministic dependence range and boundedness. Thus the sum of the retained conditional variances is bounded below on the preceding good event by the triangle inequality for conditional standard deviations. The centered contributions $U_i$ of the kept squares are conditionally independent and bounded by $R^{-1/2}(1+\log R)^C$. For $|\lambda|\le R^{1/4}$, squaring each conditional characteristic function using an independent copy and applying $1-\cos x\ge c x^2$ for small $x$ gives
$$
          \left|\mathbb E[e^{i\lambda\sum U_i}\mid\mathcal F_0]\right|
                              \le \exp(-c_3\lambda^2)
$$
on the good event. A translate of an interval of radius $\epsilon'$ consequently has probability at most $C(\epsilon'+R^{-1/4})$ there. For example dominate its indicator by a constant times $(\sin u/u)^2$ at $u$ equal to the centered argument divided by $4(\epsilon'+R^{-1/4})$. Its Fourier transform is triangular with support inside the displayed frequency range and supremum at most $C(\epsilon'+R^{-1/4})$. This works at a past-dependent translate. Restore the corridors and localization errors by allowing an extra $R^{-1/16}$ in the radius and applying Chebyshev. This proves (68) using the uniform power bounds for $w(t)$.

For (69) use (68) at $\epsilon=2^{-\eta n}$ and use the upper second moment bound of (59) at threshold $2^{\eta n}$ in standard units. Both failures are summable for every fixed $\eta>0$. Take a countable sequence $\eta\downarrow0$. In particular the logarithm is almost surely defined for all sufficiently large $n$. $\square$

### Corollary 32. A single-lag formula using two scalar measurements

For *any coupling* of two stationary traces define
$$
 B_\lambda(D,E,t)=\mathbb E\left[\left(
          \frac{\min(|X_D(t)|,|X_E(t)|)}{\max(|X_D(t)|,|X_E(t)|)}
                              \right)^\lambda\right],
$$
with the ratio defined to be zero when both measurements vanish. For all sufficiently small fixed $\lambda>0$, uniformly for small $t$ and all pairs of normalized limits,
$$
       B_\lambda(D,E,t)\asymp
          \left(\frac{\min(q_D(t),q_E(t))}{\max(q_D(t),q_E(t))}\right)^{3\lambda/2}.
                                                                    \tag{70}
$$
In particular with the backward extremizers $D_-,D_+$ in Theorem 30,
$$
       \kappa_+-\kappa_-=
          \frac{2}{3\lambda}\lim_{n\to\infty}
             \frac{-\log B_\lambda(D_-,D_+,2^{-n})}{n\log2}.      \tag{71}
$$
One may replace this expectation by the infimum over all pairs. No choice or reconstruction of a common optimal coupling is necessary.

**Proof.** Label the larger and smaller standard units $\sigma_b,\sigma_s$, write $a=\sigma_s/\sigma_b\le1$, and $U,V$ for the respective absolute observations in their own units. With probability bounded below both are in a fixed compact subinterval of $(0,\infty)$ by (68), the second moment bound and the union bound. This gives the lower bound. On $U\ge t^c$ the ratio is at most $aV/U$. By (68), summing dyadic intervals from $t^c$ to one gives $\mathbb E[U^{-2\lambda}\mathbf1_{U\ge t^c}]\le C_\lambda$ for $2\lambda<1$. Cauchy–Schwarz bounds the contribution by $C a^\lambda$. On the omitted event use $O(t^c)$, absorbed in $a^\lambda$ since $a\ge c' t^{3(k_+-k_-)/2}$ and $\lambda$ can be chosen sufficiently small. This proves (70). Apply the backward extremal-sum formula in Theorem 30 to get (71). $\square$

The precise remaining global lower bound in this formulation is $B_\lambda\ge 2^{-o(n)}$ along some unbounded sequence for those two extremizers. The statistic uses a single spatial test, one lag, no optimized site, no externally chosen height normalization and no derivative. Within-law anti-concentration alone permits the two standard units to separate by a power and cannot prove that lower bound.

## 16. Dependency and scope ledger

In §§1–14 the pair of coordinates at time zero consists of the sum $S$ and the difference $D$. In §15 the subscript $D$ is a continuum metric law. The spectral parameter $b$ is a spatial ratio. The strip (52) is in spatial dimensions. Time exponents in (59)–(71) use unmodified physical duration.

| Result here | Inputs and logical scope |
|---|---|
| (1)–(3) | *Rays* slope law, independent slabs, affine shear and reversal as in *Braids* and *Midpoints*. Track 138 Proposition 5.1 and Track 159 Theorem 4.1 identify the counting limit. Track 145 (1.1) is used only in the explicitly conditional implication after (1). |
| (4)–(12) | Track 159 Theorem 2.1, §3.1 packing and separated-candidate estimate, Theorem 3.1 and its compact extension, §4.2 (16)–(17), and the far-arm part of §4.3. The continuous-array and motion inputs here and below include *Midpoints*, “Bounds on motion”, no bubbles and its bend estimate, the confined price estimate of *Inside* or *Pairs*, and separated confined actions in *Braids*. The time-exterior claims concern the unmarked observation or lower bounds obtained by revealing more. |
| (13)–(27) | The same through inputs, including stationarity along the selected path. Lemma 12 uses the cheap crossing and simultaneous lower tests in *Pairs*, as in Track 159 (34) and Track 162 §9.2. Theorem 15 uses the end lists and competitor estimate of *Midpoints*, the witness count of *Pairs* with the random-list argument of Track 159 §2.2, and the scalar estimate of Track 159 §2.1. The proof of (23) by time averaging does not need Theorem 15. |
| (28)–(37) | The short-velocity argument of the supplied dilation note, its ray and free-start calculations, the ordinary shear and localization inputs, and the duration result. For the switch at positive step the two laws need only independent composition, integrability and common shear. For general laws the differentiated estimates use the uniform versions in Track 159 §7.3. Profile identification in Theorem 20 uses attraction in *Rays* Theorem A. Track 171 Theorem 1.1 would enter only after profile equality. |
| (38)–(58) | The unmarked tower, duration smoothing, and the preceding through localization. In the proof of (52), (57) with Proposition 8 can replace the point-bridge nonvanishing argument for the difference-of-dilations kernel. This gives a route to the even strip independent of Lemma 12. The odd family uses the point bridge. |
| (59)–(71) | Uniform duration smoothing and the ordinary stationary growth, moment, cone and mixing bounds of *Rays*. Use the compact normalized rescaling family and powers in *Pulses*, stationary profile continuity via the uniform cone estimate as in Track 147 Theorem 1.1, positive association in *Braids*, and the cheap trip property in *Pulses*. The extremal formula is the selection argument of *Rays* Theorem C, also stated in Track 159 Theorem 9.1. Neither a through law nor any self-similar member is required here. *Flux* is a comparison of observables only. |

### What remains open

* **One profile.** The covariance calculation for the time increment and its static prediction uses a difference of two durations with a fixed input. It supplies no summable estimate for the arbitrary nonlinear tests in Track 162 (33). I have not crossed Wall A at one.
* **Selected local sum.** The fixed-aperture lower bounds on the pair, the extra scalar on the time faces, and the obstruction at unrestricted aperture are three distinct conclusions. I cannot identify a nonzero row of the amplitude response on a fixed spatial sum ball, bound the second singular value there, or establish the mixed rank estimate in Track 159 (47). The spatial displacement tails of the even construction need to be excluded or estimated by the actual local norm. At a retained mark one must also use the marked conditional kernel.
* **Global exponent.** An estimate comparing the two scalar amplitudes in (71) to subpower precision along one subsequence would suffice. The within-law lower bounds, even around arbitrary predictions from the past, do not relate those scales across different laws. I have neither equality of the indices nor a new numerical upper or lower exponent bound.
