# Tests for equality of the fluctuation indices

The [bounds in the README](../../README.md#current-fluctuation-bounds) concern ratios between arbitrary large distances in the smooth Gaussian model. Equality of the two indices would imply convergence of the logarithmic exponent. It remains open. The tests below use the directed limit assumptions stated in the linked manuscripts.

## Measuring a decrease on smaller scales

[A rate at a typical decrease](markrate.pdf) ([source](markrate.tex)) gives a quantitative form of the local law in *The lengths of the constant intervals*. On a winning path $X$ from the first of two starts, let $\mu$ measure the decrease of the second arrival price minus the first. Theorem 1 bounds the total variation error of the observation on a fixed box in $h,W_h,q_h$ units, centered at a time sampled by $\mu$, by $C M^C h^\delta/\mathbb E\mu(J)$ for offers in a ball of radius $M$ and positive expected mass on the central half $J$. Integrating a centered bounded test against $\mu$ on the same path gives an error of order $C_p M^{C_p}h^{\delta_p}$ in every finite $L^p$. The proof uses a comparison of martingale predictions, spatial conditioning and two disjoint arrivals. Corollary 7 gives the rates for a nonlinear function of small increments and its derivative under a change of mass unit. The estimates are conditional on the continuum inputs in Section 1. Whether a change of the law can accumulate a logarithmic response across these scales remains open.

## Sums with and without overlap

[Sums of overlapping observations](windowsums.pdf) ([source](windowsums.tex)) extends the two path results below to arbitrary square-integrable Borel observations of the whole random field during the measured interval, rooted at the winning path. Suppose $S_T$ reads the interval $[0,T+l]$ with a fixed overlap $l\ge 0$, adds on shifting the origin to each cut and satisfies $\liminf_{T\to\infty}\mathrm{Var}(S_T)/T=0$. Theorem 1 gives, in the stationary law,

$$
S_T-\mathbb E S_T=b\,(Z(T)-Z(0))+B\circ\theta_T-B.
$$

Here $\theta_T$ translates time by $T$ and moves the origin with the path. For $l=0$ the two end terms vanish, with no small-time hypothesis. For $l>0$ the end variable $B$ can be read on any enlargement of $[0,l]$ and has finite second moment if some $S_s$ has a moment above two. For a centered bounded measurement $H$ integrated on sliding unit windows, the integral lies between $-\mathrm{ess\,sup}\,H$ and $-\mathrm{ess\,inf}\,H$ for all durations. Section 6 gives a uniform lower variance bound at exact scaling for symmetric observations with bounded $p$-norm, $p>2$, whose coefficient through a fixed time dimension below one stays away from zero. The proof is conditional on the estimates listed there. Representing the response of the law by such measurements remains open.

## Additive observations on a geodesic

[Additive observations on a geodesic](additiverecords.pdf) ([source](additiverecords.tex)) treats a Borel function $A(I)$ of the position and cost increments over the interval $I$ in the stationary law along the geodesic. Suppose it is square integrable, adds at deterministic cuts and is small in probability at a power rate for short intervals. Theorem 1 proves, without exact scaling, that if $\liminf_{T\to\infty}\mathrm{Var}(A([0,T]))/T=0$, then for some constants $c,b$,

$$
A(I)=c|I|+b\,\Delta_I Z
$$

almost surely at each interval, where $Z$ is the running cost. For position alone or a reading unchanged by a change of velocity, $b=0$. The proof uses the continuum estimates listed in the note, some outside the public collection. A further consequence at exact scaling is that the only nonzero additive reading with a scaling exponent between zero and one half is a multiple of cost. This excludes a logarithmic scaling term in such a pair of readings. A response of the law of expected minima need not come with any additive reading. That implication remains open.

With the spectral and correlation inputs in Section 6, there is also a dichotomy for the integral of a measurable observation over sliding unit windows. At exact scaling, for observations with all finite moments and invariant under velocity changes, orthogonal maps and reversal, the variance is at least linear in the duration or grows more slowly than every positive power. In the latter case all coefficients at time dimensions below one vanish.

## Local observations with sublinear variance

[Local observations with sublinear variance](localvariance.pdf) ([source](localvariance.tex)) takes a continuous function of increments of the position and cost in a sliding unit interval, of at most polynomial growth. Its integral over a time interval of length $T$ has variance at least $cT$ for large $T$ unless, on **all continuous paths**, the integral is a constant rate times $T$, plus a linear combination of the position and cost increments and the difference of two evaluations of a single end function. The lower bound even holds in expectation for the conditional variance given the field and the record outside separated intervals of length six. For sums on a unit grid the only exceptions are affine functions of the endpoint increment.

At exact scaling, in the stationary law, the variances of the linear position and cost terms grow as $T^{1+k}$ and $T^{2k}$. Thus only the latter can have unbounded sublinear variance. At time dimension $1-k$, a pair of bounded continuous position observations representing the cost response and a proposed Jordan vector has positive definite Gaussian covariance per unit time. This rules out explaining the proposed logarithmic term by a second such local integral with sublinear variance. It leaves the existence of the Jordan vector open. The scalar replacement, changes of measure and spectral estimates used here are manuscript inputs, some outside the public collection.

## The Brownian bridge at a growing number of knots

[The Brownian bridge at a growing number of knots](knotlaw.pdf) ([source](knotlaw.tex)) weights a trip of duration $T$ by $e^{-\lambda Z}$, where $Z$ is the minimum cost from zero to zero. At $m-1$ interior knots of an equal grid, subtract the piecewise linear interpolation of the winning positions from the whole field and the path. Conditional on these centered data, compare the positions with a planar Brownian bridge of variance rate $1/\lambda$. For fixed law and fixed positive tilt, Theorem 1 gives the mean total variation distance as

$$
 1-\exp(-\alpha r)+o(\min(1,r)),\qquad r=(m-1)\sqrt{m/T}
$$

with $0\lt \alpha\lt\infty$. The bounds by positive constants on the coefficient hold also when the normalized law varies. Given the centered data, the positions have the bridge distribution restricted to the set preserving the winning path. Replacing them by an independent bridge can cause a local change of winner at each knot. At bounded $r$ the number of such obstructions has a Poisson approximation. The proof uses a second grid shifted away from the observations to separate the competing paths near the knots from the random prices produced by the bridge.

With duration one and a large tilt $\theta$, Corollary 2 gives the critical power $1/(3k)$ of $\theta$ if the standard deviation at small times is $q_h=h^{k+o(1)}$. Equality of the critical powers for the two extremal laws is open. The argument is conditional on the inputs in Section 1, including [mixing](notes/push/lower/equality/mixing.pdf) and [midpoint counts](accessible.pdf).

## Counting paths with bounded excess cost

[How many paths have bounded excess cost?](sublevels.pdf) ([source](sublevels.tex)) concerns the whole set of paths between two fixed sites at times zero and one with action within a fixed positive allowance of optimal. For each of three distances take the logarithm of the largest number of these paths pairwise farther apart than $r$. Theorem 1 proves almost sure estimates for a single field, simultaneously for all the endpoints and allowances. With $q_h$ the axial standard deviation and $W_h=\sqrt{h q_h}$, the logarithmic count at each resolution below is $h^{o(1)}/W_h$.

| Distance | Resolution |
| --- | --- |
| Maximum separation | $W_h$ |
| Mean separation | $h$ |
| Total time of disagreement | $h/W_h$ |

If $q_h=h^{k+o(1)}$, the entropy exponents in these three distances are $1$, $(1+k)/2$ and $(1+k)/(1-k)$ respectively. The agreement in uniform distance holds throughout the family. Either of the other two comparisons for the stationary extremal pair would prove existence.

The upper bound uses changes of moving frame to control how many independent choices a path can make with a given allowance. For the lower bound, a linear price on a midpoint displacement makes the winner jump. Near a jump a different path is cheap, and this change can be confined to a short interval. The tests on two disjoint windows give a second moment bound.

## The sign of a change in the weaker field

[The cost of the weaker steps](weaksteps.pdf) ([source](weaksteps.tex)) identifies the next term in the [alternating grid experiment](alternategrid.pdf). Here the fields must be **independent** given the laws. Keep the odd steps fixed and change the cost unit of the even field $B$ by a factor $L>1$, changing its space unit by $\sqrt L$. Write $C_n(L)$ for the minimum cost from zero to zero in $2n$ steps of length $h=1/(2n)$. Write $m_B(h)$ for the mean cost from zero to zero in one step of the original even field.

If $q_B(h)/q_A(h)\to0$, then for each fixed $L>1$, almost surely,

$$
 C_n(L)-C_n(1)\sim (L-1)n\,m_B(h)>0.
$$

In fact at relative cost scale $\delta$, replacing the even field by the kinetic cost lowers the expected minimum by $n\delta(\mu_B+O(\delta^\chi))$ in odd cost units, with $\mu_B$ the even field's normalized point mean and $\chi>0$ uniform in the trip length. Proposition 3 bounds the number of near minimizers available to optimize this correction. The proof uses independent translations of the odd kernels and the [finite sets of possible destinations](terminalsites.pdf).

For the stationary extremal pair with unequal indices, the positive difference has size $n^{1-\kappa_++o(1)}$ even though both costs have absolute size $n^{1-\kappa_-+o(1)}$. If the indices agree and $L$ is sufficiently large, the difference is negative on infinitely many dyadic grids. Thus a positive probability of a nonpositive difference infinitely often for **any one** fixed $L>1$ would prove existence. This sign question remains open.

## Alternating two fields on a fixed grid

[Alternating two directed fields on a fixed grid](alternategrid.pdf) ([source](alternategrid.tex)) uses each field for half the steps. Sample the stationary lower and upper extremal laws $A,B$ independently in units with $q_A(1)=q_B(1)=1$. Given the laws, use any coupling of their fields $F,G$. Divide $[0,1]$ into $2n$ equal steps, use $F$ at odd steps and $G$ at even steps, and write $Z_n(F,G)$ for the minimum cost from zero to zero. A change of units $G^L(x,y)=L G(x/\sqrt L,y/\sqrt L)$ preserves the kinetic cost. Section 6 gives, almost surely,

$$
\lim_{L\to\infty}\liminf_{j\to\infty}
\frac{Z_{2^j}(F,G^L)}{1+|Z_{2^j}(F,G)|}
=
\begin{cases}
 -1&\text{if }\kappa_- \lt \kappa_+,\\
 -\infty&\text{if }\kappa_-=\kappa_+.
\end{cases}
$$

For unequal indices the leading term for each fixed $L$ is $-n q_A(h)v(A^{[h]})$, with $h=1/(2n)$ and $v$ continuous and bounded away from zero. The speed $v$ comes from inserting a deterministic kinetic step between successive kernels of the first law. Local finiteness of the [possible destinations](terminalsites.pdf) makes this insertion strictly profitable. Equality would give infinitely many returns to comparable scales by recurrence of the log ratio, so that a sufficiently large $L$ reverses which field dominates on those grids. A positive probability of an inner limit inferior below $-1$ for any fixed $L>1$ would settle existence. The test is conditional on the directed limit estimates and its outcome remains open.

## Changing the law during the trip

[The price of changing the law on a long trip](switchcost.pdf) ([source](switchcost.tex)) compares two directed laws directly. Choose units so each has pressure one at tilt one. A traveler starts at zero and ends anywhere after $n$ unit steps. Before each step choose which law to use, seeing all earlier steps. Pay the minimum travel cost $Z_n$ after the fields have been sampled. Require the initial and final law to be the first law. For $m_n\to\infty$ with $m_n/n\to0$, allowing at most $m_n$ changes gives

$$
 \log\sup\mathbb E e^{-Z_n} = n+\gamma m_n+o(m_n).
$$

The same $\gamma$ works with any fixed minimum length of stay. It is the least charge per change that prevents any gain in pressure. Theorem 1 computes it as half the range of the log ratio of two [predictions](harmonic.pdf) on finite starting price lists. A change at a favorable ratio produces a gain, and under the weighted dynamics each law eventually visits both ends of this range.

**Different small-time indices force $\gamma>0$.** Equality of the predictions would give a common random price function on a plane. Its spatial Hölder exponent recovers the index by [the terminal site bound](terminalsites.pdf). In particular an upper bound $n+o(\sqrt n)$ with at most $\lfloor\sqrt n\rfloor$ changes on a positive proportion of extremal pairs would prove existence. Such a bound remains open.

## Uniform recovery from one field

[Uniform agreement over lists of long trips](strongtail.pdf) ([source](strongtail.tex)) sharpens the probability estimate below to $\exp(-\exp(cL_b))$. The argument uses a determinant bound on the conditional covariance of many path displacements. Only a few directions can have very large variance. Recording those directions once suffices to test a whole family of paths.

Consequently, in one ordinary observation almost surely, at tilt one,

$$
 \frac{-\log R(F)}{L_b}\longrightarrow1
 \quad\text{uniformly for }(1+\eta)L_b\le\log T\le b^p
$$

for any fixed $p,\eta>0$ along integer noise levels and integer durations. We may include integer start times and endpoints bounded in norm by $\exp(b^p)$. One can choose the trip from this list after seeing the field. This gives the limit for each extremal law below with $\log b$ in the denominator, even uniformly for $b^3\le\log T\le b^{10}$. To prove existence we still need to compare the two laws.

## Sharp agreement in a single observation

[Agreement in one observation on an arbitrarily long trip](ordinary.pdf) ([source](ordinary.tex)) gives the leading logarithm of agreement conditional on one observed field $F$. For a point trip of duration $T$, draw two hidden fields independently given $F$ at noise level $b$, favoring a fast trip in each. Let $R(F)$ be the conditional probability of exact agreement at a uniform time. At tilt one put $L_b=4\pi/Q_D(2b)$. For any fixed $\eta,\epsilon>0$, some $\xi>0$ works uniformly for large $b$ and $\log T\ge(1+\eta)L_b$ in

$$
 \mathbb P\big\{R(F)\notin[e^{-(1+\epsilon)L_b},e^{-(1-\epsilon)L_b}]\big\}
 \le e^{-\xi L_b}.
$$

The proof estimates what an observer can detect from signals of many paths in one set of Gaussian coordinates. Short displacements use resampling and long displacements use a covariance determinant. Section 8 reuses the same ordinary observation at $b=e^n$ and $T=\lceil \exp(b^3)\rceil$. Almost surely, $\log\log(1/R(F))/n$ tends to $3\kappa_\pm/(1-2\kappa_\pm)$ under the respective stationary extremal laws. The question is whether these two rates agree.

## Mean agreement for arbitrarily long trips

[Localizing a path from outside an interval](longmean.pdf) ([source](longmean.tex)) fixes one noise level $b$ and uses an ordinary observation of the whole trip. Given that observation, sample two hidden fields independently with a fast trip favored in each by tilt one. Let $R$ be the probability of exact agreement at a uniform time, including the average over the observed field. For $L_b=4\pi/Q_D(2b)$ and each fixed $\eta>0$ the result is

$$
 -\log R=(1+o(1))L_b\qquad (b\to\infty,\ \log T\ge(1+\eta)L_b).
$$

There is no upper restriction on $T$. Sections 2–5 bound the effect of replacing a piece of the observation using the probability that the paths agree there. The critical estimate in Section 3 locates the optimizer at the two ends of a short time interval using the actual field outside it. A test with prescribed Gaussian densities then gives the lower bound on $R$.

Taking $T=\lceil\exp(b^3)\rceil$ recovers $3\kappa_\pm/(1-2\kappa_\pm)$ as the power of $-\log R$ at each stationary extremal law. Equality of those two powers remains open.

## Distinguishing two destinations

[Distinguishing two destinations](destination.pdf) ([source](destination.tex)) uses one fair coin. Given the coin, tilt the field by the exponential of minus the cost of the trip to the chosen destination. Observe a noisy copy of the field at level $b$ and guess the coin.

For separation $d\le C\sqrt T$, put $s=\log(1+d^2)/L_b$ with $L_b=4\pi/Q_D(2b)$. The optimal success probability at tilt one equals

$$
 \Psi(s)+o(1),\qquad \Psi(s)=
 \begin{cases}
 \Phi(\sqrt{-\log(1-s)/2}) & 0\le s<1,\\
 1 & s\ge1 ,
 \end{cases}
$$

where $\Phi$ is the standard normal distribution function. The error tends to zero as $b,T\to\infty$ with no upper restriction on $T$. When the trip is sufficiently long, even access to the true earlier field adds asymptotically no advantage over seeing just the noisy end in Section 5.

Under either stationary extremal law take $T=\lceil \exp(b^3)\rceil$ and $d=\exp(b^u/2)$. The probability tends to $1/2$ below $u=3\kappa_\pm/(1-2\kappa_\pm)$ and to one above it, for $0<u<3$. The curve has a common shape across laws. Showing that the two transition locations agree would prove existence.

## A conditional Brownian limit

[A fast path given one noisy observation](given.pdf) ([source](given.tex)) gives a functional central limit theorem below the contact threshold, where $\limsup a^3 Q_D(2b)\log T/(4\pi)<1$. Observe the entire noisy field, and draw a field given this observation with density proportional to $\exp(-aZ_T)$ for a point trip. The conditional law of the position divided by $\sqrt T$ tends to a planar Brownian bridge of variance rate $1/a$. Jointly, the centered accumulated cost divided by $\sqrt T$ tends to independent Brownian motion of variance rate $p''_D(a)$. The likelihood of the observation can still have a nonconstant lognormal limit.

Section 2 controls the effect of the observed middle even with arbitrary compact endpoint prices. Section 4 permits different small changes of tilt on successive parts of one trip. Section 7 uses the limit to locate the last point where an ordinary ray follows the fast path. Comparing the thresholds across the two extremal laws remains open.

## Whole trip at one fixed noise level

[Agreement after observing the whole trip](through.pdf) ([source](through.tex)) treats a prescribed destination and one ordinary field. At noise level $b$, draw two paths independently given the observation of the full field, biasing toward fast trips. Write $B$ for their conditional mean duration of exact agreement and $\tau=Q_D(2b)\log T/(4\pi)$ at tilt one.

Theorem 1 gives $\mathbb P(bB\le u\tau)\le C u+C/(\log T)^2$ for all large $b,T$ and $0<u\le1$. The proof bounds the conditional variance of path increments by a change of moving frame. It then uses the tests in [Predicting arrivals](reveal.pdf) at each dyadic distance from the starting point. When $\tau\to1$ this determines the leading logarithm of $B/T$. Above the threshold, the [single observation estimate](ordinary.pdf) now determines the leading logarithm of $B/T$.

Section 5 gives an experiment using only matches at uniformly sampled times. Fix $b=e^n$. For increasing grid values of $s$ take $T=\lceil \exp(b^s)\rceil$ and count matches in $\lceil b T\rceil$ independent trials given the field. The first $s$ at which the count reaches $e^{\sqrt n}$ converges almost surely to $3\kappa_\pm/(1-2\kappa_\pm)$ under the corresponding extremal law. This supplies one test of equality, with very large sample sizes.

## Predicting arrivals at a fixed noise level

[Predicting arrivals](reveal.pdf) ([source](reveal.tex)) uses one fixed noise level $b$. At time $j$ predict the exponential weight of the fastest arrival in each unit square, observing the noisy field only through that time. Draw two squares independently with probabilities proportional to these predictions. Let $U$ be the chance they match, averaged over integer cuts $0\le j<T$.

At tilt one, as $b\to\infty$ with $\log T\ge(1+\eta)4\pi/Q_D(2b)$ for fixed $\eta>0$, the result is

$$
\log(1/U)=(1+o(1))\frac{4\pi}{Q_D(2b)}
$$

with high probability. The same formula holds for agreement of two fast paths at a uniform time in the last observed unit. Theorems 1 and 5 treat free and prescribed destinations, respectively. For a prescribed destination the predictions include the remaining kinetic cost.

At $b=e^n$ and $T=\lceil\exp(b^3)\rceil$, the almost sure limit of $\log\log(1/U)/n$ is $3\kappa_\pm/(1-2\kappa_\pm)$ at typical laws of the two extremal distributions. Proving those limits coincide remains open. This test leaves the future beyond the current observation unknown. The experiment below observes the field for the full duration at a randomized noise level.

## Waiting for two paths to agree

[An agreement test across the contact threshold](crossing.pdf) ([source](crossing.tex)) starts with an ordinary field. At a noise level chosen uniformly between $b$ and $2b$, sample two paths conditionally with a bias toward fast trips. Record one bit telling whether they agree at a uniform time. The first step in Section 1 specifies how much noise the observations share.

At tilt one, let $Q_D$ be the [strength of the interior noise](interior.pdf) in law $D$. When $\log T$ exceeds $4\pi/Q_D(2b)$ by a fixed proportion, the conditional probability of a positive answer is $\exp(-(1+o(1))4\pi/Q_D(2b))$ with high probability. Theorem 1 also treats the transition and the range below it.

Set $b=e^n$ and $T=\lceil\exp(b^3)\rceil$. Keep the initial field fixed and repeat until the first agreement. For a typical law in either extremal distribution the trial count $N_n$ satisfies

$$
\lim_{n\to\infty}\frac{\log\log N_n}{n}
=\frac{3\kappa_\pm}{1-2\kappa_\pm}
\qquad\text{almost surely}.
$$

Unequal exponents would therefore give mutually singular distributions for this sequence of counts. The trip durations and trial counts in the test are very large. It gives a theoretical criterion for existence.

## A finite list of trips of one duration

[Comparing two laws at one duration](sensitivity.pdf) ([source](sensitivity.tex)) uses trips lasting one unit of time. A test offers finitely many starting and ending sites with charges and a fixed alternative to making the trip. Write $V(P)$ for the expected minimum in law $A$ minus that in law $B$. Fix the cost unit in each law by setting its pressure at tilt one equal to one. Theorem 1 gives a fixed scale factor $T>1$ and a **finite** list of rational tests $\mathcal P$. Put

$$
L(A,B)=\min\left(\max_{P\in\mathcal P} V(P)_+,\,\max_{P\in\mathcal P}(-V(P))_+\right).
$$

If all tests favor one law, $L=0$ and the distance between the laws decreases by a fixed factor on rescaling by $T$. Writing $A_j,B_j$ for the extremal laws after rescaling by $T^j$, the proof gives

$$
\kappa_+-\kappa_-\le C\liminf_{n\to\infty}
\frac1n\sum_{j=0}^{n-1} L(A_j,B_j).
$$

If the indices differ, both signs must occur with size comparable to the distance on a positive fraction of scales. The fraction has a lower bound independent of the size of the difference of indices. Section 7 also gives a normalization using finite price tests alone. The argument proves existence of a list by compactness. Finding one explicitly and controlling the average remain open.

The proof uses the [distance on expected minima](secants.pdf). The pressure comparison integrates a change of one layer against [incoming profiles](tilted.pdf) from opposite laws and uses [support of the profiles](harmonic.pdf) to get strict inequalities.

## A test at one site

[The winning region between two distant observations](disks.pdf) ([source](disks.tex)) considers the same competition of incoming profiles as the [curvature test](#a-curvature-test-for-comparing-two-laws) below. Condition on the same profile winning at the origin at times zero and $N$. At an intermediate fraction of that time, in units of $\sqrt N$, its winning region converges in finite observations to a possibly empty disk. Independent Brownian bridges determine the center and the signed radius.

Two probabilities at the origin suffice. With $\lambda$ the tilt, define $\theta$ by the limiting probability $2^{-\theta}$ that the final winner beats an independent copy of the competition. Put $x=\log(\lambda\theta)$, so $\gamma_D(x)=\theta$. Write $m_D(x)$ for the limiting conditional probability that this profile also wins halfway through.

* For a typical law $D$ from either extremal distribution, the average of $2/(1-2m_D(x))^2-1$ over $[0,T]$ tends to $1/\kappa_\pm$ for the corresponding sign.
* Using just $\gamma_D$, put a point at zero and independent Poisson points of intensity one on $(0,T)$. A point $x$ covers $[x,x-\log\gamma_D(x)]$. The probability $C_D(0,T)$ of complete coverage has exponential rate $1/\kappa_\pm$.

For $D,E$ typical of the upper and lower extremal distributions, respectively, Theorem 2 gives the comparison

$$
\frac1{\kappa_-}-\frac1{\kappa_+}
=\lim_{T\to\infty}\frac1T\log\frac{C_D(0,T)}{C_E(0,T)}
\le K\liminf_{T\to\infty}\frac1T\int_0^T(\gamma_E(x)-\gamma_D(x))_+\,dx .
$$

At exact scaling with exponent $1/r$, the ratio is $r^{-1/(r-1)}$. Equality of the rates for the two extremal laws is open.

## A curvature test for comparing two laws

[A change of curvature in the probability of a common winner](storms.pdf) ([source](storms.tex)) uses a collection of independently evolving [incoming profiles](sides.pdf) at tilt $\lambda$, with initial price levels from a Poisson process of intensity $\lambda e^{\lambda l}\,dl$. The [tilted profile construction](entropy.pdf) makes their minimum stationary after adding a common linear drift.

Look at the probability that the **same profile wins** at $(0,0)$ and $(t,tve)$ for a unit vector $e$. Its exponential decay rate $L_\lambda(v)$ has exactly one downward jump in its second derivative, at $v_\lambda$. Read

$$
 b_\lambda=L'_\lambda(v_\lambda)/v_\lambda,\qquad
 \beta_D(\log b_\lambda)=b_\lambda/\lambda.
$$

Theorem 2 recovers the pressure of $D$ up to a constant from this function. The recovery uses a walk on the log scale. Knowledge on $[x-R,x+R]$ suffices for the log pressure ratio from $e^x$ to $e^{x+1}$ with error at most $C e^{-cR}$.

Take $D$ from the upper extremal law and $E$ from the lower one. Then for a uniform $C$,

$$
 0\le \frac{1}{\kappa_-}-\frac{1}{\kappa_+}
 \le C\liminf_{T\to\infty}\frac1T\int_0^T
               (\beta_E(x)-\beta_D(x))_+\,dx .
$$

At exact scaling with exponent $1/r$, the ratio is constant and solves $(r+1-\beta)\beta^r+(1-\beta)^{r+1}=1$. For instance $r=3$ gives $2/3$. Proving the one-sided comparison of the two ratio functions, or comparing the survival probabilities in Section 6, remains open.

## Measuring the pressure on one fast trip

[Nearby directions along one fast trip](turns.pdf) ([source](turns.tex)) gives a test at a single tilt $\lambda>0$. Weight a long trip by the exponential of $-\lambda$ times its cost. At the critical speed, record the fraction of the trip that each ray from the start follows. The speed can be estimated from the trip itself.

For example, use $N$ units of time and look at directions $1/\sqrt{\log N}$ radians apart. The fraction of pairs on a regular angular grid whose two departure fractions differ by at most $\exp(-\sqrt{\log N})$ tends in probability to

$$
 S_D(\lambda)=\exp(-a_D(\lambda)/\pi),\qquad
 a_D(\lambda)^2=\frac{2p'_D(\lambda)}{2p'_D(\lambda)+\lambda p''_D(\lambda)}.
$$

Here $p_D$ is the limiting log moment per unit time for the negative cost. The number of starting angles can grow at any rate. Theorem 2 gives the joint law for a fixed number of consecutive comparisons. The negative logarithms of the differences, divided by $\sqrt{\log N}$, converge to independent exponentials of rate $a_D(\lambda)/\pi$.

At exact scaling of index $k$, the squared coefficient is $2k/(1+k)$. In general the extreme averages of $2/a_D(e^s)^2-1$ over $0\le s\le L$ converge as $L\to\infty$ to $1/\kappa_+$ and $1/\kappa_-$. Proving a common frequency at $\lambda=1$ for every normalized limit law would suffice for equality.

## A test at one quarter

[The covariance increase averaged over velocities](shells.pdf) ([source](shells.tex)) proves that for a sufficiently large fixed $\lambda$, the covariance rate $H_D$ below has

$$
 m_D(t)=\int_{\mathbb R^2}\big(H_D(\lambda t,v)-H_D(t,v)\big)\,dv
 \asymp q_t^4/t.
$$

The integral converges absolutely even when the two terms diverge separately. Two separated times in the time spectrum constrain both the relative position and velocity. This controls the total variation. The lower bound comes from marking one time and using the probability that two trips meet there.

At exact scaling of index $k$, the velocity integral for a doubling is a positive constant times $t^{4k-1}$. In general the extreme stationary averages of $\log_2(m_D(2)/m_D(1))$ are $4\kappa_--1$ and $4\kappa_+-1$. A uniform negative upper bound on the averages would improve the upper threshold to $1/4$. Their sign and equality remain open.

## A strict increase for every choice of directions

[Covariance rates for a trip seen from its midpoint](rates.pdf) ([source](rates.tex)) compares long trips in two directions. Give the trips the same random field over an interval of length $t$ and independent fields elsewhere. Integrate their cost covariance over relative position and average over the location of that interval. In the limit of long trips, the derivative $H_D(t,v)$ in $t$ depends on the velocity difference $v$. The same quantity measures how often two trips arrive close together at the end of the common interval.

For any $b>a\ge 0$ and any nonzero compactly supported signed measure $\mu$ on velocities,

$$
 \iint \big(H_D(b,v-w)-H_D(a,v-w)\big)\,\mu(dv)\mu(dw)>0 .
$$

This includes the difference of two distinct directions. The proof tests the costs by lowering them on two small, separated time intervals. A large first discount draws paths into a disk where many can use the second discount. For a single direction $H_D(t,0)=q_t^3 H_{D_t}(1,0)$. Thus the extreme stationary averages of $\log_2(H_D(2,0)/H_D(1,0))$ are $3\kappa_-$ and $3\kappa_+$. Strict increase gives positivity of both averages. The unresolved step is to show they agree.

## A variance derivative from starting positions

[The variance of a growing layer forecast](varianceclock.pdf) ([source](varianceclock.tex)) follows the entire prediction process as the observed final layer grows. For a terminal price smoother than the random arrival cost, the limit in units of $q_h W_h$ is Brownian after a deterministic change of time and multiplication by the $L^2$ norm of the density of the winning location. The time change $V_D(t)$ at the limiting layer law $D$ satisfies

$$
 V_D(t)=tq_t^3 d(D_t)^2,\qquad V_D'(t)=q_t^3 a(D_t).
$$

Both $a$ and $d$ are continuous and bounded above and away from zero. The derivative can be measured by counting close pairs of **starting points** of trips with free destinations and independently translated stationary initial prices. After dividing the count at duration two by that at duration one and shrinking the observation radius, the ratio tends to $V_D'(2)/V_D'(1)$. The extreme stationary averages of the base-two logarithm of this ratio are $3\kappa_-$ and $3\kappa_+$. Equality of those averages remains open.

## A test using three expected costs

[Two choices for a short part of a trip](twolayers.pdf) ([source](twolayers.tex)) gives a formula for the relative difference between the indices. Use law $E$ outside a middle interval of length $h$ on a trip from zero to zero in time two. Allow both crossing locations to vary. Compare the expected cost when the middle interval costs $|x-y|^2/(2h)$, when it uses one independent layer of law $D$, and when we can pick the better of two such layers with the same exterior. Let $A_h$ be the first expected cost minus the second, and $B_h$ the second minus the third.

For $L=\log(1/h)$ and $\theta=1+L^{-1/2}$ the result is

$$
\lim_{h\downarrow 0}\sup_{D,E}
\frac{(\log 2)(\theta A_h-A_{\theta h})}{(\theta-1)L B_h}
=1-\frac{\kappa_-}{\kappa_+}.
$$

In particular **equality is equivalent to** $\sup_{D,E}(A_h)_+/B_h=o(L)$. The ratio stays bounded when the standard deviation inside is at most a fixed multiple of the one outside at duration $h$. In the opposite regime the [conditional Gumbel limit](notes/push/modes/soft.md) evaluates the gain from the second copy. Proving the sublogarithmic bound uniformly in that regime is still open.

## The limiting forecast for a smoother price

[A Gaussian limit for forecasts with smoother prices](white.pdf) ([source](white.tex)) describes one of the two orders in the unequal-index case. Hold the upper-law price $f$ fixed and reveal the last $h$ units of the lower law $D$. Write $\zeta_f$ for the conditional density of the winning location. The change $U_h(f)$ in the predicted minimum satisfies

$$
\frac{U_h(f)}{\sqrt{h q_D(h)^3}\,d(D_h)}
  \ \Longrightarrow\ N\!\left(0,\int_{\mathbb R^2}\zeta_f^2\right).
$$

The variance also converges. Here $d$ is a positive continuous function of the rescaled law defined using the [stationary minimum](viewpoint.pdf). Several different prices using the same final layer give a common spatial white noise integrated against their respective densities. The proof applies to any price with the specified growth bound and a strictly smoother spatial exponent than the arrival cost, including a zero price.

## Variance at a meeting of the two laws

[Forecast variance and the chance of a close pair](forecast.pdf) ([source](forecast.tex)) works on the plane. Reveal the first price from law $D$, then the last $h$ units of a second trip of law $E$. Let $V_{D,E}(h)$ be the mean square change of the predicted minimum. It is comparable to the point variance $q_E(h)^2$ times the chance of two independent completions ending within $\sqrt{h q_E(h)}$ of each other.

For $D=E$ the variance is of order $h$. If the stationary lower and upper laws $D,E$ have different indices, the two orders give

$$
V_{D,E}(h)=h^{2\kappa_++o(1)},\qquad V_{E,D}(h)=h^{1+3\kappa_-+o(1)}.
$$

The first variance per unit time would diverge and the second would vanish. Either a finite lower limit of the first rate or a positive upper limit of the second would prove equality. We do not have these estimates for different laws.

## Forecasting the minimum

[Atoms from short predictions](diagonal.pdf) ([source](diagonal.tex)) uses the same fixed square as the meeting site experiment below. At the stationary extremal laws, reveal the first price $f$ and predict $Z=\min(f+g)$. Let $U_h$ be the change in this forecast when one also sees just the last $h$ units of the second field. Let $v_h$ be the standard deviation of the analogous prediction of $g(0)$ from these last units. Almost surely,

$$
\lim_{N\to\infty}\frac1N\sum_{n=n_0}^N \frac{U_{2^{-n}}^2}{v_{2^{-n}}^2}
=\Pr(Y=Y'\mid f),
$$

where $Y,Y'$ are the winners with independent second fields. All expectations hold the two laws fixed. The same observations along a suitable subsequence determine every positive atomic mass of the conditional law of $Y$. The proof uses the common point estimate for long trips near a prescribed endpoint.

**Equality of the indices is equivalent to agreement of the limits for the two orders of revelation.** The limit with the upper law revealed first is zero. Vanishing in the other order remains open.

## A disk of rays

[How long a disk of rays follows a fast path](persistence.pdf) ([source](persistence.tex)) weights a trip of duration $N$ by the exponential of its saving at tilt $\lambda$, with a free endpoint. At the [critical speed](branch.pdf) $u=\sqrt{2p'(\lambda)}$ the probability that almost every ray of speed at most $u$ follows this trip through time $N-H$ is

$$
(H/N)^{\beta_D(\lambda)+o(1)}
$$

even for $H$ a sufficiently large power of $\log N$. Here $p$ is the fast pressure. The exponent is determined by the first Dirichlet eigenvalue on a spherical cap. Theorem 4 gives a formula for the [variance of an ordinary prediction](directions.pdf) in terms of these exponents over all tilts, and recovers both growth indices from the extreme averages in (5.2).

Under exact scaling with exponent $k$, the prediction averaged over a circle has bounded variance precisely when $\beta_D(1)<1$, equivalently $k<1/5$. Proving $\beta_D(1)>1$ throughout the compact family would give $\kappa_->1/5$. We have no such inequality or proof of equality of the two averages.

## Repeating a starting point

[Repeating the start of a fast trip](competition.pdf) ([source](competition.tex)) takes two independent fields of a single law in a square of area $e^T$. Optimize over all endpoints. Travel in the first field for time $T$, cross a deterministic interval of duration $e^{T/2}$ at quadratic cost, then travel in the second for time $T/2$. Redraw only the second field. Let $P_2$ be the probability that the two optimal starting points are within $e^{T/4}$ of one another.

Under the [free endpoint estimate](notes/push/modes/flat.md) and its inputs, the statistic $B_D=(\pi/6)\lim_{T\to\infty}T P_2^2$ exists for each law. **The smallest and largest averages of $B_D$ over distributions invariant under all changes of time scale are exactly $\kappa_-$ and $\kappa_+$.** It remains open whether they coincide. At an exactly scaling law of exponent $k$, replacing the final duration by $bT$ gives a positive limit $1-(2b)^k$ for $b<1/2$ and exponential decay for $b>1/2$. At $b=1/2$ the leading term comes from a rare first trip.

## Two independent profiles

[The cost of joining two fast trips](fastjoin.pdf) ([source](fastjoin.tex)) uses five Laplace transforms. Take the stationary extremal laws $D,E$ and independent profiles $f,g$ on the whole plane. At parameter $\lambda$, let $A_D,B_D$ be the transforms of $f(0),\min f$, and similarly for $E$. Use $Z_{DE}$ for the transform of $\min(f+g)$. All expectations condition on the two laws. Define

$$
J(\lambda)=\frac{2Z_{DE}}{\max(B_D A_E,B_E A_D)}-1.
$$

Almost surely $J$ is positive for large $\lambda$ and

$$
\lim_{\lambda\to\infty}\frac{-\log J(\lambda)}{\log\lambda}
=2(\alpha_+/\alpha_--1),\qquad \alpha_\pm=2\kappa_\pm/(1+\kappa_\pm).
$$

**Equality is equivalent to $J(2^n)$ failing to tend to zero.** For two copies of any one law, $J$ stays uniformly positive. The corresponding lower bound along a subsequence for the extremal pair is open.

[Changing the relative weight](switches.pdf) ([source](switches.tex)) gives a test on the fixed square $K=[-1,1]^2$. Take independent passage cost profiles $f,g$ from the lower and upper extremal laws sampled as in [Section 5](pinning.pdf). If $\kappa_-=\kappa_+$, the curve $\lambda\mapsto\min_{x\in K}(f(x)+\lambda g(x))$ is strictly concave with dense corners. If $\kappa_-<\kappa_+$, it has finitely many linear pieces on $[1,2]$. It would suffice to prove a positive chance of infinitely many corners there. The dense case is proved for two independent copies with the same law.

[Predicting the meeting site](oneface.pdf) ([source](oneface.tex)) gives a repeat experiment at the same pair of stationary extremal laws. Keep $f$ fixed and draw $g$ twice independently. Equality of the indices is equivalent to zero probability of exactly the same minimizer of $f+g$ on both draws. With different indices, the conditional distribution of the site given $f$ is purely atomic and the one given $g$ is absolutely continuous. With equal indices, both are singular and have no atoms.

[Recombining trips](recombine.pdf) ([source](recombine.tex)) shows that the conditional mutual information between the two profiles given their meeting site is finite if the indices differ and infinite if they agree. At finite resolution it is comparable, up to factors and an additive constant, to the expected number of jumps larger than that resolution when the weight runs from 1 to 2.

[A summability criterion for a common minimum](pinning.pdf) ([source](pinning.tex)) compares two independent passage cost profiles $f,g$ on a single plane. Draw the lower and upper extremal laws, respectively, from distributions invariant under a change of spatial scale as in Section 5. Let $Y$ minimize $f$. **Equality of the indices is equivalent to $Y$ failing to be a local minimum of $f+g$ with positive probability.** The proof gives a test at every scale. The positive probability remains to be proved.

## Translations and sets of destinations

[Translations aligning nearly cheapest destinations](alignments.pdf) ([source](alignments.tex)) gives a planar test. In two independent fields at the stationary extremal laws, let $A_\epsilon$ consist of the translations bringing two destinations into contact at some common time in $[1,2]$, with each trip within $\epsilon$ of its own least cost. Almost surely the area has exponent $\alpha_-/\alpha_+$ as $\epsilon\downarrow0$, where $\alpha_\pm=2\kappa_\pm/(1+\kappa_\pm)$. For two copies of the same law, the area is comparable with $\epsilon$. It would suffice to prove exponent one for the extremal pair.

[Times with several cheapest destinations](cheapest.pdf) ([source](cheapest.tex)) gives a geometric test for existence under the directed-limit assumptions. Start from one point and allow any destination. At the two extremal laws, the times with exactly four cheapest destinations have Hausdorff dimensions $1-3\kappa_-$ and $1-3\kappa_+$ in every open time interval. Showing that the dimensions agree would settle existence. This comparison remains open.

[Stationary prices](viewpoint.pdf) give the set of cheapest destinations visited on a time interval dimension $2/(1+\kappa_\pm)$ at the two extremal laws. A [martingale of destination weights](destinationmass.pdf) gives a common counting law. Per unit area, the mean number of sites that ever reach weight $a$ is $1/a$. Their median time to do so is $a^{1/(1+\kappa_\pm)+o(1)}$ as $a\to\infty$. The comparison of these times between laws remains open.

[Which sites can be made cheapest?](terminalsites.pdf) counts possible winners under all terminal prices with Lipschitz constant at most $L$. In a unit square at either extremal law the count is almost surely $L^{2(1+\kappa_\pm)/(1-\kappa_\pm)+o(1)}$. This includes all starting points for a fixed duration. [Hidden directions](angularmass.pdf) treats a random linear price.

## Velocities

[Arrival velocities](circulation.pdf) ([source](circulation.tex)) uses one number per dyadic scale in a directed limit. Take geodesics from a single root to a unit segment of destinations. Average the component of velocity along the segment over the final $h$ units of each trip and over the destinations. Under the manuscript inputs, including the [Gaussian representation](notes/push/modes/bundle.md), its standard deviation is comparable with $(q_h^3/h)^{1/4}$, where $q_h$ is the standard deviation of an axial passage time of duration $h$. At each extremal law the sequence of these averages almost surely determines the corresponding index. Proving overlap of the two sequence laws would give equality.

## A test for a stronger upper bound

[A common route after repeating one half of a trip](halfway.pdf) ([source](halfway.tex)) proves a sharp inequality for repeating a convex event invariant under interchange in a pair of Gaussian inputs. For trips under one directed law, condition two meeting sites to land in the same square of side $4W_h$ when one half is reused. Couple this to the experiment reusing the opposite half by driving both changes of measure with the same Brownian noise. If $q_h=h^{\kappa+o(1)}$, the probability of a route through the square within $q_h$ of optimal in both coupled trips is at most $h^{(7\kappa-2)/6+o(1)}$. A lower bound of $h^{o(1)}$ along a sequence would give $\kappa\le 2/7$. **That lower bound remains open.** See Section 3 for the auxiliary field and the order of the limits.
