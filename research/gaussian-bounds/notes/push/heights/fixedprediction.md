# Two independent completions at one fixed cut

This sharpens the same-law collision estimate behind [One face](../../../oneface.tex) for a meeting on the whole plane. It also gives a quantitative almost sure dimension lower bound with the square restriction of that paper. We use [Predicted](../upper/predicted.tex), [Centered](../../../centered.tex), and [Destinations](../../../cheapest.tex) §3 with their inputs. In particular we need the total variation continuity for one price profile after strictly positive time used in Centered §4. The proof does not assume joint total variation continuity for two different prices evolved in a shared field.

## 1. Results

On \([-1,1]\) take a priced trip in a directed law \(D\), with no outside alternative. Write \(P=(p,g)\) for its initial and terminal prices, \(Z\) for the optimal value and \(X\) for the unique optimal path. In the main example both prices prescribe the point zero. We use the notation
\[
 q_s^2=\operatorname{Var} F_{0,s}(0,0),\qquad W_s^2=s q_s,\qquad
 b_s=s/q_s^2,\qquad D_s=D^{[s]} .
\]
Thus \(q_1=1\) and \(c(s/t)^\rho\le q_s/q_t\le C(s/t)^\sigma\) for \(0<s\le t\), with \(0<\sigma\le\rho<1/3\). Let \(\mathcal F_t\) be the past of this trip, and let
\[
            \pi_t=\mathcal L(X_t\mid\mathcal F_t),\qquad
            K(t)=\operatorname{Var}\mathbb E(Z\mid\mathcal F_t).
\]
Equivalently \(\pi_t\) conditions just on the whole incoming price at \(t\). There is **no integration in the initial position or in \(t\)** in the next theorem.

**Theorem.** Uniformly on compact subintervals of \((-1,1)\) and on bounded boxes of compact offers as in Centered, for small \(h>0\),
\[
 \begin{split}
 J_{t,h}(P)&=\mathbb E\int\pi_t(\overline B(x,W_h))\,\pi_t(dx)
                            \asymp b_h,\\
 K&\in C^1(-1,1),\qquad c\le K'(t)\le C .                         \tag{1}
 \end{split}
\]
The bounds are uniform over the laws. The function \(K'(t)\) is jointly continuous in \(D,P,t\) on such boxes. The two quantities \(J_{t,h}/b_h\) and \([K(t+h)-K(t-h)]/(2h)\) are equicontinuous in \(P,t\) there for all sufficiently small \(h\) (uniformly in \(D\)).

For \(P\) the two zero points and \(t=0\) this gives a power \(2(1-2k)/(1+k)\) in spatial radius for the **mean** probability of two nearby choices if \(q_h=h^{k+o(1)}\). For the meeting on the square of One face at the same law, almost surely the lower local dimension of either conditional law at almost every sampled point is at least
\[
                \frac{2(1-2k^*)}{1+k^*},\qquad
             k^*=\limsup_{h\downarrow0}\frac{\log q_h}{\log h}.
                                                                    \tag{2}
\]
The square restriction in this last assertion is handled by localizing after selection. This does not by itself give the first estimate in (1) on the square.

## 2. A paired evolution

Permit now two experiments with the **same** initial price \(p\) and two possibly different terminal prices \(g_1,g_2\). Write \(P=(p,g_1,g_2)\) in this case, and \(P_i=(p,g_i)\). The single experiment above means \(g_1=g_2\). For the collision use a common field through \(t\), independent fields afterwards, and take \(J_{t,h}=\mathbb P(|X^1_t-X^2_t|\le W_h)\) for the two winners. For \(K\) use the covariance of the predictions of the two minima in one ordinary field. Put
\[
      B_{t,h}(P)=J_{t,h}(P)/b_h,\qquad
      R_{t,h}(P)=\frac{K(t+h)-K(t-h)}{2h}.
\]
Both are nonnegative. For \(R\), expose a common past up to \(t-h\) and independent exteriors on the right after \(t+h\). Given these exteriors, take the covariance of the two priced minima in one shared filling on the intervening interval. Its expectation is the numerator for \(R\) by subtracting the product of means, and the covariance is nonnegative by positive association. The same calculation works without assuming identical initial prices. Constant shifts of prices can be discarded throughout.

For \(0<s<1-|t|\), expose the left exterior of \([t-s,t+s]\) in a common field and the two right exteriors in independent fields. Change units by \(s,W_s,q_s\), keeping the full price profiles at the new endpoints. Denote the expectation operator for these new states by \(T^D_{s,t}\). For \(F=B\) or \(R\), and \(0<h\le s\),
\[
                F^D_{t,h}=b_s^{-1} T^D_{s,t} F^{D_s}_{0,h/s}.       \tag{3}
\]
For \(B\) this is composition with \(W^{D_s}_{h/s}=W_h/W_s\), and \(b_h=b_s b^{D_s}_{h/s}\). For \(R\) use the conditional covariance calculation with the two exposed exterior intervals and rescale both values by \(q_s\).

Here are the count and regularity estimates needed for (3). Use the states of Centered §2 in duration two. For each of the two pairs normalize its kinetic score
\[
                 p(x)+g_i(y)+|y-x|^2/4
\]
by subtracting its own infimum. Use \(M\) the sum of the two counts of Centered, with levels and units changed by bounded factors. Prices may be arbitrary admissible prices there. All their weighted sublevels are compact. For two paired states write \(P\sim_L P'\) if for each \(i\) the two corresponding normalized scores agree through \(L\) in the very same coordinates, including equality of the sublevel sets. No reassembly of components or independent translations are allowed in this definition. Fix \(p_0>4\), \(r\) large with \(\sigma r>4\), and take the count power sufficiently large. Write
\[
 |v|_0=\sup_P |v(P)|/M(P)^{p_0},\quad
 [v]_r=\sup_{P\sim_L P',\,L\ge1}
       \frac{L^r |v(P)-v(P')|}{\max(M(P),M(P'))^{p_0+1}}.
\]
We have
\[
\begin{split}
 |T_{s,t}v(P)|&\le C(1+s^4 M(P)^{p_0}) |v|_0,\\
 [T_{s,t}v]_r&\le C |v|_0+C q_s^r [v]_r.                          \tag{4}
\end{split}
\]
For the first line use the drift of Centered §3 separately on the two marginals. Take its moment orders sufficiently large for (4) and Predicted, and its contraction exponent at least 100. The passage between units using mean excess there and standard deviation here is as in Pinning §2, by bounded level changes and subdivision. For the second line repeat the agreement estimate of Centered §4 with the same three exterior fields in both states. For \(L\) above a sufficiently large logarithmic power of the larger count, except for probability \(C e^{-cL^c}\), each trial within \(c_0 L\) of its own new kinetic minimum uses a parent pair in the old sublevel \(L\), in parent units. Each of the two children therefore has the same normalized score as its partner through \(c_0 L/q_s\) in child units. Indeed all contributing arms transfer with identical original scores. For smaller \(L\) use only the first line and the extra count power in the denominator. This proves (4) by Hölder on the failure event.

For fixed \(s\) and \(1-|t|-s\) bounded below by a positive constant, the functions \(T^D_{s,t}v\) with \(|v|_0+[v]_r\le1\) are equicontinuous in \(t,P\) on bounded boxes of compact offers, uniformly in \(D\). This is the first assertion of the boxes lemma of Centered §4 with exactly the following modification. Truncate all three child faces to a large disk. Outside an error tending uniformly to zero they retain the sublevels through any specified large \(L\) of each child pair, by the motion estimate there. On success use agreement, and on failure the count moments and the polynomial bound on the restricted counts, taking the disk radius a sufficiently large multiple of \(1+L\). The three restricted profiles have independent laws, since one uses **one** common left price and two independent right prices. Apply the positive-duration variation continuity for each restricted profile as in the boxes lemma. Truncation makes the tested functions bounded. This proves the claimed equicontinuity. We use compact offer lists on each face, with the Hausdorff topology on the sets of position-price pairs, retaining the lowest price at each position when evaluating.

## 3. Time integrals for a single price pair

For a fixed bounded box of compact offers with identical experiments, on any compact \(I\subset(-1,1)\),
\[
                \int_I B_{t,h}\,dt+\int_I R_{t,h}\,dt\le C_I        \tag{5}
\]
for all sufficiently small \(h\). For the two zero point prices, there is one such interval \(I_0\) for which both integrals separately are bounded below by a uniform positive constant.

For \(R\) the upper bound follows by increasing martingale variance and the bounded moments of \(Z\). In the point case the full variance \(q_2^2\) is uniformly positive and all but a small part is acquired on an interior interval. For example, at either end the effect on \(Z\) of independently resampling a duration \(d\) has second norm tending uniformly to zero as \(d\downarrow0\). Use the old optimizer to compare keeping the two endpoints of the resampled interval, then reverse roles. All kinetic terms cancel and confinement with the short-duration correction estimate on bounded apertures gives the claim, also in second norm by the ordinary moment bounds. Conditional variance proves the assertion at the terminal end and conditional Jensen at the initial end. Thus one may fix a slightly larger interior interval \(I_0\) as required.

For \(B\) we give the details for using Predicted without integrating over positions. Take a small gap of half-length \(s\) centered at \(t\), and use the count \(N_s\), velocity bound \(A_s\), distance \(D_s^*\), weight \(V_s\) and good event \(G_s\) of Predicted §3 on the paired state of (3). Use nominal velocity zero in both problems. The conditional estimates there apply verbatim, since they are estimates of the two individual kinetic levels and their distance with shared left and independent right evolution. Only the initial state has changed. At a fixed positive gap size \(s\) bounded away from the boundary, the initial compact aperture gives all required count and velocity moments by the same completion to the parent as in Predicted. In detail the original endpoint velocities are bounded on the fixed compact aperture. In bounding velocities from parent to child one can use the uniform bound on these original velocities in place of a prescribed point chord. The count drift applies to compact price offers. Thus on a geometric list \(s_j=h\delta^{-j}\), stopped at \(s_m\) in a fixed small range depending on \(I\), the estimate in §3 there gives
\[
             \mathbb E V_h\le C\sum_{j=1}^m \delta^{3(j-1)}
                        \mathbb P(G_{s_j})+C_I h^3.                \tag{6}
\]
The two conditional measurements in Predicted §4 give
\[
               J_{t,h}\le C\mathbb E V_h,\qquad
                   2h R_{t,h}\le C q_h^2 \mathbb E V_h .          \tag{7}
\]
Indeed there the event of two close midpoints requires \(D_h^*\) bounded by a random variable with all conditional moments. For the common-filling covariance of the two minima one uses disjoint tubes on large \(D_h^*/A_h^2\), and the main terms use the same zero relative velocity. Neither argument uses a relative-position integration.

For the upper bound of \(B\), Predicted §6 gives
\[
                    \int_I \mathbb P(G_s)\,dt\le C s/q_s^2 .
                                                                    \tag{8}
\]
To see this directly, given the past through \(t-s\), write \(H(z)\) for the conditional probability of the individual good count, good velocity and near-chord test there, with center \(z\). The two exteriors on the right are independent. If the joint good event holds, both tests hold for every \(z\) in one common disk of radius \(W_s\), with enlarged fixed bounds. Hence
\[
              \mathbb P(G_s)\le C W_s^{-2}\int\mathbb E H(z)^2\,dz.
\]
Use the single cheap-crossing test \(b_z\) of Predicted §6 in the shared gap with velocity zero. The test is centered, its spatial covariance has absolute integral \(O(W_s^2)\), and association gives
\[
 \mathbb E[(\mathbb E(Z\mid\mathcal F_{t+s})-
      \mathbb E(Z\mid\mathcal F_{t-s}))b_z\mid\mathcal F_{t-s}]
                                  \ge c q_s H(z).
\]
In fact on the individual good event the gap minimum on the cheap-crossing event is smaller than the conditional mean by at least \(q_s\) by choosing the fixed saving large compared with the count and chord bounds. Off that event the conditional covariance remains nonnegative. This uses only monotonicity of the priced minimum as in Predicted. The spatial covariance bound by conditional duality therefore gives \(\int \mathbb E H(z)^2 dz \le C W_s^2 q_s^{-2}(2s R_{t,s})\). Integrate in \(t\) to prove (8). Combining with (6)–(7) gives the upper estimate since \(b_{s_j}/b_h\le C\delta^{-j}\) and \(h^3\le C b_h\).

For the point-case lower bound, use Predicted §5. It gives \(\mathbb P(G_s)\le C\mathbb P(|X^1_t-X^2_t|\le C_* W_s)\) by forcing two fast visits in the independent futures. This step is conditional on the gap exteriors and independent of the old prices. Given the shared past the two completions have identical independent laws. For any probability measure on the plane, the probability that two independent samples are within \(aR\) is at most \(C(1+a)^2\) times the probability for distance \(R\), by a grid of cells of diameter \(R\) and \(2xy\le x^2+y^2\). Hence for \(s=s_j\) the right side is at most \(C \delta^{-j(1+\rho)} J_{t,h}\). It follows from (6) and (7) that
\[
                   2h R_{t,h}\le C q_h^2(J_{t,h}+h^3).
\]
The positive integrated bound on \(R\) proves the lower integrated bound on \(B\). This establishes all of §3.

## 4. A uniform bound removing the time average

For either \(F=B\) or \(F=R\), fix \(0<\epsilon<1\) and put
\[
           A=1+\sup_{D,\ \epsilon\le h\le1}|F^D_{0,h}|_0,\qquad
           L_*=1+\sup_{D,\ \epsilon\le h\le1}[F^D_{0,h}]_r .
\]
These are finite before any estimate. Indeed \(1/b_h,1/h\) are bounded at fixed \(\epsilon\). The minimum less its kinetic benchmark has moments bounded by a fixed power of \(1+\log M\) by the full-trip version of the level estimate in Centered §3. For agreeing states, couple by using the same actual fields. Except on the same small probability event as for (4) the winning pairs use the matched region, and the winners and normalized minimum values coincide. For \(R\) this comparison is used separately in the products for the two cut times, with each price pair's own kinetic benchmark removed before taking products. Hölder on the failure event gives finiteness of the seminorm; levels \(L\) up to a fixed logarithmic power of the count are covered by the extra count power. In particular both norms are bounded independently of \(\epsilon\) if \(h\) is bounded away from zero.

Fix a small \(s>0\). For \(h\le s\), the width \(h/s\) remains in the range defining the suprema. Taking \(s\) sufficiently small in (3) and (4) gives
\[
                L_*\le C A,\qquad
        A\le C+2\sup_{D,\ \epsilon\le h\le1,\ M(P)\le M_0}
                                             F^D_{0,h}(P)          \tag{9}
\]
for a fixed large \(M_0\). Indeed \(Cq_s^r/b_s<1/2\) by the choice of \(r\), and \(C s^4/b_s\) is arbitrarily small. For \(M>M_0\) the remaining factor is \(C/(b_s M_0^{p_0})\), made small after choosing \(s\).

We claim that for any fixed \(\eta>0\), on \(M\le M_0\) one has
\[
           F^D_{0,h}(P)\le \eta A+
                C_\eta \sup_{Q\in\mathcal K} F^D_{0,h}(Q,Q),       \tag{10}
\]
where on the right we use two **identical** price pairs \(Q\) in one bounded box \(\mathcal K\) of compact offers. The box and constants are independent of \(\epsilon\). This reduction avoids a joint smoothing assertion for different starting prices.

First choose a large fixed dyadic \(L\) and keep on each face only its projection of the compact sublevel through \(L\), taking the union on the common face. The new state agrees through \(L\) and its count does not increase. By (9) the error is at most \(C A M_0^{p_0+1} L^{-r}\), made at most \(\eta A/2\). The retained sets are covered on each face by at most \(C M_0 L^b\) closed balls of radius \(C\sqrt L\) by the count definition, where \(b\) is the count exponent.

For each price pair consider the finite list of restrictions to one such ball on each face, dropping empty choices. A global optimizer is a restricted optimizer for some choice. For \(B\) take the union bound over the two lists. For any one term, given the past, the two positions are independent but may have different laws. Partition into cells of diameter \(W_h\). The probability of a near pair is at most a constant times the geometric mean of the sums of squared cell probabilities under the two individual laws, by Cauchy–Schwarz and the bounded number of neighboring cells. Each sum is bounded by the conditional near probability for two independent samples with that same individual law. Cauchy–Schwarz once more in the past gives the asserted reduction to identical restricted pairs.

For \(R\) the corresponding bound follows from positive association in the window. Given the common left exterior and the two independent right exteriors, each full value is the minimum over its restricted list of values, say \(U=\min_i U_i\), \(V=\min_j V_j\). As functions of the array of costs in the window, \(U,V,\sum_i U_i-U,\sum_j V_j-V\) are all increasing. Therefore
\[
                     \operatorname{Cov}(U,V)
                           \le\sum_{i,j}\operatorname{Cov}(U_i,V_j).
\]
Use finite approximation and the individual moments for this conditional statement. Average over the exteriors. Each term becomes the covariance of two ordinary martingale increments between \(t-h\) and \(t+h\), allowing different starting prices, by the observation of §2. By Cauchy–Schwarz it is bounded by the geometric mean of the two variances for the respective individual restricted pairs. This gives exactly the desired reduction for \(R\).

In both reductions the number of terms is bounded in terms of \(M_0,L\). For each individual restricted pair separately translate the two faces to bounded coordinates with the affine kinetic compensation of Centered. This does not alter the collision probability of the two identical experiments under a common shear, or the variance of the prediction increment. Now the aperture and hence the count are bounded in terms of \(L\) alone. Subtract the minimum price on each face and truncate to a fixed high price level. This preserves agreement through any desired fixed score level by taking the cutoff above that level plus the uniform bound on the new kinetic minimum. The sum of the errors is at most \(\eta A/2\) by the seminorm in (9) with this level sufficiently high. These restricted states can be represented by compact offer sets in one bounded box, using the epigraph up to the cutoff. This proves (10).

Finally on this bounded box the family \(F^D_{t,h}(Q,Q)/A\) is equicontinuous in \(Q,t\) for \(|t|\le1/4\) and \(\epsilon\le h\le1/4\), by (3) with \(s=1/2\), (9), and §2. For every fixed \(\zeta>0\) there is an interval about zero of fixed positive length on which each of these functions differs by at most \(\zeta\) from its value at zero. By (5) on that interval
\[
                     F^D_{0,h}(Q,Q)\le C_\zeta+\zeta A .
\]
For \(h\) bounded away from zero use the original bounds. Use (10) with \(\eta\) small in (9), then choose \(\zeta\) small depending on \(C_\eta\). Absorbing the \(A\)-terms gives \(A\le C\) independently of \(\epsilon\). Thus (3)–(4) prove boundedness in both norms on any fixed interior range of \(t\), and the equicontinuity in \(t,P\) there for bounded boxes and all sufficiently small \(h\). This applies also to the paired states with different outgoing prices.

## 5. Lower bounds at prescribed times

We transfer the integrated positive bounds of §3. Use a fixed bounded box of compact offers, with \(t\) in a prescribed compact interior interval. Fix \(\tau>0\) much smaller than the clearance from the two ends. In law \(D_\tau\) at width \(h/\tau\), (5) and its lower counterpart give a \(t_0\in I_0\) with
\[
             F_{t_0,h/\tau}^{D_\tau}(\text{two zero points})\ge c_0
\]
for a fixed \(c_0>0\) independent of the law and small \(h\), for each of the two tests separately. Embed this duration-two experiment into the one of interest by the physical time map \(z\mapsto t+\tau(z-t_0)\). Both remaining exterior pieces have lengths bounded above and bounded away from zero. As in (3), the desired quantity is \(b_\tau^{-1}\) times the expectation of \(F^{D_\tau}_{t_0,h/\tau}\) on the paired state of the three evolved prices at these cuts. We will put this state near the point state at a uniformly positive cost. Both tests are nonnegative on every paired state.

Here is the required forcing statement. Given any \(\delta>0\) and fixed high level \(L\), each of the three evolved prices \(p'\) has, with probability bounded below by a positive constant, the following properties in the new units after subtracting its value at zero:
\[
          p'(x)\ge c_1|x|^2-C_1,\qquad
          p'(x)> L\quad (|x|\ge\delta).                           \tag{11}
\]
The constants \(c_1,C_1\) do not depend on \(\delta,L\). The three events can be required together by independence. For the proof normalize each outer input price to have minimum zero. Its aperture is bounded since \(\tau\) was fixed. On an arbitrarily high probability correction cutoff, the unshifted profile has the first bound of (11) relative to its value at zero by kinetic confinement. Use the discount of Destinations §3, in a short last interval of this evolution, with disk of radius \(\delta/4\) about zero and total saving \(H\) much larger than \(L+C_1\). Choose \(H\) before taking the interval short. The old geodesic to zero receives the whole discount. No price decreases by more than \(H\), so the first bound remains true with the very same constants. An improvement at any endpoint of norm at least \(\delta\) is excluded as follows. Such a path must visit the disk during the short interval and have old excess over its endpoint price at most \(H\). By comparison from the bounded starting aperture, a cut at the visit gives a kinetic lower bound for the final displacement squared divided by twice the short duration. The old endpoint price is bounded above by \(C(1+|x|^2)\), and the other correction terms at these cuts are bounded by a fixed power of \(1+\log(2+|x|)\). The final displacement is at least \(3|x|/4\). This is impossible for a sufficiently short interval. The old geodesic to zero stays in the discount disk during that interval by the same cut estimate. All constants are uniform on the cutoff. The endpoint disk for the change may be any fixed enlargement. Impose also the good-input density event of the transport lemma, losing arbitrarily little probability. Its image domination gives a fixed positive ordinary probability for (11). Use time reversal for outgoing prices.

By the first bound in (11), the count of the resulting paired state is bounded independently of \(\delta,L\), since both unchanged kinetic scores at the origin are zero and the lower bounds are quadratic. The second bound puts every sufficiently low kinetic sublevel in the product of \(\delta\)-balls. First choose a high fixed score level \(J\) to have error less than \(c_0/4\) by the uniform seminorm bound of §4 if we restrict to the projections of this sublevel. Take \(L>J+2C_1+2\), using the union on the common face. The restricted prices have bounded values on those projections, since their partner prices are bounded below. They define compact offers after capping the epigraphs at a fixed level. As \(\delta\downarrow0\) these offer sets are uniformly close to the sets obtained by moving all their positions to zero without changing the prices. The latter are equivalent to point offers up to additive constants. The paired equicontinuity of §4 gives another error at most \(c_0/4\). This gives \(F_{t_0,h/\tau}^{D_\tau}\ge c_0/2\) on a set of fixed positive probability in the exposure. The lower bounds follow. This proof works also if the initial two compact outgoing prices are different.

## 6. The variance density

For a fixed state write \(K(t)\) for its covariance as in §2. For compact offers this is continuous in the law, the offers and \(t\) on interior intervals. Indeed the product moment is computed using a shared field to \(t\) and independent exteriors afterwards. Composition, compact tightness and confinement of the intermediate positions give the claim including varying \(t\). Second moments converge by the higher moment bounds. Now \((K(t+h)-K(t-h))/(2h)\) has bounded, equicontinuous restrictions on compact interior intervals by §4. Every subsequential uniform limit is the distributional derivative of \(K\), by integration against smooth tests. Thus \(K\) has continuous derivative, and these centered difference quotients converge locally uniformly. The same argument for sequences of laws and offers converging to fixed data gives joint continuity of that derivative and uniform convergence over the compact boxes. This proves (1).

In particular, writing \(R^D=\lim_{h\to0}R_{0,h}^D\), the variance density gives a positive solution of the paired rescaling equation
\[
                       T_{s,0}^D R^{D_s}= b_s R^D .              \tag{12}
\]
The same limit exists for admissible states of finite count by truncating to any high sublevel, using (4) and the uniform seminorm bound of §4. The restricted prices are representable by compact offers. Indeed the projections are compact, the prices are lower semicontinuous and bounded below there, and the contributing pairs give an upper price bound on the projections. Equation (12) follows by (3), dominated convergence and the count drift. At exact scaling the multiplier is \(s^{1-2k}\). No uniqueness of a solution or comparison of multipliers between different laws follows from this identity alone.

## 7. Prescribing a square at the meeting

Now take one law \(D\) and use the square \(K\) of One face, with one observed profile \(g\) from a point at duration one and a second independent profile \(f\) from the same law. Put these on opposite sides of zero, using time reversal, with the observed field on the left. By One face §5 the minimizing site \(Y\) is interior almost surely. It suffices to condition on the whole left field since the unrestricted conditional distribution of this square-constrained \(Y\) given that field is \(\pi_g\).

There is a countable localization avoiding any conditional estimate for an intervening hard constraint. Use a fixed closed disk \(U\) from a countable base with \(U\subset\operatorname{int}K\), a dyadic \(\tau\in(0,1/2)\), and a positive integer \(M_*\). Restrict the positions at times \(\pm\tau\) to \(U\), use the actual exterior prices there, and remove the constraint at zero. Call this localization successful when its unrestricted meeting is \(Y\) and both exterior prices on \(U\) are bounded in absolute value by \(M_*\). Almost surely at least one localization succeeds. Indeed choose \(U\) with \(Y\) in its interior. For small enough \(\tau\) both positions of a square-constrained winning trip lie in \(U\), and every geodesic on the central interval between two points of \(U\) stays in \(K\). The latter follows from uniform kinetic confinement about its chord and the positive clearance of the disk, using the ordinary correction bound on the central interval along the dyadic sequence. Thus the optimizer with the two disk restrictions and free center has the same value and must give \(Y\) by uniqueness. The price bounds follow by compactness.

For each fixed localization let \(\pi_g^{\rm loc}\) be the subprobability of \(Y\) with success retained, conditional on the **whole left field**. It may depend on more than \(g\). In the expectation of its two-sample collision, condition first on the exteriors of the central interval, with the left exterior common to both and two independent right exteriors. Use the price bounds, then drop the success indicators and bound by the ordinary collision for the two disk-restricted exterior price pairs with a free center. In \(\tau\) units the offers belong to one bounded box and the left price is common. Thus by §4
\[
  \mathbb E\int \pi_g^{\rm loc}(\overline B(x,W_h))
                   \,\pi_g^{\rm loc}(dx)
          \le C_{U,\tau,M_*} b_{h/\tau}^{D_\tau}
          \le C'_{U,\tau,M_*} b_h .
\]
For \(W_h=2^{-j}\) the ratio \(\log b_h/\log W_h\) has lower limit at least (2), by the definition of \(k^*\). Markov's inequality at any strictly smaller exponent and summation over \(j\) give the lower local dimension bound for almost every sample of this subprobability, conditionally almost surely. By differentiation of measures with respect to the total conditional law, each subprobability has positive finite limiting mass ratio to \(\pi_g\) at almost every one of its own points. The bound therefore transfers to \(\pi_g\) there. The countable union of successful localizations covers almost every sample, proving (2). The reversed assertion follows by symmetry.

The sharp mean collision exponent on the plane depends on the unknown fluctuation index. Proving that this exponent agrees between the two extremal laws, even for this single point experiment at \(t=0\), would prove existence. The conclusion so far is for each law separately.
