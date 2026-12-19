# Track 192 · The full space-time spectrum of three-dimensional first-passage percolation

**Round 17.** I obtain a joint spectral representation for all open space-time observations, convergence to it from the microscopic Gaussian spectral sample, and endpoint results for both time and spatial intersections. **I have not proved** $\kappa_-=\kappa_+$, $\kappa_->1/5$ or $\kappa_+<1/4$. The numerical conclusions below are equivalences or conditional implications. The proofs use the companion manuscripts as specified. They have not been independently refereed or formally verified.

### Main result and where to start reading

For an open set $U$ let $P_U$ be conditional expectation given the actions of paths inside $U$. The central result is
$$
                        P_U P_V=P_{U\cap V}
$$
for arbitrary overlapping open sets. In §7, Theorem 13, each of two tests sees a short time layer in only a polynomial in the logarithm of the resolution many small spatial balls. Slide two independent boundaries inside fixed buffers. A term in the error requires **both** lists of balls to approach their respective boundaries. Summing the resulting squared-width cost over the time mesh gives a vanishing bound proportional to $q(h)$ times a logarithmic power. Section 15.1 gives a direct justification of the packing estimate used here.

This identity supplies a random compact subset $\Gamma$ of space and time with $P_U$ acting by the indicator of containment in $U$. Its time projection is the usual time spectrum. Its spatial projection records exactly the information lost on removing closed spatial sets. Almost surely every nonempty spatial fiber has upper box dimension zero, simultaneously for all times. In §13, Theorem 23, the rescaled finite sets of locations in the original white-noise chaos converge in law to this set along any subsequence realizing the field limit. Reconstruction from the two sides of a spatial line is a separate question.

### What the exponent tests ask

| Target | Necessary and sufficient assertion in this report |
|---|---|
| $\kappa_-=\kappa_+$ | The upper and lower subsequential medians of the area of the thickened microscopic spatial sample differ by a subpower factor along some sequence of widths. See (70)–(71). |
| $\kappa_->1/5$ | In every limiting law no two different spectral times have positions differing by a vector in one fixed zero-dimensional set, for the entire spectral resolution. See (78)–(79). Equivalently a fixed family of parallel lines of spatial dimension one is removable in every law, by (56). |
| $\kappa_+<1/4$ | In every limiting law there is nonzero spectral projection on two different positions at one time, by (45). Equivalently two independent samples of the unit cost time spectrum on identical clocks meet with positive probability in every law, by (33). |

At bounded one-quarter contact the time projection is injective almost surely. At bounded one-fifth contact the spatial projection is injective almost surely. Each contact assumption needs only an upper bound on the corresponding power ratio along a sequence. At pure one-fifth scaling the additional offsets in (78) change the answer. A claim of failure of ordinary spatial injectivity at that power would give the wrong strict test.

### Proof dependencies

* Sections 1–3 settle the critical experiment left open at the end of *Spectrum*. Section 1 treats the random parameters there. Sections 2–3 treat every fixed pair of clocks. Sections 4–6 give the positive and capacity estimates, using Track 176 Theorem 15 and the estimates in Track 177 §5.
* The joint resolution in §§7–8 and the convergence theorem in §13 can be read separately using §15.1. Their inputs are *Pulses*, *Braids*, *Midpoints* and the action encoding and layer factorization used in *Traces*. They require no numerical hypothesis or self-similarity.
* Sections 9–12 and 14 apply the resolution. The spatial estimates use the translation argument of *Holes* and the moment and noise estimates of *Spectrum*. Section 12 gives an alternative proof and extension of the critical removability input used in §11. Sections 17–18 compare the two projections of the same resolution.
* Section 16 gives a coupling obstruction and a sufficient condition for equality using the recurrence argument of Track 177. The last section identifies the missing estimates.

## 1. The endpoint in the independent spectral set test

The last question of *Spectrum* §10 concerns replacing the time layers hit by a random translate and dilate of an independent time spectrum. I obtain **zero** limiting squared change at the pure one-quarter power. The argument includes one-sided contact along a subsequence. In particular this experiment tests the **strict** upper bound, including the case of equality with slowly varying corrections somewhere in the family.

### Inputs and conventions

Use the single smooth isotropic three-dimensional metric of *Pulses* A and B. The microscopic distance minimizes the length integral of a positive bounded response, bounded away from zero, applied to white noise convolved with a smooth compactly supported radial nonnegative kernel of positive integral. The response has two bounded continuous derivatives and its first derivative has strict sign. Normalize the time constant to one. The indices $\kappa_-,\kappa_+$ are the supremal lower and infimal upper powers for ratios of axial standard deviations at all sufficiently large distances. The following are the specific inputs.

* *Pulses* A, B and the extremal selection there give a compact family $\mathcal R$ of normalized directed limits of this metric, with continuous change of units $\Phi_s$, axial standard deviations $q_D(t)$, $q_D(1)=1$, and
$$
q_{\Phi_sD}(t)=q_D(st)/q_D(s),\qquad
 c(t/u)^\sigma\le q_D(t)/q_D(u)\le C(t/u)^\rho
 \quad(t\ge u>0),\qquad 0<\sigma\le\rho<1/3 .
\tag{1}
$$
The lower power and upper power can be taken arbitrarily close to the respective indices from outside. Laws $D^\pm$ attain $q_{D^\pm}(t)=t^{\kappa_\pm+o(1)}$ at zero. Write $w_D(t)^2=tq_D(t)$ and $b_D(t)=t/q_D(t)^2$.
* Use *Spectrum* §1, Theorem B and its proof in the section on the dimension of a time spectrum. For a nonconstant square-integrable variable $F$ of the field on $[0,1]$, center and normalize to variance one. The spectral probability of an occupied set of dyadic time cells is the squared norm of the corresponding orthogonal component in the independent cells. The nested resolutions give a random compact set $S_D^F$ avoiding prescribed times almost surely. For bounded smooth functions of finitely many dyadic point costs with bounded first two derivatives, its dyadic $h$-cell count satisfies
$$
 \mathbb E K_h(S_D^F)\le C_F/b_D(h)
\tag{2}
$$
for all sufficiently small $h$. This holds also for the unit axial cost, with a uniform constant, by the one-layer bound there. The smooth class is dense. Total variation continuity of spectral measures under $L^2$ approximation follows by Cauchy–Schwarz on the orthogonal components at each level, then passage to the generated sigma field. For arbitrary nonconstant $F$ the almost sure Hausdorff dimension is $\liminf_{h\downarrow0}\log b_D(h)/\log h$.
* Use the planar [Besicovitch–Federer projection theorem](https://people.math.ethz.ch/~lang/rect_notes.pdf) for sets of finite length. For the positive direction use the elementary energy proof of the projection theorem as in *Spectrum*, detailed below.

Draw $S=S_D^F$ and $T=S_E^G$ independently, and take independent uniform $v\in[1,2]$, $u\in[-2,1]$. At dyadic mesh $h$ refresh, independently of everything else, precisely the $D$-layers meeting $u+vT$. Denote the resulting observable by $F_h'$. Its normalized half mean squared change has limit
$$
 J(D,E;F,G)=\mathbb P(S\cap(u+vT)\ne\varnothing)
 =\tfrac13\mathbb E\int_1^2 |S-vT|\,dv ,
\tag{3}
$$
where bars denote length. Indeed, given the cells, the refresh keeps exactly the terms whose occupied set misses them. The hit events decrease to intersection by compactness. Dyadic boundary ambiguity is null by the independent translation and avoidance of prescribed times. The independent $S$ in (3) is a way of integrating the squared norms.

### Theorem 1. Critical nonintersection

For any two laws and any such $F,G$ the following implications hold.
$$
\begin{aligned}
 \liminf_{h\downarrow0}\frac{q_D(h)^2 q_E(h)^2}{h}<\infty
 &\quad\Longrightarrow\quad J(D,E;F,G)=0,\\
 \dim_{\rm H} S+\dim_{\rm H} T>1\quad\text{a.s.}
 &\quad\Longrightarrow\quad J(D,E;F,G)>0 .
\end{aligned}
\tag{4}
$$
In the second line the projected length is positive for almost every $v$ for almost every pair. In the first line it vanishes with these same quantifiers.

**Proof.** By (1) choose dyadic $h_j\downarrow0$ with bounded ratio in the first line. First use the dense class in (2). The $h_j$-square cover gives
$$
 \mathbb E\mathcal H^1(S\times T)
 \le\sqrt2\,\liminf_j h_j\,\mathbb E K_{h_j}(S)\,\mathbb E K_{h_j}(T)<\infty
$$
by Fatou and independence. Each factor is Lebesgue null, by (2) or by avoidance of fixed times. A product of two such sets is purely 1-unrectifiable. Indeed, on the preimage under any Lipschitz curve of the product, both coordinate derivatives vanish almost everywhere by the one-dimensional area formula applied to each coordinate. The image of this part has zero length. Besicovitch–Federer now gives the assertion since $x-vy$ is a bounded multiple of the corresponding orthogonal projection with a smooth nonsingular change of angular variable. Pass to general observables by total variation on the two trees. In particular there is no need to assert (2) for arbitrary observables.

For the other direction, fix the sets and choose probability measures on them with ball growth exponents $a,c$ strictly below their Hausdorff dimensions and $a+c>1$, using Frostman's lemma. Their product $\nu$ has finite 1-energy by dyadic summation. The integral over $1\le v\le2$ of the squared $L^2$ norm of the projection of $\nu$ smoothed by a uniform interval of radius $\epsilon$ is at most
$$
 C\iint |p-p'|^{-1}\,d\nu(p)d\nu(p').
$$
Indeed the interval overlap kernel is bounded by $C/\epsilon$ on $|(x-x')-v(y-y')|\le2\epsilon$ and zero otherwise. The length of allowable slopes is at most $C\min(1,\epsilon/|p-p'|)$, by considering separately distances below $10\epsilon$. Fatou and weak $L^2$ compactness give an $L^2$ probability density for almost every projected measure. Its support has positive length. This proves (4). $\square$

The same argument settles the deterministic critical test in *Spectrum* for compact $T$ with $N_h(T)\le C h^{-a}$, $0<a<1$, when $\liminf_{h\downarrow0}q_D(h)^2/h^a<\infty$. Use the corresponding product cover and the fact that $T$ is null.

### Corollary 2. A strict upper test

Use just the centered unit axial cost for both observables, writing $J(D)$ for the diagonal statistic. Then
$$
 \boxed{\quad\kappa_+<1/4\quad\Longleftrightarrow\quad
                    J(D)>0\quad\text{for every }D\in\mathcal R .\quad}
\tag{5}
$$
In the forward direction any two laws and any two nonconstant observations work. If the bound fails, a single law has zero response for every pair of its observations.

**Proof.** The forward implication uses (1) and the second line of (4). For the converse use the finite-cover argument of Track 177, Corollary 17.2. If every law had $2^{n/4}q_D(2^{-n})>1$ at some $n\ge1$, compactness would give $N<\infty$ and a common factor $1+\epsilon$ attained at some $n\le N$ for each law. Iterating these choices by the cocycle and bounding the final remainder of length at most $N$ gives $2^{m/4}q_D(2^{-m})\ge c(1+\epsilon)^{m/N}$ uniformly. This contradicts $D^+$ when $\kappa_+\ge1/4$. Thus in that case one law has $q_D(2^{-n})\le2^{-n/4}$ for every $n$. Apply (4). $\square$

For a single law with $q_D(h)=h^{1/4+o(1)}$ and $q_D(h)/h^{1/4}\to\infty$, (4) alone gives no classification. The finite-cover step is what deals with the strict bound for a model.


## 2. A local permutation estimate for the entire time spectrum

The projection theorem used above can have exceptional directions. I will remove the random dilation, and then the translation, in the nonintersection conclusion. The key is to move part of a **time** spectrum by permuting two actual layers. The spatial shift in *Traces* concerns spatial labels attached to the spectrum. Here the occupied times themselves move.

Use dyadic $r$, and divide the line into intervals of length $r$ with any deterministic dyadic phase $a\in[0,r)$. Consider full cells $I\subset [0,1]$. Write $\pi_I$ for the bijection of times interchanging the first $(1-\delta)r$ and the last $\delta r$ of $I$, preserving the order in each, and fixing the complement. Thus the longer piece moves right by $\delta r$. Here $0<\delta<1/4$ is dyadic. Null boundaries can be assigned by the half-open convention.

### Lemma 3. Moving an occupied time interval

Let $P$ be the time spectral law of the standardized unit point cost, or of a standardized smooth cylinder as in (2), using point costs on dyadic cells. Exclude from the grid sum cells touching a time endpoint of a defining trip. With $O_I$ denoting the event of occupation of $I$,
$$
 \sum_I\left\|\left.(P-(\pi_I)_*P)\right|_{O_I}\right\|_{\rm TV}
       \le C_F\,\delta^{c_F}/b_D(r).
\tag{6}
$$
This compares measures on the whole compact set, with arbitrary tests of the rest of the spectrum. There is no logarithm of $r$.

**Additional inputs.** Use *Spectrum* §3, the marked interval counting lemma and motion lemma, and *Midpoints* §2, the kinetic correction and positive-duration Hölder estimates. In particular on an interval of bounded length in current units, at distance at most $M$ from a prescribed spatial center the Hölder constant on durations at least $1/2$ costs a polynomial in $1+M+U$, where $U$ has stretched exponential tails. Every subinterval of length $l\le1$ has correction bounded there by $C U q(l)(1+|\log l|+\log(2+M))^C$ in the current units. Also use stationary independent layers and min-plus composition.

**Proof.** Let $F^I$ denote evaluation using the permuted layers. This gives another variable on the original product space by composing the pieces in the new order. At every dyadic resolution fine enough to resolve the pieces, its spectrum is the inverse permutation of that of $F$, by orthogonality and identical layer laws. The occupied event is unchanged by the permutation. Denote by $P_I$ the orthogonal projection which removes the component independent of $I$. On each such resolution Cauchy–Schwarz on the squared component norms gives
$$
 \left\|\left.(P-(\pi_I)_*P)\right|_{O_I}\right\|_{\rm TV}
 \le 2\|P_I F\|_2\,\|F-F^I\|_2 .
\tag{7}
$$
The inverse and forward permutation give the same distance. Pass to the full tree. By the covering by adjacent ordinary cells and (2), $\sum_I\|P_I F\|_2^2\le C_F/b_D(r)$.

I claim
$$
 r\sum_I\mathbb E|F^I-F|^2\le C_F \delta^{c}q_D(r)^2 .
\tag{8}
$$
Consider one defining trip containing $I$, in units of $r$ on the changed part. Take its old optimizing path and retain its entrance $x$, intermediate position $p$ and exit $y$ at the two sublayers, which we call $A,B$ in that order. A trial for order $B,A$ has cost on this part $B(x,x)+A(x,y)$. Thus the positive increase is bounded by the positive part of
$$
 B(x,x)-B(p,y)+A(x,y)-A(x,p).
$$
For the opposite comparison use the optimizer in order $B,A$, with intermediate position $p'$, and use $A(x,y)+B(y,y)$ as the old trial, taking $x,y$ now from this optimizer. Both comparisons keep the entire exterior fixed.

Here are details on uniform integrability at the selected positions. Average over cells with weight $r$. In either marginal field the oscillation in $I$, the correction coefficient on $I$ and the Hölder coefficient on the long sublayer, about the rounded location at the start of the ordinary aligned $r$-cell containing the left end of $I$, have all fixed moments in these units. For the coefficients this follows by applying the marked test lemma to the union of that aligned cell and its neighbor, with the position index at the aligned start. The lengths and phase are deterministic and the bounds at a deterministic label are uniform in them. The displacement on both cells uses the motion lemma. The sum over shifted cells charges each aligned start at most once. In the permuted marginal the whole field still has the original law for each particular choice of $I$, so the same averaging applies. For a fixed dyadic subtrip change to its units first. A fixed endpoint velocity adds a bounded displacement in $r$ units, and the moment estimates for the selected positions follow by the affine shear of that trip, using the corresponding deterministic shifted label tests. Equivalently the squared-jump counting proof of *Spectrum* §3 works with any fixed endpoints since their chord energy is bounded in macroscopic units.

In the old order $|p-y|$ is bounded by $\delta^{1/2}$ times a coefficient with these moment bounds. Indeed the action on the full cell is bounded above by the chord and correction estimate, and the two sublayer corrections are bounded below. Retain the short kinetic term. The comparison of the two $B$ costs from above drops the subtracted nonnegative kinetic term, and the two corrections cost at most $\delta^\sigma(1+|\log\delta|)^C$ times such a coefficient by (1). The difference between the two $A$ costs is bounded by a positive power of $\delta$ by Hölder continuity. In the reverse order use $|x-p'|$ instead. This proves (8) on restoring the cost unit. A bounded gradient and a finite sum suffice for cylinders. Summing (7) proves (6). $\square$

The restriction in (7) matters. The unconditioned estimate $2\|F-F^I\|_2$ would lose one factor $q_D(r)$, too expensive at criticality.

### Lemma 4. A local counting bound for the other factor

Write $b=b_E$, and let $T$ be a spectrum for the same class of observations in law $E$. Use ordinary dyadic cells for this lemma. For dyadic $R\ge2$, $r$ dyadic with $Rr\le1$, and $L\ge1$, the expected number of occupied $r$-cells $J$ with more than $L$ occupied $r$-cells at distance at most $C_0Rr$ from $J$ is at most
$$
 \frac{C}{b(r)}
       \left(\frac{b(Rr)}{L b(r)}\right)^\eta
 \le \frac{C}{b(r)}
       \left(\frac{R^{1-2\sigma}}{L}\right)^\eta .
\tag{9}
$$
Here $C_0$ is fixed. In particular the cost at $L=\epsilon R$ is $o_R(1)/b(r)$ for each fixed $\epsilon>0$.

**Proof.** The extra input is *Spectrum*, Proposition 5.1 and its extension to smooth cylinders in the dimension proof. For some $\eta>0$,
$$
 \sum_{B\in\mathcal I_{Rr}}\mathbb E
        (b(r) K_r(T\cap B))^{1+\eta}\le C b(Rr)^\eta .
$$
Enlarge $B$ by a bounded number of neighbors on both sides. The same inequality holds with an enlarged constant by the power inequality for finite sums. Each bad cell in $B$ is charged to that enlarged count $k$ when $k>L$. Bound $k\,{\bf1}_{k>L}$ by $k^{1+\eta}L^{-\eta}$ and sum. Equation (1) gives the second inequality. $\square$


## 3. No exceptional slope or offset at criticality

### Theorem 5. Nonintersection with two fixed clocks

Suppose
$$
 \liminf_{r\downarrow0}\frac{r}{b_D(r)b_E(r)}<\infty .
\tag{10}
$$
For each fixed $v\ne0$ and $u\in\mathbb R$, independent time spectra of **any** two nonconstant square-integrable observations in the two laws satisfy
$$
                 \mathbb P\{S\cap(u+vT)\ne\varnothing\}=0 .
\tag{11}
$$
In particular at $q_D(r)\asymp r^{1/4}$, two independent spectral samples of the unit cost miss even when both clocks run at unit speed from zero. The exceptional set of outcomes may depend on $u,v$.

**Proof.** Fix $v$ and a dyadic sequence $r\to0$ on which the ratio in (10) is bounded by $C_*$. Use first the class in Lemmas 3 and 4.

#### 3.1. Multiplicity and a marked projection

Write
$$
 N(z)=\#\{(x,y)\in S\times T:x-vy=z\}.
$$
Then $\mathbb E\int N(z)\,dz<\infty$. Indeed count the occupied product cells of side $r$ whose projections contain $z$, with each cell projected as a full square. Their expected integrated count is bounded by $(1+|v|)r\,\mathbb E K_r(S)\,\mathbb E K_r(T)$, bounded along the sequence by (2). Any finite list of distinct pairs eventually needs distinct product cells. Apply Fatou. Counts are measurable by testing finite tuples with pairwise distances at least $1/n$ and taking the supremum. We will disregard Lebesgue null sets in $z$.

Assume $m=\mathbb E\int N(z)\,dz>0$. Use the shifted grid of §2 with $\delta=2^{-k}$, averaging uniformly over phases $a=0,\delta r,\ldots,(1-\delta)r$. Keep the full eligible cells of Lemma 3. Let $n_i(z)$ count just the pairs with $x\in I_i$ and put $A_i=\{z:n_i(z)>0\}$. Define a finite measure on outcomes, phase, index and $z$ by the rule
$$
       \int f\,d\Lambda_r
       =\mathbb E\sum_i\int_{A_i} f(S,T,a,i,z)\,dz .
\tag{12}
$$
Expectations include the phase. Its mass tends to $m$. In fact the integrand $\sum_i{\bf1}_{A_i}(z)$ tends to $N(z)$ wherever the count is finite and the first coordinates avoid the finitely many defining endpoints. Distinct pairs there have distinct first coordinates. Apply dominated convergence, using avoidance of prescribed times. The same proof gives
$$
 \mathbb E\sum_i\int |n_i-{\bf1}_{A_i}|\,dz\longrightarrow0 .
\tag{13}
$$

With $\Lambda_r$-mass loss at most $C\delta^{2\sigma}$ we can assume the short last piece of $I_i$ is empty of $S$. To see this, $|A_i|\le(1+|v|)r K_r(T)$, and the phase-averaged expected number of short pieces hit is at most $\delta\,\mathbb E K_{\delta r}(S)$ by enumerating the fine grid. Use independence, (1), (2) and (10). On this event the permuted sample $\widetilde S=\pi_{I_i}S$ has multiplicity
$$
 \widetilde N(s)=N(s)-n_i(s)+n_i(s-\delta r),\qquad z+\delta r\in\widetilde A_i .
\tag{14}
$$

Here is the useful transfer rule. For any event of the marked sample of $\Lambda_r$-mass $o(1)$, the mass on the retained event where it occurs at $(\widetilde S,T,a,i,z+\delta r)$ is at most
$$
                         o(1)+ C\delta^{c}.
\tag{15}
$$
Indeed use the inclusion in (14) and change the integration variable. For each fixed phase, $i,T$, the new integrated indicator is bounded by $(1+|v|)r K_r(T)$ and vanishes on an empty $I_i$. Compare with the ordinary spectral measure by (6), sum and use (2), (10). This argument incurs the error once, for a single bad event, even when that event tests a very large neighborhood.

#### 3.2. The projected piece must be nearly periodic

Fix a large dyadic $R$. At a marked point put $f_i(t)={\bf1}_{A_i}(z+rt)$. By Lebesgue differentiation, outside $o(1)$ marked mass,
$$
 \int_{-2R}^{2R}|N(z+rt)-N(z)|\,dt=o(1)
\tag{16}
$$
in marked measure, meaning that for each fixed positive tolerance the exceptional mass tends to zero. This uses the integrable majorant $N(z)$ for the number of marks. Also
$$
 \int_{-2R}^{2R}|n_i(z+rt)-f_i(t)|\,dt=o(1)
\tag{17}
$$
in marked measure, by (13) and Fubini, which bounds its integral by $4R$ times the left side of (13). Apply (15) to failure of (16) at the new point. By (14), on $[-R,R]$,
$$
 f_i(t-\delta)-f_i(t)
 \quad\text{is within arbitrarily small }L^1\text{ error of the integer }
 \widetilde N(z+\delta r)-N(z)
\tag{18}
$$
except on mass at most $C(\delta^c+\delta^{2\sigma})+o(1)$. The integral of the difference has absolute value at most $2\delta$. Hence the integer is zero when the error is below one and $R\ge2$.

There is a fixed $a_0>0$ such that
$$
                 \int_{-1}^{1} f_i(t)\,dt\ge a_0
\tag{19}
$$
except on marked mass at most $m/8$. Indeed at most $C_v K_r(T)$ ordinary length-$r$ intervals meet $A_i$ when $I_i$ is occupied. Every such interval containing a failing mark contributes less than $a_0 r$ in marked length. Sum in $i$ and use (2), (10). Choose $a_0$ accordingly.

Choose $\delta$ small enough that the two errors in (18) cost less than $m/8$ in the limiting superior. The constants in those errors are independent of $R$ and of the $L^1$ tolerance. For each fixed $R\ge8$, make the tolerance less than $a_0\delta/(10R)$. By translation and telescoping, all intervals $[-1,1]+2j$ with $0\le 2j\le R-2$ now have integral of $f_i$ at least $a_0/2$, since $2j/\delta$ is an integer. In particular on marked mass at least $m/2$ for small $r$,
$$
                   |A_i\cap[z-Rr,z+Rr]|\ge c a_0 Rr .
\tag{20}
$$

#### 3.3. The second spectrum has too few nearby intervals

For any witness $z=x-vy$ with $x\in I_i$, the part in (20) comes from $T$ within distance $(R+1)r/|v|$ of $y$. Each occupied $r$-cell there accounts for at most $(1+|v|)r$ in projection. Thus the $r$-cell of $y$ is bad in (9) with $L=c_v a_0 R$ and a suitably enlarged $C_0$. The total marked mass of (20) is at most
$$
 C_v r\,\mathbb E K_r(S)\,\mathbb E\#\{\text{bad cells of }T\}
                    \le C_{v,a_0,C_*}R^{-2\sigma\eta}.
$$
Here a shifted $S$-grid costs at most twice the ordinary count. Choose $R$ large and then let $r$ tend to zero. This contradicts (20). Thus $m=0$.

#### 3.4. Fixed offsets

We have proved zero probability for almost every offset at this particular slope. To eliminate exceptional offsets extend the $D$ field by independent time layers to a larger interval. Translate the observable $F$ in time by $l$ near zero. Its spectrum in the larger interval is $S+l$ in law. This follows by the same component construction on partitions including the translated endpoints, using continuity and avoidance of deterministic times. The translated observable is continuous in $L^2$ in $l$ by field continuity and uniform integrability. Consequently its spectral law varies continuously in total variation by the orthogonal component inequality. Integration of the fixed intersection event against the independent $T$ law is therefore continuous in $l$. A continuous function zero almost everywhere here is zero at zero. Finally approximate arbitrary observations by smooth cylinders in the two original intervals in $L^2$. This proves (11). $\square$

The moment bound of Lemma 4 can be replaced by a deterministic uniform bound $o(R)$ on the corresponding local covering numbers of the second factor, if the global covering estimate in (10) is adjusted to $r N_r(T)/b_D(r)=O(1)$. For example, every deterministic compact Ahlfors $a$-regular time set, $0<a<1$, is missed almost surely at each fixed offset and slope if $\liminf q_D(r)^2/r^a<\infty$. Indeed packing disjoint small balls bounds its local count by $C_v R^a$ and its total count by $C r^{-a}$. The final time translation uses the first factor only.


## 4. Sliding observation intervals independently

Here and below use the centered unit axial cost $Z$ of law $D$, of variance one. Abbreviate $q=q_D$, $w=w_D$, $b=b_D$. I prove a smoothness bound that is uniform even if an observation interval records a very fine partition. This gives a positive result for fixed clocks. A loss depending on the ratio between the observation length and the partition mesh would spoil the argument.

### Lemma 6. Localization at a deterministic cut

Fix $a>0$. Let a slab of length $s$ have both ends in $[a,1-a]$. Write $A,C$ for the exterior point costs to the entrance and from the exit, and $M=\min_x(A(x)+C(x))$. Use the uncentered cost $Z_0$ when comparing to $M$. For $L\ge 2$ let $\ell=1+\log L$. For each prescribed $P$ the following estimates hold except on probability $C_P L^{-P}$ with fixed powers of $\ell$ independent of $s$.

1. The motion of the full optimizing path through the slab from its entrance $y$ and the absolute cost on it are at most $\ell^m w(s)$ and $\ell^m q(s)$ respectively.
2. We have $|Z_0-M|\le \ell^B q(s)$ and $A(y)+C(y)\le M+\ell^B q(s)$.
3. The latter sublevel set can be covered by at most $\ell^J$ squares of side $w(s)$ selected using only the exterior. Here $B$ can be increased before choosing $J$.

In particular $\|Z_0-M\|_p\le C_{a,p}q(s)$ for every fixed finite $p\ge1$. Uniformly for such slabs,
$$
 c_a q(s)^2\le\mathbb P(S_D^Z\text{ hits the slab})\le C_a q(s)^2 .
\tag{21}
$$

**Proof.** The inputs beyond (1) are Track 177 §5, specifically properties 1 and 3 of §5.2 with the failure bound proved by (13) there, and Theorem 5.1, estimate (10), as well as *Midpoints* §2 on motion, correction and fast trips. Recall the content of those properties. For an arm from a unit compact spatial patch to a fixed point at unit depth, with arbitrary independent continuous starting price, the motion and absolute cost through depth $h$ on winning arms cost at most powers of $\ell$ in $w(h),q(h)$ units. Starts within $\ell^B q(h)$ of the optimum on that patch need only a power of $\ell$ many $w(h)$ tiles. The latter proof allows any larger fixed $B$ by increasing the mesoscopic depth exponent and the tile count exponent. The failure probability can be taken $O(L^{-P})$ for each fixed $P$. Equivalently one can increase $L$ to a sufficiently large fixed power.

Here are details on applying those estimates. Quadratic coercivity with the logarithmic correction localizes the whole shortened sublevel set and the relevant full positions in a ball of radius $\ell^{C}$ with the required probability. In the sublevel test the tolerance is bounded by a fixed power of $\ell$. Cover by unit patches in the units of the arm. Translate and shear each deterministic patch to have bounded starting positions and terminal point zero. The deterministic linear price change is absorbed into the independent price. Its slope is at most a power of $\ell$, so restoring it in the motion, increment and cost bounds costs only powers of $\ell$ by $s\le Cw(s)$ and $w(s)\le C q(s)$. The durations of the arms are in $[a,1]$ and the unit changes are uniformly bounded. All union bounds use only powers of $\ell$. For 1 use the arm from the entrance through the rest of the full trip with price $A$. For 3 use the shortened trip with arm $C$ and price $A$ when $s$ fits within that arm. Longer $s$ need only the ball bound. A global candidate in a patch is within the same tolerance of the patch minimum.

At a shortened winner, inserting a zero-displacement step gives $Z_0\le M+\ell^{C} q(s)$ by independence and the correction bound. At the full exit $z$ the arm $C$ has won against the price through the entire left piece up to that exit. Its upper increment to $y$ is at most $\ell^{C}q(s)$ by (10) of Track 177. Indeed use depth $s\ell^{C'}$ large enough to cover the displacement in 1 by (1). If the depth exceeds the available duration, $q(s)^{-1}$ costs at most a power of $\ell$ and the ordinary field bound suffices. This gives 2 since $M\le A(y)+C(y)$. The exponents for 1 and 2 can be chosen before the ball for the enlarged sublevel set in 3.

For (21) the squared norm off the exterior is at most $\mathbb E|Z_0-M|^2$. Conversely keep the full optimizer's two slab endpoints and redraw the slab. With probability at least $1/2$ the old motion and absolute cost are bounded by a fixed constant in their units by 1. Conditional on the old field the new connection is the chord kinetic term plus an independent axial cost by affine invariance. The fast trips estimate gives a uniformly positive probability of an improvement by at least $q(s)$. Apply the half mean squared change identity. $\square$

### Theorem 7. A common upper bound for moving pattern probabilities

Take a fixed interval of length comparable to $r$, contained in $[a,1-a]$. Inside it observe a fixed number $d$ of ordered windows, each of fixed length comparable to $r$. Their starts vary in units of $r$ in a fixed closed box $B$ of positive side lengths, with every intervening gap and the two outside gaps comparable to $r$ on a slightly larger box. Denote the parameters by $\theta$. In each window put any finite interval partition fixed in relative coordinates. Write $p_\theta(e)$ for the probability of the exact relative occupation pattern $e$ in these windows under the time spectrum, with the rest of the spectrum ignored. Omit the pattern empty in all windows.

For every fixed derivative order $k$,
$$
 \sum_{e\ne\varnothing}\sup_{\theta\in B}
       |\partial^\alpha p_\theta(e)|\le C_{k,B,a} q(r)^2
                  \qquad (|\alpha|\le k).
\tag{22}
$$
In particular all the distributions on nonempty patterns have a common majorant of mass $O(q(r)^2)$, with no dependence on the number, lengths or positions of the subintervals of the partitions. The constants also depend on the fixed comparability bounds. Full boxes can be replaced by finitely many uniformly buffered boxes.

**Proof.** The smoothness input is Track 176 Theorem 15, equivalently the duration argument of Track 177 §8. The unrestricted cost array on two endpoint balls in a common ball of radius $(1+\log L)^H$ in current units has a law smooth in duration on compact positive ranges. Each fixed derivative in variation costs $C_{\epsilon,k,H}L^\epsilon$ for any $\epsilon>0$. We also use independence of actions confined to positively separated closed spatial regions and the motion estimates of *Midpoints* §2.

Condition on all pieces other than the windows. The pattern weights averaged over that conditioning are squared orthogonal component norms in the product of all observed sublayers. Indeed resolving the unobserved pieces and summing over their labels gives exactly this by Parseval. In particular we keep the hidden randomness in the squared norm. We can subtract $M$ of Lemma 6 for the entire containing interval since this changes only the omitted pattern. Write $Y=Z_0-M$. The observed noises in relative coordinates have fixed product law.

We construct approximations $p^L_\theta$ on the larger box with
$$
\begin{split}
 \sup_\theta\|p_\theta-p^L_\theta\|_{\ell^1}&\le C_P q(r)^2 L^{-P},\\
 \sup_\theta\|\partial^\alpha p^L_\theta\|_{\ell^1}
                 &\le C_{\alpha,\epsilon,P} q(r)^2 L^\epsilon .
\end{split}
\tag{23}
$$
Choose a large fixed failure exponent in Lemma 6. Truncate the exterior list of squares to its bound, using an empty list on overflow. Enlarge each square by $\ell^{C}w(r)$, enough for the cut positions of the full optimizer on the good event. Minimize over trials with all nodes including the entrance and exit in the **same** enlarged square, taking the best over the list. Use the actual observed layers and the hidden gap arrays. Subtract $M$, clip at $\pm \ell^{C'}q(r)$ and use zero for an empty list. With the original arrays this agrees with $Y$ except on the specified small probability, since each trial is legitimate. All powers can be increased by fixed amounts to allow the comparability of lengths.

We explain why many distant squares cause no aperture loss in differentiating the hidden laws. For each square choose a further closed enlargement by a larger logarithmic multiple of $w(r)$. With the required probability every optimizing hidden connection within the first enlargement stays in the second, simultaneously over its two endpoints. This is the ordinary motion bound in units of $r$ about a center selected independently of the entire containing interval. Take connected components of the union of the second enlargements. There are at most a power of $\ell$ of them, each lying in a ball of radius a power of $\ell$ in $r$ units, and different components have positive separation. For each hidden gap replace the arrays on the different components by independent unrestricted arrays, one per component. Use the same array throughout each component. To justify the replacement, first restrict the connections for each square to its second enlargement. Their joint laws then agree in the two experiments by confinement independence conditional on the exterior. Removing confinement in each experiment changes the needed entries only on the small failure event already bounded. All these comparisons are independent of the observed noises given the exterior. For example one can couple the restricted costs on countable dense endpoint lists first, then use agreement on the good events and continuity of unrestricted costs. Thus the comparison also holds when the same observed noises are used in two evaluations.

To see the first bound of (23), use
$$
 \sum_e\big|\|P_eY\|_2^2-\|P_e\widetilde Y\|_2^2\big|
 \le(\|Y\|_2+\|\widetilde Y\|_2)\|Y-\widetilde Y\|_2
$$
on the coupled space, with $P_e$ the observed projections. Lemma 6 gives arbitrary fixed moments in cost units. Clipping and Cauchy–Schwarz on the failures give the claimed precision after increasing the failure exponent. For the second bound, given the exterior and replacement arrays the vector of weights has $\ell^1$ norm at most $\ell^{2C'}q(r)^2$ by clipping. Its defining map is independent of the gap durations, which enter only through the laws of those arrays. Differentiate their product using the duration input in units of $r$. Only a bounded number of factors are differentiated in each term and the number of terms is polynomial in $\ell$ at fixed order. This proves (23).

Finally take $L=2^j$. The differences of successive approximations have supremum norm in $\ell^1$ at most $C q(r)^2 L^{-P}$ and derivatives through any given finite order bounded by $C q(r)^2 L$ on the larger box. For each order $m$ needed, ordinary finite differences of step $L^{-2}$ bound its derivatives on $B$ by
$C q(r)^2(L^{2m-P}+L^{-1})$ using also order $m+1$ for the error. Take $P>2(k+d)+2$. Summing gives continuous $\ell^1$ derivatives through order $k+d$ bounded by $C q(r)^2$. Apply the one-dimensional fundamental theorem of calculus successively in each variable, bounding each coordinate supremum by a constant times integrals of absolute values of its derivatives with at most one extra derivative in each variable. Sum over coordinates to get (22). $\square$


## 5. Hitting a prescribed compact set

A single application of the moment estimate in *Spectrum* gives order $1+\eta$, potentially well below two. We can discard a controlled part of the occupied cells to obtain a two-point bound with only a logarithmic loss. The key issue is to retain mass at **each prescribed site**.

### Lemma 8. Retained cell masses

Fix $0<a<1/4$. For each sufficiently fine dyadic $h$ there are random weights $X_i\in[0,1]$ supported on the occupied $h$-cells of $S_D^Z$, with the following estimates for cells with centers $x_i,x_j\in[a,1-a]$. Put $s=|x_i-x_j|\vee h$. Then, with constants uniform in $D$,
$$
 \mathbb E X_i\ge c_a q(h)^2,\qquad
 \mathbb E X_i X_j\le C_a q(h)^4
             \frac{(1+|\log s|)^B}{q(s)^2}.
\tag{24}
$$

**Proof.** Write $M_h$ for the measure putting mass $b(h)$ at each occupied cell center. Choose a fixed small dyadic $r_0\ll a$. Keep an occupied $i$ if at every dyadic $r=2^{-n}\in[h,r_0]$,
$$
 M_h([x_i-2r,x_i+2r])\le A (1+n)^\gamma b(r).
\tag{25}
$$
Use the indicator of retention for $X_i$. We first bound the probability of removal at one site, at one scale, writing $H=A(1+n)^\gamma$.

Take a window of fixed dyadic length $l$ comparable to $a$ with $l>32r_0$ and allow the site to be any cell in its middle half. These starts lie in a fixed buffered range of translations within $[a/2,1-a/2]$, depending on the site. Partition the window into $h$-cells. Let $p_\theta(e)$ be its relative pattern law and $\bar p$ the average on a slightly enlarged translation range. Include the empty pattern when convenient, with all mass functionals there zero. If $U(e)$ is the total $M_h$ in the window and $V(e)$ the sum of removed masses for the middle half at this one scale, then
$$
 0\le V\le U,\qquad \sum_e\bar p(e)U(e)^{1+\eta}\le C,\qquad
 \sum_e\bar p(e)V(e)\le C H^{-\eta}.
\tag{26}
$$
These are the bounds of Lemma 4 and its proof including the moment at unit scale. For a nonaligned translation the relative cells in the window intersect at most two ordinary cells each and vice versa, almost surely ignoring deterministic boundaries. Assign each occupied relative cell to an intersecting occupied ordinary one. All the centers in a failing neighborhood are charged within distance $4r$ of the assigned center and the multiplicity is at most two. This proves (26) with uniform constants.

For one choice of $0<\lambda<1$ arbitrarily close to one, Theorem 7 gives
$$
 p^*(e)=\sup_\theta p_\theta(e)
       \le C\bar p(e)^\lambda Q(e)^{1-\lambda},
             \qquad \sum_{e\ne\varnothing} Q(e)\le C .
\tag{27}
$$
Indeed use $Q(e)$ equal to $\bar p(e)$ plus the supremum of the absolute $k$th derivative on the enlarged range. Taylor approximation on a subinterval of length $t$ gives the bound $C_k(\bar p(e)/t+t^k Q(e))$ by the polynomial norm inequality on a unit interval. Optimize with $t$ a small constant times $(\bar p(e)/Q(e))^{1/(k+1)}$ to get $\lambda=k/(k+1)$. Choose $1/\lambda<1+\eta$. Hölder and (26) give
$$
 \sum_e p^*(e)V(e)
 \le C\left(\sum_e\bar p(e)V(e)^{1/\lambda}\right)^\lambda
 \le C H^{-c}
\tag{28}
$$
for a fixed $c>0$, by interpolation between the two moments in (26).

For each relative index in the middle half put the window so that this index is the given absolute cell $i$. Its removal test is entirely observable in that window. Average the removal probability over these indices, replacing the probabilities of the nonempty patterns by $p^*$. Their summed removal counts are $V/b(h)$. Thus
$$
 \mathbb P(i\text{ occupied and fails at }r)
 \le C_a\frac{h}{b(h)} H^{-c}=C_a q(h)^2 H^{-c}.
$$
Choose $\gamma c>1$ and then $A$ large. Sum over $n$ and use (21). This proves the first bound of (24).

For the second, if $|x_i-x_j|\le 32h$ use (21) and (1). Otherwise take $r\le r_0$ dyadic comparable to $\min(s/8,r_0)$ and use two windows of length $r$, each with one of the specified cells anywhere in it. We may assume $h\ll r_0$, and choose $r\ge h$. The windows move independently in a fixed containing interval with gaps and end buffers bounded below by a fixed multiple of $r$, and above by $C_a r$. Use $[a/2,1-a/2]$ for the permitted region. The majorant in (22) has mass at most $C_a q(r)^2$. When both cells are retained, both window totals are at most $H b(r)$ by (25). Average over the $(r/h)^2$ possible pairs of relative indices under the common majorant. In each pattern satisfying the two caps, at most $(H b(r)/b(h))^2$ pairs are occupied. This gives
$$
 \mathbb E X_i X_j\le C_a q(r)^2
            \left(\frac{h H b(r)}{r b(h)}\right)^2
      = C_a H^2 q(h)^4/q(r)^2 .
$$
Use (1) to replace $r$ by $s$ and enlarge $B$. $\square$

### Theorem 9. Capacity lower bound at a fixed location

There is a finite $B$ such that, for every compact $K\subset[a,1-a]$ and probability measure $\mu$ on $K$,
$$
 \mathbb P(S_D^Z\cap K\ne\varnothing)
 \ \ge\ c_a\left(
  \iint\frac{(1+|\log |x-y||)^B}{q_D(|x-y|)^2}
                         \,d\mu(x)d\mu(y)\right)^{-1}.
\tag{29}
$$
The diagonal kernel is infinite. In the other direction the probability is bounded by $C_a$ times the infimum of $\sum_i q_D(|I_i|)^2$ over covers of $K$ by sufficiently small intervals.

**Proof.** Use $\sum_i X_i\mu(i)/q(h)^2$ on the $h$-mesh with slightly smaller interior parameter. Its expectation is bounded below. Its second moment is bounded by a constant times the displayed energy by (24), since $|x-y|\le 2s$ for points of the two cells and (1) controls the kernel. Cauchy–Schwarz bounds the probability that a cell containing a point of $K$ is occupied. Such an event forces distance at most $h$ between the compact sets. Send $h$ to zero. The upper bound follows from (21) and a union bound. $\square$

**Consequences.** If $q_D(r)=r^{\chi+o(1)}$, every prescribed compact set of dimension greater than $2\chi$ in the interior is hit with positive probability, by Frostman's lemma. Every compact set of smaller dimension is missed. At $q_D(r)\asymp r^\chi$, deterministic Ahlfors $2\chi$-regular sets are missed by §3. These conclusions require no randomization of the position or size of the target. The positive assertions use the unit cost. For general observations one can choose an observation supported outside the target, so that qualification matters.


## 6. Consequences for the actual indices

### Theorem 10. Simultaneous scales for two fixed clocks

Take the unit point costs of $D,E$ and any fixed $u,v$ with $v\ne0$ for which the two open time intervals overlap. Put
$$
 d_*=\liminf_{r\downarrow0}\frac{\log(b_D(r)b_E(r)/r)}{\log r}.
\tag{30}
$$
If $d_*>0$ the two spectra meet with positive probability. In fact the essential supremum of the Hausdorff dimension of $S\cap(u+vT)$ equals $d_*$, and this dimension is attained with positive probability. If $d_*<0$ they miss. At $d_*=0$ Theorem 5 applies whenever (10) holds. A sufficient condition for positive probability, including slowly varying cases, is
$$
 \sum_{n\ge1}\frac{(1+n)^{B'}}{2^n q_D(2^{-n})^2 q_E(2^{-n})^2}<\infty
\tag{31}
$$
for a fixed finite $B'$. Only the same scales in the two laws are compared in these tests.

**Proof.** On a compact interval $I$ of positive length in the overlap, let $X_h$ denote the cell indicator in Lemma 8 extended as a step function and use a prime for the independent sample in law $E$. Use the measures
$$
 d\nu_h(t)=
 \frac{X_h(t)X'_h((t-u)/v)}{q_D(h)^2 q_E(h)^2}\,dt,\qquad t\in I .
$$
Their mean total mass is bounded below. By (24) and (1) the expected $p$-energy for $0\le p<1$, with $p=0$ meaning the squared mass, is bounded by
$$
 C\int_0^1\frac{s^{-p}(1+|\log s|)^{B'}}{q_D(s)^2q_E(s)^2}\,ds .
\tag{32}
$$
Indeed in both factors the cell separation with cutoff $h$ is at least a constant times the actual distance in $I$. Enlarge the constants for the fixed change of clock. The integral is finite at zero order by (31), and for all $0\le p<d_*$ if $d_*>0$, by dyadic summation.

For clarity, take any countable sequence $p_j\uparrow d_*$ from below when $d_*>0$. With probability bounded below independently of $h$, the mass lies in some fixed $[c,C]$ by the second moment bound and the $p_j$-energies are bounded by deterministic $C_j$ simultaneously, by summable choices of exceptional probabilities. With positive probability this occurs infinitely often. On each such outcome take a weak limit along good meshes. It is supported on the intersection by compactness, has positive mass and finite energies at all $p_j$ by lower semicontinuity. The energy dimension bound follows by restricting to points with bounded potential at each order. For (31) alone use just the mass bounds.

Conversely the expected number of $h$-cells on $I$ meeting both sets is at most $C_I q_D(h)^2 q_E(h)^2/h$ by (21) and independence. This gives the Hausdorff upper bound by taking a subsequence realizing (30) and using Fatou on the covering costs at each larger rational dimension. A negative value gives absence directly. Exhaust the overlap and omit the deterministic endpoints. $\square$

### Corollary 11. The upper test with no auxiliary random parameters

Let $\pi(D)$ be the probability that two independent spectral samples for the **same unit trip law**, with clocks identical, have a common time. Then
$$
 \boxed{\quad\kappa_+<1/4
 \quad\Longleftrightarrow\quad\inf_{D\in\mathcal R}\pi(D)>0
 \quad\Longleftrightarrow\quad\forall D\in\mathcal R,\ \pi(D)>0.\quad}
\tag{33}
$$
In the forward direction there is even a positive lower bound over *all pairs* of laws with unit clocks.

**Proof.** Use $\rho<1/4$ in (1). The bound (32) at $p=0$ is uniform over the laws on the middle half, as is the first moment lower bound. Conversely the law selected in Corollary 2 satisfies (10) with itself. $\square$

The fixed-clock statistic has a decreasing sequence of ordinary finite partition approximations. For dyadic $h$ let $p_D(e)$ be the weight of the whole trip pattern $e$. Then
$$
 \pi(D)=\lim_{h\downarrow0}\sum_{e,f:\ e\cap f\ne\varnothing}p_D(e)p_D(f).
\tag{34}
$$
The limit follows from nestedness, compactness and avoidance of deterministic mesh endpoints. At each fixed mesh the weights can equivalently be obtained by inclusion and exclusion from covariances of two trip costs sharing specified layers. Thus (33) is a uniform lower bound question for a concrete experiment involving only copies of the original point cost.

### Corollary 12. One deterministic target for each strict bound

There exist two explicit compact subsets $K_-,K_+$ of the middle half, independent of all laws and constants in the estimates, with dimensions $2/5,1/2$ respectively, such that
$$
\begin{aligned}
 \kappa_->1/5&\quad\Longleftrightarrow\quad
  \forall D\in\mathcal R,\ \mathbb P(S_D^Z\cap K_-\ne\varnothing)=0,\\
 \kappa_+<1/4&\quad\Longleftrightarrow\quad
  \forall D\in\mathcal R,\ \mathbb P(S_D^Z\cap K_+\ne\varnothing)>0 .
\end{aligned}
\tag{35}
$$
Here $K_+$ can be the ordinary base-four Cantor set using digits 0 and 3, transported to the middle half. For $K_-$ take binary expansions with the first $n$ positions containing
$$
 m(n)=\min(n,\lfloor 2n/5+\sqrt n\rfloor)
$$
free digits and all other digits fixed to zero, then transport to the middle half. This sequence starts at zero and increases by zero or one at each step. The extra free digits are important for the strict inequality.

**Proof.** At level $n$ the second construction has a cover by $2^{m(n)}$ intervals of length $2^{-n-1}$, and the independent fair digits measure gives every interval of that length mass at most $3\cdot 2^{-m(n)}$. This proves its dimension statement and the analogous argument gives Ahlfors regularity for $K_+$. If $\kappa_->1/5$, take $\sigma>1/5$ in (1) and apply the upper bound of Theorem 9 to the covers. Otherwise some law satisfies $q_D(2^{-n})\ge2^{-n/5}$ for all $n$, by reversing the finite-cover argument in Corollary 2 and using $D^-$. The fair digits measure has finite energy in (29) since the dyadic series is bounded by $C\sum_n (1+n)^B 2^{-\sqrt n}$. For the second equivalence use (29) with $\rho<1/4$ in the good case, and the Ahlfors conclusion of §3 with the adverse law in Corollary 2 otherwise. $\square$


## 7. Conditional expectations on overlapping open sets commute

This section gives a separate structural result for the line reconstruction problem at $1/5$. In *Traces* §2 the authors explicitly refrain from multiplying overlapping region projections on the assumption that they commute. One can prove the requisite identity by moving **two separate boundaries** inside regions where there is room to do so. In this argument $w(h)^2/h=q(h)\to0$ suffices. There is no inequality at $1/5$ needed to construct the projections.

Let $\mathcal X=[0,1]\times\mathbb R^2$. For open $U$ in the relative topology let $\mathcal A_U$ denote the observations of actions in $U$, using compactly contained tubes as in *Traces* §2. Let $P_U$ denote conditional expectation onto those observations. In particular $P_\varnothing$ takes expectation. Use the full probability space of the field with completed sigma fields. The following is the main assertion of this section.

### Theorem 13. Intersection identity

For **every** two deterministic open sets in space and time,
$$
             \boxed{\quad P_U P_V=P_V P_U=P_{U\cap V}.\quad}
\tag{36}
$$
In particular $\mathcal A_U$ and $\mathcal A_V$ are conditionally independent given $\mathcal A_{U\cap V}$, and their intersection modulo null sets is exactly $\mathcal A_{U\cap V}$.

We need two approximation details for the proof. In this section $h=2^{-n}$, $l=1+n$, and each occurrence of $l^C$ denotes a fixed polynomial bound, allowing different exponents. A high probability bound here means failure $O(h^P)$ for a prescribed fixed large $P$. Constants may depend on the fixed observations. Use the action encoding, compactness and independent layer factorization from *Braids* §3 and *Traces* §2, the simultaneous motion, correction and Hölder bounds of *Midpoints* §2, and the packing estimate of Track 177 §5.2 used in Lemma 6.

### Lemma 14. Local point costs suffice with a buffer

There is a dense linear class of bounded tests $F$ in $L^2(\mathcal A_U)$ with approximations $F_h$ converging in $L^2$ and bounded uniformly in $h$, having the following form. Fix a compact $K_F\subset U$. Each approximation is a bounded function of at most $l^C$ prescribed unrestricted point costs on dyadic intervals of a common length $\delta\asymp l^{-A}$, with endpoints within $C\sqrt\delta$ of each other and within $o(1)$ in space and time of $K_F$. The fixed exponent $A$ can be taken as large as desired. For every fixed buffer width $\epsilon>0$, taking $A$ large enough, all these geodesics lie in the $\epsilon$-neighborhood of $K_F$ with high probability.

**Proof.** Use the closed action sublevels on compact path families in compact tubes in $U$. Hitting a compact subfamily $\mathcal K$ at level $c$ means
$$
          \inf_{X\in\mathcal K}\mathcal L(X)\le c ,
$$
where $\mathcal L$ is the action. Take nonempty families with fixed bounds on position and square-root modulus and fixed dyadic terminal times. Such minima, with infinity allowed, generate the action data by the compact-set encoding. Bounded continuous functions of finitely many of the minima, continuous also at positive infinity, span a dense class by ordinary measure approximation. For a finite list take $K_F$ the union of the compact tubes. Finite linear combinations can likewise be treated together.

Replace action by the sum of the point costs on the $\delta$-partition. These continuous path functionals increase along dyadic refinement to the action by composition and continuity at positive durations. On the compact family their minima converge to the minimum of the limit by the nested compact sublevel test. Round each node to a finite spatial grid of mesh $\delta^J$ in a fixed ball, minimizing over just the rounded lists that occur. This is a deterministic finite-set operation. The positive-duration Hölder estimate has a constant polynomial in $1/\delta$ times a finite random coefficient on this ball. Thus choosing $J$ sufficiently large makes the sum error tend to zero almost surely. The number of distinct point costs used is polynomial in $1/\delta$, irrespective of the number of admissible lists. This gives the claimed bounded approximations. The geodesic of any one such cost deviates from its chord by at most $l^{C_0} w(\delta)$ with the required probability, by the chord-frame estimate of *Midpoints*. The exponent $C_0$ can be chosen independently of $A,J$ since any fixed polynomial in $l$ is absorbed by one extra power of $h$ in the failure bound. Take $A$ large. $\square$

### Lemma 15. What one short layer needs

Fix $\epsilon>0$. For a test as in Lemma 14, each dyadic $h$-layer $I$ has a bounded approximation $F_{h,I}$ to $F_h$ equal to it except on probability $O(h^P)$, with the following property. For each fixed time exterior of $I$, it depends on the layer only through its action data in a union of at most $l^C$ open spatial balls of radii at most
$$
                         d_h=l^C w(h).
\tag{37}
$$
The balls are selected using only that exterior. Each ball times $I$ is within distance $2\epsilon$ of $K_F$. Bounds on the number, radii, location and absolute value of the test apply even on failures.

**Proof.** Treat a defining trip which contains $I$. All others are exterior by alignment. Work first with a single such trip. Orient it so the arm after $I$ is the longer exterior arm, of duration at least $\delta/3$ for small $h$. Time reversal here is the time reversal symmetry of the metric, or one may apply the two arm estimates in the reversed orientation. Call the exterior costs $A_0,C_0$, the longer one $C_0$. If $I$ starts the trip the entrance is fixed and only one center is needed.

Otherwise set $m=\min(A_0+C_0)$. For the actual entrance $y$ and exit $z$ in this orientation, with high probability,
$$
 |y-z|\le l^C w(h),\qquad A_0(y)+C_0(y)\le m+l^C q(h).
\tag{38}
$$
To check the first inequality and bound the whole motion on $I$, use the motion bound in trip units with parameter a fixed power of $1/h$. All unit changes at duration $\delta$ cost only polynomials in $l$ and the microscopic length in those units is $h/\delta$. The actual absolute step cost is at most $l^C q(h)$ by the correction bound and this motion estimate. Inserting a zero step at a shortened winner costs at most $l^C q(h)$ with high probability by independence. For the other comparison reconnect from $y$ to the point at depth $h$ on the continuing arm from $z$. The displacement is at most $l^C w(h)$ by full-trip motion on the next step too. This gives $C_0(y)-C_0(z)\le l^C q(h)$ and proves (38). In particular no end estimate on an arm of length much less than $\delta$ has been used.

Cover the set in (38) within a fixed bounded neighborhood of the tube by $w(h)$ squares. With high probability at most $l^{C'}$ squares are needed. Indeed use property 3 of Track 177 §5.2 on the longer arm with independent continuous price $A_0$ on each unit patch in its units. There are only polynomially many patches in $l$. A shear as in Lemma 6 absorbs the terminal displacement, and $q(h)$ in the original units is exactly the corresponding cost scale on the patch. Apply the estimate with $L$ a fixed power of $1/h$, choosing the tolerance exponent to include (38). All choices of squares are exterior measurable, for instance by enumerating the closed grid squares meeting the sublevel set in a compact ball and keeping the ones close to the tube at time $I$. Discard any squares too far to give the stated buffer. The good entrance remains by Lemma 14.

Enlarge these squares to open balls of radius $l^{C''}w(h)$ to contain the entire portion of the winning trip in $I$ with high probability. Use the best cost with the portion in $I$ confined to one such ball and with the true exterior prices. This recovers the unrestricted cost on success. Infima on inner closed balls and the action encoding give measurability. Use arbitrary defaults on empty or infinite results, truncate the lists on overflow, and apply the original bounded function. Take the union of the lists for all the defining trips. All failure probabilities still have the required order by first asking for a larger $P$. This argument works with no continuity modulus on the final bounded function, because the cost values on success are exact. $\square$


### Proof of Theorem 13

Fix tests $F,G$ from Lemma 14 for $U,V$. Choose $\epsilon$ small enough that the closed $10\epsilon$-neighborhoods of $K_F,K_G$ lie respectively in $U,V$. Use Lemmas 14 and 15 with these buffers and $P$ large, say $10$. Write $W=U\cap V$.

For each layer $I$ with midpoint $t_I$ let $f_I(x)$ and $g_I(x)$ be the distances from $(t_I,x)$ to $K_F$ and $K_G$ respectively. Both functions are 1-Lipschitz. Choose **independently**, also independently between layers, two thresholds $a_I,b_I$ uniformly in $[4\epsilon,6\epsilon]$. Put
$$
 C_I=\{x:f_I(x)<a_I,\ g_I(x)<b_I\}.
$$
For small $h$, $I\times\overline{C_I}\subset W$. Write $Q_I$ for observation of $C_I$ on this layer with the complete time exterior, and $Q=\prod_I Q_I$. For each realization this is an orthogonal projection with range in $L^2(\mathcal A_W)$ by factorization over the independent layers. We claim that
$$
                   \mathbb E_{\rm cuts}\langle F,(1-Q)G\rangle\longrightarrow0 .
\tag{39}
$$

Replace $F,G$ by $F_h,G_h$ with vanishing error by contraction. Telescope $1-Q$ in any fixed order into terms $(1-Q_I)\prod_{J<I} Q_J$. In the term at $I$ replace $F_h,G_h$ by $F_{h,I},G_{h,I}$. This costs $O(h^{P/2})$ per term by boundedness and Lemma 15. Condition on the cuts at all other layers. In the pairing use a pair of exterior samples coupled by the preceding projections. Explicitly sample them conditionally independently given the observed exterior data for $\prod_{J<I}Q_J$ on the exterior, keeping the fully observed coordinates equal. Then integrate the single-layer pairing
$$
              \langle F_{h,I}(\omega,\cdot),
                      (1-P_{C_I}^{I})G_{h,I}(\omega',\cdot)\rangle_I ,
\tag{40}
$$
where $P_{C_I}^{I}$ is observation in just the one layer. This formula follows by the conditional expectation identity or first on product functions. The exterior pair is independent of the current two thresholds.

Fix this pair. Group the balls in the $F$ list into clusters by joining balls whose closed enlargements by $d_h$ touch, and use the union of the original balls for each group. Distinct groups have positive separation. Their diameters are at most $D_h=l^{C_1}w(h)$ after increasing $C_1$. Do this separately for $G$. On all $F$ groups $f_I\le3\epsilon$, and on all $G$ groups $g_I\le3\epsilon$. Call the $F$ list bad if some group has $b_I$ between the minimum and maximum of $g_I$ on its closure, endpoints included. This has probability at most $C_\epsilon l^{C_2} w(h)$ by the diameter bound. The analogous bad event for $G$ uses $a_I$ and $f_I$. These two events are independent given the pair.

If the $F$ list is good, each group is either compactly contained up to closure in $C_I$, or is on the side $g_I>b_I$ with a positive margin. The latter groups together are positively separated from both $C_I$ and the entire $G$ list. Their data are independent of the joint data there by spatial independence. Thus averaging over these outside groups in $F_{h,I}$ gives both its projection onto the $C_I$ data and the same pairing against $G_{h,I}$ as before. This proves (40) is zero. If the $G$ list is good, self-adjointness gives the same conclusion. This is the step that avoids any assumption about the spatial support of a conditional expectation at a boundary.

Consequently only simultaneous bad lists contribute. The absolute pairing is uniformly bounded, so the sum of errors in (39), apart from the initial approximations, is bounded by
$$
           C h^{-1}\big(h^{P/2}+l^{C_3}w(h)^2\big)
           = C h^{P/2-1}+C l^{C_3} q(h)\ \longrightarrow\ 0 .
\tag{41}
$$
This proves (39).

For rigor in taking the dense-class limit, the operator $Q$ used here can depend on the pair of tests. For any $F\in L^2(\mathcal A_U)$ and $G\in L^2(\mathcal A_V)$ with $P_WG=0$, approximate the pair by those tests. For **every** corresponding choice of cuts $QG=0$, since its range is in the intersection region. The contraction bound therefore gives $\langle F,G\rangle=0$ on taking the approximation errors to zero in (39). Thus $P_U G=P_WG$ for all $G\in L^2(\mathcal A_V)$, by subtracting $P_WG$. This proves (36) and its adjoint. Testing products against bounded $\mathcal A_W$ variables gives conditional independence. $\square$


## 8. The full spectrum in space and time

### Theorem 16. Exact compact-set representation

There is a common projection-valued measure on compact subsets $\Gamma\subset\mathcal X$, allowing the empty set, with
$$
                 P_U={\bf1}_{\{\Gamma\subset U\}}
                       \qquad(U\text{ open}).
\tag{42}
$$
The equality denotes spectral multiplication. For a centered unit vector $F$ use $\mathbb P_F$ for the scalar probability obtained by taking the squared norm of the event projection on $F$. For every closed $K$,
$$
  \mathbb P_F(\Gamma\cap K\ne\varnothing)
       =\|F-P_{\mathcal X\setminus K}F\|_2^2 .
\tag{43}
$$
The projection of $\Gamma$ onto the time axis is the time spectrum. Almost surely under every such vector, all the spatial fibers
$$
                 \Gamma_t=\{x:(t,x)\in\Gamma\}
$$
have upper box dimension at most zero when nonempty. This last assertion is simultaneous in $t$.

**Proof.** First, $P_{U_j}\uparrow P_U$ strongly for increasing opens exhausting $U$. Each compact tube in the encoding of $U$ is eventually contained in $U_j$. Use the upward conditional expectation theorem. By (36) take the joint spectral resolution of the countable family of projections for finite unions of bounded relative rational open boxes, including the empty set, together with the identity. For example construct the scalar laws on binary sequences from the simultaneous finite projections and polarize. Almost surely the selected opens form an upward family in this lattice closed under intersections. Some bounded open is selected by exhaustion. For each selected nonempty open there is a selected one whose closure is compactly contained in it, again by exhaustion, simultaneously for the countable family.

Take $\Gamma$ the intersection of the closures of all selected bounded opens. It is compact, and contained in every selected open. If $\Gamma\subset U$ for a lattice open $U$, finitely many of the selected closures already have intersection contained in $U$ by compactness, starting with one bounded closure. Intersect their opens and use upward closure. This works also for $\Gamma=\varnothing$, which gives exactly $P_\varnothing$. These tests make the compact set measurable, since containment in open sets from this lattice generates the compact-set Borel sigma field. For an arbitrary open use an increasing exhaustion and compactness again. This proves (42) and (43).

For the time identification, observing away from a closed dyadic time interval is the ordinary observation of the time exterior. Indeed the action data extend to fixed endpoints by restriction and continuity on finite-action paths, and the fields on the exterior intervals are generated by their action data. Similarly a finite collection of prescribed time cuts is removable by composition. Consequently there are no prescribed times in the projection almost surely. The events of meeting dyadic layers are the ordinary occupation projections.

For the fiber bound first take a single fixed point cost on a dyadic time cell and center it. For each $I$ at mesh $h$ inside the trip, the proof of Lemma 15 gives an approximation by the exterior and at most $l^C$ balls of radius at most $l^C w(h)$ in $I$. Here there is no need to use Lemma 14. Use the fixed trip itself, a ball of radius $l^C$ for localization and all the patches needed to cover it. The failure bound is unchanged. For the unbounded cost clip the approximation at $l^{C'}$ using the stretched exponential tails, so the squared approximation error is $O(h^P)$ with $P$ as large as desired. The same proof works for bounded smooth functions of finitely many such costs. We use this dense class.

In (42) the event that the part of $\Gamma$ over $I$ fits in such a list of balls is a spectral event, allowing twice the radius and rational balls. Its projection contains the approximating vector in its range. Here is why the exterior-dependent choice of balls causes no problem. Enlarge to rational balls by a measurable countable choice and split the vector according to that choice. Each piece is measurable in the whole time exterior and the data of its fixed union of balls on $I$. These are precisely data in the open region obtained by removing $I$ times the closed complement of that union, up to the null time boundaries. One can recover the ball data up to the ends by inner time restrictions. Apply (42) and sum. Thus the spectral mass of failure, meaning the squared norm of the failure projection, is $O(h^P)$ per layer. Sum over layers and levels. Almost surely eventually all layers at each mesh pass. Since $w(2^{-n})$ decreases at least exponentially in $n$ up to a constant by (1), the polynomial lists give upper box dimension zero for every nonempty fiber. Indeed one can take $n$ proportional to the logarithm of the inverse desired radius. The probability-one conclusion about dimension extends to the whole Hilbert space by density. $\square$

In particular there is now a single classical random closed set for the simultaneous hitting tests. For example, if $K_1,K_2$ are two closed obstacles, the spectral mass of hitting their union is at most the sum of the two individual losses. Every closed countable union of removable closed sets is removable. The equivalence (43) also makes removability an almost sure avoidance question for any one probability formed by mixing the spectral probabilities of a countable dense family with positive weights. We use this convention below when saying a property holds for the whole spectral resolution.

### Lemma 17. Separation at a multiple time

If some fiber has at least $k$ distinct points, there are a dyadic time interval $I$ and $k$ bounded open spatial sets $U_j$ with positively separated closures, each a finite union of rational boxes, such that over $I$ the spectrum is contained in their union and the time projections from all $k$ parts have a common time in the interior of $I$. This holds up to a null event for the whole resolution.

On the spectral event of containment over $I$, any almost sure property of the $k$ time projections valid for all products of $k$ independent spectral samples in these regions holds also for the restricted resolution. Allow constant factors with empty spectrum.

**Proof.** Use Theorem 16. Choose rational grid lines avoiding the fiber in each spatial coordinate and separating the $k$ points. This is possible since the coordinate images are compact null sets. Cover the fiber inside the resulting open boxes by smaller boxes with gaps, grouping any extra boxes with one of the $k$. By compactness the containment persists in time near the chosen time. The countable dyadic boundaries are absent. This proves the first assertion.

For the second assertion, the projection of containment gives exactly the Hilbert space of the time exterior and the $k$ independent action data in the separated regions on $I$. Indeed a path confined to their union in that interval remains in a single component, and one can subdivide at the two ends of $I$. Tensor products of individual functions are total. On such a product the $k$ time projections have the independent product law. To check this, exclude any finite union of closed dyadic subintervals separately in each region and intersect with the containment projection. By (36) this observes exactly the corresponding independent time restrictions in those regions and the exterior. Squared norms factor. These events determine the joint trees. A null event on all product vectors has zero projection on their closed span. $\square$


## 9. The one-quarter question is a graph question

For $k\ge2$ write $B_k(\Gamma)=\{t:\#\Gamma_t\ge k\}$. This is a countable union of compact sets by imposing a positive minimum separation between the $k$ points. Put
$$
 \chi^+(D)=\limsup_{h\downarrow0}\log q_D(h)/\log h .
$$

### Theorem 18. Multiplicity of the full spectrum

For the common spectral resolution of a fixed law $D$ the following statements hold.

* If $\liminf_{h\downarrow0}q_D(h)^{2k}/h<\infty$, then $B_k$ is empty almost surely.
* If $d_k=1-2k\chi^+(D)>0$, then $\dim_{\rm H}B_k\le d_k$ almost surely, and equality has positive probability in the resolution. Here positive probability means a nonzero spectral projection, equivalently positive probability for some observation.
* At $d_k=0$ the dimension is at most zero if the set is nonempty.

In particular, at pure one-quarter scaling the **entire** spectrum, up to spectral null sets, is the graph of a continuous spatial function on its compact time projection. For $1/5<\chi^+(D)<1/4$ there are double times, of maximal Hausdorff dimension $1-4\chi^+(D)$, and almost surely no triple times.

**Proof.** We give the critical argument for $k$ copies first. For $k=2$ this is Theorem 5. For $k>2$ the same conclusion for a common time of independent spectra holds if
$$
                      q(h)^{2k}/h\le C_*
\tag{44}
$$
along a dyadic sequence. Here are the details needed in extending that proof. Use the same dense class as there. Localize the last $k-1$ factors to a common compact subinterval away from deterministic trip endpoints, and take $T$ to be the intersection of those restrictions. Exhausting such intervals loses no common point. For any one of these factors and each small cell in the localized range, the probability of occupation is at most $C_F q(h)^2$ by (21) in trip units, the Lipschitz bound and the half squared change formula. Thus
$$
 \mathbb E K_h(T)\le C h^{-1}q(h)^{2(k-1)} .
$$
A bad cell of $T$ in (9) is a bad cell for the first of those $k-1$ factors and occupied in every other factor. Independence and (9) therefore bound the expected number of bad cells by
$$
 C h^{-1}q(h)^{2(k-1)}
          (R^{1-2\sigma}/L)^\eta .
$$
The first spectrum is unchanged. The integrated product-cover bound, the short-piece error, the transfer error, the positive-density test and the bad-cell bound of §3 all use precisely these two count bounds multiplied by $h/b(h)$, which gives the common bounded factor in (44). In §3.4 translate only the first spectrum. This proves absence at the fixed common clock, followed by approximation in each factor.

Without (44) the expected common cell count in an interior interval avoiding defining endpoints is at most $C h^{-1}q(h)^{2k}$ for independent samples from the dense class. Along a subsequence realizing $\chi^+(D)$ this gives the dimension upper bound by the cover argument in Theorem 10. Approximation transfers the null events to arbitrary observations. Restricting to a fixed dyadic interval changes only constants by (1).

Apply Lemma 17 for the upper bounds and absence. Each separate spatial observation is an observable in the full time noise on $I$, so its time spectrum satisfies the bounds just proved. Take the countable union of the possible separated lists and dyadic intervals.

For attainment when $d_k>0$, first use $k$ independent copies of the unit axial cost on the middle half. Multiply the $k$ step functions of Lemma 8, dividing by $q(h)^{2k}$. The first moment is bounded below. In (32) the denominator becomes $q(s)^{2k}$ and the logarithmic power is multiplied by a fixed factor. This is finite for every $p<d_k$. The same weak-limit argument gives positive probability of dimension at least $d_k$ for the common times.

Approximate the axial cost by a trip confined to a large open ball, clipped at a large height in both directions, then centered and standardized. This converges in $L^2$ by eventual agreement for each realized geodesic, taking the clipping limit last. Thus the product of the time spectral laws changes arbitrarily little in variation. Translate $k$ copies of this bounded-region observation into disjoint balls at positive distances **in a single field** and take their product. By spatial independence this has variance one. The joint time projections from the separate balls have exactly the independent laws by Lemma 17, with the whole unit interval in place of $I$. Each common time gives at least $k$ different positions. This proves attainment. Finally a compact set with injective time projection is the graph of a continuous function by compactness and the Hausdorff property of the time axis. $\square$

### Corollary 19. A strict numerical test within a single field

For every integer $k\ge2$,
$$
 \boxed{\quad \kappa_+<\frac1{2k}
 \quad\Longleftrightarrow\quad
 \text{in every law of }\mathcal R,\ \{B_k\ne\varnothing\}
              \text{ has nonzero spectral projection} .\quad}
\tag{45}
$$
For $k=2$ the negation on the right is the existence of a law in which the full spectral resolution is concentrated on continuous graphs over compact time sets.

**Proof.** Use (1) with $\rho<1/(2k)$ for the forward implication. Otherwise the selection argument of Corollary 2 gives a law with $q(2^{-n})\le2^{-n/(2k)}$ at every $n$. Apply Theorem 18. $\square$

The full resolution is essential to this formulation. The proof of positivity produces a product of spatially separated observations. It gives no assertion about double times in the spectrum of one axial cost alone.


## 10. Spatial dimension and projection densities

Let $Y$ denote the spatial projection of the compact spectrum $\Gamma$. For a fixed orthogonal projection $\pi$ onto $m=1,2$ coordinates, set
$$
     d_{\rm sp}(D)=\liminf_{r\downarrow0}\frac{\log b(r)}{\log w(r)}
              =\frac{2(1-2\chi^+(D))}{1+\chi^+(D)} .
\tag{46}
$$
This lies strictly between zero and two. The time and space exponents use the same sequence of scales.

### Theorem 20. Dimension in space

For each fixed projection and **every** nonconstant square-integrable observation, use its centered standardized vector. Then almost surely
$$
             \dim_{\rm H}(\pi Y)=\min(m,d_{\rm sp}(D)).
\tag{47}
$$
For $m=1$ and $d_{\rm sp}(D)>1$, the projected set has positive length almost surely. More generally, suppose $\tau$ is a probability on a fixed compact subset of the line and
$$
 \sum_{n\ge1}(1+n)^C\,\frac{b(2^{-n})}{w(2^{-n})}\,
       \sup_x\tau([x-4w(2^{-n}),x+4w(2^{-n})])<\infty
\tag{48}
$$
for every fixed finite $C$. Then almost surely $\pi Y+\mathrm{supp}(\tau)$ supports a nonzero measure with square-integrable density. In the strict dimension case one may use a point mass for $\tau$.

**Proof of the upper bound.** Work on the dense class used in Theorem 16. The same proof there covers the spatial projection by at most
$$
               (1+n)^{C}K_{2^{-n}}
$$
balls of radius at most $(1+n)^C w(2^{-n})$, almost surely eventually. By (2), Markov and summability the count is eventually at most $(1+n)^{C+2}/b(2^{-n})$ after adjusting the exponent. Use a subsequence realizing (46). Transfer the null events by density. This also proves the full spatial upper bound for the upper box dimension using the limsup in place of the liminf.

**A time measure.** For the lower bound again fix one dense-class vector $F$. From the proof of Theorem B of *Spectrum* in the section on dimension, one can use a probability measure $\mu$ on the time spectrum $S$ satisfying
$$
              \mu(I)\le C(\omega)(1+n)^A b(r),
                    \qquad r=2^{-n},\quad I\in\mathcal I_r .
\tag{49}
$$
Here $A$ is fixed. To see the logarithmic form, the joint subsequential limit of the time tree and $M_h$ there has a diffuse nonzero mass almost surely by the noise theorem and the moment bound. The expectation of the sum of its $(1+\eta)$ powers at level $n$ is at most $C b(r)^\eta$ by lower semicontinuity. The expected sum of the masses of the cells heavier than $(1+n)^A b(r)$ is summable for $A\eta>1$. Almost every mass point eventually avoids all those cells. Restrict to a positive mass subset with a common starting level and normalize. One may keep the auxiliary randomness by drawing the limiting measure conditional on the time tree. All these operations use the time tree and independent uniforms only. In particular use the first starting level giving positive retained mass. No change of the spatial data enters that selection.

We localize $\mu$ to a closed interval with rational ends strictly inside the trip and away from the finite set of time endpoints of the defining costs, then renormalize where the restriction has positive mass. These countably many choices cover almost every outcome by diffuseness. Impose $C(\omega)\le L$ for the resulting bound (49), taking zero measure elsewhere, then exhaust in $L$. These restrictions depend only on time data and the auxiliary variables. Select $X(t)$ as the lexicographically first point of the compact fiber $\Gamma_t$ for $t\in S$. This is measurable by compact minimization, first minimizing the first coordinate and then the second. It respects translations of each fiber. Write $\lambda$ for the image of the resulting $\mu$ by $t\mapsto\pi X(t)$.

**The translation estimate.** At each sufficiently small dyadic $r$ consider $r$-intervals $I$ meeting the localized time interval. Set $\psi_I=1$ on $I$, zero outside it and its two neighbors, with linear ramps on the neighbors. Translate the field in space at time $t$ by $w(r)\psi_I(t)v$, where $v$ is in the projected subspace. By affine invariance on the pieces, addition of the kinetic correction, and independent layers this gives a measure-preserving invertible change. It transports open-region data by the same map of space and time, since the change of path action on each piece is a deterministic function of the path endpoints, as in *Holes*, the lemma on the cost of a translation. By (42) it transports the entire joint spectrum accordingly. Use the sign of the unitary so that, writing $F_{I,v}$ for the transformed vector, its spectral law is the image under adding $w(r)\psi_I(t)v$. The time tree and additional uniforms are fixed.

The lemma on the cost of a translation in *Holes* gives
$$
       \sum_I\int_{|v|\le2}\|\nabla_v F_{I,v}\|_2^2\,dv
                           \le C_F/b(r).
\tag{50}
$$
For clarity this holds in either parameter dimension. On each defining trip containing the ramps one differentiates the minimum minus the common quadratic, a concave function of the shift. The derivative in the new coordinates is up to sign $w(r)/r$ times the projected difference of path displacements on the two ramps. At each fixed shift its second moment summed over $I$ is bounded by $C_F q(r)^2/r$ by the averaged motion estimate of *Spectrum* in trip units. Trips disjoint from the ramps are unchanged. Apply the bounded gradient rule for cylinders. As in *Holes*, local absolute continuity on parameter lines and Fubini give the weak derivatives. By (2) and invariance of the time tree we also have
$$
       \sum_I\int_{|v|\le2}\|O_I F_{I,v}\|_2^2\,dv
                           \le C_F/b(r).
\tag{51}
$$

Here is the integration rule used with (50)–(51). Realize the joint projections by multiplication on a direct integral of Hilbert spaces, with base variable $\omega$ including the independent uniforms. This ordinary countable spectral theorem can also be implemented by decomposing the separable Hilbert space into orthogonal cyclic subspaces, representing each by scalar $L^2$ of its spectral measure, and taking a weighted sum of the finite base measures. Let $u_I(v,\omega)$ be the fiber value of $O_I F_{I,v}$. Then
$$
             \sum_I\int \|u_I(\cdot,\omega)\|_{H^1(B_2)}^2\,d\omega
                            \le C_F/b(r).
\tag{52}
$$
Indeed approximate the parameter function by smooth ones in the Hilbert-valued Sobolev norm and use Fubini. Here the base measure is that of the representation, with the vector weights written explicitly. Only ordinary Sobolev bounds for the scalar norm of a Hilbert-valued function are needed.

Group pairs $t,s$ of times with $4r\le |t-s|<8r$ by $t\in I$. Then $s$ is outside the ramps and in one of a bounded number of neighboring $r$-cells. Average over $|v|\le1$ using the transport rule above. In computing the expectation under $F$, evaluate under $F_{I,v}$ with the translation undone. The measure $\mu$ is unchanged as a function of the time tree and uniforms. The difference of positions in the kernel becomes
$$
                   \pi X(t)-\pi X(s)-w(r)v .
$$
The vector can be restricted by $O_I$ since $\mu$ is supported on $S$. For $0<p<m$ and any $z\in\mathbb R^m$,
$$
 \int_{|v|\le1}\frac{\|u_I(v,\omega)\|^2}{|z-w(r)v|^p}\,dv
             \le C_p w(r)^{-p}\|u_I(\cdot,\omega)\|_{H^1(B_2)}^2 .
\tag{53}
$$
For $m=1$ use the supremum bound. For $m=2$ choose $1<j<2/p$ and use Hölder with the embedding of $H^1$ on the disk into every finite $L^s$. The integral of $|z/w(r)-v|^{-pj}$ is bounded uniformly in the center. For each fixed $\omega$ the total pair mass being integrated is at most $C L^2(1+n)^{2A} b(r)^2$ by (49). Thus (52) bounds the expected contribution to the $p$-energy of $\lambda$ by
$$
                    C_{F,L,p}(1+n)^{2A} b(r) w(r)^{-p}.
\tag{54}
$$
This is summable for $p<d_{\rm sp}(D)$. Pairs at a fixed positive time separation have a finite bound by the same argument with a fixed sufficiently short ramp, using total mass one for the second time. The diagonal is null. Exhaust the localizations to prove (47).

**Density on the line.** Use instead the kernel of the squared $L^2$ norm of $\lambda*\tau$ smoothed by a uniform probability on $[-\delta,\delta]$. Before integration against the two copies of $\tau$ it is bounded by $C\delta^{-1}{\bf1}_{[-2\delta,2\delta]}$. In (53) use the supremum norm of the one-parameter Sobolev function. For $\delta\le w=w(r)$ the allowed $v$ have length at most $C\delta/w$, and for one fixed point of $\tau$ the other must lie in an interval of radius $3w$. This replaces $w^{-p}$ in (53) by
$$
                     C w^{-1}\sup_x\tau([x-4w,x+4w]).
$$
For $\delta>w$ the same estimate holds by covering an interval of length $O(\delta)$ with $O(\delta/w)$ intervals and using the factor $1/\delta$. Thus (48) bounds the expected squared norm uniformly in $\delta$. Fatou and weak compactness give an $L^2$ density almost surely on the nonzero restrictions. Their supports are in $\pi Y+\mathrm{supp}(\tau)$. Exhaust the choices and extend the support conclusion by spectral null sets to every observation. $\square$


## 11. A fixed spatial reconstruction test at each numerical threshold

Use one fixed unit normal $e$ and projected coordinate $\pi x=e\cdot x$. For compact $K\subset\mathbb R$ write $\mathcal O(K)=[0,1]\times\pi^{-1}K$ for a closed family of parallel lines. Removability means that the actions inside the open complement determine the whole field. Define
$$
 \mathcal L_D(K)=\int_{\mathbb R}
  \|Z-P_{\mathcal X\setminus\mathcal O(z+K)} Z\|_2^2\,dz .
$$
Here $Z$ is the centered axial cost as in §4. By (43) and Tonelli,
$$
                     \mathcal L_D(K)=\mathbb E_Z|\pi Y-K|.
\tag{55}
$$
Positive expectation implies nonremovability of $\mathcal O(K)$ itself by stationarity. To infer removability from a zero expected length for **every** vector, translate each bounded continuous cylinder by the negative offset instead of translating the obstacle. Its $L^2$ distance to the fixed observation space is continuous in the offset. Vanishing almost everywhere thus gives vanishing at zero, and such cylinders are total. In particular (47) for $m=2$ or its covering proof and (55) give removability whenever $d_{\rm sp}(D)+\overline{\dim}_{\rm B}K<1$.

Let $K^{(0)}$ be the set of numbers in $[0,1]$ formed by binary expansions with only the square-indexed digits free. Let $K^{(1/5)}$ be the corresponding set with only indices divisible by five free. These have box and Hausdorff dimensions zero and $1/5$ respectively. The second is Ahlfors $1/5$-regular, since the free digit counts at depth $j$ differ from $j/5$ by less than one. The uniform digits probability on the first gives an interval of length $2^{-j}$ mass at most $3\cdot 2^{-\lfloor\sqrt j\rfloor}$.

### Theorem 21. Strict lower and upper tests by parallel lines

In the given microscopic model,
$$
\begin{aligned}
 \kappa_->1/5
   &\ \Longleftrightarrow\
         \mathcal O(K^{(0)})\text{ is removable for every }D\\
   &\ \Longleftrightarrow\
         \mathcal L_D(K^{(0)})=0\text{ for every }D,\\[2mm]
 \kappa_+<1/4
   &\ \Longleftrightarrow\
         \mathcal O(K^{(1/5)})\text{ is nonremovable for every }D\\
   &\ \Longleftrightarrow\
         \mathcal L_D(K^{(1/5)})>0\text{ for every }D .
\end{aligned}
\tag{56}
$$
In each positive-loss direction below, the sum set in (55) has positive length almost surely for every nonconstant observation in the indicated law. The first obstacle has Hausdorff dimension one in space, the second $6/5$.

**Proof.** If $\kappa_->1/5$ then $d_{\rm sp}(D)<1$ uniformly, so the first obstacle is removable. If the bound fails use the adverse law of Corollary 12 with $q(h)\ge h^{1/5}$ on dyadic scales. Then
$$
                b(h)/w(h)=\sqrt h/q(h)^{5/2}\le1 .
$$
Take as $\tau$ the reflection of the digits law on $K^{(0)}$. The mass factor in (48) is at most $C\exp(-c\sqrt n)$ by (1). Thus (48) holds and (55) is positive. In particular even at exact fifth-power scaling, where a single line is removable by *Traces*, this fixed zero-dimensional set of offsets prevents reconstruction.

If $\kappa_+<1/4$, apply (48) with the reflected digits probability on $K^{(1/5)}$. The summand without the polynomial is bounded by
$$
           C b(h) w(h)^{-4/5}=C h^{3/5} q(h)^{-12/5},
$$
which decays geometrically by choosing $\rho<1/4$. If the bound fails take the adverse law from Corollary 2. At every dyadic length it satisfies $w(h)^{4/5}/b(h)\le1$. Use *Traces*, the theorem on regular obstacles with $m=1$, $p=1/5$, zero drift. This proves removability. The spatial dimensions follow by the elementary product cover and the product of digit measure with length on a segment. $\square$

The use of the critical theorem of *Traces* in the upper test has a short alternative proof with the full resolution. We give it next as a check on the joint construction.


## 12. Critical reconstruction without a marked first missing observation

The following version allows different global covering numbers and local covering exponents. For a compact $K\subset\mathbb R^m$ write $N_w(K)$ for its covering number by radius-$w$ balls. Assume, for some $p<m$,
$$
     N_w(K\cap B(x,Rw))\le C R^p
                  \qquad(R\ge1,\ w>0,\ x\in\mathbb R^m).
\tag{57}
$$
This includes Ahlfors regular sets, by disjoint packing. Let the removed locations at time $t$ satisfy $\pi x+u(t)\in K$, with $\pi$ an orthogonal projection in dimension $m=1,2$ and $|u(t)-u(s)|\le Cw(|t-s|)$.

### Theorem 22. A covering-number criterion

The moving obstacle is removable if
$$
     \liminf_{r\downarrow0}\frac{w(r)^m N_{w(r)}(K)}{b(r)}<\infty .
\tag{58}
$$
In particular this proves the critical implication used at the end of §11 without importing the reconstruction conclusion of *Traces*. The criterion uses the actual global covers along the sequence in (58). The exponent in (57) just needs to be strictly below $m$.

**Proof.** Use dyadic $r$ along the sequence by (1) and bounded Euclidean doubling. Use a dense vector $F$ as in Lemma 3. Restrict time first to a closed dyadic interval $J$ at positive distance from all defining time endpoints. Let $I$ range over dyadic subintervals of $J$ of length $r$, put $w=w(r)$ locally, and write $\Gamma[I]$ for the spatial projection over $I$.

We record two uniform estimates on these pieces, giving the details since powers of $\log(1/r)$ here would not suffice. For any fixed $j\ge1$,
$$
 \mathbb E_F N_w(\Gamma[I])^j\le C_{F,J,j} q(r)^2 .
\tag{59}
$$
Indeed, for each $L\ge2$ apply Lemma 6 in each trip to the step $I$. Except on probability $O(L^{-P})$, all the portions in $I$ lie in an exterior-selected list of at most $(1+\log L)^C$ open balls of radii $(1+\log L)^C w$, by enlarging the entrance list. Treat a trip disjoint from $I$ as exterior data. Subtract the cylinder evaluated at all the shortened costs, an exterior function. The residual has fourth moment at most $C q(r)^4$ by Lemma 6 and the Lipschitz bound. Approximate it by the same residual with all the crossings confined to the indicated balls, clipped at $(1+\log L)^{C'}q(r)$, with default zero. By Lemma 6 it agrees except on the stated failure event. The squared error is at most $C q(r)^2 L^{-P/3}$ by increasing fixed exponents as needed. As in Theorem 16, the approximant lies in the spectral subspace requiring $\Gamma[I]$ to be covered by at most $(1+\log L)^{C''}$ balls of radius $w$. The subtracted exterior function has empty restriction. This bounds the spectral tail above that count, and (21) with the Lipschitz rule bounds the nonempty probability. Sum the tails at $L=2^k$ to get (59).

Let $T_{I,v}$ shift the spatial fiber on $I$ alone by $wv$ with $|v|\le1/4$. For each cell,
$$
 \|(\mathbb P_F-(T_{I,v})_*\mathbb P_F)|_{O_I}\|_{\rm TV}
                  \le C_{F,J}|v|^c q(r)^2 .
\tag{60}
$$
This time use a **constant translation of one independent layer**, keeping the other layers unchanged. There are no ramps. On the compact spectrum this transformation acts as stated by (42), interpreted away from the two fixed endpoints, which are absent. Indeed first test containment on opens in the three open time pieces, then compose. For a defining cost the squared $L^2$ difference of the two evaluations is bounded by $C |v|^{2c}q(r)^2$. To check it, retain the two optimizing endpoints of the step and change the step cost at these endpoints. In units of $r$ this compares the sheet at a pair to its common translate by $v$. The Hölder estimate on a bounded ball gives the desired power, with a coefficient polynomial in the radius and the field constant. In choosing a center one uses the exterior lists in the proof of (59). Conditional on the exterior the correction and Hölder constants about every listed center are bounded by a power of $1+\log L$ except with probability $O(L^{-P})$, since the step is fresh. Thus for each $L$ the upper difference is at most $q(r)|v|^c(1+\log L)^C$ with that failure probability. Use the other marginal for the reverse inequality. Summing tails proves the $L^2$ bound. Apply the spectral restriction inequality (7) with the new joint resolution and $\|O_I F\|_2\le C q(r)$. This proves (60).

For the remainder of the proof put
$$
 A_I=\bigcup_{t\in I}\big(\pi\Gamma_t+u(t)-K\big),\qquad
 N(z)=\#\{t\in J:z\in \pi\Gamma_t+u(t)-K\},
$$
where empty fibers contribute nothing. Count **times** only, even when there are several witness pairs at the same time. Write $n_I$ for the count on $I$. These are measurable by compactness, testing time tuples at prescribed positive separation. With $k_I=N_w(\Gamma[I])$ the drift bound gives
$$
 \begin{split}
 N_w(A_I)&\le C k_I N_w(K),\\
 |A_I\cap B(z,Rw)|&\le C k_I R^p w^m,\qquad R\ge2 .
 \end{split}
\tag{61}
$$
For the second inequality each covering ball for $\Gamma[I]$ contributes within a fixed multiple of $w$ of one translate of $-K$. Use (57) there. By (58)–(59) the expected sum of the volumes of the $A_I$ is bounded. As the mesh is refined their multiplicities increase to $N(z)$ since fixed time endpoints are absent. Hence $M=\mathbb E_F\int N(z)\,dz<\infty$ and
$$
             \mathbb E_F\sum_I\int(n_I-{\bf1}_{A_I})\,dz\to0 .
\tag{61a}
$$

Suppose $M>0$ and use the measure of marks $\mathbb E_F\sum_I{\bf1}_{A_I}(z)\,dz$ as in (12). Its mass tends to $M$. Discard marks with $k_I>L_0$ at cost at most $C/L_0$ by (59) with $j=2$ and (61). Fix $L_0$ so this costs less than $M/8$. On the remaining marks use (60) to translate the piece by $\delta w e_j$ in projected coordinate $j$, using a lift of that coordinate and dyadic $\delta<1/4$. This carries $z$ to $z+\delta w e_j$ in $A_I'$ and preserves $k_I$. A marked event of mass $o(1)$ therefore costs at most $o(1)+C L_0\delta^c$ when tested on the translated marks. In fact its integrated test with the count cutoff is bounded by $C L_0 w^m N_w(K)$ and supported on occupation. Sum (60) and use (58). Choose $\delta$ so these errors over the $m$ directions together cost less than $M/8$.

Here are the final details of the differentiation argument in this dimension. Put $f(x)={\bf1}_{A_I}(z+wx)$. Except on marked mass at most $M/8$, $\int_{[-2,2]^m} f\ge c_0>0$ for fixed small $c_0$, since the cubes of side $w$ containing a failing mark each contribute at most $c_0 w^m$ and the first line of (61) bounds their number. Fix a large integer $R$. By Lebesgue differentiation $N(z+w\cdot)$ is arbitrarily close in $L^1([-3R,3R]^m)$ to the constant $N(z)$ outside marked mass $o(1)$, using $N$ as an integrable majorant for the number of marks. By (61a) and Fubini $n_I(z+w\cdot)$ is close to $f$ in the same sense. For each translated count use the transfer estimate at its new mark. The identity
$$
         N'(s)-N(s)=n_I(s-\delta w e_j)-n_I(s)
$$
then gives $f(\cdot-\delta e_j)-f$ arbitrarily close on $[-2R,2R]^m$ to a constant integer outside the listed exceptions. That integer is zero since the integral of the difference has magnitude at most $2\delta(4R)^{m-1}$. These comparisons are simultaneous in the $m$ directions with the stated total cost.

For each fixed $R$ take the $L^1$ errors below $c_0\delta/(100mR)$. Translate the initial cube by vectors in $(4\mathbb Z)^m$ of sup norm at most $R-2$. Each new cube still has integral at least $c_0/2$ by telescoping in the coordinate directions, as $4/\delta$ is integral. Thus at some marks with $k_I\le L_0$ we have volume at least $c_m c_0 R^m w^m$ in the ball of radius $2\sqrt m Rw$ around $z$. This contradicts (61) upon choosing $R$ large before taking $r$ small. Hence $M=0$.

Exhaust the times away from the finitely many endpoints. For almost every projected translate the spectral probability of intersection is zero. Use the same translation continuity argument as in §11 and then density to conclude removability at the fixed obstacle. $\square$


## 13. From the microscopic Gaussian spectrum to the full continuum spectrum

Weak convergence of functions of Gaussian variables can lose information about which part of the Gaussian field was observed. Here the joint resolution and small fibers control both sides of this convergence.

Rescale the **locations of white noise** by $(s,x)\mapsto(s/N,x/w_N)$, with $w_N=\sqrt{N a_N}$ in the notation of *Pulses*. For a centered, standardized microscopic observation $F_N$, define its Gaussian spectral sample $\Gamma^{(N)}$ as follows. In its Wiener chaos expansion with symmetric kernels $f_j$, give a configuration of $j$ points density $j!|f_j|^2$ in ordered coordinates, then forget the order and rescale the locations. The total mass is one by the Gaussian isometry. Equivalently containment in any open $U$ is projection onto observation of the white noise in $U$ in scaled coordinates. In fact splitting the isonormal Hilbert space into the two orthogonal location spaces, conditional expectation keeps exactly tensors all of whose coordinates are in $U$. This follows first for products of Hermite polynomials in a basis adapted to the splitting and then by density. The sample is finite, with no bound here on its cardinality. Work on the ambient space $\mathbb R\times\mathbb R^2$, even for trips in the unit time interval.

### Theorem 23. Convergence of random compact sets

Suppose $N\to\infty$ along a subsequence giving field law $D$. Take $F_N$ to be a bounded continuous function of finitely many scaled costs of fixed trips in $[0,1]$, centered and standardized separately at each $N$, with nonconstant limiting test $F$. One may also take the unit axial cost itself. Then
$$
                      \Gamma^{(N)}\ \Longrightarrow\ \Gamma_D^F
\tag{62}
$$
in the Hausdorff topology on nonempty compact sets of the ambient space. The same holds for the full compact spectra of any sequence of continuum laws $D_i\to D$ in $\mathcal R$. No coupling of the metrics along this sequence is assumed.

**Inputs.** In addition to Theorems 13 and 16 we use the elementary Gaussian expansion just described, the deterministic upper and positive lower metric bounds, compact support of the convolution, and field convergence and uniform integrability of the centered unit cost in *Pulses* A–B. For the continuum version use the local field estimates of Lemma 14.

### 13.1. Approximating a local vector

For open $U$ in ambient space, a bounded vector of the limiting data in $U$ can be approximated in $L^2$ to arbitrary precision by bounded continuous cylinder tests which, in the approximating models, are themselves within that precision in limiting superior $L^2$ of functions of the data in $U$. The latter means **white noise in $U$** in the microscopic case. For a centered vector the local approximations can be centered. All bounds on the vector can be preserved up to a fixed factor. Tests from any fixed finite list can be treated together.

Use the generating compact path tests in Lemma 14 and bounded continuous functions of their minima. At each fixed mesh the rounded minima are continuous functions of finitely many costs. The relevant paths are in a fixed compact subset of $U$. There is a fixed positive buffer. It suffices to show that in the approximating models the short point costs used on a sufficiently fine fixed mesh can all be replaced by costs confined within this buffer with arbitrarily small probability of disagreement. For varying continuum laws this follows from *Midpoints* §2 as in Lemma 14. For microscopic trips a direct check deals even with longitudinal backtracking.

In scaled coordinates write $p=(s,x)$, $p'=(s+\delta,y)$ with $|x-y|\le C\sqrt\delta$. For fixed mesh $\delta$ and $N$ sufficiently large, every microscopic minimizing path stays within $C_0\delta$ of $s$ longitudinally by the deterministic metric bounds and $w_N/N\to0$. Take $H>C_0+3$ and add $p_-=(s-H\delta,x)$ and $p_+=(s+(1+H)\delta,y)$. If there is a first exit $z$ at transverse distance $\epsilon$ from $x$, the triangle inequality and additivity along the optimizer imply
$$
 D^N(p,p')\ge
 D^N(p_-,z)+D^N(z,p_+)-D^N(p_-,p)-D^N(p',p_+).
\tag{63}
$$
All the linear centering terms cancel. Every duration on the right is between $\delta$ and $C_H\delta$, and all positions are in a fixed compact region. In the limit field the two positive kinetic terms together cost at least $c_H\epsilon^2/\delta$, the subtracted kinetic terms are zero, and the left kinetic term is bounded. The simultaneous correction bound of *Midpoints* §2 tends to zero on this range as $\delta\downarrow0$. At each fixed mesh existence of a witness to (63) in the indicated compact domains is a closed field test. Thus its probability in limiting superior tends to zero as the mesh tends to zero, simultaneously for all the finitely many connections of the mesh, by the **same** uniform limit-field bound. Take $\epsilon$ within the buffer. The convolution support has scaled diameter tending to zero, so the confined costs use only microscopic white noise inside $U$. This proves the claim. In this argument one first fixes the mesh, then takes the field limit. It does not estimate microscopic geodesics uniformly down to lattice scale.


### 13.2. A total set of tests for open events of compact sets

A basic open event in the Hausdorff topology has the form
$$
 E=\{\Gamma\subset U,\quad \Gamma\cap V_j\ne\varnothing,\ 1\le j\le k\},
\tag{64}
$$
with all sets open. On the nonempty part we can include one extra hit of the whole space. The range of its projection is spanned densely by finite sums of products of the following kind.

* On a finite dyadic partition use, in each time piece, one or more positively separated open regions within $U$. Different time pieces are independent. In a piece with no required hits the entire available part of $U$ may be used.
* Each factor is a bounded function of one region's action data. Designate, for every $j$, a region contained also in $V_j$ and require its factor to be centered. One region may serve several hits.

In these rules take the time pieces open at internal cuts. To prove totality consider a compact spectrum satisfying (64) and the almost sure conclusion of Theorem 16. Choose witnesses of the finitely many hits. For each distinct witness time put rational spatial boxes with gaps around groups of points of that fiber as in Lemma 17. The boxes can be made small enough and with suitable margins that their closures at that time are in $U$, and those containing the chosen points are inside all the required $V_j$ for those points. For a witness shared by several requirements use their intersection. One can first split distinct witnesses with different positions into separate boxes. Use compactness in time to keep this containment of the fiber and the required inclusions on a sufficiently short dyadic time piece. Use a common partition, separating distinct witness times. Away from the witness pieces just require containment in $U$, omitting the fixed time boundaries. All choices of the partition and boxes are countable.

For each choice the projection of containment in those regions is the tensor observation by (42), time factorization and spatial separation. Requiring a hit in each designated region removes the constant subspace on that factor by (36), since the remaining open pieces are separated there or belong to other time intervals. Thus bounded product vectors as described are total for that subevent. The countable union argument proves the assertion. Observing data up to a fixed time cut rather than strictly on its interior does not change this argument by the endpoint convention of Theorem 16. We can omit both endpoints of $[0,1]$ as well to have open sets in the ambient space.

### 13.3. The lower bound on every open event

For an arbitrary open event $\mathcal G$ of nonempty compact sets use a countable union of basic events inside it. In the limiting Hilbert space approximate $\mathbf1_{\mathcal G} F$ by a finite sum $H$ of the products of §13.2 for those basic events. Here $\mathbf1_{\mathcal G}$ denotes the spectral projection. Approximate each bounded factor by §13.1, with accuracy as small as desired. The continuous cylinders of the approximating models have joint scalar products and norms converging to the corresponding limiting ones by field convergence, also when paired with the unit cost by uniform integrability. This applies to finite sums of products, with the centering constants converging.

Replace each cylinder factor in the approximating model by its actual regional approximation, preserving the required centerings. The resulting $H_N$ is within arbitrarily small limiting superior $L^2$ error of the cylinder sum by the fixed bounds and finite list. Each product has spectral support inside its specified event by independence of its factors and containment. In the Gaussian case the coordinate sets are disjoint, and every centered factor requires a point in its own set. In the continuum case use (36) as above. Thus $H_N$ belongs to the range of the projection of $\mathcal G$. By the variational formula for a squared projection norm,
$$
 \liminf_N\mathbb P_{F_N}(\mathcal G)
       \ge\liminf_N\big(2\langle F_N,H_N\rangle-\|H_N\|_2^2\big)
       \ge 2\langle F,H\rangle-\|H\|_2^2-o(1),
$$
where the last error goes to zero with the factor approximation tolerances. Send those errors to zero and then approximate the whole projected vector. The lower bound on open events is the Portmanteau criterion for (62). $\square$

The result concerns the *set of locations* in a Gaussian chaos sample. Convergence neither bounds its microscopic multiplicities nor asserts convergence of counting measures. Both issues matter when comparing noise perturbations at shrinking thicknesses.


## 14. A fixed quantile of the microscopic spatial sample

It is possible to retain constant factors in the spatial scale comparison, including in the lower tail at any fixed confidence. This gives one scalar statistic of the original microscopic **Gaussian sample** for both indices. Only the unit trip is used. Write $Y^\epsilon$ for the open $\epsilon$-neighborhood in the plane of a compact spatial set $Y$, and $|Y^\epsilon|$ for its area.

### Theorem 24. Spatial covering at a prescribed scale

For every $0<\delta<1$ there are $0<c_\delta<C_\delta<\infty$ such that, uniformly over $D\in\mathcal R$ and all sufficiently small dyadic $h$,
$$
  \mathbb P_Z\left\{c_\delta\le b(h)N_{w(h)}(Y)\le C_\delta\right\}
                         \ge1-\delta .
\tag{65}
$$
In particular on the same event, up to changing constants,
$$
                c_\delta q(h)^3\le |Y^{w(h)}|\le C_\delta q(h)^3 .
\tag{66}
$$
The mean of this area is comparable to $q(h)^3$ as well, consistent with the singleton estimate of *Holes*. The lower probability estimate concerns the entire spatial sample at one resolution.

**Proof.** First (59) for the unit trip holds uniformly even at the ends. Orient each layer so the arm after it has length at least $(1-h)/2$. For the full motion estimate in Lemma 6 use the arm beginning at the entrance and extending to the terminal point with the preceding piece as independent price. Its length is at least $1/2$. For the exit increment and shortened packing use the arm after the step. The short exterior piece only supplies an independent price, and at zero duration the entrance is fixed. Localization of the shortened competitors in a ball of radius $(1+\log L)^C$ is uniform since the kinetic coefficient of a short arm increases and its correction is bounded uniformly by the global estimate in *Midpoints* §2. This gives the proof of (59) including endpoints. Summing with $j=1$ gives the upper estimate by Markov.

For the other direction, the uniform large-refresh assertion of *Spectrum* Theorem A gives
$$
      \lim_{\epsilon\downarrow0}\limsup_{h\downarrow0}\sup_D
                \mathbb P_Z\{b(h)K_h<\epsilon\}=0 .
\tag{67}
$$
Indeed use retention $\exp(-A b(h))$ and the Laplace transform there, first with large fixed $A$, then $\epsilon\le1/A$. Choose $c>0$ so $b(h)K_h\ge4c$ with probability at least $1-\delta/5$. Restrict to centers in $[a,1-a]$ with $a$ small. The expected discarded mass is $O(a+h)$ by (21) in its uniform endpoint version just proved. By taking $a$ small the loss exceeds $c$ with probability less than $\delta/5$.

For each remaining occupied cell select the first spectral time there and a spatial point of its fiber as in §10. Use mass $b(h)$ at this time. Keep a cell only if at every dyadic scale $R\ge h$ the total **original** mass of the $R$-cell containing it is at most
$$
                  A b(R)(R/h)^\nu .
\tag{68}
$$
Here $\nu>0$ is small and $A$ large. This filter uses time data only. The total expected mass lost is at most
$$
                 C A^{-\eta}\sum_{R\ge h}(h/R)^{\nu\eta}
$$
by the moment bound of Lemma 4. Thus the retained mass is at least $2c$ except on probability $3\delta/5$ with suitable choices.

Write $\zeta$ for these masses put at the selected spatial positions. We claim
$$
       \mathbb E_Z\iint {\bf1}_{|x-y|\le2w(h)}\,d\zeta(x)d\zeta(y)
                                     \le C_{a,A,\nu} b(h).
\tag{69}
$$
Pairs of selected times at distance below $8h$ cost at most $C b(h)$ in expectation since every cell contributes at most one point. Group more distant pairs by $4R\le |t-s|<8R$ for dyadic $R\ge h$, as in §10. In (53) use $m=2$, the kernel of order $p<2$ multiplied by $(2w(h))^p$, which majorizes the indicator. Equations (50)–(52) and (68) give at scale $R$ the upper bound
$$
       C A^2 b(R)(R/h)^{2\nu}(w(h)/w(R))^p .
$$
For scales too large to fit ramps inside the trip, use a fixed small scale comparable to $a$ to move the first point and keep the second fixed. The same bound up to $C_a$ follows since $R$ is then bounded below by a fixed multiple of $a$ and one can use (68) also at unit scale. Choose $p<2$ close enough to two, then $\nu>0$ small enough, so
$$
                   1-2\sigma+2\nu-p(1+\sigma)/2<0 .
$$
This is possible since the value at $p=2,\nu=0$ is $-3\sigma$. By (1) the sum is $O(b(h))$, proving (69).

On the event of sufficient mass and an upper bound $C_\delta b(h)$ on the close-pair integral, assign each selected point to one ball in any cover by $w(h)$ balls. The sum of squared assigned masses is at most that integral. Cauchy–Schwarz gives the lower bound in (65). Use Markov for (69) and the upper count, each with failure at most $\delta/5$. Finally $|Y^\epsilon|\asymp\epsilon^2 N_\epsilon(Y)$ by packing and covering, and $w(h)^2/b(h)=q(h)^3$. $\square$


### Theorem 25. Both original growth indices from the area quantile

Take the microscopic Gaussian spectral sample of the standardized axial cost at length $N$. Project its rescaled locations to the transverse plane and denote the resulting finite set by $Y_N$. Let
$$
      m_N(\epsilon)=\inf\{s:\mathbb P(|Y_N^\epsilon|\le s)\ge1/2\},
 \qquad
      M_{\rm lo}(\epsilon)=\liminf_{N\to\infty}m_N(\epsilon),\quad
      M_{\rm hi}(\epsilon)=\limsup_{N\to\infty}m_N(\epsilon).
$$
Define $a(k)=6k/(1+k)$. Both ordinary limits below exist.
$$
 \boxed{\quad
 \lim_{\epsilon\downarrow0}\frac{\log M_{\rm hi}(\epsilon)}{\log\epsilon}
       =a(\kappa_-),\qquad
 \lim_{\epsilon\downarrow0}\frac{\log M_{\rm lo}(\epsilon)}{\log\epsilon}
       =a(\kappa_+).\quad}
\tag{70}
$$
In particular
$$
\begin{aligned}
 \kappa_-=\kappa_+
    &\ \Longleftrightarrow\
 \liminf_{\epsilon\downarrow0}
   \frac{\log(M_{\rm hi}(\epsilon)/M_{\rm lo}(\epsilon))}
        {\log(1/\epsilon)}=0,\\
 \kappa_->1/5
    &\ \Longleftrightarrow\
      \liminf_{\epsilon\downarrow0}M_{\rm hi}(\epsilon)/\epsilon=0,\\
 \kappa_+<1/4
    &\ \Longleftrightarrow\
      \limsup_{\epsilon\downarrow0}M_{\rm lo}(\epsilon)/\epsilon^{6/5}
                                       =+\infty .
\end{aligned}
\tag{71}
$$
These are statements about fixed-width quantiles followed by the small-width limit. They use the actual standard deviation to set the transverse unit in each microscopic experiment.

**Proof.** For any law choose a dyadic $h=h_D(\epsilon)$ with $w_D(h)\asymp\epsilon$ by first passage. Adjacent scales compare uniformly by (1). By (66) and bounded Euclidean doubling, at widths $\epsilon/2,\epsilon,2\epsilon$ the limiting areas lie between $c q_D(h)^3$ and $C q_D(h)^3$ simultaneously with probability at least $9/10$, uniformly at small widths. Along every sequence converging to this field, Theorem 23 gives, eventually,
$$
            c q_D(h)^3\le m_N(\epsilon)\le C q_D(h)^3 .
\tag{72}
$$
For example couple the compact sets with almost sure Hausdorff convergence by the representation theorem on the Polish hyperspace. The $\epsilon$-neighborhood is eventually between the two limiting neighborhoods of widths $\epsilon/2$ and $2\epsilon$. Thus no continuity of quantiles or uniqueness of a median is assumed. The constants can be used uniformly although the starting $N$ can depend on the sequence and width.

Since $h=w_D(h)^2/q_D(h)$, (1) gives
$$
        c_\rho\epsilon^{a(\rho)}
           \le q_D(h)^3\le C_\sigma\epsilon^{a(\sigma)} .
$$
By subsequence compactness these give the outer bounds on both envelopes. For each of the two opposite bounds apply the finite-cover argument of Corollary 2 directly at the corresponding index. There is a law with $q_D(h)\ge h^{\kappa_-}$ at every dyadic length below one and another with $q_D(h)\le h^{\kappa_+}$ at all those lengths. Indeed a uniform strict choice of a favorable step for every law at the index itself contradicts the corresponding extremal exponent. Apply (72) along realizing microscopic sequences for these two laws to get
$$
         M_{\rm hi}(\epsilon)\ge c\epsilon^{a(\kappa_-)},
       \qquad M_{\rm lo}(\epsilon)\le C\epsilon^{a(\kappa_+)} .
\tag{73}
$$
Letting $\sigma,\rho$ approach the indices proves (70). Strict monotonicity of $a$ and (73) at equality give all three equivalences in (71). The proof works for any prescribed quantile strictly between zero and one by changing the confidence in (65). $\square$


## 15. Checking the dependencies and the two boundary arguments

### 15.1. A direct packing proof for Lemma 15

For (36), (42) and (62) the logarithms in Lemma 15 are logarithms of $1/h$. This permits the following shorter derivation of the only packing input there, avoiding the uniform-in-resolution recursion of Track 177. I include it so that these three conclusions can be used independently of the duration theorem and the winner estimates of Round 16. The argument follows the coloring and relative probability calculation in Track 177 §5.2.

Keep the notation in (38), writing the tolerance as $b_0=l^B q(h)$. The case of a prescribed entrance needs no packing. Otherwise choose $s=h l^a$ with $a$ a sufficiently large fixed number. This fits well inside the longer arm. Tile the required starting region by squares of side $w(s)$, allowing also the polynomially growing region in the proof of Theorem 16. Simultaneously for all such starts, every minimizing longer arm has motion through its first $s$ at most $l^M w(s)$ with high probability. Indeed apply *Midpoints* §2 in the longer arm's units. Endpoints are bounded by a polynomial in $l$ in those units and all tested lengths are at least a power of $h$. The exponent $M$ can be chosen independently of $a$ since $s\ge h$ and we may use the motion bound on all these lengths together. In addition every such arm has a bend on a fixed interior subinterval of that prefix in its own units, on a grid of $\lceil l^2\rceil$ steps, by the simultaneous bend lemma of *Midpoints* in “Detecting curvature of a path”. The aperture after changing units is at most a fixed power of $1/h$ and the bend failure is bounded by that power times a polynomial in $l$ times $\exp(-c l^2)$.

In each square minimize the joined cost restricted to starts in that square, with the longer arm's first $s$ confined to a concentric closed ball of radius $(l^M+10)w(s)$. The remainder supplies the endpoint price. On the preceding high probability event a square meeting the sublevel in (38) has confined minimum between $m$ and $m+b_0$, with a regular witness. In fact one may first take the unrestricted square minimum. The chosen minimizing arm stays inside with margin and has a bend. Color the squares with polynomially many colors in $l$ so the balls of a color have positive separation.

Condition on the exterior of the prefix. Within one color the values and regularity tests are independent. If at least $k+1$ squares meet the sublevel, there is a subset of $k$ regular values between $v$ and $v+b_0$, where $v$ is the minimum over the complement **in this color**. Choose them leaving a minimizing square out. For each fixed subset condition on the complement, then apply the relative discount lemma of *Midpoints* on that prefix. The fixed closed constraint on a starting point is allowed by its proof, since the triangular shift is interior and fixes both ends. Changing a duration $s$ to the symmetric interval of that lemma costs only constant factors in the units. The resulting bound is
$$
     \left(C\lceil l^2\rceil^{C} b_0/q(s)\right)^k
         \mathbb P(\text{these }k\text{ values all lie strictly below the complement})
$$
after integrating out the complement. This estimate is for the regular-value events before intersecting with any simultaneous motion event. By (1) choose $a$ so the base is at most $1/2$ and the smallness hypothesis of the relative discount lemma holds. The probabilities on the right sum to at most one over subsets of size $k$. Take $k=\lceil C_P l\rceil$ and sum over colors. Each surviving square requires at most $C l^{a(1+\rho)}$ squares of side $w(h)$. This proves the claimed polynomial bound with failure $O(h^P)$.

The stronger bounds (21), (22), (59), (60) and the uniform upper bound in (65) use the logarithm of a **tail parameter independent of the mesh**. The elementary argument of this subsection alone would leave a mesh logarithm there.

### 15.2. What the intersection identity allows at a boundary

For two open sets $U,V$, their data together generate the data in $U\cup V$. Subdivide any compact path in the union into sufficiently short pieces using its modulus and a Lebesgue number for the cover of its graph. The compact path encoding and action additivity give the assertion, including measurability by using countably many dyadic subdivisions and compact inner tubes. This observation is compatible with (36). In particular when the interiors are disjoint, the union data are exactly the independent product.

For a closed separator $K$, the union of the open components of its complement still omits $K$. Commutation does not fill the separator. The missing subspace in (43) corresponds exactly to compact samples meeting it. Even in the original Gaussian model, in which any one fixed deterministic line has zero control measure, a sequence of finite samples missing a line may converge in Hausdorff distance to a compact set meeting the line. Thus the convergence in §13 does not on its own prove removability.


## 16. A restriction on couplings between nearby laws

Here is a different payoff for the equality problem. A gap forces complete loss of correlation in a class of couplings between arbitrarily close field laws. The assertion includes arbitrary matching of whole layers and has no spatial locality requirement.

Partition both unit intervals into dyadic $h$-layers. In a coupling of two fields let $C:L^2(E)\to L^2(D)$ be conditional expectation from the second to the first. For an index set $A$ let $\mathcal H_D(A)$ denote functions of those layers. Assume there is a deterministic bipartite graph on the two lists of cells, with neighborhoods $N$ in either direction, such that
$$
       C\mathcal H_E(A)\subset\mathcal H_D(N(A)),
       \qquad
       C^*\mathcal H_D(B)\subset\mathcal H_E(N(B)).
\tag{74}
$$
Call the maximum degree $L$. Independent pairings of full layers according to any permutation satisfy this with $L=1$. Independent couplings of groups of at most $L$ layers on each side also satisfy it. The condition makes a statement about prediction from an entire field. Mere pairwise independence of individual nonadjacent layers would not give (74).

### Theorem 26. Incompatible fluctuations force independence

Let $D,E$ be fixed and $h\downarrow0$ along a dyadic sequence. If
$$
             L\,\frac{\min(b_D(h),b_E(h))}{\max(b_D(h),b_E(h))}
                         \ \longrightarrow\ 0 ,
\tag{75}
$$
then under **any** sequence of couplings satisfying (74), every fixed pair of square-integrable observations has covariance tending to zero. In particular any single coupling with independent pairs of layers across all dyadic partitions is the product coupling if the ratio of the two standard deviations or its reciprocal is unbounded at zero.

For two normalized unit point costs the following estimate is uniform over the laws. If the absolute covariance is at least $\epsilon>0$ at the tested mesh, then for all sufficiently small $h$,
$$
             L\ge c_\epsilon\max\left\{
                   \frac{q_D(h)^2}{q_E(h)^2},\frac{q_E(h)^2}{q_D(h)^2}
                                      \right\}.
\tag{76}
$$

**Proof.** Denote the exact orthogonal components by $F_B,G_A$. By (74) and centering in each occupied layer,
$$
       \langle F_B,CG_A\rangle=0
       \quad\text{unless}\quad B\subset N(A),\quad A\subset N(B).
\tag{77}
$$
Consequently the two nonzero counts in a surviving pairing differ by at most a factor $L$ in either direction.

For each nonconstant fixed observation the variables $b_D(h)K_h$ are tight and bounded away from zero in probability as $h\downarrow0$. For the upper tail use (2) and approximation. For the lower tail use the full-field noise assertion in *Spectrum* Theorem A. If the assertion failed, along a sequence $b(h)K_h\le\epsilon_h\to0$ with probability at least $c>0$. Use retention $\exp(-A_h b(h))$ with $A_h\to\infty$ so slowly that $A_h\epsilon_h\to0$ and $A_h b(h)\to0$. The transform would stay bounded below, whereas the two fields converge to independent copies. The latter convergence suffices first for bounded continuous cylinders, then for every fixed observation by $L^2$ approximation and contraction. For unit costs the two tail estimates are uniform by (2) and (67).

Discard components outside $[c/b(h),C_0/b(h)]$ on each side. Their total norm can be made arbitrarily small. Under (75) the two retained subspaces have zero pairing by (77) once $h$ is sufficiently small. Since $C$ is contractive this proves the first assertion. Taking the discarded norms below $\epsilon/3$ for the unit costs proves (76). For a single coupling one subsequence suffices and (1) converts an unbounded quotient to dyadic scales. Vanishing covariance for all bounded tests is independence. $\square$

### Corollary 27. A sufficient condition local to the recurrent laws

Write $T=\Phi_{1/2}$ and use recurrence under $T$. Suppose that for each recurrent $D$ with a common exponent at zero and infinity there is a neighborhood such that for every $E$ in it, along some sequence of dyadic meshes tending to zero, there are couplings as in (74) with
$$
                  L=h^{-o(1)}
$$
and some fixed pair of bounded observations whose covariance stays bounded away from zero in absolute value. The observations, sequence and lower bound can all depend on the pair of laws. Then $\kappa_-=\kappa_+$.

**Proof.** Use Track 177 Lemma 7.3, the chain-transitivity and cut argument for the one-model family. If there is a gap, for any $\kappa_-\le c<\kappa_+$ it supplies a recurrent anchor with a common exponent at both ends in the intersection of the closures of
$$
  \{E:k_0^+(E)\le c\},\qquad \{E:k_0^-(E)>c\},
$$
where $k_0^+$ is the upper limiting logarithmic exponent of $q$ at zero and $k_0^-$ is the lower one. If the anchor exponent is at most $c$, select comparators from the second class approaching it. Otherwise take the first class. At each fixed pair the absolute difference of the logarithmic exponents stays bounded below by a positive constant for all sufficiently small mesh sizes. The ratio in (75) is therefore at most a positive power of $h$. This contradicts Theorem 26. $\square$

In particular if a gap exists, at some recurrent anchor the permitted pairings with arbitrarily close comparators must all lose macroscopic correlation. This is stronger than the failure of one proposed matching of spatially aligned white noises. The sufficient condition itself remains open. Equality of indices alone gives no construction of these couplings in this argument.


## 17. Reading both strict bounds from the two projections of one compact spectrum

We can now ask the opposite question to the one in §9. Can the spectrum visit the same spatial location at two different times? For a strict lower test we allow a fixed set of exceptionally small dimension of displacements. The result below compares **physical locations in the same field**. It uses no random rotation or dilation of the spatial coordinates.

Fix a unit vector $e$ and set $C_0=e K^{(0)}\subset\mathbb R^2$ using §11. In particular $0\in C_0$. Say a compact spectrum has a return in $C_0$ when
$$
      (s,x),(t,y)\in\Gamma,\qquad s<t,\qquad y-x\in C_0
\tag{78}
$$
for some pair. This is a countable union of closed events by imposing a positive lower bound on $t-s$.

### Theorem 28. Spatial returns

In the original family,
$$
 \boxed{\quad\kappa_->1/5
 \quad\Longleftrightarrow\quad
 \text{in every law of }\mathcal R,\ \text{the projection of event (78) is zero}.
 \quad}
\tag{79}
$$
If $\chi^+(D)<1/5$ then even the event with $C_0$ replaced by $\{0\}$ has nonzero projection in that law. If $\chi^+(D)>1/5$, (78) has zero projection in that law.

In particular the combined target $1/5<\kappa_-\le\kappa_+<1/4$ is equivalent to the following pair of statements in **each** limiting law.

1. Almost surely for the entire resolution, the spatial projection distinguishes all different times even with the displacements in (78) allowed.
2. With nonzero spectral projection, the time projection identifies two different spatial positions.

For the ordinary spatial projection in 1, the time coordinate becomes a continuous function of the spatial position on a compact set. In 2 no such function in the reverse direction can represent the spectrum on that event.

### 17.1. Absence of returns

Fix a law with $\chi^+(D)>1/5$. Use any two separated closed dyadic time cells, the first earlier, and independent spectral samples of observations in them. Call their spatial projections $Y_1,Y_2$ in the original coordinates. Then almost surely
$$
                         |Y_1-Y_2+C_0|=0 .
\tag{80}
$$
Indeed, the covering proof of Theorem 20 gives for each sample a bound of $(1+n)^{C}/b(2^{-n})$ balls of radius $(1+n)^C w(2^{-n})$ eventually. Use this first on the dense class and transfer the event of zero area by approximation. Fixed changes of time unit change the scales by constant factors using (1). Along a common subsequence the ratio in (46) is bounded strictly below one, while $C_0$ has upper box dimension zero. Taking the product cover proves (80).

Translate the second observation in space by $z$. Its spectral sample translates by $z$ by (42), and its vector is continuous in $L^2$ in $z$ by approximation with bounded continuous cylinders. Thus the probability of the return is continuous in $z$ by the component inequality for the common resolution. By (80) it vanishes for almost all $z$, hence at zero. Use tensor products over the two independent time intervals and their exterior, then density as in Lemma 17. The countable choice of separated dyadic intervals covers any distinct times apart from the null prescribed endpoints. This proves absence. Under the strict lower bound all laws satisfy this condition.

### 17.2. A two-sample area estimate

For the converse take two independent normalized axial costs on two separated dyadic intervals of fixed positive lengths, in a single law. Take a probability $\tau$ on a compact planar set $C$, and denote its concentration function by $m_\tau(u)=\sup_z\tau(B(z,u))$. Write $w_n=w(2^{-n})$, $b_n=b(2^{-n})$ here in continuum units. We prove positive area of $Y_1-Y_2+C$ almost surely in either of the following situations.
$$
\begin{array}{ll}
 \text{(i)} & b_n/w_n\le C' 2^{-c n}\text{ for some }c>0,\quad C=\{0\},\\
 \text{(ii)}& \sup_n b_n/w_n<\infty,\quad
          m_\tau(u)\le C_j(1+|\log u|)^{-j}
            \text{ for every }j,\quad 0<u<1/2 .
\end{array}
\tag{81}
$$
All fixed changes of units are harmless. For instance the time measure and the shear estimates for either trip in its own units give (49) and (52) with the $b_n,w_n$ here up to constant factors and constant shifts of the indices. One can choose the translation amplitude exactly $w_n$ since the required ratio to its own scale is bounded.

In each sample take the selected measure $\lambda_i$ of §10 with both coordinates retained, including the time localization and fixed bound $L$ in (49). It is a probability on the successful restrictions and zero otherwise. Use independent auxiliaries in the two samples. We show that
$$
                        \lambda_1*\check\lambda_2*\tau
\tag{82}
$$
has an $L^2$ density almost surely, where the check denotes reflection. Exhausting the successful restrictions will prove the assertion. This addresses the possible exceptional relative orientation of the two spatial samples. A dimension sum alone would not give this assertion about the particular difference map.

Smooth (82) by uniform probability on a disk of radius $\epsilon$. The squared norm uses the difference of two points in each measure and the difference of two points of $\tau$, with a kernel bounded by $C\epsilon^{-2}{\bf1}_{B(0,2\epsilon)}$. As in §10 group the two time pairs separately by their separations at scales $r=2^{-n},s=2^{-j}$. Allow one initial group for all macroscopic separations with a fixed sufficiently short ramp. The diagonals have zero mass. Suppose $n\le j$. Write $a=w_n$, $b=w_j$, so $b/a\le C2^{-(1+\sigma)(j-n)/2}$. The case $j<n$ is symmetric.

Perform the two independent parameter integrations of §10 on the first selected time of each pair. With fixed spectral outcomes the displacement in the kernel is shifted by $a v-b v'$ up to signs, for two vectors in the unit disk. The weights on those disks are the squared norms of the two Sobolev functions from (52). The resulting displacement density is supported in a ball of radius $a+b$ and bounded above by
$$
                  C a^{-3/2} b^{-1/2}
                  \|u_I\|_{H^1(B_2)}^2\|u'_{I'}\|_{H^1(B_2)}^2 .
\tag{83}
$$
Indeed use $L^4$ on the first squared norm and $L^{4/3}$ on the second. Both follow from planar Sobolev embedding on the disk. Rescaling the densities gives factors $a^{-2+2/4}$ and $b^{-2+2/(4/3)}$. Hölder on the convolution gives (83). The unequal exponents give a geometric gain when the two time scales are far apart.

After the disk kernel and the two copies of $\tau$ are included, multiply (83) by at most $C m_\tau(C'a)$, uniformly in the initial displacement. For $\epsilon\le a$ this follows by the support bound for (83), fixing the first point of $\tau$, and the bounded integral of the kernel. For $\epsilon>a$, integrate (83) over its support at cost $C a^2$, and cover the allowed disk of radius $O(\epsilon)$ for the second point of $\tau$ by $C(\epsilon/a)^2$ disks of radius $C'a$. These factors cancel $\epsilon^{-2}$.

As in (54), the time mass caps contribute $C_L (1+n)^{2A}(1+j)^{2A} b_n^2 b_j^2$ and the integrated squared Sobolev norms after summing the two interval indices cost $C/(b_n b_j)$ by independence and (52). Thus the expected contribution is bounded by
$$
 C_L(1+n)^{2A}(1+j)^{2A}
          \frac{b_n}{w_n}\frac{b_j}{w_j}
          \left(\frac{w_j}{w_n}\right)^{1/2} m_\tau(C'w_n).
\tag{84}
$$
The initial groups fit this estimate after changing fixed constants. The sum converges in both cases of (81). Fatou and weak $L^2$ compactness prove the density assertion. By time localization and exhaustion the two independent spectra almost surely support a pair of probability measures giving this conclusion, so the compact sum set has positive area.

### 17.3. Returning to one field

If $\chi^+(D)<1/5$ we are in (i) by (1) and the definition of the upper limiting exponent. If the strict lower bound for the model fails, choose the adverse law of §11 with $q(h)\ge h^{1/5}$ on dyadic scales. Then $b_n/w_n\le1$. Use $C=C_0$ with the square-indexed digits law to obtain (ii).

In either case Fubini gives a **deterministic** $z$ with positive probability that $z\in Y_1-Y_2+C$. Translate the second observation by $z$ and take the product of the two observations on the disjoint time intervals in the original field. Its joint spectrum is the union of their independent spectra, with the second shifted. This follows by testing (42) on product vectors with time cuts omitted. Now $z=x-y+c$ gives $(y+z)-x=c$ as required. This proves Theorem 28. $\square$


## 18. Ordinary spatial returns at the critical power

The offset set of Theorem 28 matters at the endpoint. Here is the zero-return result at one-sided critical contact. We give the additional local estimate because the second spatial spectrum need not satisfy the deterministic hypothesis (57).

### Lemma 29. Few crowded spatial cells

Take a dense-class vector as in §12, and $Y$ the spatial projection from a closed dyadic time interval $J$ avoiding all its defining time endpoints. At dyadic $h$ tile the plane by squares of side $w=w(h)$ and keep those meeting $Y$. Call a kept square crowded if at least $\epsilon R^2$ kept squares lie within $C_0 R w$ of it, with $C_0$ and $\epsilon>0$ fixed. Then
$$
     \lim_{R\to\infty}\limsup_{h\downarrow0} b(h)
                \mathbb E_F\#\{\text{crowded squares}\}=0 .
\tag{85}
$$

**Proof.** Each occupied time cell $I$ in $J$ supplies its list of spatial squares meeting $\Gamma[I]$. Denote the length of the list by $k_I$. By (59) its second moment is at most $C q(h)^2$. Fix a small $\xi>0$. Discard the lists of length greater than $L$, at total expected cost at most $\xi/b(h)$ for $L$ large. Also discard lists of time cells violating the caps (68) using the full time tree and some small $\nu>0$. The expected number of violating occupied cells is at most $C_\nu A^{-\eta}/b(h)$ by Lemma 4, valid also for the dense class. Choose $A$ large after $L$. The expected total number of discarded entries is at most $2\xi/b(h)$.

To count pairs in the remaining lists, choose for each $\Gamma[I]$ a translation-covariant maximal $w$-separated list of spatial points, with at most $C L$ entries on the retained lists. One explicit rule takes the lexicographic first point and then the first among points at distance at least $w$ from all previous ones while this is possible. Compactness makes the list finite and the tests measurable by compact minimization. Each selected point accounts for at most a fixed number of the grid squares, by the covering property. For the translation calculation use the intrinsic cutoff on the length of this selected list at $C L$ and the temporal caps, omitting the grid-based cutoff. This only enlarges the available pairs on the retained lists. It is important that the cutoff used in translation be invariant on the two tested pieces.

Put mass $b(h)$ on every selected point with those intrinsic restrictions. For $p<2$ sufficiently close to two, the expected mass of pairs within $C_1 Rw$ is at most
$$
                            C_{L,A,C_1} R^p b(h).
\tag{86}
$$
This is the proof of (69), with the following details for lists. Group pairs of $h$-cells by the distance of their time centers, using dyadic $S$-ancestors for $4S\le\text{distance}<8S$. Each first cell is wholly in one such ancestor and the second wholly outside its ramps. Under a translation constant on the first ancestor the entire first selected list translates, and the other stays fixed. The time caps are unchanged. The two mass bounds acquire factors $C L$ each. In (53) multiply by $(C_1 Rw)^p$. The same convergent geometric sum gives (86), including near cells by the crude bounded list length and (2). For macroscopic separations use the fixed short ramps inside the defining trips as in (69). This proves the claimed estimate without assuming that a fixed-grid occupancy is preserved by a translation.

Call grid squares covered by a retained list good and call the other kept squares bad. The expected number of ordered pairs of good squares within $C_2 Rw$ is at most $C_{L,A,C_2} R^p/b(h)$ by (86) and bounded assignment multiplicity. A crowded good square either has at least $\epsilon R^2/2$ good neighbors, or at least that many bad ones. Those of the first kind have expected count at most $C_{L,A,\epsilon} R^{p-2}/b(h)$. In the second count each bad square can be a neighbor of at most $C R^2$ grid squares, so the count is at most $C_\epsilon$ times the number of bad squares. Count also the bad squares themselves. Take $R\to\infty$ at fixed $\xi,L,A$, then $\xi\downarrow0$. This proves (85). $\square$


### Theorem 30. No spatial returns at bounded one-fifth contact

If
$$
                  \liminf_{h\downarrow0}q_D(h)/h^{1/5}<\infty ,
\tag{87}
$$
then almost surely for the entire joint spectral resolution no two **different times** have a common spatial position. In particular with $q_D(h)\asymp h^{1/5}$ there are no exact spatial returns, but (78) has nonzero spectral projection.

**Proof.** As in §17.1 it suffices to treat the spatial projections of independent dense-class samples on two separated dyadic intervals, each restricted first to smaller closed dyadic intervals avoiding all defining endpoints. Write $Y'$ for the second projected sample and $K'$ for the number of its occupied grid squares of side $w=w(h)$. We have $\mathbb E K'\le C/b(h)$ by (59). Pick dyadic $h\downarrow0$ with $w^2/b(h)^2$ bounded, possible since this ratio is $q(h)^5/h$.

Use the proof of Theorem 22 in two projected coordinates with $A_I=\Gamma[I]-Y'$. Count the times of the first sample giving a witness to the difference $z$, with the second sample unrestricted within its prescribed time interval. Then
$$
        N_w(A_I)\le C k_I K',\qquad
        \mathbb E\sum_I w^2 k_I K'\le C w^2/b(h)^2 .
\tag{88}
$$
Here $k_I=N_w(\Gamma[I])$. Thus (61a) and the bounded multiplicity integral follow as before. Discarding $k_I>L_0$ costs at most $C/L_0$ by (59) and independence. For the transfer use (60) on just the first factor, integrating the bound $C L_0 w^2 K'$ over the second, giving the same $O(L_0\delta^c)$ total error. The initial density estimate uses (88). Hence if the expected multiplicity integral is $M>0$, then for each fixed sufficiently large $R$, on marked mass at least a constant times $M$ for sufficiently small $h$ we have
$$
      k_I\le L_0,\qquad
      |A_I\cap B(z,3Rw)|\ge c R^2 w^2 .
\tag{89}
$$
All constants here are independent of $R$ by the choice of the translation error before the differentiation tolerance in §12.

There is one point to check when $k_I$ exceeds one. Cover $\Gamma[I]$ by $k_I$ balls of radius $w$. For (89) to hold at least one of the corresponding translated reflected $w$-neighborhoods of $Y'$ accounts for at least $c R^2 w^2/L_0$ of that volume. It follows that **some** ball of radius $4Rw$ in the second plane meets at least $c'R^2/L_0$ kept squares. Its location need not be near the witness for the original mark. To charge the mark, use the following spatial dilation estimate. Let $B'$ be the union of all second-plane squares that are crowded at radius $10Rw$ with threshold $c'R^2/(2L_0)$. For the accounting ball just found, all its kept squares belong to $B'$. Consequently the set of possible centers of such accounting balls is contained in the set where the average of $\mathbf1_{B'}$ over a ball of radius $6Rw$ is at least $c''/L_0$. Its area is at most $C L_0 |B'|$ by integration in the center. For each of the $k_I$ first covering centers, $z$ is its difference from such a possible center if that first center accounts for the required volume. Indeed the accounting ball can be centered at that first center minus $z$. Therefore the marked mass of (89) is at most
$$
             C L_0\mathbb E\sum_I k_I\,\mathbb E|B'|
                 \le C L_0\frac{w^2}{b(h)}
                                \mathbb E\#\{\text{crowded squares of }Y'\}.
$$
By (85) and bounded $w^2/b(h)^2$ this tends to zero in the iterated limit. This contradiction proves the difference set has zero area almost surely. Translate the second observation and use continuity and tensor density as in §17.1. The last assertion follows from (81)(ii), which only needs a fixed upper bound on $b_n/w_n$. $\square$


## 19. What is settled and what still has to be proved

The main structural issue resolved here is compatibility of the spatial observations, including the part that may be absent from every cell of a fixed spatial grid. Theorem 13 is the step to check first. In particular it uses two independently randomized buffered boundaries inside each time layer. A single random boundary would cost $w(h)/h$ before logarithms in (41) and would not prove the result. A boundary shared across layers would make the preceding projections in (40) depend on the very thresholds being averaged. Neither substitution is justified.

The following three estimates remain open.

* **Equality.** The exact cost in (71) is the gap of the two logarithmic slopes of the microscopic area medians. Equation (72) controls each subsequence separately. It supplies no bound on their ratio at common small widths beyond the original exponent bounds. Corollary 27 gives a sufficient local alternative using correlations of two compatible layer couplings. Weak convergence of the two marginal field laws supplies no such conditional locality.
* **Lower bound.** The obstacle $\mathcal O(K^{(0)})$ in (56) is a deterministic union of parallel lines. The required missing projection must vanish for **every** law. Although the offsets have dimension zero, they form an uncountable set. Even exact reconstruction across each individual line in a pure one-fifth law would leave positive loss on this family. Equation (36) controls finite intersections of observation regions, with the countable consequence in §8. An uncountable removal conclusion does not follow.
* **Upper bound.** A positive lower bound for (34), uniform in mesh and law, would suffice. Theorem 5 rules out every law with bounded one-quarter contact if such a lower bound is found. The lower estimate (32) works under the summability in (31). That summability has not been derived for the extremal law without a hypothesis on its growth. The graph formulation (45) asks only for some observation having a double time in each law.

In particular none of the arguments assumes existence of a single self-similar limit, identifies an elementary noise at a removed spatial boundary, or supplies the missing numerical sign from the geometry of a compact set alone. The fixed-clock intersection and spatial return results determine what happens at the critical powers in the indicated experiments. Determining which of those experiments occur in the actual extremal laws remains the central problem.

