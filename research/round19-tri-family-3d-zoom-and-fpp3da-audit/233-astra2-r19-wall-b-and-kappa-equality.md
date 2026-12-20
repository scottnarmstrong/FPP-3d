# Track 233 · Local calibration and the marked Palm gap in two transverse dimensions

Round 19 · 20 December 2026 · Research draft

## Summary

**The equality $\kappa_-=\kappa_+$ remains open.** For a fixed self-similar law, I obtain a finite-dimensional reduction of the stationary marked problem on a bounded neighborhood of the selected path. The positive critical value $2^{-\beta}$ occurs. Its simplicity and dominance remain to be established.

* Sections 2–6 use an action correction chosen from the group that wins. This gives calibration without an estimate of the internal response of a distant rival. I also give two obstructions to a direct splitting by the radial rise on the separated time faces.
* Sections 7–10 keep the position and score together until after a renewal calculation. The essential estimate is Lemma 12. It allows continuation at the first failed comparison, and yields a finite exponential-polynomial expansion to any fixed decay order. Theorem 17 then gives one fixed, bounded, shear-invariant calibration test.
* Sections 11–14 reduce the desired stationary gap to vanishing of the normalized antisymmetric two-copy expectation (50) for each fixed pair of probes. Equivalently one can use limits and determinants for ordinary finite lists of priced endpoints. Theorem 24 gives a single nonnegative statistic (64) for which $\liminf_n 2^{4n\beta}\mathcal I_n=0$ suffices. A stationary Banach construction allows five powers of the height increment.
* Section 15 records the inputs and the limits of these results. In particular I do not have the two-copy cancellation, membership of the original twice-filled statistic in the proposed norm, or the transfer to minimization constrained at the middle plane.

The main new proofs to check are the cut comparison and compactness in §§7–8, and the support transfer in §12. All conclusions below are subject to the continuum hypotheses specified in §1.

## 1. The question and the distinction between two operators

The target is equality of the lower and upper fluctuation indices of three-dimensional first-passage percolation. I study a step inside the proposed fixed-law argument. All positive results about the Palm process below are relative to the continuum hypotheses in Track 159 §1, including the companion results there, and to the specified results of Tracks 159, 176 and 193. This is a mathematical argument in a research draft. It has no formal verification or independent referee check. No spectral gap or equality of indices is assumed in the construction of the tests.

Use the minimization convention with kinetic cost $|y-x|^2/(2t)$, two space coordinates, and a self-similar law with
$$
 1/5<\kappa<1/4,\qquad \xi=(1+\kappa)/2,\qquad
 \alpha=\kappa/\xi,\qquad z=1/\xi,\qquad \gamma=1-\alpha,\qquad
 \beta=2\gamma=z-\alpha .
$$
Thus the spatial scale ratio is $b$, the inner time is $h=b^{-z}$ at outer time one, and the proposed one-step eigenvalue at $b=2$ is $\lambda_*=2^{-\beta}$. In particular $\alpha>1/3$ and $1+\alpha>\beta$. All statements refer to a fixed such law. Constants can depend on the law.

Write $\Pi$ for the through law of Track 159 §§3–4, rooted at the winning position at time zero. We use its marginal on two incoming prices $p=(H_{-1},G_1)$, with separate constants removed by anchoring each price at zero. In an ordinary independent filling of the gap $(-1,1)$ at prices $p$, let $Z$ be the minimizing middle site and $M$ the priced minimum in the given normalization. Put $\tau_x H(y)=H(y+x)-H(x)$ and use this notation for pairs too. For a smaller gap $(-t,t)$, $p_t$ denotes the two incoming prices there. At a retained mark $Z$ the normalized state is
$$
 Y_b(x)= b^\alpha(\tau_Z p_h)(x/b).
$$
Write $K_b$ for the **marked** inward kernel on rooted states, $K=K_2$. The disintegration in Track 159 (20) retains the mark throughout the inward evolution. We use stationary conditional expectations, hence kernels up to null sets. We will make the particular local estimates used below simultaneous on a full set.

Let $J$ be conditional expectation on the common-translation-invariant observation of the two outer prices. Write $P_b$ for the independent-fill operator on this observation, with no mark retained. The exchange of the two fillings in Track 176 Theorem 5 and the tower of that track give
$$
 J K_b F=P_b JF,\qquad K_bK_{b'}=K_{bb'},\qquad
 \|K_b\|_{2\to2},\ \|P_b\|_{2\to2}\le1 .                         \tag{1}
$$
Indeed, after forgetting the mark we can first sample the annulus in the original coordinates and then the winner by ordinary filling of the inner gap. Given the resulting inner prices before rooting, averaging a rooted test over this last winner gives its $J$ projection. This is the exchange identity at the inner scale, applicable because a fresh fill followed by rooting has the through marginal. The annular conditional law given prices and the winner follows by conditioning the same experiment in the other order. Successive disintegrations give the semigroup. This also proves the version of (1) with a bounded observation of an inner space-time cylinder in place of a test of $Y_b$. One can first use bounded windows, then exhaust as in Track 176 Theorem 5. Contraction extends (1) to $L^2$.

For an open gap $I$, denote the action density corrected by the trace, in Track 176 (26), by $c_I(s)$, and put $c=c_{(-1,1)}(0)$. Theorem 17 of that track says
$$
 P_b c=b^{-\beta}c,\qquad \Pi c=0,\qquad \|c\|_2>0.             \tag{2}
$$
This is an eigenfunction of the quotient in (1). The assertion $K_b c=b^{-\beta}c$ on marked states would require an additional argument. In particular (2) alone gives no lower bound for the TV distance of two specified rows, or for a coupling on a selected failure event.

The spatial shear with velocity $a$ acts at depth $t$ by
$$
 \Gamma_a^{(t)}(H,G)(x)=
   \big(\tau_{ta}H(x)+a\cdot x,\ \tau_{-ta}G(x)-a\cdot x\big).
                                                                    \tag{3}
$$
It sends a path to $X(s)+sa$ and its action increment to $dA+a\cdot dX+|a|^2ds/2$. This is Track 176 (2)–(3), (11) in velocity units. We require actual invariance of the observation on transformed data. A definition by reading an asymptotic slope and undoing it would impose no constraint in the zero-slope $L^2$ space, as explained after Track 176 (58).

## 2. A more flexible calibration criterion

An exact preimage of $c$ in a proposed Banach space is a strong demand. It suffices to approximate its **projected prediction**, with separate control of the cost and accuracy of approximation. The following criterion also applies to spaces on which the leading spectral value has not yet been identified.

**Theorem 1 (pinning by a sequence).** Let $\mathcal B$ be a normed class of centered tests embedded in $L^2(\Pi)$. Suppose for some $\delta>0$, complex $\lambda$, fixed $u\in L^2$ and functional $\ell$,
$$
 \|K^n F-\lambda^n\ell(F)u\|_2
       \le C2^{-n(\beta+\delta)}\|F\|_{\mathcal B}.                \tag{4}
$$
Let $f$ be even, smooth, supported in $(-t,t)$ for a fixed $0<t<1$, with integral one. Suppose that for arbitrarily large fixed $P$ there are centered $F_L$ for all large dyadic $L$ with
$$
 \|F_L\|_{\mathcal B}\le C_P L^D,\qquad
 \|JF_L-C_{(-1,1)}(f)\|_2\le C_P L^{-P},                        \tag{5}
$$
where $D$ is independent of $P$ and $C_I(f)=\int f(s)c_I(s)\,ds$. Then $\lambda=\lambda_*$ and $Ju$ is a nonzero multiple of $c$. The same conclusion holds with $c$ in place of $C_{(-1,1)}(f)$.

**Proof.** By Track 176 Theorems 11, 16 and 17, at $h_n=2^{-nz}$,
$$
 P_2^n C_{(-1,1)}(f)=\lambda_*^n
     \int f(s)c_{(-1,1)}(h_n s)\,ds
       =\lambda_*^n(c+O_{L^2}(h_n^2)).                          \tag{6}
$$
The second-order error uses the even test, without requiring evenness of the density at fixed exterior prices. Choose $\eta>0$ with $\eta D<\delta$, then $P$ with $\eta P>\beta$. Take $L=2^{\lfloor\eta n\rfloor}$. Apply (1), (4) and (5) at **both** $n$ and $n+1$ to the same $F_L$. After division by $\lambda_*^n$ the two projected leading terms converge in $L^2$ to $c$ and $\lambda_* c$. The second leading term is $\lambda$ times the first. This proves both conclusions. In the last version use (2) directly. $\square$

For a fixed accuracy power $P$ and positive cost power $D$, the same argument works whenever $\beta/P<\delta/D$. It also works if for each $P$ the cost is $C_P(1+\log L)^{D_P}$. This latter case will occur below. The same test at two successive times is essential since the coefficient $\ell(F_L)$ can vary with $L$.

The following sections construct the approximants. The basic issue is that an independent second filling can select a distant well. I keep the actual winning path and choose a reference line from the prices before filling the inner interval. The line can vary between separated competing regions. In each region a first-variation identity cancels the effect of this choice **after** projecting by $J$. No estimate comparing the internal amplitude responses of two distant wells with equal score laws is needed.


## 3. Assigning the correction to the group that wins

Let $I=(-t,t)$, with $t=1/2$ for definiteness. Work first with prices $p_t=(H,G)$ and an ordinary fill of $I$. Fix a test $f$ as in Theorem 1. In this section $Z=X(0)$ and $X$ is the selected path, with signed additive action $A$. For a line $l(s)=m+sv$ put
$$
 B_l=\int f\,\big(dA-v\cdot dX+\tfrac12|v|^2\,ds\big)
           -\tfrac14\int f''(s)|X(s)-m-sv|^2\,ds .              \tag{7}
$$
Integrals of increments mean integration by parts against the smooth compactly supported test. This expression is unchanged by a simultaneous translation and shear of the path, action and reference line. It is also invariant under orthogonal transformations, and under reversal with $v$ negated. Direct expansion gives
$$
 B_l-B_0=\tfrac12\int \big[m f''(s)+v (s f(s))''\big]\cdot X(s)\,ds.
                                                                    \tag{8}
$$
For instance $\int s^2 f''=2\int f$ cancels the velocity square. This formula explains why a line chosen from the path without further justification could bias the answer.

**Lemma 2 (separate lines).** Consider finitely many independent ordinary arrays on $I$, each with a prescribed compact set of admissible endpoint pairs and continuous end prices. In the least-cost experiment across them let $g$ denote the winning array. For arbitrary fixed lines $l_i$,
$$
                   \mathbb E B_{l_g}=\mathbb E B_0 .             \tag{9}
$$
This remains valid conditionally when the entire list and the lines are chosen before the arrays are drawn.

**Proof.** In array $i$ alone translate by a piecewise linear displacement $\epsilon u$ supported strictly inside $I$. Thus $u$ and its one-sided slopes vanish near both ends. Under the piecewise shear rule the old optimum is an admissible trial with changed cost
$$
 \mathbf1_{\{g=i\}}\left[-\epsilon\int X\cdot du'
                      +\tfrac12\epsilon^2\int |u'|^2\right].
$$
The mean minimum has not changed. Using both signs gives zero expectation of the linear term for every $i$. Tent functions on arbitrary closed subintervals of $I$ show by linear interpolation that $\mathbb E[\mathbf1_{\{g=i\}}X(s)]$ is affine in $s$. Compact endpoints and the correction bound give the needed integrability. This is the group version of Track 176 (18), and (8) now proves (9). $\square$

### 3.1. A local rule for a line

Write an endpoint pair as $(m-tv,m+tv)$ and form its deterministic kinetic score
$$
             D(m,v)=H(m-tv)+G(m+tv)+t|v|^2 .                   \tag{10}
$$
After (3) the new score at $(m,v+a)$ is the old score at $(m,v)$ plus a constant independent of $(m,v)$. The position $m$ translates with the path. Write $m_*,v_*$ for the midpoint and velocity of the actual winning chord. Use three lengths $T,d,R$ with $R$ much larger than $d$ and $T$ a cost tolerance. These parameters will be powers of $1+\log L$.

For $|m-m_*|\le R$ and $|v-v_*|\le R$ retain the pair if
$$
 D(m,v)\ \le\ T+
   \min_{\substack{|m'-m|\le 3R\\ |v'-v_*|\le R}}D(m',v').      \tag{11}
$$
Form groups of retained pairs by chains of links of midpoint distance **strictly less** than $d$, allowing any velocities. If the actual pair is absent, give the test value zero. Otherwise take its group, and use as $m_g,v_g$ the centers of the smallest enclosing Euclidean balls of the two projections of that group. Use $B_{m_g+sv_g}$ clipped to $[-U,U]$. Denote the result by $B^{[L]}$ with the parameters understood. Choosing a local minimum in (11) avoids using the unknown global score or a grid attached to the old root.

The rule is measurable. The retained set is compact, given by a continuous inequality on compact translated balls. The minimum in (11) varies continuously in the data in the local uniform topology. The group is relatively closed since an additional link is permitted at every sufficiently close limit. For a countable construction one can test intersection of the group with an open ball by finite chains, replacing all strict bounds by closed bounds with a positive rational margin and exhausting the open ball by compact subsets. Each fixed compact feasibility test is Borel by compactness, locally bounding all variables. Supremal distances to rational centers are thus measurable. Minimizing these radii to vanishing tolerance gives the unique enclosing-ball centers by strict convexity of squared Euclidean distance. The rule commutes with (3), translation, rotations, reflections and reversal, by (10)–(11) and uniqueness of the centers.

In the frame $Z=0$ it uses prices only within distance $C_t(R+|m_*-Z|+|v_*|+1)$ and path and action data on $[-t,t]$. The aperture depends on the chord. This dependence preserves exact shear covariance at arbitrary velocities. A fixed deterministic aperture suffices up to an arbitrarily small polynomial error in the stationary law below.

### 3.2. The projection estimate

**Theorem 3 (bounded observations of the winning group).** Given any $P<\infty$ the parameters in §3.1 can be taken at most $C_P(1+\log L)^{C_P}$ so that
$$
 \left\|\mathbb E_{\rm fill\ I} B^{[L]}-C_I(f;p_t)\right\|_{L^2(\Pi)}
                    \le C_P L^{-P}.                            \tag{12}
$$
Here the filling is ordinary, and the first expectation uses the **same winner** in (7), (11) and the winning comparison. For the rooted through observation let
$$
 F_L(p)=\mathbb E_\Pi[B^{[L]}\mid p_1=p]-\mathbb E_\Pi B^{[L]} .
                                                                    \tag{13}
$$
It is bounded by $2U$, even under both symmetries and obtained from a shear-invariant observation. It satisfies the second estimate of (5). For any fixed $p_0<\infty$ one can obtain the same accuracy in $L^{p_0}$ by increasing fixed powers.

**Proof.** The inputs about through prices in the argument are Track 176 Lemma 10 and the moment and independent-copy estimates in its Theorem 11. We detail how the local rule is made constant on the requisite groups.

1. Choose $N=L^A$, $A$ sufficiently large. On good prices of probability at least $1-C N^{-c_0}$ the coercivity, oscillation and packing conclusions of that lemma hold in $t$ units. All polynomial balls used below can be enlarged by a fixed power. Conditional moments of every fixed order of the raw path supremum and subarc costs in the ordinary fill are polynomial in $N$. This follows by kinetic absorption in (14) of that track and comparison at zero. In particular these bounds are determined before choosing any logarithmic slack. On the exceptional price set use the $L^4$ bound for $C_I(f)$ and the deterministic clipping bound for $B^{[L]}$. Increasing $A$ makes its $L^2$ cost at most $O(L^{-P})$, with room for any fixed logarithms.

2. At the good prices choose $T$ a sufficiently large logarithmic power in $N$. Put $D_*=\min D$ and restrict endpoint pairs to
$$
                    \mathcal D=\{D\le D_*+T\}.
$$
With conditional failure $O(N^{-Q})$, the true winning pair is in $\mathcal D$. Indeed truncate the ordinary correction constant at a logarithmic power depending on $Q$. Coercivity puts both minimizing pairs in a polynomial ball, so comparing the two scores costs only another logarithmic power. Take $Q$ greater than needed for all the preceding polynomial moments and the desired accuracy. Use the packing clause of Lemma 10 for this fixed tolerance, and also for $2T$. In the latter sublevel set all velocities are logarithmically bounded, and its midpoints are covered by at most a logarithmic number of unit balls. For midpoints this follows by enlarging the cover of the endpoints by the velocity bound and covering again.

3. Partition $\mathcal D$ by links of midpoint distance $<d$. Take $d$ a logarithmic power much larger than the velocities and the confinement width of all these chords. There are finitely many compact groups separated in midpoint by at least $d$. Replace the fields for these groups by independent full arrays. The replacement can be coupled to preserve the whole winning segment and its action except for conditional probability $O(N^{-Q})$. To see this, confine to tubes within $d/3$ of each group's midpoint set. Kinetic excess and Track 159 (1) confine **all** the indicated chords with the stated reliability, in the original sample and in the copies. Use the independence of separated confined actions before restoring the full fields. Endpoint minimizations and paths can be recovered by compact restrictions and rational time cuts. The unrestricted winner is unique in the through refill, and on successful agreement it is retained. The number of groups is logarithmic so it can be paid by increasing the reliability. This is the separated experiment used for (13) in Track 176. On failure, Cauchy–Schwarz and the polynomial moment bounds pay for $B_0$. The copies have the same type of polynomial bound by the endpoint range and the correction bound. A fixed power margin absorbs logarithmic factors.

4. In the independent experiment, the line rule gives one deterministic line for every possible winner in a given group of $\mathcal D$. Here is the verification. Choose $R$ larger than ten times the maximum velocity bound and ten times the bound on the diameter of any chain group in $\{D\le D_*+2T\}$. Such a diameter is bounded by a constant times $(1+d)$ times the number of midpoint covering balls, using a simple chain in the finite graph of balls. Enlarge $R$ further if needed. For any possible seed $(m_*,v_*)\in\mathcal D$, every retained pair satisfies $D\le D_*+2T$, since the seed itself is a comparison in (11). The velocity cutoff loses no such pairs. Moreover in computing the minimum in (11) any improving comparison below the seed value is in $\mathcal D$ and hence available in velocity. Thus within the search ball the retention rule is the restriction of the same intrinsic rule with unrestricted comparison velocities. It retains all pairs of $\mathcal D$ in the ball.

   More explicitly, on the full $2T$ sublevel impose (11) with unrestricted comparison velocities and no seed restriction on $m$. Its group containing the seed fits entirely in the seed ball by the diameter bound. Conversely every member reached by the local rule belongs to that intrinsic group. All seeds of the same $T$ group are linked in the intrinsic rule. This proves seed independence, even if several $T$ groups now use the same line. The selected centers have logarithmic velocity and logarithmic distance from the seed midpoint. They may have large absolute position.

5. In this experiment use (9) before clipping. On the simultaneous motion and correction event, $|X(s)-m_g|$, the velocity, and the absolute subarc costs are logarithmically bounded. Thus $U$ can be chosen a logarithmic power so clipping costs $O(N^{-Q/2})$ times a fixed polynomial by Cauchy–Schwarz, increasing $Q$ as above. The original clipped statistic agrees on successful replacement. Combining the comparisons gives (12). The exponents in the polynomial moment bounds can be fixed using the coercivity ball and one fixed power enlargement, since every subsequently chosen logarithmic power is eventually smaller than $N$. The argument in higher fixed moments uses the corresponding moment of the conditional mean on bad prices.

Finally apply the exchange of Track 176 Theorem 5 at the outer gap, followed by ordinary conditioning at $\pm t$. The observation is translation invariant before taking expectations. Thus $J$ applied to the uncentered (13) is the independent annular expectation of the first term of (12). The second term has annular expectation $C_{(-1,1)}(f)$ by Track 176 (16). Jensen applies because the error in (12) is translation invariant and the rerooted inner marginal is the through marginal. Centering costs at most another copy of the error since $C_{(-1,1)}(f)$ is centered. This proves (5) at the level of the projection. $\square$

This construction selects a different lift from $C_{\rm int}^{\rm mark}$ of Track 203 (4.7). In particular no assertion that those two marked functions approach one another in $L^2$ is needed.


## 4. Conditioning local observations and separating the outside competition

Here and below a logarithmic power at $N$ means $C(1+\log N)^C$ with fixed constants. We only require the logarithmic-aperture inputs of Track 193. In particular we need neither the polynomial-aperture extension in Track 218 nor its proposed full-plane TV lift.

Fix $0<t<1$. A local record about $Z$ consists of the two prices at $\pm t$ anchored at $Z$ on a prescribed disk about $Z$, and the selected path relative to $Z$ and its additive action on $[-t,t]$. We can also keep the *unanchored* scalar $M$ in the normalization of $p$. Use countable evaluations and continuous extension, with fixed defaults on failures. The record may be enlarged to include the central field in a bounded cylinder about $Z$. For this enlargement include a confinement margin for all the cylinder's own chords, which are confined by kinetic excess and the simultaneous correction estimate. In uses of an absolute level, reanchoring $p$ subtracts the appropriate exterior constants from $M$.

### 4.1. A local comparison experiment

We give details of the quantifiers since a gap at any **specified** radius may fail with only a power of that radius. For $N$ dyadic fix a desired reliability $N^{-Q}$, a logarithmic power for the observation radius, and another one for an upper cutoff $Y$ on the score. Enlarge $Y$ as needed. All parameters in this section are fixed before varying $N$. The symbol $Q$ can be increased arbitrarily.

**Lemma 4 (an available separating annulus).** There are sets of outer prices $\mathcal G_N$, with $\Pi(\mathcal G_N^c)\le C_Q N^{-Q}$, and a logarithmic power $R_N$ with the following properties. For $p\in\mathcal G_N$ the ordinary filling can, for records with $Z\in B_2$, be replaced to error $C_Q N^{-Q}$ in variation by this experiment.

* Take the two independent ordinary outer slabs to $\pm t$, restricting starts to $B_r$ and queries to $B_{2r}$ for some $r\le R_N$. Use the resulting unanchored prices on that disk with an independent ordinary central strip, restricting the joins to $B_{2r}$. Find the best path, its middle point $Z_l$, score $M_l$, and local record. Use only its reports with $Z_l\in B_2$.
* Independently draw one far score with survival $a(y)$. Keep the report just when the far score exceeds $M_l$.

For the comparison statistic of Tracks 203 and 218 write
$$
 F_{\rm out}(y;p)=\mathbb P_p\{\inf_{|x|\ge2}(H_0(x)+G_0(x))>y\}.
$$
If $B(y)$ denotes the survival for the local experiment with the same restriction $|x|\ge2$ imposed at the middle, then
$$
 \sup_{y\le Y}|F_{\rm out}(y;p)-B(y)a(y)|\le C_Q N^{-Q}.        \tag{14}
$$
The radius $r$ can be chosen the same for any **two** prices in $\mathcal G_N$. In the local problem the marks in $B_2$ with $M_l>Y$ have mass $O(N^{-Q})$, and on marks there one may truncate the path positions, chord velocity and absolute subarc costs at suitable logarithmic powers with that error. The observation disk and these truncations can be well inside $B_{r/4}$. The comparison holds also when joins in the local problem are translated by a common vector of length at most one, keeping the data in physical coordinates and allowing the same unit margin for queries.

**Proof.** The following construction gives the sets in the lemma. Use Track 176 Lemma 10 at parameter $N^A$, $A$ large enough to beat $Q$ in its exceptional probability. Work at prices satisfying its coercivity, unit oscillation, and packing conclusions. On an ordinary fill take the simultaneous correction estimate of Track 159 (1) with constant bounded by a logarithmic power, at cost $O(N^{-Q})$. Coercivity puts the endpoints of every trip of score at most $Y$, and of every optimizer beating the origin trial, in a fixed polynomial ball. Indeed the full kinetic cost is $|x-y|^2/4$, while the negative allowance in (14) of Track 176 is only $|x-y|^2/8$. The remaining quadratic term and positive power absorb the logarithms. A cut at a proposed middle point gives the same conclusion for that point by kinetic excess. For queries on any of the logarithmic disks used here, arms to one site also localize. One can include a bound $|H(x)|+|G(x)|\le C(1+\log N)^C(1+|x|)^a$, $\alpha<a<1$, in the good data. To see the required tail, the compact-view comparison in Track 159 §4 with horizon a large power of $N$ and the unit reconnection estimate in Track 176 Lemma 10 bound the unit-ball oscillation at every prescribed depth in $[0,1]$ by a logarithmic power with failure $O(N^{-Q-2})$, uniformly in that depth. Apply dilation at spatial radii $2^j$ with parameter $N2^j$, sum the failures and absorb $(1+j)^C$ by $2^{j(a-\alpha)}$.

On the polynomial ball, comparison with the diagonal trial and subdivision of a price change into unit steps show that the optimizing arms to any fixed middle site have logarithmically bounded displacements, uniformly over sites in the ball of relevance. For a displacement $l$ their possible price gain is at most $(1+l)$ times a logarithmic bound, against a quadratic penalty. The same holds for the free winner, and for queries at $\pm t$ using the two outer slabs. The field estimate on subintervals confines these arms within a logarithmic distance of their sites and bounds the subarc costs. In particular the minimum value is bounded in absolute value by a logarithmic power. For the lower bound one uses that the least deterministic kinetic score is bounded below by minus a logarithmic power. This last assertion follows directly in the proof of Track 176 Lemma 10 from nonnegativity at the rooted cut, the logarithmic comparison of $H+G$ with that cut on the polynomial ball, and unit subdivision with kinetic absorption. It can be imposed as a property of the prices, with the same exceptional probability. Upper bounds use the zero trial. Take $Y$ large enough for the asserted upper cutoff, also allowing the trial through a fixed site at distance three. All of these choices precede packing.

Consequently any competitive middle site of score at most $Y$ belongs to the deterministic set
$$
           H(x)+G(x)\le (1+\log N)^{C_1}
$$
on the polynomial ball, with $C_1$ sufficiently large. Here the two arm minima are compared with the diagonal using the preceding bounds. This set is covered by a logarithmic number of unit balls by applying the packing clause to the diagonal pairs in the corresponding deterministic near set. The same argument applies to the constrained minimum outside radius two. Choose a width $w$ a larger logarithmic power than all the motion margins, observation radii and truncations above. Exclude from the possible radii the intervals of radius $10w$ around the norms of the covering centers, for both price pairs if needed. Starting well above $20w$, a logarithmic interval longer than the sum of those lengths contains an available $r$. This uses additive widths, with no iteration of multiplicative enlargements.

For clarity about the comparison in law, initially use the original field. Low-score optimizing middle sites are either inside $r-8w$ or outside $r+8w$. For the former the indicated optimal arms stay inside $r-6w$ and are retained by the local experiment. For the latter use the best trip with middle radius at least $r+8w$ confined to the region outside $r+5w$, which may have score $+\infty$. These confined data are independent of data confined inside $r+2w$. For the local free problem with ends restricted to $B_r$, no new low-score middle site beyond $r+8w$ can occur on the good event. To check this also for restricted arms, a trip of score $\le Y$ has deterministic kinetic score at most a logarithmic power and hence logarithmic endpoint displacement by the lower bound on $H+G$ and unit subdivision. The excess at its middle cut is logarithmic by the lower bound on the deterministic minimum. Its middle site is therefore within the motion margin of its ends. The same comparison works for an outside-radius-two restriction and arbitrary joins. These bounds allow us to replace the local experiment first by its confined version, then by a full independent copy, charging the ordinary failures in both fields. For reports about $B_2$ the extra queried arms stay in the local region by the same-site comparison. No entire price on the artificial boundary needs to agree after replacement. Independence of the confined actions here is the separated-region input in Track 159 §1, extended by exhaustion. The cut between the two experiments is deterministic given the prices. In particular independence is never asserted conditionally on the motion event. Ties affecting the winning report on successful comparison would be ties of the original optimum, which has a unique middle winner. For path data one uses uniqueness of the segment, as in the compact extension of Track 159. This proves the variation assertion and, by comparing the event of no score at most $y$, (14). $\square$

A useful feature of this proof is that the radius chosen for comparison need not be a function supplied to the test. The winning-group rule of §3 reads only a prescribed neighborhood once the motion bounds hold.

### 4.2. From a small ball to a mark

Write $\nu_p(dz,dE)$ for the joint law of the mark and a record in its own frame, with $E$ denoting the recorded data. We use tests bounded by one. For a record of prescribed logarithmic aperture at $N$, take $p\in\bigcap_{N'\ge N}\mathcal G_{N'}$ over dyadic indices. A record with a smaller aperture can always be used. The observation is fixed when refining $N'$.

**Lemma 5 (regularity in the mark).** With $Q$ sufficiently large, on $B_1$ there is a continuous density in $z$ with values in finite measures on the records in variation norm. Its norm and the norm of its first spatial derivatives are bounded by $C N^4$. In particular, with $\rho_p(z)$ the density for the empty record, the unnormalized expectation at zero of any such observation differs from its integral on $|Z|\le\epsilon$ divided by $\pi\epsilon^2$ by at most $C N^4\epsilon$, $0<\epsilon<1/2$. This works for the clipped rule of §3, including its variable aperture.

**Proof.** Use a smooth cutoff of the mark supported in $B_{3/2}$ and equal to one on a neighborhood of $B_1$. For a small translation $d$, take $N'$ dyadic comparable to $|d|^{-1}$ and at least $N$. In the local experiment of Lemma 4 translate the inner coordinates by $jd$ for $0\le j\le k$, $k$ fixed. In coordinates before translation the outer arrays then have their query arguments moved by $jd$ up to the choice of sign. The entire middle strip has its ordinary law by translation invariance. The admissible joins may be moved with the coordinates because the unit margin version of Lemma 4 works for each translation. The far scalar is independent and is not translated. Thus the translated mark laws, with the rest of the record unchanged, are images by a common measurable map of the two translated array laws, up to $O_k((N')^{-Q})$ on the support in question. In particular the priced score is retained. The cutoff on a translated measure contributes an ordinary smooth translated multiplier. For (11) use a default if a needed query leaves the chosen disk. The comparison failure of that convention has the same bound, since $R$ in (11) is at most the allowed logarithmic power and the velocity and position have the stated motion bounds. The true statistic itself is fixed along the approximation.

By Track 159 Theorem 2.1 the $k$th variation derivative of the translated compact arrays is $O_{k,\epsilon'}((N')^{\epsilon'})$ for any fixed $\epsilon'>0$. Indeed use its large parameter $(N')^\nu$ with $\nu$ sufficiently small and increase the allowed log exponent. Scale the fixed durations and reverse one array as necessary. The product and cutoff rules give for the cutoff joint measure $\nu$
$$
           \|\Delta_d^k\nu\|_{\rm TV}\le C_k |d|^{k-1/2}
                      + C_k |d|^Q .                             \tag{15}
$$
Here differences act on the two mark coordinates only. The common output map can be used on translated experiments by keeping the record relative to the winner. For the extra cylinder data the central field is translated with that winner.

For example take $k=7$ and $Q>8$. The Fourier transform in the mark variable, a measure in the record variable, has norm $O(|\omega|^{-13/2})$ for $|\omega|\ge C N$, by choosing $d$ parallel to $\omega$ with $\omega\cdot d=1$. At smaller frequencies use the mass bound. Inversion and multiplication by $|\omega|$ give the claimed bound in dimension two. This argument can equally be tested against bounded record functions. The Fourier transforms are continuous in variation by the compact mark cutoff, and inversion gives countably additive measures. Positivity follows by continuity from the almost everywhere inequalities against nonnegative tests. This proves the lemma. $\square$


### 4.3. Which version of the conditional law is used

Use the ratio of the two continuous densities of Lemma 5 wherever $\rho_p(0)>0$. For a record carried along with the mark this is a version of the required conditional expectation in the rooted law. Indeed sample a fresh fill and root at its winner, as in Track 176 Theorem 5. At any fixed exterior pair the disintegration is valid for almost every sampled winner. Translating that pair to the sampled winner makes the ball ratios at zero precisely the ratios about the sampled point, with the known correction of constants for absolute scores. The rerooted exterior has the stationary law. For global absolute continuity of the mark in the original coordinates, one can also exhaust the plane by compact restrictions of endpoints and middle positions. On an event where the unrestricted winner is retained in the interior, the same winner is obtained on every larger restriction. To justify absolute continuity without a boundary assumption, use the following argument. Restrict endpoints and the joins at $\pm t$ to compact balls and leave the middle free. Move the join boxes with a small translation, as in Lemma 5. For a Lebesgue-null mark set $A_0$, the probability of an unrestricted winner in $A_0$ retained with a unit margin is bounded by the probability of a mark in $A_0$ in the moving-box experiment. The average of the latter over translations $d$ in a ball of radius $\epsilon$ is at most the variation modulus of the translated outer arrays there. In fact replacing their laws by the untranslated laws leaves a fixed winning experiment plus the translation of its mark, whose average gives zero. Send $\epsilon$ to zero and exhaust the boxes. This uses uniqueness on the unrestricted success event and a fixed tie convention in moving coordinates elsewhere.

In particular $\rho_p(0)>0$ for $\Pi$-almost every rooted $p$. More quantitatively, by the refill identity, for $0<u<1$ and $R\ge1$,
$$
 \begin{split}
 \Pi\{\rho_p(0)\le u\}
   &=\mathbb E_\Pi\int \mathbf1_{\{\rho_p(x)\le u\}}\rho_p(x)\,dx\\
   &\le \pi R^2 u+C R^{-c_0}
    \le C' u^{c_0/(2+c_0)} \quad\text{at }R=u^{-1/(2+c_0)} .
 \end{split}                                                     \tag{16}
$$
The second term uses Track 176 Lemma 4, with harmless adjustment of the radius in passing to the through limit. This proves the part of Track 218 A.4 that we need. By contrast the exact truncated reciprocal identity gives the expected area of $\{\rho_p>u\}$. Monotone convergence gives the expected area of $\{\rho_p>0\}$, requiring a support argument to identify it further. Likewise Campbell integration for the conditional intensity density of the counting law at scale one gives $\mathbb P_{\rm ordinary}(\rho_p^{\pi_1}(0)>0)/c_1$ if the density is stationary in the reanchored coordinates. The upper bound $1/c_1$ follows already. A positive probability of a cheap crossing somewhere in every open disk would by itself give only full topological support. I do not use either asserted strict positivity everywhere or an evaluation of a merely almost everywhere disintegration at an arbitrary deterministic mark.

## 5. A stationary bound in the competition metric

Here is the quantitative comparison. It is for the local record **before a fresh second optimization**. The second optimization in Track 218 B.3 would require access to the far field that has just been integrated out.

Take $s_0>1+\alpha$. Use the metric of Track 218 (0.3)
$$
 \begin{split}
 d(p,p')={}&\sum_{j\ge0}2^{-s_0j}
    \min(1,2^{-j\alpha}\|p-p'\|_{B_{2^j}})^\theta+\Delta(p,p'),\\
 \Delta(p,p')={}&\sup_y e^{-c_+ y_+^\eta}
        \min(1,|\log F_{\rm out}(y;p)-\log F_{\rm out}(y;p')|).
 \end{split}                                                       \tag{17}
$$
Here and below the profile norm is the maximum of the two sup norms. Equal zeros in the two survivals give distance zero for that comparison, and one zero gives truncated distance one. Right continuity allows a countable supremum. Choose the positive tail constants sufficiently small. In particular with $E(y)=\exp(c_+y_+^\eta)$ require that the true marked score at the origin has $\mathbb E_\Pi E(M)^{M_*}<\infty$ for the fixed moment order $M_*$ below. This is possible by the unit compact-view comparison of Track 159 §4, motion and reconnection as in Track 176 Lemma 10. More explicitly the score at zero is at most the sum of the two unit diagonal costs there. In the through view, simultaneous upper correction bounds on a ball of radius a large polynomial in $N$ in a polynomial-horizon comparison trip give a logarithmic upper bound outside probability $O(N^{-c})$, including the event of the root leaving that ball. This is a stretched exponential upper tail. The constants in a stretched exponential upper bound may always be decreased before defining (17).

Choose $\gamma_j=j\gamma_1$ with $\gamma_1\ge64$, $M_*\ge 8\gamma_5+40$. Take $s=1/\theta\ge 100$ so large that $M_*/s<c_0/(2+c_0)$ in (16). These choices define a stationary variant of the ladder, with extra costs specified next. Set $Q=\lceil 10s\rceil$ in Lemmas 4–5, and take a fixed logarithmic observation power high enough for §3. Write $N_0(p)$ for the first dyadic index beyond which all the good price tests in Lemma 4 hold, including the index itself. We may increase the exceptional probability exponent of the **price** tests to $4M_*+2Q$ by increasing the initial power $A$ in that proof. Then $\mathbb E_\Pi N_0^{M_*}<\infty$ by dyadic summation. The error for ordinary arrays remains $O(N^{-Q})$. For powers of $\log L$ in §3 that depend on the target accuracy one can fix the construction for accuracy $L^{-1}$ and replace $L$ there by $L^{\lceil P\rceil+1}$. Only the constants in front of the logarithmic powers then vary with $P$. Increasing the fixed observation exponent by one covers all sufficiently large $L$ for each fixed $P$.

**Lemma 6 (admissible stationary weight).** On a full stationary domain one can take a weight $V\ge1$ with $\Pi(V^{M_*})<\infty$ and
$$
 V(p)\ \ge\ \max\big\{ N_0(p),\rho_p(0)^{-1/s},
                    \mathbb E_\Pi[E(M)\mid p]\big\}.              \tag{18}
$$
It may also dominate any specified finite list of nonnegative $L^{M_*}$ costs. For any chosen measurable scalar $S$ write $P_S$ for conditioning on $S$. We can arrange $KV^r\le4^{r/M_*}V^r$ for $1\le r\le M_*$ and the two scalar comparisons of Track 203 (1.11)–(1.12).

**Proof.** Each term on the right of (18) is in $L^{M_*}$ by the above estimates and Jensen. Take $g$ to be one plus the sum of the $M_*$th powers of the costs. With $T=(K+P_S)/2$, put
$$
 W=\sum_{n\ge0}2^{-n}T^ng,\qquad V=W^{1/M_*},\qquad
 V_S=(P_SW)^{1/M_*}.
$$
By stationarity $\Pi W=2\Pi g$ and $KW,P_SW\le4W$. Jensen proves the claims, including $P_S V^r\le V_S^r$ and $V_S(S(p))\le4^{1/M_*}V(p)$. Remove null exceptions and their countably many positive-probability preimages under both kernels. This is the resolvent calculation of Track 203 with different initial data. It gives bounded propagation, with no strict drift conclusion. $\square$

**Theorem 7 (local marked observations with arbitrary competing wells).** For the $B^{[L]}$ of Theorem 3, at its fixed desired accuracy, there are versions on the stationary domain with
$$
 |F_L(p)-F_L(p')|
 \ \le\ C_P L^2\, d(p,p')\big(V(p)^{\gamma_1}+V(p')^{\gamma_1}\big).
                                                                    \tag{19}
$$
The bound also applies to the conditional expectations of arbitrary observations bounded by one of the local record of §4 with radius at most the prescribed logarithmic power at $L$, with uniform constants for that aperture. For a fixed disk there is a constant independent of the test. In the latter assertion the record is taken with the mark as spatial origin. It includes the prices at $\pm t$ after anchoring. The estimate permits simultaneous changes in local and remote prices.

**Proof.** Normalize the observation by its clipping bound, so it has absolute value at most one. Let $d=d(p,p')>0$, and first assume $d\le L^{-1}$ and $d(V(p)^{\gamma_1}+V(p')^{\gamma_1})<1$. Choose $N$ dyadic with $1/d\le N<2/d$. Then both prices are good for every index at least $N$, and their mark densities at zero are at least $N^{-s/64}$. All subsequent estimates are for sufficiently large $N$ with constants independent of the two prices. On any requisite logarithmic disk $B_{R_N}$, (17) gives
$$
        \|p-p'\|_{B_{R_N}}\le C R_N^{\alpha+s_0s}d^s
                                      \le N^{-0.98s}.           \tag{20}
$$
Use the single separating radius for the pair from Lemma 4.

**Local laws.** The variation difference of the two *ordinary* local experiments, retaining both price levels at the joins and any subsequent common randomization, is at most $C N^{-0.8s}$. To check this with growing apertures use Track 193 (59) and the proof of (60). For clarity split each outer slab into $k_0$ equal pieces and restrict intermediate joins to larger logarithmic disks. The uniform chord bound for the whole array gives error $O(N^{-Q})$, since each outer endpoint is in a logarithmic disk. At mesh $2^{-n}$ with $n=\lfloor\epsilon s\log_2 N\rfloor$ each factor has an approximating subprobability with variation error $C2^{-cn}$ and variation Lipschitz cost $C2^{C n}$ for any bounded test of the output. The exponents in (59) work for every fixed number of pieces by scaling. Expand by the first approximating factor, with previous factors signed differences and later factors full. The two entering prices are at distance at most (20) for every fixed earlier array sequence by nonexpansion. The resulting bound is
$$
       C_{k_0}2^{C n} N^{-0.98s}+(C_{k_0}2^{-cn})^{k_0}
                                     +O(N^{-Q}).
$$
Choose $C\epsilon<0.08$ and then $c\epsilon k_0>1$. Add the two bounds for the two faces. This proof retains the whole continuous output, as needed for a Borel rule such as (11). It uses the mechanism of Track 193 Theorem 20 on logarithmic windows. No smooth dependence of the rule on the selected group is needed.

**Survival comparison.** Denote the two local laws by $\mu_i$, $i=1,2$, and the two far survivals by $a_i$. Use the notation $B_i$ from (14), and $F_i=F_{\rm out}(\cdot;p_i)$. Thus $|B_1-B_2|\le C N^{-0.8s}$ uniformly. The elementary inequality for nonnegative $u,v$,
$$
 |u-v|\le(u+v)\min(1,|\log u-\log v|),
$$
also holds with the zero conventions. Put $e(y)=\min(1,d E(y))$. By (14) and (17), for $y\le Y$,
$$
 B_1(y)|a_1(y)-a_2(y)|
   \le e(y) B_1(y)(a_1(y)+a_2(y))+C N^{-0.8s}.                \tag{21}
$$
We must use this estimate **at the random local score**. On $\{|Z_l|<1\}$ the best local score constrained to $|x|\ge2$ is strictly larger than $M_l$, except possibly for ties. For precision, in the local experiment the middle sites of the unconstrained optimum are unique almost surely. One can condition on the two prices on the compact join disks, then use Track 159 (7) for separated middle sites in the positive inner strip, with exhaustion for the middle location. The constrained infimum is attained by compact joins and coercivity at infinity. Therefore for $0<\tau<1$,
$$
   \mu_1\{|Z_l|<1,\ B_1(M_l)<\tau\}\le\tau .                    \tag{22}
$$
Indeed, the set of scores with $B_1(y)<\tau$ is an upper ray. For every $y$ in it the probability of $|Z_l|<1$ and $M_l\ge y$ is at most $B_1(y)$. Take its left endpoint if included, or a decreasing sequence otherwise. This estimate avoids any lower-tail assumption on the survival of the nearby competitors.

On the complement of (22) divide (21) by $B_1$, using $\tau=N^{-0.4s}$. On (22) pay its mass. For a signed record test of absolute value at most one restricted to $|Z|\le\epsilon<1/2$, Lemma 4, the local variation difference and (21)–(22) now bound the absolute difference of the two true unnormalized integrals by
$$
  \sum_{i=1}^2\mathbb E_{p_i}
       [\mathbf1_{\{|Z|\le\epsilon\}} e(M)]+C N^{-0.4s}.        \tag{23}
$$
In detail, integrate the absolute survival difference under $\mu_1$ on the indicated local marks up to $Y$. Replace $\mu_1$ by $\mu_2$ in the term with $a_2 e$ at the local variation cost. The factors $a_i$ now insert the independent far comparison. Return to the true law with the same bounded test, paying also the upper-score and motion failures. The estimate is valid for the constant record test too. This argument uses the one-dimensional survival function only as an input to a *relative* inequality. The rest of the near competition may be correlated with the local report.

**Normalization.** Set $\epsilon=N^{-s/8}$. Divide (23) by $\pi\epsilon^2$ and apply Lemma 5 on each side, including to the bounded score test $e(M)$. If $I_i$ denotes the record density integral at mark zero and $\rho_i=\rho_{p_i}(0)$, we get
$$
 |I_1-I_2|,\ |\rho_1-\rho_2|
     \ \le\ d(\rho_1 V(p_1)+\rho_2 V(p_2))
           +C\big(N^{-0.15s}+N^{4-s/8}\big).                   \tag{24}
$$
The bounded truncation in $e$ means the variation errors have no exponential multiplier. At zero its conditional mean is at most $d\,\mathbb E_\Pi[E(M)\mid p_i]$ by §4.3. The normalization error of $I_i/\rho_i$ is bounded by the sum of the two left differences divided by the **larger** density, since $|I_i|\le\rho_i$. The two error powers after division by $N^{-s/64}$ are $O(N^{-1})$ for $s\ge100$. This proves the stronger bound $C d(1+V(p)+V(p'))$ in the present case.

If the product with the weights was at least one, use the trivial bound two. For $d>L^{-1}$ the same bound costs at most $2Ld$. Undo clipping normalization, using $U\le C_P L$, and absorb bounded initial ranges in the constant. The case $d=0$ has identical anchored prices. For the uncountable bounded-test assertion one can use the measure versions of Lemma 5 for each of countably many aperture cutoffs and then variation duality. This proves (19). $\square$


## 6. Consequences for Wall B and the radial splitting

### 6.1. Calibration without membership of the twice-filled statistic

Use the stationary version of the seminorm of Track 186 (3.4) with (17), (18) and the scalar sup norm of Track 203 (2.8). Thus the fiber part of the norm at level $j$ is
$$
 \sup_{p\ne p',\,S(p)=S(p')}
 \frac{|F^\perp(p)-F^\perp(p')|}
      {d(p,p')\,[V(p)^{\gamma_j}+V(p')^{\gamma_j}]/2},
 \qquad F^\perp=F-P_S F.                                        \tag{25}
$$
The scalar part is $\|P_SF/V_S^{\gamma_j}\|_\infty$. One may use the common full domain in the preceding proofs, or the essential version on conditional pairs. On a fiber the difference in the numerator equals $F(p)-F(p')$. Only this fact is used for the norm of the approximants. There is no assumption here that $P_S$ preserves a shear-invariant subspace.

**Corollary 8 (stationary calibration on the modified ladder).** For the norm above at level one, (5) holds with $D=2$. In particular, if the one-line expansion (4) holds in this norm on the genuine invariant tests, the eigenvalue and its nonzero projection are forced as in Theorem 1. This implication also holds for a direct weighted Lipschitz norm using all pairs and a weighted sup norm, with no scalar coordinate.

**Proof.** The scalar norm costs at most $2U$ and (19) bounds (25). The second assertion follows from the same bounds. The representative of (13) on transformed data can be defined by mark-ball ratios before centering. The change (3) in the two ordinary arms fixes the mark, and (7), (10)–(11) fix the statistic. Consequently each ratio is invariant, including under rotations and reversal about the centered ball. The domain of existence of the limit with positive mark density is invariant as well, so one can give a common default on failure. In particular invariance is inherited from the finite experiment and does not use a slope at infinity. Theorem 3 and then Theorem 1 finish the proof. $\square$

The new inputs to this variant of the ladder are the good-scale cutoff and conditional score moment in (18), sufficiently small tail constants and a sufficiently large first weight exponent. These are stationary choices, made **before** a putative proof of (4). The result bypasses the calibration function membership request in WB-3 for this route. It does not show that the specific function $C_{\rm int}^{\rm mark}$ belongs to the original space. It gives no comparison of its two independent refills on a competing remote well. Nor does it prove uniform integrability of (18) for the nonstationary well laws in Track 170.

A useful quantitative form follows just from (5). For every $\epsilon>0$ the prediction norm on the stationary invariant unit ball is bounded below by $c_\epsilon 2^{-n(\beta+\epsilon)}$ for all large $n$. Indeed choose $\eta<\epsilon/2$ in Theorem 1 and use (1), (5) and (6), without (4). In particular no supercritical estimate on that whole ball can hold. The statement concerns the operator norm. A worst-case lower bound cannot be applied as a lower bound to the second stage of every proposed coupling, as attempted in Track 218 B.4(3).

### 6.2. An obstruction to using the proposed scalar as an invariant block

Let $\sigma_r$ be normalized circle measure in the plane and let $r_1<r_2$ be positive. The proposed Option I coordinate of Track 184 (2.13) is, up to a constant,
$$
             S(p)=(\sigma_{r_2}-\sigma_{r_1})(H+G).              \tag{26}
$$
There is a distinction between the difference tilt at time zero and the action (3) on two **separated** time faces.

**Proposition 9.** At positive depth, any function of (26) pointwise invariant under (3) on all continuous admissible price pairs with arbitrary slopes is constant. In fact every fixed-window observable of the two faces invariant in this sense is constant, when arbitrary continuous data on two disjoint windows can be extended in the state class. The assertion holds on the class of pairs with arbitrary slopes obtained by (3) from coercive sublinear pairs.

**Proof.** Let the test use a ball of radius $R$ and choose $t|a|>2R$. On that ball prescribe any pair of anchored data. On its translate by $ta$ for the first price, and by $-ta$ for the second, prescribe a second arbitrary pair after undoing the linear additions in (3). The constants on those translates are free. The prescriptions are on disjoint disks for each price, and continuous extensions can be made equal to a positive sublinear power outside a larger ball. These pairs satisfy the coercivity requirement. Invariance equates the two arbitrary values. Finally (26) can take any real value, for example by varying a radial bump on the larger circle. $\square$

Thus the full scalar block of all functions of $R_{\rm rad}$ cannot be included as a direct summand of that pointwise invariant space in its literal finite-window form. Allowing an extension by an asymptotic slope on full faces loses the intended restriction, for the reason in Track 176 §14. This is separate from failure of lumpability. A scalar can still be used to **bound** a norm as in (25). The same obstruction does not apply to a prediction of a time-zero sum observation, since it is not a cylinder of the two face prices. For example $K$-compatible candidates for invariant scalar coordinates include the conditional expectations in (13). A spectral estimate for them would still need proof.

### 6.3. Why dropping the shear restriction to save the scalar block fails

The full two-face space has an obstruction even for observations of the winning region. Let
$$
 A_f(p)=\mathbb E_\Pi\left[\int f\,dA\mid p_1=p\right],\qquad
 a_0=c+\tfrac12\mathrm{tr}\,q_{(-1,1)}(0).
$$
The zero-mean scalar $A_f$ is rotation and reversal invariant. Its projection is the same integral of the unmarked action density by exchange. By Track 176 Theorems 16–17,
$$
             JK^n A_f=\lambda_*^n(a_0+O_{L^2}(h_n^2)),
 \qquad c,\ a_0\ \text{linearly independent}.                    \tag{27}
$$

**Theorem 10 (two independent responses in the stationary norm).** On the full rotation- and reversal-even space with (25), for every $\epsilon>0$ the error of **any** rank-one approximation to centered $K^n$ from level one to $L^2(\Pi)$ is at least $c_\epsilon 2^{-n(\beta+\epsilon)}$ for all sufficiently large $n$. The same is true with the scalar-free norm in Corollary 8. This precludes simultaneous supercritical norm bounds for the four blocks of a rank-one Schur remainder on that full space.

**Proof.** Clip $\int f\,dA$ to a logarithmic power at $L$, take conditional expectation and center. By the through path bounds (Track 176 §5, using the polynomial-horizon comparison at any prescribed reliability) this approximates $A_f$ to $O_P(L^{-P})$ in $L^2$ for every chosen $P$, where the subscript denotes dependence of the constant on $P$. Theorem 7 applies to the clipped observation, so its level-one cost is at most $C_P L^2$. Pair it with $F_L$ of Theorem 3. Choose $L=2^{\lfloor\eta n\rfloor}$ with $0<2\eta<\epsilon$ and then $\eta P>\beta$. By (5)–(6) and (27), the two projected images divided by $\lambda_*^n$ converge to $c,a_0$. Their least gain on the Euclidean coefficient unit circle is eventually bounded below by a positive constant, also for complex coefficients. Every linear map of rank at most one kills some combination with unit coefficient norm. Test the error there, using the cost bound and the contraction of $J$. This proves the claimed lower bound. Four supercritical block estimates with bounded splitting would give a rank-one approximation with strictly faster error by the sum of the four norms. $\square$

In particular, one cannot remedy Proposition 9 by proving the proposed rank-one estimate on the unrestricted even direct sum and restricting at the end. The obstruction uses the uncorrected action in addition to the corrected action. Neither the continuous strip nor a claim about a remote well conditioned on a large deficit enters its proof.


## 7. A different approach to the gap by keeping the score

We next give a finite-dimensional reduction directly for bounded observations. The idea is to propagate the **unnormalized joint law of position and value** of the winner, with a signed observation inserted. In a separated trial the only data a losing region needs to supply are its survival probabilities. At a failure of separation it is important to expose only the annuli up to the **first** failure. The expectation on the remaining strip is then the same unknown transition applied for a shorter time. Charging all failures against the original bounded test at a fixed scale would leave a nondecaying error.

Here is the result to be proved in §§7–10. Let $X$ consist of the two anchored time-zero prices on $B_1$ about the selected middle point, with their ordinary spatial and cost rescalings. Denote by $T_n$ the prediction of a bounded Borel test of the observation at spatial radius $2^{-n}$, in unit coordinates, given the rooted exterior $p_1$ under $\Pi$. Thus $T_n=K^n T_0$ with this convention for the end observation. The argument allows a fixed larger disk. It also allows the central path and action on a fixed strictly interior time interval, and the two arriving prices at its ends on a fixed disk, in the same inner units. In this extension the time interval will be $[-t,t]$, $t<1$.

**Theorem 11 (finite spectrum for bounded-window prediction).** For every fixed $d>0$, there is an expansion
$$
 T_n=\sum_{\lambda\in\Lambda}\sum_{l=0}^{l_\lambda}
              n^l\lambda^n U_{\lambda,l}
                    +O_{\infty\to L^2(\Pi)}(2^{-dn})             \tag{28}
$$
with a finite set of nonzero complex numbers and bounded finite-rank operators. One can retain only values of modulus $\ge 2^{-d}$, with strictly faster error at the cutoff. The coefficients with distinct bases and powers are unique at the retained orders. The same holds with any fixed finite output moment in place of two, and on restriction to the symmetry classes of the input tests. The assertion is about prediction from a fixed bounded observation, with the **sup** norm on the observation. It is not a quasi-compactness assertion about $K$ on the whole Hilbert space, or on all of (25).

The constant term for a test is its mean and all other visible bases have modulus strictly less than one. The theorem reduces the supercritical part of bounded-window prediction to a finite point-spectrum question. It does not specify the list or the ranks. We prove it without an assumption about the spectrum of an unconditioned one-sided score transition.

### 7.1. A space for the renewal equation

Use $a\in(\alpha,1)$ as a growth exponent in this section and take $0<\nu<\alpha/3$ small enough for Track 176 Lemma 10. For each dyadic $R\ge2$ admit pairs of prices on the plane or on a common finite union of closed boxes containing zero. For measurability it suffices to use integer-corner boxes, and to include the full plane. Anchor at zero. Require on the allowed sets that
$$
 \begin{split}
 H(x),\,G(x)&\ge-R(1+|x|)^a,\\
 H(x)+G(y)+|x-y|^2/8&\ge R^{-1}(|x|+|y|)^\nu-R .
 \end{split}                                                     \tag{29}
$$
Take the least such dyadic size $R(p)$. Use continuous prices on each domain. Arbitrary constants removed in this convention must be restored in the recorded minimum. The states are a countable union of Borel sets in continuous-function spaces. Suprema, infima and the defining inequalities can be tested on compact exhaustions. The stationary rooted law is supported here and
$$
                    \Pi\{R(p)>r\}\le C r^{-c},\quad r\ge2        \tag{30}
$$
for some $c>0$, by Track 176 Lemma 10 and the dyadic estimate in Lemma 4 above. No large moment of $R$ will be required of $\Pi$.

For $D>0$ let $\mathcal X_D$ consist of complex finite-measure kernels on $\mathbb R^2\times\mathbb R$, Borel in the state, with norm
$$
                 \|f\|_D=\sup_p R(p)^{-D}\|f(p)\|_{\rm TV}.
$$
The TV norm is variation mass. This is a Banach space by pointwise completeness and measurable limits. Given a fixed unit observation test $B$ of sup norm at most one, define
$$
    f_n(p,dz,dy)=\mathbb E_p[
         B(\text{view at scale }2^{-n})\,\mathbf1_{\{(Z,M)\in(dz,dy)\}} ].
                                                                    \tag{31}
$$
Use an ordinary independent filling on $(-1,1)$. In particular $\|f_n\|_D\le1$. The same experiment without $B$ gives a probability kernel $m(p)$ independent of $n$. Formula (29), the trial at zero and the ordinary correction bound localize every fixed experiment almost surely. Compact exhaustion and the separated-site estimate Track 159 (7) give uniqueness of the winning site. They also give the required uniqueness at rational interior times, hence of the central segment. Measurable versions are obtained by compact minimization. A single score in a fixed such experiment has no atoms. Indeed restrict the endpoint pairs to a compact ball and use Track 159 Theorem 2.1 for addition of a constant to the whole cost array on that ball. The resulting score law is continuous in TV under translation, hence absolutely continuous by averaging small translations. Exhaustion gives the assertion. This last fact also justifies strict comparisons between independent groups.

Two elementary bounds will be used repeatedly. Write $b=2^k$, $h=b^{-z}$, $k\ge1$. Evolve the outer slabs to $\pm h$ and write $q$ for the inner normalized prices on the whole plane, anchored at zero. They are formed in the original spatial frame by $b^\alpha p_h(x/b)$ before anchoring. With the joint law of the slabs,
$$
             \mathbb E_p R(q)^u\le C_u (b R(p))^{C_u}
                               \qquad(0<u<\infty).              \tag{32}
$$
The same bound holds for the removed levels in inner units. To verify (32), put $\tau=1-h$. For the one-face lower bound absorb $R|x-x'|^a$ and the correction logarithms in a fraction of the incoming kinetic square, with $x'$ the query. A zero trial bounds the level above. For the joint bound add the two incoming kinetic terms of durations $\tau$ to the inner kinetic allowance $|x'-y'|^2/(8h)$ in physical units. Their combined effective duration is $2\tau+4h=2+2h$, uniformly below four since $k\ge1$. Thus a fixed fraction can be kept for displacement squares while still paying the negative $|x-y|^2/8$ of (29). Transfer a fraction of the positive $\nu$ power to the new endpoints using these displacement squares, and absorb the correction logarithms in the remaining powers. The new constants and inverse positive coefficient are bounded by fixed powers of $b,R$ and one plus the ordinary correction variable. Taking moments gives (32). In particular this works for the state at any later deterministic cut without multiplying a moment cost at every intervening annulus.

If we stop after $k\le n$ layers, the exact continuation law in (31) is $f_{n-k}(q)$ pushed forward by
$$
             (x,y)\mapsto (b^{-1}x,\ b^{-\alpha}(y+c_q)),        \tag{33}
$$
where $c_q$ is the sum of removed levels. If inner coordinates are translated, also restore the origin in (33). This operation has variation norm at most one, **with no factor $b^2$**. In the case of several conditionally independent priced regions, replace the winning region's $m$ by $f_{n-k}$ in each summand, integrate the other $m$'s, and keep the least score in common coordinates. Thus the norm costs at most the sum of the winning candidates' norms. The same rule allows bounded restrictions on the record $(Z,M)$ but no unrecorded future selection. These facts follow by conditioning on the exposed slabs and the independence of all remaining strips.

### 7.2. A reset of the price aperture

We describe precisely the estimates on a cut of depth $k$ used in the renewal argument. Let $\sigma>0$ be a fixed sufficiently small number, for instance $\sigma=\gamma/100$. There are two uses.

* In the uniform estimate take any state with $R(p)\le b^\sigma$.
* In the stationary estimate take $p\sim\Pi$ and restrict to $R(p)\le b^A$ for any fixed $A$. Exceptional probabilities in this case are integrated against $\Pi$, with the restriction still in place.

In either case fix an arbitrary failure power $Q$. A cut experiment uses the independent annular slabs, and can use independent uniforms $u\in[0,1]^2$, $v\in[0,1]$ in inner units. In the frame $x\mapsto(x+u)/b$ use the **unanchored** two prices, adding $v$ to the first in inner units. Retain the shifts for undoing the coordinates. The following lemma spells out both the compact operation and what happens if its use is erroneous.

**Lemma 12 (cut and first failure).** For all sufficiently large $k$ one can perform the following construction.

1. Using only the two outer arrays on deterministic compact start and query balls, the input prices there and the frame just described, make a list of at most $(1+k)^C$ compact price pairs $p_i$ of sizes $\le (1+k)^C$. More precisely the list algorithm after computing the shifted unanchored prices uses **only those prices** on a fixed ball, without the frame variables as additional arguments. The list includes positions and levels for putting the trials back in their common frame. The algorithm may return an empty list. Compare independent ordinary trials on the list and undo the frame. A final clipping to $|Z|+|M|\le b^C$ in original coordinates is allowed here and will be used. The observation is always made about the trial's own winner.
2. The true experiment and this list experiment can be coupled to agree on their recorded outputs including the bounded inner observation, off the following disjoint events. At the cut a bad event is measurable from the outer data. Its probability is $\le C_Q b^{-Q}$. Subsequently a first bad annulus $i\ge1$ has probability at most $C_Q(b2^i)^{-Q}$, and is known after exposing through depth $k+i$. At $n\ge k$, a last failure in the remaining central strip of depth $n$ has probability at most $C_Q 2^{-nQ}$. At any of the earlier failures the future for the true experiment is ordinary and the list futures are ordinary and mutually independent, conditional on the exposed history. No independence between the two experiments is required.
3. At a failure after $i$ additional annuli, the continuation states for either side have $D$th moments, even before intersecting with failure, bounded by $(b2^i)^{C(D,A)}$ up to constants and fixed powers of $1+k$, with $A=\sigma$ in the uniform case. The power of $b2^i$ here is independent of the chosen failure power $Q$. The same assertions hold with $2D$ in place of $D$.

**Proof. Step 1, the deterministic and random bounds at the cut.** We give details of the uniform case first. All locations relevant for scores within any fixed logarithmic slack in outer units are in a fixed polynomial aperture by (29), the zero trial and the simultaneous field estimate. For the motion estimate one needs the sharper fact that physical velocities of relevant full chords are $o(b^\gamma)$ by a power. Indeed the full kinetic term minus its allowance leaves $|x-y|^2/8$. Thus displacement is $O(b^{\sigma/2}(1+\log b)^C)$ even if the absolute location is much larger. A near-optimal path with slack a logarithmic multiple of $q(h)=b^{-\alpha}$ has logarithmically bounded motion in $h$ units at the central slab, by the velocity summation of Track 159 §1. The contribution from the whole chord is its physical velocity times $b^{-\gamma}$. At scale $Lh$ for a sufficiently small fixed power $L$ of $b$ the same conclusion holds, since the extra factor is $L^{1-\xi}$. The argument uses the two-end bound and applies also when initial prices have no upper modulus.

Consider the deterministic score in inner units
$$
             D_q(x,y)=q^-(x)+q^+(y)+|x-y|^2/4,                 \tag{34}
$$
using unanchored prices here. Its minimizing and logarithmically near-minimizing pairs lie in a polynomial ball, by (32) with the underlying deterministic correction bound. Up to the costs of restoring constants, the total minimum is within a logarithmic power in inner units of $\min D_q$ except for failure $O(b^{-Q})$, by the simultaneous ordinary correction on that polynomial ball over the last strip. This comparison also holds for all the indicated candidate pairs. They therefore give near-optimal paths of the original full trip with slack $b^{-\alpha}(1+\log b)^C$. In particular their displacements in inner units are logarithmic and their sites are covered by a logarithmic number of unit balls. For the count use Track 159 §3.1, the packing proof at (6), with $L$ as above. The initial deterministic polynomial aperture is polynomial in $L$, and motion over $Lh$ was just checked. The width at the central visit and the end positions differ by a logarithmic enlargement only. The conclusions about (34) are properties of the outer slabs. They can be certified by a successful auxiliary ordinary inner sample, so the bound for failure of those properties is also a bound on the outer marginal. This last deduction is by inclusion of events, without conditioning the subsequent true filling on the auxiliary success.


For later restriction to boxes, the oscillations of each $q^\pm$ on a logarithmic neighborhood of any such candidate are logarithmic. To check this when the original prices are arbitrary, first take a path furnished by the preceding comparison for a candidate $(x,y)$. Reconnecting its incoming arm over the last unit in inner coordinates gives an upper comparison for the incoming price at any $x'$ within a fixed logarithmic distance, with logarithmic cost, by motion and the correction bound. Thus $(x',y)$ is itself within a larger logarithmic slack in (34). Apply the same near-path motion argument at that larger slack and reconnect back to $x$ for the opposite comparison. The reversed arm is identical. This uses no oscillation estimate at an arbitrary point far from all competitors. The larger slack here is used for oscillation only, after the grouping scales have been fixed.

For the stationary case use (32) and $R(p)\le b^A$ to bound all absolute locations and levels by a fixed polynomial, with failure $O(b^{-Q})$. The powers of this polynomial can be fixed independently of $Q$ by taking the ordinary field constants at most logarithmic in $b$, or simply at most $b$ for these coarse bounds. For the near set of (34), reroot the complete ordinary refill at its winner. In inner units the new pair has the stationary through law by exchange and scaling. Apply Track 176 Lemma 10 there, with parameter a sufficiently large power of $b$. The near set, displacement and covering conclusions translate back unchanged, and the oscillation conclusion holds on the required enlarged polynomial ball. The shift of origin is polynomial with the asserted reliability by (29) and the original ordinary comparison. Exceptional probabilities here are estimated before restricting the starting marginal. This proves the required **integrated** version without any inverse power of the chance that the exterior belongs to the restriction.

**Step 2, the list.** The following details ensure that a compact part of the transfer really is compact. In either case all candidate sites are inside half a deterministic query ball $B_W$, $W=b^{C_1}$ in inner coordinates. Compute the two shifted prices on $B_W$ from starts restricted to a larger deterministic ball, using the original price sets intersected with it. The zero trial, individual lower bounds in (29) and ordinary correction show that these agree on the entire query ball with the true prices except for failure $O(b^{-Q})$. The same comparisons apply uniformly in $u,v$. A common additive term in (34) has no effect on the candidate sets.

On the query ball take every endpoint of a pair within a large logarithmic tolerance $T$ of the least score in (34) on that ball. Cover by the integer unit squares touching the endpoint set. Enlarge the squares by a logarithmic margin and merge into groups by links of distance less than a larger logarithmic width. Each resulting union of enlarged boxes is the common allowed set for both ends of a trial. Use integer enlargements and an integer corner of a box in the group as its translated origin. Anchor the two prices there and save their sum of levels. The lists are measurable by compact feasibility and the finite grid. Reject the list if the required number, diameter, size, separation or query-ball margins fail, using the upper bounds just proved. The size test in (29) for the group follows from the diameter and oscillation bounds by increasing a logarithmic power. The deterministic order of choices is as follows.

* First fix polynomial location bounds using (29), (32) and the coarse field bounds. Then fix logarithmic bounds on the **future** correction sums below on that polynomial aperture. They can be used simultaneously for polynomially many copies by increasing constants.
* Take $T$ greater than the slack needed to include the true winner, the winning group trial and all the local queried arms in the comparison below. Apply the cut estimates of Step 1 at that fixed logarithmic slack. Choose the merging width larger than the candidate displacement and path motion bounds and allow ample room for disjoint tubes. The diameter now follows from the count. Finally use the oscillation argument at that diameter to set the size bound for the list states.

To explain the slack choice explicitly, compare in inner units to the deterministic minimizing pair. Its two positions must be in the same group by the displacement bound. Its trial gives the upper bound $\min D_q+$ a logarithmic correction in either experiment. Any path achieving this bound must have endpoint score within twice the correction bound, and the kinetic excess along it is logarithmic. For an observation at an interior time within $[-t,t]$ at bounded distance from the middle winner, its two optimizing arms have sum at most the same benchmark plus a logarithmic power. Indeed evaluate at that query using the two ends of the winning path. Its displacement is logarithmic by Step 1 at the initial twice-correction tolerance, the middle position is within a logarithmic distance of the chord by excess, and both durations are bounded below by $1-t$. Thus the queried pair is in the enlarged candidate set. This reasoning applies separately to the winning trial of the independent groups and to the true optimum. It does not impose any motion bound on arbitrary losing chords in a merged product of boxes. Endpoint pairs with low cost have both endpoints in the same group, and an arm pair relevant at the observed sites must belong to the winning group since both its endpoints are within a logarithmic distance of the observation. The required distances follow from the enlarged slack and candidate displacement. No diameter of a merged group is used in choosing the initial slack.

**Step 3, successive confined couplings.** In units of the cut let $h_i=2^{-iz}$, $i\ge0$. Use the independent ordinary time slabs between $\pm h_{i-1}$ and $\pm h_i$ for $1\le i\le n-k$, and the terminal strip of half-depth $h_{n-k}$. In each annulus couple the ordinary full field to an independent family of full fields indexed by the groups, matching confined actions inside disjoint closed tubes around their boxes. For example take closed neighborhoods of radius one quarter of the merging separation. The joint confined data have product law. Sample them once and complete each field conditionally with its correct marginal, using independent completions for the copies. This uses independence of separated confined data and disintegration on countably generated action data, as in Track 159 §4.3. All choices of tubes are made at the cut. Use independent couplings on successive annuli. Apply the same construction within the terminal strip, preserving its entire law for each marginal.

For precision about conditioning and the error power, test in each such piece the simultaneous ordinary correction bounds of Track 159 (1) in the true field and in all copies, with constants in piece units bounded by $C(1+k+i)^C$. Failure costs at most $C_Q(b2^i)^{-Q}$, allowing an index shift by one for the terminal piece. The spatial logarithm for a polynomial ball in cut coordinates is also bounded by $C(1+k+i)$. On success the absolute correction for a full piece, or a subinterval thereof, is at most
$$
                   C\,2^{-i\alpha}(1+k+i)^C                     \tag{35}
$$
on the polynomial aperture, with changed constants, including the short-duration logarithms absorbed by the positive time power. This sum is logarithmic in $b$ uniformly in the number of pieces. To see the comparisons across the entire gap, cut any competing path at the boundaries of the pieces and at a desired interior point. Sum the kinetic lower bounds minus (35), and for upper trials use straight interpolation of the cut positions and the upper bounds. The kinetic sums dominate the endpoint energy and the excess at the desired point. In applying this first to an unbounded path range one may keep an extra factor $(1+\log(2+\sup|X|))^C$ in the sum. The positive power in (29) for $q$ and the kinetic excess at a point of maximal distance absorb that logarithm and localize to a fixed polynomial ball. For restricted copies the endpoint bound is automatic. This argument works also for an arm constrained to a queried site, by applying the two-arm comparison. It proves all the future comparisons in Step 2 using just the piece tests. The logarithmic powers in (35) can be fixed before grouping by paying for up to the number of unit squares in the polynomial ball.

On success the winning path and its queried arms in either calculation stay well inside the relevant group's tube by these bounds. Thus their scores can be compared in the other calculation with the same confined actions. The two comparisons give the same minimum and winning path and the same queried prices. Positions and subarc actions agree by the same confined comparison and uniqueness, taking rational cuts first. The clipping in part 1 is inactive by increasing the fixed polynomial cutoff. The rescaled innermost disk has radius at most the fixed observation radius in cut units. The same proof covers any fixed enlargement by increasing the constants. The coupling requires only confinement for the paths used, not equality of unrestricted arrays across artificial boundaries.

Declare the cut bad whenever the true outer data lack any of the deterministic bounds needed for this proof, or the restricted computation is incorrect on the query ball, or the list is rejected. All these conditions are decided at the cut. After a successful cut use the first failed piece test above. If the cut itself is bad the list is still the specified output of the compact algorithm, which may be empty. It is compared to the true continuation with ordinary fresh laws. At any earlier failure no test of a future piece has been made. Hence the conditional continuation rule in (33) applies exactly. This proves part 2. Finally the state of the true experiment at depth $k+i$ obeys (32) directly. Each accepted copy starts with logarithmic size and evolves by an ordinary marginal for $i$ annuli. Applying (32) to it, summing over the logarithmic list and using the size bound at $i=0$ proves part 3. $\square$


## 8. The operator equation

**Proposition 13 (compact list operator).** At a fixed depth $k$ on a Borel slice of input sizes bounded by a fixed constant, use the list algorithm in Lemma 12, returning zero off the slice. In each summand put an arbitrary kernel $f\in\mathcal X_D$ on the selected group, put the ordinary probabilities $m$ on the others, perform the winning comparison with the saved constants, undo the frame, clip the report as in that lemma and average. The resulting linear operator $A_k$ on $\mathcal X_D$ is compact.

Here is the comparison in coordinates. For a realized list let $o_i$ be group $i$'s origin in the shifted frame, $s_i$ the sum of removed levels there and
$$
          S_i(y)=m(p_i)(\mathbb R^2\times(y,\infty)).
$$
Define $P_i(x,y)=(b^{-1}(x+o_i+u),b^{-\alpha}(y+s_i-v))$. For a test $\psi$ of the output let $\psi_c$ denote its product with the indicator of the output clipping set. On the slice in question the formula is
$$
 (A_k f)(p)[\psi]
   =\mathbb E_p\sum_i\int
       \psi_c(P_i(x,y))\prod_{j\ne i} S_j(y+s_i-s_j)
                              \, f(p_i,dx,dy).
$$
An empty list contributes zero. There is exactly one signed input in a summand. The same formula applies at a later failure by expressing the **updated** prices and all saved offsets in common units at that failure. For example after $i'$ further annuli without any additional frame translations, replace $s_i$ by $2^{i'\alpha}s_i$ plus the newly removed levels in the new units, scale $v$ by $2^{i'\alpha}$ and $o_i+u$ by $2^{i'}$, and replace $b$ by $b2^{i'}$. Use $m$ for each updated rival state. The original true continuation has just one summand, no rivals and no clipping. These formulas require independent ordinary futures within the list. They allow the true experiment and the list to share future randomness.

**Proof.** The slice in our use is given solely by $R(p)$. It is enough to prove the assertion inside it and then extend by zero. The number and size of accepted states are bounded at fixed $k$. With $\|f\|_D\le1$ the postprocessing before averaging is therefore uniformly bounded in variation.

First, the law of the two outer outputs on the query disk, jointly with the independent frame variables, can be approximated uniformly over the inputs by a finite collection of laws in variation. Here the starting and ending disks are fixed, though possibly very large. Use the proof of Track 159 Theorem 7.1 at (32) there, or Track 193 (59) with its product completion. For detail, on a fixed sufficiently fine mesh the cost-array approximation fails with arbitrarily small variation error before pricing. For each of finitely many components the entering scalar involves only minima of the initial price plus functions $D_{\rm left}(\cdot,i)$, followed by minima over the assigned incoming list with fixed offsets. With high probability the list length is bounded and those functions belong to a common compact subset of continuous functions on the start disk by the positive-duration bounds. Use a finite uniform net $g_j$ there. Quantize $\inf(H+g_j)$ over the allowed starts in the disk, and likewise for $G$. These numbers are uniformly bounded by (29) on the disk and the zero trial. This keeps the absolute levels. Every entering scalar changes by at most three times the quantization accuracy in a cell. Translating the independent scalar completions costs a bounded multiple of that accuracy in variation at fixed mesh, by the scalar variation bound in Track 159 §2.1. The product completion works for the different admissible sets because all the added routes are legitimate before minimizing against the price, as in Track 159 (32). Equivalently interpolate the entering scalar offsets only, keeping the outgoing product unchanged. One may use the enlarged unshifted query disk first and then apply the frame operation by a common randomization. Thus the image kernels have uniformly small oscillation within each member of a common finite input partition. This argument uses the array representation itself, since a Lipschitz bound in the input sup norm alone would not give a finite net of all continuous inputs.

Second, for each fixed input their values form a relatively compact set in variation of **output measures**. We include the argument since relative compactness of the outer price laws alone would leave arbitrary measures in the two output variables. In inner coordinates let $w=(u,v)$ be the uniform frame, and $\mu_w$ the law of the shifted, vertically adjusted prices on the query disk. By Track 159 Theorem 2.1 applied to both compact arrays and by postprocessing, $\mu_w$ is continuous in variation in $w$. The list and the signed law $L_f$ of the winning position and score in those coordinates are functions of those prices alone, with bounded variation norm for fixed $k$. Before the final scaling and clipping the average in the original frame has the form
$$
     \int_{[0,1]^3} (\mathsf t_{(u,-v)})_*
           \left(\int L_f(q)\,\mu_w(dq)\right)dw ,              \tag{36}
$$
where $\mathsf t$ denotes translation. In particular translating the average by a small three-vector costs at most a constant times the volume of the changed boundary of the cube plus a constant times the variation modulus of $\mu_w$ on it. This tends to zero uniformly in $f$. After the fixed scaling, restrict to the common bounded output box. Uniform translation continuity before restriction implies total boundedness there. Indeed convolve first with a fixed sufficiently narrow smooth density at an arbitrarily small variation cost. The resulting densities on the box are uniformly bounded and equicontinuous, hence have a finite uniform net. Restriction does not increase variation error. This proves the assertion at each fixed input. Apply it at one representative per cell of the first partition and approximate by step kernels on those cells. This gives a finite net in $\mathcal X_D$. $\square$

It is useful that (36) involves **three** randomized coordinates. Smoothing position only would leave the score measure uncontrolled. The auxiliary level $v$ changes no actual comparison and is removed after selection.

**Theorem 14 (renewal with arbitrarily deep finite-rank expansion).** For every $d_0>0$ one may choose $D$ such that the generating function of (31), initially on $|\zeta|<1$, has a meromorphic continuation to a neighborhood of $|\zeta|\le2^{d_0}$ as a bounded-operator-valued function from bounded Borel observation tests to $\mathcal X_D$ away from the poles. The principal parts have finite rank.

**Proof.** Use the uniform case of Lemma 12. Fix $d_1>d_0$ and choose $D$ so large that $\sigma D>d_1+2$. Let $k_0$ be a large fixed integer and put
$$
 k(p)=\max\{k_0,\lceil\sigma^{-1}\log_2 R(p)\rceil\}.
$$
Use $A_k$ of Proposition 13 on the slice $k(p)=k$. For $k>k_0$,
$$
        \|A_k\|\le C_Q(1+k)^{C_Q}2^{-\sigma D(k-1)} .           \tag{37}
$$
Indeed the unweighted output costs at most the sum of the $D$th powers of the list sizes, and the input carries the inverse weight. At $k_0$ only finiteness is needed.

For $n\ge k(p)$, compare the two predictions on the coupling of Lemma 12. Their difference vanishes on total success. On cut failure take the conditional expectation of the difference from the two ordinary continuation problems. On first failure in annulus $i$, do the same after $k+i$ steps, provided $k+i\le n$. In the list prediction one uses the updated prices of each copy, keeps the offsets from preceding steps, and uses the remaining ordinary probabilities on its rivals. The original clipping is still just a restriction on the resulting position and score. Thus in either case the difference, including the failure indicator, is a bounded **linear operator** $B_{k,i}$ applied to $f_{n-k-i}$, $i=0$ denoting cut failure. It is defined on the slice $k(p)=k$, zero elsewhere. All its ingredients are independent of $n$ and of the observable. For this statement one may generate an infinite sequence of coupled annuli in advance and inspect only the first $n-k$. A terminal-strip coupling is used separately after them. In particular no failure defined by the ultimate winner is included in $B_{k,i}$.

By Cauchy–Schwarz, Lemma 12 parts 2 and 3, and (33),
$$
       \|B_{k,i}\|\le C_Q(1+k)^{C_Q}
                 2^{-(k+i)(Q/2-C_D)} .                          \tag{38}
$$
Here $C_D$ is finite and independent of $Q$. On a bad cut, if the compact computation was inaccurate, the true side still uses its full state. The estimate uses its actual moment, with no conditional growth hypothesis given failure. The terminal-strip difference is bounded in variation by twice the sup norm of the observation times its failure probability. Consequently we obtain the **exact** equation
$$
 \begin{split}
 f_n&=e_n+\sum_{j=1}^n(A_j+B_j) f_{n-j},\\
 B_j&=\sum_{k+i=j,\ k\ge k_0,\ i\ge0}B_{k,i}.
 \end{split}                                                     \tag{39}
$$
Here $A_j=0$ below $k_0$. On $n<k(p)$ put the whole $f_n$ in $e_n$, and elsewhere put only the terminal-strip difference there. For $n\ge k_0$ this gives
$$
                 \|e_n\|_D\le C_Q(2^{-nQ}+2^{-n\sigma D})       \tag{40}
$$
uniformly on the observation unit ball. In the first case $R(p)>2^{n\sigma}$ gives the second term. All operators used in (39) are measurable kernels by deterministic compact choices, independent sampling and disintegration. In the confined couplings the possible tube lists in cut coordinates are countable, so fixed regular conditional completions suffice.

Choose $Q$ after $D$ so the exponent in (38) exceeds $d_1+2$, then take $k_0$ large enough that on $|\zeta|\le 2^{d_1}$ the sum $B(\zeta)=\sum_j \zeta^j B_j$ has norm less than $1/2$. The estimates use the same constants for all $k\ge k_0$ because the aperture and reliability choices were made as fixed powers of $b$ and $1+k$. The series $A(\zeta)$ converges there in compact operators by (37), and $e(\zeta)$ converges in operator norm by (40). Now
$$
 f(\zeta)=
 \big[I-(I-B(\zeta))^{-1} A(\zeta)\big]^{-1}
                  (I-B(\zeta))^{-1} e(\zeta).                   \tag{41}
$$
This first follows near zero by (39). The compact family $(I-B(\zeta))^{-1}A(\zeta)$ vanishes at zero. For clarity, the inversion assertion is the elementary analytic Fredholm argument. At a fixed point the identity minus a compact operator has closed range, finite kernel and cokernel of equal dimension. Split off these finite-dimensional spaces, invert the complementary block locally and use the finite Schur determinant. Starting at the invertible point zero and continuing through overlapping neighborhoods, the determinant is not locally identically zero. Its zeros are isolated, and the singular terms of the inverse factor through a finite-dimensional block, with finite-rank Laurent coefficients by multiplication of series. Here one can even use local finite-rank approximations from the step and convolution construction in Proposition 13, or the usual compact-operator Fredholm alternative. This proves (41) meromorphically on the indicated neighborhood. $\square$

This use of a Schur determinant is unrelated to requiring the scalar regression (26) to span a leading direction. The list problem retains both faces, including any number of competing groups.


## 9. Return to stationary marks without a large moment of the coercivity radius

The weighted uniform estimate in Theorem 14 cannot simply be integrated against (30). There is a second use of the cut comparison, with **different** waiting times. We include the details to avoid losing the depth of the expansion at this step.

Let $\mathcal L$ be the space of integrable kernels with norm $\int\|f(p)\|_{\rm TV}\,\Pi(dp)$, identifying versions. It is complete by summable subsequences and pointwise completeness. Borel measurability of the variation norm follows from a countable generating algebra. Write $\widehat f_n$ for (31) viewed in $\mathcal L$.

**Proposition 15.** For each desired depth $d_0$ the prediction $T_n$ has a meromorphic generating function on a neighborhood of the closed disk of radius $2^{d_0}$ with values in bounded operators into $L^1(\Pi)$ and finite-rank principal parts.

**Proof.** Fix $d_1>d_0$ and choose $A$ so large that $Ac>d_1+2$ in (30). In this argument set
$$
     \widehat k(p)=\max\{k_0,\lceil A^{-1}\log_2 R(p)\rceil\}.
$$
Use the stationary version of Lemma 12. Use Theorem 14 at depth $d_1$, fixing $D$ there. Repeat the decomposition (39) on these slices, with the right sides evaluated on the *uniform* kernels of (31). This gives
$$
          \widehat f_n=\widehat e_n+
                      \sum_{j=1}^n H_j f_{n-j}.                 \tag{42}
$$
Now $H_j:\mathcal X_D\to\mathcal L$. The compact-list term with $\widehat k=j>k_0$ has norm at most
$$
              C_Q(1+j)^{C_Q}\Pi\{R>2^{A(j-1)}\},
$$
using just the logarithmic sizes of the group states. No compactness claim for this operator is required. The failure terms have (38) in the integrated norm, with $C_{D,A}$ in place of $C_D$, by Cauchy–Schwarz in the entire initial law and all the randomizations. On the slice the coarse moment bound (32) costs only a polynomial in $2^{k+i}$, with fixed exponents. Choose $Q$ after $A,D$ in this second application. The terminal term in $\mathcal L$ is $O_Q(2^{-nQ}+\Pi\{R>2^{An}\})$ for $n\ge k_0$, allowing a factor $1+n$ for a sum over slices. Thus the series $\widehat e(\zeta),H(\zeta)$ are analytic on a neighborhood of the disk of interest. Equation (42) and Theorem 14 show the assertion with $\widehat f$ as output.

There is a bounded linear way to return to the mark. Send a kernel $\omega$ to the measure on rooted prices
$$
     C\longmapsto
     \int\Pi(dp)\int\mathbf1_{\{\tau_z p\in C\}}\,\omega(p,dz,dy)
                                                                    \tag{43}
$$
and take the density of its absolutely continuous part relative to $\Pi$. The norm into $L^1(\Pi)$ is at most one by the variation bound. For $\omega=\widehat f_n$ the entire measure is absolutely continuous and its density is $T_n B$ by the refill exchange of Track 176 Theorem 5. Indeed the outer pair translated by the **new** winner and the whole view relative to that winner have their original through law. There is no division by a mark density in this linear passage. Apply (43) to the continued series. $\square$

### 9.1. Increasing the output moment

It is important that the depth in Proposition 15 is arbitrary. Interpolating individual eigenfunctions without proving their integrability could give an incorrect cutoff.

**Lemma 16.** Let $U_n$ be uniformly bounded from a normed space to $L^\infty$ of a probability space. Suppose its generating function into $L^1$ is meromorphic to arbitrary finite radii with finite-rank principal parts. The conclusion (28) holds into every $L^p$ with $1\le p<\infty$.

**Proof.** Choose $D_0>pd$ with no pole on the circle of radius $2^{D_0}$. Cauchy's formula after subtracting the finite principal parts gives a finite exponential polynomial with an error $O(2^{-D_0 n})$ into $L^1$. Let $r$ be the total number of scalar basis sequences $n^l\lambda^n$ used, including lower powers and with distinct nonzero bases. If $r=0$ just interpolate the error. Otherwise fit these $r$ sequences exactly to $U_n,\ldots,U_{n+r-1}$, obtaining an exponential polynomial $W^{[n]}(j)$ in $j$, with operator coefficients taking values in $L^\infty$. The fit is unique because these sequences solve the recurrence with characteristic polynomial $\prod_\lambda(x-\lambda)^{l_\lambda+1}$ and are independent. Independence follows by annihilating the other bases by shift differences. The recurrence is invertible in either time direction since the roots are nonzero.

The difference $W^{[n+1]}-W^{[n]}$ is $O(2^{-nD_0})$ in $L^1$ on $j=n,\ldots,n+r-1$. Indeed the extrapolation by a single step uses only the fixed recurrence, which cancels the exact principal parts. On that block the difference is also bounded uniformly in $L^\infty$ by this same finite extrapolation. Thus its $L^p$ operator norm there is $O(2^{-nD_0/p})$. Inverting the **fixed** fit on offsets $0,\ldots,r-1$ gives this bound for the differences of coefficients in the basis $(j-n)^l\lambda^{j-n}$. Converting back to powers of $j$, the differences of each coefficient are at most
$$
        C(1+n)^r|\lambda|^{-n}2^{-nD_0/p}.                       \tag{44}
$$
Choose $d'$ strictly between $d$ and $D_0/p$, avoiding all the dimensions $-\log_2|\lambda|$. For $|\lambda|>2^{-d'}$ the coefficients converge in $L^p$ operator norm, to the $L^1$ coefficients by uniqueness of the fit and the original $L^1$ remainder estimate. They retain finite rank since the embedding into $L^1$ is injective. For these bases, the tails of (44) evaluated at $j=n$ cost $O((1+n)^{2r+1}2^{-nD_0/p})$. For smaller bases sum (44) from zero to $n$ instead and restore $n^l\lambda^n$. The bound is $C(1+n)^{2r+1}(|\lambda|^n+2^{-nD_0/p})$, including the equality case. Since $W^{[n]}(n)=U_n$, this proves the required strictly faster error after retaining the bases of modulus at least $2^{-d}$. Uniqueness follows by the same shift differences or the finite fit. $\square$

**Completion of Theorem 11.** Apply Lemma 16 using the probability bound for $T_n$. The only visible unit-modulus term is the mean. For time-zero observations this follows directly from Track 159 Theorem 4.2, and for the compact extensions from the same argument there with the compact-view extension of §4. Alternatively one can identify this term without a marked mixing rate. In (31) for fixed compact prices, the conditional unit view around the winner converges to the through marginal by Track 159 Theorem 3.1. For joint convergence with the mark and score, keep the exterior down to a fixed small time $l$, and approximate the latter two entries by an independent refill there. The change tends to zero in probability as $l\downarrow0$ by continuity, uniqueness and localization. For fixed $l$ and exterior, apply that theorem to the remaining actual strip with starts first restricted to a large fixed ball and then exhausted. In detail the localization errors for the winner and local prices in shrinking windows tend to zero uniformly in the limiting superior by kinetic absorption and continuity on compact sets, with displacements bounded at fixed $l$. The same proof allows starting prices satisfying (29), by first restricting the original outer ends. Compare conditional expectations against bounded continuous tests of the mark, and against bounded continuous tests of the exterior translated by it, then use dominated convergence in the exterior. This gives weak pairing convergence to the stationary mean for bounded tests of the inner observation. Continuous exterior tests determine signed measures on the space of prices. Applied to the finite expansion, convergence excludes larger bases, nonconstant unit phases and positive polynomial powers there by finite-dimensional exponential-polynomial uniqueness. In this argument one may use Cesàro averages against each unit phase after eliminating any higher powers. This proves the last assertion of Theorem 11. $\square$

The estimates in this proof only used a fixed upper bound on the time extent of the inner record strictly below one, and a fixed spatial radius for its queries relative to the winner. There is a useful addition. One may query the prices on disks of fixed radius **about the selected path at their respective times** and keep their increments there, for a countable collection of times in $[-t,t]$. Indeed the motion bound in Step 2 of Lemma 12 puts every such query within the same logarithmic enlargement of the winning chord. The two arms have durations at least $1-t$ in cut units. The same simultaneous comparison applies to the countable set, and conditional continuation keeps the path, hence the query centers, relative to the same winner. The analogous compact extension at the end follows by first bounding the path range in the inner units, then removing that bound using tightness of the path in Track 159. This version permits an all-velocity invariant observation on a bounded neighborhood of the path.


## 10. Visibility at the critical value on one bounded observation

The preceding sections allow one to improve the sequence criterion of Theorem 1 to a **fixed-test** calibration, with no spectral-gap hypothesis. We specify the observation carefully.

Fix $t=1/2$. Record the path relative to $X(0)$ and its additive action on $[-t,t]$, and the incoming prices at the two times $\pm t2^{-jz}$ for every integer $j\ge0$, on the closed unit disks centered at $X(\pm t2^{-jz})$ respectively. Anchor each price at the center of its disk. The time-zero pair on the unit disk may be included. This is a countable observation in a tube of fixed spatial radius about the selected segment, as in the last paragraph of §9. Its radius relative to the **old** root can be random. Call this observation $V$. Let $\mathcal H$ denote the vector space of bounded centered Borel functions of $V$ invariant under rotations, reflections, time reversal and the genuine shear (3) acting also on path and action. Equip it with the pointwise sup norm. Shrinking by one dyadic step and reexpressing the data in inner units defines an isometry or contraction $U$ on these tests. Indeed every required smaller disk and path interval is available, the rescaled shear is another shear, and centering is preserved by dilation. We have
$$
                  T_n U=T_{n+1}=K T_n.                           \tag{45}
$$
In this section $T_n$ acts on $\mathcal H$. Theorem 11 applies to this domain. Write $E$ for the sum of the ranges of all its coefficients at $|\lambda|\ge\lambda_*$. Write $E_J=J E$. Both are finite dimensional. By uniqueness in (28) and (45), $E$ is $K$-invariant and $E_J$ is $P_2$-invariant. More explicitly
$$
 K U_{\lambda,l}=\lambda\sum_{j\ge l}\binom jl U_{\lambda,j},
 \qquad
 U_{\lambda,l} U=K U_{\lambda,l}.                                \tag{46}
$$
In particular the possible eigenvalues on either space come from the retained list. All expansion statements in this section have strictly faster remainders at $\beta$.

**Theorem 17 (a fixed invariant test and a genuine marked spectral value).** There is a bounded real $B_*\in\mathcal H$ such that
$$
              J T_n B_*=\lambda_*^n c+
                     O_{L^2}(2^{-n(\beta+\epsilon_0)})           \tag{47}
$$
for some $\epsilon_0>0$. In particular $c\in E_J$, $+\lambda_*$ is a visible spectral value, and some nonzero element of $E$ is a marked eigenvector at this value. This last assertion alone does not ensure the eigenvector projects to $c$ if a generalized vector is present.

**Proof.** In (11) a required price query is within $C_t R$ of the actual endpoint on its own face. In fact its argument differs from $m_*\pm t v_*$ by at most $4R+tR$. Thus a spatial reduction by $2^{-j}$ with $2^j\ge (5+t)R$ puts the entire test inside $V$, regardless of the path velocity. Let $j=j(L)$ be the smallest such nonnegative integer for the parameters in Theorem 3, at a fixed desired accuracy $L^{-P}$. Then $2^j$ is at most a logarithmic power of $L$. Let $B'_L$ be the centered reduced observation multiplied by $\lambda_*^{-j}$. Its norm is at most a logarithmic power. By (1), (6), and the second estimate of (5), for every $n\ge0$,
$$
 J T_n B'_L
 =\lambda_*^n\big(c+O_{L^2}(2^{-2z(n+j)})\big)
           +O_{L^2}(\lambda_*^{-j}L^{-P}).                     \tag{48}
$$
Here the annuli above the reduced experiment predict the original centered test (13) for $n+j$ steps. The power of $2^j$ in front compensates exactly for its reduction.

For the centered expansion define the finite-rank map
$$
                D_0 B=\sum_{|\lambda|\ge\lambda_*} J U_{\lambda,0} B .
$$
By (46) the retained part of $J T_n$ is $D_0 U^n=P_2^n D_0$. Take $L=2^n$, $P>\beta+1$ in (48). Then $\lambda_*^{-n}D_0 U^n B'_L\to c$ in $L^2$, by the strict remainder and the logarithmic norm bound. The range of $D_0$ is closed, so there is a bounded $B_*$ with $D_0B_*=c$. All operators can be restricted to real tests by pairing conjugates. Now $P_2^n c=\lambda_*^n c$ proves (47). Finally $J:E\to E_J$ intertwines the finite-dimensional operators. The spectrum on its image is contained in the spectrum on $E$, proving the last assertions. $\square$

It follows that the centered bounded-observation prediction norm on this genuine invariant class is at least $c'2^{-n\beta}$ for every sufficiently large $n$. This is a lower bound with no power or logarithmic loss. The argument does not place the witness in the pure time-zero sum subspace. In particular it avoids assuming the Poisson-insertion lower response of Track 202 §2.3.

## 11. Regression by a visible response

The next result turns the rank problem for this observation into a signed two-copy test. It eliminates the separate scalar-chain assumption WB-2 in this formulation. Define
$$
 L_c g=\langle c,Jg\rangle/\|c\|_2^2,\qquad
 v_n=T_n B_*,\qquad a_n=L_c v_n=\lambda_*^n(1+O(2^{-\epsilon_0 n})),
$$
with the pairing linear in $g$. For $B\in\mathcal H$ put
$$
        \mathcal D_n B=a_n T_n B-v_n L_c T_n B .                \tag{49}
$$
For an outer test $g\in L^2$ the pairing is a difference of two products
$$
 \langle g,\mathcal D_n B\rangle=
 \frac{1}{\|c\|_2^2}
 \mathbb E\left[\overline{g(p^{(1)})}\,c(p^{(2)})
  \big(B(V_n^{(1)}) B_*(V_n^{(2)})-
       B_*(V_n^{(1)}) B(V_n^{(2)})\big)\right],                \tag{50}
$$
in two independent through samples, with $V_n$ the rescaled record. The scalar is measured by a signed outer test, without conditioning two continuous coordinates to be equal.

**Theorem 18 (qualitative test equivalent to the quantitative gap).** On $\mathcal H$ the following are equivalent.

1. For a fixed $u\in L^2$ with $Ju=c$ and a bounded functional $\ell$ with $\ell(B_*)=1$,
$$
 T_n=\lambda_*^n u\otimes\ell+
                  O_{\infty\to L^2}(2^{-n(\beta+\delta)})        \tag{51}
$$
for some $\delta>0$.
2. For every fixed $B\in\mathcal H$ and bounded outer cylinder test $g$,
$$
           \lambda_*^{-2n}\langle g,\mathcal D_n B\rangle\longrightarrow0 .
                                                                    \tag{52}
$$
3. The span $E$ in §10 has dimension one.

For (52) it suffices to test $g$ in a determining algebra. Equivalently one can ask for vanishing Cesàro means of the **squared absolute values** in (52). A signed Cesàro mean without the square could erase a phase.

**Proof.** Equation (51) implies (52) by cancellation. Under (52) apply Theorem 11 at a depth strictly greater than $2\beta$ and multiply the two expansions in (49). This gives a finite exponential polynomial with operator coefficients up to a strictly smaller remainder at $\lambda_*^{2n}$. The error estimate uses uniform boundedness of the predictions and of $L_c$. Any coefficient at modulus at least $\lambda_*^2$ must vanish by (52). Indeed after dividing by the largest modulus and the highest relevant power of $n$, distinct phases are separated by finite Cesàro pairings. A nonzero leading trigonometric polynomial also has positive limiting mean square, ruling out the alternative squared criterion by restricting to $[N,2N]$. Proceed by descent. Bounded cylinder tests determine the coefficient vectors, and this holds on every fixed input, so it kills the operator coefficients themselves. Thus for some $r<1$,
$$
       \|\mathcal D_n\|_{\infty\to2}\le C\lambda_*^{2n} r^n.
                                                                    \tag{53}
$$
In particular no quantitative margin or uniformity over a moving test is required in (52).

We verify that a hidden faster component of $v_n$ or a Jordan partner cannot invalidate the conclusion. For large $n$ put $w_n=v_n/a_n$ and $l_n=L_c T_n$. Then $L_c w_n=1$ and
$$
         T_n=w_n\otimes l_n+R_n,\qquad \|R_n\|\le C\lambda_*^n r^n.
$$
Apply this identity to $U B_*$ and use (45). It gives $w_{n+1}-w_n=R_n U B_*/a_{n+1}=O_{L^2}(r^n)$. Thus $w_n\to u$ at this rate, and (47) gives $Ju=c$. Also $K w_n=(a_{n+1}/a_n)w_{n+1}$. Applying $L_c K$ to the same operator identity gives
$$
                  l_{n+1}/a_{n+1}=l_n/a_n+O(r^n)
$$
in functional norm. Hence $l_n/a_n\to\ell$ geometrically with $\ell(B_*)=1$. Substitution proves (51), including the exact real sign. Uniqueness of (28) gives dimension one. Conversely in dimension one (46), (47) force the only retained term to be the simple positive one, with normalization as in (51). $\square$

Condition (52) is still a substantive decorrelation assertion. It tests a **specified antisymmetric** combination, which can be much smaller than the absolute cost of either of the two assignments. In particular a common first stage followed by an estimate on total failure probabilities generally discards exactly the subtraction in (50). A criterion involving only the second singular value also needs care in a possible Jordan case. The normalization by the known pairing in (47) is what permits the proof with $U B_*$.


## 12. Detecting coefficients before the score is discarded

The use of a joint measure in (31) raises a question for the switch problem. Can a slow term be visible when the total cost is kept, yet disappear in the stationary marked prediction? The following argument uses extra distant competitors only as probes. No such wells are introduced in the observation defining (51).

Fix a finite depth and let $G_{\lambda,l}(p,dz,dy)$ be a coefficient of the expansion of (31) for a fixed bounded input test. We can choose a slightly deeper pole-free contour. Thus all errors at the desired depth have a strict power margin and are uniform with cost $R(p)^D$ for one finite $D$. Write $U_{\lambda,l}$ for the corresponding stationary coefficients, using zero coefficients for missing bases. For this section (31) may also use any of the bounded observations admitted in §10. All states on compact sets are understood with the anchoring and domains of (29).

**Theorem 19 (detection with the mark).** If $U_{\lambda,l}B=0$ in $L^2(\Pi)$ then $G_{\lambda,l}(p)=0$ as a joint measure for every state in (29). The assertion holds separately at each polynomial order, including for a linear combination of tests. In particular discarding the total score and passing to the stationary marked prediction does not hide any of the slow orders of (31).

**Proof. Step 1, the marginal identity.** At almost every $p$ in the through law, the marginal in $z$ of (31) is
$$
             (T_n B)(\tau_z p)\,m_p(dz),                         \tag{54}
$$
where $m_p$ is the ordinary winner law. This follows by the same conditional disintegration as (1) and §4.3. More explicitly the conditional prediction from the rerooted pair is the ordinary conditional prediction at the sampled mark. The latter is a function of the rerooted pair by translation covariance. It can be represented by small-ball ratios for almost every sampled mark by differentiation relative to $m_p$, with no common exceptional set of deterministic marks required. The rerooted pair has the stationary law. Integrate the stationary expansion remainder in absolute value against $m_p$ and then $\Pi$. The $L^1$ error has the same exponential bound, so Markov's inequality and summation give a strictly faster error at the chosen cutoff for almost every $p$, decreasing the margin. Comparing the expansions in variation in (54) gives
$$
           G_{\lambda,l}(p,dz,\mathbb R)
                 =(U_{\lambda,l}B)(\tau_z p)\,m_p(dz).          \tag{55}
$$
This notation means marginalization of the signed measure. Thus under the hypothesis the left side vanishes almost surely. By covariance of (31) and uniqueness of coefficients, vanishing of this marginal is a common-translation-invariant property of the prices, with the position coordinate translated accordingly. Reanchoring changes only a constant in the score.

**Step 2, forcing on compact sets.** We justify the support transfer used here since stationary boundedness would not in general control exceptional exterior prices. The following two facts suffice.

* If the input pairs have uniformly bounded sizes in (29) and converge in the sense of infima against continuous additions on large compact balls to a compact price pair, their measures (31) converge in variation for each fixed $n$, provided the infimum convergence holds on a sequence of balls exhausting the plane. We use intersections with the allowed sets and balls containing zero.
* Every prescribed pair on a compact domain of (29) can be so approximated by full-plane prices on which the marginal identity of vanishing in Step 1 holds.

For the first fact, restrict starts to a large ball, and propagate through two fixed positive outer intervals leaving the entire requested inner record in a strictly smaller time gap. Restrict joins to a second large ball. The joint variation continuity of the two propagated prices there follows from the same finite-net proof as Proposition 13. Infima against the finite continuous additions converge and the levels are kept. All later computation is by a common measurable map. The errors in these restrictions are uniformly small by (29), the zero trial and the full correction bound. For the local price queries one uses additionally the separate lower bounds and the zero trial for each arm on the resulting bounded region. For records about the path first bound its range by the two-end kinetic excess. This proves the first fact. The same continuity holds for each coefficient. Indeed fit the finite expansion from a block of late indices as in Lemma 16, omitting faster bases past a pole-free contour. For every retained base the coefficient error tends uniformly to zero on bounded size sets, by the strictly faster remainder and the factor $C(1+n)^r|\lambda|^{-n}$ in the fit.

For the second fact, apply the construction of Track 176 Lemma 12 at outer faces $\pm2$, using the invariant zero property just proved. After ordinary evolution to $\pm1$ it holds almost surely, by the refill exchange. Fix an outer pair and preliminary evolutions up to the last layers of lengths $\delta\downarrow0$ as in that proof. The preliminary prices have a common two-sided sublinear growth bound, converge on compacts and satisfy its (21) with fixed constants. One can retain a fixed exponent larger than or equal to $\nu$ by starting with the power of Lemma 10 there, since the transfer absorbs logarithms and displacement squares. Choose $\nu$ smaller initially if needed. The almost sure property holds for the last independent slabs at each of the countably many lengths for the fixed preliminary data.

Use increasingly fine finite nets of the compact domain including zero and prescribe the two continuous prices on each net. Here are details of the extension from a single pair of wells. For each fixed net the savings in a last layer are $M+H_{\rm pre}(x_i)-H(x_i)$ at its sites, and the corresponding reversed numbers on the other face. Choose $M$ large, then $\delta$ small. The finite-list construction of Track 159 (34), using *Pairs*, “A finite list of prescribed minima”, gives the simultaneous upper trials and lower bounds on both independent layers. In fact for each fixed finite list the tubes of radii three times the respective savings times $w(\delta)/q(\delta)$ become disjoint. A visit followed by an exit pays a positive multiple of the square of the saving divided by $q(\delta)$, less the saving and a vanishing error. These payments absorb the fixed list costs and repeated exterior portions by the short-time estimate in Track 176 Lemma 12. A last visit without exit has normalized cost at least the prescribed value minus a vanishing error by the preliminary modulus and the incoming kinetic penalty. The trial at the site attains the upper inequality. Off the shrinking neighborhoods the prices after addition of $M$ exceed $M-C(1+|x|)^a$ individually, and if both ends miss the neighborhoods their sum plus $|x-y|^2/8$ exceeds
$$
                   2M+c'(|x|+|y|)^\nu-C .
$$
For paths missing all tubes this is the length-six versus length-eight calculation in that lemma. After an exit retain a fixed fraction of the last kinetic penalty from the bounded set of sites, as in its proof. If just one end is near a site the other lower bound and $|x-y|^2/8$ suffice. These constants can be uniform in the net because the target set and prices are bounded, the avoiding-path lower correction uses a fixed constant, and $\delta$ is chosen last for each finite list. Reanchor at zero, costing a vanishing error. Selecting a realization in each positive-probability event with the almost sure property gives bounded sizes and the desired infimum convergence on every ball strictly containing the target. This proves the second fact.

It follows that the $z$ marginal of $G_{\lambda,l}$ vanishes at every compact price pair. The same conclusion holds for limits of shrinking boxes specifying finitely many isolated sites, or one may simply use positive-size boxes throughout.

**Step 3, separate rivals.** Fix a compact target price pair $p$ and a fixed compact rival pair $p'$ with both domains integer boxes or finite unions thereof. Let $S(y)$ be the survival function of the rival's ordinary score. For any positive integer $m$ and real shift $a_0$, take $m$ translated copies of the rival with total external price shift $a_0$ on each, at locations $jLe_1$, $1\le j\le m$, $L$ an integer tending to infinity. Use the same domains on the two faces, keeping the target at the origin. This input has size at most polynomial in $L$, with power independent of $m$ for fixed $m$. Negative bounded offsets cause no problem in (29).

For a bounded position test $\phi$ of compact support about the original origin, (31) on the combined input paired with $\phi$ differs from
$$
                 \int\phi(z)\,S(y-a_0)^m\, f_n(p,dz,dy)         \tag{56}
$$
by $O_{P,m,\phi}(L^{-P})$ for every $P$, uniformly in $n$. Indeed the kinetic penalty for different end groups is quadratic in $L$ and the corrections on the whole aperture are logarithmic with this reliability. All competitive chords stay within $L/10$ of their own groups. The same holds for queried arms of the winning group by comparison to its two ends, with the time margins bounded below. For the path-centered records use also the uniform motion of the winning path. Replace confined actions by independent full arrays for the separate groups, charging the same failures on both sides. A winner outside the target cannot contribute to $\phi$ on success. In the independent experiment a target winner of score $y$ passes the other comparisons with probability $S(y-a_0)^m$. This establishes (56) before any limiting operation.

Now compare the coefficients at a block of indices starting at $n=\lceil C\log_2 L\rceil$. Use a pole-free contour strictly beyond the desired cutoff and fit all terms inside it. The uniform expansion error for the combined input has only a polynomial factor in $L$. Taking $C$ large makes that error after coefficient recovery tend to zero. Then choose $P$ large to absorb the cost of fitting the comparison error in (56). The combined coefficient integrated against $\phi$ is zero by Step 2 at each $L$. We conclude that
$$
                  \int\phi(z)\,S(y-a_0)^m\,G_{\lambda,l}(p,dz,dy)=0
                                                                    \tag{57}
$$
for all $m\ge1,a_0$, and also for $m=0$ by the marginal conclusion.

Polynomials are uniformly dense on $[0,1]$. Thus the signed measure in $y$ obtained by testing with $\phi$ has zero pushforward under each $S(\cdot-a_0)$. For any fixed level strictly between zero and one, the upper-level set of $S$ is a half-line with finite endpoint, and shifting $a_0$ places the endpoint anywhere. Hence the signed measure is zero. This argument works even if the score law has gaps in its support. Vary $\phi$ to obtain $G_{\lambda,l}(p)=0$ on compact states. Finally any state on the plane can be restricted to growing integer boxes without increasing its size. For each fixed $n$ apply localization as in Step 2 and then the uniform coefficient fit to conclude the same identity there. $\square$

**Corollary 20 (conditional joint expansion).** If (52) holds on $\mathcal H$, then on (29) for some $\delta>0$ and finite $D$,
$$
 \left\|f_n(p)-\lambda_*^n\ell(B)G_*(p)\right\|_{\rm TV}
        \le C R(p)^D 2^{-n(\beta+\delta)}\|B\|_\infty            \tag{58}
$$
for centered invariant tests, where $G_*$ is a fixed nonzero joint-measure kernel. For uncentered tests first subtract the mean times $m(p)$. In particular the comparison continues to hold against an arbitrary measurable multiplier of the recorded position and score of modulus at most one, even one changing with $n$.

**Proof.** Use the expansion of Theorem 14 to a pole-free contour beyond $\beta$. Theorem 19 annihilates each unwanted coefficient and all higher polynomial orders at the critical value. At order zero subtract $\ell(B)B_*$ from $B$ and apply it once more. Nonvanishing follows from (55) and (47). The remaining finite list past the cutoff has a strict margin. $\square$

Unlike a prediction estimate on a single marginal, this permits, for example, the factor $\exp(iu2^{n\alpha} M)$ before integrating the comparison against a bounded test. If moments of $M$ are needed at fixed $p$, the ordinary bound from (29) gives moments of every order at polynomial cost in $R(p)$. This does not turn an arbitrary unbounded multiplier into a bounded test at no cost. For a local random modification the observation and symmetry assumptions also require checking. In particular (58) does not by itself assert the whole height-multiplier ladder PM-2 of Track 170.


## 13. A stationary Banach realization with five height multipliers

There is a way to turn the bounded-observation expansion into an operator statement. It uses the freedom to continue to **any fixed finite depth**, even though the question concerns only the part through $\beta$. Take a fixed disk radius $M_0\ge1$ throughout. This section takes place under $\Pi$. The norms involve the stationary conditional law and no prescription for evaluation on singular input laws.

In units at depth one, put $t_i=2^{-iz}$, let $p_i^{\rm norm}$ denote the anchored normalized pair at $\pm t_i$ and put
$$
 A_i=2^{i\alpha}\left(
 H_{-t_{i+1}}(0)+G_{t_{i+1}}(0)-H_{-t_i}(0)-G_{t_i}(0)\right).
$$
Here each absolute price uses one common time normalization on its side. Write $L_r F=\mathbb E_\Pi[A_0^r F(p_1^{\rm norm})\mid p_0^{\rm norm}]$, $1\le r\le5$. Thus $p_0^{\rm norm}$ is the outer $p$ of the preceding sections. The height is a function of the annulus and the incoming prices. The marked conditional expectation and the tower apply also with the height retained. Each $A_i$ has the same marginal, with all finite moments by the compact-view reconnection estimates used in §5. In particular
$$
       \|L_r F\|_p\le \|A_0\|_{2pr}^r\|F\|_{2p}.                 \tag{59}
$$

Use the full rotation- and reversal-even sector first. Let $\mathcal C$ be the collection of bounded local state functions of the prices on $B_{M_0}$ of norm at most one, together with the predictions $T_0 B$ of the unit ball of §10, and constants of modulus at most one. One can include all bounded even tests of that path record as predictions. A word is a finite composition of $K$ and $L_r$ with total height degree the sum of its indices $r$. The empty word is allowed. All powers of $K$ have degree zero.

**Lemma 21 (uniform annihilation for words).** Given $d_2<\infty$ and $p_*<\infty$, $p_*\ge4$, there is a nonzero polynomial $Q$ such that
$$
 \sup_{F\in\mathcal C,\ \deg W\le5}
        \|K^n Q(K) W F\|_{p_*}\le C 2^{-n d_2}.                \tag{60}
$$
In addition the sequences $K^n W F$ have expansions with all coefficient images through any fixed shallower depth contained in a **common finite-dimensional space** in $L^{p_*}$.

**Proof.** After one initial $K$, the entire word is prediction of one bounded-window observation multiplied by at most five powers of the recorded heights, of total degree at most five. More precisely, move along the word from outside to inside, taking one annular step for each letter and recording $A_i^r$ at an $L_r$. A terminal cylinder is read at the last state, and a terminal prediction uses the corresponding further strip. This is the Markov disintegration (1), with additive increments. The extra initial step puts the entire experiment strictly inside the outer gap, with all queried times of absolute value at most $2^{-z}<1$. Every spatial disk required is contained in the fixed disk about the mark of radius $M_0$ or in a fixed-radius tube about the path. Include the two price levels at the mark at the countably many nested times, each **relative to its value at the first queried time**. This is still an admissible record for Theorem 11. Indeed the localized comparisons in Lemma 12 give equality of the two unanchored prices at all these queries before subtracting the first level, and the coordinate changes in (33) remove only constants. The time margin in the two-arm comparison is uniform. The compact-view convergence uses one common level per side, as in Track 159 §4. In particular this extension does not require the field at an entire unbounded face.

For an observation $Y$ thus obtained the $L^q$ norm under the through law is bounded uniformly in the word length for every fixed $q$. Apply Hölder to the at most five factors. Clip the product at $2^n$ to form $Y^{[n]}$. The difference in the prediction at **any** later lag in $L^{p_*}$ is $O_P(2^{-nP})$ for each fixed $P$ by the higher moments and conditional Jensen. For complex tests use radial clipping.

Apply (28) in $L^{p_*}$ at depth greater than $d_2+2$ on the enlarged fixed record. Take $Q$ with factors $(x-\lambda)^{l_\lambda+1}$ for every retained base, including one. Applying the polynomial to the lag sequence kills the retained part. Use the same clip at every lag of this finite difference, paying $2^n$ in the remainder. The loss of the one initial step is a fixed constant for $n\ge1$. At $n=0$ use (59). This proves (60).

For the coefficient assertion one can first use a fixed clipping height and then pass to larger clips. Here are details that avoid an unjustified continuity claim about the coefficients on arbitrary $L^p$ observations. For a required depth $d_3$ use (28) with cutoff $D_3>d_3+3$. Compare the coefficients for clips $2^m,2^{m+1}$ by fitting the difference on a fixed length block starting at lag $m$. The block values differ by $O_P(2^{-mP})$ in $L^{p_*}$, and the two expansion errors there are $O(2^{-m(D_3-1)})$. As in (44), inversion costs at most $C(1+m)^r|\lambda|^{-m}$ for a coefficient at $\lambda$. Thus the coefficients of dimensions at most $d_3$ converge in the same fixed finite-dimensional spaces. To see the strict error at $d_3$, choose an intermediate depth between $d_3$ and $D_3-1$ avoiding the finite list. Use tails of these coefficient differences for dimensions below the intermediate depth, and partial sums for the others, exactly as in Lemma 16, evaluating at $n=m$. This gives the expansion uniformly over the words. Moving the lag by one preserves the coefficient span because the bases are nonzero. $\square$

**Theorem 22 (stationary ladder with finite spectral remainder).** Fix $d>\beta$. There are nested spaces $\mathcal Y_0\hookrightarrow\cdots\hookrightarrow\mathcal Y_5\hookrightarrow L^4(\Pi)$ containing $\mathcal C$ boundedly at level zero, with the following properties.

* The powers of $K$ are uniformly bounded on each level.
* $L_r:\mathcal Y_j\to\mathcal Y_{j+r}$ is bounded for $j+r\le5$.
* On every level, outside the disk of radius $2^{-d}$ the spectrum consists of finitely many isolated eigenvalues of finite algebraic multiplicity. There is a spectral expansion with a strict remainder after the terms through $\beta$. The only unit term is the mean.
* On the closed $K$-invariant span in level zero of the predictions $T_0\mathcal H$, the spectrum through $\beta$ is precisely the one seen by (28) on $\mathcal H$. Here (52) is sufficient and necessary for a rank-one leading centered projection at $\lambda_*$ with a strict spectral gap.

**Proof.** Take $p_*=4\cdot 2^5$ in Lemma 21 and $d_2>6d$. For $m\ge0$ use two possible blocks
$$
               K^m\quad\text{of cost }1,\qquad
               K^m Q(K)\quad\text{of cost }2^{dm}.
$$
For each $j$ start on the span $\mathcal A_j$ of $WF$, $\deg W\le j$, $F\in\mathcal C$. Norm a function by the supremum of the product of the block costs times
$$
              \|D_0 L_{r_1}D_1\cdots L_{r_k}D_k F\|_4,         \tag{61}
$$
where $D_i$ are either type of block, $k\ge0$ and $\sum_i r_i\le5-j$. In (61) $F$ denotes the function being normed, with the preceding definition of $\mathcal A_j$. The subscript $D_0$ here denotes the first block only. The identity block gives the $L^4$ norm.

The norms are finite uniformly on the generators. If a cost-bearing block occurs, select one with largest $m$. On its inner side expand the other polynomials into powers, with bounded total coefficient mass since there are at most six blocks. Use (60) at that block. On its outer side use (59), $L^p$ contraction of $K$, and the fixed polynomial norm bound. The total cost is at most $2^{6dm}$ and the gain is $2^{-d_2m}$. Without any cost-bearing block use (59) directly. Complete for these norms. The completion embeds injectively in $L^4$. To see this, for any single tested expression in (61) the unweighted map is continuous from $L^4$ to $L^2$, by Hölder with the finite height moments along the stationary chain, expanding the finitely many polynomials. A Cauchy sequence tending to zero in $L^4$ thus has zero limit in every coordinate, so its limit in the supremum of the weighted $L^4$ coordinates is zero. This also shows the embeddings between levels are the canonical ones.

Inserting $L_r$ on the right of a tested expression and an identity block makes an admissible expression at the earlier level. Multiplying on the right by $K^n$ simply increases the index of the last block and does not decrease its cost. These observations give the first two claims directly, with operator norms at most one in the chosen norms. In addition
$$
                  \|K^n Q(K)\|_{\mathcal Y_j\to\mathcal Y_j}
                              \le C_Q 2^{-dn}.                 \tag{62}
$$
For an ordinary last block the index rises by $n$ and the block becomes cost-bearing. For a cost-bearing last block keep one factor $Q$ and expand the other in powers of $K$, increasing the index by at least $n$.

For $|w|>2^{-d}$ the series $\sum_{n\ge0}w^{-n-1}K^n Q(K)$ is analytic by (62). It equals $Q(w)(w-K)^{-1}$ plus a polynomial in $w,K$ for $|w|>1$, by division of $Q(K)-Q(w)$ by $K-w$. Dividing gives a continuation of the resolvent with possible finite-order poles only at roots of $Q$. The two inverse identities continue too. The polar projections have finite rank as follows. On the generators their images in $L^4$ lie in the common finite-dimensional space of Lemma 21 by comparing Laurent coefficients of the powers, or by uniqueness of the exponential polynomial. Use that lemma at an output depth greater than $d$, taking its second assertion independently of the polynomial chosen for (60). The projections are bounded and the generators total, and the embedding is injective. Hence their ranges are finite dimensional. The mean is the only unit term by the same coefficient identification, first for clips and then their limits, and stationarity. Deforming the coefficient contour to any pole-free circle between $2^{-d}$ and $\lambda_*$ after retaining all poles through $\beta$ and avoiding the remaining finite list gives the strict remainder. Equivalently choose the circle sufficiently close to $\lambda_*$ from below.

Finally the closed span stated in the theorem is invariant by (45). Repeat the resolvent argument there. The image of each polar projection is the span of the corresponding coefficient ranges because the starting predictions are total there, by (45). Conversely no nonzero coefficient can disappear under the embedding. Theorem 18 gives the final assertion. $\square$

This establishes a stationary version of the multiplier bounds by construction of a different norm. The use of a polynomial in (61) avoids postulating a contraction on arbitrary pairs of extreme exterior states. In particular $6d$ in the proof is an auxiliary depth, not a proposed physical critical exponent. The full even spaces in Theorem 22 have at least the two responses in §6.3 when both types of observations are included. A height increment at the fixed spatial origin on separated time faces need not be invariant under (3). The theorem does not assert that the small invariant subspace in its last clause is preserved by $L_r$.


## 14. A test on ordinary compact experiments only

There is a way of stating the remaining obstruction with neither a stationary density nor a moving scalar regressor. For a test $B\in\mathcal H$, let
$$
     b_n(p,\phi;B)=\mathbb E_p[\phi(Z,M) B(V_n)]
$$
in the single ordinary compact experiment of (31). Take bounded continuous compactly supported $\phi$ on $\mathbb R^3$. The following criterion only involves convergence of scalars. It is an alternative to (52).

**Theorem 23.** Equation (51) is equivalent to the following two assertions together.

* For every compact price pair $p$ of (29), $\phi$ as above and $B\in\mathcal H$, the finite limit
$$
                 \lim_{n\to\infty}2^{n\beta} b_n(p,\phi;B)
                                                                    \tag{63}
$$
exists.
* For every two such experiments $e_i=(p_i,\phi_i)$ and tests $B_1,B_2$, the determinant of their two by two matrix of limits is zero.

In this criterion one can use only finite lists of priced sites on each face, by taking the list to include zero, using common sites on the two faces, and allowing arbitrary real price entries. The lists may even be restricted to rational coordinates and rational entries. The observation tests in this statement remain bounded invariant tests.

**Proof.** Necessity for the compact states follows from Corollary 20. Conversely (63) eliminates every coefficient of larger modulus, every other phase on the critical circle, and every positive polynomial degree at $\lambda_*$ by scalar exponential-polynomial uniqueness. Continuous compact tests determine measures. Restriction to increasing boxes gives the same conclusion for states on the plane by the uniform fit in Theorem 19. The determinant test bounds the rank of the remaining joint kernel, as a function of $B$, by one. The stationary coefficients are detected by the collection of marginal identities (55). In particular zero joint kernel on all states implies zero stationary coefficient, by integrating the absolute value of (55) and using rerooting. The stationary rank is therefore at most one, and (47) makes it exactly one. This gives (51).

For the finite-list statement admit those additional states in (29) from the start. Only countably many domains are needed for rational lists. None of the uniform cut estimates uses a lower bound on the size of the allowed sets. The support transfer uses the same fixed-list prescription in Step 2 of Theorem 19. To include a finite list in a distant-rival experiment one can either allow unions with finitely many isolated sites, or use shrinking rational boxes and the uniform fit. Conversely approximate each compact box domain and its two continuous prices by common finite nets, moving sites and values by vanishing increments to rational data and keeping the anchored origin. The sizes are bounded for each such approximation and the two infimum maps converge on all sufficiently large compact balls. The continuity proof of Theorem 19 applies. After the eliminated coefficients vanish on the lists they thus vanish on compact states, and the zero determinants pass by the same coefficient continuity. $\square$

The word “finite” in the point-spectrum reduction refers to the modes through any fixed depth. Theorem 23 still has infinitely many possible input experiments. The compactness argument provides no computable upper bound here on the dimension of $E$. A failure of (63) for one fixed experiment or a nonzero limiting determinant would be an obstruction in the actual continuum law. A finite list of favorable empirical regressions cannot verify (63).

### 14.1. A single subsequence test without an unknown regressor

The normalized signed pairing (50) has an explicit relation to $c$ but involves the existence witness $B_*$. There is also a test requiring **neither** $B_*$ **nor** $c$ in the statistic. It uses two copies per determinant and an independent repetition to square it. The idea of using a single vanishing subsequence is related to the one-sided criterion in Track 159 (36b). Here the relevant matrix acts on an exterior square.

Take a countable real family $g_i$ of bounded cylinder tests of the outer pair, of absolute value at most one, determining finite measures. Take a countable real family $B_j$ of centered invariant tests on $V$ of absolute value at most one as follows. On the record subtract the velocity of the chord over $[-t,t]$ by acting with the corresponding negative shear on all the data. This gives a Borel representative of each velocity orbit, since the chord velocity increases by the shear parameter. Use a countable generating algebra on this zero-velocity section. Pull back its indicators, average over the orthogonal group and reversal with probability Haar measure, then center in the through observation law. This works since rotations and reversal act on the section and take shear orbits to shear orbits. The record is a countable continuous-function and path encoding, so such algebras exist. Invariant bounded centered Borel functions are bounded pointwise limits and linear combinations generated in the bounded monotone class sense by these tests. More precisely apply bounded monotone class to functions on the section **before** averaging and centering. Every invariant centered function is recovered by that operation on its restriction.

Write $p_a,V_{n,a}$ for four independent samples of the joint through experiment, indexed by $a=1,2,3,4$. Set
$$
 C(p,p')=\sum_{i\ge1}2^{-i}g_i(p)g_i(p'),\qquad
 D(v,v')=\sum_{j\ge1}2^{-j}B_j(v)B_j(v').
$$
Both kernels are bounded by one. Define
$$
 \mathcal I_n=\tfrac14\mathbb E\left[
    \det\big(C(p_a,p_{b+2})\big)_{a,b=1,2}
    \det\big(D(V_{n,a},V_{n,b+2})\big)_{a,b=1,2}
                             \right].                            \tag{64}
$$

**Theorem 24 (one nonnegative criterion).** The statistic is nonnegative. Exactly one of the following holds on the invariant observation of §10.

* Equation (51) holds, and $2^{4n\beta}\mathcal I_n=O(2^{-\epsilon n})$ for some $\epsilon>0$.
* Equation (51) fails, and $\liminf_n 2^{4n\beta}\mathcal I_n>0$. Already a fixed finite submatrix of correlations suffices for the positive lower bound, with its size and entries allowed to depend on the law.

Thus a single subsequence along which the normalized expectation tends to zero suffices. The centering and the four independent experiments in this test use the stationary law.

**Proof.** Put $M_{ij}(n)=\langle g_i,T_n B_j\rangle$. By expanding each determinant in (64) into pairs of distinct columns, and using independence between the first and last two samples,
$$
 \mathcal I_n=
 \sum_{i<i',\,j<j'} 2^{-i-i'-j-j'}
  \left|\det M_{\{i,i'\},\{j,j'\}}(n)\right|^2 .               \tag{65}
$$
Indeed on the first two samples the expectation of the product of the two evaluation determinants of $g_i,g_{i'}$ and $B_j,B_{j'}$ is twice the correlation determinant. The second pair gives the same number. Absolute summability permits all expansions. In the case (51) each determinant is $O(\lambda_*^{2n}2^{-n\delta})$ uniformly, by cancellation of the order-two product of the leading matrix. This proves the first alternative.

For the converse let $E$ be the retained space in §10 and let
$$
      D_E B=\sum_{|\lambda|\ge\lambda_*} U_{\lambda,0} B,
      \qquad K_E=K|_E .
$$
Work over the complexification. By (46) the retained part is $K_E^n D_E$, and $D_E U=K_E D_E$. In particular $D_E$ maps onto $E$. In detail its range is invariant and closed by finite dimensionality, and fitting the retained polynomial from finitely many lags recovers every coefficient in this range. Conversely its range is in $E$ by definition.

We check that the $D_E B_j$ still span $E$. Each retained coefficient operator is the operator norm limit, from sup to $L^2$, of finite linear combinations of the $T_n$. Fit the retained expansion from a late block, using the strict error and (44). Each $T_n$ takes uniformly bounded pointwise convergence to convergence in $L^2$ by conditional Jensen and dominated convergence. This property passes to the operator norm limit. Any functional on $E$ killing all the $D_E B_j$ thus kills the images of every invariant centered test by the monotone class construction on the section. Surjectivity proves the claim. Likewise the restrictions of the $g_i$ pairings span the dual of $E$, since they separate its vectors.

If (51) fails, $r=\dim E\ge2$ by Theorem 18. Select $r$ rows and $r$ columns as above so the square submatrix has the form
$$
        M_0(n)=A K_E^n B+O(\lambda_*^n 2^{-\epsilon n})
$$
with fixed invertible matrices $A,B$ in a basis of $E$. Since every eigenvalue of $K_E$ has modulus at least $\lambda_*$, the norm of $K_E^{-n}$ is at most $C(1+n)^r\lambda_*^{-n}$ by Jordan form. Therefore
$$
                  A^{-1}M_0(n) B^{-1}=K_E^n(I+o(1)).
$$
The second exterior power of $K_E^n$ has an eigenvalue of modulus at least $\lambda_*^{2n}$. This follows by triangularization, including repeated eigenvalues. Its norm is at least this large. The exterior square of the factor $I+o(1)$ has uniformly bounded inverse. Multiplication by the fixed exterior squares of $A,B$ costs only constants in the lower bound. Consequently the sum of squares of the two by two minors of $M_0(n)$ is at least $c\lambda_*^{4n}$ for all large $n$, since these minors are the entries of its exterior square. The minimum fixed weight on that finite submatrix in (65) is positive. This proves the second alternative. $\square$

The use of the exterior square matters even when all bases are real and positive. A single Jordan block of order two at $\lambda_*$ can have smaller singular value of order $\lambda_*^n/n$ while its determinant is exactly $\lambda_*^{2n}$. The theorem supplies a test insensitive to this loss. The existence of a subsequence with the required cancellation is still open.


## 15. What the argument determines

The dependency structure has two branches.

| Result | Inputs used | Scope |
|---|---|---|
| Theorems 1 and 3 | Track 159 motion and separated fillings, Track 176 Theorems 5, 11, 16, 17 and Lemma 10 | Projection by $J$ and calibration by a sequence of actual winning-group observations |
| Theorem 7 and Corollary 8 | Same geometric bounds, Track 159 Theorem 2.1, Track 193 (59) and its block argument, stationary resolvent | Simultaneous local and remote perturbations of local records, for the modified stationary weights |
| Proposition 9 and Theorem 10 | Face shear (3), the independent responses of Track 176, and the preceding norm comparison | Two different failures of a literal rank-one implementation using the separated-face radial rise |
| Theorems 11 and 14 | Independent time slabs, separated confined actions, Track 159 §3.1 packing, (32) of that track with product completion, Track 176 Lemma 10 and exchange | Finite exponential-polynomial expansion to arbitrary fixed depth for bounded observations |
| Theorems 17 and 18 | Theorem 3 and the finite expansion | A visible positive critical value and an exact two-copy criterion for simplicity and absence of slower modes |
| Theorem 19 | Finite expansion, the prescribed-minimum construction of *Pairs* as used in Tracks 159 and 176, separated trials | Detection of the joint score coefficients by the stationary marked prediction |
| Theorem 22 | Finite expansions at deeper cutoffs, stationary moments and the word norm (61) | Stationary bounded height multipliers and discrete spectrum above a chosen radius |
| Theorem 23 | Joint detection and the strict remainder | Ordinary compact-price criterion for the remaining rank question |
| Theorem 24 | Theorems 11, 17 and 18, a countable family of invariant probes and the exterior square | One nonnegative statistic with a strict dichotomy for the stationary observation |

The main geometric checks from the companion manuscripts are the piecewise-linear action identity in *Braids*, “Actions and shears”, and independence in its “Data on paths”. The latter uses closed sets at positive separation and records all subinterval actions. Wherever neighborhoods are used above they can be taken closed with a strict margin, for example radius one quarter of the separation instead of one third. This allows conditional completions on the specified countable encoding. The prescribed-layer input uses *Pairs*, “Short fast trips” and “A finite list of prescribed minima”. The full quantitative packing, smooth array comparisons, and through-law exchange are invoked at the level of the indicated upstream tracks. This work does not reprove the companion series. Track 218 is used for the questions, metric and comparison with prior claims. None of its proposed new theorems is required as a black box. The finite expansion, fixed calibration and stationary word norm in particular do not require the proof of Theorem 7.

### Remaining limitations

1. **The mode count remains open.** I have not proved (52), the pair of requirements in Theorem 23, or the vanishing subsequence in Theorem 24. Theorem 17 forces $+\lambda_*$ on the path observation. There could be a slower invariant response, another critical response, a phase or a generalized eigenvector. The results eliminate a continuous-spectrum explanation on the indicated bounded-observation prediction and its stationary realization. They do not prove WB-1 or WB-2 for the proposed radial splitting. A radial coordinate at time zero and a radial rise on separated faces have different symmetry properties.
2. **Calibration depends on the observation.** The corrected statistic is assigned to the actual winning group, which avoids the specific remote sensitivity of a second independent inner fill. This settles the eigenvalue identification needed once a one-line expansion holds in the settings of Corollary 8 or Theorem 18. It leaves the original WB-3 membership question for the twice-filled observable open. It also leaves open nonzero projection on the pure time-zero sum alone. If (51) holds, restricting it there gives an upper expansion of rank at most one.
3. **Stationary versus selected-well inputs.** Equation (58) is a uniform statement with a polynomial price-size cost for the specified ordinary optimization. A constraint $Z\in B_i$ imposed **during** the minimization, as in Track 170 (2.1), changes the winner. Testing whether the unconstrained winner belongs to $B_i$ in (31) discards the outside wins and need not reconstruct their best inside competitors. Restricting the two end faces to $B_i^+$ also does not impose a time-zero constraint. For instance prescribe very deep wells at a point of $B_i^+\setminus B_i$ on both faces. In the limit of deep shrinking wells the middle winner has the point-bridge law centered at that point. A zero-displacement bridge of sufficiently short duration is within any fixed positive margin of its endpoint at the middle with probability approaching one by scaling. The deterministic constraint always places its winner in $B_i$. The limiting example follows by compactness, continuity and uniqueness as in Track 176 Lemma 12. This distinction must be handled in any use of an exact Palm disintegration for those wells. Nor has the stationary completion (61) been embedded uniformly in the nonstationary well marginals, and no spectral assertion uniform over a neighborhood of self-similar laws has been proved.
4. **The global indices.** The one-sided Wall A question of Track 159 (35), including the score restriction in Track 193 Theorem 19, is independent of the finite count obtained here. The switch comparison and its uniformity along the backward orbits of Track 159 §8.4 still require proof. No conclusion $\kappa_-=\kappa_+$ follows at present.

The most direct outstanding test from this work is (50)–(52). It asks for cancellation on two ordinary independent through samples at the critical squared rate for each fixed pair of probes. Once that cancellation is proved, the strict power margin and common signed response on the stated stationary observation follow from the finite expansion. For a formulation independent of the unknown calibration test, (64)–(65) require only one vanishing subsequence at the stated normalization. The cancellation itself is not a consequence of the finite expansion.

