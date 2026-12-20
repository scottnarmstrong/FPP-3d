# Track 223 · Predicting the winning square from the two sides of a cut

Round 19 · Three-dimensional first-passage percolation

**Status.** The strict bound $\kappa_+<1/4$ remains open. This manuscript gives structural results relative to the supplied foundation library. The main new estimate is a strict lower bound above one for the conditional winner dimensions on an interval of Rényi orders to the right of one. No explicit endpoint of that interval, numerical improvement on *Pulses*, or independent verification is claimed.

**Main result.** For the stationary conditional winner measure $\mu=\mu_{H_D}$ and also for a symmetric midpoint cut, the argument gives constants $\gamma,t_*>0$ such that, uniformly over normalized laws,
$$
 \mathbb E\sum_{Q\in\mathcal D_n}\mu(Q)^{1+t}
       \le C\,2^{-nt(1+\gamma)}
       \qquad(0<t\le t_*).
$$
Here $\mathcal D_n$ is the planar grid of side $2^{-n}$. Theorem 31 proves the bound. Theorem 27 also gives a lower local dimension strictly above one at almost every ordinary winner. At quarter contact the dimension at order two is at most $4/5$ in limsup. Thus the change of weighting from an ordinary winner to two winners in a common square would have to select an exponentially rare family of heavy cells. Theorem 32 quantifies this necessity.

**How the proof works.** Four independent arms give four pairings across a cut. At many scales two calibrated local decreases can dislodge one cross pairing while preserving both diagonal winners. Counting the distinguishable changes gives a power gain for four simultaneous wins. The resulting two-sided estimate transfers to a single arm by reflecting the layers close to the winning position. Two short fast crossings make the original and reflected optimizers agree at the cut, even after a finer resampling. A martingale argument controls the bias of observations that change sign on reflection. The last step amplifies the resulting probability bound by multiplying estimates on disjoint time slabs at fixed spatial centers.

**Quantitative tests.** The following are separate sufficient conditions, to be verified for every law. The precise probability and subsequence quantifiers are in the indicated statements.

| Observable | Sufficient at $1/4$ | Sufficient at $2/7$ | Statement |
|---|---:|---:|---|
| Limsup of annealed dimension at the indicated order | $\overline D_{9/5}\ge1$ | $\overline D_{5/3}\ge1$ | Corollary 33 |
| Limsup terminal cell entropy given the price, in bits per level | $\ge4/5$ | $\ge2/3$ | Theorem 32 |
| Limsup mean probability of three distinct children on the terminal ancestry | $\ge3/20$ | $\ge1/8$ | Theorem 17 |
| Liminf relative entropy from ordinary to terminal sampling per natural log of inverse width | $\le1/5$ | $\le1/3$ | Corollary 23 |
| Liminf relative entropy between the two point-arm collision weightings in the same units | $\le2/5$ | $\le2/3$ | Corollary 8 |

Sections 3–8 develop the finite-slab and four-pair estimates. Sections 9–11 give the direct geometric estimates under collision weighting. Sections 12–18 return to the slab method, with the reflection argument starting in §14. Section 19 lists the dependencies, counterchecks and unresolved steps.

## 1. The experiment and the input estimates

We seek a strict upper bound on the upper growth index $\kappa_+$ of the axial standard deviation. The index is the infimum of $\beta$ for which the standard deviation at $N$ divided by that at $n$ is at most $C_\beta(N/n)^\beta$ for all sufficiently large $N\ge n$. Use the fixed smooth isotropic Gaussian length model of *Pulses* A, normalized to time constant one, and its compact family $\mathcal R$ of normalized directed limits. Throughout, “unconditional” allows the indicated results of the companion manuscripts and earlier tracks. No convergence to a single scaling law is assumed.

For $D\in\mathcal R$ let
$$
 q(t)=\sqrt{\mathbb E[(D_{0,t}(0,0)-\mathbb E D_{0,t}(0,0))^2]},
 \qquad w(t)=\sqrt{tq(t)},\qquad b(t)=t/q(t)^2 .
$$
Here $q(1)=1$. By *Pulses* and *Braids*, for $t\ge u>0$,
$$
 c(t/u)^\sigma\le q(t)/q(u)\le C(t/u)^\rho,
 \qquad 0<\sigma\le\rho<1/3 .
 \tag{1}
$$
For $0<r\le1$ let $a(r)=q(t)$ at any hit $w(t)=r$. Different choices change estimates only by bounded factors, by (1). In units of duration $s$, write $q_s(u)=q(su)/q(s)$ and $w_s(u)=w(su)/w(s)$. The corresponding spatial and cost units are $w(s)$ and $q(s)$. All constants below may change from line to line. Unless additional dependence is indicated, bounds in normalized units are uniform in $D$ and the choice of these units.

Put $A(x)=D_{-1,0}(0,x)$ and $B(x)=D_{0,1}(x,0)$. These arms are independent with the same law, by independent layers and time reversal. Let $Y=Y(A,B)$ be the almost surely unique minimizer of $A+B$. For half-open dyadic squares of side $r=2^{-n}$ put
$$
 Q=Q_n(Y),\quad p_U(R)=\mathbb P(Y(U,B')\in R\mid U),\quad
 x_n=p_A(Q),\quad y_n=p_B(Q),\quad m_R=\mathbb P(Y\in R),
$$
where $B'$ is a fresh arm. Both $x_n,y_n$ are positive almost surely by conditioning, even for singular conditional measures. Define
$$
 P_n=\mathbb E x_n=\mathbb E y_n=\mathbb E\sum_R p_A(R)^2,
 \qquad L_n=\log(1/r)=n\log 2 .
$$
All logarithms are natural unless a base is displayed. The two inputs used first are
$$
 \max_R m_R\le C r^2,\qquad
 P_n\asymp r^2/a(r)^3.
 \tag{2}
$$
The first is *Midpoints* C. The second is Track 177 Theorem 10.1 (33) at the middle of a point trip of duration two, using the change of units of *Pulses*. In passing from a ball to a grid, at radius $r$ the two cells are equal or neighbors. Conditional independence and $2uv\le u^2+v^2$ cost at most nine. The converse uses radius $\sqrt2 r$ and (1). The stationary experiment has the same estimate for $P_n$ by Track 177 (34). The estimates in (2) compare the two experiments at the level of annealed collisions. We use exchangeability of the complete arms only for the point trip. In the stationary experiment $H_D$ is the causal zero-slope profile from *Rays* A, anchored at zero. Minimize $H_D(x)+D_{0,1}(x,0)$ and keep $H_D$ fixed for the second draw. The stationary winner and its fresh path have stretched exponential position tails by the profile and correction bounds as in Track 177 §9. We call either distribution of the winning point given the retained arm $\mu$.

Write $d(k)=(2-4k)/(1+k)$. For $0<k<1/3$ we use
$$
 \kappa_+<k\quad\Longleftrightarrow\quad
 \forall D\in\mathcal R,\quad \liminf_n e^{d(k)L_n}P_n=0 .
 \tag{3}
$$
Indeed in the forward direction (1) holds with $\rho<k$, giving $a(r)\ge c r^{2\rho/(1+\rho)}$ and a power saving. Otherwise there is a law with $q(2^{-j})\le2^{-jk}$ for all $j\ge1$ by the contact selection of Track 177 Corollary 17.2 (or Track 192 Corollary 2 with the same change of exponent). To see the selection, on the compact family iterate the change of units by $1/2$. If every law has a positive partial sum of $\log(2^k q(1/2))$, compactness gives a bounded waiting time and a uniform positive gain. Iteration and (1) give a uniform improvement of $k$ at small times, contradicting the *Pulses* upper extremizer. On the selected law $a(r)\le C r^{2k/(1+k)}$, so $P_n\ge c e^{-d(k)L_n}$ at every level. We call the simultaneous inequalities $q_D(2^{-j})\le2^{-jk}$ for all $j\ge1$ **$k$-contact**. Comparisons at arbitrary small times follow by (1) with a fixed multiplicative loss. This proves (3). In particular $d(1/4)=4/5$ and $d(2/7)=2/3$.

## 2. A strong asymmetry under conditioning on a collision

Define two laws on the **original pair** $(A,B)$ by
$$
 \frac{d\mathbb Q_n^A}{d\mathbb P}=\frac{x_n}{P_n},
 \qquad
 \frac{d\mathbb Q_n^B}{d\mathbb P}=\frac{y_n}{P_n}.
 \tag{4}
$$
The first conditions on a hit of $Q$ by $Y(A,B')$, then forgets $B'$. Its $(A,Q)$ marginal is precisely the squared-mass weighting in Track 211 Theorem 5 for this cut. The second reverses the roles. The two weightings live on the same pair with the same actual winning square.

### Theorem 1. Separation of the two collision laws

For every level $n$,
$$
 \mathbb E[x_n y_n]\le\sum_R m_R^2\le C r^2,\qquad
 \int\sqrt{d\mathbb Q_n^A\,d\mathbb Q_n^B}
 \le C^{1/2}r/P_n .
 \tag{5}
$$
In particular at $k$-contact with $k>1/5$, set $d=d(k)<1$. For every $\epsilon>0$, except on a set of $\mathbb Q_n^A$-probability at most $C_\epsilon e^{-\epsilon L_n}$,
$$
 x_n\ge e^{-(d+\epsilon)L_n},\qquad
 y_n\le e^{-(2-d-\epsilon)L_n},\qquad
 \log(x_n/y_n)\ge (2-2d-2\epsilon)L_n .
 \tag{6}
$$
The analogous reverse conclusions hold under $\mathbb Q_n^B$. The relative entropy satisfies
$$
 {\rm KL}(\mathbb Q_n^A\Vert\mathbb Q_n^B)
 \ge 2\log(P_n/r)-\log C .
 \tag{7}
$$
In particular the required separation rate in (6) at the quarter is $2/5$, and at $2/7$ it is $2/3$, up to the displayed slack.

**Proof.** Expand the expectation in (5) over $R$ and discard the indicator $Y(A,B)\in R$. The remaining factors $p_A(R),p_B(R)$ are independent with means $m_R$. This uses the two fresh arms separately. Cauchy–Schwarz proves the affinity estimate and Jensen applied to the square root of the reverse likelihood ratio proves (7), allowing infinite entropy. Under $\mathbb Q_n^A$ the means of $1/x_n$ and $y_n$ are respectively $1/P_n$ and at most $Cr^2/P_n$. Markov's inequality and the contact lower bound prove (6). $\square$

The product in (5) has a direct four-arm meaning. Three corners $(A,B),(A,B'),(A',B)$ of a rectangle of independent arms must all give the same cell. Discarding the first corner leaves two independent winners. This differs from a Shannon bound at an ordinary winner, as in Track 214 Theorem 3.1. The rare winners carrying most of the second moment must pass the test (6).


## 3. A test on a pair of finite slabs

The next step removes the conditioning on a collision at the preceding scale. We use independent pairs of time slabs at a **fixed** spatial location. The price for specifying a location will be paid once, at the end. The main requirements are an estimate relative to the probability of winning and control of the continuum of possible outer endpoints.

Let $s>t>0$, $t/s=8^{-m}$, with $m$ a large integer. Set
$$
 \delta=w(t)/w(s),\quad v=q(t)/q(s),\quad
 \ell=\log(1/\delta),\quad \beta=b(t)/b(s)=\delta^2/v^3 .
 \tag{8}
$$
In this section work in $s$ units, so the two faces have duration $1-8^{-m}$. Let $F(u,z),G(u,z)$ be independent cost sheets from an outer endpoint $u$ to the inner face at $z$, with the second reflected in time. Put $M=m^{C_1}$, $T=m^{C_2}$ with sufficiently large fixed exponents. At the origin test the event
$$
 E(F,G)=\left\{\exists u,u'\in\overline B(0,M):
 F(u,0)+G(u',0)\le
 \inf_z\{F(u,z)+G(u',z)\}+Tv\right\}.
 \tag{9}
$$
The infimum is over the plane. This glues the two slabs directly, deleting the middle. By continuity and uniform quadratic coercivity this is a measurable test. Write
$$
 f(F)=\mathbb P_G(E(F,G)),\qquad
 p=\mathbb E f,\qquad J=\mathbb E f^2 .
$$
For the test at a different center translate all coordinates together. The probabilities are unchanged. The functions and numbers depend on $D,s,m$. The test is symmetric in its two arguments.

### Theorem 2. Comparison with a free choice of both outer endpoints

For $C_1,C_2$ sufficiently large and any further fixed increases in them, for each $0<\eta<1$ there are $C,C_\eta<\infty$ such that, uniformly in $D,s$ and all large $m$,
$$
 m^{-C}\delta^2\le p\le m^C\delta^2,\qquad
 m^{-C}\delta^2\beta\le J\le e^{C_\eta m^\eta}\delta^2\beta .
 \tag{10}
$$
The exponent $C$ may change with the chosen powers. In particular the entire second moment in this finite experiment costs, to error $O_\eta(m^\eta)$ on the logarithmic scale, one area factor and one Track 177 collision factor. The probability $J$ uses two independent partners for the *same* sheet. They may choose different outer endpoints even on that sheet.

**Proof, first step. A relative near-minimum estimate.** In $s$ units let $A_0,C_0$ be columns from two fixed endpoints of norms at most $m^b$ for a fixed $b$, of a common duration in $[1/4,1]$. Use independent sheets. Write $Y_0$ for their winner. With the first column fixed and with the randomness in the second, for $|z|\le 2$ we have
$$
 \begin{split}
 &\mathbb P_{C_0}\{(A_0+C_0)(z)\le\inf(A_0+C_0)+Tv\}\\
 &\hspace{12mm}\le 2\mathbb P_{C_0}\{Y_0\in B(z,m^{b'}\delta)\}
                 +C_K e^{-K m}.
 \end{split}
 \tag{11}
$$
Here $K$ can be any prescribed constant, and $b'$ is sufficiently large. It suffices that $A_0$ is continuous and coercive with the column growth at infinity. Null sets for uniqueness can be discarded. The exponential error is absolute. The term in front of it is relative to the mass of a disk.

We give details since counting near minimizers by an absolute density bound would spoil (10). Use the last piece of $C_0$ next to the cut of duration $u=m^a8^{-m}$, writing $q_s,w_s$ for the functions in $s$ units. Set $R=m^j w_s(u)$. Except with probability $O_K(e^{-Km})$, all arms from $B(z,10R)$ to the specified endpoint have motion $<R/4$ on this piece and a bend on a fixed interior quarter in its units. This is the motion bound and simultaneous bend lemma of *Midpoints* §§2,5 with parameter $8^m$ and bend grid $\lceil m^2\rceil$. For the bend, include all intermediate endpoints within the motion bound and use time reversal as necessary. One may first impose the motion estimate on the fixed ball of radius four. The power $j$ can be fixed independently of $a$ since $8^{-m}\le u\le1/8$ for large $m$. In particular $R\le m^{b'}\delta/10$ with $b'$ enlarged after $a$.

Compare the best value $V$ starting exactly at $z$ with this piece confined to $\overline B(z,2R)$ to the best value $U$ starting outside $B(z,5R)$ with the piece avoiding $B(z,3R)$. Use the actual continuation prices, including $A_0$. Given the time exterior these problems use separated action data. A near minimum at $z$ with $Y_0$ outside $B(z,6R)$ on the motion event forces
$$
 U-Tv\le V\le U+Tv
$$
with $V$ regular. Indeed the distant winner realizes $U$ there. Apply the relative discount lemma of *Midpoints* §5 to $V$ with threshold $U+Tv$ and interval length $2Tv$, in the piece's cost units. The same proof with a fixed start uses a triangular displacement vanishing at the piece endpoints and a bend in its interior, exactly as in Track 177 (47). The resulting bound is
$$
 C m^C (Tv/q_s(u))\ \mathbb P_{C_0}(V<U-Tv,\ U<\infty).
$$
The coefficient is at most one for $a$ large by (1). The exponent on the grid loss is independent of $a$. On the motion event a strict win here implies $Y_0\in B(z,6R)$, as any farther winner would be admissible for $U$. Add the probability that the winner was already nearby and the error on the discarded event. This proves (11). The conditioning used for the discount excludes the good event itself.

**Second step. The upper bounds.** Translate the center of the test uniformly over the unit disk. By spatial stationarity we may integrate its success probability and use the same fields throughout the integration. Enlarge the outer endpoint ball to radius $M+2$. In each face use geodesics from such endpoints to the tested center. Halfway along the face they belong to a finite list determined by its outer three quarters alone. More precisely, use the middle positions on the interval from one quarter to three quarters of its duration, for all endpoints on that interval of norm at most $m^{b_1}$. The motion bound of *Midpoints* §2 ensures coverage for every choice in the test except on probability $O_K(e^{-Km})$. By the counting proposition in *Midpoints*, “Counting distinct restrictions”, the list has every fixed moment of its size bounded by a polynomial in $m$, by covering the enlarged balls by unit squares in those interval units. Discard list entries of norm above $m^{b_2}$, increasing the power to preserve coverage. Lists are measurable by the compact action convention there.

The lists are generally dependent on the paths from their entries to the center. Condition on the outer three quarters of every face. For each listed entry use its actual continuation cost to the three-quarter time as a price on a closed ball of radius $m^{b_3}$ there. Retain the last quarter of each face as the independent random part. The three-quarter positions of all the original witnessing paths are in the ball except on the same type of error. The priced objective at the tested center therefore uses the original costs from the retained entries. Its excess above its infimum is at most $Tv$ by path replacement between the entries. Restricting the two new face positions to their balls is legitimate since it keeps the witnessing pair and only removes competitors.

We need the following estimate, also of independent interest. It is uniform in the price values, so no regularity of a price selected by a list is charged.

### Lemma 3. A collision bound for arbitrary prices on both ends

Work in normalized units. Take a trip of two equal half-durations $d\in[1/8,1]$ with independent halves. On compact subsets of $B(0,m^b)$ at its two ends use arbitrary deterministic continuous prices, added separately. The sets are nonempty. Let $\mu$ be the distribution of its winning middle position conditional on the left half, with both prices fixed. In the notation (8), using the scale functions in the current units, for every fixed $b_4$ and $0<\eta<1$,
$$
 \mathbb E\int\mu(B(z,m^{b_4}\delta))^2\,dz
 \le e^{C_\eta m^\eta}\delta^2\beta .
 \tag{12}
$$
The single-power integral equals the disk area. Formula (11) holds as well for the two priced columns with these durations.

**Proof.** Subtract each price minimum first. An optimizer is a geodesic between its selected endpoints. Thus all ordinary uniform position and motion estimates on polynomial-in-$m$ endpoint balls hold, independently of the prices. For convenience here is a direct uniqueness argument using the bend proof, so that no stability estimate specific to a choice of scaling units is needed. Two distinct minimizing paths would on some rational subinterval stay strictly inside two spatially separated closed rational balls. By shortening the interval we may require confinement margins at least one in that interval's units. Each realizes the global optimum also when confined to its own ball during the interval. Given the time exterior the two restricted minimum values are independent. Their prices come from the old two end problems and the remaining portions of the trip. For fixed mesh size, the subdistribution of a restricted minimum with a realizing bend and margin is atomless by the last, absolute bound of the discount lemma of *Midpoints* §5. The triangular shifts fix both endpoints and the proof is unchanged by the exterior prices. Almost surely every global optimizer in the ball has such a bend for some finite mesh, by the simultaneous bend lemma, since its interior restriction is a geodesic. Exhaust the rational choices and meshes. A tie is impossible. This argument also applies to the stationary initial price independent of the tested layer, using coercivity as in *Rays*.

In (11) use the motion and bend events for **all** endpoints in the fresh price domain. The test only changes the layer next to the cut, and continuation prices are still independent of it. This proves the claimed extension.

Write $h=8^{-m}$, $q_s(h)=v$, $w_s(h)=\delta$. Let $Z$ be the priced minimum and $F_0(u)$ the variance of its conditional expectation on the past to time $u$, measuring from the initial end. The needed duration estimate is
$$
 F_0(d+Lh)-F_0(d)\le e^{C_\eta m^\eta} Lh
 \tag{13}
$$
for $L$ a fixed power of $m$ rounded to an integer. To check this, write the squared conditional mean in expectation using one shared sheet of duration $u$ and two independent sheets of duration $2d-u$. Restrict the cut to a ball of radius $m^{b_5}$ and clip both values to $[-m^{b_5},m^{b_5}]$, increasing $b_5$ for error $O_K(e^{-Km})$ at both test times. This follows by the uniform correction and motion estimates, comparison at minimizers of the two prices and nonnegativity of the normalized prices. In particular no moments of their oscillations enter. The mean before squaring is constant in $u$ for the true experiment.

On these balls the laws of the three sheets have first derivatives in total variation of norm at most $e^{C_\eta m^\eta}$, by Track 177 Theorem 8.1 (25). In detail take $H>b_5/\eta+1$ and difference orders up to a fixed $j$ with $\theta j>2$. At steps at most $e^{-m^\eta}$ the aperture qualifies in (25). The ordinary descent from order $j$ to order one, starting with the trivial fixed-order difference bounds at the top step, gives the stated derivative bound. Explicitly one may interpolate a derivative at a point by the derivative of the polynomial through $j$ equally spaced samples starting there. Halving the step changes that estimate by a linear combination of order-$j$ differences on the half grid divided by the step, since the change kills polynomials of degree below $j$. Sum the geometric tail and use differentiability. The product rule against the fixed clipped test gives (13), taking $K$ larger than $\log 8$. All durations stay in a compact positive range.

Let $P$ denote the expected sum of squared conditional masses on the $\delta$-grid. The prediction test of *Delta* §3, display labelled “rough2”, gives
$$
 P\le m^C v^{-2}(F_0(d+Lh)-F_0(d))+O_K(e^{-Km}).
 \tag{14}
$$
Here are the details of uniformity for the two prices. In $h$ units the selected path has positions in an exponential-in-$m$ window and over the next $L$ steps has displacement from its start bounded by $CL$ and total action at most $CL$, except on probability $O_K(e^{-Km})$. Use the motion bound and correction estimate at $Lh$ and take $L=m^{C_0}$ rounded up, with $C_0$ large using $\rho<1$. The sum-over-lists bound in *Delta* applies simultaneously to every list starting in the window. Indeed at fixed list the sum of absolute unit cell corrections exceeds a small fixed multiple of the sum of squared label jumps plus $C'L$ with probability at most $e^{-c C'L}$ times summable Gaussian weights on the jumps, by independence and the uniform exponential norms. Increasing $C'$ pays for the list count. Kinetic cost then bounds the sum of squared jumps and absolute corrections by $CL$. A fixed positive fraction of the steps have bounded jump and action bounded below.

For each possible initial label sum the centered tests of the decreasing events $p_0-{\bf1}_{\rm fast}$ from *Delta* over these $L$ times and all bounded jumps in a $CL$ neighborhood. Weight by its conditional entrance probability and sum over labels. The test has conditional mean zero, is observed by the end of the $L$ steps, and has second moment at most $m^C P$ by separated action independence. The covariance with $Z/v$ is at least $cL(P-O_K(e^{-Km}))$. Indeed the extra connection offered between the two cells saves at least one in step units on the counted jumps for the true initial label. Its contribution elsewhere is nonnegative by association in the tested step with the time exterior fixed. This is precisely the offer comparison of *Delta*, whose proof allows any prices independent of the tested step. The expected weight on the true label is $P$. Cauchy–Schwarz against the prediction increment gives (14), absorbing a possible factor two on the error. Using (13) gives $P\le e^{C_\eta m^\eta}\beta$. Two winners within $2m^{b_4}\delta$ are in cells at polynomially bounded grid distance, so the neighbor inequality followed by integration in $z$ proves (12). $\square$

**Completion of Theorem 2, upper bounds.** Given the outer data, apply (11) to each pair of listed prices, fixing the last quarter of the shared sheet. For $p$, integrate once over the center and use the area identity. For $J$, use the two independent remaining quarters on the unshared side. The product of the two conditional disk masses is at most the half-sum of their squares, even when the left prices and right prices in the two tests are different. Now integrate over the center and over the remaining shared quarter, using (12) on each square. The lists and domain restrictions were chosen simultaneously over the translated disk. Sum over their pairs or quadruples, using their polynomial moment bounds. Choose $K$ large to absorb all absolute errors by (1),(8). This proves both upper bounds.

**Lower bounds.** In the shortened problem fix both outer endpoints at zero. The two middle positions for a shared sheet and two independent partners have probability at least $c\beta$ to be within $\delta$ by Track 177 (33), changing units by a bounded factor. Except with probability $O_K(e^{-Km})$ they are in $B(0,M/2)$ and on the disk of radius $2\delta$ about either winner its own summed cost differs from its minimum by at most $Tv$. For this last assertion use the simultaneous motion bound at depth $h$ on the two arms and reconnect an altered start to the old depth-$h$ position. The two short corrections and the kinetic cost are bounded by $v$ times a fixed power of $m$. The position cutoff and this estimate require $C_1,C_2$ large enough, with $K$ fixed large once using (1). On a collision the two tests thus succeed throughout a disk of area at least $c\delta^2$ inside $B(0,M)$ when the test center is varied. Stationarity and integration yield $J\ge c M^{-2}\delta^2\beta$. The same one-winner argument proves the lower bound for $p$. $\square$


## 4. Regular scales at a prescribed center

We now turn to four independent arms. The estimates in this section also apply to any fixed finite number of arms. We use a linear number of scales, and require exceptions much smaller than the chance of hitting a specified cell.

Let $s_j=8^{-j}$, $w_j=w(s_j)$, $q_j=q(s_j)$. Use a center $z$ with $|z|\le n^b$ for a fixed $b$, and consider the index range
$$
 \mathcal I_n=[n/8,n/4]\cap\mathbb Z .
$$
Here and in §§5–7 the final square has side $2^{-n}$. Thus $2^{-n}/w_j$ is exponentially small throughout $\mathcal I_n$ by (1). Orient every column from the observation plane into depth one with source zero, using reversal. At level $j$ express position relative to $z$ in units $w_j$, time in units $s_j$, action in units $q_j$. Write $U_j(x)$ for a column in these coordinates, subtracting its value at the center.

### Lemma 4. Control at almost all scales

Fix $\epsilon>0$ and $K<\infty$. Except on probability $O_K(e^{-Kn})$, all but $\epsilon|\mathcal I_n|$ indices are regular in the following sense, with uniform deterministic constants. The following bounds hold simultaneously for all the arms. The ball of radius four may be enlarged by any fixed amount before choosing the constants.

1. For $|x|\le4$, $|U_j(x)|\le C$, and the oscillation between any such points at distance $d\le1$ is at most $C d^\gamma$ for some $\gamma>0$.
2. On the first unit of depth the correction between any two points $x,y$ on an interval of length $l\le1$ is bounded in absolute value by
$$
 C l^\gamma (1+\log(2+|x|+|y|))^C .
 \tag{15}
$$
3. Fix a slack bound $D_0<\infty$. A path from any $x$ to the source with slack at most $D_0$ satisfies
$$
 |X_u-x|\le C_{D_0}\sqrt u\,(1+|x|),\qquad 0\le u\le1 .
 \tag{16}
$$
The regularity event can be chosen before $D_0$.

**Proof.** This is a version of the argument of Track 177 Lemma 3.1. At the deterministic $z$ use independent annular correction coefficients $V_i$ on depths $[s_{i+1},s_i]$, $i\ge0$, in their own units. They can be taken measurable in those slabs and have uniform stretched exponential tails by *Midpoints* §2. Use their maximum across the finitely many arms. Within each annulus the bound for a subinterval of relative length $l$ costs
$V_i l^\sigma(1+|\log l|+\log(2+|x|+|y|))^C$ in its coordinates. Choose $0<\nu<\min(\sigma,1-\rho)/4$. Require
$$
 V_i\le L 8^{\nu|i-j|}\quad(i\ge0).
 \tag{17}
$$
For each $i$ the number of indices it can spoil is at most $(1+2Z_i){\bf1}_{V_i>L}$, with $Z_i=\log_+(V_i/L)/(\nu\log8)$, and zero if $Z_i$ is below the distance to the tested range. For every fixed exponential parameter the log moment of the sum of those upper bounds is at most $c(L)n+O_L(1)$ with $c(L)\to0$. This follows by independence and the double exponential bound in $Z_i$, also summing the distances outside the range. Take the parameter large, then $L$ large, and apply exponential Markov.

For detail on the deterministic estimates, subdivide an interval at the annulus boundaries. For a list of positions of kinetic excess $J$ above the full chord on length $l$, all positions are within $\sqrt{2lJ}$ of the chord. In $j$ units the finer weights decay like $8^{-(\sigma-\nu)(i-j)}$. A piece in annulus $i\ge j$ gains a further factor at most $C\min(1,(8^{i-j}l)^{\sigma/2})$ after absorbing its duration logarithm. Converting position logarithms adds $O(1+|i-j|)$ inside the power. Summing gives $C l^{\gamma_0}(1+\log(2+|x|+|y|+J))^C$ for some $\gamma_0>0$. Use the chord list above and absorb the $J$ logarithm against $J$ below. This gives (15), decreasing the exponent if needed. For an interval starting at zero one can first start at a positive boundary and pass by continuity at positive total duration.

For a prefix of length $a\ge1$ up to the source, sum also the coarser weights. The corresponding bound is
$C a^{\rho+\nu}(1+\log(2+a+|x|+|X_a|+J))^C$, valid also after one additional cut. Using the chord trial and slack, with $v_a=(X_a-x)/a$ this gives
$$
 J\le C_{D_0}a^{\gamma_1}(1+|x|^2+|v_a|^2)
 \quad\text{for }\rho+\nu<\gamma_1<1 .
$$
At $a/2\le u\le a$ the cut then bounds $|v_u-v_a|$ by $C_{D_0}a^{-(1-\gamma_1)/2}(1+|x|+|v_a|)$. Descend by halvings to one. The final velocity at depth $1/s_j$ is bounded by $|x|s_j+|z|s_j/w_j\le |x|+1$ for large $n$. Summability gives $|X_1|\le C_{D_0}(1+|x|)$. At length one with an extra cut at $u$ the kinetic sum is bounded by $C_{D_0}(1+|x|^2)$, proving (16). To change a bounded start by $d$, reconnect at depth $u=d$ on its old geodesic. By (16) the kinetic difference is $O(\sqrt d)$ and (15) controls both corrections. Reverse the comparison and chain on the bounded ball. This proves part 1. $\square$

The same argument permits an arbitrary deterministic subset of indices in $[0,N]$, with $|z|s_j/w_j\le1$. If there are $k$ tested indices the log moment estimate can be taken as $k\,c(L)$ by summing the tails over the distance to the nearest tested index. We will also use a version with $L$ growing, specified below.

### Lemma 5. A positive gap at one specified off-center point

Write the four arms $A_1,A_2,B_1,B_2$ in the above coordinates, and fix a unit vector $e$. Define
$$
 g_{ab,j}=A_{a,j}(e)+B_{b,j}(e),\qquad a,b\in\{1,2\}.
$$
For any prescribed $K$, there are constants $C<\infty$, $c>0$ such that outside probability $O_K(e^{-Kn})$ at least half the indices in $\mathcal I_n$ are regular and have
$$
 c\le |g_{ab,j}|\le C\quad\text{for all four pairs}.
 \tag{18}
$$
On the event that the four winners belong to the side-$2^{-n}$ square centered at $z$, all these gaps are positive for large $n$.

**Proof.** Use Lemma 4 with a small exceptional fraction, say $1/20$. Take a fixed integer spacing $b_0$ so that for any two indices at least $b_0$ apart the smaller width is at most a tenth the larger. Fix a small constant $\lambda>0$. In the first arm of a specified pair at each index use the interval of depths $[\lambda,2\lambda]$ in its units and a ball of radius $1/8$ about $e$. At a regular index geodesics to $e$ stay within radius $1/32$ of $e$ there, by (16) and small $\lambda$. Geodesics to the center avoid the larger ball. For a spaced list of regular indices geodesics to each tested point also avoid all the *other* balls in their respective intervals. For a point smaller in scale than the ball use (16) at the ball scale. For a larger point use (16) at the point scale at the correspondingly smaller time, comparing the displacement to the larger width. These arguments use the regularity of both indices.

Impose also a bend on every relevant crossing in the indicated interval for every first arm. The units of its duration differ by bounded factors for fixed $\lambda$, and in those units the confinement margin exceeds one for $\lambda$ small. The simultaneous bend lemma of *Midpoints* §5 on the interior quarter, with a large fixed mesh parameter $k_0$, makes the unconditional failure probability as small as desired. These tests are independent over indices. A binomial bound makes the chance of more than $|\mathcal I_n|/20$ failures at most $O_K(e^{-Kn})$ by choosing $k_0$ large.

We justify multiplication of small-gap probabilities, including the dependence on the choice of good scales. Take any **deterministic** spaced list of $k$ indices and one fixed pair. In the first arm condition on the time complement of the test intervals and, in each such interval, on actions avoiding the open ball of radius $1/6$ about its test point. Also fix the other arm. At each tested point compute the first-arm minimum by confining the path to its own closed radius-$1/8$ ball during its own interval and requiring avoidance of the other open radius-$1/6$ balls during their intervals. Compute the center cost by avoiding all the open balls. On the regular event these are the true costs, by the preceding margins. The center cost is fixed by the conditioning. Each tested minimum uses only its own confined data beyond the conditioning. These data are conditionally independent and have their ordinary laws by time independence and spatial separation.

On the regular event with bends these minima are regular in the sense of the relative discount proof. In particular the chance that each of them is regular and falls in its prescribed interval of length $2c q_j$ is at most $(C_{\lambda,k_0}c)^k$. To cover the avoidance constraints, fix the exterior and regard their infimal costs as endpoint prices. Even if only lower semicontinuity is used, the triangular displacement proof in *Midpoints* §5 applies verbatim to a minimizing witness with margin, since the displacement fixes the endpoints and does not change any exterior constraint. The intervals for the tested values are known from the conditioned data. We did not condition on regularity.

If too many remaining indices have at least one small gap, a fixed pair and a residue class modulo $b_0$ supply a spaced list of length at least $c_0 n$ for a fixed $c_0>0$. Sum the bound over at most $4\cdot 2^{|\mathcal I_n|}$ lists and choose $c$ small **after** the spacing and mesh. The upper bound in (18) follows from Lemma 4. If the four winners are in the square, the cost at the center exceeds each minimum by at most $C(2^{-n}/w_j)^\gamma$ in the current units. Thus a gap below $-c$ is impossible for all large $n$. $\square$


## 5. Four pairings cannot keep the same winning square

Let $Y_{ab}=Y(A_a,B_b)$ for four independent arms and let
$$
 C_4(n)=\mathbb P\{Q_n(Y_{11})=Q_n(Y_{22})=Q_n(Y_{12})=Q_n(Y_{21})\}.
$$
By just using the independent diagonal pair the upper bound is $O(r^2)$. We obtain a power improvement.

### Theorem 6. Four-corner estimate

There exist uniform constants $\zeta>0$ and $C<\infty$ such that
$$
 \boxed{C_4(n)\le C r^{2+\zeta}.}
 \tag{19}
$$
In fact for a square $R$ with center of norm at most $n^b$, for fixed $b$, the probability of four wins in $R$ is at most $C_b e^{-c_b n}m_R^2+O_b(e^{-10n})$. The same first term with different constants holds with any prescribed exponential error rate in place of 10.

We prove the estimate by reducing costs near $z+w_j e$ in $A_1$ and $B_2$. Each separate decrease leaves its diagonal trip unchanged. Their sum removes the cross trip $(1,2)$ from the square. There is room for both inequalities because
$$
 g_{11,j}+g_{22,j}-g_{12,j}=g_{21,j}.
 \tag{20}
$$
It is important to use the fourth pairing at this step.

### 5.1. Making a local decrease of a prescribed size

Use a regular scale $j$ in Lemma 5. Work first with a single arm and in $j$ units. Use the depth interval $[\tau,2\tau]$ with a small constant $\tau>0$, and abbreviate
$$
 v_j=q(\tau s_j)/q_j,\quad d_j=w(\tau s_j)/w_j=\sqrt{\tau v_j}.
$$
For a prescribed discount $D_*\in[c/2,2C]$ put $H=D_*/v_j$. Use the event of a trip from $e$ to $e$ through this interval, of cost at most $-D_*$ and confined to radius $H d_j/4$ about $e$. Its probability is at least $p_j(H)/2$, where $p_j(H)$ is the unit axial lower tail at $-H$ in the units of $\tau s_j$, by *Pairs* §4, “Short fast trips”. For fixed $\tau$ this is uniformly bounded below by a positive constant by (1) and the uniform fixed-saving estimate. Use the spatial exterior of the open ball of radius $H d_j$.

Apply *Braids* §3, “Lowering costs locally”, in this slab alone. This is a probability kernel from the old slab to a new one conditional in marginal law on the fast trip. All costs decrease weakly, and the avoided actions agree. Thus its output law is dominated by $2/p_j(H)$ times the original law. For clarity, *Braids* proves the coupling by first establishing association in its microscopic model. Here use the positive association of directed costs in *Pulses* §2 and the separated-action independence of *Midpoints* §2. Indeed the confined low-cost event is decreasing, by finite restricted partition sums and approximation. Association gives stochastic domination of the conditioned field by the original on countably many dense cost evaluations. The ordered coupling then orders all actions. The exterior has unchanged law by independence and its ordered closed action sublevels must coincide almost surely, by a countable base of open-set tests. This gives exactly the kernel used here. On a successful change we also require that on **every subinterval** of the changed interval between points of distance at most $H d_j$ from $e$ the new correction is at least
$$
 -D_*-C' v_j(1+\log H)^{C'} .
 \tag{21}
$$
By the second assertion of the same *Pairs* lemma the failure probability in the marginal conditional law is $o(1)$ as $\tau\downarrow0$, uniformly. Indeed the ordinary probability of failure is $o(p_j(H))$, and these endpoints are within $H^4$ in the shorter units. By Markov the probability over the old slab that the kernel succeeds with probability less than $1/2$ is $o(1)$. This availability test uses only that slab. We will use a finite menu of discounts fixed before $\tau$ is chosen. By (1),
$$
 v_j\longrightarrow0,\quad
 H d_j=D_*\sqrt{\tau/v_j}\longrightarrow0,\quad
 v_j(1+\log H)^{C'}\longrightarrow0
 \tag{22}
$$
uniformly. There is no requirement of a power estimate for the success probability as a function of $\tau$.

### 5.2. Simultaneous changes

For a fixed arm change any subset of regular indices of spacing at least $b_1$, using successful changes as above. Write $U(x)$ and $\widetilde U(x)$ for the original and new unanchored columns in the original coordinates. Given small numbers $\xi,\epsilon_1>0$, the spacing can be fixed large, then $\tau$ small, so that
$$
 \begin{array}{ll}
 \widetilde U=U &\text{outside the union of }
   B_j=B(z+w_j e,\xi w_j)\text{ for changed }j,\\
 0\le U-\widetilde U\le (D_{*,j}+\epsilon_1)q_j &\text{in }B_j,\\
 U(z+w_j e)-\widetilde U(z+w_j e)\ge (D_{*,j}-\epsilon_1)q_j
     &\text{at each changed center}.
 \end{array}
 \tag{23}
$$
Take $\xi<1/10$ and the spacing large enough that the disks are disjoint.

To prove this, follow a new optimizer. For each changed slab it visits in the closed modification ball, replace the part between first and last visits by an original geodesic between those points. At a single instant no replacement is needed. The exterior actions are unchanged. The increase costs at most $(D_{*,j}+o_\tau(1))q_j$ per such slab by (15),(21), as the kinetic terms cancel. Here $o_\tau(1)$ is uniform on the regular indices. Time intervals do not overlap. If the value decreased strictly, there is at least one such contact. Let $j$ be the coarsest visited index, that is, the smallest index. The reconstructed original path has slack at most
$$
 q_j\left(D_{*,j}+o_\tau(1)+
            C''\sum_{k\ge1}8^{-\sigma k b_1}\right)
$$
by monotonicity of the change and (1). Choose the spacing so the last term is less than $\epsilon_1/2$. This gives a fixed slack bound in units of $j$, and the reconstructed path still passes through a point of the closed modification ball in that interval. By (16) its initial point $x$ in $j$ coordinates satisfies
$$
 |x-e|\le H d_j+C_{D_0}\sqrt{2\tau}(1+|x|).
$$
Consequently $|x-e|<\xi$ for small $\tau$, even for initially unrestricted $x$. This proves the first two assertions. In particular we need no motion estimate in the conditioned new field.

For the last assertion work from $e$ into the column. Follow the old optimizer from depth $a=\sqrt\tau$ onwards. On $[0,\tau]$ stay at $e$ at the two ends of the connection, take the fast trip on $[\tau,2\tau]$, and join $e$ to the old position $X_a$ over $[2\tau,a]$. Other changes can only help. The difference between the new and old comparison kinetic terms is bounded by
$$
 \tfrac12 |X_a-e|^2((a-2\tau)^{-1}-a^{-1})
 \le C\tau/a
$$
by (16). All old corrections used to bound these trials and the original segment are $o_\tau(1)$ by (15). This proves (23).

### 5.3. Counting the changed scales

Fix $K$ larger than the requested error rate. At an index satisfying (18) on the four-win event choose discounts $D_{1,j}$ for $A_1$ and $D_{2,j}$ for $B_2$ by rounding $g_{11,j}-c/4$ and $g_{22,j}-c/4$ to within $c/64$ on a fixed finite grid in $[c/2,2C]$. Take $\epsilon_1<c/64$. Take $\xi$ small enough in (23) that each old pair gap varies by less than $c/32$ in each indicated disk, by Lemma 4. Choose $b_1$ as there, increasing it to ensure the width ratios are at most $1/10$. For fixed discount menu the probability of an unavailable index for either arm can be made arbitrarily small by choosing $\tau$ sufficiently small. These tests are independent across indices because the time intervals are disjoint. By the binomial bound, except on probability $O_K(e^{-Kn})$, fewer than $|\mathcal I_n|/10$ indices have any such failure.

On the good part of the four-win event in the specified square $R$ we thus have a residue class modulo $b_1$ with at least $c_* n$ usable indices, $c_*>0$ fixed. Fix a class for the moment and change any subset of those indices in both arms. Equation (23) ensures that the diagonal winners are unchanged. In a changed disk each new diagonal objective is still strictly above its value at $z$. Outside those disks the diagonal objectives are unchanged and $R$ is disjoint from the disks. At each changed center the new $(1,2)$ gap relative to $z$ is below $-c/4$ in its units by (20),(23). At **every other** tested index of this residue class, including the unusable ones, the $(1,2)$ gap remains above $-c/8$ for large $n$. Indeed the corresponding center and $z$ are outside the changed disks. For the original cross trip, the difference between its value at $z$ and the minimum is bounded by the oscillation on $R$ at any one regular index sufficiently fine for that comparison. More explicitly, on the good event also impose the ordinary global modulus
$$
 \sup_{x\in R}|U(x)-U(z)|\le m_n q(8^{-\lfloor n/2\rfloor}),
 \tag{24}
$$
for each old arm with $m_n$ a fixed polynomial in $n$. This has failure $O_K(e^{-Kn})$ by the simultaneous motion bound of *Midpoints* §2 with parameter $8^n$ followed by reconnection at that depth, since $2^{-n}\le C w(8^{-\lfloor n/2\rfloor})$ by (1). The right side in (24) is $o(q_j)$ for **all** $j\in\mathcal I_n$. This proves the stated decoding even where (18) fails.

For clarity fix $R$ and a residue class. For each deterministic subset $S$ of the class, restrict the old input to the good four-win event with $S$ usable. The product kernels have probability at least $4^{-|S|}$ of the required output. This uses independent auxiliary draws on the old slabs given the complete input. For each fixed menu assignment the unrestricted product output has density bounded by $C_0^{|S|}$ relative to the original law, by independence in time and between arms. Summing over the finite menu costs at most a further fixed factor per index. Restricting the input and retaining successes only decreases the corresponding submeasure. Hence
$$
 \mathbb P\{\text{diagonal wins in }R,\ \text{decoded set}=S\}
 \ge c_1^{|S|}\,
 \mathbb P\{\text{good four wins in }R,\ S\text{ usable}\}.
$$
Here the decoded set consists of the indices with cross gap below $-c/4$. Sum over $S$. The events on the left are disjoint and their total probability is at most $m_R^2$ by independent diagonals. On the right each input with $k$ usable indices receives weight $(1+c_1)^k$. Summing over the fixed number of classes proves the per-square bound, with any requested error rate by increasing $K$ at the start.

Finally sum over squares within radius $n^b$, choosing $b$ large to make the outside probability $O(e^{-10n})$ by *Midpoints* C or the motion tail. There are at most $C n^{2b}4^n$ such squares. Use (2) to sum the $m_R^2$ terms. This proves (19). $\square$


## 6. Consequences for one winner and for the two Palm measures

Regard the indicator of winning in $R$ as the kernel of an integral operator $T_R$ between the two arm probability spaces, with measures given by their original laws. Then
$$
 \|T_R\|_{\rm HS}^2=m_R,\qquad
 \|T_RT_R^*\|_{\rm HS}^2=\mathbb P\{\text{four wins in }R\}.
 \tag{25}
$$
This follows by expanding the two squares, using independent arms. In particular (19) bounds a fourth moment of singular values.

### Theorem 7. A strict power above the geometric mean bound

There is a uniform $\theta>0$ such that
$$
 G_n:=\mathbb E\sqrt{x_n y_n}\le C r^{1+\theta}.
 \tag{26}
$$
The following estimates hold without contact.
$$
 \begin{split}
 \mathbb P\{x_n y_n\ge r^{2+2u}\}&\le C r^{\theta-u},\\
 \mathbb E[-\log x_n]&\ge (1+\theta)L_n-O(1),\\
 {\rm MI}(A;B\mid Q_n(Y))&\ge 2\theta L_n-O(1).
 \end{split}
 \tag{27}
$$
In particular the lower annealed Shannon dimension in the symmetric point experiment is strictly above one. The information estimate concerns the complete arms, and holds also for their columns alone.

**Proof.** The contribution of a single cell to $G_n$ is
$\langle\sqrt{p_A(R)},T_R\sqrt{p_B(R)}\rangle$ in the corresponding variables. Each vector has squared norm $m_R$. By (25) the operator norm is at most the fourth root of the four-win probability. Sum and use Hölder to obtain
$$
 G_n\le \left(\sum_R m_R^{4/3}\right)^{3/4} C_4(n)^{1/4}
 \le C r^{1/2} C_4(n)^{1/4} .
$$
Thus $\theta=\zeta/4$ works. Markov gives the first line of (27). Jensen applied to the geometric mean and exchangeability give the second. The entropy of $Q_n(Y)$ is $2L_n+O(1)$ by (2) and the position tail, using the finite entropy of the containing unit cell for the upper bound. The identity
$$
 {\rm MI}(A;B\mid Q_n(Y))=2\mathbb E[-\log x_n]-H(Q_n(Y))
$$
follows by the chain rule, since the arms are independent and the cell is a function of them. This is the identity of Track 214 Theorem 3.1. All the quantities on the right are unchanged when one conditions on the full arms in place of their columns. $\square$

The summable version of the first estimate shows that at an ordinary winner, almost surely
$$
 \liminf_n\frac{-\log x_n-\log y_n}{2L_n}\ge1+\theta .
$$
It does not give the same assertion separately for the two terms. That would need control of their difference.

### Corollary 8. A strict separation rate and a sufficient criterion with numerical slack

Let $R_n=\log(x_n/y_n)$. Under $k$-contact, $d=d(k)$, for any $u>0$,
$$
 \mathbb Q_n^A\{R_n\le2(1+\theta-d-u)L_n\}\le C r^u .
 \tag{28}
$$
The relative entropy in (7) is at least $2(1+\theta-d)L_n-O(1)$. In particular **equality** with the naive rate $2/5$ for the liminf of the relative entropy divided by $L_n$ suffices to exclude quarter contact. It suffices even that, for every law, along some sequence
$$
 \mathbb Q_n^A\{R_n\le(2/5+o(1))L_n\}\ge e^{-o(L_n)} .
 \tag{29}
$$
For $2/7$ replace $2/5$ by $2/3$.

There is also a symmetric formulation. Give the original arm pair density $\sqrt{x_n y_n}/G_n$ and denote this probability by $\mathbb H_n$. Set
$$
 \Lambda_n(t)=\log\mathbb E_{\mathbb H_n}e^{tR_n}
 \qquad(-1/2\le t\le1/2).
$$
A sufficient condition for $\kappa_+<1/4$ is
$$
 \forall D,\qquad \liminf_n \Lambda_n(1/2)/L_n\le1/5 .
 \tag{30}
$$
For $2/7$ the corresponding number is $1/3$. For example, an upper bound $(8/5+o(1))L_n$ for the variance of $R_n$ under **all** the exponential tilts $0<t<1/2$ of $\mathbb H_n$, along a common subsequence for each law, suffices at the quarter.

**Proof.** The affinity in (5) equals $G_n/P_n=\mathbb E_{\mathbb Q_n^A}e^{-R_n/2}$. Apply (26), Markov and Jensen. Under $\mathbb H_n$ the sign of $R_n$ is symmetric and
$$
 \Lambda_n(1/2)=\log(P_n/G_n),\qquad
 \Lambda_n(1/2)=\int_0^{1/2}(1/2-t)\,
       {\rm Var}_{\mathbb H_{n,t}}(R_n)\,dt ,
 \tag{31}
$$
where $\mathbb H_{n,t}$ is the normalized tilt. The second formula follows by differentiating on the open interval and taking a monotone limit in the integrated second derivative. Continuity at the endpoint follows by the two finite endpoint moments. The integral weight has mass $1/8$. Equations (26) and (3) prove the conclusions. $\square$

In (30) the unknown power in (19) need only be positive. To make clear what could still go wrong, the **exact** quantity on the right of the comparison at finite $n$ is
$$
 \frac{\Lambda_n(1/2)}{L_n}-
 \left(\frac{-\log G_n}{L_n}-1\right)
 =1+\frac{\log P_n}{L_n}.
$$
Thus a bound larger than $1/5$ in (30) may also suffice. We have kept (30) as a one-sided test with a specified numerical target.


## 7. A strict estimate for the slab test

The strict gain also holds when both endpoints may be selected after seeing the sheets, as in (9). Applying (20) to four separately selected pairs would be invalid. The endpoint choices could change the gaps. A fourth-power operator inequality resolves this issue.

### Theorem 9. Operator norm with adaptive endpoints

Let $T_E$ have kernel $\mathbf1_{E(F,G)}$ under the original independent sheet laws. For the fixed powers in (9), some $\theta_0>0$ satisfies
$$
 \|T_E\|_{2\to2}\le C\delta^{1+\theta_0},\qquad
 \mathbb E[\sqrt{f(F) f(G)}\mid E]\le C\delta^{1+\theta_0}.
 \tag{32}
$$
In particular for the conditional law of a single successful pair,
$$
 \tfrac12\mathbb E[-\log f(F)-\log f(G)\mid E]
      \ge(1+\theta_0)\ell-O(1).
 \tag{33}
$$

**Proof.** First take *fixed* compact prices as in Lemma 3. Use as kernel $K$ the event that the sum of the two priced columns at the origin has slack at most $Tv$. Let its probability be $p_K$. Then
$$
 \|KK^*\|_{\rm HS}^2\le C e^{-c_2 m}p_K^2+O(e^{-20m}).
 \tag{34}
$$
Here $K$ also denotes the corresponding integral operator. To verify (34), repeat §§4–5 with $n=m$, tested center zero and the condition at the origin replacing the four wins in a square. We detail the uniformity issues.

* Each column is an infimum over terminal endpoints in the fixed polynomial ball with an outer price. In the proof of (16) the terminal velocity for **every** permitted choice is bounded by $C(1+|x|)$ on $\mathcal I_m$, since the duration is in $[1/8,1]$. A path of bounded slack with the price is of bounded slack for its own endpoint. The annular proof uses the same bounds, truncating the outermost annulus at the duration. Arm oscillations follow by keeping the previously selected endpoint for the trial. All the avoidance constraints and the bend argument in Lemma 5 permit the same final price, which simply enters the exterior infimum.
* In the proof of (23) the comparison to a reconstructed original path uses the same outer endpoint and price, so the slack bound and the fast trial still hold. Now $Tv/q_{s}(s_j)$ is exponentially small for all tested $j$, by (1), with $q_{s}$ the scale function in $s$ units. Thus every near win at the origin gives the needed lower bound on the gap to any tested point. No version of (24) is needed. The diagonal infima and the values at the origin are preserved. The decoded centers for $(1,2)$ are determined exactly as before. Independent diagonal events have probability $p_K^2$, which proves (34).

The slack corollary after “How many positions remain competitive?” in *Midpoints* §5 gives
$$
 p_K\le C_\epsilon e^{\epsilon m}\delta^2
 \quad\text{for every }\epsilon>0 .
$$
Indeed, the two selected endpoints for the value at zero give a path of slack at most $Tv$ relative to their own unpriced optimum. Change units by the bounded half-duration and use polynomial-in-$m$ apertures and tolerances there. In particular (34) bounds the fourth power of the operator norm by $C e^{-c_3 m}\delta^4$ for some $c_3>0$, choosing $\epsilon$ after $c_2$. The error $e^{-20m}$ is sufficient by (1).

For the full event (9), separate each face into the outer three quarters and the remaining quarter as in the completion of Theorem 2. Denote the two exterior data by $u,v'$ and the list lengths by $N(u),N(v')$. Off a set of probability $O(e^{-20m})$, the kernel is bounded by the **sum** of the priced near-win kernels over these two lists. A discarded indicator of probability $O(e^{-20m})$ has Hilbert–Schmidt norm $O(e^{-10m})$. For a bilinear test take absolute values. Conditional on $u,v'$ the contribution is bounded by
$$
 C e^{-c_3m/4}\delta\,
 N(u)N(v')\,\|\phi(u,\cdot)\|_2\,\|\psi(v',\cdot)\|_2 .
$$
Integrate using independence of the two outer parts and the polynomial second moments of the list lengths. This proves the first inequality of (32), decreasing the exponent. The second follows by testing on $\sqrt f$ in both variables and dividing by $p=\|\sqrt f\|_2^2$. Jensen proves (33). $\square$

The result quantifies a loss from independent recombination. For any two independent changes of the two sheet laws with square-integrable densities $a,b$, the chance of success in (9) is at most $C\delta^{1+\theta_0}\|a\|_2\|b\|_2$. The bound from the area estimate and Cauchy–Schwarz alone would give $m^C\delta$ times the two norms.


## 8. Independent slabs and the cost of selecting the center

This section gives a finite-scale contraction estimate applicable before the asymptotic comparison in (10). It also describes the environment that the two-copy Palm measure can see. We use $m$ large and fixed while the number $N$ of slabs tends to infinity. Put
$$
 t_i=8^{-mi},\qquad \delta_i=w(t_{i+1})/w(t_i),
 \qquad \ell_i=\log(1/\delta_i),\qquad
 L=\sum_{i<N}\ell_i,\quad r=e^{-L}=w(t_N).
$$
Use half-open grid squares of side $r$ and write $P(r)$ for their collision probability in the point experiment or with the stationary retained price $H_D$. In the latter case use the actual causal layers representing the price and keep the same fresh point column on the other side. The two copies use independent fresh columns. For each block $i=0,\ldots,N-1$ use the sheet pair on depths $[t_{i+1},t_i]$ in both arms. Orient it as in (9). For any fixed center these blocks are independent. At a fixed center let $E_i,f_i,p_i,J_i$ have the meanings of §3 with $s=t_i$, $t=t_{i+1}$. Write $E_i^{(1)}=E_i$ and $E_i^{(2)}=E_i(F_i,G_i)\cap E_i(F_i,G_i')$, with a common first sheet. Let $\Pi_i^{(k)}$ be the block law given $E_i^{(k)}$ and $Z_i^{(1)}=p_i$, $Z_i^{(2)}=J_i$.

### Theorem 10. Comparison with products at a deterministic point

The fixed powers of $m$ in (9) can be taken so that
$$
 P(r)\le e^{C N+o_m(N)}r^{-2}\prod_{i<N}J_i .
 \tag{35}
$$
Here and below $o_m(N)/N\to0$ for fixed $m$, and $C$ is independent of $m,N,D$. In particular
$$
 \log P(r)=\sum_{i<N}\log(J_i/p_i)+O_\eta(Nm^\eta)+O(1)
 \quad(0<\eta<1).
 \tag{36}
$$
For a more precise statement let the true sample be one winner ($k=1$) or two winners sharing the first arm conditioned to be in the same grid square ($k=2$). Translate each block to the center of the winning square and use the units of its outer depth. Except on a set of true probability $O(e^{-c mN})$ there is a subset $I$ missing at most $4N/m$ blocks on which all $E_i^{(k)}$ hold. The subset may be chosen measurably. For **any** family of events $B_I$ on the retained blocks, the true probability on this good set of membership in $B_I$ for the chosen $I$ is at most
$$
 \begin{split}
 &\exp(C_\eta Nm^\eta+o_m(N))
   \max_{I}\left(\bigotimes_{i\in I}\Pi_i^{(k)}\right)(B_I).
 \end{split}
 \tag{37}
$$
For $k=1$ the exponential cost in (37) can be reduced to $\exp(CN\log m+o_m(N))$.

**Proof.** Restrict the winners to a ball of radius $(mN)^B$ with arbitrary exponential accuracy $O(e^{-A mN})$, by the position tails with $B$ fixed large. There are at most $r^{-2}(mN)^{C}$ possible centers. Initially work at one such center $z$. Discard the first $O(1+\log(mN)/m)$ blocks so the terminal velocity in boundary units is bounded for starts within a fixed multiple of the corresponding width about $z$.

For the stationary case one can realize the winning paths on the retained side by using remote axial sources. More precisely, for a given winner $x$ and its fresh path, use a geodesic from the remote source to $x$ in the retained arm. Comparing their union against changes to the crossing point in any bounded ball is valid once the remote differences stabilize on that ball by *Rays*. One may also take a limit of the initial portions by compactness, with bounds as below. The bounded ball needed in the comparison below can be chosen after the regularity bounds since these hold uniformly in the remote depth. No independence of the resulting retained path and the winner is needed.

Use (17) for the union of the relevant arms, including the negative annulus indices for a remote source at depth $8^a$ with $a$ any positive integer, testing the boundary indices $j=mi$. Take its cutoff $L_{\rm reg}=m^{C_3}$ instead of a fixed $L$. For any fixed $A$ and large $m$ the failure of more than $N/m$ boundaries costs at most $O(e^{-A mN})$. Here is an explicit check. In the proof of Lemma 4 use exponential parameter $p_*=2(A+1)m^2$ for the sum of the numbers spoiled. With $Z=\log_+(V/m^{C_3})/(\nu\log8)$,
$$
 \mathbb P(V>m^{C_3},\ Z\ge u)
 \le C\exp(-c m^{c C_3}8^{c\nu u})\qquad(u\ge0).
$$
Sum over integer bins of $Z$ after multiplying by $\exp(p_*(3+2\lceil Z\rceil))$. For each bin of index $l$ at most $C(N+1)(l+2)$ labels are close enough to spoil a tested boundary. Take $c C_3>4$. The log moment is at most $(N+1)e^{-m^2}$ for large $m$. Exponential Markov proves the assertion. This argument allows the union bound over centers by increasing $A$ once, since $L=O(mN)$.

All bounded-position constants needed at a passing boundary can be chosen polynomial in $m$. To see this in the halving argument of Lemma 4, keep the position logarithm in the estimate preceding (16). Absorption gives
$J\le m^C a^{\gamma_1}(1+|v_a|)$
for bounded starts, since a fixed power of a logarithm costs at most a first power. Thus the supremum $V$ of the speeds along the descent satisfies $V\le C+m^C\sqrt{1+V}$ by summability. This proves the claimed polynomial bound. The correction estimate on any fixed multiple of a passing depth also has polynomial constants by (17), adding a bounded number of neighboring annuli.

Consider now a winner in the square, with both boundary indices of a block passing. In the outer units its positions at the two outer faces have norm at most a fixed power of $m$ by the preceding estimates. At the two faces at depth $2t_{i+1}$ from the cut the positions are polynomially bounded in the inner units. In these applications the winner's initial distance to $z$ in the relevant units is bounded by (1). Keep the path beyond those inner faces and use connections from them to $z$ at depth $t_{i+1}$ in the respective arms. The resulting shortened point cost through $z$ is at most the old central path segment cost plus $m^C q(t_{i+1})$, using the correction bound and nonnegative kinetic energy for the old segment. Conversely an optimal shortened path can be extended by a zero-displacement connection across the missing interval at its minimizing position $y$. This position is bounded by a polynomial in $m$ in **outer** units, by the outer correction bound, quadratic coercivity and the chosen outer endpoints. In inner units its position logarithm is $O(m+\log m)$, so this insertion costs at most $m^C q(t_{i+1})$ by the inner bound. Optimality of the old segment now gives (9). Choose $C_1$ and then $C_2$ in (9) to cover these estimates. The same test applies to the second winner, allowing it a different outer endpoint in the shared sheet.

Discard blocks adjacent to failed boundaries and the initial blocks specified above. For fixed $m$ and sufficiently large $N$ at most $4N/m$ are lost. For any deterministic retained set $I$ and center $z$, omit all selection and regularity conditions, keeping only $E_i^{(k)}$ and $B_I$. Independence gives the exact remaining probability
$$
 \prod_{i\in I} Z_i^{(k)}
 \left(\bigotimes_{i\in I}\Pi_i^{(k)}\right)(B_I).
$$
The possible subsets cost at most $2^N$. By (10) the discarded factors cost at most $e^{CN}$ to put back, since $-\log Z_i^{(k)}\le C m$. This last elementary lower bound also follows from the one-block lower comparison alone. Pay for the centers. For $k=2$ and trivial $B_I$ this proves (35), absorbing the arbitrary exponential error by the lower bound on the product. For (37) divide by $1$ or $P(r)$ as appropriate. Indeed
$$
 \prod_{i<N}\delta_i^2=r^2,\qquad
 \prod_{i<N} b(t_{i+1})/b(t_i)=b(t_N)\asymp P(r).
$$
Apply (10) and (2) to get (36),(37), with the exceptional probability still exponentially small after conditioning. The proof makes no independence assertion after choosing the winning square. $\square$

### Corollary 11. A sufficient bound from one block length

With $C$ from (35), for any sufficiently large **fixed** $m$, it suffices to prove
$$
 \sup_{D\in\mathcal R} \frac{J(D,1,m)}
             {w_D(8^{-m})^{2+d(k)}} < e^{-C}
 \quad\Longrightarrow\quad \kappa_+<k .
 \tag{38}
$$
Here $J(D,1,m)$ denotes the test (9) with $s=1$. Indeed the changes of units run in $\mathcal R$. Multiply (38), apply (35) and use (3) or its identical proof at radii $w(t_N)$. Conversely if $\kappa_+<k$ this test passes for every sufficiently large $m$, by (10),(1) with $\rho<k$. The constant in (35) is uncomputed. The following asymptotic version needs no such constant.

Define the best possible uniform exponent for the unconditioned squared success test by
$$
 d_*=\liminf_{m\to\infty}\inf_{D\in\mathcal R}
   \frac{-\log(J(D,1,m)/p(D,1,m))}{\log(1/w_D(8^{-m}))}.
$$
Then $d_*=d(\kappa_+)$. The lower bound follows from (10) and (1) with $\rho$ arbitrarily close to $\kappa_+$. Equality follows by applying (10) to the *Pulses* upper extremizer. This identifies the sharp threshold even if the maximizing law changes with the scale.


## 9. Mass in separated directions along the actual conditional tree

We return to the stationary height $H_D$. This part uses a different application of local changes. We hold the entire shared arm fixed. The resulting bounds apply to **all sufficiently heavy branches at once**, including ones selected by the two-copy Palm bias.

Use as retained price $A$ either $H_D$ or the point column. Let $B$ be the fresh column to the fixed point at depth one, $Y$ the winner, and $\mu$ its conditional distribution given $A$. All winning paths below are chosen in the fresh column, from the winner to its destination. Write $X$ for this path, $X_0=Y$. Probability over the fresh arm alone is denoted by $\mathbb P_B$. Keep $s_j,w_j,q_j$ from §4 and let $W_j=\sup_{i\ge j}w_i$, so $w_j\le W_j\le Cw_j$ by (1).

### Theorem 12. Uniform mass in small disks for most scales of a heavy branch

Fix $b,B_0,K<\infty$ positive, $0<\epsilon<1$, $0<\xi<1/10$, and $R_0\ge1$. There is $\lambda_*>0$ such that, except for retained prices of probability $O_K(e^{-Kn})$, the following holds for all grid centers $z$ of side $2^{-n}$ with $|z|\le n^b$ and
$$
 \mu(Q_n(z))\ge e^{-B_0 n}.
$$
At all but $\epsilon|\mathcal I_n|$ indices $j\in\mathcal I_n$,
$$
 \boxed{\quad
 \inf_{|u-z|\le R_0 w_j}
 \mu(B(u,\xi w_j))\ \ge\
 \lambda_*\,\mu(B(z,W_j)).
 \quad}
 \tag{39}
$$
In (39) one may replace the mass on the right by
$$
 V_j= \mathbb P_B\{ X\text{ visits }\overline B(z,W_j)
                           \text{ at some depth in }[0,s_j]\}.
 \tag{40}
$$
In particular this result concerns relative mass within a neighborhood of a winner under the same retained price. A lower bound proportional only to the mass of the final small square would be much weaker.

The proof is in three steps. The first is a bound on local exceptions under the visit in (40). It is important that this visit is at the **beginning** of a priced trip. A visit coming from a distant start must be paid for too.

### 9.1. A bound for the cost of a rare local event

For fixed $z$ the numbers $V_j$ are nonincreasing. Put $V_{-1}=1$. For any $B_1$ sufficiently large, at all but an arbitrarily small prescribed fraction of $\mathcal I_n$,
$$
 V_{j-a}\le e^{B_1 a} V_j,\qquad 1\le a\le j+1 .
 \tag{41}
$$
Indeed $V_j\ge e^{-B_0 n}$ there, by the width comparison and the heavy square. The increments of $-\log V$ through the last index have sum at most $B_0 n$. For each failure assign a backward interval of indices of average increment greater than $B_1$. Select disjoint intervals by decreasing length. Their triples cover all failures. This costs at most $3B_0 n/B_1$ up to harmless endpoint rounding. Choose the slope in (41) first. In the bounds below denote that slope plus one by $B_1$.

At a regular index of the retained price the following bounds hold in $j$ units, subtracting its value at $z$,
$$
 |A_j(x)|\le C_R\quad(|x|\le R),\qquad A_j(x)\ge-C(1+|x|^2)\quad(x\in\mathbb R^2).
 \tag{42}
$$
For a point arm use Lemma 4, increasing its fixed ball for the first bound. For the second, on the optimizer from $x$ use $|X_1|\le C(1+|x|)$ from the descent. Compare with a chord from the center to $X_1$, using (15) and dropping the old nonnegative kinetic term. For a stationary price take remote axial columns in its causal construction from *Rays*. In (17) include the annuli of negative index, whose contributions to the exponential moment estimate are summable by their distance to the tested indices. The velocity bound at the remote terminal is uniform for all large durations. The descent and comparison are unchanged. Pass to the stabilized differences first on bounded balls and then exhaust the plane. Thus (42) holds simultaneously at the required fraction of indices, with exponential error as small as prescribed even after the union over grid centers. Fix the retained sample and an index satisfying (41),(42) for the rest of the argument.

For the next lemma constants may depend on (41),(42). A local event of radius $R$ in $j$ units means an event measurable in the confined actions of the fresh arm in $\overline B(z,Rw_j)$ through depth $s_j$. The retained price is fixed.

### Lemma 13. Relative bounds under a visit

For every $A_0>0$ one may fix $D_0\ge 1$ with the following properties. On a visit as in (40) call $k$, $0\le k\le j$, acceptable if
$$
 \sup_{0\le v\le s_{j-k}}|X_v-z|\le D_0 w_{j-k},
 \qquad
 \mathcal A(X;[0,s_{j-k}])\ge -D_0 q_{j-k}.
 \tag{43}
$$
Use the first acceptable $k$, or $\infty$ if none. For a local event $E$ of radius $R\ge1$, write $p_E=\mathbb P_B(E)$. For all large $n$,
$$
 \begin{split}
 \mathbb P_B(\text{visit},\ k\text{ first},\ E)
     &\le C (1+R)^C V_j e^{B_1 k}
                 \min\{p_E,C_{A_0} e^{-A_0 k}\},
                 \qquad 0\le k\le j,\\
 \mathbb P_B(\text{visit},\ \infty)&\le C_{A_0}e^{-A_0 j}.
 \end{split}
 \tag{44}
$$
The polynomial exponent on $1+R$ may depend on $B_1$ but can be fixed independently of $A_0$. This is a relative version of the first good length argument of *Delta* §4 and Track 177 §10 for a visit with a free initial position.

**Proof.** We first give the local certificate for large first $k$. Use $j$ units and put $M=8^k$ and $Q(a)=q(s_j a)/q_j$, $W(a)=\sqrt{aQ(a)}$. At a visit let $u\le1$ be a visiting time. For a path minimizing with its starting price, the part up to $u$ minimizes the price plus the cost to the visited point. This gives control of the initial end. In fact if the ordinary correction bound of *Midpoints* §2 on $[0,1]$ in these units has coefficient $U$, then
$$
 |X_0|+\sup_{v\le u}|X_v|+
       |\mathcal A(X;[0,u])|\le C(1+U)^C
 \tag{45}
$$
in the centered coordinates for positions. To prove this at all $u\le1$, we first give a refinement of (42).

For every prescribed $a_0>0$ one has on the same regular indices, for large $n$,
$$
 A_j(x)\ge -C_{a_0}-a_0|x|^2 .
 \tag{46}
$$
Indeed repeat the comparison for (42) at a fixed large depth $a$ in $j$ units. The velocity descent to depth $a$ can retain a sublinear power of the initial position. In the kinetic excess estimate in Lemma 4 bound the position logarithm by $C(1+|x|+|v_l|)$ for prefix lengths $l\ge1$ after absorbing a small power of $l$. Thus $J_l\le C l^{\gamma_1}(1+|x|+|v_l|)$ for some $\gamma_1<1$. Summing the changes of velocity down to depth $a$ yields
$$
 \sup |v_l|\le C(1+|x|/T+\sqrt{|x|})
$$
on the descent, where $T$ is the terminal depth, by solving the quadratic bound for the square root of that supremum. The terminal term uses $|z|s_j/w_j\le1$. In particular $|X_a|\le |x|+Ca(1+|x|/T+\sqrt{|x|})$. The old correction from $x$ and the new one from the center at this depth cost at most $C_a(1+\log(2+|x|))^C$ by (17) and the chord comparison. Since $T$ tends uniformly to infinity, choosing $a$ large and then $n$ large makes $|X_a|^2/(2a)$ at most $C_{a_0}+(a_0/2)|x|^2$. This proves (46), also by passage to the stationary price. With $a_0=1/16$, comparison with starting at the visited point gives (45) for every $u\le1$. Indeed the kinetic term is at least $|X_0-X_u|^2/(2u)$ and dominates the negative quadratic. A further cut bounds any intermediate position and the cost bounds follow by comparison and (46). The case $u=0$ is immediate.

Suppose now that (43) holds at length $M$, or just that the terminal position at $M$ is bounded by $D_0 W(M)$. Except with probability $O_{A_0}(e^{-A_0 k})$ there is some earlier acceptable length when $k$ is large. We give the simultaneous assertion needed here. On the interval $[0,M]$ use independent annular controls on $[0,1]$ and $[8^{i-1},8^i]$, $1\le i\le k$, about zero. Except with that probability some $l\in[k/4,k/2]$ has all coefficients bounded by $L_0 8^{\nu|i-l|}$, by the proof of (17) with the direction of indexing reversed. Take $L_0$ large depending on $A_0$. At $a=8^l$, the bound (45) costs at most $C(1+L_0)^C a^{C\nu}$. Take $\nu$ sufficiently small first that this is $o(\min(Q(a),W(a)))$ for fixed $L_0$. In particular the initial position is bounded in $a$ units. The velocity at depth $M$ in those units is bounded by
$$
 C(1+D_0)(M/a)^{-(1-\rho)/2},
$$
using (1) and the endpoint bound. This is at most one for sufficiently large $k$ after fixing $D_0$. Apply the deterministic proof of Lemma 4 on the path from $X_0$ to $X_M$, which is a geodesic for its two positions. The prefix of length $a$ has motion and absolute action bounded in its units by a constant depending on $L_0$ but independent of $D_0$ for large $k$. The innermost interval $[0,1]$ has precisely the correction estimate needed for the annular sum. This proves acceptability at $l$ on choosing $D_0$ large after $L_0$. For no acceptable length use $M=8^j$ with terminal position the actual destination. In units of $M$ its norm is at most $n^b$, which is absorbed by the same velocity decay since $j\ge n/8$. This proves the second line of (44).

For a **local** certificate when $k$ is first, use a ball of radius $R_k=C(1+k)^C W(M)$ about zero in $j$ units with constant large after $D_0$. Inside half that ball require existence of a confined geodesic through depth $M$ satisfying the visit and the specified first acceptable length, including just the following price comparison at a witnessing visit time $u$. Its price plus cost up to $u$ is at most the price at the visited point plus the confined cost from that point to itself over $[0,u]$, with zero cost at $u=0$. This is a local action test by compact exhaustion and projection in the completed probability space. This is necessary by (43) and ordinary optimality. For the probability bound, with failure $O_{A_0}(e^{-A_0 k})$ all unrestricted geodesics for endpoints within $D_0 W(M)$ lie in the half ball, by the motion tail. At the visited point the constant-position endpoint trial in (45) also has a realizing geodesic in the half ball, by the same correction bound on $[0,1]$ and a kinetic exit estimate. These assertions are uniform in the visit time. Thus the preceding simultaneous argument applies to the confined witness, giving probability at most $C_{A_0}e^{-A_0 k}$. The trial in (45) only needs a geodesic between equal positions at the tested point. Take the whole space as certificate at bounded $k$ if necessary.

Enlarge the ball to radius $R'=4R_k+4R+4$ and condition on the time exterior through $M$ (the layers after $M$) and actions avoiding the open enlarged ball during $[0,M]$. Whenever the visit with first $k$ has positive conditional probability, the conditional probability of a visit to the enlarged ball during $[0,M]$ is bounded below by a fixed $p_*>0$. In fact a confined fast crossing between **all** endpoints in the $D_0 W(M)$ window with cost below $-(D_0+1)Q(M)$ has that conditional probability by spatial separation and the uniform fast connection of *Delta* §2. Use a sufficiently large $C$ in $R_k$. Keep the old start, its price and the old continuation after $M$. The old prefix costs at least $-D_0Q(M)$. An avoiding trip cannot beat this improvement since its price and action were available in the witnessing realization. This comparison can be made between conditionally independent samples of the same exterior. The local certificate and $E$ together are independent of this exterior and have probability at most the minimum in (44). Integrating gives the first line with $V_j e^{B_1 k}(1+R)^C$ replaced by a constant times the enlarged visit probability. In the original units that visit is included in the visit at index
$$
 j-k-\lceil C'\log(2+k)+C'\log(2+R)+C''\rceil ,
$$
using (1), or in the certain event at $-1$ if necessary. Here $C'$ can be fixed independently of $A_0$, since a fixed polynomial radius suffices in the certificate and the multiplicative constant can depend on $A_0$. Apply (41). The extra polynomial in $1+k$ is absorbed by the unit of slope reserved after (41). This proves (44). $\square$


### 9.2. A fixed-size fresh connection under the visit

Take $A_0$ sufficiently large compared with $B_1$ and $B_0$. Lemma 13 with $E$ certain gives, for some fixed $k_0$,
$$
 \mathbb P_B\{\text{visit and first }k\le k_0\}\ge 3V_j/4 .
$$
Here the infinite case is absorbed using $j\ge n/8$ and $V_j\ge e^{-B_0n}$. Thus $Y$ and $X_{s_j}$ are in a fixed bounded window in $j$ units by (43). In these units we can further impose
$$
 |S_{a,b}(x,y)|\le H_0(1+|x|+|y|),\qquad
             0\le a<b\le1,\quad x,y\in\mathbb R^2 ,
 \tag{47}
$$
on the fresh arm while keeping at least $V_j/2$ probability, for a sufficiently large fixed $H_0$. Here $S$ denotes the correction after subtraction of kinetic cost.

To see the locality needed for this assertion, use dyadic $L\ge1$ for $1+|x|+|y|\in[L,2L)$. A failure with positive correction implies that the cost confined to the ball of radius $M=100(H_0+L)^2$ exceeds the kinetic cost plus $H_0L$. The chance of this local event is at most $C\exp(-c(H_0+L)^c)$ by *Midpoints* §2, since the unrestricted correction has that bound for this threshold, and an exit above radius $M$ by any minimizing path would require an error covering kinetic excess of order $M^2$. Both assertions hold simultaneously over the durations since $q(l)(1+|\log l|)^C$ is bounded for $l\le1$. For a negative failure use existence of a confined path of that low cost inside radius $M$, or such a path inside radius $2^{a+1}M$ reaching radius $2^a M$, $a\ge0$. The latter has probability at most $C\exp(-c(2^a M)^c)$ by the same excess estimate with a cut at the excursion. These are local action tests. For the upper failure one may take rational times and endpoints witnessing an unrestricted strict violation by continuity, then use the confined tests there. Apply (44) with $k\le k_0$ to all these events. The polynomial in the certificate radius is summable against the displayed tails, with total tending to zero times $V_j$ as $H_0$ grows. This proves (47) on the asserted share of the visit.

### 9.3. Completing Theorem 12

Fix any target $u$ with $|u|\le R_0$ in $j$ units. The event just constructed gives bounded $Y,X_1$ in these units and (47). Apply the local lowering coupling of *Braids* §3 to the fresh arm alone, on depths $[0,\tau]$ in the open ball about $u$ of radius $\xi/4$. Require a trip from $u$ to $u$ with cost at most $-M_0$ confined to the concentric ball of radius $\xi/8$. Here $M_0$ is a fixed large constant and then $\tau<1/2$ is fixed sufficiently small. The conditioning probability is uniformly positive by the same argument as (22), with $H=M_0/q_{s_j}(\tau)$. Both the ordering and the unchanged exterior hold almost surely in the coupling. Only the ordinary conditional marginal on the fast trip is needed here.

The new objective improves strictly on the old minimum. Indeed start at $u$, take the fast trip, join to the old $X_1$ over $[\tau,1]$ and retain the old continuation. The connector is bounded above by (47) and the bounded positions. The old prefix costs at least a fixed negative constant by (47), and the starting prices are controlled by (42). This fixes $M_0$ independently of $\tau<1/2$. Consequently a new minimizing path must visit the closed modification ball during $[0,\tau]$. If it starts outside $B(u,\xi)$ and first touches at $w$ at depth $a\le\tau$, then $a>0$. Up to the first touch the action is the old one. Its price plus action from a start $x$ is at least
$$
 -C(1+|x|^2)+|x-w|^2/(2a)-H_0(1+|x|+|w|).
$$
But starting at $w$ and going from $w$ to $w$ up to that time costs at most a fixed constant including price, by (42),(47) and the ordering. Since $|x-w|\ge3\xi/4$, small enough $\tau$ makes the first display strictly larger, a contradiction. Thus the new winner lies in $B(u,\xi)$. Its law is dominated by the original law times the reciprocal conditioning probability. We obtain (39) with $V_j$ on the right, taking $\lambda_*$ to be half the uniform lower bound on that probability. All comparisons use the same fixed retained arm. They apply to each target with the same constants on the same good indices. Alternatively take a dense list of targets at half the radius.

The discarded fractions in Lemma 4 and (41) may be taken to sum to less than $\epsilon$. All probability estimates after fixing $A$ were bounds on its conditional measure, with no new exceptional set of retained prices. This proves Theorem 12. $\square$


## 10. Simultaneous dyadic splitting and the terminal collision law

### Theorem 14. Every heavy branch splits in the plane

Fix $\epsilon>0$, finite $B_0,K,b>0$ and an integer $l\ge1$. There is $\lambda>0$ such that with retained-price probability at least $1-C e^{-Kn}$ the following holds simultaneously for all level-$n$ squares $R$ of center norm at most $n^b$ and mass at least $e^{-B_0n}$. At all but $\epsilon n$ levels $0\le i<n$, every one of the $4^l$ descendants $l$ levels below the ancestor $Q_i$ of $R$ has mass at least $\lambda\mu(Q_i)$.

**Proof.** In Theorem 12 replace $\mathcal I_n$ by any deterministic set of distinct indices $j\le Cn$ with $j\ge c_0 n$ and $w_j\ge c_1 2^{-n}$ for $c_1\ge1$, of cardinality at least $c_2 n$. Only these properties were used there. In particular (41) holds at the same cost by summing to the largest such index, since $W_j$ is monotone and one may take $c_1\ge1$ for containment of the square. In (44) take $A_0$ large compared with $B_0/c_0$.

Discard the first $\epsilon n/4$ dyadic levels. At each remaining level choose the first $j$ for which $w_j$ is below $C_4 2^{-i}$, using a fixed $C_4$ large enough that
$$
 2\cdot 2^{-i}\le w_j\le C_4 2^{-i}.
$$
This is possible since consecutive ratios are bounded below. By (1) these indices have the stated linear bounds and bounded multiplicity, the latter also following directly from the displayed range. Given the terminal center $z$, its ancestor lies in $B(z,W_j)$. Each descendant has an interior disk of radius $\xi w_j$ for fixed sufficiently small $\xi$ depending on $l,C_4$, with center at distance at most $w_j$ from $z$. Apply (39) to the set of distinct indices with the exceptional fraction reduced for the multiplicity. This gives the conclusion. $\square$

The result survives conditioning on a collision at the **last** scale. We make the quantitative implication explicit. Put $P_i=\mathbb E\sum_{Q\in\mathcal D_i}\mu(Q)^2$ for either choice of retained arm, $\mathcal D_i$ denoting the level-$i$ squares. Under $\nu_n$ choose $(A,Q_n)$ with weight $\mu(Q_n)^2/P_n$ relative to the retained law and counting measure. Observe its whole ancestry. At level $i$ let $p_{i,c}$ be the four conditional mass fractions at the visited node and
$$
 W_i=\sum_c p_{i,c}^2,\qquad
 \xi_{i,c}=p_{i,c}^2/W_i,\qquad
 L_i^*=-\log_2 W_i .
$$
Here $W_i$ denotes the splitting statistic from Track 211, replacing the width envelope of §9. Let $\nu_n^0$ be the marginal on price and root, and $a_{i,c}^{(n)}$ the conditional probabilities of the children given price and ancestry under $\nu_n$. They are proportional to the sums of squared **terminal** masses inside those children.

### Theorem 15. Exact entropy cost and a pathwise restriction at contact

With $\mathrm{KL}_2$ measured in bits,
$$
 -\log_2(P_n/P_0)
 ={\rm KL}_2(\nu_n^0\Vert\nu_0)
 +\sum_{i<n}\mathbb E_{\nu_n}
 \left[L_i^*+{\rm KL}_2(a_i^{(n)}\Vert\xi_i)\right].
 \tag{48}
$$
Under $k$-contact, for every $\epsilon>0$,
$$
 \nu_n\left\{\sum_{i<n} L_i^*>(d(k)+\epsilon)n\right\}
 \le C\,2^{-\epsilon n}.
 \tag{49}
$$
Simultaneously, for any fixed $\epsilon_0>0$ there is $\lambda>0$ such that, with $\nu_n$-probability at least $1-Ce^{-c n}$, every child has mass fraction at least $\lambda$ at all but $\epsilon_0 n$ levels. This last assertion is unconditional.

**Proof.** Start another probability $\omega_n$ with $\nu_0$ and follow the child probabilities $\xi_i$. Then
$$
 \frac{d\nu_n}{d\omega_n}=\frac{P_0}{P_n}\prod_{i<n}W_i .
 \tag{50}
$$
This follows by multiplying the fractions and canceling the squared masses. Zero-mass branches are irrelevant. Taking logs and applying the chain rule gives (48). On the event in (49) the density is at most $C 2^{-\epsilon n}$ by the contact estimate. For the last assertion use Theorem 14. Bad prices cost at most $Ce^{-Kn}/P_n$. Squares outside $n^b$ cost at most the ordinary position tail divided by $P_n$. The squared mass sum on light squares is at most $e^{-B_0n}$. Take $b,K,B_0$ large and use $P_n\ge c4^{-n}$ by localization. $\square$

**A numerical target without the product of means.** For $0\le u\le1/4$ write
$$
 D(u)=-\log_2\left((1-3u)^2+3u^2\right).
$$
If the smallest child fraction is at least $u$, then $L_i^*\ge D(u)$ by convexity. Thus at contact the fraction of these levels is at most $(d(k)+\epsilon)/D(u)$ outside the exponential exception in (49), when $u>0$. Conversely if for all laws along a subsequence the fraction is at least $f$ with $\nu_n$-probability $e^{-o(n)}$ or larger and $fD(u)>d(k)$, this rules out contact. For frequency tending to one the sufficient strict thresholds on $u$ are
$$
 u>\frac{3-\sqrt{12\,2^{-d(k)}-3}}{12}=
 \begin{cases}
 0.0855947\ldots & k=1/4,\\
 0.0720579\ldots & k=2/7,\\
 0.0548277\ldots & k=1/3 .
 \end{cases}
 \tag{51}
$$
These are sufficient conditions based on the worst possible arrangement of the other three masses. In fact (48) permits adding the nonnegative entropy costs of changing the root and the transitions. Theorem 14 supplies positive $u$ at each fixed frequency below one but gives no lower bound of the size in (51). The last line is a benchmark, since *Pulses* already excludes contact there.

### Corollary 16. Uniform decay near graphs

For each finite Lipschitz bound $M$ there is $\alpha_M>0$ such that outside retained-price probability $Ce^{-c n}$,
$$
 \sup_{\mathcal G}\mu\{x:\ {\rm dist}(x,\mathcal G)\le2^{-n}\}
       \le C 2^{-\alpha_M n}.
 \tag{52}
$$
The supremum is over graphs of Lipschitz functions with constant at most $M$ in arbitrary orthonormal coordinates in the plane. The bound also holds in expectation, decreasing the power if needed. The graphs may be chosen after observing $A$.

**Proof.** For each square of side $a$ some descendant at a fixed depth $l=l(M)$ stays at distance at least $c_M a$ from the graph. For example take two points at distance $a/4$ from its center in opposite vertical directions in the coordinates of the graph. At least one has vertical gap at least $a/4$, hence distance at least $a/(4\sqrt{1+M^2})$. Take a sufficiently fine descendant containing that point. On the levels $i=0,l,2l,\ldots$ ending a bounded number of levels before $n$, at every good node of Theorem 14 this excludes at least fraction $\lambda$ of its mass from the tube. To make the iteration precise, follow a $\mu$-distributed branch, discarding the designated descendant at good nodes, and multiply its surviving weight by $(1-\lambda)^{-1}$ on each such step. The expected weight is at most one by conditioning on each node. A surviving heavy branch to the tube must have at least $n/(2l)$ such steps, using $\epsilon<1/(4l)$ in Theorem 14. The corresponding probability is at most $(1-\lambda)^{n/(2l)}$. Light squares inside the cutoff ball have total mass at most $C n^{2b}4^n e^{-B_0 n}$. For the mass outside the ball apply Markov to its stretched exponential expectation. Choose $B_0,b$ large. All exceptions are independent of the graph. The expectation conclusion follows using the trivial bound one on the exceptions, or the same deterministic bound on the outer supremum. $\square$

This improves the qualitative line exclusion considered in Track 196 §2 on the diagonal. The power is unspecified and may be small. The two-dimensional assertion here is uniform over the direction of a missing strip and over branches carrying collision weight.


## 11. An area test with a strict margin at equality

There is a way to count the contribution of the fourth child without requiring a lower bound on it. At a visited node label the children by $00,01,10,11$, identified with the vertices of the unit square. Draw three independent labels $C_1,C_2,C_3$ from the **ordinary** conditional child probabilities $p$, with the node and retained price fixed. Write
$$
 T(p)=\mathbb E\big[\det(C_2-C_1,C_3-C_1)^2\big]
 =6\sum_{a<b<c}p_a p_b p_c
 =6\det\big({\rm Cov}(C_1)\big).
 \tag{53}
$$
This is also the probability of seeing three distinct children. All nondegenerate triangles on this square have twice-area one. The covariance identity follows by taking the determinant of the second moment matrix of $(1,C_1)$, first by the Schur complement and then by expansion in triples of columns. Define $\overline T_n=n^{-1}\sum_{i<n}T(p_i)$ on the ancestral path in §10.

### Theorem 17. A necessary deficit in the frequency of triangles

Fix $k\in[1/4,1/3]$. There are uniform constants $c,c'>0$ such that at $k$-contact, for either the stationary or the point experiment,
$$
 \nu_n\left\{c\le\overline T_n\le \frac3{16} d(k)-c\right\}
     \ge 1-C e^{-c'n}.
 \tag{54}
$$
The positive lower bound alone holds without contact. In particular at the quarter **even reaching $3/20$ in the limit** on sets of subexponentially small or larger terminal Palm probability, along a subsequence for every $D$, suffices to prove $\kappa_+<1/4$. The corresponding number at $2/7$ is $1/8$. The same conclusions hold with a limsup of the terminal Palm expectations reaching these numbers.

**Proof.** We need the sharp pointwise inequality
$$
 T(p)\le \frac3{16}\left(-\log_2\sum p_a^2\right),
 \tag{55}
$$
strict except at a vertex and the uniform law. More precisely at fixed $W=\sum p_a^2$ the maximum is
$$
 T_{\max}(W)=6u^2(3-8u),\qquad
 u=\frac{3-\sqrt{12W-3}}{12}.
 \tag{56}
$$
To verify this, fixing the sum and sum of squares reduces maximization of the third elementary symmetric polynomial to maximization of $\sum p_a^3$, by Newton's identities. Put $v_a=p_a-1/4$. On the whole sphere $\sum v_a=0$, $\sum v_a^2=W-1/4>0$, the cubic has extrema with two distinct coordinates in value, since each coordinate solves the same quadratic by the multiplier equation. Zero sum leaves multiplicities $1+3,2+2,3+1$. The positive maximum has a single large coordinate, the other three being equal. This solution is feasible for every $W$ in the stated range and has probabilities $(1-3u,u,u,u)$. The case $W=1/4$ is immediate. This gives (56).

Now $W=1-6u+12u^2$. As a function of $D=-\log_2 W$ in $(0,2)$ the derivative of $T_{\max}$ is $6(\log 2)uW$. This increases strictly since $(uW)'=(1-6u)^2$ in $u$. The chord from $(0,0)$ to $(2,3/8)$ gives (55) with the strictness asserted. In particular the linear coefficient here is optimal over arbitrary probability vectors.

To gain a strict margin in (54), use Theorem 15 with $\epsilon_0=1/10$, reducing its $\lambda$ if necessary so that $0<D(\lambda)<1$. At least $9n/10$ terms have $L_i^*\ge D(\lambda)$ and $T(p_i)\ge24\lambda^3$. For $\epsilon\le1/100$ in (49) at most $0.54n$ terms can have $L_i^*>3/2$. Consequently at least a third of all levels have $D(\lambda)\le L_i^*\le3/2$, where the difference between the chord and (56) has some strictly positive minimum $g$. On the intersection of the two good events,
$$
 \overline T_n\le \frac3{16}(d(k)+\epsilon)-g/3 .
$$
Choose $\epsilon$ small after $g$. This proves (54) and the criteria, since $T$ is bounded and failure of the strict exponent bound produces a contact law. $\square$

A version with three fresh draws actually made at each visited node has the same necessary deficit, decreasing the constants. Use independent draws across levels conditional on the ancestry and price. The ordinary bounded-variable exponential inequality controls their empirical mean about $\overline T_n$.

The statistic (53) sees only child labels. For **actual positions** $U_1,U_2,U_3$ independently drawn from the winner measure restricted to the node, normalized to unit side, the corresponding expected squared determinant is $6\det({\rm Cov}(U_1))$ by the same expansion or by independence in the determinant formula. It is bounded below by a uniform positive constant at all but an arbitrarily small fixed fraction of levels with exponentially high terminal Palm probability. Indeed apply Theorem 14 at depth three to the corner descendants at lower left, lower right and upper left. In that order the determinant is at least $(3/4)^2-(1/8)^2$, and the probability of that ordered triple is at least $\lambda^3$. This distinguishes a genuine planar spread from a possible discretization effect. The numerical upper test (54) uses the **labels**.


## 12. Detecting the retained side inside the winning slabs

The finite-slab bounds give a second observable on the actual two-copy experiment. It can be measured by resampling **one finite time slab** per trial, with no price data outside it. In the stationary case the observations use the layers generating $H_D$, so they carry more information than the price alone.

Use the true $k=2$ sample of Theorem 10 and retain one of its two fresh arms, say the first. Below we write $k$ for the candidate growth exponent instead of the copy number. At the translated center of the common square define
$$
 R_i=\left[\log\frac{f_i(F_i)}{f_i(G_i)}\right]_{-3\ell_i}^{3\ell_i}
 \quad\text{on }E_i(F_i,G_i)\cap\{f_i(F_i)f_i(G_i)>0\},
 \qquad R_i=0\text{ otherwise}.
 \tag{57}
$$
Brackets truncate to the indicated interval. This is an observable of the two faces, antisymmetric in them. A positive value means the retained face has higher probability of passing the test with a fresh partner than the observed fresh face does. The truncation controls omitted indices, with no lower bound on an individual nonzero success probability.

### Theorem 18. Directional bias on a single sequence of ordinary slab pairs

There is $\theta>0$ uniform in $D$ such that at $k$-contact, $1/4\le k\le1/3$, for every sufficiently large fixed $m$ and all sufficiently large $N$ depending on $m$,
$$
 \mathbb P_{\rm collision}\left\{
   \sum_{i<N} R_i\le [2(1-d(k))+\theta] L
                 \right\}\le C e^{-c mN}.
 \tag{58}
$$
This holds for either retained price and for either choice of the observed fresh arm. Thus in the stationary experiment an upper bound $2/5+o(1)$ on the left-hand normalized sum on events of probability at least $e^{-o(N)}$ along a subsequence, for arbitrarily large fixed $m$ and every law, suffices to exclude quarter contact. At $2/7$ replace $2/5$ by $2/3$. These tests need no numerical estimate on $\theta$.

**Proof.** Decrease $\theta_0$ in (32) to at most $1/4$. For each block the $(F_i,G_i)$ marginal under $\Pi_i^{(2)}$ has density $f_i(F_i)p_i/J_i$ with respect to $\Pi_i^{(1)}$. Both degrees are positive almost surely there by conditioning and symmetry. Upper truncation of the log ratio adds at most $e^{-3\ell_i/2}$ to its inverse square-root exponential, and lower truncation only helps. Thus (10),(32) give
$$
 \begin{split}
 \mathbb E_{\Pi_i^{(2)}}e^{-R_i/2}
 &\le \frac{p_i}{J_i}\,
 \mathbb E_{\Pi_i^{(1)}}\sqrt{f_i(F_i)f_i(G_i)}
       + e^{-3\ell_i/2}\\
 &\le C m^C\,\delta_i^{1+\theta_0}/\beta_i ,
 \qquad \beta_i=b(t_{i+1})/b(t_i).
 \end{split}
 \tag{59}
$$
Here $\beta_i$ is bounded above by (1). For each retained set in (37) take the product. Since $\ell_i,|\log\beta_i|\le C m$, omitting the missing terms costs at most $e^{CN}$. The retained product moment is bounded by
$$
 \exp(CN\log m)\, e^{-(1+\theta_0)L}/b(t_N)
 \le C\exp(CN\log m)\, e^{-(1+\theta_0-d(k))L}
$$
by contact and (2). The omitted $R_i$ have total absolute value at most $CN$. Apply exponential Markov to the retained sum at the threshold in (58) increased by $CN$, and apply (37) with $\eta=1/2$. This gives the bound
$$
 C e^{-c mN}+
 C\exp\left(-(\theta_0-\theta/2)L+
                    CN\sqrt m+o_m(N)\right).
$$
Take $\theta=\theta_0$, use $L\ge c_0 mN$, and take $m$ large before $N$. This proves (58). $\square$

In particular a weighted fraction at least $\theta/(3-2(1-d(k)))$ of the blocks must have $R_i/\ell_i>2(1-d(k))$, with weights $\ell_i/L$, off the exception in (58). This conclusion follows directly from the cap in (57). The intensity of the asymmetry in this test is measured on the cut slabs themselves. Equations (4) and (28) instead use prediction from entire arms and the point experiment. Symmetry of an unconditioned pair does not bound the bias under the squared-mass weighting.


## 13. Measuring the conditional mass with independent trials on the observed slabs

This section gives a two-sided logarithmic approximation. The approximant uses the **observed** retained slabs. Replacing their statistics by their averages in independent experiments would require another argument.

At width $r=w(t_N)$ use the notation of §8. For $a=1,2$ give the pair consisting of the whole retained field and a square $R$ density $\mu(R)^a/P^{[a]}(r)$ relative to its original field law and counting measure, where $P^{[1]}=1$, $P^{[2]}=P(r)$. Denote this law by $\nu^{[a]}(r)$. The extra layers of the retained field do not affect the conditional law of each fresh sample given its price. Put
$$
 U_i(R)=\min\{B m,\log(1/f_i(F_i(R)))\},
 \qquad S(R)=\sum_{i<N}U_i(R),
 \tag{60}
$$
where $F_i(R)$ is the retained slab translated to the center of $R$, zero degree gives the cap, and $B$ is a sufficiently large absolute constant.

### Theorem 19. Approximation on both the ordinary and collision laws

For every $\epsilon>0$, all sufficiently large fixed $m$ and all sufficiently large $N$,
$$
 \nu^{[a]}(r)\left\{\left|\log(1/\mu(R))-S(R)\right|>\epsilon L\right\}
    \le C_\epsilon e^{-c_\epsilon mN},
 \qquad a=1,2 .
 \tag{61}
$$
The constants can be chosen uniformly over laws and over the two choices of price.

**Proof.** Lift the sample to the true $a$ winners of Theorem 10. For given $R$ and admissible set $I$ define
$$
 M_I(R)=\prod_{i\in I} f_i(F_i(R)),
$$
where $F_i(R)$ is the retained slab translated to the center of $R$. For each **fixed** $R,I$, given all retained layers, the probability of the $a$ fresh samples satisfying every required slab test on $I$ is $M_I(R)^a$. Thus the subprobability of a good true sample with this square and chosen set has density at most
$$
 \frac{\min\{\mu(R)^a,M_I(R)^a\}}{P^{[a]}(r)}
 \tag{62}
$$
relative to the retained field law, before summing in $R,I$. In particular both logs are finite almost surely on this subprobability.

For every fixed $v>0$ the true probability on the good event of
$\mu(R)>e^{vL}M_I(R)$ is at most $2^N e^{-avL}$ by (62), summing the $\mu^a$ bound with its gain. For $\mu(R)<e^{-vL}M_I(R)$ the reverse bound gives
$$
 e^{-avL}\,\frac{1}{P^{[a]}(r)}
 \sum_{R,I}\prod_{i\in I} Z_i^{(a)}
 \le \exp\left(-avL+C N\sqrt m+o_m(N)\right).
 \tag{63}
$$
Here sum only over the polynomial position cutoff of Theorem 10. The last inequality is the calculation of (37) with $\eta=1/2$. This gives the two-sided logarithmic comparison to $M_I(R)$ with exponential accuracy for large $m$. In particular small conditional probabilities of the global selection given the slab tests cannot accumulate an extra linear cost on a typical true sample.

To remove the dependence on $I$ use (10). Under $\Pi_i^{(a)}$, for $u\ge0$,
$$
 \Pi_i^{(a)}\{\log(1/f_i)>Bm+u\}
 \le e^{Cm-aBm-au}\le e^{-m-u}
$$
by taking $B$ large. Thus the log moment at parameter $1/2$ of the excess above the cap is at most $C e^{-m}$. Under the product on $I$ the chance that the excesses sum to more than $vL$ is at most $\exp(CN e^{-m}-vL/2)$. This can be used in (37) with $\eta=1/2$, still giving exponential decay in $mN$ for large $m$. The missing terms in the capped sum total at most $4BN$. Taking $v=\epsilon/4$ proves (61). $\square$

The rate in this argument matters. The untruncated variables under the independent product have means of order at most $m$, and the centered variables divided by $m$ have uniformly bounded exponential moments near zero. The resulting elementary concentration estimate for a deviation of size $\epsilon L$ gives $e^{-c_\epsilon N}$. Even the single-copy comparison can charge $e^{CN\log m}$, too much at this rate. Thus independence of the slabs before selecting a center does not justify substituting their conditional means in (61).

## 14. Reflection at an ordinary winner

There is a way around the concentration problem for **mean** information in the stationary experiment. It uses a different feature of a point selected by minimization. Reversing the layers in a shrinking symmetric interval about the cut can send the winner far away. Nevertheless the two *minimum values* are close at most scales on average. We can then insert the same two fast crossings to give the two experiments exactly the same new winner.

Use the original probability space of the time layers, including the remote past for the stationary price. Let $\mathcal E_j$ be the time exterior of $[-s_j,s_j]$. Write $\mathcal J_j$ for the measure preserving involution interchanging the two depth-oriented arms up to depth $s_j$. The layers outside are unchanged. In the stationary case recompute the price using these layers. The anchor at the cut is immaterial. For comparing minimum values use a common anchor for the incoming price at time $-1$ and evolve it without subtracting any further constants.

### Lemma 20. A common winner after two local changes

There is $C_*>0$ with the following property. For every event $B$ of positive probability in a fixed $\mathcal E_{j_0}$ there are arbitrarily large $j>j_0$ and a subprobability $\lambda_j$ on the field with
$$
 \lambda_j(\Omega)\ge C_*^{-1}\mathbb P(B),\qquad
 \lambda_j,\ (\mathcal J_j)_*\lambda_j\le C_*{\bf1}_B\,\mathbb P,
 \qquad
 Y(\omega)=Y(\mathcal J_j\omega)\quad\lambda_j\text{-a.e.}
 \tag{64}
$$
Neither the constants nor the permitted event $B$ depend on a fine mesh. In particular as $B$ gets rare the cost *relative* to its probability stays bounded. This is a one-winner assertion.

**Proof. Step 1, regularity before changing the fields.** In $j$ units use the grid of unit squares, and let $z$ be the center of the square containing the ordinary winner. For later use, regularity at $z$ means (17) on both sides, including the negative indices for the remote past in the stationary experiment. For these remote indices use only the past, or add unused independent layers on the other side. The coefficients on the inner annuli can and will be symmetric maxima over both arms. Thus this condition at a given center is invariant under $\mathcal J_j$. At a regular center the path of a winner in its square stays in a bounded window up to depth one on both sides. This follows by the descent of Lemma 4, using remote sources on the stationary side as in Theorem 10. Its action on the central two units is bounded in absolute value by the correction estimate, optimality and the endpoint bounds. Joining the same two endpoints in the reflected field also costs at most a constant, by connecting through the center at the cut.

Here are details on using randomly located grid centers. Take $j$ through $\mathcal I_n$ and approximate the winner by the center of its side-$2^{-n}$ square. The possible centers on the $w_j$ grid lie within two widths of this approximation. In (17) use coordinates about the approximation. Moving the origin by two widths changes the logarithmic position factors in annulus $i$ by at most $C(1+|i-j|)$ inside the power, by (1). The same deterministic conclusions hold with fixed enlarged constants, or one may take a smaller $\nu$ first and absorb the polynomial loss. In particular one may use actual coefficient bounds centered at the grid centers, defined by the supremum of the normalized corrections. Use the exponential estimate in Lemma 4 and a union bound over the fine grid in $|x|\le n^b$ for a fixed sufficiently large $b$. With probability tending to one the ordinary winner has regular grid centers at all but $1/20$ of the indices. The position cutoff can be enforced in advance, with error tending to zero. All these probabilities of exceptional **samples** still tend to zero conditional on any fixed $B$.

At index $j$ require also regularity at the grid center of the winner in $\mathcal J_j\omega$ in the reflected field, with the same position cutoff. The fields for different tests now differ. We use only their average failure probability conditional on $B$. Each has the original conditional law since $\mathcal J_j$ fixes the exterior, so this average is at most $1/20+o_B(1)$ as well. If the two minima in common normalization are $Z,\widehat Z$, then on joint regularity
$$
 |Z-\widehat Z|\le C q_j .
 \tag{65}
$$
Use the original path outside the central interval and reconnect inside to get one bound. For the other use the reflected winner at its **own** regular center. No distance bound between the winners has been used.

**Step 2, the two pins.** At the center $z$ chosen by the original winner use the two pin intervals of *Midpoints* §4 in $j$ units, of length $1/8$ centered at depths $1/2$ on the two sides. Write $b_j=q(s_j/8)/q_j$, bounded above and below. Work with a large fixed strength $H$ in the units of the pin interval. Use on each the fast-trip kernel of §5, now at threshold $-H$ in those units and open modification radius $H$ in the corresponding spatial units. Require that the new layer be a pin in the sense of *Midpoints*, “Two fast layers” and the preceding pin lemma. Also require the lower subinterval bound of *Pairs* used in (21). To be precise, we use the following properties in the short units.

* The zero-to-zero cost is at most $-H$.
* Every subinterval correction with endpoint norms at most $H^4$ is at least $-H-C(1+\log H)^C$.
* Any two paths across the pin staying within $H^4$ and each saving at least $(1-\epsilon_p)H$ relative to its endpoint kinetic cost meet, for a fixed $\epsilon_p>0$.

The proof of the pin lemma bounds the failure of its meeting condition by $o(p_j(H))$ in the ordinary law, by disjoint occurrence. The second requirement has the same error by *Pairs*. The confined fast trip costs probability at least $p_j(H)/2$ with $p_j$ interpreted in the pin units. Consequently availability, meaning at least half probability of all the requirements under the kernel given the old layer, fails with probability $o_H(1)$ at a deterministic center. This estimate is uniform over scales. For every possible fine grid square from Step 1, test both kernels at **all** the boundedly many candidate centers at each index. These tests grouped by index are independent across indices. A binomial estimate followed by the same union bound gives, for fixed sufficiently large $H$, availability on both sides at all but $1/20$ of the indices at the original winner, except for samples of probability tending to zero. The choice of $H$ may be made after the regularity constants of Step 1.

Averaging conditional on $B$ therefore supplies some $j\in\mathcal I_n$ with joint regularity, cutoffs and availability on at least half the conditional probability space for large $n$. Keep just these inputs, apply the kernels independently in the two intervals and keep successful outputs. Their subprobability $\lambda_j$ has mass at least $\mathbb P(B)/8$. Reflecting an output is the same as making the interchanged changes in the reflected input. This describes the two outputs pathwise and requires no symmetry of the kernel as a function of its old layer.

**Step 3, forcing both optimal paths.** Use $j$ units centered at $z$ and divide values by $q_j$. Insert the two fast connections and join to the original path at depths one, using bounded-cost connections including the one between the pins. Both new minima, one in each orientation, are below the corresponding old minima by at least
$$
 2 b_j H-C .
 \tag{66}
$$
For the reflected orientation the trial uses the same exterior as the original path and the interchanged pin crossings, with (65) to measure the saving. All short ordinary connections have bounded corrections at $z$.

In either orientation reconstruct an old path from the new minimizer as in (23), replacing the segment between first and last contacts with each modification ball in its interval. The old correction for such endpoints is at most $C(1+\log H)^C$ by (15). Thus each replacement costs at most $b_j H+C(1+\log H)^C$. By (66) the new path contacts **both** balls, and the reconstructed old path has slack at most $C(1+\log H)^C$ for the entire old problem. The latter path still contains a contact in each pin.

We detail the position control needed for using the meeting condition. Start at one retained contact, of norm at most $CH$, and follow the reconstructed path outwards toward the source on that side. This portion has at most the same slack for its own starting point. The proof of (16), with the time origin shifted by a depth in $[7/16,9/16]$, gives positions of norm at most $C(1+H)$ over the next unit. Indeed for lengths $a\ge1$ the same coarse annular sum applies, since the added shift is bounded by one and the initial annulus has bounded correction coefficient. Before taking a square root the bound on kinetic excess can be written
$$
 J_a\le C a^{\gamma_1}(1+|x|^2+|v_a|^2)+C(1+\log H)^C .
$$
The extra slack is additive. Half-length descent thus costs at most $C(1+|x|+(1+\log H)^C)$ in speed at unit length. The terminal velocity is bounded by $C(1+|x|)$ for large $n$. For the stationary side, extend the reconstructed portion from the outer time $-1$ to a remote source by a geodesic realizing its incoming price up to the common additive constant. The same slack comparison to an optimizer from the contact holds for large remote durations by *Rays* stabilization at the contact and at the extension point, using a countable exhaustion by compact sets. This proves the claimed bound out to the outer end of each pin. Between the two contacts the reconstructed portion also has the same slack for its two endpoints. Its duration is bounded above and away from zero. The chord comparison using (15) on both sides and a cut at any intermediate time bounds all these positions by $C(1+H)$. Thus the endpoints of both full pins have this bound, also for the new path.

Inside a replaced portion the new path is a geodesic. At a putative excursion to radius $H^3$ in short units split its action at the first hit. The two lower correction estimates above would charge at most $2H+C(1+\log H)^C$ against a kinetic excess at least $cH^6$. The ordinary chord between the contact endpoints is available in the new field at its old cost or less, a contradiction. This proves confinement within $H^4$ on both full pins. Finally replace the **whole** pin intervals in the new optimizer by old geodesics. The old corrections at the endpoints are at most $C(1+\log H)^C$ in absolute value. The new corrections are at least $-H-C(1+\log H)^C$ in short units. By (66) each of the two new crossings must therefore save at least $H-C(1+\log H)^C$ in those units. Choose $H$ large enough for the asserted meeting condition.

The new minimizers in the two orientations, after identifying their central layers by reflection, meet in each of the two pins. Between the meetings their paths minimize in the same field. Absence of interior bubbles as in *Midpoints* gives agreement at the cut. Equivalently splice the portion between meetings and use uniqueness of the chosen global path. Absolute continuity holds for each fixed grid center before summation below. This gives equality of the two new winners. The position of that winner is within $C_H$ widths of $z$, by the bound between the contacts.

**Step 4, domination.** For fixed grid center the product output has density at most $C_H$ under the original layer law before input and output restrictions. It preserves $B$. Sum the restricted outputs over centers. For almost every output at most $C'_H$ centers are possible by the bound on the new winning position. This proves the first domination in (64). The second follows by invariance of the field law and of $B$ under the reflection. In particular all almost sure uniqueness and path properties used on the outputs hold already for each fixed center, before summation. The arbitrarily large choices of $n$ finish the proof. $\square$


### Theorem 21. Vanishing mean for odd observations at fine scales

Let $D$ be fixed. Let $V_n$ be any uniformly bounded real observations of the field with the following property. For each fixed $j$, on fields for which $Y(\mathcal J_j\omega)=Y(\omega)$,
$$
 |V_n(\mathcal J_j\omega)+V_n(\omega)|\le e_{n,j},\qquad
 \lim_{n\to\infty}e_{n,j}=0 .
 \tag{67}
$$
Almost sure assertions for each $n,j$ suffice. Then $V_n$ tends weakly to zero in $L^2$. In particular this holds for any bounded antisymmetric test of the two layers of vanishing duration adjacent to the cut, observed relative to the ordinary winning position or its cell. It holds also for normalized sums over fixed-length logarithmic blocks with uniformly bounded summands and $o(1)$ total weight on each fixed initial segment.

**Proof.** Let $V$ be a weak limit on any subsequence with a weak limit. For every $B$ as in Lemma 20 use the corresponding fixed $j$ and measure from that lemma. Its density and that of its reflection are in $L^2$. Equation (67) gives
$$
 \int V\,d(\lambda_j+(\mathcal J_j)_*\lambda_j)=0.
 \tag{68}
$$
The union of the increasing exterior sigma fields generates the full field up to completion. Indeed it gives costs up to the cut on either side by continuity at positive durations, then across the cut by composition. The causal height uses only these data. If $V>\delta$ on a set of positive probability for some $\delta>0$, approximate this set in probability by some $B$ from a fixed exterior, to arbitrarily small error relative to $\mathbb P(B)$. By (64) the last integral is at least
$$
 2\delta C_*^{-1}\mathbb P(B)
 -2C_*(\delta+\|V\|_\infty)\mathbb P(B\cap\{V\le\delta\}),
$$
strictly positive for sufficiently good approximation. Apply the same argument to $-V$. Every weak limit is therefore zero, proving the assertion by weak sequential compactness of bounded sets in $L^2$. $\square$

The assertion includes convergence in mean against every fixed bounded weight on fields. It gives no quantitative control for weights that change with $n$, such as the two-copy density $x_n/P_n$.

### Theorem 22. Strict Shannon bound for the stationary height

For either experiment there is a uniform $\alpha>0$ such that
$$
 \boxed{\quad
 \liminf_{n\to\infty}\frac{\mathbb E H(\mu,\mathcal D_n)}{n\log2}
 \ \ge\ 1+\alpha .
 \quad}
 \tag{69}
$$
Here $H(\mu,\mathcal D_n)=\sum_R\mu(R)\log(1/\mu(R))$. For each law, on the ordinary experiment, almost surely
$$
 \limsup_n \frac{-\log\mu(Q_n(Y))}{n\log2}\ge1+\alpha .
 \tag{70}
$$
The same lower bound holds for the limsup of the normalized grid entropy for almost every retained price. These are limsup assertions on individual samples.

**Proof.** Keep $B$ from (60) large. Write $S_F,S_G$ for (60) evaluated with the actual retained and fresh layers respectively, at the same ordinary winning square. For fixed $m$ the bounded variable $(S_F-S_G)/L$ obeys (67) as $N\to\infty$, since only a bounded initial segment can straddle or precede the fixed reflection boundary. In particular its expectation against any fixed bounded weight tends to zero.

Under the independent one-pair law given success in block $i$, (32) yields
$$
 \mathbb E_{\Pi_i^{(1)}}\exp(-(U_i^F+U_i^G)/2)
 \le C\delta_i^{1+\theta_0}+2e^{-Bm/2}
 \le C'\delta_i^{1+\theta_0}.
$$
The cap error follows by bounding either factor by one. Increase $B$ once using $\ell_i\le Cm$. Multiplying over retained blocks, using exponential Markov and (37) with $a=1$ copy, gives
$$
 \mathbb P\{(S_F+S_G)/2<(1+\theta_0/2)L\}\le C e^{-c mN}.
 \tag{71}
$$
Indeed the omitted terms are nonnegative, the missing $\ell_i$ sum to $O(N)$ and the comparison costs $O(N\log m)+o_m(N)$ in the exponent. Fix $\epsilon=\theta_0/8$ in (61), and take $m$ sufficiently large and fixed from now on.

Consequently for any fixed measurable event $B'$ in the original sample, with $R$ its ordinary winning square of side $w(t_N)$, and sufficiently large fixed $M_0$,
$$
 \liminf_N\mathbb E\left[
 {\bf1}_{B'}\min\left(M_0,\frac{-\log\mu(R)}L\right)\right]
 \ge (1+3\theta_0/8)\mathbb P(B').
 \tag{72}
$$
Indeed $S_F/L$ and $S_G/L$ are uniformly bounded. Use (61) to replace the capped variable from below by $S_F/L-\epsilon$ off a vanishing exception, use weak convergence on the difference, then (71) on the average.

To pass to all dyadic levels choose $N$ so that $\log(1/w(t_N))$ differs from $n\log2$ by $O(m)$, possible by (1). The two grids have bounded mutual intersection counts for fixed $m$. At an ordinary point the chance that the two cell masses differ by a factor exceeding $e^u$ is at most $C_m e^{-u}$, even conditionally on the price. For each intersecting pair charge the smaller cell mass to $e^{-u}$ times the larger and sum in each order. Thus (72) passes to all dyadic levels by the cap and the ratio of the two logarithms tending to one. Taking $B'$ certain proves (69). Reverse Fatou for the capped variables gives (70), by testing on any event where the limsup is strictly smaller. Taking conditional expectations given the retained price before reverse Fatou proves the last assertion, since (72) holds for each event measurable in that price. For example take $\alpha=\theta_0/4$. $\square$

The proof requires the order of quantifiers in (69). The constant in the bound is common to all the laws, while (68) was applied for a fixed law. No uniform convergence rate is asserted.

### Corollary 23. A required entropy gap for the stationary collision law

Under $k$-contact, for the ordinary law $\nu^{[1]}$ and terminal law $\nu^{[2]}$ on a dyadic mesh, one has
$$
 \liminf_n
 \frac{{\rm KL}(\nu^{[1]}\Vert\nu^{[2]})}{n\log2}
 \ge 1+\alpha-d(k).
 \tag{73}
$$
In particular at the quarter the gap strictly exceeds $1/5$. This yields a second criterion at equality, now using just the stationary price and the cell, with no reference to the opposite price. It suffices to show for every law that the liminf in (73) is at most $1/5$. At $2/7$ use $1/3$.

**Proof.** The log likelihood ratio is $\log P_n-\log\mu(Q_n)$. Take its ordinary expectation, then use (2),(69) and the contact lower bound. Equivalently under the ordinary law tilt by $\mu(Q_n)^t$, $0\le t\le1$. Denote the resulting normalized probability by $\nu_t$. Then
$$
 {\rm KL}(\nu^{[1]}\Vert\nu^{[2]})
 =\int_0^1(1-t)\,{\rm Var}_{\nu_t}(\log\mu(Q_n))\,dt .
 \tag{74}
$$
Integrate the second derivative of $\log\mathbb E_{\nu^{[1]}}\mu(Q_n)^t$ as in (31). The first derivative at zero exists since the ordinary conditional entropy is bounded above by the ordinary grid entropy, finite by the position tails. Thus a common upper bound $(2/5+o(1))n\log 2$ for these tilted variances along a subsequence for each law suffices at the quarter. $\square$


## 15. Detecting the reflection from outer layers

We strengthen (70) to a liminf statement. The distinction between an ordinary and a collision-selected winner will persist. We give details because a qualitative reflection at an unspecified random scale alone does not give concentration.

Use a large integer $n$, testing depths with indices at most $2n$, and write $g=\lceil\sqrt n\rceil$. Throughout this section a negligible error means a quantity bounded by $C_A n^{-A}$ for each fixed $A>0$. Constants in powers of $n$ needed for the estimates can be fixed independently of $A$ by using the stretched exponential bounds. We use both experiments of Lemma 20.

### Lemma 24. Prediction of the ordinary winner from the exterior

For $2g\le j\le 2n$, one can choose an $\mathcal E_j$-measurable position $\widetilde Y_j$ such that, with negligible error,
$$
 |Y-\widetilde Y_j|\le n^C w_{j-g}.
 \tag{75}
$$
This is a coarse prediction. The ratio $w_{j-g}/w_j$ can be large.

**Proof.** First replace the layers through depth $s_j$ on both sides by independent copies. With negligible error the winner of the copy has slack at most $n^{C_0}q_j$ in the old optimization, and conversely. Indeed keep the exterior positions and the winning position at the cut, and change the two short connections between these three points. Their kinetic costs cancel, and all four corrections have the asserted bound. Use the ordinary polynomial position cutoff on the two paths, and the global correction bound on the short layer with the position logarithm in short units at most $O(n+\log n)$. The price at the outer time is common. This comparison also preserves any constraints on the path strictly outside the replaced interval.

Here is the estimate excluding distant near ties at that slack. Put $l=j-g$, $T=n^{C_0}q_j$, $R=n^b w_l$ for sufficiently large fixed $b$. Cover the polynomial position window by grid squares of side $R$. For each center $z$ compare the optimum $V$ starting in its square with the first fresh piece of duration $s_l$ confined within $2R$ of $z$, with the optimum $U$ starting outside $5R$ and avoiding the open $3R$ ball for that piece. Include the given retained price. Except on negligible error these comparisons hold simultaneously at every center in the window.

* Every minimizing connection from a start in the window to the fresh endpoint moves less than $R/4$ on the tested piece. The relevant realizers in the square have an interior bend on it. Use *Midpoints* §§2,5 with a global parameter exponential in $n$ and mesh $\lceil n^2\rceil$, using units of $s_l$ and translation for the bends. The motion bound is simultaneous. The bend failure per center is at most $n^C e^{-c n^2}$ against at most $e^{Cn}$ centers. For the motion statement one may use the parameter $8^{C n}$ with $C$ large fixed.
* If the square has a point of slack at most $T$ and the true winner is at distance greater than $6R$ from the center, then $U\le V\le U+T$ with $V$ regular. Conversely $V<U$ forces the winner into the $6R$ disk, on the same motion and cutoff events.

Apply the relative discount argument in (11), with the square as the constraint in place of its single point and with interval length $T$. For the regular event the bound is at most $n^C(T/q_l)\mathbb P(V<U)$. When summing this bound, the sum of the strict probabilities on the motion and cutoff events is bounded by the disk overlap constant. Here one needs errors small enough **before** multiplication by the number of centers. The simultaneous motion and cutoff failures can be taken $O(e^{-K n})$ for arbitrarily large fixed $K$ by increasing the fixed polynomial powers, using the motion estimate with parameter $8^{C n}$ and the position tails. Thus the sum is bounded by a constant. The remaining factor $n^C q_j/q_l$ is negligible. This proves that the two coupled winners differ by at most $8R$ with negligible error.

Except on negligible exterior probability, some ball of radius $9R$ with rational center has mass greater than $1/2$ under the common conditional law given $\mathcal E_j$. Indeed otherwise two independent conditional draws would be farther than $8R$ with probability at least $1/2$. Choose the first such point from a fixed enumeration with default zero. A draw outside $18R$ of it entails at least half conditional probability of separation from the other draw by more than $8R$. This proves (75). $\square$

### Lemma 25. Regularity on shorter ranges of scales

Fix a small $\delta>0$. Consider a consecutive list $J$ of $K g$ indices, starting at $a\ge 5g$ and ending before $2n-g$, for a fixed positive integer $K$. At all but $\delta|J|$ indices, the original winner has a regular center as in Step 1 of Lemma 20, and both pin kernels there are available. The exceptional probability is negligible. The constants for regularity and the pin size can be chosen independently of $K$.

**Proof.** Use (75) at $a-2g$. Given that exterior, the winner lies within $n^C w_{a-3g}$ of a known position except for an error of negligible **unconditional** probability. A grid of mesh $\min_{j\in J} w_j/10$ covering this prediction window needs at most
$$
 n^C\exp(C(K+3)g)
$$
points by (1). For each point, use the annuli of indices $i\ge a-2g$ about it, independent of the exterior and independent over $i$. Use the proof of (17) on $J$, with exponential rate in $|J|$ as large as prescribed, and the independent availability tests on the bounded lists of neighboring centers as in Lemma 20. The volume factor just displayed is absorbed since $K\ge1$. There is no conditioning on success of (75) in these tests. The shift of center costs at most the logarithmic loss explained in Step 1 there.

For $i<a-2g$ there is no need for independence. Uniformly at all centers in the original polynomial position cutoff, the normalized annulus coefficients may be bounded by $n^{C'}(1+|i|)^{C'}$ with negligible error, by using the global bound centered at the origin and changing the position logarithm. For negative indices sum the stretched exponential tails with the additional polynomial in $|i|$. These coefficients satisfy (17) at all the tested indices for large $n$, since the index distance is at least $2g$. This gives the claimed bounds, taking the pin size large after the regularity constants. $\square$

### Lemma 26. Small predictable bias of an odd observation

Let $|V|\le1$ and suppose for every $j$ in such a list $J$,
$$
 V(\mathcal J_j\omega)=-V(\omega)\quad
       \text{if } Y(\mathcal J_j\omega)=Y(\omega).
 \tag{76}
$$
For each $\varepsilon>0$ there is a fixed $K=K(\varepsilon)$ such that uniformly for all these lists of length $Kg$ and all such observations,
$$
 \mathbb P\{|\mathbb E[V\mid\mathcal E_a]|>\varepsilon\}
 \quad\text{is negligible}.
 \tag{77}
$$
One may omit the first index of the list if desired.

**Proof.** Let $M_j=\mathbb E[V\mid\mathcal E_j]$. Suppose that $B=\{M_a>\varepsilon\}$ has probability at least $n^{-A}$ along a sequence, for some fixed $A$. The proof for the other sign uses $-V$. All conditional probabilities below are relative to $B$ when explicitly indicated. Take $\delta<\varepsilon/100$ in Lemma 25. For each $j\in J$,
$$
 \mathbb P(M_j>\varepsilon/2\mid B)\ge\varepsilon/2
$$
by the martingale property and boundedness. The mean over $J$ of the failure probabilities for regularity and availability of the original sample given $B$ is at most $\delta+o(1)$ by Lemma 25. The reflected samples have the same averaged estimate, since each reflection fixes $\mathcal E_a$. It follows that for at least half the indices, the joint good event used in Lemma 20 intersects $B\cap\{M_j>\varepsilon/2\}$ in a set of probability at least $(\varepsilon/4)\mathbb P(B)$.

For any such index perform the two changes on that restricted input. The output measure $\lambda$ and its reflection are dominated by $C_\varepsilon{\bf1}_B\mathbb P$ by the counting argument of Lemma 20. Both are supported on $\{M_j>\varepsilon/2\}$, since they keep $\mathcal E_j$. Their individual masses are at least $(\varepsilon/16)\mathbb P(B)$.

We need a test visible by $\mathcal E_{j+g}$. Put
$$
 C_j=\{Y(\mathcal J_j\omega)=Y(\omega)\},\qquad
 h_j=\mathbb P(C_j\mid\mathcal E_{j+g}).
$$
Take the invariant version of $h_j$ under $\mathcal J_j$, possible since this involution preserves the smaller time interval as a set, and $C_j$ is invariant. We claim
$$
 \int(1-h_j)\,d\lambda\quad\text{is negligible}.
 \tag{78}
$$
To check this, resample the central interval of depths through $s_{j+g}$ in an output and reflect that resampled field for its partner. Each resulting field is still dominated by $C_\varepsilon$ times ordinary law. The proof of Lemma 24 before the near-tie estimate transfers each new optimizer to the corresponding output as a path of slack at most $n^C q_{j+g}=o(q_j)$, keeping both complete pin portions, with negligible error. In each output **every** path of slack at most $q_j$ obeys the confinement and saving conclusions of Step 3 of Lemma 20 on its pins, for $H$ large. Indeed (66) loses at most one in the larger units, the reconstructed slack gains at most one, and at the excursion comparison the putative geodesic can cost at most one above the trial in those units. All these losses are absorbed by the same logarithmic error there. Thus the two resampled paths still meet in each of the common pins under reflection. Between meetings they have the same layers and have the same winner by splicing and uniqueness. This proves (78).

For a small fixed $\tau>0$ consider the event
$$
 D_j=B\cap\{M_j>\varepsilon/2\}\cap\{h_j>1-\tau\}.
$$
It belongs to $\mathcal E_{j+g}$ and is invariant under $\mathcal J_j$. By (78), the output mass on it is at least $(\varepsilon/32)\mathbb P(B)$ for large $n$. Domination implies $\mathbb P(D_j)\ge c_\varepsilon\mathbb P(B)$. On the other hand (76) and invariance give
$$
 |\mathbb E[{\bf1}_{D_j}M_{j+g}]|
 =|\mathbb E[{\bf1}_{D_j}V]|
 \le\mathbb P(D_j\setminus C_j)\le\tau\mathbb P(D_j).
$$
Taking $\tau=\varepsilon/4$ and applying Cauchy–Schwarz on $D_j$ yields
$$
 \mathbb E[(M_{j+g}-M_j)^2\mid B]\ge c'_\varepsilon .
$$
But by orthogonality of martingale differences conditional on $B$, the sum of these conditional second moments over $J$ is at most $g$. Each increment is counted at most $g$ times and the total conditional variance is at most one. Since at least half the indices have the lower bound and its constant was chosen independently of $K$, taking $K>2/c'_\varepsilon$ is a contradiction. This proves (77), uniformly since the argument also applies to a varying sequence of tests. $\square$


## 16. The individual lower local dimension is strictly above one

### Theorem 27. Ordinary one-sided information with a summable error

There is a uniform $\alpha_1>0$ such that in either experiment, for every $A>0$,
$$
 \mathbb P\{\mu(Q_l(Y))>2^{-(1+\alpha_1)l}\}\le C_A l^{-A}.
 \tag{79}
$$
In particular for almost every retained price, at $\mu$-almost every $x$,
$$
 \boxed{\quad\liminf_{r\downarrow0}\frac{\log\mu(B(x,r))}{\log r}
                    \ge 1+\alpha_1 .\quad}
 \tag{80}
$$
Section 17 will improve (79) to a positive power of the spatial radius.

**Proof. Step 1, centering a block with coarse information.** Take $m$ large and fixed, $n=mN$, $g=\lceil\sqrt n\rceil$, and the terminal grid of side $r=w(s_n)$. Let $z$ be the center of the terminal square. In (60) evaluate the two degrees in block $i$ at a common center $z_i$ obtained by rounding $z$ to the center of a grid of mesh $w_{m(i+1)}$ with deterministic shift. This displacement is at most one inner width. The proof of (37) works unchanged for this choice. At a fixed terminal center all block centers are deterministic and the blocks remain independent. In the path comparisons the new test point is still within a bounded number of inner widths of the winner by (1). The old regularity estimates are used about the terminal center, allowing this bounded displacement. Fix the powers in (9) large enough for these choices. Equations (61) and (71) therefore hold for the resulting $S_F,S_G$, uniformly over the deterministic shifts.

Use only indices with $mi$ at least $(K+6)g$ and $m(i+1)\le n-4g$, where $K$ will be fixed below. Define
$$
 V_i=(U_i^F-U_i^G)/(Bm),\qquad b_i=m(i+1)+3g.
$$
This variable has absolute value at most one and satisfies (76) at every $j\le mi$. For these indices the shifts can be chosen so that $V_i$ agrees except for negligible error with an $\mathcal E_{b_i}$-measurable variable $\widetilde V_i$ bounded by one. Indeed use as approximate center the same rounding of $\widetilde Y_{b_i}$ from (75). Its distance to $z$ before rounding is at most $Cr+n^C w_{m(i+1)+2g}$ outside negligible error. Relative to the block grid mesh this is at most $C n^C e^{-c g}$ by (1). Under a uniform shift independent of the experiment, the chance of rounding differently is at most twice this relative distance, truncated at one. Fix a deterministic shift for each index with at most this averaged error, including the negligible exceptions. The slabs for $V_i$ are visible in $\mathcal E_{b_i}$ and on equal rounding the variables agree exactly. No continuity of the degree function is needed.

**Step 2, the sum of the signs.** For any fixed $\varepsilon>0$ take $K$ from Lemma 26 and set $a_i=mi-Kg$. Apply (77) on the list beginning at $a_i$. The bound for $V_i$ transfers to $\widetilde V_i$ with $2\varepsilon$ by conditional Markov on their difference. Thus except for negligible error all these conditional means given $\mathcal E_{a_i}$ have absolute value at most $2\varepsilon$.

Separate the indices by residue classes with spacing
$$
 p=\left\lceil (K+5)g/m\right\rceil+2 .
$$
Within a class the previous $b_i$ is at most the next $a_i$. The variables $\widetilde V_i-\mathbb E[\widetilde V_i\mid\mathcal E_{a_i}]$ along this class are martingale differences bounded by two, by the tower property. For a class of length $s$ the chance that the absolute sum exceeds $\varepsilon s$ is at most $2\exp(-c\varepsilon^2 s)$ by the bounded martingale difference inequality. Here all nonempty classes have lengths at least $c_{K,m}\sqrt n$ for large $n$. Sum the estimates, restore the discarded $O_{K,m}(g)$ indices and use the exact agreements in Step 1. It follows that
$$
 \mathbb P\{|S_F-S_G|>4\varepsilon BmN\}\quad\text{is negligible}.
 \tag{81}
$$
The initial and final discards here are in the sign estimate only. They are still included in the two sums in (61),(71).

**Step 3, conversion.** Choose $\varepsilon$ so that $4\varepsilon BmN\le(\theta_0/4)L$ by (1). With negligible error (71),(81) give $S_F\ge(1+3\theta_0/8)L$. By (61) with tolerance $\theta_0/8$ we have $\log(1/\mu(R))\ge(1+\theta_0/4)L$ with the same type of error. Take $m$ large once for the applications of (61),(71). Their estimates are uniform over the chosen shifts. The grid comparison following (72), with $u$ a sufficiently small fixed multiple of $L$, gives (79), for instance with $\alpha_1=\theta_0/8$.

For a dyadic ball of radius $2^{-l}$ the mass is at most the sum of the masses of a bounded list of neighboring cells. At a $\mu$-sampled point the probability that any such neighbor has mass greater than $e^{\epsilon l}$ times the sampled cell mass is at most $C e^{-\epsilon l}$, by summing first over the smaller cells. Apply Borel–Cantelli with (79), take a countable sequence $\epsilon\downarrow0$ and use monotonicity between dyadic radii. Disintegration proves (80). $\square$

### Corollary 28. A rare part of the law must carry the adverse collisions

In the stationary or point experiment let $d=d(k)$ at $k$-contact, $1/4\le k<1/3$. For fixed $0<\epsilon<1+\alpha_1-d$ define the collection of squares, depending on the retained field, by
$$
 \mathcal H_l=\{R\in\mathcal D_l:\ \mu(R)\ge 2^{-(d+\epsilon)l}\}.
$$
Then
$$
 \mathbb E\sum_{R\in\mathcal H_l}\mu(R)=O_A(l^{-A})\quad\text{for all }A,
 \qquad
 \nu_l\{Q_l\notin\mathcal H_l\}\le C\,2^{-\epsilon l}.
 \tag{82}
$$
The first bound follows from (79), the second by charging one power of each small mass to the threshold and dividing by $P_l$. Each $\mathcal H_l$ has at most $2^{(d+\epsilon)l}$ members. They can still carry virtually all of the squared-mass weighting at every scale. The positive splitting estimate of Theorem 14 applies even there.

For precision about the remaining gap, (79) gives a negligible bound in the **level** $l$, which permits the exponential rarity needed to dominate a second moment. Even an exponential bound with a small exponent at just the one threshold in (79) would leave a range of possible collision exponents. A sufficient strengthening would be an upper bound on the ordinary lower tail of $I_l=-\log_2\mu(Q_l(Y))/l$ at all relevant thresholds. For example, for each law along a subsequence, for some $\gamma>0$, it suffices to have
$$
 \mathbb P(I_l\le u)\le C\,2^{-l(d+\gamma-u)}
             \qquad(0\le u\le d+\gamma).
 \tag{83}
$$
Indeed integrate $\mathbb E 2^{-l I_l}$ by layers to get $P_l\le C(1+l)2^{-l(d+\gamma)}$ and use (3). Equations (28), (54), (58) and (73) give alternative restrictions precisely on the part of this tail that would matter.


## 17. Amplification to a power and a range of Rényi orders

The summable error in (79) is sufficient to control the moment in a **different** experiment, the unconditioned finite-slab test of §3. Returning from this test to ordinary winners yields a power in the spatial radius. This step uses the polynomial loss for a single pair in (10). A general subexponential loss there would have required a corresponding strengthening in §16.

### Lemma 29. Uniformity for two terminal prices

Equation (79) holds for the experiment in Lemma 3 with half-duration in $[1/8,1]$ and both terminal price domains contained in $B(0,l^b)$, for any fixed $b$, at level $l$. The price functions need no uniform bound. One may decrease $\alpha_1>0$ once. In particular with $\delta$ from (8), any fixed $b_1,b_2$ and $0<\alpha_2<\alpha_1$,
$$
 \mathbb P\{\mu(B(Y,m^{b_2}\delta))>\delta^{1+\alpha_2}\}
      \le C_{A,b_1,b_2}m^{-A}
 \tag{84}
$$
for domains of radius $m^{b_1}$.

**Proof.** We record the uniformity checks because the varying prices are essential for the passage to the test with adaptive endpoints. Change units first to make both halves of duration one. The conversion of lengths and costs is by bounded factors. Normalize each terminal price to have minimum zero. The selected path is a geodesic between its selected endpoints, with the position and motion bounds for **all** endpoints in the polynomial windows. The existence and uniqueness convention is as in Lemma 3. In the proof of (37) for one copy the only changes are the polynomial cutoff for the winner and the initial $O_b(1+\log(mN)/m)$ blocks discarded for the terminal velocity. Neither changes the exponential rate. The same covering of centers works since the number of grid cells grows only by a polynomial factor in the cutoff. Thus (61) for $a=1$ and (71) hold with uniform errors. In these uses $m$ is the fixed length of a logarithmic block in §16, independent of the final level. The tests in the interior slabs need no terminal prices.

For Lemma 20 and Lemmas 24–26 keep the two different prices at their original exterior ends even when interchanging the central layers. The common trial in (65),(66) has unchanged paid endpoints. The reconstructed paths have the claimed slack with prices and therefore at most that slack for their own endpoints. In (16) and Step 3 of Lemma 20, all relevant terminal velocities are bounded by $C(1+|x|)$ since the tested indices are at least $2g$ and the endpoint bounds are polynomial in $n$. The comparison with a competing winner in Lemma 24 uses the motion bound to every permitted fresh endpoint, with the extra price simply included in the continuation beyond the bend. Its polynomial position cutoff again has arbitrarily small exponential error. In Lemma 25 the prediction window is translated to the same grid of candidate centers and only the polynomial cutoff has changed. None of the probabilities in the martingale argument use any symmetry of the two prices or compactness of their family. The strength in (79) depends on the interior constant of (32), and these changes leave that constant intact. All comparisons hold uniformly at a single final level even if the price functions change with it. This proves the grid version. For (84) use a dyadic mesh comparable to $m^{b_2}\delta$. Its level is comparable to $m$. Use the bounded-neighbor argument at the end of §16, allowing a fixed small exponential loss in $m$ absorbed by $\alpha_1-\alpha_2$. $\square$

### Theorem 30. A power improvement in the typical degree of a successful slab

Fix $0<\alpha_3<\alpha_2<\alpha_1$. Under the single-success law of (9), for every $A>0$,
$$
 \Pi^{(1)}\{f(F)>\delta^{1+\alpha_3}\}\le C_A m^{-A}.
 \tag{85}
$$
The same holds for $G$. This estimate is uniform over $D,s$.

**Proof.** Translate the test center over the unit disk $D_0$ as in §3. Write $f_z$ for the degree at $z$ and
$$
 \mathcal L(F)=\{z\in D_0:f_z(F)>\delta^{1+\alpha_3}\}.
$$
By stationarity and (10),
$$
 \mathbb E|\mathcal L(F)|\le C m^C\delta^{1-\alpha_3}.
 \tag{86}
$$
We must bound the expected integral of the success indicator over this random set by $C_A m^{-A}\delta^2$ for every $A$. Division by $|D_0|p$ then gives (85).

Use the two lists from the proof of Theorem 2 with the fixed enlarged endpoint domains covering all centers. Condition on the outer parts and the last quarter of the first face. The random set $\mathcal L(F)$ is then known. For each pair of list entries (11) bounds the conditional success contribution by twice
$$
 \int_{\mathcal L(F)}\mu(B(z,m^{b'}\delta))\,dz
 \tag{87}
$$
up to an arbitrarily small exponential error, where $\mu$ uses these two prices and the fixed last quarter on the first face. The lists have all fixed moments polynomially bounded. In particular to discard products of list lengths exceeding $m^J$ we may bound (87) by the area of its disk for each pair. The product of list lengths has second moment at most $m^{C'}$ for a fixed $C'$. Thus the discarded part is at most $C m^{2b'+C'-J}\delta^2$, and $J$ may be taken as large as needed. The ordinary coverage errors from §3 are absorbed as well.

On the remaining pairs the part of (87) where the integrand is at most $\delta^{1+\alpha_2}$ sums in expectation to at most
$$
 C m^{J+C}\delta^{2+\alpha_2-\alpha_3}
$$
by (86), with no independence assumption on the random set. On the other part remove the restriction to $\mathcal L(F)$. For any probability measure $\mu$ and radius $r_0$, the integral of $\mu(B(z,r_0))$ over centers where it is greater than $h$ is at most
$$
 \pi r_0^2\int {\bf1}_{\{\mu(B(y,2r_0))>h\}}\,d\mu(y).
$$
This is Fubini and the triangle inequality. Average over the remaining first face given the exterior. Estimate (84) applies to each fixed price pair with $r_0=m^{b'}\delta$ and $h=\delta^{1+\alpha_2}$. Its arbitrary polynomial saving covers the factor $m^J$ and the disk enlargement. The priced law here is exactly the one in Lemma 29 since the two last quarters are independent of the lists and of each other. This proves (85). $\square$

### Theorem 31. An interval above order one with dimension strictly above one

There are $\gamma,\tau>0$ uniform over the laws, for both point and stationary prices, such that
$$
 \mathbb P\{\mu(Q_l(Y))>2^{-(1+\gamma)l}\}\le C\,2^{-\tau l}.
 \tag{88}
$$
Consequently for some $t_*>0$ and all $0<t\le t_*$,
$$
 \boxed{\quad
 \mathbb E\sum_{R\in\mathcal D_l}\mu(R)^{1+t}
       \le C\, 2^{-(1+\gamma)tl}.
 \quad}
 \tag{89}
$$
In particular the lower annealed Rényi dimensions of these orders, defined by the liminf of minus the base-two logarithm of this moment divided by $tl$, exceed one by a fixed amount. The same power holds for $\mathbb E\int\mu(B(y,2^{-l}))^t\,d\mu(y)$ up to a constant. The exponents in this theorem are uncomputed.

**Proof.** Return to Theorem 10 with $m$ large and fixed. We may center all blocks exactly at the terminal center. Call a block bad if $f_i(F_i)>\delta_i^{1+\alpha_3}$. For any fixed $\epsilon>0$ and deterministic retained set $I$, independence and (85) show that the product probability of at least $\epsilon N$ bad blocks in $I$ is at most
$$
 2^N(C_A m^{-A})^{\epsilon N}
$$
for sufficiently large $m$. The single-copy cost in (37) is $\exp(CN\log m+o_m(N))$ with $C$ fixed before $A$. Take $A\epsilon>C+3$ and then $m$ large. Thus the true ordinary sample has at most $(\epsilon+4/m)N$ bad or omitted blocks except with probability $O(e^{-c N\log m})+O(e^{-c mN})$. Since $\ell_i\asymp m$, taking $\epsilon$ small after $\alpha_3$ and then $m$ large yields
$$
 \sum_{i<N} U_i^F\ge(1+3\alpha_3/4)L
$$
off this exception, taking the cap in (60) large. Apply (61) with tolerance $\alpha_3/4$. The resulting error is exponentially small in $L$ since $m$ is now fixed. The same grid comparison as in (72) gives (88) with, for example, $\gamma=\alpha_3/4$, decreasing $\tau$ if necessary.

Splitting the ordinary expectation of $\mu(Q_l(Y))^t$ using (88) gives the bound $2^{-(1+\gamma)tl}+C2^{-\tau l}$. Choose $t_*=\min(1/2,\tau/(1+\gamma))$. The ball assertion follows from the bounded neighbor count and $u v^t\le (u^{1+t}+t v^{1+t})/(1+t)$. This proves (89). $\square$


## 18. How far the moment bound has to go

Here are consequences directly at the adverse exponent. They concern the stationary experiment as well as the point experiment. For $0<t\le1$ write
$$
 M_l(t)=\mathbb E\sum_R\mu(R)^{1+t},\qquad
 d_l=-l^{-1}\log_2 P_l,\qquad
 I_l=-l^{-1}\log_2\mu(Q_l).
$$

### Theorem 32. Strict mass and entropy deficits on the terminal law

Under $k$-contact, $1/4\le k<1/3$, for some uniform $\lambda_0,c>0$,
$$
 \nu_l\{I_l>d_l-\lambda_0\}\le C 2^{-c l},
 \qquad
 \mathbb E\sum_{\mu(R)\ge 2^{-l(d_l-\lambda_0)}}\mu(R)\le C2^{-cl}.
 \tag{90}
$$
In bits, with $\nu_l^A$ the terminal marginal on prices and $\mathcal L(A)$ the ordinary price law,
$$
 \begin{split}
 {\rm KL}_2(\nu_l\Vert\nu^{[1]}) &\ge\lambda_0 l-O(1),\\
 H_{\nu_l,2}(Q_l\mid A)-{\rm KL}_2(\nu_l^A\Vert\mathcal L(A))
 &\le l(d_l-2\lambda_0)+O(1).
 \end{split}
 \tag{91}
$$
Moreover
$$
 H_{\nu_l,2}(Q_l\mid A)\le l(d_l-\lambda_0)+O(1).
 \tag{92}
$$
In particular terminal conditional entropy reaching $4/5$ bits per level in limsup for each law suffices at the quarter. At $2/7$ use $2/3$. The price marginal cost here is specific to conditioning at the terminal resolution.

**Proof.** Fix $0<t\le t_*$. For any $u$,
$$
 \nu_l(I_l>u)\le
 \frac{2^{-(1-t)ul}M_l(t)}{P_l}
 \le C\,2^{-l[(1-t)u+t(1+\gamma)-d_l]} .
$$
Since $d_l\le d(k)+O(1/l)$ and (1),(2) give $d_l\ge1/2-O(1/l)$, take $u=d_l-\lambda_0$ with $\lambda_0$ small enough to leave the exponent positive, for example $\min(t\gamma/4,1/8)$. The second assertion follows at once from (88). Integrating the first displayed inequality above $u$ gives $\mathbb E_{\nu_l}I_l\le d_l-\lambda_0+O(1/l)$. The reverse of the likelihood ratio in Corollary 23 gives the first line of (91). For the second, the density of price and cell relative to the ordinary price law times counting measure is $\mu(R)^2/P_l$. Its mean log in bits is
$$
 {\rm KL}_2(\nu_l^A\Vert\mathcal L(A))-H_{\nu_l,2}(Q_l\mid A)
       =l d_l-2l\mathbb E_{\nu_l} I_l.
$$
Thus the entropy **minus** the price cost equals $2l\mathbb E_{\nu_l} I_l-l d_l$. This proves the second line. Finally, conditionally on the price, the entropy of the terminal cell under its squared weighting is at most its cross entropy against $\mu$, by nonnegativity of relative entropy. The latter averages to $l\mathbb E_{\nu_l}I_l$, giving (92). $\square$


### Corollary 33. A shorter target range of moment orders

For each $k\in[1/4,1/3)$ let $d=d(k)$. A sufficient condition for $\kappa_+<k$ is
$$
 \forall D,\qquad
 \limsup_l\frac{-\log_2 M_l(d)}{d l}\ \ge\ 1 .
 \tag{93}
$$
This asks for dimension one at order $9/5$ for the quarter and at order $5/3$ for $2/7$. Equality suffices. More quantitatively, at contact there is $\beta_0>0$ such that
$$
 \limsup_l\frac{-\log_2 M_l(t)}{t l}
 \le \frac{d-\beta_0(1-t)}{t}
 \qquad (0<t<1).
 \tag{94}
$$

**Proof.** By Theorem 14, for every fixed sufficiently large $K$ there is some $\beta_0>0$ such that outside price probability $O(2^{-Kl})$ all cells have mass at most $C 2^{-\beta_0 l}$. Indeed on the heavy branches in the cutoff the largest child fraction is at most $1-3\lambda$ on at least half the levels, while light cells obey the assertion by definition. For the entire mass outside the cutoff use Markov's inequality and the ordinary position tails, increasing the cutoff power. Now
$$
 P_l\le C\,2^{-\beta_0(1-t)l}M_l(t)+C\,2^{-Kl}.
$$
Use the contact lower bound and choose $K>2$. This proves (94), hence (93) by (3). $\square$

The lower bound of Theorem 31 contradicts (94) at a given $t\le t_*$ if $(1+\gamma)t+\beta_0(1-t)>d$. The present constants do not show this for any $t\le t_*$. Even at $d=1/2$ this comparison has no effective numerical margin from the argument.


## 19. Geometry, counterchecks and dependencies

### 19.1. Which ingredients distinguish the models

**The embedded one-dimensional landscape.** At the $1+1$ dimensional benchmark in Track 212 Theorem 1.3, $q(h)\asymp h^{1/3}$, $w(h)\asymp h^{2/3}$ and $b(h)\asymp h^{1/3}$. Thus the collision scaling expressed by $b$ would be an exponent $1/2$ in width. These scale relations alone cannot yield the desired improvement. In a straight embedding, a normalized probability on a bounded interval gives at least order $r$ maximum cell mass, by covering, so a planar $O(r^2)$ ordinary winner bound fails. The area factor in (5), (10) and the spatial count in (37) would all change. Even granting analogues of the local resampling and universal meeting estimates, the fourth-root calculation with $\max m_R=O(r)$ and $C_4=O(r^{1+\zeta})$ gives a gain over $1/2$, compatible with a correlation dimension $1/2$. It does not give a gain over one. A conditional measure carried by a line cannot satisfy (39) for a disk away from that line, nor (52). In an aligned grid only two of four children can carry mass, so (53) vanishes. On a tilted grid the actual position determinant still vanishes. These are separate checks on the numerical input and on the geometry.

**The hierarchical diamond.** The two parallel branches in $\mathcal G(2,2)$ give two possible midpoint channels at the first split. With the cut kept at that same top midpoint, refining the four subdiamonds does not turn its two labels into a planar continuum of midpoint locations. In particular neither the ordinary area law nor an array of independent changes in off-center Euclidean disks with (23) is supplied by the recursion. There is no affine shear of paths in a transverse plane with the triangular kinetic increment used in the discount lemma, and the two channel labels alone give zero three-label statistic. Relabelling longer words by positions in a square would require a new proof of all the local cost, spacing, motion and pin estimates. Independence of time layers, monotonicity and the abstract entropy identities give no such proof. Track 212 reports approximately $0.298$ from population dynamics. I use this as a numerical stress test. I do not use a rigorous claim about its exponent, blackness or limiting spectrum. For example a squared mean derivative formula for independent Gaussian inputs controls the linear Gaussian projection and does not by itself identify all single-coordinate conditional expectations for general edge laws.

**Static fields and additional temporal noises.** The two-copy algebra and (55) require very little structure. The power saving in (19) uses independent changes at a positive density of nested depths. Its proof needs the lowering kernel, upper control on the achieved discount throughout each short slab, the spatial gap argument and the kinetic exit bound. A spatial Gaussian comparison with the same variogram gives none of these steps. The non-Gaussianity result of Track 205 is consistent with the argument and is not required for it. Temporal independent increments alone allow correlations of the action data on separated cylinders or a different axial fast-trip tail, which would invalidate the local independence or calibrated-change steps. The collision input in (2) is specifically the one for the given directed limits.

### 19.2. Spectral interpretation and limits of the method

By Track 192 Theorem 5, Corollary 11 and Theorem 18, the selected adverse law at the quarter would have zero fixed-clock intersection probability and a graph spectrum. In the formulation of Track 222 Theorem 2.3 the decisive positive event would already be two spatial points at the same time for the single axial cost. The four corners of §5 are four actual variational problems. Their near-optimal decisions are joint events on independent arms. They are not four coefficients of a spectral projection. The reflection in §14 maps winners to identical positions on a positive submeasure. It does not place two **different** spatial marks at a common spectral time. In particular no positive lower bound on $\pi(D)$, no nonempty $B_2(\Gamma_D^Z)$ and no failure of moving-plane removability from Track 193 follow here. There is no application of an assumed spectral lifting principle in (89).

### 19.3. Dependency and review guide

* The definition of the law family, change of units, scale estimates and extremizing law use *Pulses* A–B. All constants are for the fixed microscopic model. Continuity, independent time layers, affine symmetry, action sublevels, spatial separation and the quantitative correction and motion estimates are those of *Midpoints* §2 and its cited limit inputs. The coupling proof of *Braids*, “Lowering costs locally”, uses the association input in precisely the form specified in §5.1 above.
* The four-corner calculation and its extension to one pair of slabs use *Midpoints* §§2–5, including the count, the simultaneous bend and relative discount estimates and the slack corollary, and *Pairs*, “Short fast trips”. The regularity argument is based on Track 177 Lemma 3.1. The reflection uses the meeting part of the proof of the pin lemma in *Midpoints* §4. The stationary extension uses *Rays* A, with stabilization only on bounded sets at a time.
* Track 177 Theorems 8.1 and 10.1 and *Delta* §3 enter the quantitative **two-copy** estimates. For (89) only the one-pair comparisons are needed. In particular for the lower bound on $p$ use the one-winner argument of §3, and for its upper bound use (11) and the disk area identity. Neither (12)–(14) nor the estimate for $J$ is needed for (89). The relative visit argument of §9 and its consequences form another branch of the proof. Only Corollary 33 in §18 uses that branch.
* Track 211 Theorem 5 gives the background telescoping product for local squared weights. Equation (48) keeps the change of law of the whole ancestry under conditioning on the last level. The order of that conditioning is also important in (54),(58),(90). Track 214 Theorem 3.1 gives the information identity at the symmetric cut. The improvement in §6 comes from (19). None of the numerical experiments in the earlier reports is used as a proof input.

For review, the main chain to (89) is (18)–(23), (34), the one-pair part of (37), (61), (64)–(66), (75)–(78), (81), (84)–(88). Particularly sensitive points are the price lists independent of the last quarters, the control of the **other** winner in (65), the persistence of both pin crossings after the innermost resampling in (78), and the passage from a random set of centers to conditional masses in (87). Each is used before the amplification step. These proofs have not had an independent mathematical audit.

### 19.4. Conclusion

The strongest moment estimate obtained here is (89). Together with (90) it shows that a law at quarter contact must concentrate its collisions on cells even heavier than the scale suggested by the collision exponent, while those cells have exponentially small ordinary mass. The estimates on terminal branches give a positive amount of transverse splitting there but provide no adequate numerical lower bound on that amount. This leaves open how much extra directional bias the collision weighting can sustain. Reaching (93) at order $9/5$, reaching the entropy threshold in (92), or meeting the triangle threshold of (54) on the stated sets of terminal branches would settle the strict quarter bound. None of those inputs has been proved here. I obtain neither $\kappa_+<2/7$ nor an explicit new numerical upper bound below $1/3$.

