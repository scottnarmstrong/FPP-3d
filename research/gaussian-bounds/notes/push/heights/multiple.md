# Arbitrary incoming and outgoing prices in the collision formula

Use [Fixed prediction](fixedprediction.md), [Paired](paired.md), [Brackets](brackets.md) and their inputs. Use additionally the common-point proposition of *Rays*, Section 3 (headed “An interval common to a cone of destinations”), for the same family. The cone argument below even removes the need to use variation continuity for a single price evolution in the comparison step of Paired. The uniform bounds in Fixed prediction still use it for the diagonal case.

## 1. Statement

Let \(P=(P_1,P_2)\) with \(P_i=(p_i,g_i)\) arbitrary compact priced offers, in one law \(D\) on \([-1,1]\). The incoming prices may be **different**. No outside alternative. Let \(X^i,Z_i\) be the optimizing path and value, and let
\[
 \pi^i_t=\mathcal L(X^i_t\mid\mathcal F_t),\quad
 M^i_t=\mathbb E[Z_i\mid\mathcal F_t],\quad
 K_P(t)=\operatorname{Cov}(M^1_t,M^2_t)
\]
in a common field, with \(\mathcal F_t\) the past through \(t\). Recall the standard deviation \(q_h\), the spatial unit \(W_h=\sqrt{h q_h}\), \(b_h=h/q_h^2\), and \(D_h\) the law in \(h\) units.

**Theorem.** On bounded boxes of compact offers and compact interior time intervals,
\[
 \begin{split}
 &K_P\in C^1,\qquad 0<c\le K'_P\le C,\\
 &\frac{1}{\beta(D_h)b_h}\,
        \mathbb E\iint \mathbf1_{\{|x-y|\le W_h\}}\,
                         \pi_t^1(dx)\pi_t^2(dy)
                         =K'_P(t)+o(1).                            \tag{1}
 \end{split}
\]
The estimates are uniform including the laws, \(K'_P(t)\) is jointly continuous in \(D,P,t\) there, and \(\beta\) is the very same continuous positive function of Paired. In particular with any finite collection of arbitrary prices, the entire matrix \(K'(t)\) is positive semidefinite and all its entries are strictly positive. Also
\[
  \int_a^t \frac{\iint\mathbf1_{\{|x-y|\le W_h\}}\,
                      \pi_u^1(dx)\pi_u^2(dy)}
                    {\beta(D_h)b_h}\,du
       \longrightarrow [M^1,M^2]_t-[M^1,M^2]_a                     \tag{2}
\]
uniformly on \([a,b]\subset(-1,1)\) in every finite moment norm, with the interval bounds of Brackets. A version for smooth functions of several values follows in §5.

The only place to compare prices under shared evolution will be when all offers in **both** experiments are concentrated in a common small spatial disk. We give the comparison by exact coalescence. This avoids any assertion of joint total variation continuity for several evolved profiles.

## 2. Two nonnegative families

Use the paired state of Fixed prediction, now with separate prices on each of the four faces. The exterior field on the left remains common, the two on the right are independent. Use its notation \(T_{s,t}\) for the exterior evolution, \(S_s=T_{s,0}/b_s\), and set
\[
 B_{t,h}=\mathbb E\iint\mathbf1_{\{|x-y|\le W_h\}}
                       \pi_t^1(dx)\pi_t^2(dy)/b_h,\qquad
 R_{t,h}=(K_P(t+h)-K_P(t-h))/(2h).
\]
Write \(B_h,R_h\) for the centered versions. The recursion (3) of Fixed prediction holds unchanged for both families. Both are nonnegative by that argument, using association for \(R\).

We record why the requisite bounds extend. Write \(M\) for the combined count as in Fixed prediction. For \(B\) use the conditional grid and Cauchy–Schwarz argument given there for (10). For \(R\) take the unconditional covariance of the two martingale increments and apply Cauchy–Schwarz. These give
\[
                B_{t,h}+R_{t,h}\le C M^{p_0}                     \tag{3}
\]
directly from the bounds for two identical experiments, for compact interior \(t\) and permissible \(h\). This estimate applies also to noncompact prices with the kinetic sublevel and count conditions of Fixed prediction. The agreement seminorm bound extends as well. Namely, when both corresponding normalized kinetic scores agree through \(L\) in the same coordinates, the change in either function is at most \(C\max(M,\widetilde M)^{p_0+1}L^{-r}\). To see this use (4) there, by coupling each of the three exterior layers identically in the states being compared. Whether the two incoming prices within a state are equal is immaterial. The supremum over widths \(\epsilon\le h\le1\) in the agreement seminorm at \(t=0\) is finite by the full-trip estimate there. On a sufficiently small fixed step \(s\), use \(C q_s^r/b_s<1/2\) in that estimate and (3), absorbing the agreement term. Widths \(h\ge s\) are covered by the full-trip estimate. Let \(\epsilon\downarrow0\) and expose once more at a fixed width for the other interior centers.

Use \(N,A,D_*,\mathcal G(K),V_0,V_1\) of Paired §2. For the centered step \(\delta\) there,
\[
       B_h+R_h\le C V_0,\qquad
       S_\delta V_1\le\lambda V_1+C\mathbf1_{\mathcal G(K_0)},
             \qquad 0<\lambda<1.                                 \tag{4}
\]
Indeed the drift proof of (2) there uses only the individual level controls and distance comparison, with the same three exterior fields. The initial bound for \(R_1\) is the common-gap covariance between two experiments and never requires a shared initial price. The induction giving the first inequality from those estimates and the good-set count bound (3) is identical. In particular \(V_1/V_0=N^2 A D_*\) dominates a constant times \(N+A+D_*\).

## 3. Price changes near a point

Let \(P_\circ\) denote two experiments with all offers prescribing zero. Write \(P(a)\) for any pair of price experiments with all four supports in the radius \(a\) disk about zero. Subtract the minimum price on each face. We show, uniformly over these prices and laws, that
\[
      \sup_{0<h\le1/2}
      \big(|B_h(P(a))-B_h(P_\circ)|+|R_h(P(a))-R_h(P_\circ)|\big)
                          \longrightarrow0 \qquad(a\downarrow0).  \tag{5}
\]
No upper bound on the prices is needed.

Expose to the fixed inner half-width \(1/2\) using the same exteriors for the two states. On each exterior interval and each fixed disk \(B(0,L)\), with failure probability \(O_L(a^c)\), all geodesics from **any** \(x\) of norm at most \(a\) to **any** \(y\) of norm at most \(L\) have a common point. For the right piece use time reversal. In fact apply the cone proposition of Rays in \(a\) units with \(R=a^{-1/2}\). The starting radius \(a/W_a\) is at most one for small \(a\). The duration \(T=1/(2a)\) exceeds \(8R\), and the ratio of terminal distance to duration is at most \(2La/W_a\), while the permitted bound is \(c_0\,(W_{\sqrt a}/\sqrt a)/(W_a/a)\). This suffices at fixed \(L\) by the powers. Thus on each disk the price evolved from any of the chosen inputs equals the price evolved from the point zero up to an additive constant, by cancellation after the common point.

In child units, on a cutoff of arbitrarily high probability all the evolved prices after subtracting their values at zero satisfy \(p'(x)\ge c|x|^2-C\), uniformly for the supports under consideration with \(a\le1\). This follows by the correction bound and comparison at an original price minimizer. Hence both counts are bounded there, and each kinetic score sublevel through a prescribed \(J\) lies on a fixed disk. Choose the cutoff first, then \(J\) large, then \(L\) for the preceding cone events. Both normalized scores agree through \(J\) on success. Use (3) and the uniform count moments for exceptional contributions, and the agreement bound on success. This proves (5) by the one-step recursion. The same proof, taking \(L=a^{-\gamma}\), \(J=a^{-\gamma}\) with a sufficiently small \(\gamma>0\), gives a power rate. For this, take the simultaneous correction cutoff \(a^{-\gamma/4}\). It has superpolynomially small failure, the kinetic sublevels fit in the stated disk and one uses the count moments in expectation for the agreement error. The cone bound still applies for \(\gamma<(1-\rho)/4\).

Consequently for every \(K<\infty\) and every \(\epsilon>0\), starting from \(\mathcal G(K)\), on a uniformly positive probability part of the one-step exterior evolution to \(\delta\) the new state \(P'\) satisfies
\[
      |B_h(P')-B_h(P_\circ)|+|R_h(P')-R_h(P_\circ)|<\epsilon
                                \quad(0<h\le1/2).                 \tag{6}
\]
As usual the comparisons are in the new law. Use the same three discounts as Paired §3. Both pairs have bounded-score trials through the origin after a common translation by the good-set bounds, and the one left discount is earned in full in both left trials. On that event the count is bounded and the sublevels through \(J\) lie in disks of radius \(a\), with \(J\) first fixed large and \(a\) then fixed small. Restrict each price to the projection of its own sublevel, use agreement to absorb the error, and apply (5). The construction gives a single measurable event independent of the widths in (6). From the lower bound for \(R_h(P_\circ)\) in Fixed prediction, and the recursion, we get
\[
       R_h(P)\ge c_K \quad(P\in\mathcal G(K),\ 0<h\le h_*),        \tag{7}
\]
where \(h_*>0\) can be taken independent of \(K\). Indeed choose \(\epsilon\) fixed smaller than half the point lower bound and require \(h/\delta\) below its threshold and \(1/2\).

## 4. A finite chain comparison

A comparison at finite widths avoids assuming existence of the variance density for different incoming prices. In the first comparison use \(F=R_h,\ G=R_{h'}\), and in the second use \(F=B_h,\ G=\beta(D_h)R_h\). In each case set
\[
             L=F+G,\qquad v=(F-G)/L,\qquad U=V_1/L
\]
on \(L>0\). Under \(S_\delta\) all the widths in these definitions are divided by \(\delta\) and the law is changed to \(D_\delta\). The coefficient \(\beta(D_h)\) does not change, since the microscopic law stays fixed. All estimates below are used on any finite horizon up to which all the widths are sufficiently small. The starting widths can be taken arbitrarily small for each prescribed horizon.

Run the paired exterior evolution with the step density
\[
                         \frac{L(P')}{b_\delta L(P)}.
\]
It is a probability by recursion. It charges only states with \(L>0\), and \(v\) along the chain is a martingale bounded by one in absolute value. By (4), (7) and the positive lower bound on \(\beta\),
\[
                 \mathbb E'[U(P')\mid P]\le\lambda U(P)+C,
                 \qquad U\ge c(N+A+D_*).                        \tag{8}
\]
If a zero denominator occurs on ordinary transitions omit those terms, which can only decrease the left side in the drift estimate. On every starting set \(\mathcal G(K)\), \(U\) is uniformly bounded initially by (7), so throughout the chain its expectation at deterministic times is bounded by \(C_K\).

Given a tolerance \(\epsilon>0\), \(|v(P_\circ)|<\epsilon/2\) for all sufficiently small widths, uniformly over the laws. In the first comparison use the convergence to the continuous density in Fixed prediction, in the second the point case of Paired. Hence by (6) from any state in \(\mathcal G(M)\), at the next step there is probability at least \(p_{M,\epsilon}>0\) of \(|v(P')|<\epsilon\) under the changed transition. Indeed the denominator at the next state is bounded below on the forcing event by the point comparison, and the denominator at the current state is bounded above on \(\mathcal G(M)\). Take all widths small enough over the prescribed horizon.

The probability of avoiding \(\{|v|\le\epsilon\}\) over the first \(j\) steps is at most \((1-p_{M,\epsilon})^j+C_K/M\). To see this, the current probability of avoidance is multiplied by at most \(1-p_{M,\epsilon}\) at the next step, with an additive correction \(p_{M,\epsilon}\,\mathbb P'(P_j\notin \mathcal G(M))\), bounded by (8). Stop the bounded martingale at the first success or the end of the horizon. First choose \(M\) large, then the horizon large, then all starting widths sufficiently small. This proves \(v\to0\) uniformly on \(\mathcal G(K)\) in both comparisons. Since \(L\) there is uniformly bounded, \(R_h\) has a uniform limit and \(B_h-\beta(D_h)R_h\to0\) on each such set, including all bounded boxes of compact offers.

For other centers expose once at a fixed positive width smaller than the clearance. The child weights \(V_1\) have uniformly bounded expectation on the bounded input boxes by the ordinary count and velocity moments as in Paired §5. Outside \(\mathcal G(M)\) use (4) and \(V_0\le C V_1/M\), and on \(\mathcal G(M)\) use the centered limits. This proves both convergence assertions there too. Positivity on the input boxes follows from (7) on a large good child set. Indeed on a high probability correction cutoff the child counts and velocities are bounded, and both trials through the two child origins have bounded score. At fixed \(h>0\) the covariance differences are jointly continuous in \(D,P,t\) in the interior, by independent layers, confinement and the uniform moments as in Fixed prediction §6. The uniform limits therefore give a continuous derivative of \(K_P\) by integration against smooth tests. This proves (1).

The proof for (2) is now exactly Brackets §§2–3. Conditioning at a preceding cut gives possibly different incoming prices, covered by the extension above. The restriction to projections of large sublevels in the two pairs is made separately using (3) and its agreement bound. The ordinary count moment estimates there use each marginal only. Positive semidefiniteness follows from the covariance matrices of the prediction increments, and (2) also gives the almost sure monotonicity of each cross bracket.

## 5. Smooth functions of several values

Take \(m\) arbitrary compact price experiments on the same interval, write \(Z=(Z_i)_{i=1}^m\) for their values, and take real functions \(\Phi,\Psi\) on \(\mathbb R^m\) with bounded first and second derivatives. Define
\[
   M^\Phi_t=\mathbb E[\Phi(Z)\mid\mathcal F_t],\qquad
   \nu^\Phi_t=\mathbb E\left[\left.
               \sum_i\partial_i\Phi(Z)\delta_{X^i_t}\ \right|\mathcal F_t\right]
\]
and similarly for \(\Psi\). These are signed measures in general. In the statements of (1)–(2) use \(K(t)=\operatorname{Cov}(M^\Phi_t,M^\Psi_t)\) and replace the two \(\pi\)'s by the corresponding \(\nu\)'s. Then (1)–(2) still hold **except** for strict positivity, with \(|K'(t)|\le C\). Uniform estimates use fixed bounds on the number of prices and the derivatives. In particular the bracket formula here does not require the terminal functions to be monotone.

Here is a multiscale proof of the derivative assertion. For \(H=B,R\) use the notation \(H^{\Phi,\Psi}_{t,h}\) for the corresponding normalized collision and symmetric difference of the covariance in this extension, without any \(\beta\) factor in \(B\). For any pair of indices \(i,j\) define the ordinary exterior at width \(w\) about \(t\) by exposing a common left piece and two independent right pieces. Use this same triple of pieces for **all** the indices, carrying all \(m\) experiments on either side of the pairing. Let \(P_{ij}(w)\) be the child state for experiment \(i\) in the first copy and \(j\) in the second, in units of \(w\), and put \(V_k(w)=V_k(P_{ij}(w))\) for \(k=0,1\) when the indices are understood. For \(0<w\le w_0\) smaller than the fixed clearance,
\[
       \mathbb E V_1(w)\le C b_w,\qquad
       \sup_{0<w\le w_0}\mathbb E V_1(w)^2<\infty. \tag{9}
\]
For the first bound observe by (3), (7) and recursion that
\(\mathbb P(P_{ij}(w)\in\mathcal G(K_0))\le C b_w\), by testing \(R_{t,cw}\) for a fixed sufficiently small \(c\). Apply (4) from \(w\) to \(\delta w\). Thus \(\mathbb E V_1(\delta w)/b_{\delta w}\le\lambda\mathbb E V_1(w)/b_w+C\). Start at widths in \([\delta w_0,w_0]\) with bounded moments. For the second bound use the individual count moments through order 16 and velocity moments of all fixed orders of Predicted §3. The velocity bound does not require the original chord to be fixed in this application. Start at \(w\) in the indicated fixed range, with all original velocities bounded, producing bounded moments of each new \(A\) and logarithmic count there. Apply the estimate (velocityback) there **directly** from this first gap to the desired gap. The right side in parent units is bounded by \(C Y (1+L_{\rm parent})^{1/2}(1+A_{\rm parent})\), since the new logarithmic level is at least one, and \(Y\) has all bounded conditional moments uniformly in the step size. This gives the asserted all-order velocity bound, and then the second moment in (9) by Cauchy–Schwarz.

Let \(z^1(w),z^2(w)\) be the vectors of ordinary kinetic minima on this exterior, in physical cost units. Replace the missing interval by its kinetic cost. If the two arms are independently completed within the gap in the prescription for \(B\), or completed by a common filling in the prescription for \(R\), then
\[
             \|Z^l-z^l(w)\|_p\le C_p q_w,\qquad l=1,2.              \tag{10}
\]
This follows from the full-window level bound in Fixed prediction, with moments of the child counts bounded uniformly. Also if \(w/2\le w'\le w\), couple the exteriors by using successive ordinary exposures. Then \(\|z^l(w)-z^l(w')\|_p\le C_p q_w\) by completing each marginal and comparing to its same full value. These assertions are about the ordinary field with no change of probability.

For \(h\le w\le w_0\) put
\[
  H_{h,w}=\frac1{b_w}\mathbb E\sum_{i,j}
       \partial_i\Phi(z^1(w))\partial_j\Psi(z^2(w))\,
                 H^{D_w}_{0,h/w}(P_{ij}(w)).                     \tag{11}
\]
The rightmost tests are just the scalar pairs discussed in §§1–4. We first compare the smooth quantity to this linearized expression at \(w=h\):
\[
                  H^{\Phi,\Psi}_{t,h}-H_{h,h}=o(1).              \tag{12}
\]
For \(B\), except on a set of probability \(O_L(q_h^L)\) for every \(L\), the gradients differ from the frozen ones by at most \(C\sqrt{q_h}\), by (10). On success the error is bounded by that factor times the sum of the ordinary normalized collisions, which have uniformly bounded expectations. On failure use \(1/b_h\) times the derivative bound and the stated tail.

For \(R\) condition on the exterior at width \(h\) and take the covariance in the common gap as in Fixed prediction. The full vector in each marginal is increasing in the costs there. We use
\[
 |\operatorname{Cov}(U(A),V(B))|
 \le \sum_{i,j} L_i(U)L_j(V)\operatorname{Cov}(A_i,B_j)
\]
for a jointly associated pair of vectors \(A,B\), where \(L_i\) are the coordinate Lipschitz bounds. Indeed each of \(\sum L_i(U)A_i\pm U(A)\) and \(\sum L_j(V)B_j\pm V(B)\) is increasing. Add the association inequalities with both simultaneous choices of sign and then with opposite choices. This applies conditionally to the two vectors here, by the same association as before. In each vector expand at \(z^l(h)\) to first order. Replace the remainder by its value after clipping each argument to the interval of radius \(\sqrt{q_h}\) around that coordinate of \(z^l(h)\). This clipped remainder has coordinate Lipschitz bounds \(C\sqrt{q_h}\), and differs from the original one with \(L^2\) error \(O_L(q_h^L)\) for every \(L\) by (10), also after integrating the exteriors. Constants and linear terms can be centered at \(z^l(h)\) before taking covariances. Thus all terms involving one clipped remainder are bounded after averaging and division by \(2h\) by \(C\sqrt{q_h}\) times the sum of the ordinary \(R_{t,h}\)'s, and the discarded tail costs \(O_L(q_h^L/h)\). This proves (12).

For \(h\le w'\le w\le w_0,\ w'\ge w/2\), compare (11) at \(w,w'\). Expose from \(w\) down to \(w'\) with the old gradients kept fixed. This is exact by the scalar recursion. Change the gradients to those at \(w'\) and use (4). The error is at most
\[
 \frac{C}{b_{w'}}\sum_{i,j}
        \mathbb E[(|z^1(w)-z^1(w')|+|z^2(w)-z^2(w')|)
                           V_0(P_{ij}(w'))]
                    \le C_\eta q_w b_w^{-\eta},                 \tag{13}
\]
for every fixed \(0<\eta<1\). Indeed interpolate the two bounds (9) to bound the norm of \(V_1\) of order \(1/(1-\eta/2)\) by \(C b_{w'}^{1-\eta}\), then use Hölder and (10). Choose \(\eta<\sigma\). The right side in (13) is summable along dyadic scales since \(q_w\le Cw^\sigma\) and \(b_w\ge c w\). Thus at any fixed exterior width \(w\) the error of (11) compared to the full smooth quantity is at most \(Cw^{\sigma-\eta}+o_h(1)\), by successive halvings and the final comparable step to \(h\).

At a fixed \(w\), use §§1–4 in (11). The \(R\) expression has a uniform limit and the difference between the \(B\) expression divided by \(\beta(D_h)\) and that \(R\) expression tends uniformly to zero. This uses (9) to suppress the complement of \(\mathcal G(K)\) as \(K\to\infty\), just as for (1). Send \(w\downarrow0\) to prove both assertions for the full quantities. Joint continuity of the covariance derivative for fixed \(\Phi,\Psi\) follows as before from the symmetric differences. This proves the smooth extension of (1). In particular there is the formula
\[
 K'(t)=\lim_{w\downarrow0}\frac1{b_w}\mathbb E\sum_{i,j}
       \partial_i\Phi(z^1(w))\partial_j\Psi(z^2(w))
                 R^{D_w}(P_{ij}(w)),
\]
where \(R(P)\) denotes the ordinary centered covariance derivative for the pair \(P\).

Finally the argument in Brackets gives (2) for the smooth functions. To spell out the changes, the absolute value of the signed integrand is bounded by a fixed multiple of the sum of the ordinary nonnegative collision integrands. This gives both the moment estimates and the partition sum estimate (4) there with absolute integrands. At an earlier cut the remaining incoming prices have quadratic lower bounds and finite moments as in that proof. With those prices fixed their kinetic counts and \(A\)'s are finite. The smooth version of (1) holds for each such fixed collection. Indeed in (9)–(13) start the count and velocity estimates with these finite values, instead of a bounded input box. Constants now depend on the fixed data, and the proof is unchanged. For continuity of the covariance at fixed widths one can restrict each old pair to large kinetic sublevels by ordinary confinement and moment bounds. A change of time units replaces the functions by \(\Phi(q_s\,\cdot)/q_s,\Psi(q_s\,\cdot)/q_s\) with any known cost offsets included inside the arguments. These functions have the required derivatives, and their gradients give exactly the old weights. Thus conditional convergence at each earlier cut follows by the same integral domination as in Brackets. Conditional centering on finite partitions gives the convergence at each terminal time. For uniformity in time the absolute integral on any short interval has \(m\)-norm bounded by \(C_m q_{|J|}^2\). Choose \(2m\sigma>1\), use a uniform fine partition and sum the \(m\)-th powers over its cells. This gives tight moduli as the mesh tends to zero, with the continuous bracket on the other side. Uniform integrability in every finite order follows from the same bounds.

These formulas use only one directed law at a time. They identify a common normalization for a much larger class of tests but do not yet compare that normalization across the different scaling orbits.
