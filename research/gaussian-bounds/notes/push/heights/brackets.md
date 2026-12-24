# Quadratic covariation from two predicted positions

Use [Paired](paired.md) and [Fixed prediction](fixedprediction.md) with their assumptions. The prediction measures have an exact normalization at small distances after integrating over the time of the prediction. The limit is random. The proof uses the conditioning result of Paired at an arbitrary earlier cut. The drift estimate needed to justify this operation in every finite moment involves only a *single* price experiment.

## 1. Statement

On a trip over \([-1,1]\) let \(P_i=(p,g_i)\), \(i=1,2\), be compact priced offers with the same initial price, no alternative. Write \(Z_i\) for the value, \(X^i\) for the optimizer, \(\mathcal F_t\) for the whole field through \(t\), and
\[
             M^i_t=\mathbb E[Z_i\mid\mathcal F_t],\qquad
             \pi^i_t=\mathcal L(X^i_t\mid\mathcal F_t).
\]
Use continuous versions of the martingales, by the field filtration input of [Mass](../../../destinationmass.tex). The measures \(\pi^i_t\) can be calculated using independent future fields and the incoming price at \(t\). No observation of the realized future is used. Work in a fixed directed law \(D\). Put
\[
 \begin{split}
      c_h(D)&=\beta(D_h)b_h,\qquad b_h=h/q_h^2,\qquad W_h^2=h q_h,\\
      I_h(t)&=\frac1{c_h(D)}
             \iint\mathbf1_{\{|x-y|\le W_h\}}
                                     \pi^1_t(dx)\pi^2_t(dy),
 \end{split}
\]
where \(\beta\) is the function of Paired. The double integral is a probability for **independent** draws from the two conditional laws.

**Theorem.** On every compact interior interval \([a,b]\), as \(h\downarrow0\),
\[
 \sup_{a\le t\le b}\left|
          \int_a^t I_h(u)\,du -
           \big([M^1,M^2]_t-[M^1,M^2]_a\big)\right|
                       \longrightarrow0                           \tag{1}
\]
in every finite moment norm. In particular these covariations are increasing. For any interval \(J\subset[a,b]\) and \(1\le m<\infty\),
\[
 \left\|\int_J I_h(t)\,dt\right\|_m+
       \|[M^1,M^2]\,(J)\|_m \le C_{m,a,b} q_{|J|}^2.                \tag{2}
\]
Constants may depend on the aperture of the price boxes. For one point experiment the limiting expectation on every nonempty interior interval is positive by Fixed prediction. The time-density \(K'(t)\) of the expectation computed there need not be a density of a realized bracket measure. Formula (1) is a convergence of indefinite integrals.

## 2. A conditional bound and an integral moment estimate

Work with \(s,t\in[a,b]\), \(s<t\). For any fixed integer \(m\ge1\) there is a nonnegative random variable \(U\) with bounded \(m\)-norm such that for small \(h\)
\[
 \mathbb E[I_h(t)\mid\mathcal F_s]\le
 \begin{cases}
       C/b_h,&t-s\le2h,\\
       C U/b_{t-s},&t-s>2h .
 \end{cases}                                                       \tag{3}
\]
The right side need not be measurable at the cut, and \(U\) can be chosen independently of \(s,t,h\).

The first assertion is trivial by boundedness below of \(\beta\). Given \(\mathcal F_s\), take the current incoming price and the two original outgoing prices on \([s,1]\). Its two-face counts in the units of \(1-s\) are bounded uniformly in \(s\) by a random variable with every finite moment. In detail the incoming price from initial compact offers has quadratic lower bound \(c|x|^2-C_*\) and value at zero bounded in absolute value by \(C_*\), with \(C_*\) simultaneously of all finite moments by the full-interval correction bound. Here \(s\) is a positive distance from the initial time. Kinetic sublevel pairs at score \(j\) are therefore in balls of radius \(C(1+C_*+\sqrt j)\), using also the bounded terminal offers. This gives the asserted count bound by subdivision and dyadic summation.

For \(t-s>2h\), set \(w=\min((t-s)/2,(1-b)/2)\), comparable to \(t-s\). We can assume \(h<(1-b)/2\). Expose the exteriors of \([t-w,t+w]\) in the remaining trip, with the left piece common, the two right pieces independent. In this gap the normalized collision is bounded by \(C M^{p_0}\) from Fixed prediction §4 for the new paired count \(M\), with normalization \(b_h/b_w\). The conditional expectation of \(M^{p_0}\) is bounded by a fixed polynomial of the original counts by the drift of Centered §3 at arbitrary centers, separately in each trip. This proves (3). The conditioning method gives jointly measurable versions for the needed integrals, for instance by integrating the independent remaining fields against the observed profiles.

Write \(A_h(J)=\int_J I_h(t)\,dt\). For \(J\) of length \(l\) the integral over \(t\in J\) after any \(s\in J\) of the right side of (3) is bounded by \(C(1+U) q_l^2\). Indeed
\[
           \int_0^l\frac{du}{b_u}
                   =\int_0^l q_u^2\frac{du}{u}\le C q_l^2,
 \qquad    \frac{\min(h,l)}{b_h}\le C q_l^2 .
\]
The second bound uses \(2\rho<1\) when \(l<h\). For integer \(m\ge2\) expand the \(m\)-th moment on increasing times. Integrate the last time conditionally on the preceding one, where the preceding factors are measurable. It follows that
\[
 \mathbb E A_h(J)^m\le C_m q_l^2
             \mathbb E[(1+U) A_h(J)^{m-1}]
           \le C_m' q_l^2\|A_h(J)\|_m^{m-1}.
\]
All terms are finite at fixed \(h\), so this gives the first bound of (2) in all orders.

For the convergence proof we need the sharper estimate on the sum of second moments over short intervals. For a partition of \([a,b]\) into intervals \(J_j\) of lengths at most \(l\), the same last-time argument gives
\[
       \sum_j\mathbb E A_h(J_j)^2
            \le C q_l^2\mathbb E[(1+U)A_h([a,b])]
            \le C' q_l^2 .                                       \tag{4}
\]
In particular no condition such as \(4\sigma>1\) is needed here.

## 3. Identifying the bracket

For \(J=[s,d]\subset[a,b]\) and its fixed left endpoint, we claim
\[
  \mathbb E[A_h(J)\mid\mathcal F_s]\to
         \mathbb E[([M^1,M^2]_d-[M^1,M^2]_s)\mid\mathcal F_s]
                                                                   \tag{5}
\]
in second norm. Work first with the observed left field fixed. For \(s\le t\le d\), define
\[
         K_s(t)=\operatorname{Cov}(M^1_t,M^2_t\mid\mathcal F_s).
\]
In the remaining trip this is the covariance of the predictions with a single common initial price and deterministic terminal prices. For almost every such initial price it is continuous down to \(s\), with \(K_s(s)=0\), by the martingale construction on the new trip. One can also use conditional expectation of the continuous martingale paths up to \(d\), by their maximal moment bounds.

For fixed \(t>s\), (1) of Paired gives
\[
                  \mathbb E[I_h(t)\mid\mathcal F_s]\to K_s'(t).
\]
There are two details here. First one normalizes the remaining trip by duration \(\tau=(1-s)/2\) to reach \([-1,1]\). The microscopic law after rescaling and shrinking is exactly \(D_h\). The units of \(b_{h/\tau}\) change by \(1/b_\tau\) and a physical-time derivative of the covariance acquires \(q_\tau^2/\tau=1/b_\tau\) relative to the normalized derivative. These factors match. Second the initial price from the exposed layer need not have compact support. Its count is finite. For any fixed interior range in the remaining trip truncate to the projected kinetic sublevels at height \(L\) in the two pairs, keeping the union on the common face. The uniform seminorm bound of Fixed prediction §4 gives an error tending to zero as \(L\to\infty\), uniformly in small relative \(h\), both for the normalized collisions and for centered differences of the covariances. The covariances themselves converge by ordinary kinetic confinement, convergence of moments and conditional Jensen. Thus the original covariance has continuous derivative on that interior interval and the stated limit passes from compact offers. In particular these assertions apply along every fixed sequence \(h\downarrow0\).

For dominated convergence in \(t\), when \(t-s\le2h\) use \(1/b_h\le C/b_{t-s}\) by the power bounds. The dominating function from (3) is integrable. The conditional limit of \(A_h(J)\) in (5) after taking conditional expectation is therefore \(K_s(d)-K_s(s)=K_s(d)\). This is the right side of (5) by the defining martingale product identity, since the martingales have fourth moments. The same domination and the moment bounds give second-norm convergence.

Fix the terminal time of the integral and partition into intervals \(J_j=[s_j,d_j]\) of mesh at most \(l\). The sum of
\[
                 A_h(J_j)-\mathbb E[A_h(J_j)\mid\mathcal F_{s_j}]
\]
has squared norm at most \(C q_l^2\) by orthogonality and (4). For the actual covariation increments the analogous sum tends to zero in second norm as \(l\downarrow0\). Indeed their sum of squares tends to zero almost surely by continuity and finite variation, and is bounded by the square of the total variation. The latter is integrable by the two individual quadratic variations and the maximal martingale moment inequalities. Apply (5) on the finite partition first, then take \(l\to0\). This proves convergence in second norm at each terminal time.

Use countably many terminal times and continuity to see that the bracket is nondecreasing. By monotonicity of both sides and continuity of the limiting process, convergence in probability is uniform in the terminal time, by considering finite grids. Uniform integrability in every finite order follows from §2 and the martingale moments. This gives (1) and the remaining part of (2).

## 4. Consequences

For \(k_*=\liminf_{h\downarrow0}\log q_h/\log h\), the covariation is Hölder of every order less than \(2k_*\) on compact interior intervals almost surely by (2). In the case of one trip the prediction itself is Hölder of every order less than \(k_*\), by the martingale moment inequalities and Kolmogorov's criterion. Neither statement gives the sharp regularity.

For a fixed finite set of outgoing prices one can read the entire matrix of covariations from the conditional position laws by (1), with the *same* deterministic factor \(c_h\). In particular for differences of two predictions one may use the signed difference of their conditional measures in the double integral by polarization. All these identities compare experiments in a single law. They do not prove that the factors \(c_h\) have a common power across all laws.
