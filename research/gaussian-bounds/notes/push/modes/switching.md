# A linear rate of switching in the Gaussian parameter

Use any directed law \(D\) in the compact family. Assume the continuum path and motion estimates in *Midpoints* and *Pairs*, including the twins estimate, and [Bundle](bundle.md) with its inputs. Write \(Z=D_{0,1}(0,0)\), \(\Gamma\) for the corresponding path and \(\nu_Z\) for the spectral measure of \(Z\) under the mass \(M\), retaining any mass at zero. Use \(q(1)=1\) and
\[
 c (u/t)^\rho\le q(u)/q(t)\le C(u/t)^\sigma,\qquad
           W(u)=\sqrt{u q(u)},\qquad 0<u\le t,\qquad 0<\sigma\le\rho<1/3 .
\]

**Theorem 1.** In the family of Bundle with parameter on the real line, let \(g(r)\) be the expected duration of disagreement of the paths for \(X_0\) and \(X_r\). There is \(0<K_D<\infty\) such that
\[
       g(r)=\int M(1-e^{-r^2M/2})\,d\nu_Z
              \sim K_D |r|\qquad(r\to0).
\]
In fact \(K_D=\sup_{r>0}g(r)/r\), bounded above and away from zero uniformly in the family. Consequently
\[
            \nu_Z\{M>x\}\sim \tfrac13\sqrt{2/\pi}\,K_D\,x^{-3/2}.
                                                                        \tag{1}
\]
In particular the point cost is in \(\operatorname{dom}M^a\) exactly for \(0\le a<3/4\) among nonnegative powers. The parameter here is the Euclidean displacement. The mass semigroup parameter for this pair is \(r^2/2\).

The upper bound uses two facts. A competitor separated from the winner on an interval of length \(l\) is rare to first order in the slack, with a constant depending on \(l\) but no logarithm of the slack. And in a finite Gaussian rotation the allowed slack over such an interval can be estimated using only the ordinary path and a Gaussian process independent of that path, at one of the two ends of the rotation.

## 1. A relative path comparison on one block

Write \(L_l=1+|\log l|\). Fix dyadic \(0<l\le1\) and a deterministic interval \(B=[a,b]\subset[0,1]\) of length between \(l\) and \(4l\). Let \(E(B,u)\) denote the event that there exists a competitor between the prescribed endpoints of the unit trip, agreeing with \(\Gamma\) off some interval \(J\subset B\) of length in \([l,2l]\), disjoint from \(\Gamma\) in the interior of \(J\), with action at most \(Z+u\). Equivalently a replacement segment has to pay at most \(u\) in excess of the winning segment.

**Lemma 2.** For each \(\epsilon>0\), uniformly for \(u>0\),
\[
                   \mathbf P(E(B,u))\le C_\epsilon l^{-\epsilon}\, u/q(l).                \tag{2}
\]

Here is a useful exact averaging operation. For \(a<t<b\), a signed coordinate vector \(e\), and any real \(z\), consider the mark
\[
       A(\gamma)= e\cdot\left(\gamma(t)
                   -\frac{b-t}{b-a}\gamma(a)-\frac{t-a}{b-a}\gamma(b)\right).
\]
Set \(s_l=q(l)/W(l)\), and let \(U_z\) be the spatial triangular shift supported in \(B\), zero at its ends, with value \(z (t-a)(b-t)e/(b-a)\) at \(t\). Translating each of the four time layers cut by \(a,t,b\) by its corresponding affine frame preserves the law of the whole field. In the original field the shifted action, in the coordinates \(\gamma\) with the appropriate sign convention for the shift, is
\[
               \mathcal A_D(\gamma)+ z A(\gamma)
                     + \frac{z^2}2\,\frac{(t-a)(b-t)}{b-a}.               \tag{3}
\]
Indeed on each linear piece this is just the change of kinetic cost. The two paths when compared undergo the same translation at every time. In particular disjointness and differences of position are unchanged.

Put \(m(z)=\inf_\gamma(\mathcal A_D(\gamma)+z A(\gamma))\) for the full point trip. This is concave. We need the bound
\[
          \Big\|\sup_{|z|\le 2s_l}\sup_{\gamma_z}|A(\gamma_z)|\Big\|_2
                                \le C W(l)L_l^C,                         \tag{4}
\]
where \(\gamma_z\) ranges over the minimizers. Indeed by monotonicity of slopes use just a minimizer at each of \(z=\pm3s_l\). At either fixed parameter its location is that of an ordinary geodesic translated by at most \(C W(l)\), by (3). The motion on a deterministic interval of length at most \(4l\) has \(L^2\) norm at most \(C W(l)L_l^C\) by the usual simultaneous motion estimate.


It suffices to treat \(u\le q(l)\). Sort witnesses into dyadic bins \(\delta=1,1/2,1/4,\ldots\) for the largest separation on \(B\) divided by \(W(l)\), with range \([\delta,2\delta)\) except that the first bin has no upper cutoff. Also take bins \(H=1,2,4,\ldots\) for one plus the \(1/2\)-Hölder seminorm of the position difference on \(B\), in units \(l,W(l)\), with range \([H,2H)\). These quantities are invariant under (3). At a time on a fixed grid of at most \(C(H/\delta)^2\) interior times the difference has a signed component at least \(\delta W(l)/4\). Indeed the difference vanishes at the two ends of \(B\), and we can use grid step \(c l(\delta/H)^2\) with small fixed \(c\). There are four choices of the signed coordinate. For any one such test use its mark \(A\). The marks of the competitor and the optimizer differ by this signed component, since the endpoints on \(B\) coincide.

We give details of the uniform exceptional set used with the averaging operation. For each fixed \(t,e\) as above, all the witnesses in the specified bins after pulling back by (3), for any \(|z|\le s_l\), require an event \(E_*\) in the original field with
\[
  \begin{split}
       \mathbf P(E_*)&\le C_N L_l^{C_N} H^{-N},\\
       \mathbf P(E_*)&\le C_{\eta,N}\delta^N
                   \quad\text{if } \delta\le c_0 l^\eta .                 \tag{5}
  \end{split}
\]
Here \(\eta>0\) is arbitrary, \(c_0\) a sufficiently small fixed constant, and \(N\) arbitrary. The event and bounds can be used uniformly in \(0<u\le q(l)\).

Indeed use the simultaneous correction bounds in the ordinary unit interval and in \(B\) expressed in its own units. They cost a random factor with uniformly bounded moments of every order times a fixed logarithmic power of the position aperture. We claim that all paths within \(q(l)\) of the modified minimum for any \(|z|\le s_l\) have uniformly bounded global position by such a random factor, and that on \(B\), after subtracting their own chord and using \(l,W(l),q(l)\) units, they have \(1/2\)-Hölder seminorm and upper action bounded by \(Y L_l^C\), for \(Y\) with uniformly bounded moments of every order. The upper action here and below is computed with the kinetic frame compensation.

To see the global bound, partition at \(a,t,b\) and a point of maximal position. For the kinetic sum \(K\), the absolute added price is at most \(C s_l\sqrt{lK}\le K/2+C q(l)\). The corrections cost a random factor times a logarithmic power of the maximal position. The ordinary zero-to-zero winner is an upper trial, with its added price bounded by a random factor by the same calculation using its kinetic sum and the ordinary correction bound. Since \(K\) controls the squared maximal position, the asserted bound follows. Now compare in \(B\) to its ordinary minimizing chord-endpoint path, keeping the exterior. In \(B\)-units the tilt coefficient is bounded. The excess kinetic sum over the chord, at the cuts \(t\), a point of maximal chord deviation, and any further two cuts, is therefore bounded by \(Y L_l^C\). In detail the added price is again bounded by half the excess kinetic sum plus a constant. The ordinary trial at these endpoints has chord deviation bounded by \(Y L_l^C\) in these units by the ordinary correction bound. The aperture contributes only a power of \(L_l\) and the random factor, by the global bound. This proves the claimed modulus and action bounds and the first estimate in (5).

For the second, except at probability \(O_{\eta,N}(\delta^N)\), we can take all the factors in these position, modulus and upper action bounds to be at most a fixed power of \(1+|\log\delta|\), allowing the power to depend on \(N,\eta\). Here use the original stretched exponential tails of the correction factors, which persist through the polynomial estimates just given, and \(L_l\le C_\eta(1+|\log\delta|)\). The global chord endpoints of the two paths on \(B\) agree. Round them to a grid of step \(W(l)\) and subtract the resulting common affine frame. There are polynomially many frame choices in \(\delta^{-1}\) since \(l^{-1}\) is polynomially bounded in that variable. Inside \(J\) there is one of a bounded list of fixed closed slots of length comparable to \(l\), strictly interior to \(J\), on which the two paths are disjoint. After the frame change the positions and upper actions on this slot are bounded by a power of \(1+|\log\delta|\) in slot units, using the lower correction bounds on the two omitted pieces of \(B\). Their uniform distance in those units is \(O(\delta)\). The twins bound with arbitrary power, summed over the frames and slots, proves the second estimate of (5). In particular the failure bounds are for the existence of the paths for any of the stated parameters, without conditioning on a near tie.

To estimate each grid test use invariance under (3) and average \(z\) uniformly on \([-s_l,s_l]\). Write \(\Delta=\delta W(l)/4\). A witness at parameter \(z\) with the signed mark of the optimizer greater by at least \(\Delta\) than the competing mark implies
\[
                    m'(z)-m'(z+2u/\Delta)\ge\Delta/2
\]
where the slopes exist. Indeed the competitor is an upper trial at the new parameter. We can choose the sign in the grid tests accordingly. If \(2u/\Delta\le s_l\), the length of the set of these parameters is at most \(C u/\Delta^2\) times the slope oscillation on \([-2s_l,2s_l]\), by monotonicity and integration. By (4), Cauchy–Schwarz and (5) the averaged probability is at most
\[
          C\,\frac{u}{q(l)} L_l^C\,\delta^{-2}\mathbf P(E_*)^{1/2}.     \tag{6}
\]
If \(2u/\Delta>s_l\), (6) follows directly from \(\mathbf P(E_*)\) by increasing the constant. The events and integrals can be taken measurable in the completions by projection from path space, or by keeping compact bounds and closed interior slots of positive separation first.

Multiply (6) by \(C(H/\delta)^2\). Sum first over \(H\), using the first estimate of (5) to a fixed sufficiently high order on one half of its probability factor. In the range \(\delta\le c_0 l^\eta\) use the second estimate to arbitrary order on the other half. In the remaining range the sum of \(\delta^{-4}\) is \(O_\eta(l^{-4\eta})\). Choosing \(4\eta<\epsilon\) and absorbing logarithms proves (2). \(\square\)


## 2. A finite rotation of the conditional Gaussian input

Take \(F\) of law \(D\), and independent standard Gaussian processes \(W,V\) on \(\mathcal H_F\) conditionally on \(F\). Use \(G=B_{1/2}(F,W)\). For a measurable orthonormal frame given \(F\), rotate the first \(n\) coordinates by \(0<\theta<1\):
\[
       W'_{n}=\cos\theta\,W_n+\sin\theta\,V_n,\qquad
       V'_{n}=-\sin\theta\,W_n+\cos\theta\,V_n .
\]
Leave the remaining coordinates unchanged in \(W',V'\), and let \(G'=B_{1/2}(F,W')\). Write \(\Gamma,\Gamma'\) for the corresponding optimizing paths. They are unique almost surely. By Bundle, Theorem 5, the two fields have the same finite-action paths and the action change on every path is the graph potential \(W'_n-W_n\). Indeed conditional on \(F,W\), this displacement has a density in the indicated finite-dimensional space, so Fubini gives the simultaneous identity even though the displacement is random. Both geodesics have graph indicators \(p,p'\) in the space of \(F\), by Bundle, Theorem 3.

We prove the bound
\[
      \limsup_{\theta\downarrow0}\frac1\theta
                 \mathbf E |\{t:\Gamma(t)\ne\Gamma'(t)\}|\le C,          \tag{7}
\]
uniform in the choice of finite dimension in the sense that \(C\) is independent of \(n\). Discard the event
\[
                     \theta(\|W_n\|+\|W'_n\|)>1
\]
at probability \(o_n(\theta)\) as \(\theta\downarrow0\) for each fixed \(n\).

The disagreement set is open and each component \(J\) has coinciding path positions at the ends. Sort the lengths into dyadic bins \([l,2l)\). Use at most \(C/l\) fixed blocks of length between \(l\) and \(4l\) covering all intervals of this size in the sense that each interval is contained in at least one block. For such a block put
\[
 Y_B=l^{-1/2}\sup_{I\subset B}|V_n(p\mathbf1_I)|,\qquad
 Y'_B=l^{-1/2}\sup_{I\subset B}|V'_n(p'\mathbf1_I)| ,
\]
where the supremum is over subintervals and the subscript \(n\) indicates evaluation on the first \(n\) coordinates. Then
\[
     \mathbf P(Y_B>y\mid F,W)\le C e^{-cy^2},\qquad
     \mathbf P(Y'_B>y\mid F,W')\le C e^{-cy^2} .                         \tag{8}
\]
Indeed the full Gaussian process on the consecutive prefixes of \(B\) for the fixed graph \(p\) is a Brownian motion. Projection onto the first \(n\) coordinates is conditional expectation given them. Apply conditional Jensen to the exponential of a small multiple of the squared supremum over rational intervals in units of \(l\), then use the Brownian maximum bound. Continuity in the cuts and the identical argument for the rotated pair give (8).

For a component \(J\subset B\) the two replacements, putting the other path into \(J\) and keeping the outside unchanged, have nonnegative slacks in their respective fields. By the action identity their sum is
\[
                       (W'_n-W_n)((p-p')\mathbf1_J).
\]
On the retained event it is at most \(C\theta\sqrt l(1+Y_B+Y'_B)\). Indeed for the first indicator expand the displacement as \((\cos\theta-1)W_n+\sin\theta V_n\). For the second use \((1-\cos\theta)W'_n+\sin\theta V'_n\). Use \(\|p\mathbf1_J\|=\|p'\mathbf1_J\|=\sqrt{|J|}\). Additivity and the two meetings justify these replacements even at random cuts.

Choose the larger of \(1+Y_B,1+Y'_B\) and put it in a dyadic bin \([y,2y)\), \(y\ge1\). If the former is larger, the event \(E(B,C\theta\sqrt l\,y)\) of §1 occurs in \(G\), and \(1+Y_B\ge y\). If the latter is larger the corresponding assertions hold in \(G'\). In either case (8) applies given the field used for its own near-competitor event. By (2) and summation over \(y\), the probability on the retained event of such a component in the block is at most
\[
                         C_\epsilon\theta\,l^{1/2-\epsilon}/q(l).
\]
The total length of these components in one block is at most \(4l\). Summing over the blocks and the scales proves (7) since \(\epsilon<1/2-\rho\) is allowed. No error per scale from the discarded event is needed, since the total time is at most one.

## 3. The limiting slope

For fixed \(n\), the two conditional Gaussian inputs at angular distance \(\theta\) can be joined by successive rotations of angle \(\theta/m\) using the same two coordinate vectors. Each adjacent pair has the law of §2 at that smaller angle. The triangle inequality for the time of disagreement and (7) therefore give the upper bound \(C\theta\) at every \(0<\theta<1\), now uniform in \(n\). As \(n\to\infty\), \(G'\) converges in probability on compact cost observations to the field obtained by the full rotation. For example approximate any fixed observation in conditional \(L^2\), integrated also in \(F\), by one depending on \(F\) and finitely many Gaussian coordinates. The two rotated inputs agree on those coordinates for all large \(n\) and have identical conditional marginal laws. The same argument applies to the path in uniform topology by bounded approximation of a measurable map to a separable space. The time of disagreement is lower semicontinuous in uniform topology. The bound thus passes to the limit. By Bundle the two parameter points of the full rotation are at distance \(r=2\sin(\theta/2)\). We obtain \(g(r)\le C r\) near zero.

By the Euclidean family, \(g\) is even and subadditive on the real line. The integral formula follows from *Overlap* and \(\int M\,d\nu_Z=1\). For fixed \(R>0\), partition \(R\) into an integral number of steps of size \(r\) and a remainder less than \(r\). Thus
\(\liminf_{r\downarrow0}g(r)/r\ge g(R)/R\), giving the asserted limit and supremum. Positivity is immediate from the integral. It is uniform, for example by taking \(R=1\), since \(\nu_Z((0,\infty))\le\operatorname{Var}Z=1\) and hence \(\int_{M\ge1/2}M\,d\nu_Z\ge1/2\).

Finally put \(d\mu=M\,d\nu_Z\). The limit gives
\[
       \sqrt x\int(1-e^{-sM/x})\,d\mu\longrightarrow K_D\sqrt{2s}
                                                    \qquad(s>0).
\]
For clarity, the finite measures on the compactification \([0,\infty]\) obtained by mapping \(M\mapsto y=M/x\) and weighting by \(\sqrt x(1-e^{-M/x})\) converge weakly to
\[
                    \frac{K_D}{\sqrt{2\pi}}(1-e^{-y})y^{-3/2}\,dy .
\]
Indeed the displayed limits, differenced at consecutive integers including zero, give convergence of all the moments in \(e^{-y}\), including the total mass. The proposed density has those values by a one-dimensional integration by parts. Polynomials in \(e^{-y}\) are dense on that compactification. Test now against \(\mathbf1_{\{y>1\}}/[y(1-e^{-y})]\), with the zero extension below one. This yields (1), and the domain statement follows by integrating the tail. \(\square\)


## 4. The path along a parameter line

For two paths put \(d(\gamma,\pi)=|\{t:\gamma(t)\ne\pi(t)\}|\), identifying versions equal almost everywhere. For each fixed \(s\) with \(1/2+\rho<s<1\) one has the stronger bound
\[
                        \mathbf E d(\Gamma_0,\Gamma_r)^s
                                   \le C_s |r| .                          \tag{9}
\]
Indeed in §2 use that in any one block there are at most four components in the length bin \([l,2l)\). The \(s\)-power of the total length is at most the sum of those powers over components. Thus in (7) the summed bound becomes
\[
                  C_\epsilon\sum_l l^{s-1/2-\epsilon}/q(l)<\infty .
\]
On the discarded event the \(s\)-power is still at most one. Since \(d^s\) is a metric, the angular argument and passage to the limit work unchanged.

At every fixed time \(t\) one has also
\[
             \mathbf P(\Gamma_0(t)\ne\Gamma_r(t))\le C |r| .             \tag{10}
\]
At each \(l\) take just one block containing every allowable component of that length bin through \(t\), for instance \([t-2l,t+2l]\cap[0,1]\). The same summable bound as (7) applies. Inequality of positions at \(t\) is open in uniform topology, so (10) follows as before.

**Corollary 3.** There is a version of the parameter process \((\Gamma_r)_{r\in\mathbb R}\) in the metric \(d\) with right continuity and left limits, and on every bounded interval
\[
           \mathbf E\sum_{a<r\le b}d(\Gamma_{r-},\Gamma_r)^s
                            \le C_s(b-a)
                   \qquad(1/2+\rho<s<1).
\]
Its variation in \(d\) consists entirely of jumps, with
\[
             \mathbf E\sum_{a<r\le b}d(\Gamma_{r-},\Gamma_r)
                               =(b-a)K_D.                                \tag{11}
\]
For every fixed \(t\) the position process separately has a version constant between locally finitely many jumps.


Indeed along refining dyadic grids the variations in \(d^s\) are nondecreasing and their expectations are bounded by (9) times interval length by stationarity. On the countable grids the process therefore has finite variation locally almost surely and admits left and right limits everywhere. Completeness here is elementary. A sequence Cauchy in \(d\) has a subsequence eventually constant at almost every time by summable successive distances, giving a measurable limiting function up to null sets. One can equivalently identify paths with their graph indicators in \(\mathcal H_{X_0}\) on the countable grids by Bundle, with squared norm distance \(2d\). Use right limits for the version. It agrees at each preassigned parameter almost surely by (9). The same variation bound holds on arbitrary fixed intervals by applying the grid argument from their endpoints and using the version. Take a countable sequence of \(s\)'s decreasing to \(1/2+\rho\) if desired.

For clarity a path of finite variation in \(d^s\), \(s<1\), has no continuous part of the variation in \(d\). On any refining sequence of partitions of vanishing mesh, increments of \(d\)-size at most \(\eta\) contribute at most \(\eta^{1-s}\) times the variation in \(d^s\). Larger increments can accumulate only at jumps of size at least \(\eta\) by the left and right limits. There are finitely many such jumps, and the sums along the partitions then give just the sum of jump sizes on letting \(\eta\downarrow0\). The limit is the variation by right continuity, using nested grids including the two endpoints. The expected grid sums tend to the right side of (11) by Theorem 1, giving (11) by monotone convergence. For a fixed time instead, (10) gives finite local variation in the discrete metric by the same argument. This proves the final assertion. \(\square\)
