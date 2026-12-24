# Erasing a compact change in the stationary height

This concerns **one prescribed slope**, in contrast with the count over positions and velocities of Lifetime (`lifetime.tex`). For a nonnegative perturbation on a disk, the entire height process driven by the same medium forgets the change after a finite random time of finite mean. The tail has exponent \(1+k\) when the cost exponent is \(k\). The expected lifetime as a function of the disk radius recovers both uniform indices. The height change can be arbitrarily large. Neither smoothness nor a bound enters the survival probability.

Use the estimates of *Rays* and *Midpoints* with their inputs, including the fixed moment bounds on counts of middle restrictions with bounded endpoint disks. Write \(q_t\) for the standard deviation of an axial cost at duration \(t>0\) and \(W_t=\sqrt{t q_t}\), with the power bounds
\[
        c(t/s)^\sigma\le q_t/q_s\le C(t/s)^\rho
             \quad (t\ge s>0),\qquad 0<\sigma\le\rho<1/3 .
\]
Throughout use the zero-slope stationary solution \(H(t,x)\) with space-time increments, anchored once at \((0,0)\), and let \(D\) denote the directed cost. The same results hold in any prescribed affine frame with the corresponding slope.

For \(f\ge0\) continuous and compactly supported, set \(U=\{f>0\}\) and
\[
   \Delta_t(y)=\inf_x\{H(0,x)+f(x)+D_{0,t}(x,y)\}-H(t,y),
       \qquad
   \tau_f=\sup\{t>0:\ \sup_y\Delta_t(y)>0\}.
\]
The supremum of the empty set is zero. By evolution, \(0\le \sup_y\Delta_t(y)\le\|f\|_\infty\) is nonincreasing. This is a common-medium coupling on the whole plane, with **no** subtraction of later anchoring constants.

## 1. The tail

There are uniform positive constants such that
\[
   \frac{c |U|}{(W_t+\operatorname{diam}U)^2}
         \le \mathbb P(\tau_f>t)
         \le \min(1,C |U|/W_t^2).                                 \tag{1}
\]
In particular for \(U=B_R\),
\[
              \mathbb P(\tau_f>t)\asymp
                              \min(1,R^2/W_t^2).                   \tag{2}
\]
The event up to null sets depends only on the open set \(U\).

For a proof let \(Y_t(y)\) be the minimizing origin for the stationary evolution to \((t,y)\). Uniqueness holds almost surely for each prescribed destination by *Rays*. Indeed an optimizer can be extended along a zero-slope ray to its origin, giving a zero-slope ray to the destination by the stationary solution identities. Put
\[
                 \Lambda_t=\{Y_t(y):y\in\mathbb Q^2\}.
\]
This random countable set is locally finite. In fact in units \(t,W_t,q_t\) the number of origins even over all terminal sites in the plane lying in any given unit disk has all fixed moments bounded uniformly. Here the disk restriction is on origins, with no restriction on destinations.

To see this center the disk at zero and work at duration one. At each unit square indexed by \(j\in\mathbb Z^2\) of possible destinations the bound (dev) of *Rays* at lengths one and two, centered there and sent to infinite total depth, controls the displacements of every zero-slope ray by a random coefficient with uniform stretched exponential tail. By summing the failure probabilities one can take a single coefficient \(A\) and losses \((1+\log(2+|j|))^C\). Hence if the origin lies within one of zero, the terminal and the point of the ray at time \(-1\) lie within a random radius with all moments. Use the count of distinct middle restrictions over endpoint disks of each integral radius in the time interval \([-1,1]\). Its moments grow at most polynomially in that radius by covering both disks by unit disks, changing frame for each pair and using the count in *Midpoints*. Cauchy–Schwarz and summation over dyadic radii prove the assertion.

The expected counting measure of \(\Lambda_t\) is locally finite and invariant under all rational translations. Thus it is a scalar multiple of Lebesgue measure. Its intensity satisfies
\[
                         c W_t^{-2}\le\lambda_t\le C W_t^{-2}.     \tag{3}
\]
The upper bound follows from the count. For the lower bound \(Y_t(0)\) lies in a fixed multiple of \(B_{W_t}\) with probability at least \(1/2\), by the displacement estimate. The count used for the upper estimate includes every terminal site, so no change of the rational list under rescaling is needed.

At any prescribed destination with unique minimizing origin, \(\Delta_t(y)>0\) precisely if \(Y_t(y)\in U\). Indeed compactness gives attainment at the modified input too, and equality requires an old optimizer at which \(f\) vanishes. Continuity in \((t,y)\) at positive times follows by confinement of the starting points uniformly on compact sets and continuity of costs. Therefore
\[
       \{\tau_f>t\}=\{\Lambda_t\cap U\ne\varnothing\}
                     \quad\text{up to null sets}.                  \tag{4}
\]
The upper bound of (1) follows immediately. For the lower bound, fix \(u\in U\) and integrate the event of a hit on \(x+U\) over \(x\) in the disk about \(-u\) of radius \(M W_t+\operatorname{diam}U\). Its probability is independent of \(x\) by stationarity of the coupled evolution and (4), for each deterministic \(x\). Whenever \(|Y_t(0)|\le M W_t\), the contributing translations include \(Y_t(0)-U\), of area \(|U|\). Choose the uniform \(M\) from the proof of (3). This proves (1).

## 2. A conserved mean on the surviving sites

Consider the total area of descendants
\[
       A_t(U)=\int_{\mathbb R^2}\mathbf1_{\{Y_t(y)\in U\}}\,dy .
\]
Choose optimizers measurably. This is the total first variation, integrated over destinations, for adding the indicator of \(U\) at the initial time, with the following precise interpretation. For a smooth nonnegative \(f\), replace the indicator in the integral by \(f(Y_t(y))\). This is the derivative at \(a=0+\) of \(\int\Delta^{a f}_t(y)\,dy\), by the envelope theorem at unique origins and monotone convergence of the difference quotients. The indicator formula follows by monotone approximation.

Spatial translation and Fubini give \(\mathbb E A_t(U)=|U|\) exactly. Moreover
\[
   \{A_t(U)>0\}=\{\tau_f>t\}\quad\text{up to null sets},
\]
since uniqueness holds almost everywhere and the set with \(\Delta_t(y)>0\) is open. If \(\operatorname{diam}U\le C_0 W_t\), for each \(1\le p<\infty\)
\[
                  \mathbb E A_t(U)^p\asymp_{p,C_0}
                                     |U| W_t^{2p-2}.              \tag{5}
\]
The lower bound follows from Hölder and (1). For the upper bound integrate \(\mathbb E A_t(x+U)^p\) over a spatial disk of radius \(W_t\) centered at \(-u\) for some \(u\in U\). For these translations the possible origins lie in a disk of radius \((1+C_0)W_t\) centered at zero. All their terminal sites lie in a disk of random radius \(B W_t\), where \(B\) has all fixed moments by the preceding motion argument. Consequently the integral on each sample is at most
\[
   (\pi B^2 W_t^2)^{p-1}
   \int_{\{|y|\le B W_t\}}
       \int_{\mathbb R^2}\mathbf1_{\{Y_t(y)\in x+U\}}\,dx\,dy
       =(\pi B^2 W_t^2)^p |U| .
\]
Taking expectations and dividing by the averaging area proves (5). In particular conditional on survival with a small initial disk there is a uniform positive probability of an area at least \(c W_t^2\). The mean is conserved while the random area vanishes eventually almost surely. No martingale assertion for \(A_t(U)\) is needed here.

## 3. Response and scaling consequences

For \(U=B_R\) take any \(s_R\) with \(W_{s_R}=R\). All such choices are comparable by the powers. Then
\[
 \mathbb E\tau_f \asymp s_R,\qquad
 \int_0^\infty\mathbb P(\tau_f>t)\,dt\asymp s_R.
\]
Indeed integrate (2), using the lower power \(1+\sigma>1\) on the squared width above \(s_R\). For fixed nonempty bounded \(U\) and \(b\ge0\), one has \(\mathbb E\tau_f^{1+b}<\infty\) precisely when
\(\int_1^\infty t^{b-1}q_t^{-1}\,dt<\infty\).
In particular at exact scaling the tail has a finite mean and the variance is infinite.

For **all** bounded measurable observations of the future field and stationary height after time \(t\), the total variation change under this initial perturbation is at most \(C |U|/W_t^2\), capped at one. Use the same future field and the extinction coupling. Thus the variation bound is integrable over positive times even on the entire plane. This is an upper bound on the change in law. The lower bound (1) is for disagreement in the specified coupling.

At short times the same calculation recovers the uniform cost indices from expectations rather than rare-event tails at large times. For two laws \(D_1,D_2\) with \(\log q_i(s)/\log s\to k_i\) as \(s\downarrow0\), their mean lifetimes \(\ell_i(R)\) with initial disks \(B_R\) satisfy
\[
                  \lim_{R\downarrow0}
                    \frac{\log\ell_i(R)}{\log R}
                              =\frac{2}{1+k_i}.
\]
Hence a comparison \(\ell_1(R_j)/\ell_2(R_j)=R_j^{o(1)}\) on **any** sequence \(R_j\downarrow0\) for the extremal laws in *Pulses* suffices for equality. It is not known here. This formulation involves a stationary initial profile, a nonnegative bump and a single extinction time for the whole plane.
