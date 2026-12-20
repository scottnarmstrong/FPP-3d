# Track 244 · What the winning trip remembers

### Centered intervals, Palm prediction and the existence of the three-dimensional fluctuation exponent

Round 20 · 20 December 2026 · Research manuscript under construction

**Status.** The equality $\kappa_-=\kappa_+$ remains open. This manuscript gives a direct bridge from the stationary experiment of Track 233 to the one-law criterion of *Centered*. It also gives a test at a recurrent law without exact scaling. These are mathematical proofs relative to the inputs in §1. The new arguments are AI-generated research, without formal verification or independent review.

## Abstract

Consider the infimum of a pair of boundary prices plus a fresh directed cost. Record the deterministic kinetic scores **relative to the actual winning cost**, in a bounded neighborhood of the two ends of the winning chord. These data are available on the selected path with its two incoming prices. I prove that their bounded continuous functions detect the entire slow spectral space of the centered interval operator. An ingredient is a quantitative lower bound on the density of a priced minimum. A displacement of the middle of the trip produces a crossing of the desired price level with controlled speed. To use the reciprocal density on a family of widely separated wells I average the level used to form the groups of candidates. The resulting conditional means have polynomial norms even though the individual weights can be exponentially large.

At an exactly scaling law in the range of Track 233, the unmarked image of its invariant bounded-window expansion is isomorphic, including Jordan blocks, to the centered spectrum with the speed line removed. In particular
$$
 \boxed{\quad \liminf_n 2^{4n\beta}\mathcal I_n=0
       \quad\Longrightarrow\quad \kappa_-=\kappa_+ .\quad}        \tag{A}
$$
This implication needs no estimate for a constrained well, no switch expansion, no exclusion on the stationary one-height operator, and no spectral hypothesis at any other law. There is a weaker sufficient test using only the translation-invariant information of the outer pair. I also prove that forgetting the mark loses **no** modes of dimension at most one on the invariant observation. A lost mode of dimension $d<2$ requires a vector response of dimension $d-1$. Thus at the benchmark the mark creates no additional obstruction at $5/6$.

For a general recurrent law the same winner experiment works with the actual scale factors. If the priced laws are nonunique, normalized order-three determinants cannot all go to zero even on a common set of integers of positive upper density. In fact a fixed finite collection gives a lower bound off a set of arbitrarily small upper density. This applies also to the original shortcuts. The argument uses a weighted choice of times and the ability to choose the compactness exponent arbitrarily large.

For bounded invariant marks, a further cut transfers the joint expansion to actual minima constrained to a compact middle well, with the recorded winner a prescribed distance inside it. In this application a strict rate on the unmarked observation through $\beta-\alpha$ controls the pure switching error. I give the interior comparison in §7 and a two-filling test of the stronger critical cancellation in §8.

The missing step is a bound on the **unmarked** correlations. I do not establish the hypothesis of (A), simplicity at the critical value, or absence of slower centered eigenvalues.

## 1. Inputs and conventions

### 1.1. The continuum statements used

Here is the dependency list. Titles in italics below abbreviate the indicated manuscripts in the second library. All implications for the original model are relative to the continuum and one-model inputs. No extension from one microscopic model to another is made.

* *Pulses* A–B, *Braids* on actions and shears, *Midpoints* on motion, and *Pairs* on short fast trips and prescribed minima supply the compact rescaling family, upper and lower powers, continuous composing arrays, independent time layers, independence of confined actions in positively separated tubes, affine frame invariance of the correction, and simultaneous correction bounds. I use the form in §§1–4 of `centered.tex` (*Centered*). On a unit time range in any specified affine frame the correction on subintervals is bounded by a stretched exponential random coefficient times a fixed logarithmic power of the aperture. Short intervals have the corresponding rescaled bounds. Piecewise affine frame changes use independent slabs.
* I take the uniform array and price smoothing hypotheses of *Centered*, *Savings* (`shortcuts.tex`) and *Changing* (`changing.tex`). In particular I use the fixed positive time, compact aperture total variation input for evolved prices and the polynomial aperture bounds on up to three derivatives under **common scalar** translation of the array law. Positive association and the slow-cost estimate of *Savings*, Lemma 6, in the uniform form in *Changing*, are used for the density lower bound. The probability of a fixed sufficiently cheap confined axial trial, in its own units, has a uniform positive lower bound. I use no smoothness of a sample array.
* The global step uses *Centered* Theorems 1–3 and *Changing* §2, including the comparison, forgetting, normalized difference and chain transitivity inputs of `secants.tex`, `forgetting.tex`, `exit.tex`. In particular *Exit* Theorem 1 is needed even if a single exactly scaling point is given. This is the dependency highlighted in Track 243, Part C, F-C3. I use the proof of the compactness estimate, including the finite box estimate in *Changing*. The earlier reviews concern their listed inputs only.
* For the Palm conclusions I assume an exactly scaling member with the continuum hypotheses of Tracks 159 §1, 176 and 233 §1, in particular $1/5<\kappa<1/4$ when invoking Track 233. I use Track 159 Theorem 3.1 with the compact view extension, Track 176 Theorem 5 and Lemmas 10, 12, and the extension to prescribed finite lists in Track 233 Theorem 19, Step 2. I specify the support consequence below. The unmarked result can be obtained directly from the centered operator. Statements comparing with the marked expansion additionally use Track 233 Theorems 11, 14, 17, 19, 24 and the joint experiment (31) there, including its compact and finite-list versions. I take those Round 19 results as inputs, without claiming their independent verification.
* No use is made of Track 170 (4.4) or (4.6), of Track 218 A.5, or of ergodicity under smooth additions. The numerical benchmark plays no role in the proofs.

### 1.2. Units and states

Use mean normalization $m_D(1)=1$ in the one-model family $\mathcal R$. Write
$$
 \begin{gathered}
 \mu(h)=m_D(h),\qquad W(h)=\sqrt{h\mu(h)},\qquad D_h=\Phi_hD,\\
 ch^\rho\le\mu(h)\le Ch^\sigma\quad(0<h\le1)
 \end{gathered}
$$
with $0<\sigma\le\rho<1/3$. At a fixed point $\mu(h)=h^\kappa$. Set
$$
 \xi=(1+\kappa)/2,\ z=1/\xi,\ \alpha=\kappa/\xi,
 \quad \gamma=1-\alpha,\quad \beta=2\gamma=z(1-\kappa),
 \quad q=2^{-\beta}.
$$
The variable $q$ here denotes the critical eigenvalue. The fixed change from standard deviation to mean units uses the compensating square root for space. When comparing with a specified Palm experiment use its units for the exactly scaling law. All the centered statements transport by this conjugacy, with equivalent norms by bounded changes of radii and levels. One may equally use mean units throughout and form the through experiment there. The normalization of the *radius* of the Palm record will not be used to exclude any modes.

On duration one let
$$
 \begin{gathered}
 S_i(x,y)=p_i(x)+\tfrac12|x-y|^2+g_i(y),\qquad
 e=\min_{i,x,y} S_i(x,y),\\
 Z_i=\inf_{x,y}\{p_i(x)+D^i(x,y)+g_i(y)\},\quad Z=\min_i Z_i .
 \end{gathered}
$$
A state $P$ has finitely many independent trips and a common alternative $l$ which can be infinite. Write $w(P)=\mathbb P(Z<l)$. Prices and translations are those of *Centered* §2. In particular, lower semicontinuous prices can be infinite, are bounded below by an individual negative linear growth bound, and the deterministic scores have compact sublevels. A change of frame translates the two faces separately, compensating the kinetic term by the two prices. A common shift of all scores also shifts $l$. Define
$$
 M(P)=1+\sum_{j=1,2,4,\dots}j^{-b}N_P(j)
$$
where $N_P(j)$ counts radius $\sqrt j$ balls covering $\{S_i\le e+j\}$ in four dimensions, summed over trips. States have finite $M$. The large count exponent $b$ is unrelated to a spatial magnification.

The space $\mathcal B_D$ uses the following three bounds, with the least common constant as an equivalent norm. Fix $p>4$ and large $r$.
$$
 \begin{gathered}
 |v(P)|\le C M^p,\quad
 |v(P)-v(\widetilde P)|\le C M_*^{p+1}H^{-r},\\
 |v(P)|\le C M^{p+1}H^{-r}\ \ (l-e\le-H).
 \end{gathered}\tag{1}
$$
The middle estimate is for agreement through $H\ge1$ with $M_*$ the larger count. After subtracting $e$, the sublevels through $H$ agree by translations on matched parts. Distinct parts of a trip have chords separated by at least $10\sqrt H$ at all common times. Relative alternatives agree or are both at least $H$. Write $|v|_0$ for the first norm alone. Impose frame invariance, the orthogonal and reversal symmetries, and the product identity
$$
 v(P)=\sum_i \mathbb E\,v(p_i,g_i,l\wedge\min_{j\ne i}Z_j).     \tag{2}
$$
For a vector use the natural orthogonal action and keep reversal even. All scalar compactness and smoothing estimates also hold componentwise on this closed subspace before taking orthogonal invariants. Indeed the count and agreement estimates, box equicontinuity, and the finite-codimension proof in *Centered* use no rotation constraint. The transition commutes with the orthogonal action.

For $C_h^D$ expose the two outer intervals symmetrically, keeping a centered gap of length $h$, then express its new prices and cap in $(W(h),\mu(h))$ units. The operator averages the value on that state. It maps from the inner law to the outer law. Write $T_h^D=(\mu(h)/h)C_h^D$. Both families compose along the orbit. At a fixed point use
$$
                    C=C_{2^{-z}},\qquad C^n=C_{2^{-nz}}.
$$
Here a step halves **space**. In the recurrent argument a step halves **time**. For either fixed step the essential radius can be made smaller than any prescribed positive number by choosing $b,r$ as in *Centered*. For the spatial step this follows from its squeeze at dyadic times by factoring off a bounded remaining ratio. The operators $C_h$ are uniformly bounded, also for the varying family.

### 1.3. Two responses and the extra direction

Let $a_D$ be the time density at the center of the infinitesimal cost-unit change with spatial compensation, and $b_D$ that of the analogous time change. By *Centered*
$$
 C_h^D w_{D_h}=w_D,\qquad T_h^D a_{D_h}=a_D,\qquad
 T_h^D b_{D_h}=b_D .                                          \tag{3}
$$
All three are uniformly bounded in the spaces being used. The pair $w_D,a_D$ is independent. At a forward dyadically recurrent $D$ which is not fixed in priced tests, *Changing* §2 gives independence of all three. At a fixed point with another priced law in the family, the full spectral space of $C$ at $|\lambda|\ge q$ has dimension at least three. In fact the proof of *Centered* Theorem 3 embeds the invariant perturbation space of *Exit* by its center density. On a time dilation $e^s$ the generator value $\omega$ in the quotient by cost change satisfies $0\le\Re\omega\le1-\kappa-c$. For the spatial step its multiplier on the centered quotient is $q\,2^{z\omega}$. The case $\omega=0$ includes a generalized vector over $a_D$. This argument uses the full induced group, so no change of spectral step is assumed to preserve a chosen logarithm of an eigenvalue.

## 2. A lower density estimate by moving the middle of the trip

The need for this estimate comes from the different ways of inserting a test. A shortcut samples Lebesgue measure in a threshold, weighted by *survival*. An observation of the winner samples the *law* of its score. It is the latter law which must be divided out.

**Lemma 1 (density on a price interval).** For a single compact trip with positions in $B_A$, $A\ge2$, write $f_P$ for the density of its uncapped score. This density exists, is continuous, and is positive everywhere. Uniformly in the family, for $t\ge1$,
$$
 \inf_{|s-e|\le t} f_P(s)
 \ \ge\ \exp\{-C(2+M+t+\log A)^C\}.                           \tag{4}
$$
A compensated frame can be used to choose the aperture. For a finite independent list strict positivity also holds.

**Proof.** Translation of the whole compact array translates the minimum. The scalar derivative input bounds the first three distributional derivatives of its law in variation by a polynomial in $A$. Convolution with a smooth approximate identity gives bounded, equicontinuous densities with polynomial bounds, by the one-dimensional fundamental theorem applied to the convolutions and their derivatives. This supplies the continuous versions. Weak convergence of compact arrays and compact offer sets in a common bounded box gives locally uniform convergence of the densities, by the same argument.

Normalize $e=0$ and choose a deterministic minimizing chord. Put $N=2+M+t+\log A$. By the uniform survival bound in *Savings* and *Changing*,
$$
                    \mathbb P(Z>t+2)\ge \exp(-C N^{C_0}).       \tag{5}
$$
For clarity, that bound covers the low score sublevels in moving frames and forces slow crossings on each covering ball by subdividing time and using positive association. The high levels cost a summable tail by the count. It costs a power of $M+t$ in the negative logarithm, independent of the separation of the balls.

Use a displacement $u e_1\psi(v)$, with $\psi=0$ at the endpoints, equal to one on $[1/3,2/3]$, linear on the two remaining thirds. Let $Z(u)$ be the priced minimum in the displaced sample with kinetic compensation. Thus each of the three correction arrays is evaluated at the displaced endpoints, and the kinetic costs are those in the original coordinates. For fixed $u$, $Z(u)$ has the law of $Z$. In displaced variables it is the infimum of the original priced sums minus $u$ times a linear functional of the positions, plus $u^2\int|\psi'|^2/2$. Consequently $Z(u)$ minus this quadratic is concave. The endpoints of the whole trip have not moved.

Here are details giving a joint crossing with cost $\exp(-C N^C)$. Put $B=A+N^L$ with $L$ a large fixed power, and take $U_0=10B$. Restrict the undisplaced problem to paths in $B_{2B}$. Its event of exceeding $t+2$ has probability at least (5). On the two outer thirds also require that the sum of the correction costs of the **displaced** straight trial at $U_0$ is at most $N^{L_1}$. These two evaluations have uniform tails by frame invariance. Choose $L_1$ so the subtracted probability is at most half of (5), increasing coefficients in these choices for bounded $N$. The intersection depends on the outer thirds and on the confined middle in $B_{2B}$.

On the displaced middle third require a trial along the displaced chord with correction below $-N^{L_1}-t-3$, confined within distance $B$ of that chord. This event is independent of the intersection just constructed. Its probability is at least $\exp(-C N^{L_2})$ for a fixed $L_2$ independent of $L$. Indeed split the middle into polynomially many equal pieces and on each require a negative correction of a fixed magnitude in its own units, with fixed confinement in those units. The savings add to at least a constant times the number of pieces to the power $1-\rho$. The confined trials use disjoint time interiors. Their cumulative kinetic cost is precisely the chord cost on the middle third. The two middle regions are positively separated. We have $Z(U_0)<-t-2$ on the intersection.

A path attaining $Z(0)\le t+2$ while escaping $B_{2B}$ would have kinetic excess at least $c B^2$ at the escape scale. The simultaneous correction bound at a farthest cut, absorbing logarithms of the deviation, gives probability at most $C\exp(-c B^{c'})$ for large $L$. Here the deterministic score is nonnegative, regardless of the separate offers. Take $L$ after $L_1,L_2$. Removing this error leaves
$$
           \mathbb P\{Z(0)>t+2,\ Z(U_0)<-t-2\}\ge e^{-C N^C}.   \tag{6}
$$
In particular no independence of an unrestricted slow minimum and a displaced fast minimum was used.

On $[-1,U_0+1]$ the upper bound from the fixed chord and the lower bound by kinetic excess on the three pieces give
$$
          \sup |Z(u)|\le C(2+V+\log(2+A+U_0))^C
$$
with stretched exponential $V$. For the lower bound the extra displacements of the two joins enter quadratically in the kinetic excess and logarithmically in the correction. Truncate $V$ at a sufficiently large power of $N$, paying at most half of (6). Concavity after subtraction of the quadratic on the extended interval now gives a Lipschitz bound $C(1+U_0+N)^C$ on $[0,U_0]$ by the two secants to its margins. Its logarithm is $O(N^C)$. On the remaining event the path in $u$ spends length at least $2\epsilon$ divided by this Lipschitz bound in $[s-\epsilon,s+\epsilon]$ for every $|s|\le t$, $0<\epsilon<1$. Integrate in $u$, use the common marginal law, divide by $2\epsilon U_0$ and let $\epsilon$ decrease to zero. This proves (4). For lists use the sum of each density times the remaining survivals. $\square$

**Uniqueness convention.** The following argument also works with free priced endpoints. Two different continuous optimal paths are separated on some rational subinterval with a positive margin in disjoint rational tubes. Condition on its exterior and compare the minima restricted to these tubes on the subinterval. They are independent there. Take sufficiently short rational subintervals and restrict the two joins to small balls strictly inside the tubes. The simultaneous short-interval bound and kinetic excess confine every unconstrained minimizing piece between these balls to the corresponding tube, eventually on each sample. The unrestricted priced minimum over those two balls is atomless conditional on the exterior by scalar array translation. Therefore the confined score restricted to agreement with that unrestricted score has an atomless sublaw. In the conditional product of the two confined scores one may discard all values of the first which are conditional atoms, since the event of agreement and such a value has probability zero. The diagonal then has probability zero. Countable exhaustion proves uniqueness. This last tube argument by itself suffices for free endpoints, and applies to the whole path by continuity.

## 3. Observing the winner

If the winning trip is $i$ and its endpoints are $a=(x_*,y_*)$, put
$$
      Y(u,v)=S_i(x_*+u,y_*+v)-Z.                               \tag{7}
$$
This score does not change under independent compensated translations. At the two faces of an interior gap it is available from the incoming prices anchored at the path and the action on the segment. Indeed the constant in (7) is $K(x_*,y_*)-D(x_*,y_*)$ and the remaining kinetic differences use only the chord. At a gap of duration $h$ use $W(h)$ times the spatial arguments and divide the whole difference by $\mu(h)$.

For $R\ge2$ an observation $F$ reads $Y\wedge R$ on the closed four-ball of radius $R$, with the convention $+\infty\wedge R=R$. Define
$$
        L_D F(P)=\mathbb E[\mathbf1_{\{Z<l\}} F(Y)].             \tag{8}
$$
Use simultaneous orthogonal averaging and fair interchange of the faces in this notation. In particular $L_D1=w$. Centering an observation under any fixed probability subtracts a multiple of $w$.

**Lemma 2 (local bounded observations).** For bounded measurable observations with the epigraph convention of *Centered*,
$$
                    \|L_D F\|_{\mathcal B_D}\le C_{R,r}\|F\|_\infty .
                                                                    \tag{9}
$$
For $R$ varying, $C_{R,r}$ can be taken polynomial in $R$ at fixed $r$. The result holds also for bounded genuinely frame-invariant records of the path, its action and increments of the two prices on disks of radius $R$ about the path at specified times in a fixed strictly interior interval. One can use countably many times. For this extension the record must be invariant under all moving frames on the data, with their kinetic corrections. The vector version uses orthogonal equivariance.

**Proof.** The product identity follows by filling the other trips. Couple agreeing states by the full filling version of *Centered* §4. When $H$ exceeds a sufficiently large power of $2+\log M_*$, except for probability $C\exp(-cH^c)$ the winning chord has score below $e+H/4$, its path stays in the corresponding tube, and the same winner and price transfer. Also $|Z-e|<H/4$. The same bounds hold for any fixed sufficiently small fraction in place of $1/4$. For $H>C(1+R)^2$, a queried score below the clip in (7) lies in the same part since it is near the winning endpoints and below level $H$. This applies in both directions. The low cap estimate follows from the same tails. For smaller $H$ use the size bound and $H^r\le C_r (1+R)^{C r}M_*$.

Here are more details for the interior extension. Work in the frame of the winning chord, using the simultaneous bounds in its covering ball as in *Centered* §3. Given a fixed time margin $\delta>0$, move the position of a cut by at most $R$ while keeping the original endpoints. Compare the two straight kinetic legs with the two ordinary legs to that site. The excess is at most $C_\delta(R^2+\text{deviation}^2)$ plus the corrections. By choosing the initial small fraction sufficiently small and $H$ sufficiently large compared with $1+R^2$, the new total with optimized arms is below $e+c_1H$ for an arbitrarily small fixed $c_1$. All trials to that site with this cost have original score below $e+H/2$ and maximal deviation below $\sqrt H/2$ by the same covering-ball estimate with one extra cut. They must be in the winning part by separation. The total price to the query thus transfers. Each individual arm increment transfers too. Pair the optimizing queried left arm with the old right endpoint and a right arm from the query to it. This comparison still has the stated upper bound, since the optimizing left arm improves the fixed-endpoint comparison. Its original endpoint pair shares the right endpoint with the old pair. Subtract their matched kinetic scores to recover the left price difference with the prescribed affine compensation. Transfer the arm in the tube and use the converse inequality. Interchange the sides for the right increment. These estimates are simultaneous by the subinterval correction bound. This proves (9). $\square$

The lift of the complete record will only be needed to compare full spaces. The small record (7) suffices for existence.

### 3.1. A local approximation with a polynomial bound on the conditional mean

Write $E$ for a possible inner law, and take
$$
                 u=C_{1/2}^{E}f,\qquad
                  f\in\mathcal B_{E_{1/2}},\quad\|f\|\le1 .
$$
For a compact trip $U$ write $u_U(s)$ for its value with alternative $s$, and $f_U^{\rm sc}(s)$ for the ordinary score density. The latter superscript distinguishes a density from the vector $f$.

**Proposition 3.** With $b,p$ fixed as in *Centered* for a sufficiently large desired squeeze exponent, there are bounded observations $F_J$ of (7), depending on $E,u$, with radius and clip polynomial in $J$, such that $V_J=L_E F_J$ satisfies
$$
 |u-V_J|_0\le C_r J^A,\qquad \|u-V_J\|\le C_r J^{Ar}.           \tag{10}
$$
The finite $A$ is independent of all sufficiently large $r$. For $0<K_0<K_2$ and $P_0<\infty$ one can take $r$ sufficiently large, independently of any fixed compact box $\mathcal K$, so that
$$
 \sup_{P\in\mathcal K}
 \big| C_h^{E_{1/h}}(u-V_J)(P)\big|
                  \le C_{\mathcal K,r}J^{-P_0},
 \qquad J^{-K_2}\le h\le J^{-K_0}.                             \tag{11}
$$
The sup norms of the observations are bounded uniformly in $E,u$ at fixed $J$. Their growth in $J$ need not be polynomial. If $E$ is fixed and $u$ belongs to a fixed finite collection of isolated spectral spaces above the essential cutoff with sufficiently large locality power, (11) holds to every order for that $u$ with a single choice of $r$.

**Proof.** We give the construction and the estimates in detail.

**Regularity used.** The cap derivatives through order two of $u$ on polynomial apertures are bounded by $C_r J^{C_1}$ with $C_1$ independent of sufficiently large $r$. This is *Changing*, uniform approximation lemma, first paragraph. One restricts both evolved faces at radius $B$ and $2B$, uses common scalar translation on the incoming arrays to bound three derivatives of each restriction by a fixed polynomial, and interpolates the value error $C_rB^{C-2r}+O_N(B^{-N})$ by differences. This also covers compact projections with large prices since their counts are bounded by aperture alone. For any prescribed $\eta>0$ the derivative for $|s-e_U|>J^\eta$ is smaller than any prescribed inverse power by increasing $r$. Indeed compare values with zero or the uncapped value by (1), then take a sufficiently small polynomial difference step using the second derivative. At fixed-law isolated spectral spaces one has arbitrary agreement powers on each vector by *Savings*, Lemma 5. Its proof works for a fixed spatial step since $\mu(2^{-nz})=2^{-n\alpha}$. In that case the same derivative estimate holds to all orders of decay. The compact price equicontinuity needed below is *Centered*, Lemma 6, followed by difference interpolation.

**Groups.** In a trip form the compact sublevel $\{S_i\le r_0\}$, joining pairs at four-dimensional distance less than $a\sqrt J$. A group is a chain component. The parameter $a$ is averaged uniformly over $[a_0,2a_0]$ for a sufficiently large fixed $a_0$. For a group $U$ let $P_U$ be the single trip on its two projections, keeping the old prices and allowing all crossed pairs. Use a continuous diameter cutoff $\chi$ equal to one through $D_J=J^{b+4}$ and zero from $2D_J$ on. A group with nonzero cutoff has polynomial aperture in its own compensated frame.

**The observation.** Use the actual winner, ignore the alternative for the moment, draw $j$ uniformly on $[J,2J]$, and put $r_0=Z+j$. Read the group of the winning pair at level $r_0$, returning zero if the pair is absent. Return the average over $j,a$ of
$$
    \chi(\mathrm{diam}\,U)\,
      \psi(e^{J^\theta} f_U^{\rm sc}(Z))
                      \frac{u'_U(Z)}{f_U^{\rm sc}(Z)} .          \tag{12}
$$
Here $0<\theta$ is small, $\psi$ is continuous, zero through one and one from two on, and both cutoffs lie in $[0,1]$. A zero denominator gives zero. The parameter $\theta$ is smaller than the stretched exponential powers used below for confinement and score tails. In (12) one may translate the winning pair to zero in four dimensions and make the score level $Z$ zero, which is exactly (7). No global minimum $e$ or value of the cap is read.

Chains from the seed leaving a ball of radius $4D_J$ already force rejection for large $J$. Inside the ball only membership at threshold $j$ is needed for the groups. To recover both prices on the projections, use the crossed-score identity. For pairs $(x,y),(x',y')$ in a retained group, the sum of the crossed scores relative to $Z$ is at most $4J+C D_J^2$, since the kinetic cross difference is bounded by the product of the two distances. At least one crossed value lies below $R_J=C'(1+D_J)^2$, and the other is then determined. This recovers the split up to opposite constants. Take $R_J$ as both clip and radius. Prices on a compact score sublevel are bounded there and their restrictions have compact epigraph descriptions. The operations are measurable by finite chain feasibility with rational strict margins followed by compact exhaustion, as in *Savings* §5. For the split one can fix a retained pair by successive coordinate minima. Derivatives and densities are limits of scalar differences. These constructions allow the same completed measurability convention as *Centered*. For continuous scores on the observation ball they give Borel readings. The sup bound in (12) is $C_r J^{C_1} e^{J^\theta}$.

**The integrated bound.** For arbitrary input, the event $Z>e+J/2$ costs $C\exp(-cJ^{c'})$ by the trial on the minimizing chord. The part $Z<e-2J$ contributes zero. In the remaining expectation integrate in $r_0=Z+j$ first. At a fixed $r_0\in[e,e+5J/2]$ the number of groups is at most $CM J^{b+2}$ by packing. For each retained group the event of a winning pair in that group implies $Z=Z_U$ on the original field. This holds even with dependence between groups because the group trip only deletes offers. Thus the absolute contribution of that group, before $dr_0/J$, is bounded by
$$
 \int_{[r_0-2J,r_0-J]\cap(-\infty,l)} |u'_U(s)|\,ds ,
$$
by domination by the **unconditional** score law of $U$. It costs a fixed polynomial. This is the reason for averaging $j$. Grouping at a random level and then dividing by a density while treating the group as fixed would not justify this bound. We have $|V_J(P)|\le C_r M J^C$. Lemma 2's agreement proof gives the second bound of (10) as follows. When $H$ exceeds a large fixed power of $J$ and of $2+\log M_*$ the exponential failure pays even for $e^{J^\theta}$, leaving a stretched exponential error. At smaller $H$ use the integrated bound with the extra count factor in (1). The same split works for a low alternative. This proves (10), with $A$ independent of large $r$.

**After exposure.** Let $P$ now be the state after the exposure in (11), in its own units. With failure $O_N(J^{-N})$ for every $N$, we have $M(P)\le J^\eta$, and all chords with score at most $e+4J$ have displacement at most $C_2\sqrt J$. The latter assertion uses the velocity sum of *Savings*, Lemma 8, and its two-power version in *Changing*. In units of the gap the error from a larger centered length $t$ is bounded by a logarithmic power times $(h\mu(t)/(t\mu(h)))^{1/2}$, summable over doublings since $\rho<1$. The slack contributes $C\sqrt J$ after the sum. The entire relevant aperture may be restricted to a polynomial in $J$ by the motion estimate. The count has all fixed moments from the drift argument in *Savings*, Lemma 5, uniformly here. In that argument the high-level coefficient in $L^s$ is at most $C_b W^{-4}\mu^b+2\epsilon$ independently of the moment order $s$, and the fixed-step additive constant may depend on $s$. These facts allow the choice of arbitrarily small fixed $\eta>0$. On exceptions use (10) and the moments.

Normalize $e=0$. Fix $J/2\le r_0\le 5J/2$. All groups have diameter below $D_J$ by the count and a chain of covering balls. For $a_0$ large compared with $C_2+10$, different groups of one trip have chords separated throughout by more than $10\sqrt{J/2}$. Every crossed pair of score below $r_0$ belongs to the group whose projections gave it, by sharing an endpoint and the displacement bound. In particular the independent list of the $P_U$ agrees through $J/2$ with $P$ for every common cap, and its count is polynomial. The full-filling agreement coupling transfers the winning chord, group and score with error $C\exp(-cJ^{c'})$. Apply this coupling for each **fixed** $r_0$ to the integral with indicator $r_0-2J\le Z\le r_0-J$. On success the winning pair of the independent list lies in the matched sublevel. Hence the group used by the local reading is exactly the winning list component. Restoring all outcomes of the independent trials for the integration costs at most the exceptional probability times twice the sup bound in (12). The resulting integrand before $dr_0/J$ is
$$
  \int_{r_0-2J}^{r_0-J}\!\!\mathbf1_{\{s<l\}}
  \sum_U \psi(e^{J^\theta} f_U^{\rm sc}(s))\,u'_U(s)
                           \prod_{V\ne U}\mathbb P(Z_V>s)\,ds . \tag{13}
$$
No expectation conditional on a prescribed path position is used. Below $J/2$ in $r_0$ one needs $Z\le-J/2$, and above $5J/2$ one needs $Z\ge J/2$. Their total cost in the original average is negligible using the good count and the two tails.

The cutoff can be removed in (13) with error $O(J^{-P_0})$, increasing intermediate target powers to pay for the polynomial number of groups and lengths. For $s<-J^\eta$ all derivatives are negligible. For $s>J^\eta$ the group containing a global kinetic minimizer has negligible derivative and supplies an exponentially small survival in all other terms. In the central interval groups with $e_U>3J^\eta$ have negligible derivative. For every other group the separate count satisfies
$$
 M(P_U)\le C(1+e_U)^{b+2}M(P)
$$
by covering the original level $e_U+j$ and subdividing, as in *Centered* (ind). Lemma 1 with $t=4J^\eta$ and polynomial aperture now gives $f_U^{\rm sc}(s)\ge2e^{-J^\theta}$ for small enough $\eta$, chosen after $\theta,b$. The logarithm of the aperture in (4) matters here.

Without the cutoff, (2) and integration of the single-trip derivatives identify (13) with the difference of the independent list values at the two endpoints capped at $l$. By agreement this differs from the same difference for $P$ by the prescribed inverse power for sufficiently large $r$. Integrating that difference in $r_0$ over the stated range with factor $1/J$ recovers $u(P,l)$ to the same accuracy. In fact the two intervals for the shifted caps cancel in the middle, leaving averages on $[J/2,3J/2]$ and $[-3J/2,-J/2]$, with $l$ applied to both. Use the high and low bounds in (1). All degrees in the estimates that precede the choice of $r$ are fixed. This proves (11) and the fixed-law assertion. $\square$


## 4. Exact identification after forgetting the root

Fix an exactly scaling law. Let $Q_d$ be the Riesz projection of $C$ onto $|\lambda|\ge 2^{-d}$, taking the essential cutoff strictly lower and the agreement exponent sufficiently large. Write $E_d=Q_d\mathcal B_D$. The proofs below allow any fixed $d$ with the corresponding choices of spaces.

**Theorem 4 (spanning).** The vectors $Q_d L_D F$ span $E_d$. It suffices to use a countable class of bounded continuous rational cylinders of the clipped score at integer radii, with the two symmetry averages. This holds also for the vector sector with equivariant averaging.

**Proof.** Let $\ell\in Q_d^*\mathcal B_D^*$ vanish on these vectors. On $E_d$ single compact evaluations with cap separate points by (2), truncation and agreement, so choose a finite basis of such evaluations in the dual. Represent $\ell C^{-n}$ on $E_d$ in that basis, then apply those coefficients to evaluations of $C^n$ on the whole space. The coefficients cost $C(1+n)^C2^{nd}$, and the error in dual norm is $O(2^{-\epsilon n})$ for some $\epsilon>0$ by the spectral radius on the complement. This uses the inverse only on $E_d$.

For fixed radius, these approximations applied to $L_D F$ are finite signed measures of the continuous clipped scores, since the exposure is of positive duration. The error bound and (9) give convergence in variation. Thus $\ell L_D F=0$ for all bounded Borel readings there by determination of measures. For a concrete countable class one can use products of piecewise linear tents with rational breakpoints at finitely many rational points in the ball, together with constants, and average the resulting tests. For vector tests use both coordinate vectors and equivariant averaging. The argument works on continuous scores even if the lift elsewhere uses epigraphs.

Take $u\in E_d$. It is a one-step image up to bounded changes in exposure, since $C$ is invertible there. In particular it is an image under $C_{1/2}$ by factoring a sufficiently long exposure. Apply Proposition 3 in its fixed-law form. In the dual approximation take $n=\lceil K\log_2 J\rceil$ with $K$ so large that the dual error times (10) tends to zero. Now apply (11) at $h=2^{-nz}$ with an arbitrary decay order, enough to absorb the evaluation coefficients. It follows that $\ell u=\lim_J\ell V_J=0$. Finite dimensionality proves the assertion. $\square$

### 4.1. Why uncapped data suffice

**Lemma 5 (identical rivals).** Let $v$ be continuous on compact offer boxes, satisfy (1)–(2), and have an integrable continuous cap derivative on each compact trip. Suppose $v(P,\infty)=0$ on all single compact trips. Then $v=0$.

**Proof.** Fix one trip $P$ and realize $m$ translated copies far apart in a single trip by taking the union of their start offers and the union of their end offers. Crossed costs exceed every fixed level as the separation increases, and the matched chords separate. Counts are bounded independently of separation for fixed $m,P$, by covering the $m^2$ products of the two compact supports. Agreement implies vanishing on the uncapped list of $m$ independent copies. Hence with $G_P(s)=\mathbb P(Z>s)$,
$$
             0=m\int_{\mathbb R}v'_P(s)G_P(s)^{m-1}\,ds
                           \qquad(m=1,2,\ldots).                \tag{14}
$$
This follows by (2), the low cap bound and Fubini. Lemma 1 makes $G_P$ strictly decreasing onto $(0,1)$. Polynomial density on $[0,1]$ makes the pushforward of $v'_P(s)\,ds$ zero, and thus the measure itself zero. Use (1) to fix the integration constant, then (2) and truncation. $\square$

For the subspaces in Theorem 4, cap integrability follows from the arbitrary agreement orders and the second derivative estimate in Proposition 3 by differences on dyadic tails. The same conclusion holds for the uniformly transported $a_D,b_D$ with large fixed $r$. Indeed (3) at $h=1/2$ gives one-step smoothing and (1) gives an integrable bound by taking a difference step of order $(1+|s|)^{-r/2}$. The speed vector has derivative the ordinary density. Thus all independence statements in §1.3 can be witnessed by **uncapped** single compact prices, even by finite rational offers using continuity. There is no cap on these probes in what follows.

### 4.2. Restriction to the through law

Use $\Pi$ and the rooted outer pair $p_1$ of Track 233. Its ordinary outer gap is $(-1,1)$. Change the duration two to one with the fixed space and cost compensation before applying a centered vector. Write
$$
                 \mathcal R_0 v(p_1)=v(p_1,\infty)
$$
with this convention. The result is invariant under common translations and reanchoring. Write $J$ for conditional expectation given precisely that invariant information. This use of $J$ as a projection is distinct from the numerical grouping parameter in §3.

**Lemma 6 (faithful restriction).** The map $\mathcal R_0$ is bounded from $\mathcal B_D$ to every fixed finite $L^s(\Pi)$ and injective on $E_d$. It intertwines $C$ with the unmarked inward transition $P_2$.

**Proof.** The state belongs to the domain almost surely by Track 176 Lemma 10, taking $b$ large in terms of its coercivity power, and the sublinear growth bound in the proof of its Lemma 12. The count is unchanged by the common translation in rerooting. By refill exchange and dilation its distribution is stationary under the ordinary exposure on translation-invariant data. To justify moments without presupposing integrability, for any desired moment $t$ take a fixed small step with
$$
                \mathbb E[M'^t\mid P]\le A+\tfrac12 M^t .
$$
Here the arbitrary-moment version for fixed sufficiently large $b$ follows by the high-level coefficient argument in §3. Iterate from a finite state, truncate the final $M^t$ at $L$, and integrate using stationarity. Bound the conditional expectation by $\min(L,2A+2^{-n}M^t)$ and pass first $n\to\infty$ then $L\to\infty$. This proves all required moments. Exchange gives the intertwining by the same conditioning, first for bounded functions and then by integrability.

Suppose $\mathcal R_0v=0$ almost surely. We detail the support step since support in local uniform topology alone is insufficient. Use the prescribed-well construction of Track 176 Lemma 12, extended in Track 233 Theorem 19 Step 2. A translation-invariant property holding almost surely on the through exterior holds almost surely after ordinary exposure from twice its duration. For any prescribed finite prices, the construction gives such exteriors $p_j$ whose infima against continuous additions converge on sufficiently large compact balls to those for the desired offers. The individual negative lower bounds by $-C(1+|x|)^a$, $a<1$, and the joint coercivity
$$
       p_j^-(x)+p_j^+(y)+|x-y|^2/8
                  \ge c(|x|+|y|)^\nu-C
$$
in duration-two units are uniform, after restoring constants. One may require zero in both prescribed sets by first adding arbitrarily expensive offers at zero. In the construction a common saving is added back on both faces. On each fixed finite net the wells shrink to the target sites, with the prescribed values, and the off-well lower bounds go to infinity locally. The underlying strict kinetic margin is duration six versus eight in Track 176 (21). Use a diagonal sequence of the saving and the last slab length. This is the support input specified in §1, applied only to the zero property.

The count of these states is uniformly bounded because a score sublevel is in a polynomial ball in its level and $b$ is large. To verify continuity for this convergence write $v=C_{1/2}u$ for a bounded-norm $u$. Restrict the **evolved** prices to a large ball. Uniformly in the sequence the error tends to zero by the motion bound of *Centered*, the joint coercivity and (1). In detail all child pairs through level $H$ have parents in a polynomial ball in $H$ and deviation of polynomial size, outside stretched exponentially small failure. The truncated count on that ball is polynomial, the full count has bounded moments and on success restriction decreases the count. One can retain a fixed bounded trial from the approximated offers. On each fixed child ball the two prices converge uniformly in probability under common exterior fields. The individual lower bounds allow a uniform large truncation of the starts. Infimum convergence for each continuous addition then extends uniformly over the compact family of additions indexed by the child site, by the sup norm Lipschitz bound on infima. Compact price continuity of $u$ holds since $u$ can itself be chosen as a positive exposure, by invertibility on $E_d$. Use tightness of the truncated values and polynomial count bounds. This proves convergence of $\mathcal R_0v$ to the desired uncapped evaluation. Expensive added offers can be removed by agreement. Lemma 5 and compact continuity prove injectivity. $\square$

### 4.3. Identifying the space with a Palm experiment

Let $\mathcal H$ be Track 233 §10's bounded centered observations on the unit tube of the path with genuine shear, simultaneous orthogonal and time reversal invariance. Write $T_n B$ for prediction from the rooted pair of the observation at spatial magnification $2^n$. Use $U$ for the inward shift on the observation and $K$ for marked prediction on rooted states, so that $T_nU=T_{n+1}=KT_n$ and $JK=P_2J$. The record includes the path and action over $[-1/2,1/2]$ and both prices on unit disks about the path at the nested face times $\pm 2^{-jz}/2$.

For a bounded observation let $L^{\rm path} B$ denote (8) with that interior record on an ordinary duration-two trip, converted to unit duration. The cap indicator remains part of the definition. Lemma 2 applies, since the whole record stays a fixed time distance from the ends. Independent filling gives the exact identity
$$
                     JT_n B=\mathcal R_0 C^n L^{\rm path}B .    \tag{15}
$$
This uses the exchange of Track 176 Theorem 5 in the form of Track 233 (1). In particular no conditioning on a prescribed winning location is being replaced by independent filling.

**Theorem 7 (the unmarked spectrum).** The span of the coefficients at $|\lambda|\ge2^{-d}$ of $JT_n$ on $\mathcal H$ is canonically isomorphic to $E_d/\langle w\rangle$, with $P_2$ corresponding to $C$. All Jordan block sizes agree. It suffices for spanning to use the centered versions of the countable observations in Theorem 4, read at sufficiently deep nested times of the unit tube. At $d=\beta$,
$$
      \dim JE_{\rm mark}=\dim E_\beta-1,\qquad
      E_{\rm mark}=\sum_{|\lambda|\ge q,\ j\ge0}
                                  \mathrm{range}\,U_{\lambda,j}, \tag{16}
$$
in the notation of Track 233 (28).

**Proof.** First allow uncentered tests. The centered expansion of the right side of (15) by spectral projections, including the speed line, is uniform from bounded tests into $L^2$ by Lemmas 2 and 6. The complementary part is $O(2^{-n(d+\epsilon)})$ by the spectral radius formula. On the finite space each term is an exponential times a polynomial. Coefficients of such an expansion are unique by extracting the highest powers at the largest modulus using finite phase averages, then descending. Thus the image lies in $\mathcal R_0 E_d$.

Conversely, fix a reading in Theorem 4 of radius $R$. At times $\pm2^{-jz}/2$ its required price disks in the original coordinates have radius $2^{-j}R$. Choose $j$ so this is at most one. Formula (7) uses the action of the path between these times, the two positions and the two anchored prices, all in the record. The normalized reading is exactly invariant under the genuine shear since the score and actual winning cost acquire the same compensation. It uses no slope at infinity. Its prediction after forgetting the root is
$$
         \mathcal R_0 C^n C_{1/2} C^j L_D F .                  \tag{17}
$$
The extra half is due to the outer duration two. Any fixed unit conversions are understood here. On $E_d$, $C_{1/2}$ commutes with $C$ and is invertible by factoring a sufficiently long power of $C$. The span of the projected path readings is $C$-invariant by further shrinking the recording times. More explicitly take the span in $E_d$ of $Q_d C_{1/2} C^j L_D F$ for all allowed $j,F$. It is invariant and thus invariant under the inverse of $C$ there. It contains every $C_{1/2} Q_d L_D F$, hence all of $E_d$ by Theorem 4. The sum of the constant-in-$n$ polynomial coefficients of the retained bases recovers the projected vector in (15). Injectivity now proves the equality with the full uncentered coefficient space.

The only unit-modulus component is the mean by Track 233 Theorem 11 or the through mixing input for the bounded records. In particular the uncentered speed vector maps to $1$, and subtracting the through mean removes exactly that line. Alternatively power boundedness excludes unit Jordan blocks and convergence on the spanning readings excludes every other unit component. The intertwining in Lemma 6 proves the Jordan assertion and (16). $\square$

The result is valid with the same argument for reversal-even vector observations, taking the equivariant sector. Its unit component is zero by rotation. In particular the comparison at the scalar critical value is between two genuinely invariant experiments. An uncorrected action which changes under shear cannot be appended as a second scalar by this argument.

**Corollary 8 (a direct existence test).** At **one** exactly scaling law satisfying §1, suppose $\dim JE_{\rm mark}=1$ at $d=\beta$. Then all members agree in priced tests and $\kappa_-=\kappa_+$. In particular (A) holds.

**Proof.** Theorem 7 gives $\dim E_\beta=2$. This contradicts the extra direction in §1.3 if another priced law exists. The hypothesis of (A) gives dimension one for the full marked space by Track 233 Theorem 24. Its image is nonzero by Theorem 7 and $a_D$, or Track 233 Theorem 17. $\square$

### 4.4. A smaller four-copy test and the shortcut determinant

Take the countable nested readings above, centered and scaled to be bounded by one, denoted by $B_j$. On the outer pair take $g_i=Jg_i^0$, where $g_i^0$ range over a countable bounded determining cylinder algebra of norm at most one. All four samples below are independent through samples. Equivalently one can use the unprojected $g_i^0$ and refill independently for the inner observation, forgetting the old mark. Set
$$
 N_{ij}(n)=\mathbb E[g_i(p)B_j(V_n)],\qquad
 \mathcal J_n=\sum_{i<i',\,j<j'} 2^{-i-i'-j-j'}
              \left|\det N_{\{i,i'\},\{j,j'\}}(n)\right|^2 .     \tag{18}
$$
Use real probes. Each summand is an expectation on four samples by using two independent samples per determinant. This defines a nonnegative test with no unknown regressor or eigenvector.

**Theorem 9 (fixed-law alternatives).** If $\dim E_\beta=2$, then $2^{4n\beta}\mathcal J_n$ decays exponentially. Otherwise $\liminf_n 2^{4n\beta}\mathcal J_n>0$. Hence a zero lower limit suffices for equality. In the first case every fixed shortcut determinant of *Changing* is $O(h^{2+\delta})$ for some $\delta>0$.

**Proof.** In dimension two the unmarked expansion after centering has only the simple line at $q$, giving a uniform power saving for every minor. In the other case choose $s=\dim E_\beta-1$ rows and columns giving invertible coordinate matrices $A,B$ on the unmarked space, by Theorem 7 and separation. Their block is $A P_2^n B+O(q^n2^{-\epsilon n})$ there. Factor $P_2^n$ on this finite space, with inverse of norm at most $C n^C q^{-n}$ for $n\ge1$. The product of all $s$ singular values of the block is at least $c q^{ns}$. The product of the largest two is at least $c' q^{2n}$ by decreasing order. Its square is bounded by the sum of squared two-row minors. The fixed positive weights in (18) prove the assertion even with Jordan blocks.

For the last statement write the two shortcut columns as $\mu(h) C_h V_B$ using *Savings*. On writing $h=2^{-nz}s_0$ with $2^{-z}<s_0\le1$, the bounded remaining factor commutes with the spectral projection. The leading part is in $\langle w,a_D\rangle$ and the $a_D$ coefficient of the column is $O(h)$ by (3). The rest is $O(h^{1+\delta})$. Expansion of the determinant gives the claim. $\square$


## 5. What can be lost when the root is forgotten?

This section uses the joint expansion of Track 233. One power of spatial magnification is gained on the kernel of $J$. There is a second power if the first position moment also vanishes. The first moment, when nonzero, produces a vector eigenvalue in the ordinary centered operator.

**Theorem 10 (dimension of an invisible mode).** On the genuinely invariant bounded observation of Track 233, let a nonzero marked eigenvector of $K$ in the retained coefficient space satisfy $Ju=0$ and $Ku=\lambda u$, and put $d=-\log_2|\lambda|$. If $d<2$, then
$$
      1<d<2,\qquad
      2\lambda\ \text{is a centered vector eigenvalue}.          \tag{19}
$$
The vector is reversal even and transforms in the ordinary two-dimensional representation of the orthogonal group. Consequently $J$ is injective on the entire marked coefficient space through dimension one, including generalized vectors. Through $\beta$ the only possible kernel requires a vector eigenvalue of dimension at most $\beta-1$.

The proof is given in §§5.1–5.4. The factor $2$ comes from a displacement at the central time. An estimate on an uncentered distance to an independent remote winner would require unjustified moments.

### 5.1. A pure joint coefficient

Use duration two and the notation of Track 233 (29)–(33) in this section only. Denote the winner's position by $X$ and its score by $Y_0$. Write
$$
       f_n(P)=\mathbb E_P[B(V_n)\,\delta_{(X,Y_0)}]
$$
for the ordinary joint kernel with the constants in the prices restored. Here $P$ initially has a common compact box domain containing zero, with continuous prices. Finite unions as in (29) are allowed. The cap, when used, is applied as a multiplier after recording this measure.

Choose $B$ such that the sum of its retained polynomial coefficients of degree zero on the marked space equals $u$. This is possible by the surjectivity argument of Track 233 Theorem 24, applied at a finite cutoff containing $u$. Explicitly the range of this degree-zero map is invariant by (45)–(46), and fitting the powers from finitely many lags recovers each coefficient in that range. Take the cutoff at least $d$. Since $u$ is an eigenvector, the retained marked polynomial for $B$ is just $\lambda^n u$. By Theorem 19 there, the joint polynomial at those orders is exactly
$$
                             \lambda^n G(P,dx,dy).              \tag{20}
$$
It is nonzero on some compact state by (55), exhaustion and continuity of the fitted coefficients. In particular no hidden positive powers of $n$ at $\lambda$ need to be transported. The deeper expansions used below can contain other faster terms.

For each compact state the score marginal of (20) is **zero**. Indeed $Ju=0$ makes the unmarked coefficient vanish. By (15) and Lemma 6 the corresponding centered coefficient at the same base and polynomial order vanishes on all capped compact states. To see the identification before deleting the cap, evaluate $C^n L^{\rm path}B$ at a fixed state with cap $l$. This is exactly $f_n(P)(\mathbb R^2\times(-\infty,l))$. The centered and joint expansions agree by uniqueness. Thus
$$
                         \int G(P,dx,dy)=0
                   \quad\text{as a measure in }y .              \tag{21}
$$
All position integrals in this section are over the full position plane unless indicated. Constants restored from anchoring and common spatial translations just translate the kernel variables. The ordinary experiments obey this fact at each $n$, hence so do their coefficients.

We record two fitting facts. Specify the strict error in a finite expansion as $O(R(P)^{D_1} 2^{-D_0 n'})$ by choosing the desired depth $D_0$ first, then its weight $D_1$ from Track 233 Theorem 14. For fixed $D_0>d$ there are weights $a_i$, $0\le i<m$, depending on that expansion and $\lambda$, which extract the constant coefficient at $\lambda$ in the **offset** variable $i$ and remove the other bases and powers. This is finite Vandermonde interpolation with multiplicities. In particular
$$
 \sum_i a_i f_{l+i}(P)=\lambda^l G(P)
                        + O_{\rm TV}(R(P)^{D_1}2^{-D_0l}).       \tag{22}
$$
The same weights work at $k+l$ in place of $l$. All that is needed for varying states below is the polynomial bound in their size. Also the total variation of $G$ outside $|x|\le L$ for a fixed compact state decreases faster than any inverse power of $L$. In (22) take $l$ a sufficiently large multiple of $\log_2 L$ for the desired order. Use the ordinary stretched exponential displacement tail for $f_{l+i}$ and divide by $\lambda^l$. This proves existence of all the moments used here. On states of polynomial size in $J$ we will apply (22) with **bounded** position multipliers and handle tails of the actual experiments separately.

### 5.2. A local center independent of the winner within a group

We give details of the spatial localization needed for the moment argument. Fix a compact outer input $P$, expose the two arms to step $k$, and measure the remaining gap in its duration-two units. Write $S$ for the unanchored kinetic score of the new prices, now using $|x-y|^2/4$. The new minimum of $S$ is $e$. We will take $J$ of size $2^{\epsilon k}$ for small fixed $\epsilon>0$. All conclusions hold with the same $J$ if $k$ changes by any bounded number of steps. A failure denoted by $O(J^{-\infty})$ is bounded by $C_N J^{-N}$ for every prescribed $N$.

As in Proposition 3, off such a failure the count is $\le J$, the displacement of every chord through $e+4J$ is at most $C\sqrt J$, and all their positions in gap units are of size polynomial in $2^k$. Enlarging the count exponent only requires fixing the geometry below after that choice. Put $R=J^{b+6}$. In four-dimensional pair space define a local rule for a seed $a$, the actual optimal pair on these two faces. Use coordinates relative to $a$ and scores relative to the actual total minimum. Within distance $R$ of $a$ retain the pairs $z'$ such that
$$
                S(z')\le J+\min_{|z''-z'|\le3R}S(z'').         \tag{23}
$$
Join by links of length $<A\sqrt J$ for $A$ sufficiently large. Use the component containing the seed, returning a default if absent or of diameter above $R/2$. Let $c$ be the spatial midpoint of the two coordinates of the center of the smallest enclosing four-ball of this component. Use a clip at $10J$ above the actual score for the readings, requiring also the seed below that clip. On successful applications the comparisons needed in (23) are unaffected by clipping. The rule is measurable as in Track 233 (11), or by compact chains and uniqueness of the enclosing-ball center. On the continuous exposed prices this follows directly from continuity of local minima. For lower semicontinuous data we only apply this rule after a positive exposure, as specified below, so its inputs are continuous.

Every potential seed through $e+J/2$ is retained and comparisons near it see at least that seed. Thus all retained pairs in its search ball belong to the sublevel through $e+2J$. The components there have diameter $O(J^{b+3})$ by following the cover at $4J$. This bound is much smaller than $R/2$. In particular the component of a seed is the same as for the intrinsic rule (23) on the entire sublevel through $e+2J$. A chain starting at the seed cannot even reach the search boundary. The clip has no effect whenever the actual score is within $J/10$ of $e$. Partition the core $\{S\le e+J/2\}$ by these intrinsic components. The same $c_i$ is used for every possible seed of a fixed part. If desired the definition with the clip can explicitly discard pairs with clipped value at the clip, since they cannot enter on these good data. The rule commutes with frame changes, exchanging the faces and orthogonal transformations. In particular $X_{\rm inner}-c_i$ is a genuine invariant under moving frames, with the vector action under rotations.

We state precisely the independent trials used for this partition. For each nonempty core part take the union of closed unit grid squares meeting either projection, using a grid centered at a chosen point of its first projection. Take this same domain on both sides. Translate that point to zero and restore the offsets in the comparison. The domains are compact unions of integer boxes containing zero. They contain all core chords. Different parts are separated throughout the gap by $\gtrsim A\sqrt J$ after decreasing the constant and choosing $A$ large compared with the displacement bound. Indeed different core pairs have four-distance at least $A\sqrt J$, while the two coordinates of every core pair differ by $O(\sqrt J)$. The same separation holds for the unions of the thickened projections. Any chord of score through $e+J/2$ admitted in a restricted problem is a core chord of that same part. The number of parts and the diameters of the domains are bounded by fixed powers of $J$.

The translated group prices, anchored at the grid origin, have size in (29) bounded by $J^{C_3}$, with $C_3$ independent of sufficiently small fixed $\epsilon$. Here it is important to avoid using a polynomial in $2^k$ for this bound. For each core chord use its two optimizing outer arms and compare on the last unit of each arm in gap units. Their displacements there are $O(\sqrt J)$ by the same velocity summation, since the total slack is $O(J)$ in gap units and simultaneous corrections on polynomial balls in $2^k$ are $O((1+k)^C)$ with arbitrary polynomial reliability in $2^k$. Reconnect that arm to any site of the group domain over its last unit. This bounds the price increase by a fixed polynomial in $J$ by the kinetic comparison. For the lower bound pair the new site with the opposite endpoint of the old chord and use $S\ge e$. This loses at most $J/2$ plus the kinetic cost of the new chord, polynomial again. Apply this argument to both faces from a single core chord. This proves the claimed size, since $k^C$ is smaller than $J$ eventually for every fixed $\epsilon$. The argument uses no global upper modulus of the initial prices.

For a fresh filling the winner, its position and score, and the bounded observation $B(V_{l+i})$ in inner units agree with the corresponding winner of independent group experiments up to $O(J^{-\infty})$ in probability, uniformly for $l\ge1$ and the fixed offsets in (22). Here and below $B$ reads only the winning record. To verify this comparison, confine around the core chords within a small fixed multiple of $\sqrt J$. The winning chord and the chords needed for price queries stay in the core with that reliability. In fact the straight trial gives a logarithmic upper error and the filling corrections on the relevant aperture are logarithmic in $2^k$ with that reliability. The count estimate controls larger apertures. At a query within bounded distance of the selected path with time margin bounded below, keep the same two endpoints and connect to the query. In the chord frame the trajectory deviation and additional kinetic cost are bounded by logarithmic powers by the correction bound and kinetic excess. Both optimized arms, and either optimized arm paired with the old opposite endpoint, give trials of the same accuracy. Thus their original pairs are in the same part. This gives agreement of the two anchored prices, including every query of the nested observation, as in Lemma 2. Run the same estimates on the independent group trials, considering only costs within logarithmic slack of $e$ and using an original kinetic minimizer as the joint trial. One may first impose the confined restrictions, then replace by independent full arrays by independence of the separated action data. No independence after conditioning on the winning event is asserted. This is the single-cut comparison, for an actual bounded test at a finite depth. We will pay its error before extracting the coefficient, so no uniform continuation through a first failure is needed here.

### 5.3. Extracting a vector

Define
$$
                m(P,dy)=\int x\,G(P,dx,dy).
$$
Suppose first that some compact $P$ and cap $l_0$ give a nonzero vector $m_0=m(P,(-\infty,l_0))$. At the gap use the bounded vector reading
$$
       F_{J,l}=\big[X_{\rm inner}-c\big]_{4R}\,
                         \lambda^{-l}\sum_i a_i B(V_{l+i}),     \tag{24}
$$
where brackets denote radial truncation, and a default in the center rule gives zero. The $V$ records and all quantities in (24) are now expressed in the gap units. No absolute root coordinate is read. The rule uses the prices on radius $4R$ about the two endpoints, their relative scores, the middle position and the actual chord correction. For a measurable implementation on the full Banach space, put the entire reading in a gap of duration ratio $2^{-z}$ by first exposing from a larger state. Denote its lift, with the original cap, by $v_{J,l}$. Lemma 2 gives
$$
             \|v_{J,l}\|\le C_r J^{C_r}2^{dl}.                 \tag{25}
$$
This avoids any regularity question for (23) at the original faces. In using $C^k v_{J,l}$ the actual smaller gap therefore has width scale $2^{-(k+1)}$. The group construction and the estimates in §5.2 are applied at $k+1$ instead of $k$.

Take $l=\lfloor\epsilon_1 k\rfloor$ and dyadic $J\asymp 2^{\epsilon_2 k}$, with the two small positive parameters to be chosen in that order. For any prescribed $H_0$ we claim
$$
             (C^k v_{J,l})(P,l_0)
                   =(2\lambda)^{k+1}m_0+O(2^{-H_0 k}).         \tag{26}
$$
The depth in (22) is to be chosen after $\epsilon_1,H_0$. The estimate holds on any fixed finite block of consecutive values of $k$ with **the same** $J,l$ and weights.

Here is the verification. First in (24) omit $c$ and the truncation, using $2^{k+1}X$ in the original coordinates. The expectation is (26) by (22) at $k+1+l$ after multiplying by $2^{k+1}\lambda^{-l}$. To use (22) with $X$, truncate $|X|$ at $2^k$, pay the extra $2^k$ in the fitting bound, and remove this truncation by the fixed-state tails following (22). Next subtract the center term. Use the comparison of §5.2 for each of the actual experiments **before** fitting. Restored centers in gap units are bounded by $2^{Ck}$ on the good exterior data. On failure the truncated reading and the uncentered term are controlled by (24) and the ordinary displacement moments at $P$, so the error is arbitrarily small at the requested exponential rate. On success the truncation in (24) is inactive by the diameter and path deviation bounds. In independent group $i$ the center $c_i$ is fixed, the cap and the rivals give a multiplier of modulus at most one depending on the score alone. Apply (22) at $l$ on that group. By (21) the entire extracted center term vanishes.

For precision about the exponents, the weight $D_1$ in (22) can grow with the depth $D_0$. This is why $J^{C_3D_1}2^{-D_0l}$ must be controlled with two independent parameters. The positions in outer units and the removed levels can be bounded by $2^{C k}$ with $C$ independent of both parameters on a sufficiently small fixed range. This follows by the original compact motion bound, division by $2^{-k}$ or $2^{-k\alpha}$, and a fixed polynomial enlargement. The number of groups is $\le J^{C_4}$. Choose $D_0$ with $(D_0-d)\epsilon_1>H_0+C+5$, then $\epsilon_2$ with $(C_3D_1+C_4)\epsilon_2<1$. Choose the polynomial failure orders last. These are the choices meant in (26). All fitting weights have fixed finite cost. This proves (26) with the two parameters.

Take the centered vector space with essential cutoff below $2^{-3}$, and expand $C^k$ down to modulus $2^{-2}$ with a strict remainder there. Choose $\epsilon_1$ small and then $\epsilon_2$ smaller as above, so that (25) costs less than $2^{k/2}$ up to a constant. If $2\lambda$ is absent, apply the fixed shift polynomial killing all retained vector terms over a block of consecutive $k$'s. The inputs (24) are frozen on the block. The left side of (26) then costs $O(2^{-3k/2})$. The main term on the right is multiplied by the nonzero value of that polynomial at $2\lambda$ and has order $2^{(1-d)k}$, a contradiction for $d<2$ and $H_0>2$. Thus $2\lambda$ is a vector eigenvalue. Power boundedness and the absence of a unit vector mode from Theorem 7 give $d>1$.

### 5.4. Why a first moment must survive

Suppose now that $m(P,dy)=0$ for every compact state as above. This follows from vanishing for all caps since half-lines determine finite measures. Take an outer compact state, a bounded smooth position test $\phi$ with bounded first two derivatives, and a bounded score multiplier $\chi_0$ of norm at most one. Form
$$
       \lambda^{-l}\sum_i a_i \int\phi(x)\chi_0(y)\,
                                             df_{k+l+i}(P).
$$
It equals $\lambda^k\int\phi\chi_0\,dG(P)$ up to an arbitrarily small exponential error by (22). Use §5.2 at $k$ with $l=\lfloor\epsilon_1 k\rfloor$, $J\asymp2^{\epsilon_2 k}$. In the independent comparison, expand $\phi$ at the restored location of each group's grid origin. The constant and linear terms vanish at the fitted coefficient by (21) and the assumed zero first moment. The position relative to the grid origin in inner units may first be cut to $J^{C_5}$ for a fixed large $C_5$. Here the trial on the compact domain gives confinement with stretched exponential error past that radius, uniformly on the good group data by the polynomial sizes. For the linear term in the fitted coefficient, the same tail bound to any inverse power follows by (22) at an arbitrarily late multiple of $\log_2 L$ for $L\ge J^{C_5}$, absorbing $J^{C_3D_1}$ in a power of $L$ and then summing dyadic tails. Thus the truncated terms can be fitted with bounded multipliers, and the first moment of the coefficient restored. The quadratic remainder on the actual trials costs at most
$$
                   C\, 2^{dl} J^{C_6}2^{-2k}
$$
including the number of groups. Choose $\epsilon_1$ so $d\epsilon_1<(2-d)/4$ and then the fitting depth as in §5.3. Choose $\epsilon_2$ smaller still so $C_6\epsilon_2<(2-d)/4$ and the fitting errors are negligible, including the cost $J^{C_5}$ of the truncated linear term. It follows that $\int\phi\chi_0\,dG(P)=0$ for every such test. This contradicts nonvanishing of (20). Theorem 10 follows, since any nonzero invariant kernel on a finite-dimensional generalized space contains an eigenvector. $\square$

**Corollary 11.** At $\kappa=7/29$, a scalar invariant mode of modulus at least $2^{-5/6}$ on Track 233's bounded observation is visible after forgetting the mark and corresponds to an eigenvalue of the centered interval operator on the quotient by speed. The converse holds, including multiplicities. A scalar mode lost through dimension $11/9$ requires a vector of positive dimension at most $2/9$.

This pinpoints the role of the mark in the proposed use of `ties.tex`. There can be no separate obstruction from a mark-only mode at the proposed $5/6$ threshold in this experiment. The conclusion does not exclude an unmarked mode at that threshold. Nor does it assert that arbitrary switching marks or a constrained minimizing experiment belong to this observation class.


## 6. A recurrent law, with no scaling hypothesis

Here the step is a halving of time. For $h_n=2^{-n}$ put $\mu_n=\mu(h_n)$ and let
$$
          B_n(F;P)=C_{h_n}^D L_{D_{h_n}} F(P).
$$
It is the expectation of (7) for the actual winning chord across the short gap, with the cap indicator as in (8). Take single uncapped outer trips and use the determinate countable readings in Theorem 4. For three such prices and two readings define
$$
      D_n(P_1,P_2,P_3;F,G)
       =(\mu_n/h_n)^2\det[1,B_n(F;P_i),B_n(G;P_i)]_{i=1}^3.    \tag{27}
$$
For comparison put
$$
      D_n^{\rm sale}=h_n^{-2}
             \det[1,A_{h_n}^D(B;P_i),A_{h_n}^D(B';P_i)] .      \tag{28}
$$
Use the original averaging and volume normalization in *Changing* (sale), with rational lists. In particular (27) does not integrate a shortcut over the plane.

**Theorem 12 (frequency of an obstruction).** Let $D$ be forward dyadically recurrent as in *Changing*. Suppose that the one-model family has two distinct laws in the priced tests. For every $a>0$, for each of (27) and (28) there are a finite collection of rational experiments and $c>0$ with the following property. Let $X_n$ be the largest absolute normalized determinant in that collection. Then
$$
 \limsup_{N\to\infty}\frac1N\#\{0\le n<N:X_n<c\}
                               \le\frac{2}{a+2}.                \tag{29}
$$
Moreover for all sufficiently large $N$,
$$
                     \max_{0\le n<N}2^{-a(N-1-n)}X_n\ge c.     \tag{30}
$$
Consequently if, at one such $D$, all fixed experiments of either kind tend to zero on a common subsequence of **positive upper density**, the equality $\kappa_-=\kappa_+$ holds. The constants need not be uniform in the experiments or in $a$.

The proof also gives a single subsequence test using exponentially weighted past values. Enumerate the determinants of either kind, write $Z_n=\sum_{i\ge1}2^{-i}\min(1,|D_{n,i}|^2)$, and use the version without truncation but with summable weighted experiment bounds if the scale of large determinants is needed. Precisely, choose numbers $c_i>0$ with $|D_{n,i}|\le c_i 2^{2n}$ for all $n$, from (9) or the fixed-list bound of *Savings*. Then
$$
   \liminf_{N\to\infty}\sum_{n<N}2^{-2a(N-1-n)}
                  \sum_{i\ge1}\frac{2^{-i}|D_{n,i}|^2}{1+c_i^2}=0
                \quad\Longrightarrow\quad\kappa_-=\kappa_+.     \tag{31}
$$
Indeed (30) contradicts this using only finitely many strictly positive weights. For the bounded version $Z_n$, vanishing of the lower Cesàro mean suffices by (29). The upper-density assertion is stronger than a test requiring convergence on the entire sequence. It retains a common set of times for the fixed probes.

### 6.1. Choice of rows and times

Set $D_m^\circ=D_{2^{-m}}$, $C_{m,n}=C_{2^{-(n-m)}}^{D_m^\circ}$ and $T_{m,n}=(2^{n-m}\mu_{D_m^\circ}(2^{-(n-m)}))C_{m,n}$. Choose a squeeze exponent $L$ much larger than $a+2$ and then the large count and agreement powers as specified below. Use two linear combinations $\ell_1,\ell_2$ of the same three uncapped single rational price evaluations annihilating $w_D$, and put
$$
 R_n(f,g)=\det\begin{pmatrix}
          \ell_1 T_{0,n} f&\ell_1 T_{0,n}g\\
          \ell_2 T_{0,n} f&\ell_2 T_{0,n}g
             \end{pmatrix}.                                    \tag{32}
$$
They can be chosen so the norms of $R_n$ are bounded below by a positive constant for all $n$. In the nonfixed case use (3), the independence at recurrence and Lemma 5. In the fixed case in priced tests use the time-step version of §1.3. On the quotient by speed there is the amplitude line and a further spectral direction of modulus at least $2^{-(1-\kappa)}$ for $C_{1/2}$. Choose an invariant two-dimensional subspace there containing the amplitude line, over the complex numbers if necessary, by taking an eigenvector in the quotient by that line and lifting it. The determinant of the rescaled action on this plane has modulus at least one, also in the Jordan case. Choose two evaluation differences separating it by Lemma 5. At a fixed point in priced tests the centered operators in this argument can be identified as in *Changing* §2, since the one-face transition kernels are determined by the priced tests. The product rule uses the same priced score laws. No assumption on identification of the auxiliary winner observations of two laws is needed.

For the counting argument use the equivalent norm
$$
          \|f\|_{E,\#}=\sup_{u\ge1}\|C_{1/u}^{E_u} f\| .
$$
It dominates the original norm by the term $u=1$, is bounded by a fixed multiple of it for these spaces, and makes every $C_{m,n}$ a contraction by composition. This prevents a one-step norm constant depending on $L$ from entering the density estimate. Write $L_n=\|R_n\|_\#$ in bilinear norm. We have
$$
                L_n\ge c_0,\qquad
          L_{n+1}\le(2\mu_{n+1}/\mu_n)^2 L_n .                 \tag{33}
$$
The second bound has a variable factor. To get a one-step bound independent of large space parameters one can also normalize the norm by a bounded cost weight. Define
$$
       d(E)=\sup_{0<t\le1}\mu_E(t),\qquad 1\le d(E)\le C .
$$
Then $\mu_E(s)d(E_s)\le d(E)$ for $s\le1$. Use $L'_n=d(D_n^\circ)^2 L_n$. Thus $L'_{n+1}\le4 L'_n$ and $L'_n\ge c_0$.

Call $n$ a record if $2^{an}L'_n$ is at least all earlier values. The running maximum of its base-two logarithm increases only on records, by at most $a+2$ per step. It is at least $aN+\log_2 c_0$ at $N$. The lower density of records is at least $a/(a+2)$. At these times
$$
                     L_i\le C\,2^{a(n-i)}L_n\quad(0\le i\le n).
                                                                    \tag{34}
$$
It will suffice to prove that a finite collection of measured determinants at $m=n-1$ is at least $c_1 L_n$ in maximum absolute value, on all sufficiently large records. Indeed the last record at or before $N$ has $L'_n\ge2^{a(N-n)} L'_N$, giving (30) as well.

### 6.2. Approximating nearly extremizing columns

Suppose such a finite collection does not exist. Along records tending to infinity the measured determinants divided by $L_n$ at $m=n-1$ then go to zero for every fixed pair of readings, by enumeration. Choose $f_n,g_n$ in the unit ball with $|R_n(f_n,g_n)|\ge L_n/2$, and write
$$
 \Lambda_n=L_n^{-1}R_m,\quad E_n=D_m^\circ,\quad
          u_n=C_{m,n}f_n,\quad v_n=C_{m,n}g_n.
$$
Then $\|\Lambda_n\|\le C$, $|\Lambda_n(u_n,v_n)|\ge c_2>0$, and for each $0\le j\le m$
$$
 |\Lambda_n(f,g)|\le C 2^{(a+2)j}
                 \|C_{m-j,m}f\|\,\|C_{m-j,m}g\| .               \tag{35}
$$
All norms can now be the original norms. The uniform two-power bound gives the displayed growth factor.

We include the parameter choice for passing from (11) to (35). Put $B_0=a+2$ and choose $L>B_0+4$. For either approximation error $U=u_n-V_J$ or its analogue for $v_n$, (10) and the strong bound of *Centered* yield
$$
          \|C_{m-i,m}U\|\le C_r(J^A+2^{-i\sigma r}J^{Ar}).
$$
Take $i_0=K_0\log_2J$ with $K_0>A/\sigma+1$ an integer, $J$ dyadic. On any sufficiently large fixed block length $N$ divisible by four use the squeeze of *Changing*, with exponent $L$,
$$
 \|C_{m-i-N,m}U\|\le 2^{-LN}\|C_{m-i,m}U\|
       +C_N\sup_{P\in\mathcal K_N}|C_{m-i-N/4,m}U(P)|.
$$
The proof using *Centered* allows the larger exponent by choosing the count drift and agreement exponents accordingly. Choose $K_1$ with $(L-B_0)K_1>B_0 K_0+A+2$, then $K_2=K_0+K_1+2$ and $P_0>B_0K_2+2$. Choose $r$ in (11) before fixing $N$ and the box. At $j=i_0+N\lceil K_1(\log_2J)/N\rceil$ the result is
$$
                    2^{B_0 j}\|C_{m-j,m}U\|=o_J(1)             \tag{36}
$$
uniformly once $m\ge j$. All limits here take $n$ large first at fixed $J$. For (28) use instead the local measurements and approximants of *Changing*, uniform approximation lemma. Their bounds are exactly (10)–(11) with the same freedom of choosing $r$. Its proof uses a fixed large $b$ with $\sigma(b-2)>3$ and the squeeze exponent only in the initial drift choice. Increasing that choice for $L$ leaves the polynomial degree independent of sufficiently large $r$.

By (35)–(36), replacing $u_n,v_n$ by the respective approximating measurements $U_{J,n},V_{J,n}$ gives
$$
       \liminf_{J\to\infty}\liminf_{n\to\infty}
                            |\Lambda_n(U_{J,n},V_{J,n})|>0 .     \tag{37}
$$

### 6.3. Freezing the observations

For clarity we give the compactness argument for (27), since a bounded measurable test depending on $E_n$ is not a fixed cylinder. For arbitrarily large fixed $d$ divisible by four, $\Lambda_n$ can be approximated in bilinear norm with error $C2^{-(L-B_0)d}$ by a sum of two products of linear combinations of evaluations
$$
                         (C_{m-d/4,m}f)(P_i).                  \tag{38}
$$
The number of evaluations, their coefficient sums and their boxes are bounded in terms of $d$. Indeed apply (35) and the finite-test squeeze to a contraction of the bilinear form with a fixed bounded argument. Hahn–Banach on the graph of the finite evaluation map gives a sum of a small functional and the indicated linear combination. Use the determinant identity
$$
 \Lambda_n(f,g)=
 \frac{\Lambda_n(f,v_n)\Lambda_n(u_n,g)-
       \Lambda_n(f,u_n)\Lambda_n(v_n,g)}{\Lambda_n(u_n,v_n)}
$$
to obtain (38). The approximate factors have bounded functional norms by the error estimate.

Pass to a common subsequence for the finitely many data at each $d$, all fixed time ratios of the array laws, and uniform convergence of $u_n,v_n$ on each compact offer box. The latter follows from *Centered* Lemma 6, and the cap derivatives converge by interpolation on bounded finite alternatives. For a fixed integer radius $R$, (38) applied to (8) gives measures on a pair of spaces of continuous clipped scores. For bounded continuous readings the pairings converge to those of finite signed measures $\omega_d$. Indeed the outer developments in (38) have fixed positive durations. On large compact sets the arrays can be coupled to converge uniformly, and so can the developed prices by compact minimization. Kinetic confinement removes the truncations, uniformly for the converging prices. Uniqueness of the minimizing path and atomlessness at the cap give convergence of the winning chord, its score and the clipped scores in its frame. For independent lists the winning index also stabilizes. Use the symmetry averages in the measures. These arguments use only weak convergence at fixed ratios.

For readings of norm at most one the error between two such limit measures on products of continuous functions is at most $C_{R,r}2^{-(L-B_0)\min(d,d')}$. By approximation in the absolute marginal measures the same bound holds on products of bounded measurable readings. In fact the measures are Cauchy in variation. The first-factor space of the difference has dimension at most four. Choose a basis of unit variation norm with coefficient functionals of norm one, by maximizing absolute determinant over unit vectors there. Each second-factor measure then has variation bounded by the product estimate, by contracting with a bounded measurable function on that factor. Summing costs at most four. Write $\omega$ for the limit. The assumed convergence to zero of the normalized determinants on fixed cylinders forces $\omega=0$ by (38) and measure determination. The rows in (32) are exactly a fixed nonzero multiple in determinant of the three evaluation rows with the constant column adjoined.

For fixed $J$, apply this conclusion at a radius larger than required for (12). The readings in $U_{J,n},V_{J,n}$ have almost everywhere limits in the preceding coupling, given by (12) with the limiting data. To verify this, use continuous scores translated to the winning pair and value zero. At almost every $j$ the compact sublevels in the calculation vary continuously in Hausdorff distance under uniform convergence. Distances from a countable dense set to the nested compact sets have at most countably many discontinuities, using a fixed large distance for the empty set. Sandwich between nearby levels. At almost every joining parameter $a$ the components correspond and converge, since their number is finite and monotone near that distance. Compare chains at slightly smaller and larger joining distances. The seed belongs to the corresponding component unless it is on its threshold, another null set in $j$. For any retained component the projected offers converge in the compact offer topology by uniform convergence on compact sets in the winning frame. One can split the scores by fixing an opposite coordinate at zero before clipping on these compact sets. The actual crossed values required for the reading are recovered as in §3. Cap derivatives converge by box interpolation and densities by Lemma 1. The diameter and density cutoffs are continuous, including where the term is set to zero. A component reaching the observation boundary is discarded already inside it. Thus the limits are bounded measurable functions of the clipped scores alone, and bounded convergence applies at each fixed $J,d$.

The limsup in absolute value of the pairing in (37) is therefore at most $C_{J,r}2^{-(L-B_0)d}$ plus the absolute integral of the limiting readings against $\omega_d$. Let $d\to\infty$ to contradict (37). In the case (28) use *Changing* §§4–5's local score measures with the survival integral in place of (8). In that proof the same finite-rank comparison (38) has the new exponent $L-B_0>0$, and the fixed indicator constraints have null boundaries by integration in the threshold. No other step changes. In particular the hypothesis is used only at $m=n-1$ **after division by $L_n$**. The two measured columns there equal the corresponding normalized shortcut columns by *Changing* (unit). This proves the required finite detection on records and Theorem 12. $\square$


## 7. A hard constraint with an interior observation

There is a further transfer to the switching problem. The distinction between an unconstrained minimizer and a minimum constrained at the middle plane is essential. For an interior observation of a genuinely constrained minimum, one can retain the outside rival as an independent **scalar** after a short additional exposure. One need not assume a Markov description starting from the constrained winner.

Work at the scaling law of §4 with the joint input of Track 233. On $[-1,1]$ use a single trip with continuous prices on compact supports. Require
$$
          X(0)\in U
$$
in the optimization, for a prescribed nonempty compact $U$. Write $X_U$ for the middle site and $M_U$ for the minimum. The observation $B(V_n^U)$ is made on this winning path. Its price queries are the two ordinary incoming prices from the end supports, exactly as for $V_n$. The only hard constraint is at zero in choosing the path. Conditional on the fixed prices the two slabs are ordinary. No side information concerning the fresh slabs is allowed. The uniqueness argument of §2 works by taking a separated subinterval away from time zero and including the constraint in the exterior.

For any fixed $A$ permit an aperture, absolute price bounds after subtracting known constants, and a bound on the radius of $U$, all at most $(2+n)^A$. Use a position weight $|\chi|\le1$ supported in
$$
           U_\delta=\{x\in U:\mathrm{dist}(x,U^c)\ge\delta\},
                   \qquad \delta\ge(2+n)^{-A}.                 \tag{39}
$$
Tests, supports and prices can depend on the exterior. Measures need not be normalized after applying $\chi$.

**Theorem 13 (transfer of a strict rate).** Suppose $JT_n$ has no nonconstant invariant coefficient of dimension $\le g_0$, where $0<g_0<1$. Then for some $g>g_0$, uniformly in the data above and bounded genuinely invariant observations,
$$
 \left\|\mathbb E\left[\chi(X_U)
       \big(B(V_n^U)-\Pi B\big)\delta_{(X_U,M_U)}\right]\right\|_{\rm TV}
                   \le C_A 2^{-ng}\|B\|_\infty.                 \tag{40}
$$
In particular this hypothesis at $g_0=\beta-\alpha$ is a condition on the **centered interval** spectrum alone. It imposes no simplicity condition at $q$.

In the absence of the spectral hypothesis there is an unconditional form. For fixed data and a fixed positive interior margin, the weighted joint experiment, as a function of $n$, has a finite exponential-polynomial expansion to any prescribed finite depth, using only the ordinary joint bases and at most their ordinary polynomial degrees. The assertion is about measures at that fixed input. It does not assert that the coefficient maps to all constrained inputs have finite rank.

**Proof.** By Theorem 10 the spectral hypothesis through $g_0$ removes the corresponding marked coefficients. Track 233 Theorems 14 and 19 then give for ordinary trials with size $R(P)$ in (29) there
$$
              \|f_l(P)\|_{\rm TV}\le C R(P)^D 2^{-g_1 l}
                                             \|B\|_\infty       \tag{41}
$$
for centered $B$ and some $g_1>g_0$. To see the strict margin, work first to a larger finite depth and use finiteness of the retained list. The only possible score or position terms missing from the marked expansion vanish by Theorem 19. We prove a comparison which uses (41) only after finding a separating region.

**Step 1. Motion and the deterministic constrained score.** Set $k=\lfloor\epsilon n\rfloor$, $b_0=2^k$, $h=b_0^{-z}$, $w=b_0^{-1}$ and $q_h=b_0^{-\alpha}$. Here $0<\epsilon<1$ is fixed and will be taken small. Expose both arms to times $\pm h$ with prices $p_h,g_h$ in original units. Consider
$$
 L_h(x,v,y)=p_h(x)+g_h(y)+
                  (|x-v|^2+|y-v|^2)/(2h),\qquad v\in U ,
 \quad e_h=\min L_h .                                          \tag{42}
$$
For any fixed $Q$ the following statements have failure $O(2^{-Qn})$. Powers of $2+n$ below are finite and may be increased a fixed number of times. I write $P_n$ for such a polynomial bound, allowing enlargement. The relevant spatial positions, absolute total scores and the deterministic minimum are bounded by $P_n$. At the central two halves, the difference between the true two-leg score and (42) on this aperture is at most $q_h P_n$. All competitive middle sites thus belong to
$$
   \mathcal A=\{v\in U:\exists x,y,\quad L_h(x,v,y)\le e_h+q_h P_n\},
                                                                    \tag{43}
$$
with the polynomial chosen in advance to cover the required comparisons. In particular $|x-v|+|y-v|\le\sqrt h P_n$. The same order of deviation holds on both central path legs.

For these estimates apply the simultaneous correction bounds, taking the stretched exponential coefficients at most $n^{C}$ with $C$ large. In small slab units the logarithm of the aperture is $O(n+\log(2+P_n))$. A fixed allowed trial through a site of $U$ bounds the minimum above by a polynomial. The lower bound by kinetic energy minus logarithmic errors confines all low trials in a polynomial ball, including an extra cut at any maximal excursion. This reasoning also applies to the exposed arms with a kinetic gap at the center. In particular for $h<t<1/2$ each trial in (43), with its optimizing outer arms, has positions at $\pm t$ within $\sqrt t P_n$ of $v$. Insert cuts at those times in the kinetic estimate. The power here can be fixed independently of a later large polynomial exponent in $1/t$, since the original-unit correction bound on subintervals is simultaneous. All these assertions about (42)–(43) involving only the exposed arms are properties of the exterior.

**Step 2. Few candidates in the buffer.** Put $s(v)=\mathrm{dist}(v,U^c)$ on the whole plane. We claim that the part of (43) with $\delta/4\le s(v)\le 3\delta/4$ is covered by at most $b_0^\eta$ disks of radii $\sqrt h P_n$, for any fixed $\eta>0$, with the stated reliability. We can assume $U_\delta\ne\varnothing$ and $\delta\le P_n$. The assertion is local to this buffer. A count bound on the constrained boundary is unnecessary.

Cover the buffer by polynomially many disks of radius $\delta/100$ with centers in the buffer. Use, for example, a maximal separated net. Take $t=(2+n)^{-D_2}$ with $D_2$ so large that $\sqrt t P_n\ll\delta/100$, using the preceding motion power. For each disk make an **ordinary** patch problem on $[-t,t]$ with the already evolved prices at $\pm t$ restricted on both faces to the concentric disk of radius $\delta/20$. These prices depend only on the slabs outside $[-t,t]$. Expose this patch problem to $\pm h$, with a straight kinetic chord in the gap.

If a candidate in (43) is in the small disk, its two arms pass the patch restrictions. Straightening its middle through-chord cannot increase the deterministic cost. Conversely any patch trial with straight gap of cost at most $e_h+q_h P_n$ has its middle inside $U$. Indeed from either restricted endpoint its motion is at most $\sqrt t P_n$ by the same kinetic argument, including the straight piece. It therefore supplies a legitimate trial in (42), so its cost is at least $e_h$. It follows that the candidate's pair is within $q_h P_n$ of the ordinary patch minimum at the gap. This proves the comparison also when some cheaper constrained trial lies far outside the patch.

In $t$ units the initial counts of the patch problems are polynomial in $n$ by aperture alone. Apply the count drift from §1, conditionally on the prices at $\pm t$, to the exposure with remaining ratio $h/t$. All fixed moments of the child counts cost at most a polynomial in $n$. Thus the child sublevels through polynomial slack in gap units are covered by at most $b_0^\eta$ balls in total, using Markov's inequality at an arbitrarily high fixed moment and paying for all disks. One can first use $\eta/2$ to absorb polynomial factors. Their radii in original units are $wP_n$. The actual $v$ is within $\sqrt h P_n$ of the corresponding endpoints. This proves the claim. The prescribed high moment may depend on $Q/\epsilon$. No independence between overlapping patches is needed.

**Step 3. Separating the competition.** Choose $\eta<z/2$. By the Lipschitz bound on $s$, the union of intervals of width $C\sqrt h P_n$ about the depths of the covering centers has length $o(\delta)$. The polynomial width here can include larger motion margins from the fresh fillings. Hence there exists
$$
                     r\in[\delta/3,2\delta/3]
$$
with no candidate depth within $10\sqrt h P_n$ of $r$, increasing the width in the preceding deletion. Choose such an $r$ measurably from the exposed data, for example by testing a sufficiently fine rational grid against the compact set (43). The widths can be chosen in the following order. First fix the polynomial cost allowance in (43) to dominate the score errors on the original aperture, then the motion and query margins, then the deletion width. Increasing widths after (43) needs no additional candidate bound.

Use an inside trial with both face sites at $\pm h$ restricted to $\{s>r\}$, approximating that region from inside by a finite union of closed grid squares of side $w$ wholly contained in it. All sites deeper by at least $3w$ are included. Keep **no** middle constraint in this trial. Use an outside competitor with middle in $U$ on the shallow side, keeping the original exterior prices and confining the central paths to the shallow side with a positive separating margin. More explicitly write $L=\sqrt h P_n$ for the final motion margin. For the inside comparison first confine the central paths to $\{s\ge r+2L\}$, and for the outside use $\{s\le r-2L\}$. An empty confined competitor has score $+\infty$.

The following verification is useful. Every original winning trial is on one of the two sides with a margin of at least $10L$ at its middle, by (43), hence is retained on its side. A low trial of the **unconfined inside** problem, meaning one beating $e_h$ plus the ordinary error allowance, is within $L$ of its face sites over the central interval. Its middle must belong to $U$ since $r\gg L$. Its score in (42) is therefore in the allowed range. It cannot be in the deleted depth band, and thus stays on the deep side with the required margin. Conversely any outside confined trial is an allowed original competitor. These facts preserve the winner and its score. If the inside domain is empty the weighted report is zero on success.

For price queries of an inside winner, at the queried times strictly inside $[-h,h]$ the paths to the queried points can use the original two face sites as trials. The distances from them are $O(\sqrt h P_n)$ and both time margins are $\gtrsim h$ for all large $n$. Their arm costs above the face prices are polynomial in $n$. The individual face prices have a polynomial lower bound on relevant apertures, with the global logarithmic correction bound controlling larger deviations. Thus any optimizing arm for such a query also stays within $\sqrt h$ times a fixed polynomial of the middle site. This justifies the query margin in $L$, simultaneously over the observation. In particular on an inside report the ordinary anchored prices and the recorded path and action all agree. An outside winner contributes zero because $\chi$ is supported at depth at least $\delta$.

The confined fields on the two sides are independent conditional on the exposure. Couple the inside field to a full ordinary array by restoring its unrestricted marginal, independently of the outside scalar. Charge the same confinement errors in that full array. The geometry defining the separating band depends only on the exterior, and the fresh-array correction errors have been paid on both marginals. Thus equality of reports fails with probability $O(2^{-Qn})$. This comparison keeps any possible outside winner in the minimum. It does not assert that restricting the two prices alone enforces a middle constraint.

**Step 4. Fitting or estimating the result.** Translate a grid site of the inside trial to zero. Its allowed set in inner units is a finite union of integer boxes containing zero. Its size in Track 233 (29) is $\le b_0^{C_7}(2+n)^{C_8}$ on the good exterior data. Indeed its radius is at most $w^{-1}P_n$, and the prices after anchoring are at most $q_h^{-1}P_n$ there, by a fixed original offer on each arm for the upper bound. $C_7$ is independent of $\epsilon,Q$. The outside trial only multiplies the inside measure by a survival function of the score. Restore position and price units and apply $\chi$. All these operations have variation norm at most one. From (41) the variation in (40) is at most
$$
   C\|B\|_\infty\big(2^{-Qn}
          +(2+n)^{C_8 D}2^{C_7 D k}2^{-g_1(n-k)}\big).
$$
Take $Q>g_1$ and then $\epsilon$ sufficiently small. This proves (40).

For the unconditional assertion fix the data, an observation and a target depth $d$. Take the ordinary joint expansion through $d$ with a strict margin and let $P(S)$ be the monic polynomial in the forward shift killing its retained exponentials with their multiplicities. Apply the same construction at $n$ and all offsets in $P$, using the same exterior cut $k$, the same list and independent competitor, and the same weight. The polynomial applied to the weighted sequence is $O(2^{-(d+\epsilon')n})$ in variation by the previous estimate with the ordinary remainder in place of (41). This implies the asserted expansion in the Banach space of measures. Indeed solve the inhomogeneous recurrence for an exponentially small particular solution by inverting each factor $S-\lambda$ on that remainder via
$$
                b_n=-\sum_{j\ge0}\lambda^{-j-1}a_{n+j}.
$$
It satisfies $b_{n+1}-\lambda b_n=a_n$, and preserves the strict error since $|\lambda|\ge2^{-d}$. Subtract the particular solution and solve the finite homogeneous recurrence. The argument works in operator norm on bounded tests as well. $\square$


### 7.1. Smooth score weights and pure switches

The position weight in Theorem 13 can include an arbitrary selection of the interior middle site. To differentiate in the price keep it independent of the **score**. The following corollary isolates the price-density work still needed.

**Corollary 14.** Assume the spectral hypothesis of Theorem 13 with $g_0=\beta-\alpha$. For a fixed number $N$ of conditionally independent trials of that theorem let $W_i=W_i(V_n^U)$ be bounded genuine invariant marks, $|W_i|\le1$, and $0\le\chi_i\le1$ as in (39). Different marks and trials are allowed. Put $\varepsilon=2^{-n\alpha}$ and $m_{i,j}=\mathbb E_\Pi W_i^j$, $m_{i,0}=1$. Let $p_i$ be the subprobability density of $M_i$ weighted by $\chi_i(X_i)$, and $p_{i,j}$ the density weighted also by $W_i^j$. For any fixed derivative and weight orders $s,L$, and $0\le j\le4$,
$$
  \int(1+|y|)^L
       |\partial_y^s(p_{i,j}-m_{i,j}p_i)(y)|\,dy
                      \le C_{s,L}2^{-n g'}                     \tag{44}
$$
for some $g'>g_0$. Use the bounded price normalization of §7, or translate the weight along with any restored offsets. For $F(y)=\min_i y_i$, or a bounded test, write
$$
 f(b)=\mathbb E\left[F(M+b\varepsilon W)\prod_i\chi_i(X_i)\right]
$$
given the common exterior. Then for some $g''>g_0$,
$$
 \begin{aligned}
 f(1)-f(0)-f'(0)
   &=\sum_{2\le |j|\le4}
      \varepsilon^{|j|}\left(\prod_i\frac{m_{i,j_i}}{j_i!}\right)
       \int F(y)\prod_i(-\partial_{y_i})^{j_i}p_i(y_i)\,dy\\
   &\hspace{8mm}+O(2^{-n(2\alpha+g'')}).
 \end{aligned}\tag{45}
$$
The expectation is unnormalized, including on the left. For the minimum the subtracted first derivative is the weighted expected perturbation of the original winner. Large known offsets can equivalently be built into $F$ after subtracting their minimum.

**Proof.** The variation estimate without derivatives or weights follows from (40) applied to $W_i^j$. For the regularity assertion consider the joint law of $(M_i,W_i)$ weighted by $\chi_i$. Split off a fixed duration on the incoming side, say $[-1,-3/4]$. Restrict the join there to radius $L_0$ larger than a fixed polynomial in $n$. The winner and the queried price arms are unchanged outside a failure of probability $C_K L_0^{-K}$ for every $K$. This follows by the large-aperture kinetic escape estimate, applying the query comparison of §7 also on the original unit scale. For a queried arm the outer start and the queried point are in a fixed fraction of this aperture on success. Its entire duration is bounded below. For large $n$ the record lies strictly after the split. Translating the array of that first slab by a scalar translates the score by exactly the same scalar and leaves the path, anchored price increments, weight and mark unchanged. For an estimate through order $m$ subdivide this first slab into $m+1$ fixed positive pieces and restrict all their joins to the same ball. The same escape estimate applies. Translate the arrays in separate pieces by independent scalar parameters. The resulting joint measure is translated in the score by the **sum** of these parameters, so its order-$s$ scalar derivative for $s\le m+1$ is the mixed derivative once in each of $s$ distinct parameters. Independence, the first variation bound on each array law and pushforward give a polynomial bound in $L_0$ at any fixed order. The middle constraint and the rule for the location weight never enter this array derivative. This argument uses just the fixed-order scalar input of §1.

Telescope the restrictions at $L_0,2L_0,\ldots$. The variation of each difference is $O_K(L_0^{-K})$ and its derivative of order $s+1$ costs a fixed polynomial. Approximate the $s$th derivative by differences at step $L_0^{-B}$, with error at most $C_s L_0^{-B}$ times that polynomial. Take $B$ and then $K$ arbitrarily large. This proves polynomial bounds in $n$ for every fixed derivative of the true joint measure. The same argument gives the bounds with any fixed powers of price by the ordinary score tails and the bound on marks, as in *Ties* (smooth). Explicitly, on $|y|>2(s+1)L$ estimate a difference at step $L^{-B}$ by $C_s L^{Bs}$ times the original mass above $L$. The derivative approximation error in unweighted variation is at most $C_s L^{-B}$ times the next derivative norm. Take $B$ larger than the weight order plus two and sum dyadic shells using sufficiently high price moments. The estimates are uniform conditional on the specified exterior. 

To see (44), apply an order-$m$ accurate difference formula for derivative $s$ at step $2^{-\eta n}$. Interpolate the translates at $s+m$ distinct fixed multiples of the step and use the integral remainder. Its $L^1$ error costs $C 2^{-\eta n m}$ times the variation derivative of order $s+m$. The main bound from (40) costs $C 2^{\eta n s-ng}$. A polynomial price weight costs at most an arbitrarily small exponent by restricting first to $|y|\le2^{\eta' n}$ and using higher moments on the tail. Take $\eta,\eta'$ small and $m$ large. This yields a strict margin. Smooth densities follow from the variation derivative bounds, for example by scalar convolution and passing to the limit.

Taylor expansion in translations of the independent joint measures, through total degree four as in `ties.tex` Theorem 4 (raw), gives the right side before replacing $p_{i,j}$ by $m_{i,j}p_i$, with remainder $\varepsilon^5 2^{o(n)}$. This is an identity of translated measures, so differentiation of a kink of $F$ pointwise is unnecessary. The first derivative for the minimum follows by uniqueness and bounded marks. Replace the weighted densities using (44). Each term has degree at least two and the number of trials is fixed. Since $3\alpha>\beta-\alpha$, choose $g''$ strictly between $g_0$ and $\min(g',3\alpha)$, absorbing polynomial factors. This proves (45). $\square$

The absence of derivative corrections to $m_{i,j}p_i$ in (44) uses the **joint** position and score estimate and genuine invariance of each bounded mark power. It is not inferred by truncating a characteristic function at frequency $O(\varepsilon^{-1})$. A mark outside this class may need the nonconstant polynomials of *Ties*. For two trials the degree-two coefficient in (45) for the minimum is
$$
        -\tfrac12(m_{1,2}+m_{2,2}-2m_{1,1}m_{2,1})
                                      \int p_1(y)p_2(y)\,dy .   \tag{46}
$$
This follows by integrating the second distributional derivatives of $\min(y_1,y_2)$. In particular the density at ties is still present. With the shell normalization in *Ties* §5 the **error** in (45) is summable with a strict margin. The displayed price terms require their own calculation. The subprobability formulation gives no division by a small probability of an interior event, and no gain equal to that probability is asserted for the error.

## 8. Two independent fillings after a single calibration

Here is a version of the fixed-law test without an exterior square. It is useful if the action calibration of Track 176 is available. Let $c$ be its nonzero centered corrected action density at the central time for the duration-two gap. Thus $P_2c=qc$ and $c$ is measurable on the unmarked exterior. Track 233 Theorem 17 puts $c$ in $JE_{\rm mark}$. In the following test one can instead use $\mathcal R_0 a_D$ with the duration conversion of §4. That vector has mean zero by stationarity and (3), and is nonzero by Lemma 6.

Use the small countable centered observations $B_j$ of Theorem 9. Take a single exterior sampled from the through law, and two conditionally independent ordinary fillings. Read the observations about each filling's own winner. Define
$$
 \begin{aligned}
 \mathcal S_n
  &=\sum_j 2^{-j}
      \left(\mathbb E[B_j(V_n^{(1)})B_j(V_n^{(2)})]
       -\frac{|\mathbb E[c(p) B_j(V_n^{(1)})]|^2}{\|c\|_2^2}\right)\\
  &=\sum_j2^{-j}\|(I-\mathcal P_c)JT_n B_j\|_2^2 ,
 \end{aligned}\tag{47}
$$
with real probes and orthogonal projection $\mathcal P_c$ onto the line of $c$. The equality follows from the refill identity. The marks are sampled anew in each filling. No conditioning at the old location is used.

**Proposition 15.** The nonnegative numbers $\mathcal S_n$ are nonincreasing. Either $2^{2n\beta}\mathcal S_n$ has an exponentially decaying upper bound, or $\liminf_n 2^{2n\beta}\mathcal S_n>0$. The first alternative is equivalent to $\dim E_\beta=2$ and implies equality of indices.

**Proof.** On the quotient by $\langle c\rangle$ the induced $P_2$ is a contraction for the quotient Hilbert norm, since the line is invariant. This gives monotonicity termwise. If the quotient of $JE_{\rm mark}$ by that line is zero the strict remainder of (15) proves the exponential bound. Otherwise choose a finite subset of the $B_j$ whose projected leading vectors span that quotient, by Theorem 7. The induced finite-dimensional operator has an eigenvalue of modulus at least $q$. The sum of squared lengths of the images of a spanning set under its $n$th power is bounded below by a positive constant times its squared operator norm, hence by $c_0 q^{2n}$. The strict remainders cannot remove this lower bound. Now use Corollary 8. $\square$

There is a separate rate test at $g_0=\beta-\alpha$ given by **omitting the subtraction** in (47) and normalizing by $2^{2ng_0}$. Its lower limit is zero exactly when the hypothesis of Theorem 13 holds. The proof is identical without taking the quotient, using Theorems 7 and 10. The two tests differ in their targets. The rate test controls the invariant marks in the interior switching error. The calibrated test would prove the global result directly.


## 9. Checks against alternative models and limits of the method

### 9.1. One scalar and two independent scalars

Track 232 §2 and Track 242 B use $\Phi_1^-=U_1^{(1)}-U_1^{(2)}$. Under a common boost the two slope terms each acquire the same increment. Their difference survives with dimension $\gamma$, equal to $11/18$ at the benchmark. On a time slice, the spatial derivative of the height difference is even invariant under the common addition of an arbitrary smooth function. Thus one cannot set an invariant germ equal to zero using only smooth-shift quasi-invariance. Nothing in Lemma 1 precludes a density estimate separately on each copy.

The relevant test of the proof is at (2), (12) and (14). Two competing trips in (2) give **one** minimum, averaging a contribution only from the winning copy. Observing both heights retains also the unselected copy. For instance conditional on the winning value and label the losing price has a truncated law and still carries independent variations. A function of the two slopes is not obtained by the single-winner product derivative in (13). If both copies are retained, the dual of the two-channel process can see the difference of the two cost responses, and a one-line calibration in (47) has no reason to remove it. In §5 there is a single position coordinate in (21). For a pair of individually selected positions, forgetting the common translation can leave their relative displacement as data. The proof of (19) cannot promote a zero obtained after integrating *both* positions to a zero conditional on this extra coordinate. Even in the original problem (19) only concerns the kernel of $J$. It does not kill a genuine observed vector. In §7 separately run coupled marks would likewise need a joint selection theorem. These distinctions also explain why the scalar upper bound sought in (47) has substantive content.

### 9.2. Model C2

For exponent $p\ne2$ in $K_t(x,y)=|x-y|^p/(p t^{p-1})$, a relative translation of the faces yields a cost change that cannot in general be split into one price at each face. For instance on a positive one-dimensional ray the mixed derivative of the difference for displacement $a$ is proportional to $(v+a)^{p-2}-v^{p-2}$, nonzero at generic $v$. Thus the displaced three-piece infimum in §2 has no common subtracted quadratic giving the stated family of affine functions. The moving-frame comparisons in (7), the count proof in moving chord tubes and the genuine invariant embedding (17) all require the compensated action. The correction at a chosen arbitrary velocity cannot be extended by a slope read at infinity. The scaling factors in the determinant and switching calculations would have to be derived again. The abstract determinant and moment fits remain valid if given the respective operators, but cannot supply these inputs. The $p=7/5$ example with dimension $88/93$ in Tracks 165, 232 and 242 is consistent with all the conclusions here. No classification of its invariant germs is used.

### 9.3. One transverse dimension and a passive second coordinate

For the specific embedding
$$
 D^{\rm emb}_{s,t}(x,y)=D^{(1)}_{s,t}(x_1,y_1)
                             +|x_2-y_2|^2/(2(t-s))
$$
translated horizontal tubes at different constant second coordinates have identical confined costs for the corresponding translated trips. A nondegenerate such variable cannot be independent of itself. A plateau shift in the passive coordinate gives no independent fast trial, and independent rivals separated in that direction cannot be substituted in (14) or §§5–7. Full planar isotropy fails too. These are explicit failures even though the deterministic kinetic part is quadratic. In genuine one-dimensional transverse geometry some of the constructions, such as a plateau along the random direction, still make sense. The count volumes change, $\kappa=1/3$ gives $\alpha=1/2,\ \beta=1$, and the numerical inequalities for (45) are outside their stated range. Track 193 Theorems 1–4 give the $3/2$ result for **one-height** affine-quotient prediction under the Brownian hypotheses. That assertion is about a different prediction than the centered gap and cannot be inserted for its exponent. In particular there is no conflict with the necessary amplitude line here.

### 9.4. Riesz and Pareto perturbations

With Riesz spatial correlations, separating two sets by a positive distance does not give the product law of their actions. For an underlying covariance with spatial kernel $|x-y|^{-s}$ the cross covariance of nonnegative nonzero disjoint test functions is strictly positive by integration of that kernel. A proof using independence would need a further argument at the level of the actions. At (6) the small survival probability cannot be subtracted from a mere absolute decorrelation bound without comparing the two sizes. More seriously, the polynomial inverse errors of arbitrary order used to extract the dipole and the independent outside price in §7 are unavailable from a single algebraic mixing estimate. A vanishing correlation at infinity alone does not give (1) at large powers. In the Pareto setting, even with spatial independence, polynomial tails do not justify multiplying charged errors by $\exp(J^\theta)$ in (12), choosing arbitrary high failure powers in (26), or the high-moment and weighted derivative estimates in (44). The proposed Pareto continuum itself has to be constructed where required. These distinctions follow the corrections in Track 238 concerning Tracks 220 and 222. I do not apply Track 205 verbatim to either model.

### 9.5. Logical checks on the last inequalities

There is a simple diagnostic for overstating the result of compactness. In finite dimension let a contraction be diagonal with entries $1,q,q$ on three orthogonal vectors with the first regarded as the constant. Its essential radius is zero, every nonconstant rate beats $5/6$ at the benchmark, and there is a visible calibrated vector with eigenvalue $q$. A second such vector gives a strictly positive normalized residual in (47). With entries $1,q,\lambda$ and $q<\lambda<1$ the residual can grow after normalization. These are tests of the linear implications only. They are not continuum metric models. They show why even the rate hypothesis in §7 by itself supplies no proof of Corollary 8, and why subtracting one observed amplitude is essential in the two-filling test.

Similarly a fixed positive margin in (39) cannot be tacitly removed. A hard constraint changes the winner on events of positive probability. If $\chi$ charges the boundary, an empty candidate band in the interior need not separate the report from the constraint, and the deep trial may give no information about that report. A bound for the full selected experiment or for a sufficiently small contribution of its boundary is additional. The rare-event issue is independent of this one. An absolute $2^{-ng}$ error before selection can become $2^{-ng}/p$ after conditioning on an event of probability $p$. No such division occurs in Theorem 13.

## 10. Conclusions and remaining estimates

| Conclusion | Inputs beyond the centered continuum estimates | Status in this manuscript |
|---|---|---|
| Positive density and winner spanning, (4) and Theorem 4 | Uniform survival, shear, separate tubes and scalar derivatives as in §1 | Proved relative to those inputs |
| Fixed-law isomorphism after forgetting the mark | Through refill and coercivity, finite-well support and bounded-record mixing | Proved in §4 |
| Direct implication (A) from the Round 19 statistic | Track 233 Theorem 24 and the fixed-law comparison | Proved as an implication |
| No invisible mode through dimension one | Track 233 joint expansion and detection | Proved in §5 |
| Positive-density and past-weighted tests at one recurrent law | Uniform family inputs of *Changing*, including *Exit* | Proved in §6 |
| Interior hard-well expansion with the ordinary list of possible poles | Fixed-law joint expansion, ordinary independent slabs and (39) | Proved in §7 |
| Strict interior mark error and switch formula | Absence of observed modes through $\beta-\alpha$ and the stated bounded invariant mark assumptions | Conditional, §§7–7.1 |
| Decay of the calibrated residual at the critical rate, equality of indices | An additional cancellation or classification is needed | Open |

The most economical remaining estimate at a scaling member is
$$
                \liminf_n 2^{2n\beta}\mathcal S_n=0 .
$$
It concerns two independent completions of the **same** exterior. The signed subtraction in (47) is needed even though the result is nonnegative. At a recurrent member without scaling, (27) uses no through law at all. The normalized quantities in Theorem 12 have to become small on a common positive-density sequence, or one can use (31). Neither the motion estimates nor the lower density bound provides that smallness.

In particular the argument makes no assertion of a self-similar member's existence, of a rate for a general two-height coupling, or of single-height Cameron–Martin ergodicity. It does not infer a nonproduct joining from the classification of such joinings. In the switching route the price integrals such as (46), their summation over shells, general reweighting, and possible marks beyond the bounded invariant record remain to be controlled. The route through Corollary 8 avoids those tasks at the cost of the stronger critical cancellation. A proof of either sufficient cancellation would go beyond the results established here.

