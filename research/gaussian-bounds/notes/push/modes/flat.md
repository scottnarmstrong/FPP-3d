# An explicit extreme-level calibration for free endpoints

The main step is a long tilted trip whose starting and ending sites can both range anywhere in a large square. We use *Wedges* (the point Laplace asymptotic, cell and tree bounds and real contraction) and its inputs, and [Quantiles](../lower/equality/quantiles.tex), Theorem A. All estimates are uniform over the normalized laws.

## 1. Long trips in a square

Write $F$ for a directed law, $p$ for its pressure and $I$ for the dual negative rate. For $\lambda>0$ define
\[
 K_T(x,y)=\exp(-\lambda F_{0,T}(x,y)-Tp(\lambda)),\quad
 G_T(u)=\int\mathbf E\sup_x u(x)K_T(x,y)\,dy .
\]
Let $\delta_0$ denote the indicator of the singleton $\{0\}$. By *Wedges*, Theorem A, the point amplitude $\mathfrak a_F(\lambda)$ satisfies
\[
      T\mathbf E K_T(0,0)=\mathfrak a_F(\lambda)+O(e^{-cT}),
 \qquad G_T(\delta_0)\longrightarrow
              \frac{2\pi}{\lambda}\mathfrak a_F(\lambda).
\]
Throughout the long-trip argument $\lambda$ can vary in a fixed compact subinterval of $(0,\infty)$. Write $C_L=[-L/2,L/2]^2$ for the square of side $L$. Put
\[
 R_\lambda(C_L)=\lim_{T\to\infty}
                \frac{G_T(\mathbf1_{C_L})}{G_T(\delta_0)},
 \qquad
 \rho_F(\lambda)=\lim_{L\to\infty} L^{-2} R_\lambda(C_L).
\]
Both limits exist, and $c\le\rho_F(\lambda)\le C$. We give the estimates and uniformity below.

**Theorem 1.** Suppose $T\to\infty$ and
\[
           L/\sqrt T\longrightarrow\infty,\qquad
           L\le T^{C_0}
\]
with any fixed $C_0$. Write $U_{T,L}=\max_{x,y\in C_L}(-F_{0,T}(x,y))$ and
\[
                P_F(\lambda)=\frac{2\pi}{\lambda}
                               \mathfrak a_F(\lambda)\rho_F(\lambda)^2.
\]
Then
\[
           L^{-2}\mathbf E e^{\lambda U_{T,L}-Tp(\lambda)}
                         =P_F(\lambda)+o(1).                         \tag{1}
\]
For $v$ varying in a compact subinterval of $(0,\infty)$ and $\lambda=I'(v)$,
\[
       \mathbf P(U_{T,L}>Tv)
          =(1+o(1))\,
           \frac{L^2 P_F(\lambda)}
                {\lambda\sqrt{2\pi T p''(\lambda)}} e^{-T I(v)} .     \tag{2}
\]
The coefficient $P_F$ is jointly continuous and bounded above and below by positive constants over compact tilt intervals.

## 2. Integrating a relative translation

For bounded nonnegative profiles $u,v$ of compact support set
\[
       G_T^v(u)=\int\mathbf E\sup_{x,y}
                              u(x)v(y-z)K_T(x,y)\,dz.
\]
Thus $G_T^{\delta_0}=G_T$. Reversal and spatial translation give $G_T^v(u)=G_T^u(v)$ by changing $z$ to $-z$. We use continuous profiles, singleton indicators and closed square indicators. Write $H(u)$ for the sum of the suprema on unit grid cells, $B(u)$ for the squared sum of the square roots of these suprema as in *Wedges*.
We recall the needed implication of the contraction in *Wedges*, §4. For continuous inputs and the point indicator, $G_T(u)\asymp H(u)$ for $T\ge1$. For normalized inputs $H(u)=1$ on this domain (extended to the profile space there), their operator
\[
  Q_{t,s} f(u)=
     \mathbf E\left[\frac{G_t(K_su)}{G_{t+s}(u)}
        f\left(\frac{K_su}{H(K_su)}\right)\right],
  \quad K_su(y)=\sup_x u(x)K_s(x,y)
\]
contracts a distance seminorm by a fixed factor $<1$ for $s$ a sufficiently large fixed step, uniformly in $t\ge1$. We only need that the distance dominates $c\min(1,H(u-u'))$ and is bounded above by $C(1+B(u)+B(u'))^{1/2}$, both from the definition there and $H(u-u')\le W(u,u')^2$ in their determinant notation. The seminorm applies to functions invariant under integer translations of continuous inputs.

Apply this result to
\[
                       f_t(u)=G_t^v(u)/G_t(u).
\]
For $t\ge1$ it is bounded with seminorm at most $C H(v)$. Indeed the cell bound of *Wedges*, §2, gives
\[
      G_t^v(u)\le C H(u)H(v),\qquad
      |G_t^v(u)-G_t^v(u')|\le C H(u-u')H(v).
\]
For the first inequality cover the two endpoint sets by unit cells after the relative translation. For each fixed pair of labels the integrated weight is bounded by the integral of $C t^{-1}e^{-c|i-j-z|^2/t}$, hence bounded. The second follows by subadditivity. These bounds extend to the stated profile space by exhaustion.
Translation invariance follows by changing the integration variable. The composition rule gives $f_{t+s}=Q_{t,s}f_t$. Iterating proves, now for unnormalized $u$,
\[
   \left|\frac{G_T^v(u)}{G_T(u)}
                  -\frac{G_T(v)}{G_T(\delta_0)}\right|
       \le C e^{-cT} H(v)(1+B(u)/H(u))^{1/2}.                         \tag{3}
\]
Here we used $G_T^v(\delta_0)=G_T(v)$. The same contraction applied to $G_{t+b}(u)/G_t(u)$ gives the identical bound with $H(v)$ replaced by one and the comparison value at $\delta_0$ equal to $G_{T+b}(\delta_0)/G_T(\delta_0)$, uniformly in $b\ge0$. This last ratio differs from one by $O(e^{-cT})$. Consequently $G_T(u)$ has a limit, with error at most $C e^{-cT}H(u)(1+B(u)/H(u))^{1/2}$.

For $u$ the indicator of a closed square of side $L\ge1$, pass from continuous functions decreasing to it with support in the unit enlargement. The bounds $H(u)\asymp L^2$, $B(u)\le C L^4$ hold also for these approximations. Continuity of kernels on compacts and the integrable majorants above pass all inequalities (including the Cauchy bound) to the indicator. Thus $R_\lambda(C_L)$ exists, is comparable to $L^2$, and for $L,M\ge1$
\[
 G_T^{\mathbf1_{C_M}}(\mathbf1_{C_L})
    =\frac{2\pi}{\lambda}\mathfrak a_F(\lambda)
                            R_\lambda(C_L)R_\lambda(C_M)
              +O\big(e^{-cT}(1+L+M)^C\big).                           \tag{4}
\]
## 3. Large squares

The limit defining $\rho_F$ satisfies
\[
           |R_\lambda(C_L)-L^2\rho_F(\lambda)|\le C L
                                     \qquad(L\ge1).                   \tag{5}
\]
To see this, tile an $nL$ square by $n^2$ squares of side $L$. In $G_T$ the maximum over these squares is at most the sum, and the difference is bounded by the sum of geometric means over unordered pairs. For starts in two unit cells $i,j$ and common end $y$, the integral in $y$ of the mean geometric mean of the two maximum weights is at most $C e^{-c|i-j|}$. This is the tree estimate of *Wedges*, §2, by time reversal and summing the end cells, as in its lower estimate for $G_T$. For each tile cover its starts by grid cells touching it. The sum of this bound from its cells to all the cells of other tiles is $O(L)$. Indeed a cell appears a bounded number of times, and cells at distance $r$ from the boundary pay $O(e^{-c' r})$ after summing across it. Dividing by $G_T(\delta_0)$ and taking limits gives
\[
      \left|\frac{R_\lambda(C_{nL})}{(nL)^2}
                         -\frac{R_\lambda(C_L)}{L^2}\right|\le C/L .
\]
Monotonicity between consecutive multiples, followed by $L\to\infty$, proves convergence and (5).

For fixed $T,L$, $G_T(\mathbf1_{C_L})$ is continuous in the tilt and in the law. On bounded windows use compact convergence of the fields and uniform integrability from the cell bound at a larger tilt. Outside use its Gaussian displacement bound. By the uniform limit estimates this gives the claimed continuity of $\rho_F$ and likewise of $\mathfrak a_F$ using a point test.
Take $M=L^2$ in (4). On translations for which $z+C_M$ contains $C_L$, of area $(M-L)^2$, replacing the end constraint by $C_L$ changes the expected maximum by at most
\[
                        C L(1+\sqrt T).
\]
Indeed bound the error by summing the cell estimate $C T^{-1}e^{-c|i-j|^2/T}$ for starts in $C_L$ and ends outside it. A start cell at depth $r$ from the boundary costs at most $C e^{-c' r^2/T}$, summing over at most $C L$ cells per unit depth. For the other translations, the expected maximum is at most
\[
        C L^2 \exp(-c\,\operatorname{dist}(C_L,z+C_M)^2/T).
\]
This follows by the same sum for starts in $C_L$, allowing all ends at distance at least the displayed distance from that square. The integral of this bound over the other translations is $O(L^2(M L+M\sqrt T+T))$. Since the expectation for $C_L$ at both ends is at most $C L^2$, we obtain
\[
    \frac{G_T^{\mathbf1_{C_M}}(\mathbf1_{C_L})}{L^2 M^2}
         =L^{-2}\mathbf E e^{\lambda U_{T,L}-Tp(\lambda)}+o(1).
\]
Equations (4) and (5) prove (1).

## 4. Local probabilities from Gaussian quantiles

We give details of passing from the positive real Laplace asymptotic to (2). The key point is a uniform quadratic lower bound on the distributional second derivative of the logarithm of a tilted tail in central limit units. This allows a local limit without any Fourier decay estimate for the free minimum.
Abbreviate $U=U_{T,L}$ and put $v=p'(\lambda)$. With
\[
           r(x)=Tv+x\sqrt T,\qquad
           f_T(x)=\frac{\lambda\sqrt T e^{\lambda r(x)}
                              \mathbf P(U>r(x))}
                              {\mathbf E e^{\lambda U}},
\]
$f_T$ is a probability density. Indeed choose $U$ under the exponential bias, subtract an independent exponential variable of rate $\lambda$, then center at $Tv$ and divide by $\sqrt T$. Conditioning on the biased variable gives this density. Along any sequence with $p''(\lambda)\to s^2$, the densities converge weakly to the centered Gaussian of variance $s^2$. To see this take real moment generating functions at a fixed argument $z$, using (1) at $\lambda$ and $\lambda+z/\sqrt T$. Uniform continuity of $P_F$ on compact tilt intervals and Taylor expansion of $p$ give the limit $e^{s^2 z^2/2}$. Here $p''$ is uniformly positive and bounded and the third derivatives are uniformly bounded on these intervals by *Wedges*.

For $r$ in $[c_0T,C_1 T]$, with $c_0>0$ small and $C_1$ large fixed, we have
\[
            e^{-C T}\le\mathbf P(U>r)\le e^{-c T}.
\]
For the lower bound use a point and the point estimate at $C_1+1$. For the upper use the tilted moment at a sufficiently small fixed positive argument, since $p(\theta)/\theta$ tends to zero uniformly and $L$ is at most polynomial. The latter pressure bound also follows by rescaling to tilt one and using the growth exponents. Thus
\[
            g(r)=\Phi^{-1}(\mathbf P(U\le r))\asymp\sqrt T,
\]
and $g$ is increasing and concave on this interval by Quantiles on this range, where the saving exceeds the median.
On every fixed compact $x$ interval, $x\mapsto g(r(x))$ is therefore uniformly Lipschitz for large $T$, using a secant from $c_0T$ with $c_0$ well below the range of $v$. The function $\Psi(y)=\log(1-\Phi(y))$ is decreasing with $\Psi''(y)\ge-1$. Indeed $\Psi(y)+y^2/2$ is the logarithm of the Laplace integral of the standard Gaussian density over $[0,\infty)$ at $-y$. Consequently
\[
           \log f_T(x)+C x^2
\]
is convex on the fixed compact interval with a uniform $C$. At a convex combination, first use concavity of $g$ and monotonicity of $\Psi$, then the lower second derivative bound and the Lipschitz bound, and finally add the linear tilt. In particular $f_T(x)e^{C x^2}$ itself is convex there. These nonnegative functions have bounded integrals there, hence are bounded and equicontinuous in the interior on each smaller compact interval by convexity. The weak convergence identifies their only possible local uniform limit. Taking $x=0$ gives
\[
             f_T(0)=(2\pi p''(\lambda))^{-1/2}+o(1)
\]
uniformly by subsequences. Combining this with (1) proves (2). $\square$

The final argument also applies to the single point case starting from the real point Laplace convergence and pressure regularity, if Quantiles is available. The exponential accuracy in the moment asymptotic is not needed for this implication.
