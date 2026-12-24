# A common locally finite list for all velocity preferences

This strengthens [Angular mass](../../../angularmass.tex) for a compact set of preferences. The assumption \(\rho<1/3\) is used quantitatively. The statement covers all possible starting points and all ties. The main observation is that two nearby destinations winning at **different** preferences force equality of two nearby *restricted* minima at an intermediate preference. It thus suffices to test a relatively coarse mesh of preferences while retaining much finer accuracy in the cost difference.

Use the assumptions and notation of Angular mass, Tips, Viewpoint and [Mass](../../../destinationmass.tex). In particular \(W_t^2=v_t=tq_t,\ r_t=W_t/t\). We use the count drift and transport of [Tips](../../../cheapest.tex) §§2–3, the midpoint count of [Midpoints with errors](../../../accessible.tex) and the uniform correction bound in deterministic affine frames.

For compact \(K\subset\mathbb R^2\), let
\[
 \Lambda_t(K)=\{y:\exists x\in\mathbb R^2,\ w\in K,\quad
       F_{-t,0}(x,y)-w\cdot y
        =\inf_z\{F_{-t,0}(x,z)-w\cdot z\}\}.
\]
Write \(N(K,r)\) for the minimum number of radius \(r\) disks covering \(K\).

**Theorem 1.** For every \(t>0\) the set \(\Lambda_t(K)\) is almost surely locally finite, and for bounded Borel \(U\)
\[
        \mathbb E\#(\Lambda_t(K)\cap U)
              \le C\,\frac{|U|}{v_t} N(K,r_t).                    \tag{1}
\]
The same estimate holds in \(L^{1+\eta}\) for the count on a square of side \(W_t\) with the right side \(C N(K,r_t)\), for some fixed \(\eta>0\).
In particular there is a simultaneous locally finite support for all the masses of Angular mass with preferences in \(K\), at every positive time. The sets are decreasing in \(t\), and every bounded set loses all these destinations after a finite random time.

Compact exhaustion gives measurability of the counts by testing separated finite lists. Every optimum restricts to a free optimum at the same preference on a shorter final interval, so nesting is deterministic. Thus it suffices to prove local finiteness at each fixed time. By shear, units and translation it suffices to prove the moment bound on a unit square \(D\) at \(t=1\) and \(K=B(0,1)\). A finite covering and the triangle inequality give the moment statement. Translation invariance of the first moment measure gives (1). For extinction take \(K\) in a fixed disk and use \((v_t r_t^2)^{-1}=q_t^{-2}\to0\) and nesting.

## 1. Reduction to point profiles

Fix a dyadic scale \(a=2^{-j}\), small. Set \(L=2+|\log a|\). In this proof \(P\) denotes a fixed power of \(L\) times a fixed constant, allowed to increase a finite number of times. The permitted errors are \(O_N(a^N)\) with \(N\) fixed arbitrarily large, by increasing these powers. Choose \(s\) with \(W_s=a\), and put \(Q=q_s\). Continuity and the power bounds suffice. In particular
\[
       Q\ge c a^{2\rho/(1+\rho)},\qquad a\ll Q,\qquad
       a/Q^2 \le C a^{(1-3\rho)/(1+\rho)}.                       \tag{2}
\]

Apart from the permitted error, all geodesics relevant to \(\Lambda_1(K)\cap D\) have starts and positions in \(B(0,P)\). Indeed compare each destination \(y\in D\) to returning to the start in endpoint coordinates. The kinetic term \(\tfrac12|y-x|^2\) must be bounded by \(|y-x|\) plus a logarithmic power of the aperture times the random correction coefficient. Apply this bound again after a cut. This argument uses the single simultaneous correction bound in the frame of the square.

List the possible sites \(p\) at time \(-3/4\) on geodesics from \(-1\) to \(-1/2\) with both endpoints in \(B(0,P)\). The list is determined by the field through \(-1/2\), and its size has every fixed moment bounded by \(P\) after increasing the power, by summing the midpoint count over pairs of unit squares. Every relevant end belongs to the free destinations for at least one of the point profiles
\[
             G_p(y)=F_{-3/4,0}(p,y),\qquad
                  \text{at some }w\in K.
\]
The prefix from the original start to \(p\) cancels in this test. Crucially, the list may use the field between \(-3/4\) and \(-1/2\). We use independent evolution only **after** \(-1/2\).

## 2. Two restricted minima

We first count pairs for a *single* \(p\). Take a grid of closed squares of side \(a/100\) meeting \(D\), including squares crossing its boundary. Two squares \(A,B\) are neighbors for this test if their mutual distance is at least \(a/4\) and the diameter of their union is at most \(2a\). Each has \(O(1)\) such neighbors. We count pairs for which each square contains a free destination from \(p\) at some preference in \(K\), allowing the preferences to differ. For each such pair put
\[
    g_A(w)=\min_{y\in A}(G_p(y)-w\cdot y),\quad
    g_B(w)=\min_{y\in B}(G_p(y)-w\cdot y),\quad
    g(w)=\inf_y(G_p(y)-w\cdot y).
\]
All are continuous in \(w\) by confinement. At the two witnessing preferences \(w_1,w_2\) the difference \(g_A-g_B\) has opposite weak signs, so it vanishes at some \(u\) on the segment. There
\[
              0\le g_A(u)-g(u)=g_B(u)-g(u)\le C a.               \tag{3}
\]
Indeed, choose winning \(y_i\) in the two squares. At \(w_2\) the trial through \(y_1\) has excess at most \(|w_2-w_1||y_1-y_2|\) by optimality at \(w_1\). Its excess is convex along the segment, giving (3).

Use a \(Q\)-net of \(K\) of size \(O(Q^{-2})\). For a net point \(v\) within \(Q\) of \(u\),
\[
       |g_A(v)-g_B(v)|\le 2aQ,\qquad
       g_A(v),g_B(v)\le g(v)+P Q .                               \tag{4}
\]
The first bound uses the diameter of the two squares together, by comparing the changes of the two minima. For the second bound use (3) and \(|y|\le P\) for the free optimizers from these \(p\) at all preferences in \(K\). The latter bound follows simultaneously from the correction estimate in the original frame for all \(p\in B(0,P)\), by testing the trip back to \(p\). Again we allow \(O_N(a^N)\) error. This gives two distinct tolerances in (4), a factor \(a\) apart.

## 3. Probability of the restricted gap test

Fix \(v\) and use its moving frame ending in the original coordinates at time zero. Linear compensation turns \(G_p(y)-v\cdot y\) into an ordinary point profile up to an additive constant. The site at time \(-3/4\) is translated by \(3v/4\). Given the field through \(-1/2\), the initial price for the independent evolution is the corresponding point cost from \(-3/4\) to \(-1/2\) in this frame. Its count at scale \(1/2\) is at most \(P\) simultaneously on the list outside a permitted error measurable through \(-1/2\). Indeed, comparing to the trip back to its start, the sublevel at dyadic height \(j\) in these units lies in a disk of radius \(P\sqrt j\) about that start by the correction bound, uniformly in the aperture and the bounded shear.

Expose through \(-s\). For the incoming price \(f\) there put \(M=M_s(f)\) as in Tips. Conditional on the original list and its defining field through \(-1/2\) on the stated good event,
\[
                    \mathbb E(M\mid\mathcal F_{\le-1/2})\le P .
\]
This is the count drift of Tips with starting scale \(s+(1/2-s)=1/2\). Use \(s,W_s,q_s\) units on the remaining interval and condition on all the incoming data.

Outside a conditional error of at most \(C_N M a^N\), every trial within \(P\) of the free minimum in these units stays in one of at most \(P M\) disks of radius \(P\) chosen from the incoming price, and has square root modulus at most \(P\). Indeed use the simultaneous correction estimates of Tips §2 in the frames centered at the sublevel covers. A union bound over at most \(M j^b\) centers per dyadic level permits a coefficient \(P(1+\log j)^C\) in place of the random coefficient at those centers, with the displayed error (increase the power of \(L\)). The kinetic bound with two extra cuts then bounds the initial excess, displacement and square root modulus by \(P\). Only levels \(j\le P\) are used. The constants in the powers of \(P\) here can absorb those in (4).

Thus there are at most \(P M\) possible neighboring pairs of squares for (4), listed conditionally on the incoming price. Their side length is \(1/100\) in the new units. For a fixed pair use a short interval \(J\) ending at time zero of length a sufficiently small inverse power of \(L\) in these units. The modulus estimate puts an optimizing path for \(A\) throughout \(J\) strictly inside the disk of radius \(1/12\) around its center. An optimizing path for \(B\) avoids that disk there. Let \(G\) be the value for \(B\) constrained to avoid this open disk on \(J\), minus the unrestricted value for \(A\), in the new cost units. On the desired event \(|G|\le 2a\). The constrained infimum is measurable as in Angular mass §2.

Use the transport of Tips §3 on \(J\), discounting \(6a\) in that disk in the middle third. Use a concentric unit disk for the condition on old geodesic endpoints. This discount is below the cost unit of \(J\) for small \(a\). All allowed \(B\)-trials are unchanged, and the value for \(A\) can only decrease. On the desired event an optimizing path gets the full discount since its restriction is a geodesic. Thus the indicator of \(G>2a\) can only increase and increases by one there. Pinsker and the transport entropy bound give probability at most \(P a\) for this pair conditionally on the incoming data. It is important to use the avoidance constraint for \(B\) even though its value is unchanged by that constraint on the event.

The total conditional expected number of successful pairs is therefore at most \(P M a\), including the correction failure by charging at most \(C a^{-2}\) possible pairs on failure and taking \(N\) large. Take expectations, sum over the list and the \(Q\)-net. With the errors from the earlier localizations discarded, the expected number of pairs counted, summed over \(p\), is at most
\[
                              P a/Q^2.                             \tag{5}
\]
No disjointness of the winning paths at different preferences was assumed.

## 4. Counting across all starting sites

Here a point requires care. A pair of destinations from two different original starts need not come from the same \(p\) in the list. We use **one list for all spatial scales in a count argument**, as follows.

For an integer \(m\ge1\) let \(\mathcal L_m\) be the list in §1 with \(B(0,m)\) in place of \(B(0,P)\). For \(p\in\mathcal L_m\) let \(S_p\subset D\) be the free destinations from \(p\) at some \(w\in K\). We claim
\[
       \left\|\sum_{p\in\mathcal L_m}\# S_p\right\|_{1+\eta}
                           \le C (1+m)^C                           \tag{6}
\]
for some \(\eta>0\). Indeed, the preceding argument works for each \(a\) with powers of \((1+m)L\) in place of \(P\), giving the bound
\[
    \mathbb E T_a^{(m)}
           \le C (1+m)^C L^C a/Q^2
\]
for the sum \(T_a^{(m)}\) of the numbers of occupied neighboring pairs over \(p\in\mathcal L_m\). To see the uniformity for large \(m\), keep the powers of \(L\) in the cutoff on the random coefficient in the original frame and bound apertures and sublevels by powers of \((1+m)L\). The modulus cutoff and inverse length of \(J\) are now powers of \((1+m)L\). When \(6a\) exceeds the cost unit on \(J\), replace the probability bound for that pair by one, still at most \(C((1+m)L)^C a\) by the lower power bound on cost units. The initial common localization failures cost \(O_N(a^N)\) times polynomial factors in \(m\), by Cauchy–Schwarz with \(\#\mathcal L_m\) and the deterministic bound \(C a^{-2}\) per site. This justifies the claim about \(T_a^{(m)}\) also on exceptional inputs.

Since \(T_a^{(m)}\le C a^{-2}\#\mathcal L_m\), interpolation with its second moment and (2) gives
\[
         \|T_a^{(m)}\|_{1+\eta}\le C (1+m)^C a^\gamma
\]
for some sufficiently small \(\eta,\gamma>0\). To count a single \(S_p\), take nested maximal separated subsets at scales \(1,1/2,\dots\) with strict separation greater than the scale. Each new site in passing from \(a\) to \(a/2\) lies within \(a\) of an old one and farther than \(a/2\) from all old ones. Thus it contributes a neighboring pair of occupied grid squares at scale \(a\), with bounded multiplicity by separation. The initial coarse count and finitely many coarse scales cost \(O(1)\) per site. Arbitrarily large finite subsets of \(S_p\) force arbitrarily large separated counts at sufficiently fine scales. Summing proves (6).

Finally the radius needed in §1 for all geodesics with original destinations in \(D\) has a stretched exponential tail by the simultaneous kinetic comparison there. Summing (6) over dyadic \(m\) with Hölder and decreasing \(\eta\) proves the stated moment for \(\Lambda_1(K)\cap D\). This finishes the proof of Theorem 1.

## 5. Mixed masses and hitting times

For the prior in Angular mass put \(p_t=\min(1,r_t^d)\), \(b_t=v_t p_t\). The lower ball estimate on the compact support gives \(N(\operatorname{supp}\nu,r_t)\le C/p_t\). Hence for the mixed measure of Angular mass,
\[
   \mathbb E\#\{y\in U:\bar m_t(y)>0\}\le C|U|/b_t,\qquad
            \widehat{\mathbb E}\,\frac{b_t}{\bar m_t(Y)}\le C.    \tag{7}
\]
This improves the small mass exponent to one. The second moment estimate of Angular mass gives the matching lower bound on the expected number by Cauchy–Schwarz. The proof of the posterior scale theorem no longer needs the small preference estimate, though that estimate is useful for continuity in preference.

The mixed measure has a vaguely continuous martingale version extending area at zero, with locally finite decreasing supports at positive times. Use the proof of Mass §3, with Jensen for the moment estimates on a bounded set, and the common lists at rational times. In particular, if \(\bar\tau_a(y)\) is the first time this mass at \(y\) reaches \(a>0\), then
\[
 \mathbb E\#\{y\in U:\bar\tau_a(y)<\infty\}=|U|/a.
\]
For the corresponding normalized hitting distribution,
\[
     \mathbb P_a(\bar\tau_a\le t)\le C b_t/a,\qquad
     \mathbb P_a(\bar\tau_a>t)\le C a/b_t .                         \tag{8}
\]
For detail, start at a positive rational \(\epsilon<t\) with the finite mass list in \(U\). Conditional on this list, future extinction and continuity give probability \(\min(1,\bar m_\epsilon(y)/a)\) of reaching at least \(a\) from \(\epsilon\) onward. Summing and taking \(\epsilon\downarrow0\) gives the intensity, since the largest local atom tends to zero and the total mass is uniformly integrable on bounded horizons. A hit before \(t\) costs at most \(\mathbb E\sum_y\bar m_t(y)^2/a^2\) by the maximal inequality applied from \(\epsilon\) and then taking the limit. Use the far estimate of Angular mass for the sum. A later first hit requires presence at \(t\), giving the other bound by (7). In particular for the disk prior at large \(t\) these hitting times measure \(q_t^2\) directly up to constant factors. I have no comparison identifying the exponent of those times across extremal laws.
