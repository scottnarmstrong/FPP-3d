# Track 159 · Rooting at a crossing and predicting a whole profile

## Results

I work with the directed limit of the smooth isotropic three-dimensional metric, taking the geometric estimates specified in §1 as inputs. Even the existence of a self-similar member of the limit set is a separate question.

* **Rooting.** In a self-similar field the nested-minimum laws of Track 138 and the views at the middle of long prescribed trips have the same local limit. The comparison in §§3–4 is in total variation, with a power error. It includes the two incoming height profiles. The proof uses a coupling from the outside in, with temporary fillings as in *Passengers*. It does not assume a density for a point conditioned to minimize.
* **Three copies.** For the local profiles and either the distant time exterior or the anchored spatial exterior I obtain a positive power for the **averaged** alternating variation. On full time faces, and also on chains revealing the whole spatial exterior, the exact answer for the essential suprema is different. Both are one for every finite annulus, even for rotation-invariant observations of the sum. Sections 5.2–5.3 give a weighted single-annulus test which discounts distinctions far outside the observation region. The required numerical inequality for local screening remains open.
* **Prediction.** Under (TI), equation (29) of Track 138 holds in total variation on the **whole continuous ball modulo constants**, with the supremum inside every finite moment. There are two issues here. Section 2 proves smoothing under addition of a terminal linear function to a continuum cost array. Section 6 allows the optimizing test to depend on the past throughout the spatial averaging argument. Section 7 reduces (TI) to a finite-dimensional spectral question, or to the vanishing of one normalized Gaussian average along some sequence. A coupling matches two genuine competing branches. The requisite power for (TI) remains open.
* **Consequences.** The one-sided approximation-number statement of Track 99 survives. The two-well and backward-orbit arguments need further inputs. Section 8 identifies these and proves replacements for the algebraic steps. Equation (50) identifies the difference of the two indices with the growth rate of a cross-law height drift. Theorem 9.3 reduces fixed-point existence to two calibrated profile matches on one orbit. There is no proof here of $\kappa_-=\kappa_+$.


### How the conclusions depend on the inputs

The names below refer to the numbered research tracks. All positive results use the continuum inputs of §1. The proof of the rooted comparison is independent of the tilt-invariant mixing conjecture.

| Question | Result here | What remains to apply it |
| --- | --- | --- |
| Wall B, PALM-FR(1) | (12), (18a), (19) and (21b)–(21c) separate the local law from the states used for iteration | Prove (21) with a suitable weight in the desired sector and calibrate a nonzero leading response |
| Wall A, TI | (30), (35) and (36b) reduce the power question to one transition or one averaged test | Exclude the indicated projections, equivalently prove the vanishing lower limit in (36b) |
| Track 99, CRIT-SV | Given TI, (22) and (42) give the one-sided rank bounds including bounded Borel tests | A two-sided pinned operator needs its own estimate |
| Tracks 87 and 99, Hennion | The weighted shift implication in §8.2 holds with its representation and boundedness hypotheses | Establish common asymptotic coordinates and control the remaining map in the weak norm |
| Track 121, FW-CUMULANT-COLLAPSE | Under TI, (43)–(46) give the rates and fourth-order count at deterministic sites | Prove the propagation estimates for selected wells and the cancellation for the logarithmic shell sum |
| Track 147, BACKWARD-ORBIT-COLLAPSE | Under fixed-law TI, (37) is locally uniform for one-sided deterministic windows. The integrated comparison in §8.4 suffices for (48) | Obtain the mixed lower bound, (47), the sign test and the final sheet identification |
| Track 148, global dynamics | (50) tests equality of indices and (54) suffices for a fixed point | Bound the cross drift or produce the two calibrated matches |

Neither of the realized-velocity formulas DETILT-MIX-TV-CEN and DETILT-DROP-MIX-TV is assumed. The distinction between their coefficient and the signed coefficient in (22) is essential by Track 138, Theorem 2.1.

## 1. Law, units and sources

Let $D_{s,t}(x,y)$ be the cost, $x,y\in\mathbb R^2$, with kinetic term $|y-x|^2/(2(t-s))$. Put $T_{s,t}h(y)=\inf_x(h(x)+D_{s,t}(x,y))$ and $M_t F(h)=\mathbb E F(T_{0,t}h)$. Discard constants in profiles except in height changes. Write $\tau_xh=h(x+\cdot)-h(x)$. The stationary zero-slope law is $\mu$. Except in the global discussion and where indicated I assume exact self-similarity with
$$
q(t)=t^\kappa,\quad w(t)=t^\xi,\quad 2\xi=1+\kappa,\quad
\alpha=\kappa/\xi,\quad \gamma=1-\alpha,\quad \beta=2\gamma.
$$
I use $1/5<\kappa<1/4$ for the exponent comparisons. At $7/29$ these spatial exponents are $7/18,11/18,11/9$. Write $z=1/\xi$. Total variation of a signed measure means its variation mass, and distance between probabilities means half that mass.

**Inputs.** The mathematical statements below are relative to the following results of the supplied manuscripts, which themselves use proposed companion proofs. I use the continuum model of *Rays*, Theorems A and B, its profile bounds, cone proposition and conditional density proposition. The causal profile and its reversed counterpart use independent times. The stationary extension keeps the height changes in time. I use the action, independence on separated tubes, piecewise affine shear, time reversal, independent slabs, localization and motion estimates in *Braids*, “Actions and shears”, and *Midpoints*, “Bounds on motion”. In unit frames the correction has bound
$$
 U l^\kappa(1+|\log l|+\log(2+|x|+|y|))^C
 \tag{1}
$$
on bounded time intervals at duration $l$, with $U$ of stretched exponential tail. The compact Hölder constants away from zero duration are polynomial in the aperture, inverse duration and $U$. I also use *Midpoints*, Theorem B (no interior bubbles), propositions “Counting distinct restrictions” and “How many positions remain competitive?”, and the bend lemma there. From *Pairs* I use the equal-law case of the cheap crossing and uniform field lemmas and the witness count in “Counting the incompatible intervals”. Precise uses are given below. All logarithmic powers can depend on the required fixed probability power. No input from a lattice model is presumed to hold in this model by analogy. In particular *Currents* and *Orchards* concern directed limits from the lattice.

Here are two conventions used in the proofs. A price at each end of a slab is an arbitrary continuous function on a nonempty compact allowed set. One-point sets are allowed. Additive constants on the two ends are immaterial. A path of slack $a$ costs at most the priced infimum plus $a$. Every subpath has slack at most $a$ between its own endpoints. In units of a time $r$ the spatial and cost units are $w(r),q(r)$. A logarithmic bound at parameter $L$ means $C(1+\log L)^C$. Statements with arbitrarily high probability at $L$ allow failure $C_P L^{-P}$ for any fixed $P$ after enlarging these bounds.

For use below, on a slab of fixed positive length with logarithmically bounded endpoints, every path of slack at most $q(r)$ times a logarithmic bound has, on each interval of length $r\ge L^{-C_0}$, oscillation and absolute action bounded by logarithmic multiples of $w(r),q(r)$. This follows by doubling intervals and summing the errors in average velocity as in *Pairs*, “Motion and comparison at an end”. At length $u\ge r$ the deviation at a cut is at most $w(u)$ times a logarithmic bound by the kinetic excess and (1). The successive velocity errors are summable from the large scales down in units $w(r)/r$. For action use the two endpoint bound and the slack. Moving an end by $w(r)$ times a logarithmic bound costs at most $q(r)$ times another such bound, by reconnecting at distance $r$ from that end. These statements also hold for a fixed positive fraction of the full length. When descending from length $Lr$ with endpoint displacement at most $(\log L)^B w(Lr)$, the contribution of the full velocity in the smaller units is $O(L^{\xi-1}(\log L)^B)$. Thus the final logarithmic exponent for motion at $r$ can be chosen independently of $B$ for large $L$. This observation is used in §3.

## 2. Linear perturbations of a continuum cost array

There is a useful way to produce a tilt at a single face. Insert linear costs at **two internal times**, choosing their coefficients so that the spatial displacement cancels. A single tilted chord obtained by shear would also change the price at its other end.

**Theorem 2.1.** On $B_M\times B_M$ the family of laws on continuous arrays
$$
 \mathcal L\big(D_{0,1}(x,y+d)+v\cdot y+a\big)
 \tag{2}
$$
is smooth in total variation. On bounded parameter sets, for $M\le(\log L)^H$, derivatives of order $j\ge1$ cost at most $C_{H,j}L^{Cj}$, with the exponent independent of $j$. The assertion is for the self-similar continuum law with the inputs of §1. It asserts no smoothness of an individual cost array.

### 2.1. A scalar estimate

For a priced unit crossing with endpoint sets in $B_B$, $B\ge1$, let $V$ be its value. Uniformly in the prices, for each $m\ge 3$ its law differs in variation by at most $C B^C m^C e^{-cm}$ from a subprobability whose distributional derivative has variation at most $C(1+B+m)^C$.

To prove this, move every interior node of the equal $m$-step grid by an independent vector parameter in $[-1,1]^2$, interpolating linearly. Use a smooth product density compactly supported in the open cube with the same one-dimensional factor throughout. For each fixed parameter $u$ the moved field has the original law. In original path coordinates the minimum $f(u)$ is the infimum of affine functions plus the common quadratic $\sum_i |u_{i+1}-u_i|^2/(2l)$, $l=1/m$, with endpoints fixed. Thus $f$ is semiconcave. On a slightly larger cube its Lipschitz constant is bounded by a polynomial in $1+B+m+U$. Indeed for fixed endpoints one compares the interpolating straight list with the minimizing grid list, using (1) on the steps and absorbing the spatial logarithms in the kinetic sum of the moved list. This bound is independent of the endpoint prices since the comparison keeps both endpoints. At a differentiability point every active list gives the same gradient, with components the second differences divided by $l$ of the moved positions. By *Midpoints*, lemma on bends, except for probability $C B^C m^C e^{-cm}$ at least one component has magnitude $\ge d_m=m^{-C_1}$. Here one can use the full interval as the grid subinterval. Integrate first in $u$ to ignore the null set of nondifferentiability.

For clarity, let $\chi$ be smooth, zero below $1/2$ and one above $1$, with $0\le\chi\le1$. Weight the pushforward by $\chi(|\nabla f|/d_m)$. Its derivative is bounded by integrating the divergence of
$$
 p(u)\chi(|\nabla f|/d_m)\frac{\nabla f}{|\nabla f|^2},
$$
where $p$ is the product density and the vector is zero near zero gradient. For smooth approximations of $f$ the integral of the norm of the Hessian against $p$ is polynomially bounded. In fact its positive eigenvalues are bounded by $4/l$ and the integral of the trace is bounded in absolute value by $\|\nabla f\|_\infty\int|\nabla p|$, with $\int|\nabla p|\le C m$. This controls the sum of absolute eigenvalues. The vector multiplier and its derivative cost $C/d_m$ and $C/d_m^2$. Mollify inside the larger cube and pass to the limit against scalar smooth test derivatives by almost everywhere convergence. Averaging over the field proves the assertion.

Consequently, for two such values on the same field differing by at most $\delta\le1$,
$$
 \|\mathcal L(V)-\mathcal L(V')\|_{\rm TV}
 \le C(1+B+m)^C\sqrt\delta+C B^C m^C e^{-cm}.
 \tag{3}
$$
Convolve both at width $\sqrt\delta$. Translation of the good submeasure costs width times its derivative bound, by integration against smooth tests. The convolved difference costs $C\delta/\sqrt\delta$. This proof permits different endpoint prices. It also gives a small interval estimate of length $u$ with right side $C(1+B+m)^C u+C B^C m^C e^{-cm}$, by the bounded density of a finite measure with finite variation derivative (mollify and integrate from the left).

### 2.2. A randomly placed linear cost

On a fixed positive length interval in unit coordinates take a dyadic mesh of size $h$ in its middle portion. More precisely, lengths can first be normalized to one. For a uniform mesh interval $[t,t+h]$ in the middle tenth, let $D^p$ insert $p\cdot X_t$ in the action. The estimate needed is
$$
 \mathbb E_t\sup_{|p|\le h^A}
 \|\mathcal L(D^p\mid t)-\mathcal L(D\mid t)\|_{\rm TV}
       \le C_H h^c,\qquad M\le (1+|\log h|)^H,
 \tag{4}
$$
for fixed $A$ sufficiently large and $c>0$ independent of $H$. The supremum can equivalently be bounded by a common measurable majorant. Here is the reduction to the continuum geometric estimates. It matters that the exceptional probability in (4) pays for all pairs simultaneously.

**Reduction to a finite list.** Cut at the middles of the first and last quarters. By *Midpoints*, proposition on distinct restrictions, the possible cut positions on each end piece for all endpoints in a logarithmic ball form a finite list with every moment bounded by a logarithmic power. Cover the ball by unit squares and sum the moment bounds. These lists use only the two end pieces. We may fix a sufficiently large logarithmic aperture for them by (1), including for perturbed paths since the linear cost can be absorbed in the kinetic bound. The cut positions are measured from the entire end quarters. Those quarters overlap the interval between the cuts, but are disjoint from the thin middle intervals used below. There are at most $h^{-\rho}$ pairs except with arbitrarily small polynomial probability, for any fixed $\rho>0$. Minimize over the lists with the exterior connection costs. Every retained alternative is legitimate, and an optimizer is retained for every pair of original endpoints. Rescaling the central interval changes only fixed constants and the mesh spacing by a fixed factor. One may choose the mesh directly on that interval.

**Exterior components.** Delete the mesh interval and put the two remaining pieces together. For a central pair $i$ let $A_i,C_i$ be the incoming and outgoing costs at the join and $M_i=\min(A_i+C_i)$. Include the points with $A_i+C_i\le M_i+q(h)(1+|\log h|)^{C_0}$ inside a large logarithmic ball. As in *Pairs*, equation labelled “list”, taking $C_0$ large ensures that all true minimizing entrances are included and their exits are within $w(h)$ times a logarithmic bound. This holds for the perturbed problem too, since $h^A$ times the maximum position is $o(q(h))$. The comparison uses a straight step at the shortened minimizer and the end estimate in §1 on the outgoing cost. These are simultaneous high probability assertions.

Choose small $\nu>0$, set $b_0=h^{1-\nu}$, and take all closed grid squares of side $w(b_0)$ meeting the included sets. With probability at least $1-C h^\rho$ there are at most $h^{-2\rho}$ squares, for $2\rho<\nu\xi/2$. Indeed every included path on the shortened interval has slack bounded by $q(h)$ times a logarithmic power. Restrict it to a fixed symmetric subinterval about the join, inside the shortened interval. It satisfies the local comparison test of *Midpoints*, proposition “How many positions remain competitive?”, down to radius comparable to $w(b_0)$, with $L=h^{-1}$ and any $0<a<\nu\kappa$ in that test. This uses $q(h)/q(b_0)=h^{\nu\kappa}$ and the bound on subpath slack. The proposition counts the union over endpoints in logarithmic balls, in expectation up to logarithmic factors. Markov's inequality gives the assertion.

Join touching squares. Each component $V$ has diameter at most $C h^{-2\rho}w(b_0)$, and distinct components are separated by at least $w(b_0)$. Allow entrances in $V$ and exits in $V^+$, its closed $w(b_0)/4$ enlargement. Assign a pair if its included set meets $V$.

**Compatibility on both faces.** With failure probability $O(h^c)$ averaged over the mesh, on each such component all assigned $A_i$ differ by constants on $V$ and all assigned $C_i$ differ by constants on $V^+$. I detail the use of the witness bound since a count for a fixed number of endpoints would not suffice without uniformity.

If the first assertion fails, there are two disjoint optimal prefixes to two points in $V$, by comparing the cheaper assignment to its swap. The points are within $O(w(h^{1-2\nu}))$ of each other and of their respective included sets. Moving the ends, inserting a zero-displacement step and continuing optimally gives two full paths of slack at most $q(h^{1-2\nu})$ times a logarithmic power, by §1. The reverse argument at the other face uses the same bound. These are exactly the witnesses after equation “slack” in *Pairs*, with their parameter $\nu$ replaced by $2\nu$. The proof from “Choosing a larger interval” through “Forcing a counted meeting” bounds the expected number of mesh intervals with these witnesses for one specified pair of trips by
$$
 C(1+|\log h|)^C h^{-10\nu(2+\xi)}+O(h^2).
$$
Indeed the proof charges a site to a radius between $h^{1-8\nu}$ and $h^{1-10\nu}$. At a fixed radius the conditional probability of the counted meeting is bounded below, with the number of such meetings bounded by a logarithmic power by monotonicity of the disjoint-prefix test. A center receives at most $C(r/h)(w(r)/w(h))^2$ sites. This part of the proof uses only the two witnessing trips. For logarithmically bounded endpoints the same constants up to log powers apply. In the regular-radius lemma the initial speed bound in units $w(r)/r$ still tends to zero, the sites still lie in the polynomial grid, and the final bound on positions of close paths only enlarges the logarithmic power in the count. The required local saving is chosen after the regular-radius constant, independently of the endpoints.

Here the two trips may be specified by two fixed **indices** in random lists. To check the extension of the witness proof, order the lists measurably, truncate at the indicated size and use a fixed default pair for a missing index. These endpoints are the same for every mesh interval and are measurable outside every replacement interval $[s-5r,s-4r]$ in *Pairs*, “Forcing a counted meeting”, and outside the reverse replacements. The mesh lies in the middle tenth and all the radii there tend to zero. The shell estimates in the regular-radius lemma are imposed for every site in the ordinary unconditioned field. They do not refer to an endpoint except through the universal full-depth speed bound. The conditional resampling at a center leaves both indexed trips' endpoints unchanged. Its exceptional motion estimate holds by conditional Markov applied to the simultaneous motion bound for every endpoint in the aperture. In the counting step let $J_y$ be the counted event in *Pairs* for the two indexed pairs and $\mathcal F_y$ the exterior of its replacement cylinder including avoided actions. The bound on $\sum_y{\bf1}_{J_y}$ at fixed radius is deterministic for the realized endpoints, since these remain the same for every center. Hence the expected number of centers with $\mathbb P(J_y\mid\mathcal F_y)\ge p_r(H)/4$ is at most $4(\inf_r p_r(H))^{-1}\mathbb E\sum_y{\bf1}_{J_y}$ by the tower property. The infimum is positive for the chosen fixed saving $H$. This is the complete use of endpoint measurability in the charge. One never conditions the whole witness argument on the lists. Sum the resulting unconditional bounds over at most $h^{-2\rho}$ choices. Divide by the mesh count of order $h^{-1}$ and take $\nu$ sufficiently small, then $\rho$ sufficiently small. This proves both assertions.

**Comparison of the scalar minima.** Given the exterior on success there is one random value per component, the minimum of
$$
 A_i(x)+D_{t,t+h}(x,y)+C_i(y)+p\cdot x,\qquad x\in V,\quad y\in V^+,
$$
using any assigned pair. All other assigned values are its translates by known constants independent of $p$. One can take independent unrestricted copies on the components with negligible error. To check this for the individual component minima, their entrances need not themselves be competitive. The end estimate of §1 gives an oscillation bound for $C_i$ on distances $w(h)$ of $q(h)$ times a logarithmic power, on the whole enlarged range. Subdivide a segment to obtain at most linear growth in those units. Comparing $y$ with $x$ and using (1) gives displacement at most a logarithmic multiple of $w(h)$ and the same for the motion by cutting once. Thus all the minimizing paths stay in separated enlargements of radius $w(b_0)/3$ about the components, also in the independent copies. First compare to the confined minima, whose joint law factors. This conditions on no confinement event.

In the step units the endpoint radii after translation are at most $C h^{-2\rho-\nu\xi}$ and the price change is at most $h^{A-\kappa}$ times a logarithmic power. Apply (3) with $m$ of order $(1+|\log h|)^2$ and sum over components. Choosing $A$ large pays every polynomial factor. The same deterministic minimization of exterior costs maps the list to the full array. This proves (4), first on arbitrary finite lists and then on continuous arrays by countable evaluation. All powers in this argument can be fixed independently of logarithmic aperture exponents.

### 2.3. Composing the perturbations

On a fixed block take two separated subintervals for (4), with independent mesh choices $s_1,s_2$. Give the piecewise linear displacement $u$ initial velocity zero, velocity $c_1$ from $s_1$ to $s_2$ and final velocity $c_2$. Start at zero. Write $d=u(\mathrm{end})$ and $E=\frac12\int|u'|^2$. The shear formula of *Braids* gives
$$
 D(x,y+d)\ \stackrel{\rm law}{=}\ D^{p_1,p_2}(x,y)+c_2\cdot y+E,
 \qquad p_1=-c_1,\quad p_2=c_1-c_2.
 \tag{5}
$$
For any prescribed small $d,c_2$ solve for $c_1$, with bounded inverse since the times are separated. Compare the two inserted costs with zero costs using (4), independence and restriction of the intermediate positions to logarithmic balls. In particular, modulo a deterministic vertical shift $E$, a pure terminal tilt or a pure terminal translation of size $\epsilon$ has variation cost $O(\epsilon^{c'})$ by taking $h$ dyadic comparable to a sufficiently large constant times $\epsilon^{1/A}$. The comparison holds after averaging the bounds over the times. The deterministic shifts $E$ can be removed as follows.

For a pure vertical shift of the block add it to the value in each component of one successful mesh experiment. Formula (3) applies verbatim, with price change equal to a constant. This gives the same Hölder bound for all sufficiently small vertical shifts. Since $|E|\le C\epsilon^2$, (5) now yields a Hölder estimate, with some common exponent $c'>0$, for each of the three operations, uniformly on logarithmic apertures at $\epsilon^{-1}$. In (5) for a pure tilt use $d=0$ and move the deterministic tilt to the other side. No random successful time was substituted in a shear identity.

To raise the order, split the full unit interval into $k$ equal blocks. For the vertical or spatial shift, applying the corresponding operation of size $\epsilon$ on any $j$ blocks gives the full operation of size $j\epsilon$ in law. For spatial translation this follows by translating the intervening fields. For a terminal tilt use two interior linear costs per block, now at fixed interior faces, with coefficients as in (5) chosen for zero displacement and final velocity $-\epsilon e_i$ over the *full remaining time*. Here the two changes of velocity are chosen so the displacement at time one is zero for this insertion alone. In particular the linear costs are $O_k(\epsilon)$ and are placed at the ends of two disjoint smaller slabs inside that block. The joint difference of the block laws with and without these two costs is $O_k(\epsilon^{c'})$ by the already proved single-face estimate. For a subset of blocks superpose their velocity changes. The final displacement is still zero and the tilt adds. The following orthogonality ensures that the energy of the sum is additive.

Choose in each block a velocity function which is zero up to the first face, constant between the two faces and $-\epsilon e_i$ thereafter, with integral zero over the full interval. For two distinct blocks the earlier velocity is constant on the support of the later one. Their scalar product therefore integrates to zero. Thus $E$ is additive over the chosen blocks. Add the individual energy constants to the corresponding charged costs to get exactly the tilt in law. All block differences retain their Hölder bounds. This proves for each coordinate of (2) a $k$th forward difference bound $C_{H,k}\epsilon^{c'k}$, decreasing $c'$ if necessary. Indeed the alternating sum is the image of the tensor product of the $k$ signed block differences. Restrict all composition faces to logarithmic balls with failure $O(\epsilon^P)$ for any prescribed $P$, by (1) or (5), and then use the variation norm. Bounded base parameters are handled by enlarged apertures and deterministic changes of the output.

For completeness, on each frequency annulus $|\omega|\asymp R$ in the parameter space use a smooth partition where some $|\omega_i|\ge cR$. Divide the multiplier of the piece by $(\exp(i c_0\omega_i/R)-1)^k$ with small fixed $c_0$. After $j$ derivatives its inverse transform has $L^1$ norm $O_{j,k}(R^j)$ and rapidly decreasing tails beyond unit distance. Apply it to the differences just proved. This gives $O(R^{j-c'k})+O_N(R^{-N})$ locally in variation. Below $R=L^2$ use only bounded mass at cost $C_j L^{2j}$ for $j\ge1$. Sum the higher bands with $c'k>j+1$, enlarging $H$ if needed. Convolution of laws is defined by integration on Borel sets. Testing first against bounded continuous functions identifies the sum with the original law by sample continuity. This proves Theorem 2.1. $\square$


## 3. Coupling views at a winning crossing

For a priced trip on $[-T,T]$ let $H_s,G_s$ be the incoming and outgoing value functions, using the given prices at the two ends. Let $Z$ minimize $H_0+G_0$. Translate space by $Z$, anchor the two profiles separately at $Z$, and keep the metric on the central time strip. In the **unit view** retain the two profiles at time zero on $B_1$ and the entire metric on $[-1,1]$ in the translated frame. One can retain the minimizing path there too when it is unique there. For the proof the path need not be recorded. Denote the analogous view of time size $u$ by $V_u$, with profile radius $w(u)$. Write $V=V_1$. This is a time exterior construction. Revealing all spatial data of the metric on the same central time strip in an exterior test would be a different problem.

**Theorem 3.1.** With the continuum inputs of §1, for two independent exterior specifications at $T$ with arbitrary prices supported in $B_{w(T)(1+\log T)^B}$, the conditional laws of $V$ are at distance at most $C_B T^{-c}$, uniformly in the prices. In fact one can couple the fillings with this error even if the second end time is between $T$ and $2T$ with the corresponding aperture. The constants are independent of the oscillation of the prices. Consequently there is a unique limit law $\Pi$ of the local views of long zero-to-zero trips. It is dilation invariant and convergence on $V_u$ costs $C(u/T)^c$ for those trips, $1\le u\le T/2$.

I give the proof in detail. It adapts *Passengers*, “How often is the exterior regular?” and “Coupling the two trips”. In the continuum the number of near choices can be controlled on a logarithmic spatial range even when the trip itself is arbitrarily long.

### 3.1. Packing and uniqueness

Condition on everything outside a central time interval $[-b,b]$. At a square of side $w(b)$ test the best path with middle position in the square, requiring both pieces inside an enlarged ball of radius $M w(b)$. Its exterior prices are the actual values at $\pm b$. For any interval of length $u q(b)$ the probability that the tested value lies there **and has an optimizer well inside with a bend on the left** is at most $C m^C u$. Here well inside means a margin $w(b)$, and the bend is on the middle half of the left arm with $m$ grid steps. This is the proof of *Inside*, lemma “Price of a bent path”, or *Pairs*, equation “discount”. A triangular displacement fixing the ends and the middle preserves the middle constraint. Among the $O(m)$ signed choices one reduces cost at speed at least $m^{-C}$ through a parameter interval of length $m^{-C'}$ by the exact quadratic formula. Images spaced by $C m^C u$ are disjoint, since the difference displacement would reduce any witness by more than the interval length. The margin keeps this a legal competitor. This argument also permits a closed restriction on the middle position. If the bound exceeds one use one. The bend exclusion of *Midpoints* costs $C M^C m^C e^{-cm}$ simultaneously for all unconstrained left geodesics on that subinterval in the indicated ball.

Here is the quantitative form used below. In units at $h$ let $L$ be large. Suppose a list independent of the field on $[-Lh,Lh]$ specifies at most polynomially many regions of polynomial diameter at $L$, and all the paths of interest in the test lie in those regions in that slab, with displacement over the slab at most a logarithmic multiple of $w(Lh)$. We use this last assertion by intersection, never by conditioning. For slack $J_L q(h)$, $J_L=(\log L)^B$, the middle visits are covered by $(\log L)^D$ unit tiles in $h$ units except with arbitrarily small polynomial probability at $L$, for $D$ sufficiently large. Here and below a tile means a fixed grid square, with harmless enlargements.

Indeed take $b=h(\log L)^E\ll Lh$ and $m=\lceil(1+\log L)^2\rceil$. Use §1 inside the larger slab, now at $b$, taking $E\kappa>B+1$. Every relevant visit has a witnessing route confined to a logarithmically enlarged ball in $b$ units. The minimum constrained to its square is within the same slack. For the bend and margin take a true minimizing route through the square, which has that slack too. If the range assertion is only known for the near paths of the global problem, this is precisely such a path. Thus for the counted squares the confined value equals the true constrained value. Take $M$ a sufficiently large logarithmic bound. It can be fixed independently of $E$ by applying the motion estimate to slack at most $q(b)$.

A union bound over subsets would lose a power for every selected square. Instead color the squares so enlarged balls of the same color are disjoint. In one color let $V_i$ be the confined values. A relative interval bound follows from the same disjoint images.
$$
 \mathbb P(V_i\in[v,v+u q(b)],\ {\rm good}\mid{\rm exterior})
 \le C m^C u\ \mathbb P(V_i\le v+u q(b)\mid{\rm exterior}).
 \tag{6}
$$
In fact one can replace the event on the right by $V_i<v$ when $u$ is a sufficiently small multiple of $m^{-C}$, as needed here. Start the images one spacing later. There are at least $c m^{-C}/u$ images and they all have value strictly below $v$.

In each color (at most $C M^2$ colors), take the minimum of all its confined values. Any counted square in the color has value at most this minimum plus the prescribed slack, since the global infimum is a lower bound for all confined values. If there are $k$ good squares this close, at least $k-1$ are distinct from a chosen minimizing index. For a fixed subset of $l=k-1$ such squares their values lie in $[v,v+J_L q(h)]$, where $v$ is the minimum over the complement. By (6) with $v$ on the right, and using strictly lower images, the probability is bounded by $(C m^C J_L q(h)/q(b))^l$ times the probability that **all those $l$ values are strictly below the complement**. Sum over subsets. The latter events are disjoint, even with ties. Thus $b=h(\log L)^E$ with $E$ sufficiently large gives any polynomial reliability using $k=\lceil\log L\rceil$. The number of $h$ tiles in a $b$ square is logarithmic to a fixed power. This proves the packing assertion. Only (6) and this last count are needed.

With fixed macroscopic apertures the same argument with two separated small balls proves uniqueness of the winning middle position. In more quantitative form, in a fixed slab with endpoints in logarithmic apertures at $n$, the probability of two visits at distance at least $d$ on paths of slack $u$ is bounded, for a sufficiently small $b$ with $w(b)(\log n)^C\ll d$ and $u\le q(b)$, by
$$
 C(\log n)^C b^{-4\xi}u/q(b)+O_P(n^{-P}).
 \tag{7}
$$
Here $b\ge n^{-C_0}$, $d$ is in the fixed spatial units. Compare the two confined values by conditioning on the first and using the absolute interval estimate on the second. There are at most $C(\log n)^C b^{-4\xi}$ pairs. Motion and bends justify the tests as before. The same proof allows logarithmically many separated boxes of logarithmic diameter if all relevant routes are localized there. It also works for a prescribed compact restriction at time zero, using motion on the two arms separately. For uniqueness at fixed $d$ take $b$ tending to zero slowly with $u$ so the bound tends to zero and exhaust $d>0$. Uniqueness at any other fixed inner time follows by the same reasoning.

### 3.2. Regular exterior data

Write $\mathcal A_h$ for the information outside $(-h,h)$, with the endpoint data included. Define $G(h,L)$ by the following two properties of a full independent filling, required jointly with conditional probability at least $1-L^{-20}$ given $\mathcal A_h$.

1. Paths of slack $q(h)$ have oscillation and absolute subarc costs on $[-2h,2h]$ bounded by $M_L=(\log L)^C$ in $h$ units.
2. Middle visits of paths of slack $J_L q(h)$ are covered by $(\log L)^D$ tiles in those units.

Take $C$ large, $B$ in $J_L$ large after $C$, and $D$ after $B$. For $H=Lh$ the implication in probability used below is
$$
 {\bf1}_{G(H,L^4)}
 \mathbb P(G(h,L)^c\mid\mathcal A_H)\le L^{-40}.
 \tag{8}
$$

To see this, condition at $H$ and draw an independent auxiliary filling. With conditional exception at most $2L^{-80}$ both fillings pass the tests there. Use the auxiliary list for the true filling. In either direction, preserve the middle visit of a path of slack $q(H)$ and its positions at $\pm H$, and reconnect by two chords in the other field. For the upper bounds condition on the old list and use (1) on its $M_{L^4}$ enlargements in the independent field, simultaneously for all positions. There are only logarithmically many boxes. With further exception $O(L^{-100})$ the cost increase and the difference of the two minima are bounded by $q(H)$ times a logarithmic power chosen before $B$. The number of boxes affects constants in the union bound, not that power. Hence every such true visit is covered by the auxiliary list. This proof shows inclusion on a high probability event without conditioning the true slab on inclusion.

For $J_L q(h)\le q(H)$ these paths in $[-H,H]$ are localized in enlarged boxes from the auxiliary list, with logarithmic motion in $H$ units. Apply §1 at $h$ and the packing proof at $h$ in the true slab, with the list independent of that slab. For the first assertion the large displacement bound at $H$ enters with the decaying velocity factor in §1. The number of boxes is at most $L$ for large $L$, regardless of fixed $D$. This gives both assertions at $h$ with additional exception $O(L^{-100})$. Conditional Markov at $\mathcal A_h$ proves (8).

For a large parameter $n$ equal to the smaller trip duration to the cut, use sizes between $n^{1/5}$ and $n^{1/3}$ in descending order, ratio $D_0\ge 8$ fixed. Let $L_j=L_0^{4^j}$ up to the first $L_j\ge n^{1/40}$. A size is regular if it passes $G$ at every listed $L_j$. At the largest index, for all sizes used in iterating (8), failure has arbitrarily small polynomial probability in $n$. Indeed the entire original slab is available for motion and packing with polynomially many boxes at that $L$, and the paths have bounded logarithmic endpoint range in original units. The intermediate sizes are at most $n^{1/3}L_{j_*}^{1/3}$, where $j_*$ is the last index. There is ample room on both sides. One uses the same packing proof with the full trip as the longer interval. All motion and bend tests can be required to the necessary fixed power before choosing $L_0$.

For $m$ tested sizes, the probability of more than $m/8$ irregular sizes in one trip is $\le C e^{-c_0m}$ with $L_0$ sufficiently large independently of $D_0$. Here are details of the dependence calculation of *Passengers*, lemma “many”. For each failure follow (8) upwards to a failure at $h'=h_i\prod_{j\le l<k}L_l$ with passing parent at $L_kh'$, unless there is a terminal exception. Charge $[\log h_i,\log(L_k h')]$, of length in $[\log L_k,(4/3)\log L_k]$. The probabilities of a prescribed collection of failures with disjoint charged intervals are bounded by the product of $L_k^{-40}$ by successive conditioning. Greedy choice in decreasing length covers the original left endpoints by the triples of disjoint intervals. As the endpoints are separated by $\log 2$ or more, the selected $\sum\log L_k$ is at least $c_2 m$, for example $c_2=(\log 2)/64$ for $L_0\ge 4$. Summing over the starting indices and the at most $k+1$ choices of $j$ costs at most
$$
 e^{-20c_2m}\left(1+\sum_{k\ge0}(k+1)L_k^{-20}\right)^m.
$$
This gives, for example, $c_0=c_2$ after absorbing terminal exceptions.

One more consequence is needed. Given a regular exterior at $h$, two ordinary fillings agreeing outside $(-h/R,h/R)$, $2\le R\le D_0 n^{2/15}$, have priced values differing by at most
$$
 C q(h/R)(1+\log R)^C
 \tag{9}
$$
except with conditional probability $C R^{-2}$. Choose the first $L_j\ge R^{1/6}$, allowing $L_0$. It is at most $C R^{2/3}$ and exists for large $n$. Use an independent auxiliary list at $h$ as above for both fillings. The initial exception is $O(R^{-3})$. In polynomial ranges at $R$ use motion on the true strips at $h/R$ and compare the two paths by replacing the middle between $\pm 2h/R$ by a chord. For $R\ge 8$ this costs (9), by (1) and the old subarc bound. Bounded $R$ are absorbed in the failure constant. This argument needs only the two ordinary conditional marginals and agreement off the smaller strip.

### 3.3. A successful attempt

Work in units at a regular size. For each of the two exteriors choose the least sum $b$ of the two incoming prices at $-1,1$ with positions $u,v$ at distance at most $M_{L_0}$, and translate $u$ to zero. The prices at these times are coercive by (1) and compact end data. By the first regularity test, the fully filled minimum is at least $b-M_{L_0}$ with probability at least $1-L_0^{-20}$. Give the trips the same ordinary middle strip $X$ in these translated coordinates.

Place short intervals about $-1/2,1/2$ with duration $\ell$, and require a central zero-to-zero saving $G$ on both. Here $G$ is a large fixed number, and $H=G/\ell^\kappa$ is taken large afterwards. Use the confined crossing from *Pairs*, “Short fast trips”, inside radius $Hw(\ell)/4$. Change the field inside the open concentric cylinder of radius $Hw(\ell)$ by conditionally resampling given the avoided-path data and keeping all other times unchanged. Call the resampled strip $Y$. It is ordinary and independent of the two confined crossing events in $X$ by separated action independence and conditional sampling. One has $Hw(\ell)\to0$. Use the correction lower bound and meeting assertion of *Pairs*, uniform lemma part 3, in each short interval, with failure $o(p(H))$ per interval, while its crossing probability is at least $p(H)/2$.

Require the following additional inequalities, relaxing each fixed bound by independent uniform numbers in $[1,2]$.

* In $Y$ the two full minima are at least their own $b-M_{L_0}$ before relaxation.
* Upper bounds $K$ hold for the connections from either $u$ to a contact, from a contact to either $v$, and between contacts of the two different cylinders in $Y$. Require also the lower bound $-K$ between different cylinders in $Y$. A contact can be any point of the closed small cylinder during its short interval. In $X$ require the three upper bounds for the particular connectors from $u$ through the center trips to $v$.

Take $K$ large after $L_0$. These chord conditions have failure probability less than $1/10$ given the crossings by (1), independence of $Y$ from the events and independence of the ordinary connecting intervals in $X$. Choose $G$ large after $K$, and then $\ell$ small. The two short-interval error tests use separate times. Thus the success probability is at least $p_*=p(H)^2/8>0$ for fixed choices.

On success the center trial costs at most $b-2G+3(K+2)$. Every path within one unit of the minimum must visit a cylinder. Its prefix to first contact and suffix from last contact have total priced cost at least $2F(Y)-b-2(K+2)$, where $F(Y)$ is the corresponding minimum. Complete each in $Y$ with the opposite chosen end. The intervening piece outside the cylinders, if both are visited, costs at least $-K-2$. Each removed portion between first and last contacts of a given cylinder costs at least its kinetic cost minus $G+o(1)$ in the current units. Consequently both are visited and each portion must save at least $(1-\epsilon)G$ relative to its own kinetic cost, with $\epsilon$ from the meeting assertion. Such portions cannot leave radius $H^4$ in short units, since cutting at an exit would cost order $H^8$ against two correction errors of order $H$. Thus **every pair** of these near paths, including across trips, meets on both sides of zero. Limiting contacts are permitted by action continuity.

The two minimizing paths have the same central segment by swapping and absence of bubbles. Their roots coincide in the translated coordinates. For the unit-ball prices at time zero, in these coordinates the observation radius is $1/w(h)$. In the original trip, moving the winning intermediate point by at most one changes each arm value by at most $(1+\log n)^C$ by §1 except with arbitrarily small polynomial probability. This is $o(q(h))$. Thus concatenations of the two optimizing arms at any of the observed points are among the near paths. Exchange prefixes at the left meeting for the two assignments of two terminal points to two inputs. The two inequalities in opposite directions give equality of the price increments. Reversing time gives the outgoing equality. The central strip is common on the whole plane. This proves the asserted matching of views, with the exceptional motion tests charged only under the final marginal laws.

### 3.4. Revealing only one shell at a time

At an irregular starting size fill one annulus independently and continue. At a regular pair start the preceding experiment. Reveal only to the next size and use a temporary common completion for the inspection. Keep the translation, auxiliary cylinder resamplings and thresholds fixed while the test passes. On failure discard the temporary data and start afresh at the next size. On the last inspection use the actual completion. Every new true strip uses the ordinary law conditionally on the previous reveals and temporary data, so each marginal is correct.

In the imagined experiment with fixed translation throughout an attempt, consecutive inspection results at depths $j,j+1$ differ with probability at most $C D_0^{-c_3 j}$ conditional on the starting exterior. Indeed the short tests are unchanged. Apply (9) in $Y$ to the two global minima. For contacts across the center the same repair uses just (1) and §1 on fixed compact ranges with a fixed time margin in $X,Y$. For the other connections nothing changes. The independent random thresholds give the bound with, for example, $c_3=\kappa/2$ (enlarging constants for bounded ratios). This estimates a difference **without conditioning on earlier passes**. Until first failure the imagined and actual experiments agree in law.

Choose $D_0$ dyadic large and $\lambda>0$ small so that
$$
 (1-p_*)e^\lambda+
 \sum_{j\ge1} C D_0^{-c_3j}e^{(j+1)\lambda}\le1-p_*/2 .
 \tag{10}
$$
This bounds the conditional exponential weight of the duration on failure. Give idle steps weight one and a final success weight zero. Successive conditioning bounds the expected product by one. Outside the irregularity exceptions, all failures would contribute at least $e^{3\lambda m/4}$. This proves the power bound. In particular any
$$
 c<\frac{2}{15\log D_0}\min(c_2,3\lambda/4)
 \tag{11}
$$
works after decreasing it for endpoint rounding if needed. This is an existence bound in terms of actual crossing constants, with no numerical estimate of $p_*$. Doubling the horizon and summing the errors proves local TV convergence. Scaling and comparison of comparable horizons give dilation invariance and the bound on $V_u$. Consistency on the nested restrictions defines $\Pi$. $\square$


## 4. Which Palm law, and what mixing?

Two extensions of §3 will be useful. First, the two end distances may each lie in $[T/2,2T]$. All tests have the same depth margins. One can retain the two anchored value functions on any fixed compact space-time cylinder about the winning point, with one constant per function. For a terminal point there, concatenate its minimizing arms at its own time. Moving the cut a bounded time and position from the original winning point changes the two values by logarithmic amounts. This follows by reconnecting at a fixed larger distance on each side and using §1, also on the new arms, whose outer endpoints remain in the allowed range. Thus the same two comparisons at meetings prove equality modulo constants on the cylinder. The same proof allows any fixed enlargement in the definition of $V$. This also proves stationarity viewed at successive levels of the central path. For a fixed change of time use the common central path, translate by its new position, and compare the two asymmetric end distances. Local restrictions after this random translation follow by exhaustion of compact sets, since the finite central path is recorded in the coupling. Uniqueness on the central path follows from uniqueness at rational times, or from the meetings and no bubbles.

Second, the end aperture in Theorem 3.1 may be polynomial in $T$ in $T$ units if the two prices have the same allowed set and each has oscillation between any $x,y$ bounded in those units by $(1+|x-y|)(1+\log T)^B$. Indeed comparison with equal endpoints and (1) give logarithmic displacement for every path within one unit of the minimum. The top-level tests now use polynomially many tiles in the enlarged range. At the terminal $L_{j_*}$ this is polynomial in $L_{j_*}$, as required in §3.2. The velocity from the full chord in all smaller units is bounded by the same logarithmic power times the decaying velocity ratio, independently of its location. On the final matching event the local arm comparison of §3.3 uses logarithmic displacement for each new optimizing arm. This follows by comparing its initial point to the old one using the price oscillation bound and the quadratic cost. Thus (11) still applies.

### 4.1. From nested minima to crossings

**Theorem 4.1.** With $H,G$ independent stationary profiles from opposite time directions, let $\pi_R$ be the counting Palm law of the $R$-minima of $(H+G)/\sqrt2$ in Track 138, Proposition 5.1. On $V_1$,
$$
 d_{\rm TV}(\pi_R,\Pi)\le C R^{-c_4}
 \tag{12}
$$
for some $c_4>0$. In particular the limiting profiles have sum nonnegative after anchoring and admit the central two-sided minimizing path. The limit is a law on translated environments, singular with respect to the ordinary law on any window revealing that zero is a minimum.

*Proof.* Use macroscopic spatial units $R$ and time units $R^z=n$. The inner time is $1/n$. Let $Z$ now minimize the unscaled-in-these-units sum on $K=\overline B_1$. This minimum is unique by (7) for a prescribed middle constraint. In applying (7) expose the stationary prices at times $\pm1$, restricting their relevant positions to logarithmic balls by (1) and the stationary tails. The same holds for any fixed radius. For $0<r<1/4$ the marked count of the event $Z\in B_r$ lies between the marked counts in $B_r$ of the $(1+r)$-minima and the $(1-r)$-minima, for nonnegative tests on the same translated environment. Indeed the corresponding comparison balls contain $K$ or are contained in it, respectively. Use the same tie convention throughout. The difference of their expected counts is $O(r^3)$ by the exact intensity $c R^{-2}$ in the original spatial notation. Hence conditioning on $Z\in B_r$ produces the desired unit-radius counting Palm law to TV error $O(r)$, and has probability comparable to $r^2$. The same bounds give
$$
 \mathbb P(r-d\le |Z|\le r+d)\le C(rd+r^3),\qquad 0<d<r/2 .
 \tag{13}
$$

To transfer this conditioning to the time exterior take $a=n^{-1/2}$ and compute the constrained winner $Z'$ with an independent replacement on $[-a,a]$. With arbitrarily high probability either constrained minimizing path can be repaired in the other sample keeping its time-zero point, at cost $O(q(a)(\log n)^C)$, by the two-arm motion estimate. Thus both visits are within that slack up to a constant in the first field. Put
$$
 e=\frac{\kappa}{8(4\xi+\kappa)},\qquad b=n^{-e},\qquad d=n^{-e\xi/2}.
$$
By (7), $\mathbb P(|Z-Z'|>d)\le C n^{-\kappa/4}$. Set $r=n^{-e\xi/8}$. Equations (13) and this estimate make the replacement of the conditioning indicator cost $O(n^{-c})$ **after** division by $r^2$.

Restrict the two incoming positions at $\pm a$ to $B_{1/2}$, remove the middle constraint and use the actual stationary prices there. Every optimal strip chord between these ends stays in $K$ except with arbitrarily small polynomial probability, by the deviation from its straight chord, (1) and $w(a)\to0$. On $Z\in B_r$ all original minimizing arms at the cut, and those for local profile observations, use positions inside $B_{1/2}$ by motion. Hence this unrestricted middle problem gives the same view. In $a$ units the end aperture is polynomial in $n$. Each exterior price has oscillation at most $(1+l)(1+\log n)^C$ over distance $l$ in those units, except with arbitrarily small polynomial probability by stationary compact tails, a grid and subdivision.

Apply the second extension of Theorem 3.1 conditionally at ratio $an=n^{1/2}$. Its uniform error is multiplied by the probability of the auxiliary selection $|Z'|<r$. All exceptional probabilities in the preceding paragraph can be charged before conditioning. Together with (13) this proves (12). The two-sided path assertion follows by recording the path in the priced problems, using agreement on compact segments. Equivalently, on the nested minimum event the two arms minimize through the selected point against all competing crossings in the comparison ball. Nonnegativity passes on every compact ball. Ordinary probability zero at a prescribed point is Track 138, Proposition 5.1. $\square$

The result identifies the continuum *level* view. *Passengers*, Theorems “local” and “crossings”, distinguish a typical step from a prescribed level. I have made no interchange between a lattice step limit and the continuum limit. The exponential endpoint bias in *Palm*, “An endpoint chosen by its weight”, is a third construction.

### 4.2. An averaged exterior bound

Write $\mathcal B_t$ for the time exterior $|s|\ge t$ in the translated frame, including the anchored incoming and outgoing functions at $-t,t$ respectively. Retain the data generated by the exterior, without recording the absolute unshifted spatial origin. Let $P$ denote either conditional kernel between $V$ and $\mathcal B_t$ under $\Pi$.

For clarity, for a conditional kernel $P$ with input marginal $m$, fix three inputs $x_1,x_2,x_3$ and draw independently from their three rows. Write $K_x^+$ and $K_x^-$ for the two laws of the ordered report after a uniform even or odd permutation respectively. Write $a_3(P)$ for the essential supremum of $d_{\rm TV}(K_x^+,K_x^-)$ under $m^{\otimes3}$, $\overline a_3(P)$ for its expectation and $\eta_3(P)=\sqrt{a_3(P)a_3(P^*)}$ for the geometric mean with the reversed experiment. This is Track 138 (27). The expectation controls an exchange experiment on three independent input histories, while the supremum also charges triples of arbitrarily small positive probability.

**Theorem 4.2.** For some $\chi>0$,
$$
 d_{\rm TV}\big(\mathcal L(V,\mathcal B_t),\mathcal L(V)\otimes
                  \mathcal L(\mathcal B_t)\big)\le C t^{-\chi}.
 \tag{14}
$$
Here a sigma field in a law stands for a generating observation. For the three-copy experiments of Track 138 (27), if the row supremum is replaced by the mean under three independent inputs, then in **both** directions
$$
 \overline a_3(P)\le C t^{-2\chi}=C b^{-2\chi/\xi},\qquad b=w(t).
 \tag{15}
$$

*Proof.* First work with a finite through trip with ends at zero at times $\pm T$, $T\ge 4t$. It suffices to include the raw exterior and the actual winning location $Z$, since they determine its translated exterior. We describe three operations. In this proof size $t$ is large and $L=t$.

**Uniformity for arbitrarily long trips.** In this proof
$$
 \mathbb P(G(h,L)^c)\le C L^{-40}\qquad(T\ge4h)
 \tag{16}
$$
for zero endpoints. Iterate (8) with $L,L^4,\ldots$ until $T/h'$ at the current size $h'$ is at most $(L')^8$. At that step $T/h'\ge4$. Motion and packing apply directly with polynomial ranges at $L'$. If $T/h'$ is smaller than four times the logarithmic factor in the choice of $b/h'$ in §3.1, the entire range of visits in $h'$ units is already logarithmic, and the motion bound follows by doubling. Increase $D$ for this case. Conditional Markov gives terminal failure $O((L')^{-60})$. Sum the successive errors. We will also use motion for all paths of slack $J_L q(h)$ at $h$ with a larger logarithmic exponent after $B$. It holds in (16) by the same descent, since that slack is at most $q(H)$ and these paths are already on the independent list at $H$. This extra exponent is never needed for the repair proving (8).

**Restrict the competing regions.** At $h=t$ use (16) and an auxiliary filling conditional on the raw exterior. Except with probability $O(t^{-10})$ the true near visits of slack $q(t)$ and both end positions at $\pm t$ lie in a logarithmically enlarged auxiliary list by the two-way repair. The same holds for two true fillings coupled to agree off a smaller strip. The comparable visits of slack $q(t)t^{-\kappa/2}(1+\log t)^C$ are included for large $t$. All relevant positions at intermediate cuts are within logarithmic distance in $t$ units of the listed tiles. In the true trip use the motion and end estimates on $[-t,t]$ in the enlarged boxes, given the independent list. On this interval the winning chord has logarithmic displacement. Reconnecting on each arm to a unit neighborhood of the root costs a logarithmic amount in original units. The original arms to such a point have no larger sum and hence are near paths. They are therefore covered by the same list. This avoids a $\log T$ loss.

**Smooth the location.** Keep as admissible pairs at $\pm t$ only positions in the enlarged list at mutual distance at most $2M_t w(t)$ with $M_t$ from the first regularity test. For each such pair allow the two additional cuts at $\pm t/2$ in closed boxes of sufficiently large logarithmic radius about the pair's first site, in $t$ units. These restrictions retain all relevant optima on the preceding event. Use a measurable default if empty. Merge the listed boxes at distances less than a larger logarithmic bound. Each group has logarithmic diameter. In the two connecting intervals $[-t,-t/2]$ and $[t/2,t]$ one may use independent full arrays for different groups at cost $O(t^{-10})$ in joint variation. Indeed *all* allowed connecting chords have logarithmic displacement with exponent fixed before the merging distance. By (1) they stay in separated neighborhoods, in the original and the independent copies. Factor the confined arrays first. Keep the **common** central strip on the entire plane. For observing prices choose the optimal pair through each observed position and retain the two separate prices. These are the unrestricted values when the true pair is allowed. One may use a dense list and extension as in §2.

Translate the common central strip rigidly by $y$, $|y|\le w(t)t^{-d_0}$, using correspondingly shifted allowed cut boxes there and translating the inside faces of both connecting arrays so that all prices in the moved coordinates agree. The end positions and any raw exterior observation remain unchanged. The resulting location is $Z+y$, and the view in its own coordinates is identical. More explicitly, compare the ordinary experiment with the cut boxes shifted by $y$ and the experiment with these same shifted boxes and translated data. The ordinary experiment with shifted boxes still computes the true quantities with the same error, by leaving a unit margin in $t$ units. The two array laws differ by $O(t^{-d_0/2})$ for any fixed small $d_0>0$ by Theorem 2.1, time reversal and a sum over logarithmically many groups. Use $L=t^\epsilon$ so the first derivative costs $O(t^{d_0/4})$. The common central law is translation invariant. This proves the claimed variation bound for a location shift with $V$ and the raw exterior retained. Average it over a uniform ball of that radius and write $Y$ for the independent shift.

**Replace the location before estimating dependence.** Take $l=t^{1/2}$. Compute $Z'$ by replacing $[-l,l]$ independently in the original trip. In the original field both winners are covered by the same independent list with the stated errors. The two-way repair costs $q(l)(1+\log t)^C$ by motion on the listed regions. Apply (7) in $t$ units with $e$ as in §4.1, at test scale $t^{-e}$, to see that
$$
 \mathbb P(|Z-Z'|>w(t)t^{-e\xi/2})\le C t^{-\kappa/4}.
 \tag{17}
$$
For (7) use the logarithmically many boxes from the auxiliary list independent of the true strip. The constrained minima in the proof of (7) use the original exterior prices. Take $d_0=e\xi/4$. The variation cost of replacing $Z+Y$ by $Z'+Y$ with everything else unchanged is $O(t^{-d_0}+t^{-\kappa/4})$ by the symmetric difference of two disks. The new location uses only the exterior at $l$ and independent auxiliaries.

**Conditional comparison.** Given the raw exterior at $l$, the conditional unit view has expected distance $O(l^{-c}+l^{-10})$ from $\Pi|_V$. Run §3 with $n=l$ on the original long trip, pairing it with a reference through trip of end distances $l$ independent of that exterior. The two arms at the start of each attempt are those of the original problems. In the disjoint-interval argument at $L_{j_*}\ge l^{1/40}$ use (16) for the terminal exceptions. For the unit-arm comparison at a successful size use an independent list at that size with $L=l$ and ordinary marginal error $O(l^{-10})$ per tested size, as above. Thus irregularity and exceptional motion errors are charged in expectation over the starting exterior. The coupling has the correct marginals given that exterior and matches the entire central strip on success. No restrictions on end pairs enter this coupling.

We can now replace $V$ by an independent $\Pi$ view jointly with the raw exterior and $Z'+Y$ at the stated cost. Undo the two changes on the marginal of the exterior and location. The triangle inequality proves (14) uniformly in $T$ with any
$$
 0<\chi<\min(c/2,e\xi/8,\kappa/4).
 \tag{18}
$$
Pass to the limit first on bounded exterior windows, using the compact space-time version of Theorem 3.1. Increase the windows by countable generation. Finally, center the three rows by the common output marginal. In the alternating product all terms with two or three marginal factors vanish. The remaining terms have variation bounded by a constant times the sum of products of two centered row variations. The three inputs are independent and the mean row distance in either direction is the joint distance in (14). This proves (15). $\square$



### 4.3. The anchored spatial exterior

The exterior in Track 145, §1.1, is at the **same time** as the observation. It is important here that it includes the heights measured relative to the winning site. We can retain this anchoring.

**Theorem 4.3.** Let $X$ be the two anchored profiles on $B_1$ at time zero under $\Pi$ and $Y_b$ their joint restriction to $|x|\ge b$ at that time. For some $\chi_s>0$,
$$
 d_{\rm TV}\big(\mathcal L(X,Y_b),\mathcal L(X)\otimes\mathcal L(Y_b)\big)
 \le C b^{-\chi_s}.
 \tag{18a}
$$
In particular the $L^2$ norm of the conditional variation distance of the inner law from its marginal is $O(b^{-\chi_s/2})$, and the averaged three-copy variation is $O(b^{-2\chi_s})$ in both directions. The assertion includes the joint difference and sum of the two prices by an invertible linear change.

*Proof.* Set $w(t)=\sqrt b$, $l=\sqrt t$. First retain only $b\le |x|\le L$ for arbitrary finite $L$. Work on long finite through trips as in §4.2 and take $T\to\infty$ at fixed $b,L$. In what follows “logarithmic” without a parameter refers to $t$. Raw price values use the original zero endpoint prices, without subtracting any spatial constants until the last observation.

**Far arms.** In the limit superior as $T\to\infty$, except with probability $O_P(b^{-P})$, every optimizing incoming or outgoing arm to the observed far sites stays within distance $|x|/4$ of its terminal site throughout the adjacent interval of length $t$. To check this use dyadic ranges $R\le |x|\le2R$ starting at $b$. In units of width $R$ the following bounds on the ball of radius four and times $[-1,1]$ have failure $O_P(R^{-P-1})$ in that limit superior. The oscillations of each price in space-time are at most logarithmic in $R$ and (1) holds with a logarithmic constant. Indeed for $\Pi$ compare the fixed enlarged view to an ordinary trip of horizon $R^A$ in those units by Theorem 3.1 and the first extension in §4, taking $A$ sufficiently large. On that trip the location has polynomial range and the bounds follow from (1) and the motion estimate at length one. For the oscillation compare two ends by reconnecting a fixed larger time before or after them, using motion for each optimizer in its own direction. This gives bounds after subtracting one common constant per price. Pass back to long trips by local TV. If an arm first reached distance $|x|/4$ tracing back from its observed end, the cost from that cut would include kinetic cost at least $c R^2/t$ in original units. The price difference and correction on this part are at most $R^\alpha$ times a logarithmic power. Since $R^{2-\alpha}/t\ge R^{z/2}$, this contradicts optimality. Sum the finite list of bounds, uniformly in $L$.

**Competing groups.** Use the auxiliary list at $t$ of §4.2. Cover the possible true end positions at $\pm t$ by logarithmically many closed boxes about its tiles, with a large logarithmic buffer. Use the same boxes on each face. Merge nearby boxes into groups as follows. In $t$ units first bound displacements of relevant arms and of the winning chord by a fixed logarithmic value $M$ as in §4.2. Enlarge the boxes enough to include these arms. Merge at distances up to a still larger logarithmic distance, as specified below. In each group $g$ run an ordinary priced trip on $[-t,t]$ with both ends restricted to the union of its boxes, independently allowed on the two faces, with the original exterior prices. Use the actual field. Let $Z_g$ be its winner, $A_g,B_g$ its two values at the winner, $F_g=A_g+B_g$ and $X_g$ its local anchored profiles. If the true winner belongs to this group in the sense of its two end positions, $F_g$ is the true minimum and $X_g=X$ on the high probability event of §4.2. The other $F_j$ are at least the true minimum. Thus picking the smallest group score recovers the true data. Failure costs $O(t^{-10})$. All groups and their allowed sets are fixed given the raw exterior and the independent list.

There is a subtlety in separating these trials. An arbitrarily priced group with distant boxes might prefer a long chord between them. We first restrict **all** groups to end pairs at distance $\le 2M$ and compute their scores, locations and local arms with this rule, using a common admissible pair at each queried point as in §4.2. For the winning group this changes none of the relevant data. The restricted computations are confined to neighborhoods of their boxes of logarithmic radius with failure $O(t^{-10})$ by (1), with exponent fixed before the merging distance. Choose that distance more than four times this radius. The neighborhoods of different groups are now separated. For each single group one can therefore retain the confined rival scores and all action data at distance $\ge b/3$ from a representative site of that group, jointly with the raw time exterior, and use an ordinary independent full strip to compute the restricted group trial, up to $O(t^{-10})$ error. Indeed the group's confined data are independent of the **union** of these retained data. The whole group has logarithmic diameter in $t$ units and $b/w(t)\to\infty$ dominates every such power. This replacement is made separately in the summand for each possible winning group.

**Removing the end-pair restriction.** In this summand one can use the unrestricted group trial with the original product of allowed sets, on the independent strip, at a negligible additional cost **on the event it wins**. Here are details to avoid an independence assumption about long chords. On the original strip, with high probability every unrestricted group trial scoring within $q(t)$ of the global optimum has short winning chord and the relevant unit arms are short, by the true near-path bounds. For the independent strip this implication relative to the rival scores is not automatic. Instead bound the probability of needing a long chord in the group by a test using only its two exterior prices and the fact that its own **restricted** score is competitive.

Specifically, in $t$ units let $m$ be the least price sum plus endpoint kinetic cost over the products of all group boxes within their respective groups. Simultaneously on the original strip and the single independently sampled strip for each group, all full chord corrections on each product are bounded by a logarithmic number $D$ by (1). The exponent of $D$ can be chosen independently of the merging power, since the logarithm of every fixed logarithmic diameter is $O(\log t)$ and the number of tiles is logarithmic. A minimizing deterministic pair for $m$ in the original sample has score within $2D$ of the true minimum. More generally **every** pair of deterministic cost at most $m+10D$ is within $12D$ of that minimum. All their displacements are at most $M$ by the large-slack motion assertion after (16), increasing $M$ first to handle this fixed slack. This statement about deterministic costs is a property of the raw exterior and auxiliary list, with the same marginal error. One may take $D$ large enough to dominate the logarithmic bounds for the unit-end reconnections in $t$ units, which cost $o(1)$ there. Thus the group containing a pair of cost $m$ always has a restricted trial of score at most $m+D$. In a comparison of the independent unrestricted group with the restricted rival scores the winning score is at most $m+D$, regardless of which group contains that pair. The same holds for a restricted winner. Every pair relevant for either winner or its local arm measurements then has deterministic cost at most $m+10D$, by the correction bound and the end estimate applied to the winning chord. So both versions give the same winning indicator and the same winning data. This proves the claimed removal. In this argument distances and $m,D$ were normalized by $w(t),q(t)$ respectively. In particular there is no need to assert that a losing group's unrestricted computation is localized near its boxes independently of the rivals.

**Keeping both price levels.** For a fixed summand the remaining local problem is now an ordinary independent strip on logarithmic end apertures. Retain the rival minimum $f$ (possibly $+\infty$) and the specified far data. The joint law of
$$
 \big(X_g,\ Z_g,\ A_g,\ B_g\big)
$$
admits independent smoothing of the last three entries on scales $w(t)t^{-d}$, $q(t)t^{-d}$, $q(t)t^{-d}$ with error $O(t^{-d/2})$ for any sufficiently small fixed $d>0$. Use the two connectors of §4.2, translating the central strip and also adding independent constants to each connector by Theorem 2.1. Changes in the two constants leave $X_g$ and the optimum unchanged, and shift the two levels by exactly the corresponding amounts. Here the local observation includes only the time-zero prices. Unrestricted intermediate positions can be truncated to logarithmic boxes for the entire group, since the end apertures now have logarithmic diameter. The bound is uniform conditional on the retained data. Apply this TV comparison **before** testing $A_g+B_g\le f$, with a fixed tie rule. The indicator will use the smoothed levels. This order of operations needs no density bound for a competing score.

Replace the middle $[-l,l]$ independently in the single group to compute $Z'_g,A'_g,B'_g$. Uniformly for the end prices, (17) holds for the two locations by (7) and two-way repair. The two levels separately change by at most $q(t)t^{-d_1}$ for some $d_1>0$, except with probability $O(t^{-\kappa/4})$. Indeed at the same point the independent replacement changes the arm values by $O(q(l)(1+\log t)^C)$ by reconnecting from the old optimizer at distance $l$, in both directions. This holds uniformly on the logarithmic range of sites, by motion for all arm geodesics with these apertures. Changing the point costs at most $C q(t)(1+\log t)^C t^{-e\xi\lambda/2}$ by the positive-duration spatial Hölder bound of exponent $\lambda$ and (17). Take $d_1<\min(\kappa/2,e\xi\lambda/2)$. Smooth with independent uniforms in a disk and two intervals. For $0<d<\min(d_1,e\xi/2)/2$ the smoothed triples can be interchanged in joint variation, keeping $X_g$, at cost $O(t^{-d}+t^{-\kappa/4})$ by the symmetric difference bound. In particular one may compute the winning indicator from the new smoothed triple.

The new triple is measurable using the group's exterior at $l$, the independent refill and the smoothing variables. Given these data $X_g$ has mean conditional distance $O(l^{-c}+l^{-10})$ from its limiting marginal by the argument of §4.2. For this application the trip length is only $t=l^2$, so the terminal tests in §3.2 use polynomial ranges directly, with logarithmic end apertures. The retained rival and far data are independent of this group strip given the initial list and time exterior. Thus replace $X_g$ by an independent copy of the limiting inner variable at that cost. All errors are for the unnormalized summand, with no division by the probability of winning.

To finish, the far report in a winning summand is a measurable function of the retained data and the three unsmoothed entries before these replacements. Compute the two arms from the raw prices at $\pm t$ using only the retained far actions, with queried sites translated by $Z_g$, then subtract $A_g,B_g$ respectively. Use defaults if needed. The far-arm estimate justifies this simultaneous representation on the original sample. When smoothing and refilling, apply exactly this same map to the modified entries, using variation before the map. Undo the same changes on the marginal after taking the independent inner copy. Sum over the logarithmically many groups, let $T\to\infty$, and then exhaust $L$. The argument gives, for example, any
$$
 0<\chi_s<\frac{1}{2\xi}\min(d/2,\kappa/4,c/2).
$$
The two further conclusions follow by boundedness of variation distance and the alternating expansion after (18). $\square$


## 5. The three-copy test after rooting

### 5.1. Exact failure on unbounded spatial faces

For fixed $t>0$ observe the entire two prices at times $-t,t$ centered in space at the crossing at zero, with each price anchored separately at spatial zero. It suffices to observe their sum divided by $\sqrt2$, denoted by $S_t$, up to a common orthogonal transformation of space. Use the same convention at $s>t$. These observations are well defined by compact exhaustion in §4. Let $P$ be the conditional law in either direction.

**Proposition 5.1.** For these observations,
$$
 a_3(P)=a_3(P^*)=\eta_3(P)=1 .
 \tag{19}
$$
In fact the centered conditional operator has second approximation number one. This remains true if both observations are enlarged. It holds without a Markov assumption on the sum.

*Proof.* First the law of the rotation class of $S_0|_{B_1}$ has no atoms. Here is a way to check that rooting and the rotation quotient do not create an atom. For distinct fixed $x_0,\ldots,x_k$ in a small ball, the unrooted increments of $H+G$ from $x_0$ have joint small-box probabilities bounded by $C_{k,\epsilon}\delta^{k(1-\epsilon)}$ for intervals of length $\delta$, uniformly in the centers. Indeed reveal $G$ and use the density proposition of *Rays* at each site $x_i$, choosing the last time layer short enough that all other sites are outside its disk. The exterior includes the other differences. On conditional density norm at most $\delta^{-\epsilon}$ the last interval costs $\delta^{1-\epsilon}$ times a constant. The remaining error is smaller than every power by the density tail. Iterate. Constants may depend on the sites.

On compact sets the two unrooted profiles have an almost surely finite Hölder constant for some fixed positive exponent $\lambda$, by localization through a unit slab and (1) with its modulus. For any prescribed profile on $B_1$, the event that it occurs after translation of the root within a fixed bounded set and an orthogonal transformation, after anchoring, has probability zero. Mesh the possible centers and rotations at resolution $\delta^{2/\lambda}$, first bounding the Hölder constant by an integer. The number of choices is $O(\delta^{-6/\lambda})$. At each choice the preceding estimate applies by stationarity and isotropy. Choose $k$ large, let $\delta$ decrease to zero, then exhaust the bounds. This proves atomlessness under every counting Palm measure by its defining sum. The TV convergence (12) proves it under $\Pi$.

By dilation invariance the two observations on $B_L$, divided by $L^\alpha$ and pulled back to $B_1$, have joint law that of the corresponding observations at $t/L^z,s/L^z$. They converge jointly to two copies of the **same** $S_0$ by local continuity. The orbit space is separable metrizable using minimum sup distance over the compact group. Choose three disjoint continuity sets of positive probability for the limiting variable. Conditional on the first observation falling in a given set after this rescaling, the second is in the same set with probability tending to one. Thus on a positive product measure of input triples the three rows can be made arbitrarily concentrated on three specified disjoint sets. Their even and odd assignments are then distinguished with probability arbitrarily close to one. Interchanging the observations proves (19). Finally the two-dimensional centered span of two set indicators, orthonormalized using the actual marginals, has paired correlation matrix tending to the identity. The minimax bound gives the approximation-number claim. $\square$

The exact exponent for this natural **full-state** use of Track 138 (27) is therefore zero. The same issue would occur even if all information relevant to a small ball were quickly forgotten. On a *local* conditional kernel (19) gives no lower bound. Equations (14)–(15) provide no essential supremum upper bound below one either. There is no intrinsic probability of “remaining uncoupled” without specifying the observations and the coupling. For example, on an augmented experiment retaining the parity and a uniform auxiliary variable, one can exchange the common part of the even and odd reports by disintegration. Split the report laws by their common measure, and pair the two conditional fibers there using a shared uniform coordinate (adding independent uniforms makes the fibers nonatomic). This gives a measure-preserving parity reversal with unmatched probability exactly the TV distance for that row. A specific path construction can have a larger failure probability. Exchanging parts of **independent** samples merely because their paths hit the same location does not in general preserve the winning inequalities.

### 5.2. A test using one annulus and two coupled pairs

Here is a version that can be used without a conjectural radial Markov property. It also specifies which conditional probabilities to compute. Work first with a long finite trip, with $Z$ as above. At depth $t$ take the state
$$
 x_t=(H_{-t},G_t,Z)
$$
in original coordinates, with arbitrary additive constants removed from the first two entries. Use time units $t$, and spatial and cost units $w(t),q(t)$, when comparing steps. The mark $Z$ is retained exactly. The state may equivalently use translated prices and the old origin. The chain runs **inwards**. Given the price pair $p$ at the outer faces, let $m_p$ be the distribution of the middle winner of the fully filled strip. Let $A$ denote independent ordinary slabs in the annulus and $p_A$ the updated two prices. A normalized inward transition for the annulus is the disintegration
$$
 m_p(du)\,K_{p,u}(dA)=\mathcal L(dA)\,m_{p_A}(du).
 \tag{20}
$$
The new mark is the same $u$ in physical coordinates. This formula uses the two-side minimum over the whole middle face. It works also when no convenient density is known. Test (20) on rectangles and integrate out the inner strip to prove it. Repetition and the tower property give conditional sufficiency with the actual marginals at every step. In particular this is a construction with almost everywhere defined conditional laws, with no evaluation of a regular conditional kernel at a prescribed null point. Any exterior test may include raw data and $Z$. Rotation-invariant reductions are allowed when the kernels and remaining tests respect that symmetry.

The following criterion tests **mixed differences**, so it can disregard state coordinates incapable of affecting the eventual central experiment. Denote the one-step map from outer states $x$ to inner states $y$ by $K$, and their marginals by $\nu,\nu'$. Put $\mathcal D_x f=(f(x_2)-f(x_1),f(x_3)-f(x_1))$. For functions $f,g$ put $A_x(f,g)=\det(\mathcal D_x f,\mathcal D_x g)$. Use nonnegative measurable weights $W$ on triples, for example
$$
 W(x)=\min_i\prod_{j\ne i} d(x_i,x_j)
$$
with $d$ a sum of truncated sup distances of the translated prices on balls of radii $2^k$ with summable coefficients, possibly multiplied by bounds on their growth. The following conditions concern the chosen weights, including their normalization.

**Theorem 5.2.** Take copies of (20) with spatial factor $b>1$. Suppose the weights satisfy $\|W\|_{L^2(\nu^3)}\le C$ at every outer scale. At the inner end suppose that for any two unit tests of the specified centered core Hilbert space their predictions $f,g$ there satisfy $|A_x(f,g)|\le C W(x)$. The inner end may include one fixed smoothing interval. In each annulus and for almost every input triple choose a pivot, written as 1, and independently couple a row 2 draw $Y_2$ with a row 1 draw $Y'_2$, and a row 3 draw $Y_3$ with a row 1 draw $Y'_3$. Suppose
$$
 \mathbb E\big[W'(Y'_2,Y_2,Y_3)+W'(Y'_2,Y_2,Y'_3)\big]
       \le \rho W(x),\qquad \rho<b^{-2\beta}.
 \tag{21}
$$
The prime means the next inner weight. The inequalities involving evaluated functions must hold on the coupled triples, for instance by using common good state sets and pointwise bounds on their cubes. Alternatively require the integrated laws of both triples to be absolutely continuous relative to the next product marginal when the input triple has the current product law. Absolute continuity for each pair coupling relative to its row product alone need not suffice. Then the second approximation number of centered prediction to the exterior is at most $C \rho^{n/2}$ after $n$ such annuli. It suffices to impose the conditions uniformly on finite horizons, before passing to the local limit.

*Proof.* Independence of the two coupled pairs gives exactly
$$
 A_x(Kf,Kg)=\mathbb E\{ A_{(Y'_2,Y_2,Y_3)}(f,g)-
                        A_{(Y'_2,Y_2,Y'_3)}(f,g)\}.
$$
Indeed subtract the predicted row 1 separately in each column of the determinant of values and expand. A permutation of the pivot changes at most the sign. Apply (21) successively. On the outermost triples the squared $L^2$ norm of this determinant is six times the Gram determinant of the centered predictions, by expanding the determinant with first column one on three independent rows. Hence every two-dimensional image area is at most $C\rho^n$. If the second approximation number exceeded $a$, two orthonormal vectors in the spectral subspace of the absolute operator above $a$ would have image area at least $a^2$. This proves the claim. In a finite-to-infinite passage first test two by two minors against bounded exterior cylinders. Their Gram norms converge by local TV. Extend by density and the contraction bound. $\square$

The signed identity also permits a less costly local optimization. For given $x$ the signed triple measure obtained by subtracting the two coupled triple laws may be replaced by **any** signed measure with the same alternating part, since $A$ is alternating. Its integral of $W'$ against variation is the cost. In particular pair the positive and negative reports of the six assignments in (20), antisymmetrized with coefficient $1/6$ each. The elementary cancellation taking out their common mass is a parity-reversing involution as described after (19). If the weight is one its remaining cost is the row variation of Track 138 (27). Mixed differences can improve on that cost when the reported states retain remote information. For product distances one can also replace the sum in (21) by the minimum over the two triangulations of the four-point determinant, by making the choice inside the expectation. These are one-annulus inequalities involving the actual two prices, the imposed winner and ordinary independent slab laws. No leading eigenfunction enters.

For complete clarity about the scope of this reduction, a Lipschitz bound on the predicted core tests for the distance $d$ gives the inner estimate with constant twice its square. An explicit alternative distance at the innermost step is the $L^2$ distance between the densities of the two conditional core laws relative to the core marginal, if finite. For bounded tests TV suffices there. The latter case proves a bounded-test area bound, without a Hilbert singular-value conclusion. To obtain the $S$ assertion modulo other channels one must use tests whose *actual predictions* satisfy the stated bounds, or a separately justified factorization of the projected operator. Deleting a component of a Markov state by hand is invalid. The threshold at $b=2$ is $2^{-22/9}\simeq0.184$. Neither the success probability of §3 nor the averaged estimate (15) verifies (21).

**What gives exact rank.** One further calibration is necessary. For example assume that a fixed pair of unit tests gives a lower bound $c\lambda^{-\beta}$ and that the full relevant norm is at most $C\lambda^{-\beta}$ for ratios $\lambda=b^n$. Then (21) gives the two singular-value estimates of Track 147 at these ratios. In nested Hilbert observations a scale-consistent line follows under the following additional structure. If $T_{n+1}=C_n T_n$ for contractions $C_n$ and a fixed input space, the top right lines converge with power error. Indeed on the orthogonal complement of the old line $\|T_{n+1}\|\le\sigma_2(T_n)$, whereas the new top singular value is at least $c b^{-(n+1)\beta}$. Their sine distance is thus $O(b^{-n\delta})$ for some $\delta>0$. Sum the geometric series. The same proof for adjoints applies with nested inner observations and a fixed exterior. Scalar amplitudes or differentiable radial envelopes do not follow from these line estimates. Track 145 (1.2) also gives an upper rank count only until nonvanishing and independence have been established. The $1+2+3$ of the unpinned problem counts a constant, whereas the centered Palm count $2+3+1$ includes a new scalar.



### 5.3. A single spatial annulus for the exterior of Track 145

There is a particularly simple implementation of the weighted test for (18a). Use one sample of $\Pi$ and, at spatial radius $r$, reveal the two anchored profiles on $|x|\ge r$, rescaled by $r,r^\alpha$. Call this state $x_r$. This time no time faces are included. From $r$ to $r/b$ the update appends precisely **one annulus** and rescales. It has a common kernel $K$ under a common marginal $\nu$ by dilation invariance. The tower holds since the next state contains the previous one, with a known rescaling. In fact for the full states the unweighted three-copy test fails identically in either direction. The inward outputs deterministically report their input and the reverse update is a deterministic restriction, with nonatomic marginal. For atomlessness one can use the proof of Proposition 5.1 on a disk in $1<|x|<2$. Thus (18a) for the separated local observation and essential row norm one on the carrying states are compatible.

For an explicit input to the weighted criterion take the conditional law $L_x$ of the unit inner observation given $x_2=x$ under $\Pi$ and start the transfer at radius two. For bounded tests put $d_0(x,y)=\|L_x-L_y\|_{\rm TV}$. For a Hilbert sector use instead
$$
 d_0(x,y)=\sup_{\|F\|_2\le1,\ F\in\mathcal H}
                   |L_x F-L_y F|.
$$
Use a countable dense rational subspace of the centered inner sector $\mathcal H$ in this formula, fixing common conditional versions. Infinite values are allowed in defining the test. Write $W_0$ for twice the minimum over pivots of the product of the two incident $d_0$ distances, using zero if two rows coincide on the subspace. This majorizes the initial determinant by direct expansion. First consider the direct variation inequality. Choose any symmetric measurable $W\ge W_0$ in $L^2(\nu^3)$. For $\nu^3$-almost every triple require
$$
 \int W(y)\,\left|
 \frac16\sum_{\sigma\in S_3}\mathrm{sgn}(\sigma)
                  \bigotimes_{i=1}^3 K(x_{\sigma(i)},dy_i)
                   \right|
 \le \rho W(x),\qquad \rho<b^{-2\beta}.
 \tag{21a}
$$
The bars mean variation of the signed measure. Here distinct inputs have disjoint output supports, so this version loses all cancellation. A more useful sufficient inequality is **(21) for these very same states and weights**, or its signed optimization described there. In particular use the cheaper triangulation on each draw. Input separation inherited in remote coordinates can be discounted by choosing $W$ small there. For each permutation of three independent rows the integrated output law is $\nu^3$, so (21a) may use almost everywhere bounds. In (21) the two pivot draws are from one common input. Thus use a common full-measure state set closed under the kernel up to null sets, with (21) on **every triple** from this set. Such closure for any given good state set of full measure follows by deleting the null sets of states having positive probability of entering its complement at any finite step. The triple inequality on that cube is a separate hypothesis.

There is a further issue with (21a) on full states. Since its six measures are disjoint, integrating over the stationary triple gives $\int W\le\rho\int W$. Thus **that version is impossible for a nonzero weight**. To avoid this issue one must compare mixed differences on tuples with shared coordinates, as in (21), or first pass to a smaller sufficient observation. More precisely (21) and the determinant bound at radius two imply
$$
 a_2\big(F\mapsto\mathbb E_\Pi[F\mid x_{2b^n}],\
              \mathcal H\longrightarrow L^2(\nu)\big)
      \le C\rho^{n/2}.
 \tag{21b}
$$
The proof is the determinant identity of Theorem 5.2, followed by density for the initial countable subspace. Intermediate ratios follow by nesting. For bounded tests use the same proof through the Gram determinant, with unit sup norm in the domain. In a Hilbert application with a projected exterior, one may postcompose by any contraction. The choice of $\mathcal H$ must annihilate the other transmitted modes or the additional projection must be justified separately. In particular exchange symmetry alone does not remove a quadratic difference-profile mode.

All distributions for this test have a direct geometric specification. For bounded cylinder tests of a state and the appended annulus, integrate their product at the selected point under $\pi_R$ and let $R\to\infty$ by (12) and scaling. Equivalently under $\pi_1$ multiply by $R^2{\bf1}_{\{0\in\Pi_R\}}$ using Track 138 (26), where here $\Pi_R$ denotes its point process. This determines the joint law, hence $K$ by disintegration. One can recover conditional cylinder probabilities by ratios on refining finite partitions of the revealed exterior, first passing $R$ to infinity for each partition, then using martingale convergence. This order avoids any assertion of TV convergence on unbounded windows. The test involves a fixed inner experiment and one single spatial annulus, with no unknown radial Markov assumption or limiting eigenfunction. Finding a finite weight and verifying the coupled inequality, including the $L^2$ requirement for a Hilbert conclusion, remain open.


**A signed measure version.** There is a useful way to match the bounded-test conclusion of Track 145 without a Hilbert assumption on the input. Take the full bounded-test class on a specified inner observation, for example the rotation class of the sum. For $r_n=2b^n$ put $T_n F=\mathbb E[F\mid x_{r_n}]-\mathbb E F$. Use (21) with the TV choice at radius two. Suppose one fixed bounded $F_0$ has $\|T_nF_0\|_2\ge c b^{-n\beta}$ and $\|T_n\|_{\infty\to 2}\le C b^{-n\beta}$. Then there is a **single finite signed measure** $\sigma$, with $\sigma(1)=0$ and $\sigma(F_0)=1$, such that
$$
 \sup_{|F|\le1}\|T_n F-\sigma(F)T_nF_0\|_2
       \le C b^{-n\beta}(\rho b^{2\beta})^n .
 \tag{21c}
$$
Indeed set $\sigma_n(F)=\langle T_nF,T_nF_0\rangle/\|T_nF_0\|_2^2$. This is a true signed measure by pulling back the exterior random variable $T_n F_0$ to the inner observation. The residual is bounded by the Gram area divided by $\|T_n F_0\|_2$, hence by $C(\rho b^\beta)^n$. Project this identity onto the next exterior and compare with its own residual. Division by $\|T_{n+1} F_0\|_2$ yields $\|\sigma_{n+1}-\sigma_n\|_{\rm TV}\le C(\rho b^{2\beta})^n$. Sum the geometric tail and use the upper bound. Intermediate ratios follow by the same nesting. The supremum in (21c) is **outside** the moment. To put it inside, one would have to estimate the variation of the signed residual kernel itself. This distinction matters for the signed TV hypothesis in Track 145 (1.1).


## 6. Reconstructing the whole profile

Write $W=w(t)$, $P_t(h)$ for the conditional terminal law on the unit ball modulo constants, and $\mathcal P_t=M_t-\mu$. Let $\pi$ remove the affine interpolant at $0,e_1,e_2$. Assume for some $\zeta>0$ and all $1\le p<\infty$ that
$$
 \big\|\|\pi_*P_t-\pi_*\mu\|_{\rm TV}\big\|_p
       \le C_p W^{-\beta-\zeta},\qquad W\ge2 .
 \tag{TI}
$$
This is the open mixing assumption on a quotient by affine functions. The next result concerns the finer quotient by constants.

**Theorem 6.1.** There are signed measures $\mu_i,\mu_{ij}$ given by differentiating the stationary law under addition of a linear function on the continuous ball. With $U_t,Q_t$ from Track 138 (34) and some $\delta>0$ independent of $p$,
$$
 \left\|\left\|P_t-\mu-\sum_i U_{t,i}\mu_i
             -\tfrac12\sum_{ij}Q_{t,ij}\mu_{ij}\right\|_{\rm TV}\right\|_p
       \le C_p W^{-\beta-\delta}.
 \tag{22}
$$
Every finite restriction has this same bound, independently of its cardinality. The scalar term on invariant tests is $-\tfrac12(\partial_t b_t)\,\mu\Delta_v F$, where $\mu\Delta_v F$ denotes the Laplacian of the tilted expectation at zero.

### 6.1. Tests chosen from the past

For a countable class of local tests with common polynomial bounds on the test and its first $k$ derivatives along tilt orbits, write a uniform estimate as
$$
 \left\|\sup_F|\mathcal P_t F(H)|\right\|_p\le C_p W^{-s}.
 \tag{23}
$$
First take finite subclasses with constants independent of their size, then use monotone convergence. This allows an optimizing test chosen measurably using the initial profile. There is no empirical supremum chosen after observation of the slab.

For affine-invariant tests $A_F$ on $B_{Cr}$, $1\le r\le W$, suppose for **any** input-measurable choice of $F$,
$$
 \|A_F(H_t)\|_m+\|A_F(\widetilde H)\|_m\le C_m a_r
 \tag{24}
$$
for all finite $m$, with $\widetilde H$ a fresh stationary profile. Then for any $\zeta'<\zeta$,
$$
 \left\|\sup_F |\mathcal P_t A_F(H)|\right\|_p
 \le C_p a_r(r/W)^{\beta+\zeta'}.
 \tag{25}
$$
Choose a maximizing index, apply Hölder against conditional variation, and bound the absolute $m$th integral by the sum of the two conditional laws. The variation factor has power $1-1/m$. Apply Hölder again in the initial profile, use (24) with arbitrarily large moments, and apply scaled (TI). Take $m$ large enough to retain $\zeta'$. If $Cr>W/2$, (24) suffices. The stationary subtraction uses the selected index held fixed.

Suppose next that centered $G_F$ satisfies (23) for all finite moments with exponent $s>0$. On a square of side $l$ with $1\le l\le W$, any deterministic weight of modulus at most $l^{-2}$ satisfies
$$
 \left\|\int \psi(x)G_F(\tau_x H_t)\,dx\right\|_p
 \le C_{p,\epsilon} l^{-\min(1,s)+\epsilon}
 \tag{26}
$$
for every **initially** chosen $F$. This holds also for the independent terminal profile. Telescope the terminal observation by its conditional predictions at remaining spatial scales $0,1,2,4,\ldots,2^j\le l$. The last prediction has norm $O(l^{-s})$ by (23), stationarity and translation covariance. A difference at adjacent scales with larger one $R$ has norm $O(R^{-s})$ at each $x$ for the same reason. The chosen index is known in the earlier sigma field, since both lags are at most $t$. Replacing the terminal observation in both expectations by the one confined to a radius $R(1+\log(2+l))^C$ about $x$ costs $O(l^{-P})$ for arbitrary $P$. Indeed use (1), the stationary incoming tail in $R$ units and the common polynomial envelope, clipping at a large power of $l$ and using a default on nonfinite restricted values. The conditional centering is preserved. Given the earlier field, separated tiles of side comparable to that radius have independent centered integrals of the replaced differences since the later unrevealed data can be integrated first. Color by a fixed number of classes. Expansion of even moments and Hölder give a square sum of the tile norms (terms with singleton tiles vanish). Using the area fractions this costs
$$
 C_p R^{-s}\min(1,R(1+\log(2+l))^C/l)
$$
plus the prescribed error. Sum over scales. This proves (26). Smooth weights random even at the terminal time are allowed if, on rescaling the square to unit size and removing $l^{-2}$, their first four derivatives and values have sup norms bounded in every $L^p$ by $C_p A$, with support away from the boundary. Expand in a Fourier series and use Hölder with (26) for each exponential. The coefficient norms are bounded by $C_p A(1+|k|)^{-4}$, which sums in dimension two. The right side acquires a factor $A$.

For a common polynomially bounded family supported on $B_{CW}$ replace a test in its prediction by its translate average against a signed smooth kernel of mass one, width $l=r^{1-\epsilon}$, with sufficiently many vanishing moments. The error in (23) is $O(W^{-N})$ for prescribed $N$. This is Track 138 (31) **uniformly**. Restrict starts to a logarithmic ball in $W$ units and clip at $W^{C'}$. The discarded conditional errors are bounded by the same conditional expectation of an envelope times a bad-event indicator for every test, by (1) and stationarity. On the restriction use Theorem 2.1 for a shift of the terminal face. The $j$th derivative bound is $C_j W^{C'-j+C\epsilon'j}$ for arbitrarily small $\epsilon'>0$. Taylor's inequality proves the claim upon choosing $C\epsilon'<\epsilon/2$, then $j$ large. The stationary average is unchanged.

### 6.2. Removing the two responses

Let $V_r$ denote the gradient at zero after smooth compact mollification at radius $r$. It gains exactly $v$ on tilting by $v$. The field $V_r(\tau_x H)$ has sup norms of derivatives of order $j$ on $B_{Cr}$ bounded in every $L^p$ by $C_{p,j}r^{-\gamma-j}$ by scaling and cancellation of constants. Write $F_r(h)=F(h-V_r(h)\cdot{\rm id})$. Telescope $F$ into $F_1$, $F_{2r}-F_r$ on dyadic scales up to the largest $R\le W$, and $F-F_R$. All terms except the last are affine invariant. Use (25) on them and (24) directly on the last.

With one tilt derivative (24) holds for each difference and final term with $a_r=r^{-\gamma}$, by the envelope and ordinary moments. Thus (23) holds with $s=\gamma$. With two derivatives and $\mu\partial_i F=0$, first smooth each difference and the last term in position as above. Taylor expansion and (26) applied to $\partial_i F$ with the smooth weights given by the mollified gradients yield (24) with
$$
 a_r=C(r^{-\gamma}l^{-\gamma+\epsilon'}+r^{-2\gamma}).
$$
Hence (23) holds with $s=2\gamma-\eta$ for arbitrarily small fixed $\eta>0$. With three derivatives and also $\mu\partial_{ij} F=0$, apply the second estimate to $\partial_i F$ and the first to $\partial_{ij} F$. Both are centered and the first has vanishing mean first derivatives. Since $2\gamma-\eta>1$ one obtains
$$
 a_r=C(r^{-\gamma}l^{-1+\epsilon'}
          +r^{-2\gamma}l^{-\gamma+\epsilon'}+r^{-3\gamma}).
$$
For small $\epsilon,\epsilon'$ the decay exponent exceeds $\beta$ because $\gamma<1$. Choose $s=\beta+\delta_0$ strictly below this exponent and $\beta+\zeta'$. All dyadic sums are geometric. In each application of (25) the **entire** averaged difference is used, since separate Taylor terms need not descend to the quotient. This proves the third estimate in (23). The constants are linear in the common test bound.

Define $D_i^r=(h(re_i)-h(0))/r$. Applying the third estimate in units $r$ to the differences between $r$ and $ar$, $1/2\le a\le1$, proves convergence in every finite moment of
$$
 U_t=\lim_{r\downarrow0}\mathcal P_t D^r,\qquad
 Q_t=\lim_{r\downarrow0}\mathcal P_t[D^r(D^r)^\top].
 \tag{27}
$$
Indeed, the first two mean tilt responses of the differences vanish by centering and identical transformation rules. The two comparison bounds are $C_p r^{-j\gamma}(r/W)^{\beta+\delta_0}$ for $j=1,2$. Hence the replacement error at $r=1$ is $O(W^{-\beta-\delta_0})$. The limits have norms $O(W^{-j\gamma})$ by scaling and satisfy $M_s U_t=U_{s+t}$ and $M_s Q_t=Q_{s+t}$ by the tower property. Subtract the linear and quadratic polynomials in $D^1$ with coefficients $\mu\partial_i F$ and $\mu\partial_{ij}F/2$. This gives the expansion in (22) tested against every such family with three tilt derivatives, with the **supremum** in (23).


### 6.3. Removing tilt smoothing

By Theorem 2.1 applied to the **last unit slab**, the tilted conditional output law with starts restricted at time $t-1$ to a logarithmic ball has variation derivatives of order $j$ at most $C_j W^{C\nu j}$ for arbitrarily small fixed $\nu>0$. Indeed the terminal linear term commutes with minimization. The restriction error in conditional TV is $O_{L^p}(W^{-P})$ for any prescribed $P$ by stationary localization, uniformly under tilting the output. The same applies to the stationary average.

Let $B_h$ average output tilts against a signed mass-one compact smooth kernel of width $h=W^{-\epsilon}$ and vanishing moments of orders $1$ to $j-1$. Such kernels are finite linear combinations of dilates of a bump. Taking $C\nu<\epsilon/2$ and $j$ large, Taylor's estimate gives $\|P_t-B_h P_t\|_{\rm TV}=O_{L^p}(W^{-N})$ with arbitrary prescribed $N$. For $\mu$ the bound holds deterministically. To get stationary derivatives apply, at successive widths $h,h/2$,
$$
 B_h\mu-B_{h/2}\mu=B_h(\mu-B_{h/2}\mu)-B_{h/2}(\mu-B_h\mu).
$$
Derivatives of order $i$ fall on the kernels at cost $C h^{-i}$. Sum over dyadic widths with the original accuracy chosen larger than $N+i\epsilon$. The differentiated laws converge in variation, uniformly at all base tilts by translation. Integration along lines identifies the limits as the actual derivatives of the tilted law, including orders one and two, and gives $O(W^{-N})$ errors for their smoothing.

Convolve the error in (22) only in the two tilt coordinates. The dual tests are bounded by a constant and have three tilt derivatives bounded by $C h^{-3}$, **regardless of their dependence on the quotient profile**. Take a countable determining class for variation on the separable continuous-profile space, for instance rational simple functions on a countable generating algebra. Section 6.2 gives convolved variation error $C_p W^{-\beta-\delta_0+3\epsilon}$. Remove the smoothing by the preceding bounds and the moments in (27). Choose $3\epsilon<\delta_0/2$. This proves (22).

Finally the coefficient identification of Track 138, Corollary 7.2 applies with the same $U_t,Q_t$. Its use of array regularity needs only Theorem 2.1. In brief $b_t(h)=\mathbb E[T_{0,t}h(0)-h(0)]$ satisfies $b_{t+1}-b_t=M_t b_1$. The mean tilted value of $b_1$ is $-|v|^2/2$. Restrict starts to a logarithmic ball, clip at a large power, and smooth $b_1$ in tilt at width $W^{-\epsilon}$. By shear this tilt is a spatial face shift and a quadratic constant inside its expectation, so Taylor approximation has arbitrary power accuracy in $L^p$, including the stationary mean derivatives up to two by differentiating the convolution. Section 6.2 in units of the logarithmic ball gives
$$
 b_{t+1}-b_t=-\tfrac12{\rm tr}\,Q_t+O_{L^p}(W^{-\beta-\delta_1})
$$
for some $\delta_1>0$. Rescaling the increment to length $u$ yields a locally uniform error $O(u^{1+\xi\delta_1})$ since $\kappa+\xi\beta=1$. Continuity of $b_t$ follows by (1) and localization, so the uniform limit of forward quotients is continuous and gives the two-sided derivative. Thus $\mathrm{tr}\,Q_t=-2\partial_t b_t$. On rotation-invariant tests the Hessian is half its trace times the identity, proving the stated factor. $\square$

Pushing (22) to the affine quotient annihilates both derivatives, so existence of a strict power margin is equivalent in these two formulations. Track 146 (1.7) gives an $L^2$ conclusion for a fixed finite projection under its infrared hypothesis. Neither the order of the supremum nor the growing windows in (25) follow from that statement.

## 7. Direct analysis of the unpinned transition

### 7.1. A fixed-scale operator with small essential radius

There is a way to turn the remaining problem into a point-spectrum question for one *ordinary profile* transition. The operator below is defined on observables of the incoming profile itself. No radial expansion, Palm assumption or mixing exponent is used.

For $b\ge2$ set
$$
 (K_b F)(h)=\mathbb E F\big(b^\alpha (T_{0,1-b^{-z}}h)(\cdot/b)\big).
 \tag{28}
$$
This is an operator on profiles modulo constants. It preserves $\mu$, $K_bK_c=K_{bc}$ by composition and scaling, and $\mu^v K_b F=\mu^{b^{-\gamma}v}F$ by shear. In particular $K_b^n F$ evaluated on a stationary input has the law of prediction at time $b^{nz}-1$ in the original spatial units. The same relation holds jointly for any list of tests.

Here is a Banach space on which distant windows can be estimated. Take $s>\beta$, an integer $m$ with $m\gamma>s$, and $\alpha<a<\alpha+s/m$. Use as states the continuous anchored profiles satisfying $h(x)\ge-N(1+|x|)^a$ for some $N$, together with the point input (zero at zero, $+\infty$ elsewhere). They are preserved by (28) by quadratic localization and (1). The tilt identity above concerns bounded observable evaluations on tilted profiles, which need not themselves be states.

For dyadic $R\ge1$ an atom at $R$ is a Borel function of the anchored profile on $B_R$ bounded by
$$
 E_R(h)=\left(1+R^{-\alpha}\sup_{B_R}(-h)\right)^m .
$$
Use the quotient of the weighted $\ell^1$ sum of these weighted sup spaces by **pointwise** equality of the resulting function on the state space. The norm of an expansion $\sum_R a_R F_R$ with atoms $F_R$ is bounded by $\sum_R |a_R|R^s$. Denote the space by $\mathcal X_{s,m}$. The quotient is Banach since every evaluation is continuous by $m(a-\alpha)<s$. In particular
$$
 |F(h)|\le 2\|F\|_{\mathcal X_{s,m}}\,\sup_{R\ {\rm dyadic}} R^{-s}E_R(h).
 \tag{29}
$$
The envelope belongs to every finite $L^p$ by geometric summation. This is the reason for using a sum over radii.

**Theorem 7.1.** On $\mathcal X_{s,m}$ the operator $K_b$ is bounded and
$$
 r_{\rm ess}(K_b)\le b^{-s}.
 \tag{30}
$$
For each $d<s$ there are only finitely many spectral values of modulus $\ge b^{-d}$, all isolated eigenvalues of finite algebraic multiplicity. For the class of all bounded centered affine-invariant tests on $B_1$, a strict improvement over exponent $d>0$ in (TI), with $\beta$ there replaced by $d$, holds **if and only if** every one of their projections onto these generalized eigenspaces is zero. It suffices to check a countable determining algebra of the quotient. Thus for $d=1$ or $11/9$ there is no obstruction from continuous spectrum on this space. This theorem leaves a finite set of possible eigenvalues to investigate. It does not assert their absence.

*Proof of boundedness and localization.* Restrict the initial infimum in (28) to $B_J$ and denote the result by $K_b^J$. For an atom at $R$, put $r=R/b$ and start with the smallest dyadic $J_0\ge 4(1+r)$. Telescope the restrictions by doubling $J$ from $J_0$.

For $r\ge1$, the first restriction costs at most $C_m E_{J_0}(h)$, uniformly in $b$. Indeed the negative part of the unscaled anchored output is bounded by $\sup_{B_{J_0}}(-h)$ plus a logarithmic multiple of $U$, using the trial at zero for the value at zero and the nonnegative kinetic energy for the lower bound. Divide by $r^\alpha$ and use $J_0\le16r$. For $r<1$ a finite bound depending on $b$ suffices. For the difference at $J,2J$ an optimizer outside $B_J$ needs either
$$
 \sup_{B_{2J}}(-h)\ge cJ^2
 \quad\text{or}\quad U(1+\log J)^C\ge cJ^2 .
$$
For the finitely many small $J$ change constants. Regardless of the input, the anchored oscillation of either restricted output is at most $C(Jr+U(1+\log J)^C)$, by comparing at the same optimizing origin for both terminal sites. It follows for $r\ge1$ that
$$
 |(K_b^{2J}-K_b^J)F_R(h)|
 \le C_m(r/J)^{m\gamma} E_{2J}(h).
 \tag{31}
$$
Indeed on the first alternative divide $(1+J r^{1-\alpha})^m$ by $c_m J^{m(2-\alpha)}$, and on the second use the stretched exponential tail. For $r<1$ use $C_{m,b}J^{-m\gamma}$ in place of the displayed factor. Summing with weights $(2J)^s$ gives norm at most $C_{m,s}(R/b)^s$ for $R\ge b$, uniformly in $b$, and bounded norm for the finitely many other radii. The sum agrees with (28) pointwise by localization. For any one state the evolved lower growth constant has finite moments of all orders, by (1) and quadratic domination. Thus summation commutes with expectation by (29) applied to the absolute expansion. This proves boundedness on the quotient.

*Compactness at bounded radii.* For fixed $b,J,R$, the image by $K_b^J$ of the atoms at $R$ is relatively compact in the weighted sup norm on $B_J$. We give the argument, since compactness in $L^p$ alone would be insufficient. The anchored oscillation bound just used, with constants adjusted for $R/b>J$, allows clipping the output tests at a common constant with uniformly small error. For bounded tests the following finite approximation applies uniformly over **all** continuous initial prices on $B_J$.

Use the end lists and the two-sided compatibility construction of §2.2 at a uniformly sampled mesh time. These use only the cost array, with fixed apertures, and fail with probability tending to zero. On the good representation, for each scalar component $c$ the output costs at terminal sites are minima of routes, one for each assigned pair $(i,j)$ of end-list positions, of the form
$$
 \inf_{x\in B_J}\{h(x)+D_{\rm left}(x,i)\}
       +a_{ij,c}+Z_c+D_{\rm right}(j,y).
 \tag{32}
$$
Here $Z_c$ has the priced scalar law of §2.2 and all other costs are fixed given the exterior. In general the first term depends on $i$ even for fixed $c$. The compatibility of assigned **incoming** prices makes the entrance cost at each point of $V_c$ equal to a common function plus a constant depending on $i$. To shift $Z_c$ once for all outgoing choices one also needs the assignment set to be a product, which was not used for (4).

The following completion of the list supplies it. Admit every pair from the product of the incoming and outgoing indices occurring at $c$, whether or not assigned there. Every additional route is legitimate. On both faces the prices for these indices still differ by constants, so $a_{ij,c}=a_{i,c}^{-}+a_{j,c}^{+}$ on the product. Restricted to the same $V_c,V_c^+$ the resulting cost is exact for each new route. All original minima are retained and no cheaper value is possible. Thus after minimizing over $i$ the first term plus $a^-_{i,c}$ gives a **single** scalar $B_c(h)$ per component. This conclusion holds in the original field, and hence up to the same arbitrarily small error with the independent scalar copies.

Subtract $\min_{B_J}h$ in (32), which does not change the observation. With arbitrarily high fixed probability the functions $D_{\rm left}(\cdot,i)$ all lie in a fixed compact subset of $C(B_J)$ by (1) and its modulus. At a fixed mesh the lists are bounded in size after discarding a further small probability. Approximate that compact set by a finite sup net $g_1,\ldots,g_N$. Partition the initial prices by a finite quantization of
$$
 \inf_{B_J}(h+g_j)-\min_{B_J}h,\quad 1\le j\le N .
$$
These numbers lie in bounded intervals. Two inputs in a cell change every $B_c$ by at most three times the mesh of the net and quantization. Conditional on the exterior the change is absorbed by translating the independent scalar variables, at arbitrarily small total variation cost by (3), taking first the bend grid large, then the quantization fine. Hence all the bounded-test predictions have oscillation arbitrarily small on a common finite partition. Approximating by values at representatives proves total boundedness in sup norm. Since $E_J\ge1$ this proves the required compactness. No boundedness of the initial price oscillation was imposed.

*Essential radius and projections.* For fixed $b$, the image of atoms at any fixed $R$ is relatively compact by (31) and summation of the compact restrictions. On the unit ball of the quotient, choose expansions of norm at most two. The bounded-radius part of their image is relatively compact and the part $R\ge b$ has norm at most $2C_{m,s} b^{-s}$. The same estimate holds for $K_b^n$ with $b^n$ in place of $b$, by (28). To avoid a linear selection of quotient representatives, one can either use the measure of noncompactness formula for the essential radius or the following equivalent finite-codimension argument. For each $n$ cover the compact part by a finite net of accuracy $b^{-ns}$ and take its span $L_n$. Then on the annihilator of $L_n$ the adjoint of $K_b^n$ has norm at most $C b^{-ns}$. This is the usual measure of noncompactness bound. A direct spectral justification is given below.

For $|\lambda|>b^{-s}$ choose $n$ so that the image of the unit ball under $A=\lambda^{-n}K_b^n$ is covered by finitely many balls of radius $\epsilon<1/8$. The map $I-A$ has finite kernel by the separated unit vectors criterion in an infinite-dimensional subspace. It has closed range since otherwise a bounded sequence at distance one from the kernel with $(I-A)x_j\to0$ and norms at most two has a convergent subsequence. Indeed the covering radius of its set, ignoring finitely many terms and taking the infimum over finite covers, is unchanged by applying $A$, which reduces that radius by a factor at most $\epsilon$ by linearity. The cokernel is finite by projecting the cover to the quotient by the closed range, where $A$ acts as the identity. Thus $I-A$ is Fredholm. The commuting factors of $I-A$ are invertible modulo compact operators by the Fredholm characterization, giving (30). Equivalently, on the exterior of the disk the Fredholm index is zero by continuation from infinity. The isolated finite-multiplicity conclusion follows by the analytic Fredholm theorem (locally eliminate the invertible block on complements of the finite kernel and cokernel and use the finite determinant).


*Why the stationary law detects every nonzero eigenvalue.* The restriction map to $L^1(\mu)$ can have a kernel. The key fact is
$$
 F=0\quad\mu\text{-almost surely}\qquad\Longrightarrow\qquad
                   K_b F=0\quad\text{at every state}.
 \tag{33}
$$
This avoids any assumption that point-source data are typical under $\mu$.

Here are the support details. Fix a state $h$ and the exponent $a$ above. We can choose stationary samples $g_n$ outside any specified $\mu$-null set, with the **same** lower growth bound $-C_h(1+|x|)^a$, such that for every fixed dyadic $J$ and every continuous price $f$ on $B_J$,
$$
 \inf_{B_J}(g_n+f)\longrightarrow \inf_{B_J}(h+f).
 \tag{34}
$$
Take successively finer finite nets in increasing balls, including zero and nets on the inside of each smaller dyadic ball. At the point input keep only zero. Prescribe wells with prices $h(z_i)$ on this finite list. Use *Pairs*, “A finite list of prescribed minima”, with the stationary incoming profile in place of its droplet. For precision, before the final layer require $g(x)\ge-C(1+|x|)^a$ with fixed $C$, and bounded values and a uniform modulus near the finite list, with positive probability. The latter bounds may depend on the list. This is possible by stationarity and compact continuity. In the last layer of length $\delta$ take savings $M+g(z_i)-h(z_i)$ at the sites, in separated tubes of radii three times the respective savings times $w(\delta)/q(\delta)$. Take $M$ large after the list, then $\delta$ small. The confined crossings and their simultaneous lower bounds have positive probability by the cheap lemma and independence exactly as in the proof of “targets” in *Pairs*. On the intervening exterior impose (1) with fixed large constant on paths avoiding the inner tubes, independent of the confined crossings. Conditional failure of the enlarged-tube lower tests is $o(1)$ for a fixed list.

For paths missing the tubes, minimize the lower bound for $g$ plus the kinetic cost and the logarithmic error in (1). This gives $-C'(1+|x|)^a$ independently of the list. A visit followed by an exit from the enlarged tube costs at least $2H_i^2 q(\delta)-H_i q(\delta)-o(1)$, $H_i=(M+g(z_i)-h(z_i))/q(\delta)$. This pays all fixed list costs and a possible final saving for small enough $\delta$. Between visits all endpoints are in a fixed bounded set for that list and the errors are $o(1)$. For the terminal exterior portion retain half the kinetic cost to absorb the spatial logarithm. A visit without exit ends in a shrinking neighborhood of $z_i$, with arrival price at the first contact at least $g(z_i)-o(1)$ by the incoming modulus and kinetic cost. Thus after adding $M$ the output there is at least $h(z_i)-o(1)$, and at $z_i$ it is at most $h(z_i)+o(1)$. At zero the added constant anchors to within $o(1)$. This proves the claimed uniform lower bound, since $h$ has that bound, and (34) by choosing errors and radii tending to zero and $M\to\infty$. Each selection is from an event of positive stationary probability.

For fixed $R,J$, (32) and its product completion imply $K_b^J F_R(g_n)\to K_b^J F_R(h)$. In fact (34) is uniform on compact sets of prices by the sup Lipschitz bound, and all the compared scalar offsets converge. The clipping, exceptional probability and (3) arguments apply as before, including at the point input. Let $J$ increase using (31) and the uniform lower bound, then approximate a general $F$ by its atomic sums using boundedness and (29). This proves the same continuity for $K_b F$. Stationarity gives $K_b F=0$ almost surely under the hypothesis in (33), so choose the samples there. This proves (33).

On every finite sum of generalized eigenspaces away from zero the $L^1(\mu)$ seminorm is therefore a norm, since the restriction of $K_b$ is invertible there. If the projections in the theorem vanish, spectral decomposition on the complementary invariant space gives $\|K_b^n F\|_{\mathcal X_{s,m}}\le C b^{-n(d+\epsilon)}$ on the centered unit tests for some $\epsilon>0$. Use (29) and interpolate between consecutive lags by Markov contraction on conditional variation. Conversely a strict power bound gives that decay in $L^1$ for each such test. The complementary part already decays faster than $b^{-nd}$. On the finite-dimensional projected space a nonzero vector cannot have that decay by the finite Jordan form and equivalence of norms. This proves the theorem. $\square$

### 7.2. Fixed tests suffice, and the same coefficients apply to flat and point input

**Corollary 7.2.** For $0<d<s$, it suffices to have for each individual smooth bounded affine-invariant cylinder $F$ on the unit ball
$$
 \|\mathcal P_t F\|_1=o(W^{-d}).
 \tag{35}
$$
In fact it suffices to test a countable smooth Fourier determining system on finite lists in a dense set with the three reference points included. Then the whole-ball (TI) conclusion holds past $d$, with a common strict margin for all finite moments.

*Proof.* The Jordan argument still applies to little-oh at the endpoint, including nontrivial Jordan blocks. For the determining system use linear combinations and bounded pointwise limits. More precisely the family of $K_b F$ for bounded tests on a fixed ball is relatively compact in $\mathcal X_{s,m}$ by the proof of Theorem 7.1. For a uniformly bounded pointwise convergent sequence, dominated convergence at **every state** determines all subsequential limits, so the images converge in norm. The spectral projection commutes with $K_b$ which is invertible on its range for the spectral values under consideration. The bounded functional monotone class theorem on the quotient now proves the claim. One may use rational frequencies since their characters form a separating algebra with their conjugates. $\square$

The corresponding infrared input for each test is simply
$$
 \sigma_t^F\{ |k|\le W^{-1+\epsilon}\}=o(W^{-2d})
 \tag{36}
$$
for some $\epsilon>0$, where $\sigma_t^F$ is the spatial covariance spectral measure of the conditional prediction. Indeed the complement costs $O_N(W^{-N})$ by terminal translation smoothing. To check this, smooth at length $W^{1-\epsilon/2}$ with vanishing moments of sufficiently high order as in §6.1. The error variance is the integral of the squared modulus of one minus the multiplier. Outside the ball that multiplier tends uniformly to zero. This proves (35) by Cauchy–Schwarz. With the convention of averaging the structure factor, a bound $O(W^{-(2d-2)-\delta})$ for all sufficiently small $\epsilon$ suffices by the area of the ball. At $d=\beta$ the average exponent is $4/9$ plus a strict margin. This removes frequency uniformity and general stencil size from the required input. It does not remove the nonlinear signed term in the infrared estimate.


**A single infrared average with no widening of the frequency window.** In fact one can do better than (36). Enumerate the countable tests of Corollary 7.2 as $F_j$, normalized to modulus at most one. Define
$$
 \mathcal I(W)=\sum_{j\ge1}2^{-j}
       \int e^{-W^2|k|^2}\,d\sigma_t^{F_j}(k),\qquad W=w(t).
 \tag{36a}
$$
This is measurable using two independent terminal evolutions of the same initial input. Multiply the centered test in one by the conjugate of its translate in the other, integrate the displacement against the centered Gaussian with covariance $2W^2 I_2$, then take expectation. No spectral density is required. For each of $d=1,\beta$ one has the following dichotomy.
$$
 \begin{split}
 &\mathcal I(W)=O(W^{-2d-\epsilon})\ \text{and (TI) holds strictly past }d,
 \quad\text{or}\\
 &\liminf_{W\to\infty} W^{2d}\mathcal I(W)>0 .
 \end{split}
 \tag{36b}
$$
In particular for the Gaussian average it suffices to find **one sequence** of widths with normalized average tending to zero. At $d=1$ the corresponding area-normalized test is just $\liminf W^2\mathcal I(W)=0$. This excludes a logarithmically slow approach to zero as the sole obstruction.

To prove this, if the projections all vanish use Corollary 7.2. Otherwise choose a single $F_j$ having nonzero projection at modulus at least $b^{-d}$ after centering. At times $t_n=b^{nz}-1$ the rescaled conditional predictions are $K_b^n(F_j-\mu F_j)$. Under the stationary change of units, spatial translation by $y$ at the output is translation by $y/b^n$ of the macroscopic input. Thus the square root of the corresponding term in (36a), before its weight, is the $L^2(\mu)$ norm of this vector convolved under input translations by a Gaussian of standard deviation $w(t_n)/b^n\to1$. Translations here act by $\tau_x$ and are strongly continuous by density of bounded continuous local functions. This smoothing is injective on $L^2$ since its Fourier multiplier is everywhere positive, by the spectral measure identity. Consequently its norm is bounded below on the unit sphere of the finite-dimensional projected space, uniformly for large $n$, by (33) and compactness. The complementary part is $o(b^{-nd})$ in $L^2$. A nonzero projected vector under $K_b^n$ has norm at least $c b^{-nd}$ for all large $n$ by Jordan form, using the highest nonzero generalized coordinate in one block. This proves the lower bound along $t_n$. The unsquared smoothed norms are nonincreasing with $t$, since $M_u$ commutes with spatial translations and contracts $L^2(\mu)$ and the Gaussian widths increase. Comparison with the next $t_n$ proves (36b).

One can also see exactly where a translation cancellation helps in this test. By *Rays*, the cone proposition applied to a common final field and two stationary inputs gives a positive power $W^{-a_0}$ for conditional prediction of arbitrary bounded local tests in $L^1$, uniformly on any fixed ball. Indeed the optimizing starts lie in a logarithmic multiple of $W$ except with superpolynomially small probability. Their speeds are within the cone at parameter $R=w(t)^{z/2}$ by the power bounds. The common point in reversed time makes their endpoint cost increments agree by swapping. Thus one may take any sufficiently small $a_0>0$ below half the time cone exponent times $z$. The proof of Theorem 7.1 then gives a positive common exponent $a_1$ in every fixed moment for centered bounded tests. Smoothing in the translation coordinate by Theorem 2.1 gives $k$th spatial derivatives of the prediction bounded in $L^2$ by $C_{k,\epsilon}W^{-k+\epsilon}$ on compact sets, with the truncation and dyadic summation of §6.3. Interpolation by finite differences with the zeroth order bound gives a first derivative $O(W^{-1-a_1/2})$, decreasing $a_1$ if necessary. In particular every fixed translation difference passes $d=1$. Equivalently all spectral projections down to that threshold agree on a test and its fixed translate, by the same Jordan argument. A spatially constant coefficient on translates is still permitted. This calculation does not provide the vanishing sequence in (36b).

**Corollary 7.3.** Suppose (35) holds at $d=\beta$. Then (22) extends to flat and point initial data, with deterministic coefficients there. More generally the extension is uniform pointwise with an error bounded by the envelope in (29) evaluated on the starting profile in macroscopic units. In particular there is no need to identify the quadratic coefficient with a moment of a probability distribution.

*Proof.* Use bounded smooth tests $L_i,L_{ij}$ on $B_1$ dual to the five mean tilt responses, with stationary means zero, so that the polynomial response to order two is respectively $v_i,v_i v_j$ for $i\le j$. They exist by multiplying the linear and quadratic coordinate tests of (27) at $r=1$ by a smooth expanding cutoff and inverting the resulting matrix, which tends to the identity by the profile moments. Write
$$
 F^\perp=F-\mu F-\sum_i\mu_i(F)L_i-\tfrac12\sum_{ij}\mu_{ij}(F)L_{ij},
 \qquad L_{ji}=L_{ij}.
$$
By §6 and the spectral argument, the projections of $F^\perp$ to modulus $\ge b^{-\beta}$ vanish. Hence $\|K_b^n F^\perp\|_{\mathcal X_{s,m}}=O(b^{-n(\beta+\delta)})$ uniformly for unit bounded $F$. For $L_i$ the only possible projection in that region is an eigenvector at $b^{-\gamma}$, and for $L_{ij}$ at $b^{-\beta}$. To see this without an assumed simple spectrum, let $f$ be the corresponding coefficient $U_{1,i}$ or $Q_{1,ij}$ in $L^1(\mu)$ and $j'=1,2$ its degree. By (27), scaling and the tower, $K_b f=b^{-j'\gamma}f$ in $L^1$. Indeed the first evolution has duration $1-b^{-z}$ and the predicted coefficient on the rescaled profile uses the remaining duration $b^{-z}$. Section 6 gives
$$
 K_b^n L=b^{-nj'\gamma} f_{1-b^{-nz}}+O_{L^1}(b^{-n(\beta+\delta)}),
$$
where $f_u$ is the coefficient at time $u$. For the linear coefficient the convergence of $f_{1-b^{-nz}}$ to $f_1$ needs a rate to exclude a smaller secondary eigenvalue. The following argument handles both degrees without a time regularity assumption.

We show directly the necessary time estimate for $j'=1$. By definition $U_{t,i}$ is the spatial derivative at zero of the conditional mean of $T_{0,t}h$ in $L^p$. For positive times near one, this mean has spatial derivatives of all orders in $L^p$, locally bounded uniformly in time. Restrict starts to a logarithmic ball at resolution $L^{-1}$ and clip at a logarithmic height. The omitted error is $O_{p,N}(L^{-N})$ uniformly on a fixed terminal neighborhood. Theorem 2.1 gives derivative bounds $C_j L^{\epsilon j}$ for arbitrarily small $\epsilon$ with adjusted constants. Smoothing in position at width $L^{-1}$ and summing dyadic differences as in §6.3 gives the asserted derivatives. The difference of the two means at times $t,t+u$ equals the prediction of $b_u$ at the translated profile. Its pointwise norm is $O_p(u^\kappa)$, which by itself is insufficient. Use instead the identity
$$
 b_{t+u}-b_t=-\tfrac12\int_t^{t+u}\mathrm{tr}\,Q_v\,dv .
$$
It gives $O_p(u)$ uniformly under spatial translation by stationarity. Interpolating with the locally bounded spatial derivatives of the two means gives $O_p(u^{1-1/k})$ for the first spatial derivative, for each fixed $k>1$ (finite differences at spacing $u^{1/k}$). Thus $f_{1-b^{-nz}}-f_1=O_{L^1}(b^{-nz(1-1/k)})$ for degree one, more than required. For degree two continuity in $L^1$ follows from the uniform small-stencil approximation and continuity of each fixed prediction. The limit $b^{nj'\gamma}K_b^nL\to f_1$ now identifies the main projected vector, and for degree one the stated rate excludes all other projections down to $b^{-\beta}$. For degree two convergence excludes all other projections down to that same endpoint by the finite Jordan form. By (33) the eigenvectors have unambiguous pointwise extensions.

For all lags put $B=(1+t)^\xi$ and write $B=b^n c$ with $2\le c<2b$, adjusting $n$ by a bounded amount. The operators $K_c$ are uniformly bounded there by (31) and commute with $K_b$. On the identified vectors they act by $c^{-j'\gamma}$ by the $L^1$ identity and (33). Thus on an initial profile rescaled to $h_B(x)=B^{-\alpha}h(Bx)$ the expansion has coefficients $B^{-j'\gamma} f_1(h_B)$ up to the stated error. On the flat and point states $h_B=h$. The use of $1+t$ in this representative changes a pure $t^{-j'\xi\gamma}$ leading power by a strictly higher order. At stationary input these representatives agree to the stated accuracy with (27), whose exact tower convention remains unchanged. $\square$


### 7.3. Uniformity near a self-similar law

There is a further distinction between a fixed law and the local uniform version used in Track 147. Here is a perturbation result for the one-sided transition. It uses weak convergence of the fields and permits mutually singular microscopic samples.

**Theorem 7.4.** Let $D_*$ be self-similar and satisfy (35) at $\beta$. Use the compact family of continuum limits for the same model with the uniform estimates of §1 in their own units and the two power bounds of *Rays*, equation “powers”. There is a weak neighborhood of $D_*$ and $\epsilon>0$ with the following property. Take a descent in time units $T_0>T_1>\cdots>T_n$ of fixed time ratio $B^z$ for a fixed sufficiently large $B$, and assume all normalized laws on this descent are in the neighborhood. Write $q_i=q(T_i)$, $w_i=w(T_i)$. Evolve in the outer law for time $T_0-T_n$ and observe the unit ball in the inner units. The conditional law for a starting profile $h$ in outer units admits an expansion
$$
 \mu_n+\sum_i u_i(h)(\mu_n)_i+
       \tfrac12\sum_{ij}v_{ij}(h)(\mu_n)_{ij}+
       O_{\rm TV}\big(E(h)(w_0/w_n)^{-\beta-\epsilon}\big),
 \tag{37}
$$
where $\mu_n$ is the stationary law in the last units, indices on its derivatives are spatial, and $E$ has uniformly bounded finite moments on stationary input and equals a constant on flat and point input. The first and second coefficients are bounded by $C E(h)$ times the first and second powers of $(w_n/q_n)/(w_0/q_0)$, respectively. They are centered for stationary input. A remaining factor between 1 and $B^z$ can be combined with a neighboring step. A bounded common parabolic change of units is allowed by conjugating the observation and the initial profile. This is a deterministic-window result. The estimate does not include conditioning on the position of a winner.

*Proof.* I give the operator details, including the argument that avoids perturbation in norm on arbitrary Borel functions. For successive normalized laws write $K_{i,j}$ for the prediction in outer units $i$ to a terminal test in units $j$. It evolves for time $1-T_j/T_i$ and scales space by $r=w_j/w_i$ and height by division by $u=q_j/q_i$. Thus $K_{i,j}K_{j,k}=K_{i,k}$, and the stationary tilt $v$ becomes $(r/u)v$.

In the space of §7.1 modify the envelope and parameters as follows.
$$
 E_R(h)=(1+R^{-1/2}\sup_{B_R}(-h))^{14},
 \qquad s=6,\qquad a=3/5 .
 \tag{38}
$$
Write $E(h)=2\sup_R R^{-6}E_R(h)$. The upper time power strictly below $1/3$ gives uniform stationary profile moments at radius $R$ bounded by $C_p R^{1/2}$ for $R\ge1$, by changing to the units at width $R$. In fact the exponent can be taken strictly smaller than $1/2$. This gives the asserted envelope bounds.

Here is how to obtain uniform versions of the array estimates. In §2 use the two powers $0<k_-<k_+<1/3$ of *Rays* in place of exact scaling. For durations $h\le b_0=h^{1-\nu}$ the ratio $q(h)/q(b_0)$ is $O(h^{\nu k_-})$ and $w(h)/w(b_0)$ is $O(h^{\nu(1+k_-)/2})$. In the component diameter estimate take $2\rho<\nu(1+k_-)/4$ and in the local comparison test take exponent less than $\nu k_-$. The witness multiplicity is bounded by $C h^{-10\nu(2+k_+)}$ by the same count in *Pairs*. All remaining comparisons cost at most fixed powers by the same scale bounds. The single-field estimates of *Midpoints* and the equal-law case of *Pairs* are uniform in these units. Thus (2) and the finite partition proof for (32) are uniform at fixed positive durations in compact intervals. The stationary tilt laws have uniform TV derivatives at unit radius by §6.3, which only needs the last slab for this assertion. The derivatives through order three also have uniformly integrable polynomial height weights. To see it, on heights exceeding $L$ approximate a derivative by finite differences of small step $L^{-A}$, with TV error $O(L^{-A})$ by the next derivative bound. The actual translated probabilities there have superpolynomial tails. Sum dyadic annuli, choosing $A$ arbitrarily large. Weak continuity of the stationary law follows from the uniform cone estimate by approximating on each compact set by a long trip as in Track 147, Theorem 1.1. Consequently its tilt derivatives converge on bounded continuous tests by finite differences.

Let $J_i$ be the row of expectation and first and second tilt responses under $\mu_i$ (here $i$ is a scale index). On atoms at $R$ the order $k\le3$ tilted derivatives cost $C R^k$ for $|v|\le 1/R$, by the unit estimates and rescaling. Indeed the unit tilt is $vR/q(t_R)$ for $w(t_R)=R$ and $q(t_R)$ is bounded below. For an infinite expansion the first three Taylor coefficients through degree two are well defined on the pointwise quotient. To verify this evaluate at stationary input plus $v\cdot x$ cut off beyond radius $2/|v|$, unchanged inside $1/|v|$. The tail of the expansion at $R>1/|v|$ costs $O(|v|^6)$ in expectation by (38). Taylor-expand the other atoms with error $O(|v|^3)$ after summation. The result is independent of the representation. Thus each $J_i$ is uniformly bounded. For these functionals one has exactly
$$
 J_i K_{i,j}=\mathrm{diag}(1,(r/u)I_2,(r/u)^2 I_3) J_j.
 \tag{39}
$$
For a single atom the cutoff at infinity changes prediction on its fixed ball by less than any power of $|v|$, by (1), stationary tails and quadratic localization. Apply the true tilted identity and the cutoff argument. Then sum by continuity.

For each fixed ratio the boundedness and compactness proof of §7.1 applies with (38). More precisely the large-input-radius part of the image of the unit ball, meaning atoms with $R\ge r^{-1}$, has norm bounded by
$$
 C r^6(1+r^{1/2}/u)^{14}.
 \tag{40}
$$
In the proof of (31) use output radius $rR$, divide oscillations by $u R^{1/2}$, and compare with the new envelope on $B_{2J}$. The first restriction costs $C(1+r^{1/2}/u)^{14}$. On an escape the ratio of the two envelopes costs at most this factor times $(rR/J)^7$, summable with weight $J^6$. The complementary part at bounded radii is collectively relatively compact for fixed ratios near a given one. Indeed for each restriction $J$ the common finite partition proof uses the same compact set of price functions, uniform truncation, and the same finite net. To see compactness **within the continuous functions** of the initial price, the proof of (32) gives a common modulus for the pseudometric determined by the infima against that compact set, up to arbitrarily small error. On a continuous input ball a uniform perturbation shifts every offset by at most its sup norm. Each bounded-radius restricted prediction is therefore continuous for uniform convergence of initial prices. Its compact limits in weighted sup norm are locally uniform limits. The point input is evaluated separately. Summing the tail (31) proves collective compactness in the closure $\mathcal C$ of continuous local weighted functions, allowing an arbitrary value on the point state. All constants in (40) are uniform for durations between $1/2$ and 1.

On $\mathcal C$ we have strong convergence of $K_{i,i+1}$ to the fixed step $K=K_B$ when the normalized laws converge to $D_*$. For a local continuous function use fixed start restriction and the common compactness just proved. At every fixed input the output laws converge weakly by continuous minimization on compact sets and (1), with uniform integrability. This identifies every subsequential norm limit by pointwise evaluation. Then use (31) and density. Likewise $J_i$ converges strongly there by the derivative argument. Uniform boundedness makes these convergences uniform on compact subsets.

At the fixed point, (40) for $r=B^{-n},u=B^{-n\alpha}$ gives essential radius at most $B^{-D}$ with
$$
 D=6-14(1/2-\alpha)>\beta.
$$
The proof of (33) works unchanged for (38). Theorem 6.1 and the spectral argument imply exponential decay on $\ker J_*$ at a rate $C B^{-n(\beta+\epsilon_0)}$ for some $\epsilon_0>0$. To verify the last assertion first take finite sums of atoms and subtract fixed bounded continuous probes dual to $J_*$ including the constant. At any fixed support the stationary expansion (22) applies by scaling, with the same power. Polynomial envelopes are allowed by truncating at $W^\delta$ for arbitrarily small $\delta$ and using arbitrary moments, including the weighted derivative tails proved above. Thus all projections down to the threshold vanish on these adjusted sums by (33) and the Jordan argument. Approximate a general vector in $\ker J_*$ by them. We may decrease $\epsilon_0$ so $\beta+\epsilon_0<D$ and $\beta+\epsilon_0<3\gamma$.

Here is the finite-block perturbation argument. Fix $n$ and let all $n+1$ laws tend to $D_*$. For arbitrary $F_n$ of norm at most one with $J_n F_n=0$, put $F_i=K_{i,n}F_n$. They satisfy $J_i F_i=0$. Let $P$ be projection onto $\ker J_*$ along the fixed probes. For $k=n-i$ the possible $F_i$ lie within $C B^{-kD}$, in the limit superior, of a fixed compact subset of $\mathcal C$ depending on $k$. This is (40) and the bounded-radius assertion with the **full ratio** at $k$, using a common cutoff $R\ge 2B^k$ for nearby laws. For $k=0$ use the zero compact set and a bound one. Therefore
$$
 \limsup\|(I-P)F_i\|\le C B^{-kD},\qquad
 \limsup\|(K_{i-1,i}-K)F_i\|\le C_B B^{-kD}
 \quad(i\ge1).
$$
The first bound uses $J_i F_i=0$ and applies also at $i=0$. The constants are independent of $n,k$ since the limits are taken at fixed block length. In the recursion for $P F_{i-1}$ the main term is $K P F_i$ by (39). The other terms are bounded by $C_B B^{-kD}$. Summing the recursion using decay on $\ker J_*$ gives
$$
 \limsup\|K_{0,n}F_n\|\le C_B' B^{-n(\beta+\epsilon_0)}.
$$
Choose one large $n$ and then a neighborhood so this block contracts by $B^{-n(\beta+\epsilon_0/2)}$. Iterate by (39), with a bounded remainder. Since the individual spatial ratios tend to $B$, shrinking the neighborhood gives the strict power asserted in (37).

Use bounded continuous dual probes for $J_i$, obtained by inverting the nearby finite response matrices. For order $k=1,2$ their propagated norm is $O((r/u)^k)$. Indeed at each step subtract the probe with the transported response (39). The residual belongs to the corresponding kernel, has bounded one-step norm and decays under the earlier product. The ratio for each order is near $B^{-k\gamma}$ and dominates the strict remainder, so this sum is geometric. Subtract the probes from an arbitrary bounded ball test, apply the kernel estimate and evaluate by (29) with (38). This proves (37) and the centering. Ratios in a fixed extra compact interval away from time ratio one have the same boundedness by (31), proving the endpoint convention. $\square$


### 7.4. What two branches can do on a fixed disk

**Lemma 7.5.** Fix $a<1$, $a>0$, and $K<\infty$. For any two anchored continuous inputs satisfying $|h(x)|\le K(1+|x|)^a$, one can couple ordinary evolutions for the same fixed positive duration, depending only on $K,a$, so that with probability at least $p(K,a)>0$ the outputs agree modulo constants on $B_1$ **and** both have at least two different optimizing origins there. One origin is in each open half-plane perpendicular to $e_1$, and the two competing regions agree. No planarity property of paths is needed.

*Proof.* I give the details that matter for changing the dimension and forcing a switch inside the disk. Take three layers of length $l$ with center pairs $\pm e_1,\pm 2e_1,\pm e_1$, ordinary intervals of length $d$ between them, and ordinary initial and final durations $t_0,f$. On ordinary intervals impose (1) and the modulus with a common large fixed bound. On a special layer put $l^\kappa H=M$ and $r=Hw(l)$. Use the simultaneous cheap crossings within $r/8$ of each center with savings at least $M$, lower bound kinetic minus $M+\omega$ in the closed $3r$ tubes, and meeting of any two confined paths saving at least $(1-\epsilon)M$ each relative to their endpoint kinetic costs in the same tube. Use the ordinary lower bound outside the two $r$ balls. Here $\epsilon>0$ is small fixed and $\omega>0$ can be arbitrarily small. The event has positive probability for arbitrarily large common $H$.

Indeed the level proof of Track 138 (18)–(19) uses the disjoint-trip estimate of *Braids*, which applies in this transverse dimension. To recall why no ordering is required, at a level with $I((1-2\epsilon)H)\ge 3I(H)/4$, $I(x)=-\log\mathbb P(D_{0,1}(0,0)\le-x)$, the probability of two disjoint fast trips is at most a polynomial times $\exp(-3I(H)/2)$ plus a negligible modulus error. The second level inequality there pays for the net on two consecutive corrections in the enlarged tube. Passing from one coordinate to two only increases the fixed polynomial in the nets. The proof of level selection uses the polynomial upper and lower bounds on $I$, which follow here by concatenation and (1). Condition on the two confined crossings and use separated tube independence as in §7.1. A path visiting a ball but leaving the corresponding enlarged tube pays at least half its endpoint kinetic cost plus $MH/2-M-\omega$ less the ordinary logarithmic error. Split at successive visits and exits, retaining half the kinetic sum and using displacement at least $2r$ for each completed excursion, including an initial inward journey if needed. This is precisely the Euclidean estimate (19) of Track 138.

Translate the middle layer by $\theta e_1$, $|\theta|\le1/10$, interpolating in the two gaps and using zero translation elsewhere. For each fixed $\theta$ the transformed field has the ordinary law. In original coordinates admissible path classes are fixed and the two gap actions acquire just their kinetic changes. Choose $t_0$ small enough that every optimizer to a neighborhood of $i e_1$, $i=\pm1$, starts in the half-plane of sign $i$. The cost from the wrong half-plane diverges uniformly as $t_0$ decreases by the kinetic bound. Write $g_i$ for the arrival value there at the center. Choose $f$ small so that the final cost from $-i e_1$ to $i e_1$ exceeds that from $i e_1$ by more than ten, even after subtracting their respective costs to zero. This uses $2/f$ and (1).

Now choose $d$ small, then $M$ large, $\omega$ small and finally $H$ large at the indicated levels. The constrained minima with labels $(i,j,k)$ on the three layers are, uniformly on $B_1$, within $3\omega+o_H(1)$ of
$$
 -3M+g_i+\frac{(2j+\theta-i)^2+(k-2j-\theta)^2}{2d}
       +S_1(i,2j)+S_2(2j,k)+D_f(k e_1,x),
$$
where $S_1,S_2$ are the original gap corrections at the indicated axial sites. Use the center trials and the confined lower bounds, then the ordinary modulus as $r\to0$. Missing a layer forfeits $M$ up to bounded errors. A nonconfined visit incurs the excursion cost above. In summing the lower bounds, all nodes have distance at most $\sqrt{2T J}$ from the endpoint for total duration $T$ and endpoint kinetic sum $J$, so $J/4+C_K$ absorbs the input and ordinary errors. Thus neither alternative competes. A label mismatch costs at least $2.9^2/(2d)$ on a single gap, against at most $1.1^2/d$ on both for a constant label. The same center comparison forces every constant-label optimizer to save at least $(1-\epsilon)M$ on the last layer. A deficit would cost $\epsilon M$ up to $O(\omega)+o_H(1)$.

For constant label $i$ let its constrained value be $C_i(h,\theta,x)$. Meeting on the last layer and swapping tails in both directions give
$$
 C_i(h,\theta,x)=C_i(h,\theta,0)+B_i(x)
$$
with $B_i$ independent of both input and translation. Set $G_h=C_+(h,\theta,0)-C_-(h,\theta,0)$. Its value is $4\theta/d+O_{K,t_0,f}(1)$. For a fixed admissible path of label $i$ the kinetic change has derivative $(2i+2\theta+O(r))/d$. Integrate before taking the infimum. Subtraction gives slopes of all secants of $G_h$ between $3/d$ and $5/d$. Thus its image covers $[-1,1]$ and the pushforward of uniform translation dominates $d$ times Lebesgue measure there. Couple the two shifts by the inverse maps on that common part, using the residual laws on failure. Each shift is uniform conditional on the original field, so the marginals are correct. On success the minimum of the two branches is identical up to a constant and each branch wins strictly at its own center by the choice of $f$. Ties have the same partition in both samples. This proves the lemma with $p=2d$ times the probability of the base event. $\square$

The lemma uses one component of the available translation. The difficulty with iteration is visible even with perfect matching of the two branch *laws*. For a depth flag $I$ and the affine quotient observation $Y$, write $p(h)=\mathbb P(I=1\mid h)$, $p^*=\mathbb E p$ and $\lambda_i^*$ for the stationary observation laws given the flag. Any coupling matching the flags has failure at least $|p(h)-p^*|$. For the marginal of $Y$ the exact signed difference is
$$
 (p(h)-p^*)(\lambda_1^*-\lambda_0^*)
 +\sum_{i=0}^1\mathbb P(I=i\mid h)(\lambda_i(h)-\lambda_i^*) .
 \tag{41}
$$
In a binary experiment take $p(h)=W^{-\theta}(1\pm1/2)$ equiprobably, and fixed distinct branch laws independent of $h$ given the flag. The second term vanishes while the first has exactly exponent $\theta$. Equal branch laws instead give zero. This proves a limitation of inference from even ideal conditional matching and a survival estimate. It is not a lower bound for FPP.

There is also a direct warning about the proposed initial coupling. Coalescence **within** a single evolution need not identify the surviving branch in another. In fact agreement modulo constants for arbitrary typical inputs cannot have an averaged error $o(W^{-\gamma})$ under the present response theory when (TI) holds. The linear probe of Corollary 7.3 has leading coefficient $U_{1,i}$ with nonzero $L^1$ norm. For a direct check independent of nondegeneracy assumptions, (39) and its fixed-law version show $J_*K_b^n L_i$ has linear component $b^{-n\gamma}e_i$. The boundedness of $J_*$ on (38), the finite spectral decomposition and (33) exclude faster decay in $L^1$. Jensen's inequality transfers this obstruction to two independent inputs. Hence identifying such a coupling exponent with a ray separation exponent above $\gamma$ would be inconsistent. The affine quotient removes this particular test.

For the partition version of Track 114 (1.3), the exact bulk term against $F$ is the sum of predictions of centered survival tests times $\lambda_{t+1}^*(F)-\lambda_t^*(F)$. For a short last depth $t$ the test on the earlier price $h$ is the probability of separation on that last interval. Adding $v\cdot x$ to $h$ moves the observation disk to $B_1-tv$ by shear. Thus this scalar is spatially covariant and its **stationary mean** is tilt independent. Pointwise affine invariance would require translation invariance of the conditional probability as a function of its disk center. The summation also leaves the conditional fixed-depth term $\mathrm{II}_{\rm coal}$. Rates for $\mathrm{I}_{\rm bdy}$ and $\mathrm{II}_{\rm sh}$ using self-similarity of conditional depth laws are additional estimates, with time exponents converted by division by $\xi$. The empirical separation and depth exponents are not inputs here. The signed projection criterion (35) acts on the sum including (41). It does not bound a conditional depth law by the price of matching branch heights. Likewise cancellation in Piece 3 of Track 146 does not estimate the other pieces of (36). I find no proof of (35) even at $d=1$.

**The failure of pointwise invariance is genuine.** Let $p(h;B)$ be the conditional probability of more than one starting position for the disk $B$ after duration one. For a positive-$\mu$ set of $h$,
$$
 p(h;B_1)>3/4,\qquad p(h;3e_1+B_1)<1/4 .
 \tag{41a}
$$
In fact choose $L$ large and prescribe wells at $\pm L e_1$ of price $-L^2$ and at zero of price zero by the construction of (34). The zero site fixes the constant. With positive stationary probability the two low wells have these prices to arbitrary accuracy, their neighborhoods have the corresponding lower bounds, and away from the three shrinking neighborhoods the price is at least $M-C(1+|x|)^a$ for arbitrarily large fixed $M$ after the list is chosen. The latter follows from the no-visit and completed-exit bounds in (34). On a future slab with (1) bounded by a fixed large constant, every optimum to either disk starts in the two low neighborhoods by quadratic domination, taking $M$ large. Their competing kinetic costs differ by $2L x_1$ up to sign and the error from shrinking the neighborhoods. The correction errors are $O((1+\log L)^C)$. Hence the two sites $\pm e_1$ choose different neighborhoods and the entire translated disk chooses the positive one.

For a sufficiently small radius $r$ of the latter neighborhood, all geodesics from it to the translated disk pass through one common point with probability at least $0.95$. This is the cone proposition in units of duration $r^z$ centered at $Le_1$, first taking its parameter large and then taking $r$ small so the speeds $O_L(r^{z-1})$ are admissible. Use the same future event for all prices from the prescribed set, choosing the failure in (1) below $0.05$. All competing optimal prefixes to this common point have the same starting position almost surely for stationary input. Otherwise exchange them onto the continuation to the fixed disk center. The two optimizers extend backwards along stationary rays, contradicting uniqueness from that prescribed center in *Rays*, Theorem B. To see the extension, continue the starting position by optimizing from the stationary price at successively earlier integer times. At depth $n$ rescale the stationary increments and the cost by $q(n),w(n)$. Their growth constants are eventually logarithmic in $n$ by the stretched exponential tails and summability. Comparing the optimizing start with zero gives displacement at most $w(n)$ times a logarithmic power by quadratic domination. Motion between integers gives the same direction zero. Fubini gives the assertion for almost every price on the positive-probability event. This proves (41a). By shear $p(h-3e_1\cdot x;B_1)=p(h;3e_1+B_1)$. Thus ordinary affine-invariant prediction cannot simply be applied to this fixed-depth test. It does have zero **mean tilt derivatives** after centering, a distinct property.

For comparison, taking the shell bounds of Track 146 (2.2) with their finite Fisher information and separation assumptions, the phase estimate gives spatial exponent $1+\eta_{\rm nc}$ up to arbitrarily small losses. The displayed odd term estimate in that track would give $\eta_{\rm nc}+\gamma_R$. The former clears $1$ with any positive cone power and clears $\beta$ at the benchmark if $\eta_{\rm nc}>2/9$. The latter still needs the signed estimate. Formula (36b) offers a way of testing the sum at the endpoint without assuming a power improvement in advance.



## 8. Four interfaces with the renormalization argument

### 8.1. Approximation numbers, including a distinction about domains

Under (35) at $\beta$, (22) gives, in the notation of Track 99 (1.6)–(1.7),
$$
 a_7(M_t:L^\infty(B_1,\mu)\longrightarrow L^p(\mu))
       \le C_p W^{-\beta-\delta},\qquad p<\infty .
 \tag{42}
$$
The domain means bounded functions of the restricted profile. For literal bounded Borel tests the statement is immediate by taking the finite sum in (22) as approximant. To pass to equivalence classes, the first derivative of the positive tilted law vanishes on a stationary null set by a minimum at zero. For the second derivative, evaluate (22) on every measurable subset of a null set. The left prediction is zero almost surely. By scaling $Q_t$ has law $W^{-\beta}Q_1$. Thus its contraction with the second response of the subset vanishes almost surely. This already suffices for the approximating operator. Alternatively use the finite-dimensional projected vectors of Corollary 7.3. All five responses are independent on bounded tests by the probe construction, and their propagated vectors are independent by (39) and (33), so all the response measures descend. On $O(2)$-**invariant** tests only the mean and trace remain, giving $a_3$ instead. Evenness under $x\mapsto-x$ alone leaves the traceless tensor. Centering reduces the upper rank by one.

This proves the one-profile conclusions of that theorem with signed coefficients. Even a fixed smooth-test statement of the form (35) is enough because of §7. Without §7, estimates for arbitrary fixed stencils with size-dependent constants would prove only the corresponding finite-stencil statement. A fixed whole-ball bound also covers a deterministic mesoscopic ball by scaling, provided the ratio of scales tends to infinity. Taking a ball centered on a selected minimizing site can change its law.

Two distinctions are essential. First, (42) does not by an abstract interpolation argument give the same estimate from $L^2$ to $L^2$. Share an indicator of probability $\exp(-W)$ and, on that event alone, share a uniform real variable, using independent uniform variables otherwise. The conditional TV distance from the marginal is superpolynomially small in every fixed finite moment. On functions of mean zero in the shared real variable supported on the rare event all Hilbert singular numbers are one. Second, the exterior operator with the two-sided winning condition uses (20). It is not the one-profile conditional expectation in (42). Thus calling all three statements “CRIT-SV” can obscure which one has been proved.

### 8.2. The weighted shift

Let $u$ be log radius, $l=\xi\log2$, $0\le d'<d$. On $\mathbb R^r\oplus H^1(e^{2du}du)$ on a half-line, suppose that the degree-one operator in the **actual** coordinates is the sum of the left shift on the second summand and an operator bounded from $\mathbb R^r\oplus L^2(e^{2d'u}du)$ into the strong space. Then
$$
 r_{\rm ess}(\mathbf T_2)\le e^{-dl},\qquad
 \|(I-P_n)\mathbf T_2(I-P_n)\|<1\quad(n\text{ sufficiently large})
$$
for increasing orthogonal finite-dimensional projections tending strongly to the identity. Indeed change variables in both integrals of the Sobolev norm to bound the shift by $e^{-dl}$. The strong-to-weak inclusion is compact by interval compactness and the tail weight ratio. The added operator is therefore compact on the strong space and its compressed norms tend to zero. This proves the analytic implication used in Tracks 87 and 99 under the representation and boundedness hypotheses. A mere essential spectral radius bound would not give the second assertion in an arbitrary norm.

Track 99 (4.4) by itself does not prove membership in these coordinates. For example $e^{-\beta u}$ times a rotating planar unit vector applied to a fixed scalar functional has zero second singular number and its rescaled vector has no limiting value. Even with a limit, the smooth error $e^{-\delta u}\sin(e^{2\delta u})$ has uncontrolled weighted derivative. Convolution on log radius with a smooth compact kernel controls the derivative **if** one already has the pointwise approximation to a common limit before convolution. This follows by putting the derivative on the kernel. A bound for the resulting coordinates in terms of the weak norm and descent to the chosen quotient must still be checked. Equations (22) and (37) do not furnish these assertions for the shell transfer. The compactness theorem in §7 concerns another operator.

### 8.3. Mixed cumulants and a positive result for fixed sites

The problem with the proof of Track 121 (2.8) is already present for three variables. Let $A,B$ be independent fair signs, the outer and inner increments, and let the local variable be $V=AB$. Every conditional moment of $V$ given $A$ is constant. Nevertheless the joint cumulant of $A,B,V$ is one. Conditioning has to propagate the **product** involving the smaller increments. Scaling $A$ by an arbitrary large factor preserves the objection. The signs can all be scalar reflection-invariant observables. This example tests an inference, without modeling an FPP landscape.

There is a repair at a deterministic center. I include it because it identifies a sufficient additional property of the selected-well problem and avoids any use of an infinite cumulant series. Use one stationary profile or two independent stationary profiles evolved in their respective incoming time directions. Both are anchored at the same fixed site. Write $\pi$ for the stationary product law in this subsection. Use the transition $K=K_2$ of (28), independently in the two coordinates if present. In one step also record $A$, the sum of the unscaled height changes at zero, before zooming. A fixed linear combination works as well. Choose a bounded local real variable $V$ at the inner end, possibly using an extra independent slab, invariant in law under simultaneous spatial inversion given inverted inputs. Center $V$ by its stationary mean. A fixed support of arbitrary radius is allowed. Assume (35) at $\beta$.

Start in the outer units and take $n$ steps inwards. In **inner** height units the sum $X_n$ of the height changes has successive multipliers $2^{n\alpha},2^{(n-1)\alpha},\ldots,2^\alpha$. One can add an inner bounded local reflection-invariant height term, with the same joint symmetry with $V$. Put $R=2^n$.

**Theorem 8.1.** There are deterministic constants $c_2,c_3,c_4$ such that for $2\le m\le4$
$$
 \left\|\Delta\kappa_m(X_n,V\mid h)-c_m\right\|_{L^2(\pi)}
       \le C R^{(m-1)\alpha-\beta}.
 \tag{43}
$$
Here $h$ denotes the full starting state and the difference is the cumulant of $X_n+V$ minus that of $X_n$ given that state. The same holds for unconditional cumulants. The first difference is $O_{L^2}(R^{-\beta})$. For real $u$, $|u|\le1$, with $P(u)=\sum_{m=2}^4 c_m(iu)^m/m!$,
$$
 \left\|\mathbb E_h e^{iu(X_n+V)}
       -e^{P(u)}\mathbb E_h e^{iuX_n}\right\|_2
 \le C\sum_{m=1}^5 |u|^m R^{(m-1)\alpha-\beta}.
 \tag{44}
$$
In particular $|u|\le R^{-\alpha}(1+\log R)^C$ gives a logarithmic multiple of $R^{-(2-\alpha)}$. Subtracting any common starting-state measurable variable from the two heights preserves (43) and (44) for conditional laws.

*Proof.* The following operator bounds on the spaces of §7 make control of the smaller increments precise. Use $\mathcal X_j$ with $s_j=6-j\alpha$, $m_j=14+j$, $0\le j\le5$, taking $a>\alpha$ sufficiently close to $\alpha$ in all spaces. For a pair replace the negative sup by the sum of the two negative sups. On the simultaneously even subspace,
$$
 \|K^n(I-\pi)\|_{\mathcal X_j\to\mathcal X_j}\le C 2^{-n\beta},
 \qquad
 L_i F=\mathbb E_h[A^i F(h')],\qquad
 L_i:\mathcal X_j\to\mathcal X_{j+i}\ \text{bounded},\quad j+i\le5 .
 \tag{45}
$$
Here $h'$ is the next state and $L_0=K$. For the first estimate, (31), compactness and (33) hold for the pair by restricting both starting infima, taking product partitions and using independent prescribed wells. For each fixed even bounded local atom multiply the two conditional expansions (22). The terms of first order vanish by simultaneous inversion, while the two quadratic terms and the product of the linear terms have $L^1$ norm $O(2^{-n\beta})$. For polynomial atoms clip at $2^{n\epsilon}$ with sufficiently small $\epsilon$. All omitted actual and stationary moments are smaller than any prescribed power by taking high moments. The same holds for integrals against the absolute tilt derivatives by the finite-difference argument in §7.3. Thus there is no loss in the leading exponent. This excludes every larger projection and every growing Jordan term on the boundary for these centered atoms by (33). Their linear span is dense in the centered even subspace, so the spectral decomposition gives the norm estimate. This reasoning does not require the resulting constants for individual atoms to be uniform in their radius.

For the second bound restrict both the multipliers and the predicted state to starts in $B_J$ and telescope as in (31). The absolute restricted height change is at most $C(\sup_{B_J}(-h)+U(1+\log J)^C)$ with the sum convention, since zero is available. On the first restriction this costs $C J^{i\alpha}$ and $i$ additional envelope powers after expectation. In the successive differences the same factor with $2J$ suffices. On escape due to negative height the remaining $m_j$ powers give the factor $(r/J)^{m_j\gamma}$ from (31). On escape due to $U$ its tail pays all powers. The choice $s_{j+i}+i\alpha=s_j$ gives exactly the desired radius weight at the first restriction and geometric summability in the differences since $m_j\gamma>s_j$. This proves (45).


Write $G_n,B_n$ for the two conditional characteristic functions in (44), in that order. Use polynomials through degree four in $v=iu$, dropping higher degrees temporarily. Write $[\,\cdot\,]_m$ for a coefficient. The exact recursion for these polynomials uses the operator
$$
 K(vR^\alpha)=\sum_{i=0}^4 v^i R^{i\alpha} L_i/i! .
$$
For the actual functions the operator is $\mathbb E_h[e^{iuR^\alpha A}\,\cdot\,]$ applied to the next state. In particular $\|[B_n]_m\|_{\mathcal X_m}\le C R^{m\alpha}$ by (45), expanding the recursion at the outermost positive insertion and summing a geometric series. The coefficient of degree zero is one. All coefficients are even. Define the scalar polynomial $C_n=\pi G_n/\pi B_n$ by formal division and $D_n=G_n-C_nB_n$ in this algebra. Then $\pi D_n=0$, $[D_n]_0=0$ and
$$
 D_n=K(vR^\alpha)D_{n-1}-(C_n-C_{n-1})B_n .
$$
By induction over $m=1,\ldots,4$,
$$
 |[C_n-C_{n-1}]_m|+\|[D_n]_m\|_{\mathcal X_m}
       \le C R^{(m-1)\alpha-\beta}.
 \tag{46}
$$
In degree one the scalar increment is zero, $[C_0]_1=0$ and the residual propagates by $K$. In degree $m>1$ all positive insertions on the right cost at most the right side of (46) by induction. The known lower scalar increments times $[B_n]_{m-i}$ have the same bound. Projecting on $\pi$ annihilates $K[D_{n-1}]_m$ and determines the new scalar increment. The centered residual now obeys the recursion with $K$ and a centered forcing of that size. The sum converges geometrically relative to the last bound because $(m-1)\alpha>0$. This proves (46).

Since $3\alpha<\beta$, $C_n$ converges coefficientwise to $C_\infty$ with the corresponding tail rates, and the same bounds hold for $[G_n-C_\infty B_n]_m$. Define $c_m=m![\log C_\infty]_m$. Formal inversion of $B_n$ and taking the logarithm give (43). In detail the reciprocal coefficients of degree $k$ cost $O(R^{k\alpha})$ in each fixed moment by the envelope estimates and finite products. Each occurrence of a degree $i$ error in the degree $m$ formula therefore costs at most $C R^{(i-1)\alpha-\beta}R^{(m-i)\alpha}$ by Hölder. No conditional characteristic function has been divided at a nonzero frequency.

Finally take the actual difference $G_n-C_\infty(iu) B_n$, subtract its fourth Taylor polynomial, and use the exact recursion. The preceding remainder is propagated by an $L^2(\pi)$ contraction by Jensen and stationarity. On each degree $m=1,\ldots,4$ of the preceding polynomial the exponential Taylor remainder costs
$$
 C |u|^5 R^{(5-m)\alpha}\,R^{(m-1)\alpha-\beta}
       = C |u|^5 R^{4\alpha-\beta}
$$
by (45) or Hölder with the envelope. The initial error is $O(|u|^5)$. Since $4\alpha>\beta$, the sum is bounded by the last scale. Replacing $C_\infty(iu)$ by $e^{P(u)}$ costs $O(|u|^5)$ on $|u|\le1$. This proves (44). $\square$

The proof extends to an inner experiment with coefficients through degree four in the indicated spaces and stationary fifth absolute moments in $L^2$ conditionally. For a finite number of experiments conditionally independent given their outer data, multiply (44) by telescoping the products. The characteristic functions have modulus at most one, the deterministic factors are bounded, and the marginal $L^2$ bounds suffice. For identical experiments the fourth-order polynomial of the product has only the $c_4$ and $c_2^2$ contributions. This is the claimed **upper** count after centering. To obtain distributional error bounds by Fourier inversion requires integrability of the multipliers against the test or a separate smoothing estimate on the actual laws.

**Where the application stops.** In Track 121 (2.1), $M_i$ and the slab perturbation optimize over an entire macroscopic well. A cylinder of radius $2c_1s^\xi$ about its center with $c_1\to0$ does not even contain that well. One can try to use a buffer around the entire well, prove localization, and factor confined experiments before charging the error. A common random additive height must also be kept or removed consistently. Even for a successful factorization, the inner change relative to a fixed center ranges over a growing ball. Recentering at the selected site changes the transition to a conditioned one. There is no uniform fixed-support atom bound supplied by (22) for that experiment. The additional estimate needed in the recursion is (45) on its centered, even residuals including the multipliers, or directly the bounds for the propagated differences in (46) and their fifth-order errors. In that formulation one must check the common scalar coefficients across different wells. The ordinary transition proof above does not justify replacing the conditional experiment by an independent one at its winner.

At $7/29$ the second through fourth margins in (43) are $5/6,4/9,1/18$. At the second margin the integral in Track 121 (2.7) is exactly logarithmic since $2\kappa+\xi(\beta-\alpha)=1$. Thus even a successful application would need a further leading-coefficient cancellation for a log-free statement. Horizontal reflection kills a single first derivative. For two independent arrivals a product of first derivatives survives, as do the separate $Q$ terms. Any identity equating a quadratic coefficient to a square of the first must be proved anew. This is why neither Track 121 Theorem 2 for the selected wells nor the more precise cancellation in Track 147 follows as stated from the replacement.

### 8.4. Backward orbits

Write $T$ for normalized doubling and $\mathcal S_\theta$ for multiplying costs by $e^{-\theta}$ and the spatial arguments by $e^{\theta/2}$. The microscopic identity and stationary switch of Track 147, Lemma 1.1, survive verbatim. With its definition of $\Theta_m$, the ratio $q_{R_0}(2^{-m})/2^{-m\kappa_0}$ is $e^{-\Theta_m}$, correcting the sign in part (1)(c) of the proof there. The symmetric first-exit interval is unchanged.

Here is a precise sufficient form of the subsequent argument. It isolates the needed uniformity and avoids differentiation of a nonstationary expectation. Assume the compactness, profile continuity, attraction and switch identities of Track 147. For a backward orbit staying near $P_*$ let
$$
 g_\theta(s,F)=\langle M_s^*F,\mu_{\mathcal S_\theta R_0}-\mu_*\rangle ,
$$
where the star denotes evolution in $P_*$. Take a determining family of bounded continuous local tests. For any compact positive interval $I$ let $B_m(I,F)$ be the integral over $I$ of $(g_\theta(s,F)-g_\theta(s+2^{-m},F))/2^{-m}$. The following three inputs suffice for collapse to proportional stationary profiles.

1. For a sequence of shrinking neighborhoods and first exits of $\Theta_m$ at either sign of a fixed sufficiently small level, some fixed integrated switch at $\theta=0$ has modulus bounded below along a subsequence.
2. On the bounded-drift orbits, uniformly for the allowed $\theta$, for each fixed $M$ there are numbers $u_m^M$ common to **all** the tests and intervals such that
$$
 \limsup_m |B_m(I,F)-u_m^M k_\theta(I,F)|\le C_{I,F} M^{-\delta}.
 \tag{47}
$$
3. For one pair $I_0,F_0$, the denominator $|k_\theta(I_0,F_0)|$ is bounded below and the endpoint difference $g_\theta(\inf I_0,F_0)-g_\theta(\sup I_0,F_0)$ has opposite strict signs at the two allowed endpoints of $\theta$.

Indeed increments of the drift tend uniformly to zero in shrinking neighborhoods, so a first exit in a sequence of such orbits requires $m\to\infty$. The integrated switch is just the difference of the two one-sided averages of $g_0$ of length $2^{-m}$ at the endpoints. Joint continuity there makes it tend to zero, contradicting input 1. Once the drift is bounded use input 3 and continuity to choose $\theta$ where the endpoint difference is zero. Then (47) gives $\limsup_m|u_m^M|\le C M^{-\delta}$. Substituting in every other interval and letting $M\to\infty$ shows $g_\theta$ is constant in $s$. Attraction gives zero and continuity at zero gives
$$
 \mu_{\mathcal S_\theta R_0}=\mu_* .
 \tag{48}
$$
Apply to each shifted backward orbit. Only integrated estimates were needed. A pointwise limsup without domination in $s$ would require another argument. By self-similarity of the reference profile (48) says $H_{R_0}$ has law $e^{(1-\alpha/2)\theta} H_*$. For sheet equality it suffices to have profile reconstruction also on these unnormalized rescalings, followed by normalization. If using only a reconstruction on the normalized family, equality up to amplitude is a separate issue. The alternative in Track 147 Step 6 needs the full two-time comparison with uniform summable errors.

The precise substitution rule in such a comparison is as follows. Suppose the switch test, after conditioning on the retained exterior, is a bounded function $f$ of the local arrival and the expansion is valid for **that** conditional law. The three pairings are with the value and first two derivatives at zero of $v\mapsto\mu^v f$. If the switch vanishes identically on tilted inputs, all three vanish. If the bound there is $O(h^{1+\omega})$ only in value, derivatives must be controlled as well. A uniform bound of that order on a fixed tilt neighborhood, with all higher derivatives uniformly bounded or costing fixed powers independent of the order, suffices with a smaller margin by high-order finite differences. For example the derivative of order $j=1,2$ costs $C_k(\epsilon^{-j}h^{1+\omega}+\epsilon^{k-j}h^{-C})$, so take $\epsilon=h^{\omega/4}$ and $k$ large. With only a mean shear identity one cannot discard the $Q$ term. In particular a test with tilted mean $|v|^2$ has contribution $\mathrm{tr}\,Q$, independent of the value of $|U|^2$.

At a deterministic mesoscopic window and order-one macroscopic time the error for a bounded test multiplied by $h^\kappa$ is $O(h^{\kappa+\gamma_m(\beta+\epsilon)})$ for radius $h^{\gamma_m}$ in the bounded-drift setting, by (37). This permits $(1-\kappa)/(\beta+\epsilon)<\gamma_m<\xi$. The rank contributions still require the preceding checks. A selected center, multiple observations sharing the same past, integrability near the time endpoints and the mixed-law lower bound in input 1 are additional issues. In particular a lower bound for a singular value of an unmixed stationary kernel need not give a lower bound for its pairing with prescribed mixed tests. Equation (48) makes the reference stationary profile error zero. It does not erase the first and second responses of a transient profile. Thus the topological implication of Track 147 is compatible with signed responses once the integrated comparison and sheet identification are available. Uniform one-sided (37) and the upper-rank part of Palm screening alone do not prove that comparison.


## 9. Height drift and the global problem

### 9.1. A one-sided formula for the difference of the two indices

Here no self-similar member is assumed. Let $\mathcal R$ be the compact set of continuum limits for the given original model, with $q_D(1)=1$ and the uniform bounds of *Rays*. Write $\Phi_t D$ for the law in units of duration $t$. This is a continuous action of the multiplicative group of positive reals. For $D,E\in\mathcal R$ draw the zero-slope profile of $E$ independently of the future of $D$. Set
$$
 g_{D,E}(t,c)=\mathbb E b_t^D(cH_E),\qquad
 b_t^D(h)=\mathbb E_D[T_{0,t}^D h(0)-h(0)],\qquad c\ge0.
$$
The cocycle gives $g_{D,D}(t,1)=0$ by additivity in $t$ and sublinear growth, as in *Rays* after the profile lemma. The following comparison uses the minimization, in addition to the cocycle.

**Theorem 9.1.** There are constants $C,c_0>0$ depending only on the model such that
$$
 c_0\,\frac{q_E(t)}{q_D(t)}
 \ \le\ 1+\frac{[-g_{D,E}(t,1)]_+}{q_D(t)}
 \ \le\ C\left(1+\frac{q_E(t)}{q_D(t)}\right).
 \tag{49}
$$
In particular
$$
 \boxed{\displaystyle
 \kappa_+-\kappa_-=
 \lim_{n\to\infty}
 \frac{\log\left(1+
 \sup_{D,E\in\mathcal R}[-g_{D,E}(2^n,1)]_+/q_D(2^n)\right)}{n\log2}.}
 \tag{50}
$$
Thus a uniform subpower bound for the negative part alone is necessary and sufficient. No ergodicity or derivative of the rescaling map enters.

*Proof.* Let $a=q_E(t)/q_D(t)$, $D'=\Phi_t D$, $E'=\Phi_t E$ and $S$ denote the correction to the kinetic cost. In $D$ units the exact expression is
$$
 \frac{g_{D,E}(t,1)}{q_D(t)}
 =\mathbb E\inf_x\left\{a H_{E'}(x/\sqrt a)+
                         |x|^2/2+S^{D'}_{0,1}(x,0)\right\}.
 \tag{51}
$$
Uniformly in the normalized laws the stationary spatial growth bound is $U(1+|x|)^p$ for any fixed $p$ strictly between $2k_+/(1+k_+)$ and one, with $k_+<1/3$ the upper time power bound. This follows by rescaling dyadic balls and summing the profile tails. For $a\le1$ the added profile costs at most $U a^{1-p/2}(1+|x|)^p$. The minimizing radii for both the original and the perturbed problem have uniformly bounded moments by the positive quadratic term, the bound at zero and (1). Thus (51) is bounded and tends uniformly as $a\downarrow0$ to the flat mean of $D'$ in the sense that their difference tends to zero.

For $a\ge1$ put $x=\sqrt a\,y$ and divide (51) by $a$. The correction is now bounded by
$$
 C U a^{-1}\big(1+\log(2+a)+\log(2+|y|)\big)^C.
$$
The same radius argument shows that the result differs by $O(a^{-1}(1+\log(2+a))^C)$ from
$$
 m(E')=\mathbb E\inf_y\{H_{E'}(y)+|y|^2/2\}.
$$
This number is strictly negative. Indeed the increment at a fixed nonzero site has unbounded negative support. To see the needed support statement, apply the last-layer prescribed wells construction of (34) to a list containing zero and that site, with an arbitrarily negative prescribed difference. The upper estimate at the site and lower estimate at zero suffice. The construction uses only $w(l)/q(l)\to0$ and the uniform cheap crossing estimate in the new units. Equivalently compare zero with a sufficiently small rescaled site using symmetry, nondegeneracy and $w(l)^2=l q(l)$. By compactness, profile continuity and the uniform moment bound, $\max_{E'}m(E')<0$. These estimates prove (49) for large ratios. For bounded ratios use the additive one on the middle term and the uniform moment bounds.

Finally the maximum and minimum of $\log q_D(2^n)$ divided by $n\log 2$ tend to the two indices by the selection proof of *Rays*, Theorem C. The maximum ratio in (49) is the exponential of their unnormalized difference and is at least one. Taking logarithms proves (50). $\square$

A useful equivalent obstruction can be stated without selecting extremal measures. For fixed $t,D,E$, $g_{D,E}(t,c)$ is continuous concave in $c$ with its maximum at zero. Compare with the minimizer at $c=0$ and use zero mean increments. The comparison is strict for $c>0$, since conditional on the metric an alternative a fixed displacement from that minimizer has a positive chance to beat it, by the support argument and stationary increments. Concavity then gives strict decrease. It tends to $-\infty$ by comparison with two sites. The flat value is strictly positive by the diagonal identity and strict decrease. Its minimum in unit laws is positive by compactness. Thus the unique calibrating amplitude $a_t(D,E)$ giving zero is positive and continuous for fixed $t$. For $q_E(t)/q_D(t)$ sufficiently large it is less than one, and for that ratio sufficiently small it exceeds one by (51). In particular a common positive lower bound for $a_t(D,E)$ forces uniformly bounded ratios, by the same large-ratio proof with any fixed positive amplitude. The sign of a drift between two laws has content even though every individual stationary drift vanishes.

### 9.2. A test for a fixed point and the limits of the cocycle

Equation (50) addresses the indices. Even equal indices need not supply a fixed law by any purely scalar argument. Here is a sufficient criterion for a fixed law that uses **priced** drifts. It applies also to aperiodic minimal sets with several invariant probabilities.

Fix a reference $D$ and define for a list of distinct rational sites including zero, $x_0=0$, rational prices $p_0=0,p_1,\ldots,p_k$, and $t=2^{-j}$,
$$
 B_{t,x,p}(E,c)=\mathbb E\min_i
 \{c H_E(x_i)+p_i+D_{0,t}(x_i,0)-|x_i|^2/(2t)\}.
 \tag{52}
$$
This is a height drift for an input supported on the finite list, with known site costs. The subtraction is part of the specified input. By (1) the limit is the mean of $\min_i(cH_E(x_i)+p_i)$. These limits determine the profile law. Indeed the right derivative when the same amount is added to all prices except the zeroth is the probability that the minimum over the competitors is strictly negative. Its complement gives the simultaneous upper orthant probability for the heights, with weak inequalities. Price continuity and right derivatives recover all such probabilities. Use rational lists and profile continuity.

**Proposition 9.2.** Suppose some nonempty compact minimal set $K$ for the continuous rescaling action contains $D$, and for each $E\in K$ the limits in (52) at $c=a_1(D,E)$ agree with those at $(D,1)$. Then $K$ is a singleton. Conversely a singleton invariant set passes this test. It suffices to check a dense orbit in $K$.

*Proof.* By (52), $a_1(D,E)H_E$ has the law of $H_D$. Two equal calibrations therefore give equal normalized profile laws, and hence equal metric laws by *Palm*, Theorem C. This uses reconstruction only on the normalized class. The continuous scalar calibration embeds $K$ in the line by compactness. Every orbit of a continuous real flow on a compact subset of the line is either constant or strictly monotone. Indeed a return to the same point would give a periodic orbit, hence a circle if nonconstant, which cannot embed in the line. In the injective case use continuity. An endpoint limit is fixed by continuity of the flow. Minimality proves the assertion. Continuity of (52) and the calibration proves the dense-orbit version. $\square$

The criterion can also be expressed as vanishing of one nonnegative continuous function on $K$, by summing $2^{-i}\min(1,|\Delta_i|)$ over the discrepancies of the countable limiting tests. No monotonicity of that function has been proved. A fixed point of doubling alone need not be fixed for every time. The criterion here gives the latter, stronger conclusion.


There is a stronger version adapted to the **parabolic** amplitude of Tracks 147–148. In particular it avoids reconstruction for fields outside the normalized family. Put
$$
 J_D(t)=-\mathbb E\inf_x\{H_D(x)+|x|^2/(2t)\},\quad
 (\mathcal P_a H)(x)=aH(x/\sqrt a),\quad
 \widehat\mu_D=\mathcal L(\mathcal P_{1/J_D(1)} H_D).
$$
This is the deterministic kinetic part of the one-step minimization. The proof of (49) shows that $J_D(1)$ is continuous and uniformly bounded above and away from zero. A change of variable gives exactly
$$
 J_{\mathcal P_a H}(t)=a J_H(t),\qquad
 J_D(t)=q_D(t)J_{\Phi_t D}(1).
 \tag{53}
$$
In the first identity $J$ is evaluated directly on a profile law. Thus $\log J_D(t)-\log J_D(1)$ differs from the log fluctuation cocycle by a bounded coboundary. In the case (48), $J_{R_0}(t)=t^{\kappa_0}J_{R_0}(1)$ follows by homogeneity of $H_*$. In particular the entire compact orbit closure of such a law has exponent $\kappa_0$, regardless of whether one can identify its absolute amplitude.

**Theorem 9.3.** Suppose a single law $D\in\mathcal R$ satisfies
$$
 \widehat\mu_{\Phi_{t_1}D}=\widehat\mu_D=\widehat\mu_{\Phi_{t_2}D},
 \qquad \log t_1/\log t_2\ \text{irrational}.
 \tag{54}
$$
Then the orbit closure contains a law fixed at **every** scale. If $D$ is recurrent, it is itself fixed. It is enough in (54) to use equality of the countable limits (52) evaluated on the profiles normalized using (53). One can equally use any sequence of exact matches at nonidentity scales tending to one.

*Proof.* Equality of the calibrated laws means equality up to $\mathcal P_a$ for some $a>0$. This equivalence is preserved under simultaneous change of time units. In fact for each law $E$ the new profile is obtained by the deterministic spatial dilation $x\mapsto\sqrt t\,x$ followed by $\mathcal P_{1/q_E(t)}$, and spatial dilation commutes with every $\mathcal P_a$. Thus the set of logarithmic times matching $D$ is a closed additive subgroup. Under either hypothesis it is all of $\mathbb R$. By continuity all profiles in the orbit closure agree up to that amplitude. By (53) and *Palm*, Theorem C, $E\mapsto J_E(1)$ is now a continuous injection on the closure. As in Proposition 9.2, a nonconstant orbit in its image is strictly monotone and has fixed endpoints. This proves both conclusions. $\square$

For example it suffices to obtain the integrated comparison of Track 148, hypothesis H1-FINITE, at those two changes of scale of **one** recurrent law. The endpoint integral argument of §8.4 and attraction then yield the two profile equalities up to parabolic amplitude. Theorem 9.3 does not require the small changes of scale to be matched on a whole ergodic support. Conversely a fixed-point-free compact set must have, for **every** member, a discrete subgroup of exact matches of its normalized priced tests. This obstruction uses the continuous action. It also distinguishes a matched hybrid experiment from a linearized Floquet statement. In particular the continuous-orbit version of Track 148 §4.1 invokes H1-FINITE, whose verification on the hybrid laws is additional to an upper singular-value estimate at a self-similar point.

**A counterexample for the identities.** There is a concrete obstruction to deriving a fixed point from the drift identities alone. Consider a compact parameter space
$$
 [k_1,k_2]\times(\mathbb R/2\pi\mathbb Z)^2,\quad
 (k,\theta)\longmapsto(k,\theta+(1,\sqrt2)\log c),\quad 0<k_1<k_2<1 .
$$
The flow consists of isometries, has no periodic orbit, and has several invariant probabilities. It is chain transitive, since the base is connected and an isometry permits arbitrarily small successive displacements in the frame translated back by the flow. More explicitly, join the starting point to the inverse translate of the target by a path of bounded length and subdivide it into $n$ equal parts for a prescribed $n$ steps of a fixed allowed duration. Translate the successive points forward by their step times. The errors tend to zero. There is no positive Lyapunov exponent.

On an auxiliary stationary Gaussian space take white noise $X(ds)$ in the log time variable $s\in\mathbb R$ and the Gaussian Markov evolution with conditional multiplier $e^{-t e^{-s}}$ and independent innovation of multiplier $\sqrt{1-e^{-2t e^{-s}}}$. This is defined by stochastic integrals of square integrable deterministic functions. Composition gives the semigroup $M_t$ and preserves white noise. Keep a slope label $v\in\mathbb R^2$ fixed. Put $f(\theta)=2+(\cos\theta_1+\cos\theta_2)/3$, $\omega=(1,\sqrt2)$ and set
$$
 b_t^{k,\theta}(X,v)=
 \int e^{ks} f(\theta+\omega s)(1-e^{-t e^{-s}})\,X(ds)
 -t|v|^2/2 .
 \tag{55}
$$
The integral converges in $L^2$ by $0<k<1$. The multiplier identity gives $b_{t+u}=b_t+M_t b_u$ exactly, the slope mean is $-t|v|^2/2$, and the derivative exists in $L^2$ at every positive time. Put $Q_t=-\partial_t b_t\, I_2$. Then $\mathrm{tr}\,Q_t=-2\partial_t b_t$, $M_u Q_t=Q_{t+u}$ and $\mathbb E Q_t=(|v|^2/2)I_2$. One can set $Q_t=vv^\top$ plus the centered part of the preceding matrix for the full quadratic mean. Changing $s$ by $\log c$ shows that $b_{ct}/c^k$ in translated white noise has the formula with phase $\theta+\omega\log c$ and slope $c^{(1-k)/2}v$. At zero slope its norm is comparable to $t^k$ uniformly. Distinct phases give distinct coefficients as functions of $s$ by the two frequencies.

This is an example for the displayed identities including exact scaling and a stationary Markov realization. It has no spatial min-plus action and is **not** an example in $\mathcal R$. It explains why (49) uses a comparison of independent prices and a quadratic kinetic cost. I have neither constructed a fixed-point-free FPP family nor excluded one.

## 10. Status and reproducibility

* With the continuum estimates listed in §1, §§2–5 give the comparison of rooted laws, an averaged power and the full-face obstruction. The transition (20) and inequality (21) isolate an unproved local three-copy estimate, including the effect of conditioning. The numerical threshold $22/9$ is twice the desired one-copy exponent at the benchmark.
* In the unpinned problem §7 reduces a strict power at either threshold to individual smooth tests or a spectral exclusion. At $\beta$ the whole continuous ball, flat and point initial conditions and local uniformity follow. Lemma 7.5 gives positive overlap in a two-branch experiment. The exclusion at $1$ and at $\beta$ remains open.
* Section 8 gives the precise one-sided rank statement, the conditional weighted shift argument, and a finite-order propagation proof for deterministic sites. The selected-well and mixed stationary switch estimates remain separate. The global comparison (50) supplies a variational criterion for equality of the indices. Neither that criterion nor the fixed-law test is verified for general limits.

All source references are to the supplied read-only snapshot at revision 226641ccf8f82e74. Numbered tracks identify the research reports, with equation numbers qualified by track when external. The short paper names denote the corresponding version-one manuscripts in the supplied papers directory. The estimates here are analytical. There are no simulation data, fitted exponents or Monte Carlo errors in this report.

The downstream check is a focused reading of the stated interfaces. The critical unresolved steps are the replacement of the inner polynomial in the proof of Track 121 (2.8), and control of the common scalar in Track 147 (1.11) for mixed laws and all observation times. The independent-sign example in §8.3 rules out the first conditioning argument in that generality. For the second, §8.4 specifies the integrated bound sufficient for the limiting argument. The rotating-vector and rare-event examples in §§8.1–8.2 rule out two abstract implications, without asserting a counterexample among the FPP limits. The derivations do not include a new audit of the full companion proofs, a formal verification or a numerical test of the outstanding inequalities.

