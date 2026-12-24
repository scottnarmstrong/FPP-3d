# The tilted functional limit with varying laws

Here is the uniformity of [Branch](../../../branch.tex), Theorem 1, needed for Fast (`fast.tex`), Section 3, at a changing scale. We check it under the hypotheses and results of Branch and *Wedges*, with the directed limit laws \(D\) and axial standard deviation units of Branch. The parameter \(\lambda\) ranges over any fixed compact subinterval of \((0,\infty)\).

**Claim.** Take any sequence of these laws and parameters and any integers \(N\to\infty\). Let \(p=p_D\) be the current pressure. In each of the two experiments of Branch,
\[
     \left(\frac{A(Ns)+p'(\lambda) Ns}{\sqrt{Np''(\lambda)}},
               \sqrt{\frac{\lambda}{N}} X(Ns)\right)_{0\le s\le1}
           \ \Longrightarrow\ (B_0,B_*) .
\]
Here \(A,X\) are the actual running action and position on the trip from zero. The first limit is standard Brownian motion. The second is an independent standard two-dimensional Brownian motion for the free endpoint weighted by \(e^{-\lambda D_{0,N}(0,y)}\,dy\), and its bridge for the fixed endpoint zero with the corresponding tilt.

## 1. Uniform profile bounds

Throughout, constants are uniform on the family and on the indicated compact parameter sets, enlarged slightly within the positive half-line as needed. In *Wedges* the normalization by the exponential moment norm differs from ours by a bounded change of cost and a corresponding spatial dilation bounded with bounded inverse. Indeed the standard deviation is comparable by the nondegeneracy and tail bounds of the family. For all estimates one may use the Wedges field and change the tilt by this bounded factor. Unit cell estimates persist by bounded coverings. In particular
\[
 c\le p'(\lambda),p''(\lambda)\le C,\qquad
             |p^{(3)}(\lambda)|\le C .
\]
Use the positive pressure gap and convexity for \(p'\), and the uniform analytic bounds in Wedges, Section 5, and the positive lower bound for \(p''\) from Section 6. Alternatively, the analytic expansion gives continuity of the derivatives under convergence in the compact family. For fixed duration the derivatives of the Laplace transform converge by uniform integrability at neighboring tilts. Then pass to the large-duration limit with the uniform errors of the expansion and use strict positivity at every limit.

Use the weighted kernel \(K_t(x,y)=\exp(-bD_{0,t}(x,y)-tp(b))\), \(K_t w(y)=\sup_x w(x)K_t(x,y)\) and \(F_t(w)=\mathbf E\int K_t w(y)\,dy\). Thus \(F_t(e^{-bf})=F_t^b(f)\) in Branch. Write \(w_i\) for cell suprema, \(H(w)=\sum_i w_i\), and \(\star\) for the point weight at zero. For nonnegative continuous inputs of finite \(\sum_i\sqrt{w_i}\) and for the point input, Wedges, Sections 2–4, gives
\[
  F_t(w)\asymp H(w),\qquad
  \left|\frac{F_{t+s}(w)}{F_t(w)}
               -\frac{F_{t+s}(\star)}{F_t(\star)}\right|
       \le C e^{-ct}\left(1+\sum_i\sqrt{w_i}\right)
                 \quad(t\ge1,\ s\ge0,\ H(w)=1)
\]
where the normalization is only needed in the second estimate. Indeed the contraction proof there gives the bound \(C e^{-ct}\) on the oscillation seminorm of the ratio, and the distance from \(\star\) is at most \(C(1+\sum_i\sqrt{w_i})\) by its definition. This proof can use the cells in the Wedges units since the two sums are comparable in either convention and the ratios are homogeneous of degree zero. All choices of contraction constants there use uniform bounds. Also \(F_t(\star)\) has a limit bounded above and away from zero with uniform exponential convergence by the same result.

Multiplying the ratio estimate by \(F_t(w)/F_{t+s}(\star)\) proves the profile convergence and error estimate of Branch, Section 2, by the Cauchy criterion. The limiting functional \(R_b\) in price coordinates inherits the uniform Lipschitz bound in weight coordinates by the cell estimate of Wedges. The eigenidentity for integer increments follows by passing through one independent layer using domination by \(C H(K_s w)\) for fixed \(s\ge1\), integrable by the same cell estimate. Finite square-root sums on the output follow almost surely from the bound for the expectation of their square in Wedges, Section 3.

## 2. Passing through the martingales

Use the notation of Branch, Sections 2–3. The two-endpoint tree estimate and the resulting bound \(\sup_n\mathbf E_{\mathcal Q}K_n\le C\) there are uniform by Wedges, Section 2. Hence so is its bound on \(\log J_n(b,h)\), with \(h\) the vector parameter. For \(K_n\) bounded, the proof that \(J_n\) tends uniformly to one only needs uniformity of the change in \(R_b\) at fixed centered weights. Having truncated to finitely many cells and fixed time by the preceding estimates as in Branch, this follows by the mean value theorem. The supremum norm of the parameter derivative of the kernel on such a box is bounded in expectation by the cell estimate at two neighboring tilts, since one can absorb a linear factor in the cost into the exponentials. This proves convergence in every fixed finite moment also for varying laws and parameters, including the reciprocal by the same argument.

Consequently the increment estimate for \((V_n+np'(\lambda),z_n)\) in Branch is uniform. Use its product of martingale ratios for the finite-dimensional distributions with parameters
\[
  (-(b-\lambda),h)
       = N^{-1/2}\big(\beta_0/\sqrt{p''(\lambda)},
                             \sqrt\lambda\,\beta\big).
\]
The bound on the third derivative gives \(N\psi(b,h)=(\beta_0^2+|\beta|^2)/2+O_\beta(N^{-1/2})\) for each fixed parameter pair, as required. The fourth moment tightness bound, comparison to the terminal density, exponential grid error and change to the actual paths in Branch all use just the preceding uniform estimates, the cell estimate also at \(2\lambda\), and the simultaneous unit-layer correction bound of the family. Finally the affine endpoint removal has action cost \(O_{\mathbb P}(1)\) uniformly by the free limit and position correction exactly linear in the endpoint. This proves the claim.
