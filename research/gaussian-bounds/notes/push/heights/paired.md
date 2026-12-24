# Asymptotic proportionality for prediction and near collisions

Use [Fixed prediction](fixedprediction.md) with its assumptions and notation. The two positive quantities estimated there turn out to be proportional to first order, with a coefficient depending just on the rescaled law at the **observation** scale. The proof uses the count and distance estimate of [Predicted](../upper/predicted.tex) in the evolution of a pair of experiments sharing the same past.

## 1. Statement

There is a positive continuous function \(\beta(D)\), bounded above and bounded away from zero on the compact family, such that
\[
  \frac{\mathbb P(|X^1_t-X^2_t|\le W_h)}{h/q_h^2}
                   =\beta(D_h) K'(t)+o(1) \qquad(h\downarrow0).
                                                                    \tag{1}
\]
As in Fixed prediction, the two trips use an identical initial price and the same field up to time \(t\), and independent fields after \(t\), with possibly different terminal prices. Here \(K(t)\) is the covariance of their two predicted values given the field through \(t\). The error is uniform over the laws, bounded boxes of compact prices and compact interior intervals. We also obtain a uniqueness statement for the variance density in §6.

For instance if the law scales exactly with exponent \(k\), for the probability of distance \(\le r\) the equivalent is
\[
                    \beta(D)K'(t) r^{2(1-2k)/(1+k)} .
\]
This is an annealed statement. Exponents of dimensions for typical samples need not be equal to this exponent. In general (1) compares the probabilities for two different priced experiments in the very same law, uniformly as \(h\) varies, without assuming power scaling.

## 2. Two bounds for the paired evolution

Write \(P=(p,g_1,g_2)\). Use \(F_h=B_{0,h}\), \(R(P)=K'(0)\), and let
\[
           S_s^D=b_s^{-1}T^D_{s,0},\qquad 0<s\le1 .
\]
Then \(F_h^D=S_s^D F_{h/s}^{D_s}\) for \(h\le s\), and \(R^D=S_s^D R^{D_s}\) for all \(s\). Both are positive on compact offers. The count norm and the agreement seminorm of Fixed prediction are uniformly bounded, and both families are equicontinuous in the paired prices on any bounded box of compact offers, the latter assertion about \(F_h\) for all sufficiently small \(h\). Both functions are invariant under a common spatial translation of the states and additive constants in the three prices.

In gap units \([-1,1]\), let \(N\) be one plus the combined weighted count of the two states as in Predicted §3. Choose its power large as in that proof and Fixed prediction. Put \(L=(1+\log N)^{c_1}\) as there, and let \(j_i\) be the two normalized kinetic scores. Use
\[
 \begin{split}
 A&=1+\sup_{i,x,y}\frac{|y-x|/2}{\sqrt{L+j_i(x,y)}},\\
 H&=1+\inf\left\{j_1(x_1,y_1)+j_2(x_2,y_2)+|m_1-m_2|^2\right\},
                   \qquad m_i=(x_i+y_i)/2,\\
 D_*&=1+H/L,\qquad
 V_0=N^2 A^p D_*^{-n},\qquad V_1=N^4 A^{p+1} D_*^{1-n}.
 \end{split}
\]
Use states of finite count and \(A<\infty\). Choose \(n,p\) in the order of Predicted §3 with \(n-1>2b+10+10/\sigma\) where \(b\) is the count power, and \(p>2n+10/(1-\rho)\). Write \(\mathcal G(K)=\{N+A+D_*\le K\}\).

For some fixed sufficiently small \(\delta>0\), \(K_0\) large and \(0<\lambda<1\),
\[
 \begin{split}
     S_\delta V_i&\le \lambda V_i+C\mathbf1_{\mathcal G(K_0)}
                                                     \quad(i=0,1),  \tag{2}\\
     S_s V_i&\le C V_i\qquad(\delta\le s\le1).
 \end{split}
\]
This is the weighted drift of Predicted §3 divided by \(b_\delta\), with zero nominal velocities. Its coefficients \(\delta^3/b_\delta\) tend to zero. To include \(V_1\) use the ratio proof there with \(x=N'/N\) as in that note, bounding \(x^4\) times the fixed powers of \(1+|\log x|\) by \(C(x^2+x^6)\). Cauchy–Schwarz uses count drift at orders four and twelve, available by the stated choices. The gain for large \(N\) is at least as strong. The large-velocity and large-distance gains hold by the two exponent choices. For \(s\) bounded below the same proof of boundedness of the expected ratio uses the count and velocity bounds at comparable steps, with no small gain needed. We use this ratio argument only for centered exposure. For exposure at other centers on bounded input boxes it suffices to use the ordinary count and velocity moments, without dividing by the original weight.

For both \(F_h\) and \(R\) we claim
\[
             F_h+R\le C V_0,\qquad
                \inf_{P\in\mathcal G(K),\,D}R^D(P)>0
                     \quad\text{for each fixed }K .               \tag{3}
\]
For \(F_h\) when \(\delta\le h\le1\), apply the single-trip level and chord deviation estimates of Predicted §4 at the full duration, with threshold \(W_h\) bounded. The near event requires \(D_*\le Y\) with all moments of \(Y\) bounded. Thus \(F_h\le C V_0\). On \(\mathcal G(K_0)\), for every \(h\), use the uniform count bound on \(F_h\) from Fixed prediction and the fact \(V_0\) is bounded away from zero there. Outside this set use (2) inductively with the recursion, proving the upper bound for \(F_h\).

For \(R\) first use the whole-gap covariance \(R_{0,1}\) in the notation of Fixed prediction, which satisfies \(R_{0,1}\le C V_0\) by the conditional covariance bound in Predicted §4. In detail the ordinary filling is common on the whole gap and the two tube families are disjoint if \(D_*\) dominates the cutoff times \(A^2\), giving the bound \(C L^2(A^2/D_*)^n\). Now \(R_{0,h}=S_h R_{0,1}^{D_h}\), so for \(h\in[\delta,1]\) use the second bound of (2). The same induction as for \(F_h\) applies at smaller \(h\), using the count bound on the good set. Send \(h\to0\) to prove the upper bound on \(R\). In particular all these comparisons have constants independent of the locations of sublevel components.

## 3. Forcing a state close to two point experiments

Let \(P_\circ\) be the paired state with all offers prescribing position zero. Fix \(K<\infty\). We show that for every \(\epsilon>0\), on a uniformly positive probability part of the one-step ordinary exterior evolution at \(\delta\) from any \(P\in\mathcal G(K)\), the new state \(P'\) satisfies
\[
 |R^{D_\delta}(P')-R^{D_\delta}(P_\circ)|+
   \sup_{0<h\le h_*}
       |F_h^{D_\delta}(P')-F_h^{D_\delta}(P_\circ)|<\epsilon       \tag{4}
\]
for a sufficiently small fixed \(h_*>0\). One may instead use any deterministic sufficiently small width in the event, with the same probability bound. This avoids any measurability issue with a supremum. The upper bound on the width may depend on \(K,\epsilon\). Since \(R(P_\circ)\) is uniformly positive by Fixed prediction, (4) and \(R=S_\delta R^{D_\delta}\) prove the remaining part of (3). Every finite state under consideration is in some \(\mathcal G(K)\), so in particular \(R>0\) there.

Here is the proof. Translate by a common vector to make one nearly minimizing midpoint for \(H\) the origin. The other midpoint is bounded. The two corresponding chords have bounded scores and velocities by the hypotheses. Expose the three ordinary pieces in the evolution to \(\delta\). With arbitrarily high probability the following estimates hold in parent units, with constants depending on \(K,\delta\) and this probability.

1. The new count is bounded and the new kinetic pair at \((0,0)\) has bounded score for each of the two experiments. For the latter compare at the chosen parent endpoints and connect to zero at both new faces by ordinary paths. The old kinetic gaps and positions on these trials are bounded, and the change in each kinetic minimum has a bounded tail by Centered §3.
2. For every fixed \(M\), any trial within \(M\) of the new kinetic minimum using the two exterior arms and a straight kinetic chord across the gap has bounded total old score and deviation from its parent chord. Here the actual arms need not minimize. This is the deterministic kinetic argument in Centered §3. Given the parent scores, restrict them to a first dyadic level with the corresponding covers, use the correction bounds in the associated affine frames, and absorb the logarithmic aperture against the squared deviation. For an arbitrary path the action dominates the cost with the additional cut at its point of maximum deviation. The correction cutoff controlling this argument can be fixed before \(M\) is chosen, with the resulting bounds depending also on \(M\).
3. In particular for such a trial visiting a unit disk about zero the entire path has bounded position. Indeed the parent velocity is bounded by the score bound and \(A\le K\). On each exterior arm the trial then has a square root modulus with a fixed constant by cutting twice more in the kinetic estimate. The same holds for any fixed enlargement of the disk. Use also the ordinary correction bound in this fixed frame. This consequence controls the spatial behavior of relevant trials even if other low sublevels are arbitrarily far away.

Choose a large score level \(J\) in the child units and a small radius \(a\in(0,1)\) in those units. These choices will be specified below. In each of the three exterior layers use the discount of Destinations §3 in a sufficiently short interval next to its new face, with reward \(B\) in parent units in the disk of radius \(a W_\delta/4\) about zero. Choose \(B\) after \(J\), much larger than the score bound at \((0,0)\) plus \(q_\delta J\). All statements are about the ordinary field before this change. The two arm optimizers to zero in either experiment receive their entire rewards by the modulus in item 3, since they form a bounded-score trial for that fixed pair. Thus both child kinetic scores after renormalization are bounded below by the original child scores less a fixed constant independent of \(J,a,B\). Indeed no trial earns more than \(2B\), and the trial at \((0,0)\) earns \(2B\) and was within a fixed constant of the minimum. The new count is bounded independently of these choices by this comparison, dyadic level rounding and subdivision. The score of \((0,0)\) remains bounded as well.

Any child pair of changed normalized score at most \(J\) must earn positive rewards on **both** arms, by that trial at zero and the choice of \(B\). The unchanged cost of its optimizing trial is at most the ordinary kinetic minimum plus the fixed comparison constant and \(q_\delta J\), again by comparing to the same trial at zero. Thus both child positions have norm less than \(a W_\delta\) in the parent coordinates by the visit and modulus in item 3, taking the discount intervals sufficiently short. This uses the preservation of all finite-action paths in Destinations §3. Install also the bounded image density tests of that section on the three layers, taking arbitrarily small fixed failure probabilities. On returning to the ordinary distribution of the evolved prices these properties have uniformly positive probability. The constants for this probability can depend on all the choices, now fixed.

Restrict to the projections through \(J\) on both child pairs, taking the union on the common face. All retained prices are bounded in terms of \(J,K,\delta\) after subtracting their values at zero. Indeed compare each retained position against zero at the other end to bound its price from below, using the bounded normalized score of \((0,0)\). Use its own witnessing pair to get an upper bound. The count was bounded independently of \(J\), and restriction needs no increase. Thus the agreement seminorm bound of Fixed prediction gives arbitrarily small error in the two functions by taking \(J\) sufficiently large first. On the resulting bounded box of compact offers the restricted states are within \(a\) in Hausdorff distance of the states with the same prices all moved to the origin. Use the paired equicontinuity there with \(a\) sufficiently small and \(h_*\) sufficiently small for that box. This proves (4).

## 4. Forgetting the original pair of price experiments

For the ordinary paired exposure to width \(s\) in parent units define the new transition on states by the density
\[
                      \frac{R^{D_s}(P')}{b_s R^D(P)}.              \tag{5}
\]
This is a probability kernel by (12) in Fixed prediction. The successive ordinary evolutions compose and the changes of density telescope, so (5) composes as well. Denote the resulting evolution at step \(\delta\) by \(\mathbb P^\sharp\), updating the law by \(D\mapsto D_\delta\) each time. Write
\[
                  U=V_1/R,\qquad v_h=F_h/R .
\]
Then for constants independent of the laws and states
\[
 \mathbb E^\sharp[U(P')\mid P]\le\lambda U(P)+C,\quad
          U\ge c N^2 A D_*,\quad
          0\le v_h\le C\,U/(N^2 A D_*).                           \tag{6}
\]
These follow from (2)–(3). On \(\mathcal G(K)\), \(U\) is bounded by a constant depending on \(K\). For arbitrarily large \(M\), on the complement of \(\mathcal G(M)\) the last bound gives \(v_h\le C U/M\), while on \(\mathcal G(M)\) we have \(v_h\le C_M\). In particular \(\mathbb E^\sharp v_h\) restricted to an event of small probability is small uniformly whenever \(\mathbb E^\sharp U\) stays bounded. By (3) and (4), for starting states in \(\mathcal G(K)\) the new transition also has uniformly positive probability of entering the states in (4). On those states \(v_h\) is uniformly close to \(v_h(P_\circ)\) for all sufficiently small \(h\).

We claim
\[
       \sup_{D,\ P,Q\in\mathcal G(K)}
                      |v_h^D(P)-v_h^D(Q)|\to0\qquad(h\downarrow0)
                                                                    \tag{7}
\]
for each fixed \(K\). Run two independent chains with transition (5), starting from \(P,Q\), with the same law at each step. The sum of their \(U\)'s has bounded expectation at all times by (6). From outside a fixed large bounded sublevel of that sum, its conditional expectation contracts by a factor \(\lambda'<1\) at each step until return. Thus the first visit to this sublevel has an exponential tail uniformly over the starting set. For instance count only paths avoiding the sublevel up to step \(j\), bound the expectation of the sum there by \((\lambda')^j\) times its initial value, and use its positive lower bound. After each visit the expected sum one step later is bounded, so the same tail bound applies to each successive waiting time, conditionally on the state at the visit.

At a visit both states belong to a common \(\mathcal G(K')\) by (6). For a prescribed error, at the next step there is a uniform positive probability that both chains satisfy (4) with \(\epsilon\) small enough to give that error for the difference of the two ratios at the remaining width. We can make the probability of no such success in the first \(m\) steps arbitrarily small, uniformly for large \(m\), provided \(h\delta^{-m}\le h_*\). Indeed first take enough visits for the product of the conditional failure bounds to be small, then use the waiting time estimates. When using just the remaining width in (4), attempt only on the first \(m\) steps. The same proof holds up to that horizon.

At step \(j\le m\) evaluate \(v_{h\delta^{-j}}\) for each chain in its current law. These are martingales by (3) of Fixed prediction and (5). Stop at the first successful step or \(m\). On success the difference has the prescribed bound. On failure each expected contribution is small by the uniformly bounded first moment of \(U\) at **deterministic** step \(m\), the small failure probability and (6). Taking the error arbitrarily small proves (7).

## 5. The common coefficient

For a fixed microscopic law \(E\) and any small \(h\) put
\[
             \beta_h(E)=v_h^{E^{[1/h]}}(P_\circ).
\]
The numbers \(\beta_h\) are uniformly bounded above and below by positive constants by Fixed prediction. They are uniformly Cauchy as \(h\to0\). In fact if \(0<h_1\le h_2\), start at the point state in law \(E^{[1/h_1]}\), and use transition (5) at \(s=h_1/h_2\). Then
\[
           \beta_{h_1}(E)
              =\mathbb E^\sharp v_{h_2}^{E^{[1/h_2]}}(P').
\]
The first moment of \(U(P')\) is uniformly bounded, by iteration of (6) and the second estimate of (2) for the final factor in \([\delta,1]\). Outside \(\mathcal G(M)\) the expectation of \(v_{h_2}(P')\) is at most \(C/M\), and the probability is \(O(1/M)\). On this set's complement apply (7) for fixed \(M\), then let \(M\) increase. This proves the Cauchy assertion. Let \(\beta\) be the limit.

At fixed \(h>0\), \(\beta_h\) is continuous. The point experiment has joint convergence of the two positions by convergence of the independent layers, confinement and uniqueness. The conditional law of the position given the past is atomless by Fixed prediction, since the mean diagonal probability tends to zero. Two independent samples from any atomless probability on the plane have no atom in their distance at any fixed positive radius \(r\). Indeed the circles of radius \(r\) around distinct centers have pairwise intersection of measure zero, so only countably many can have positive mass. These centers are themselves null. Thus the closed distance test is continuous in distribution, and the denominator is continuous by §6 there. This proves continuity of the uniform limit.

For centered observations and bounded boxes (1) now follows from (7). For a compact interior range of \(t\), expose to a fixed small \(s\) at center \(t\). Apply (3) of Fixed prediction for \(B\) and its limit for \(R\) on this exposure. The child laws at width \(h/s\) have exactly the desired microscopic law \(D_h\). The ordinary count and velocity moments of the child states are bounded for bounded parent boxes by Predicted §3 at fixed positive exterior lengths. Thus \(\mathbb E V_1\) is uniformly bounded on the child states. Equation (3) here and \(V_0/V_1=1/(N^2 A D_*)\) make the error on \(\mathcal G(M)^c\) arbitrarily small, and (7) applies on \(\mathcal G(M)\). This proves (1).

## 6. A uniqueness consequence

Let \(f^D\) be any real or complex functions on paired states satisfying
\[
               f^D=S_\delta^D f^{D_\delta},\qquad |f^D|\le C V_0,
\]
invariant under common spatial translations, with uniformly bounded agreement seminorm and equicontinuous on bounded boxes of compact offers, with invariance also under the additive price constants. Then \(f^D=c(D)R^D\) with \(c(D)=c(D_\delta)\). Indeed add \(f\) to the tests in (4), and use the exact same stopping comparison for \(f/R\), which is a martingale on arbitrarily many steps. It gives equality of the ratios for all states in each \(\mathcal G(K)\), and their union exhausts all finite states here. If the equation holds at all \(s\), the factor is invariant under every such scaling.

The scalar left over in (1) is a function of one law observed at small scale. The positive solution of (12) in Fixed prediction is unique up to these factors **within a given scaling orbit** under the indicated regularity bounds. This does not yet compare rates of contraction \(b_s\) across different orbits.
