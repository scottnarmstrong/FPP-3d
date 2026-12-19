# Track 166 · Dilation, stationary rays and cross-law height drift

**Research note, Round 15.** I did not prove equality of the two indices. All proofs below are on paper and relative to the indicated results in the supplied manuscripts. I use “unconditional” to mean without extra comparison, mixing or self-similarity hypotheses beyond these inputs.

**Main finding.** Keep one stationary incoming height from $E$, draw two independent future columns of $D$ of duration $t$, and use initial amplitude one. For the two winning starts $Y_1,Y_2$, a fixed $\epsilon_0>0$ works uniformly in
$$
 \mathbb P\{|Y_1-Y_2|\ge\epsilon_0\sqrt{tq_E(t)}\}
 \asymp \frac{q_D(t)}{q_D(t)+q_E(t)} .
$$
Here $q$ is the axial standard deviation. This comparison holds whether or not a gap exists. The worst decay exponent of the probability is exactly $\kappa_+-\kappa_-$. Sections 4, 6 and 11 prove it using competitive sites in the stationary past, a shift of the parabolic center, and two independent future prices. The bounded second moment in outgoing units cannot settle the question. Section 13 identifies the coefficient that survives even when the displacement vanishes in probability.

| Question | Where to read | Status relative to the inputs |
| --- | --- | --- |
| How do the calibrated root, drift and dilation agree? | (2)–(10), (31)–(34) | Exact changes of units and a drift remainder |
| Can one use only one outgoing law? | (54)–(63) | Equivalent test at fixed $h$, missing the sensitivity lower bound |
| Can one measure the obstruction microscopically? | (29), (40), (47), (51)–(53) | Reduction to resampling one future, with a threshold at moment two |
| What does second variation give? | (16)–(22), (43)–(46) | Dual inequality and differential bounds on the parabolic optimizer |
| How much profile matching is needed? | Theorem 10.1 and (39) | Fixed-point criterion and a separate one-moment test for the indices |
| What fails in weaker models? | Sections 1, 3, 8 and 17 | A min-plus obstruction outside the Euclidean class |

Equation numbers without a source name below belong to this note. The independent note is the supplied `response.tex`. The other main reference is Track 159, section 9.

## 1. Conventions, inputs and the two obstructions

Write $\mathcal R$ for the compact set of directed limit laws of one fixed smooth isotropic three-dimensional metric. **The outgoing law comes first in $g_{D,E}$ and second in $R(E,D)$**. Let $G_{D,t}(x)=D_{0,t}(x,0)$ and $H_E(0)=0$ for the incoming stationary height. The past for $H_E$ is independent of the outgoing slab. Use

$$
g_{D,E}(t,c)=\mathbb E\min_x\{c H_E(x)+G_{D,t}(x)\},\qquad
g_{D,E}(t,a_t(D,E))=0,\qquad b(E,D)=a_1(D,E).
$$

Write $q_D(t)$ for the axial standard deviation, $w_D(t)^2=tq_D(t)$, $q_D(1)=1$, and $\Phi_t D$ for the change of units by $(t,w_D(t),q_D(t))$. Set $\alpha(k)=2k/(1+k)$ and $\alpha_\pm=\alpha(\kappa_\pm)$.

* *Pulses* A and B and the selection discussion after B give compactness, convergence of moments, comparability of axial mean and standard deviation, uniform quotient bounds $c(t/s)^\sigma\le q_D(t)/q_D(s)\le C(t/s)^\rho$ for $t\ge s>0$ with $0<\sigma\le\rho<1/3$, and extremizers $D^\pm$ realizing $q(t)=t^{\kappa_\pm+o(1)}$ at both ends. The proof of *Rays* C gives the corresponding uniform extrema on dyadic blocks. The bounds $1/5<\kappa_- \le \kappa_+<1/4$ are not inputs here.
* *Rays* A, B and sections 2, 5 give causal stationary heights, centered space-time increments, calibration, ray uniqueness at prescribed points, the uniform profile ball tails and $\|H_D(w_D(t)e)\|_2\asymp q_D(t)$ for unit $e$. Changing units commutes with the stationary construction. I use the kinetic correction bound with spatial logarithms, independent slabs, affine shear, time reversal, and action confinement described in *Rays* §2, *Braids* §2 and *Midpoints* §2. The bend estimate of *Midpoints* §4 enters through the independent note.
* I take the independent note sections 1–6, in particular its Theorem 1, Corollary 2, free-start lemma, Theorem 4 and Proposition 5, as inputs under their stated hypotheses. They give uniqueness for the independent priced competitions, a uniform $C^1$ response in the sense of the stated short-slab approximation, $b\asymp1$, and $|P_h(E\mid D)-R(E,D)|\le C h^\eta$. I use equations (49)–(54) of Track 159 §9 where indicated. No tilt mixing, realized-velocity mixture, unbounded-window independence or worst-case screening is used. The additional *Midpoints* and *Pairs* inputs for the two-copy results are listed just below. No *Pairs* exchange theorem is assumed. The profile reconstruction input for the fixed-point discussion is *Palm* C on normalized laws only.
* In more detail, (12) and (25) use the relative discount lemma as well as the bend lemma of *Midpoints* §4. The moment and mixing arguments use motion, interpolation and fast-trip bounds in *Midpoints* §2, the separated-tube approximation of *Pairs* §3 and the cheap confined crossing and prescribed minima construction in *Pairs* §4. The microscopic limit in (29) uses the late-observation proposition of *Palm* §2. These are additional manuscript inputs. I do not apply the lattice results of *Orchards* to the smooth model.
* The two obstructions concern different hypotheses. In the independent note (6.4) the change of variables under dilation of a fractional Brownian price multiplies its amplitude by $e^{-\nu l}$. After calibration the outgoing response is exactly $\nu$ in the limit for the same outgoing metric. In Track 159 (55) the two incommensurate rotations carry different time powers and a genuine Markov tower but no spatial minimum. Neither example has both the stationary passage construction and its spatial optimization. No conclusion of logical independence for the full continuum class follows from either example.

References to paper sections are to the supplied version-one files. The derivations use these results as given. They do not include a new audit of the companion proofs.

## 2. A finite-block identity joining the two tests

For clarity, for the unit root $b(E,F)$ let $Y$ minimize $b(E,F)H_E+G_{F,1}$, let $X_h$ be its calibrated predecessor at time $-h$ in $E$, and let $Z_h^+$ be the position at time $h$ on the outgoing trip in $F$. The quantities from the independent note are
$$
 R(E,F)=\lim_{h\downarrow0}
 \frac{\mathbb E[Y\cdot(Y-X_h)]}{h\,\mathbb E H_E(Y)},\qquad
 P_h(E\mid F)=\frac{\mathbb E|Y|^2-\mathbb E|Z_h^+|^2}{2h\,\mathbb E G_{F,1}(Y)} .
$$

For an incoming law $E$ and a fixed outgoing reference $F$ let $E_l$ be any frame with $w_E(u)=e^l$. Use the notation $B_E(l\mid F)$ for the root against $G_{F,1}$ when the input is $H_E(e^l\,\cdot)$. Define

$$
I_E(L\mid F)=\int_0^L R(E_l,F)\,dl
=\log b(E,F)-\log B_E(L\mid F).
\tag{1}
$$

The equality follows from the spatial change of units in §5 of the independent note. In particular the response is independent of the frame choice even at multiple hits. Use a measurable hitting choice, for example the first in increasing time, when measuring $P_h$ at these frames. All integrals are oriented. We do not differentiate $q$.

**Theorem 2.1 (exact calibration on a finite block).** Put $L=\log w_D(t)$, $F=\Phi_tD$. Then
$$
\begin{aligned}
a_t(D,E)&=q_D(t)B_E(L\mid F),\\
\log a_t(D,E)&=\log\frac{b(E,F)}{b(D,F)}
                   +I_D(L\mid F)-I_E(L\mid F).
\end{aligned}
\tag{2}
$$
In the second line either integral can use $P_h$ in place of $R$ at error $C|L|h^\eta$. In the difference of the integrals one can even use any single fixed reference $F_0$ at additional bounded error independent of $t$.

**Proof.** Put $x=w_D(t)z$ and divide the minimum by $q_D(t)$. The diagonal root is one by *Rays*. Divide the two equations for the roots and use (1). For the replacement of the reference use $B_E(L\mid F)=b(E_L,F)/q_E(u)$ and the uniform bounds for $b$. This last error is a boundary term. $\square$

Here is the size of that boundary term relative to a possible secular drift. Write $a=q_E(t)/q_D(t)$ and choose $u$ with $w_E(u)=w_D(t)$. Then
$$
 a_t(D,E)=b(\Phi_u E,\Phi_t D)\frac{u}{t},\qquad
 \frac{t}{u}\frac{q_E(t)}{q_E(u)}=a .
\tag{3}
$$
For $a\ge1$ this gives
$$
 c a^{-1/(1+\sigma)}\le a_t(D,E)\le C a^{-1/(1+\rho)}.
\tag{4}
$$
For $a\le1$ interchange $\rho,\sigma$ in (4). Indeed if $u\le t$ this follows by the quotient bounds, and a reversed order with $a\ge1$ forces both ratios to be bounded above and away from zero. The other case follows in the same way. This keeps the spatial mismatch in Track 159 (51).

**Corollary 2.2 (sharp growth of the reciprocal root).** With the supremum over all ordered pairs,
$$
\lim_{t\to\infty}\frac{\log\sup_{D,E} a_t(D,E)^{-1}}{\log t}
=\frac{\kappa_+-\kappa_-}{1+\kappa_+}.
\tag{5}
$$
The single pair $(D^-,D^+)$ attains this order. The order of $\sup a_t$ is $(\kappa_+-\kappa_-)/(1+\kappa_-)$.

**Proof.** Uniformly in the laws, for every small $\epsilon>0$ the lower and upper powers can be taken to be $\kappa_--\epsilon,\kappa_++\epsilon$ by definition and passage to the limit at fixed ratios. For $t$ large, $u$ tends uniformly to infinity. From $u q_E(u)=tq_D(t)$ obtain
$$
\frac{1+\kappa_- -\epsilon}{1+\kappa_++\epsilon}+o(1)
\le \frac{\log u}{\log t}\le
\frac{1+\kappa_++\epsilon}{1+\kappa_--\epsilon}+o(1).
$$
For the two ordered extremal pairs, substitution of their actual asymptotic powers in the same equality gives the two limiting orders. Apply (3). $\square$

Thus the rate in (50) of Track 159 is $(1+\kappa_+)$ times the inverse-root rate, and the averaged reciprocity defect in the independent note is $2/(1+\kappa_-)$ times the inverse-root rate. This conversion uses global optimization over laws. Pointwise the amplitude need not be a power of the negative drift.

## 3. Two frames of the same field

Let $L_s=\log w_D(s)$, $Q_s=\log q_D(s)$ and
$$
 f_t(l,b)=\mathbb E\min_z\{b H_D(e^l z)+G_{D,t}(z)\}.
$$

**Theorem 3.1 (same-field identities).** On a single past and future of $D$ we have
$$
\begin{aligned}
 g_{D,\Phi_TD}(t,c)&= f_t(L_T,c e^{-Q_T}),\\
 g_{\Phi_TD,D}(t,c)&=e^{-Q_T} f_{Tt}(-L_T,c e^{Q_T}),\\
 \log a_t(D,\Phi_TD)&=Q_T-\int_{L_t}^{L_t+L_T}R(D_l,\Phi_tD)\,dl,\\
 P_h(\Phi_TD\mid D)&= R(D_{L_T},D)+O(h^\eta)
 =-\left.\frac{d}{dl}\log B_D(l\mid D)\right|_{l=L_T}+O(h^\eta).
\end{aligned}
\tag{6}
$$
In particular, for $t=1$ the integral measures exactly the correction to the original fluctuation normalization. It is $Q_T-\log b(\Phi_TD,D)$.

**Proof.** The incoming profile in the first experiment is $e^{-Q_T}H_D(e^{L_T}\cdot)$, a function of the past. In the second one change the outgoing coordinate back by $e^{L_T}$. For the third identity the root of $f_t(l,\cdot)$ is $q_D(t)B_D(L_t+l\mid\Phi_tD)$. At $l=0$ it is one. Integrate its logarithmic derivative. The last line is Proposition 5 and (1). $\square$

The local expansion at $T=1$ for each fixed $D,t$ is
$$
 g_{D,\Phi_TD}(t,1)=A_D(t)Q_T-M_D'(t)L_T+o(|Q_T|+|L_T|).
\tag{7}
$$
Here $M_D(t)=\mathbb E|Z_t|^2/2$ and $A_D(t)=\mathbb E D_{-t,0}(Z_t,0)$ on a stationary ray. This follows by Corollary 2 of the independent note. It involves the diagonal response at duration $t$. Differentiating just the spatial argument would lose the $A_D Q_T$ term.

**A bound uniform in the observing time.** Define $U_D(s)=\log q_D(e^s)$ and take $s=\log t$, $v=\log T$. Then the quotient driving Track 159 (49) is exactly
$$
 \log\frac{q_{\Phi_TD}(t)}{q_D(t)}
   =U_D(s+v)-U_D(v)-U_D(s)+U_D(0).
\tag{8}
$$
For each $\epsilon>0$ its absolute value is bounded by
$$
 C_\epsilon+(\kappa_+-\kappa_-+2\epsilon)\min(|s|,|v|).
\tag{9}
$$
Indeed, compare two increments of length $|s|$ using the quotient bounds on every frame, then interchange $s,v$. One may use $\rho-\sigma$ instead of the coefficient at the cost of the original uniform constant. By (49) and (4), fixed $T$ gives bounded normalized negative drift and two-sided bounded root uniformly over $t,D$. Even $|\log T|=o(\log t)$ gives subpower bounds. For either selected extremizer, (8) is $o(\log t)$ for $|\log T|=O(\log t)$ by the two-ended exponent, including when $s+v$ stays bounded.

**Limitation.** The supremum over *different* orbits does not occur in (8). Nor does a limit of the original metric at distances $n_i$ automatically describe the samples at $T_i n_i$ for unbounded $T_i$. Fixed-ratio covariance passes to the limit before optimizing over $T$. For a smooth scalar illustration take $a(e^v)=\exp(\int_0^v k(r)\,dr)$ for $v\ge0$, with $k(r)=k_0+\delta\sin\sqrt{1+r}$ inside $(0,1/3)$. Every translated local log increment tends along subsequences to a linear function with slope in $[k_0-\delta,k_0+\delta]$, and every slope occurs, by the mean value theorem. The indices are the endpoints since arbitrarily long intervals have slopes arbitrarily close to each endpoint. Every limiting orbit separately gives zero in (8). This illustrates the order of quantifiers only.

## 4. A power remainder for the uncalibrated drift

This is a spatial optimization estimate. The error in the large-ratio comparison in Track 159 (51) can be reduced below the scale of the *smaller* law, after retaining its mean. Write $m_D(t)=\mathbb E G_{D,t}(0)$ and $S_{D,t}(x)=G_{D,t}(x)-|x|^2/(2t)$. Recall
$$
 J_E(t)=-\mathbb E\min_x\{H_E(x)+|x|^2/(2t)\}.
$$

**Theorem 4.1.** There are uniform $C,\delta>0$ such that, if $a=q_E(t)/q_D(t)\ge 2$, then
$$
 0\le m_D(t)-J_E(t)-g_{D,E}(t,1)\le C q_D(t)a^{-\delta}.
\tag{10}
$$
In fact let $X$ minimize the parabolic problem for $E$ on the same past. If $V$ is the random cross-law minimum and $V_0$ the random parabolic minimum, then
$$
 0\le V_0+S_{D,t}(X)-V,\qquad
 \|V_0+S_{D,t}(X)-V\|_p\le C_p q_D(t)a^{-\delta_p}
\tag{11}
$$
for every fixed finite $p\ge1$. The correction $S_{D,t}(X)$ has the axial cost law and is independent of the entire incoming past. In particular with a polynomially small error the second random term is an ordinary column evaluation. No independence at a site selected from the *sum* is being claimed.

### 4.1. A separation estimate for near minimizers

Here is the quantitative ingredient. In unit coordinates take a stationary incoming $H$ and any independent continuous price on a compact domain in a ball of radius $N^B$, $N\ge2$ and $B$ fixed. Let $\mathcal C_d$ be the set within $d$ of the minimum of their sum. For $N^{-B'}\le u\le1$ with $B'>0$ fixed and each prescribed $P>0$, there are constants such that, with $\ell=1+\log N$,
$$
 \mathbb P\{\mathrm{diam}(\mathcal C_d)>C\ell^C w(u)\}
 \le C\ell^C d/q(u)+C_P N^{-P}.
\tag{12}
$$
The constants may depend on $P,B,B'$. The same statement holds for a unit outgoing column in place of $H$ for $u\le1/4$ on a ball of radius $\ell^B$. The point of the estimate is the absence of a polynomial factor counting possible near ties.

**Proof.** Tile the range by closed squares of side $r=w(u)\ell^K$ for a sufficiently large $K$, adding a constant factor if necessary. Use the final slab of length $u$ to represent $H$ from the anchored causal profile at $-u$, up to a common constant. For each square intersecting the domain form its minimum using paths confined to the ball of radius $3r$ about the center. The starting price is that causal profile and the terminal price is the given price restricted to the square. For a column use the reversed initial piece of length $u$ with exterior price the rest of the column.

With failure at most $C_P N^{-P}$ all confined minima equal the unrestricted square minima up to the common constant, with witnesses having margin at least $w(u)$ and a bend in the middle half on the grid $m=\lceil C_P\ell^2\rceil$ in $u$ units. Here are the uniformity details.

1. For the stationary case use the local comparison in §2 of the independent note in $u$ units at all sites of a unit mesh covering the rescaled ball. The mesh has polynomial size. Stationary increments and unit ball tails bound height differences to distance $j$ by $C\ell^C(1+j)$ throughout a larger polynomial ball by chaining adjacent balls. Outside that ball use a global sublinear growth bound about the origin. Comparing to the constant-site trip and splitting at any intermediate position bounds the full motion by $\ell^C$ in these units. The argument applies for every prescribed end simultaneously, regardless of the exterior price. For the reversed column use the initial-segment doubling estimate of §6 there. Its logarithmic loss on the indicated ball is absorbed in $\ell^K$.
2. On these motion bounds the unrestricted witnesses are admissible with the stated margin. The bend lemma of *Midpoints* §4 on the middle half applies to all the witnesses simultaneously since their positions in $u$ units have polynomial bounds. Its exponential error absorbs the polynomial factor. No conditioning on this good event is used in the next step.

Independently mark the squares by fair coins. Retain a marked square only when all other squares within ten grid steps in maximum norm are unmarked. Any specified two squares separated by more than 22 steps survive together with probability at least an absolute $c>0$. Conditional on this list and the time exterior (including the independent price), the retained confined minima $V_i$ and their confined regularity tests are independent across squares. The balls are separated. For each retained square with competition put $T_i=\min_{j\ne i}V_j$. By the **relative** discount lemma of *Midpoints* §4,
$$
 \mathbb P\{|V_i-T_i|\le d,\ i\text{ regular}\}
 \le C m^C\frac{d}{q(u)}\,\mathbb P\{V_i<T_i-d\}.
\tag{13}
$$
Condition first on the others, using upper endpoint $T_i+d$ and width $2d$ after changing units. The triangular shift in that lemma works with the two exterior prices here, since it is supported inside the slab and preserves its endpoints. Equivalently one can use the proof there directly with the bend on the middle half. When the small-width condition fails, (12) is trivial after increasing the logarithmic power, so (13) is needed only for small widths.

The events on the right are disjoint over $i$. If two distant squares meet $\mathcal C_d$, select one such pair measurably before marking. On the good event, if both survive then the two smallest retained values are within $d$ and regular. Thus the original probability times $c$, apart from the failure term, is bounded by the sum of the left sides of (13). This proves (12), also for $d=0$ by passage to the limit. $\square$

### 4.2. Proof of Theorem 4.1

Work in $(t,w_E(t),q_E(t))$ units. Put $E'=\Phi_t E$, $D'=\Phi_t D$. The two objectives now differ by the last term in
$$
 H_{E'}(y)+|y|^2/2+a^{-1} S_{D',1}(\sqrt a\, y).
\tag{14}
$$
Let $y_0,y_1$ be minimizers without and with this term. The global sublinear profile estimate and the logarithmic correction show that both radii have uniformly bounded moments of every order and are at most $(1+\log a)^C$ except with probability $O_P(a^{-P})$ for any prescribed $P$. The constant in this radius may depend on $P$. On the ball of this radius both positions are within $d=a^{-1}(1+\log a)^{C'}$ of the unperturbed minimum, except with the same type of error.

Take $N=a$, $u=1/a$ in (12), on the deterministic truncation ball. Since $q_{E'}(u)\ge c a^{-\rho}$ and $w_{E'}(u)\le C a^{-(1+\sigma)/2}$,
$$
 \mathbb P\{\sqrt a\,|y_1-y_0|> a^{-\sigma/4}\}
 \le C(1+\log a)^C a^{-(1-\rho)}
\tag{15}
$$
for large $a$. The price for this use of (12) is just $|y|^2/2$. In particular the unperturbed winner is unique by (12) and localization.

In outgoing units the excess in (11) is at most
$$
 |S_{D',1}(\sqrt a\,y_0)-S_{D',1}(\sqrt a\,y_1)|.
$$
The process $S_{D',1}$ is stationary in its starting point by affine shear fixing its terminal point. Its local Hölder norm on a unit ball has all moments by *Midpoints* §2 (the interpolation estimate). This bound holds about $\sqrt a\,y_0$ by independence. On the good event in (15) the Hölder bound thus gains a power in every finite moment. On failure, both evaluations have $2p$ norms at most $C_p(1+\log a)^C$ by the global correction bound and radius moments. Hölder's inequality still gains a power. This proves (11). Conditional on the past the evaluation at $y_0$ has the axial law by the same shear. Taking expectations gives (10). $\square$

**Scope.** The proof uses the incoming stationary passage construction, confinement and the relative probability in the discount lemma. The absolute small-interval estimate alone would lose the number of possible sites. In a hypothetical gap regime along $(D^-,D^+)$, (10) shows that the negative drift is forced to leading order by $J_{D^+}(t)$, with the smaller positive mean as the next term. It does not bound that leading term by $q_{D^-}(t)$.

## 5. The parabolic derivative, the stationary ray and second variations

Let $X_t$ minimize $H_D(x)+|x|^2/(2t)$ and put $N_D(t)=\mathbb E|X_t|^2/2$. This is a different position from the ray position $Z_t$. Drop $D$ temporarily.

**Proposition 5.1 (parabolic virial and duality).** For $s=bt e^{2l}$,
$$
\begin{aligned}
 F_t(l,b)&=\mathbb E\min_z\{b H(e^l z)+|z|^2/(2t)\}=-bJ(s),\\
 J'(s)&=N(s)/s^2,\qquad -\mathbb E H(X_s)=J(s)+N(s)/s,\\
 \partial_l F_t&=-2b N(s)/s,\qquad
 \partial_b F_t=-J(s)-N(s)/s .
\end{aligned}
\tag{16}
$$
In particular $N$ is continuous nondecreasing. All these estimates are uniform in unit frames,
$$
 J(t)\asymp q(t),\quad N(t)\asymp M(t)\asymp tq(t),\quad
 A(t)\asymp q(t),\qquad
 A(t)\le\inf_{s>0}\{J(s)+M(t)/s\}.
\tag{17}
$$

**Proof.** Change variables to $x=e^l z$. Uniqueness follows from §4 or the compact-price proof in the independent note and coercivity. On compact positive parameter ranges the minimizing radii have a common integrable bound to every fixed power by sublinear growth. Squeezing with the two winners gives the derivative and continuity. The supremum defining $J$ as a function of $1/t$ is convex, giving monotonicity of $N$. The height at the minimizer gives the second identity on the second line of (16).

For the sizes, $J(1)\asymp1$ is Track 159 (53). Alternatively testing $0,w(v)e$ for a small fixed $v$ gives a gain at least $c q(v)-v q(v)/2$ by the first moment bound of *Rays*. We have $A(1)\ge c$ by the free-start lemma, and the upper bounds follow by localization. At each of the two winners the expected negative height is bounded below, by (16) and calibration respectively. Neither second moment can tend to zero. Indeed on a ball of radius $w(v)$ the expected supremum of $|H|$ is $O(q(v))$, and on its complement use Cauchy–Schwarz, uniform second moments of the selected height and Markov's inequality for the radius. Scale back to duration $t$. Finally use $Z_t$ as a competitor against the parabolic penalty at $s$, realizing the ray by the stationary past and the independent future at duration $t$. This proves (17). $\square$

The precise dual meaning of (17) is
$$
 \inf_{s>0}\{J(s)+N(t)/s\}=-\mathbb E H(X_t).
\tag{18}
$$
This follows by the same trial inequality with equality at $s=t$. Thus among random choices with given second moment $2N(t)$, the parabolic choice maximizes the mean height gain. All positive budgets occur by continuity and the endpoint bounds. Also $J(t)\le m_D(t)$ by testing $X_t$ in the stationary problem and averaging the independent correction. If $J(s)=C s^k$, (17) becomes
$$
 A(t)\le (1+k) C^{1/(1+k)}(M(t)/k)^{k/(1+k)}.
$$
This inequality retains the ratio of two amplitudes even after inserting the exact self-similar virial.

For comparison with the triangular shear, let $X_{t,h}$ denote the predecessor a time $h$ before the winning point $X_t$ in its incoming metric. At $t=1$ the same group argument gives
$$
 \mathbb E[X_1\cdot(X_1-X_{1,h})]/h=-2N(1)+O(h^\eta).
\tag{19}
$$
Indeed the independent note's unbounded-price proof applies to the deterministic quadratic, with its correction identically zero. Localization, separation and the interior uniqueness proof use only this bound and independence on the price side. Alternatively apply the compact argument on expanding balls with the uniform localization of §2 of that note. Compare with (16). At other durations apply this statement in their own units. On the true diagonal the right side is instead $-M'(1)$ by Corollary 2.

### 5.1. A differential inequality and a quantitative second variation

Let $v=\log t$ and
$$
 j_D(t)=\frac{d\log J_D(t)}{d\log t}=\frac{N_D(t)}{t J_D(t)}.
$$
It is positive and uniformly bounded above and away from zero. Since $N$ is nondecreasing,
$$
 d_v j_D(e^v)+j_D(e^v)(1+j_D(e^v))\,dv\ge0
\tag{20}
$$
as measures. For the parabolic test the second derivatives in the distributional sense, writing $K(s)=N(s)/s$ and $\dot K=dK/d\log s$, are
$$
 F_{ll}=-4b\dot K,\quad F_{lb}=-2(K+\dot K),\quad
 F_{bb}=-(K+\dot K)/b.
\tag{21}
$$
Here each one-variable distribution is pulled back in the coordinate $\log s=\log b+2l+\log t$. The sign given by convex duality is $K+\dot K\ge0$. Monotonicity of $K$ would require more.

There is also a modulus for the second variation without differentiating a path. On a compact positive time interval, for $0<d=|t-t'|<1/2$,
$$
 |N(t)-N(t')|\le C d(1+|\log d|)^C.
\tag{22}
$$
To prove it truncate to a ball of radius $(1+|\log d|)^C$ with failure $O(d^P)$. The two winners are within $d(1+|\log d|)^C$ in value of the first minimum. Apply (12) with $N$ there equal to $1/d$, at $u=1,2^{-1},\ldots,2^{-m}$ ending with $2^{-m}\asymp d^2$. The thresholds for the distance are $r_i=C(1+|\log d|)^C w(2^{-i})$. For bounding the expectation one may replace each by $\sup_{j\ge i}r_j$, comparable to $r_i$ by the quotient bounds. Enlarge the common logarithmic factor to cover the initial diameter. The final threshold is $O(d)$ up to logarithms. For each intermediate bin multiply the previous threshold by the probability of exceeding the next one. The resulting sum is bounded by $C d(1+|\log d|)^C$ since
$$
 \sum_{i\ge0}\frac{w(2^{-i})}{q(2^{-i-1})}
 \le C\sum_{i\ge0}2^{-i(1-\rho)/2}<\infty.
$$
Multiply by the radius bound to pass to squared radii and use the moment bounds on failure. This gives (22), hence a first-order Taylor remainder of order $d^2(1+|\log d|)^C$ for $J$ on these intervals.

For general independent prices $f$ is concave in amplitude since each trial is affine. There is **no joint concavity** even for the actual admissible laws. Use $K=\{0,e\}$ with zero price, so $f=-b\,\mathbb E|H(e^l e)|/2$. A differentiable concave function affine on every vertical line of an open strip has constant vertical slope. Its supporting plane at one point touches the whole vertical segment, hence the horizontal derivative is independent of $b$ there. The displayed slope varies by *Rays*. Joint convexity fails by the same argument. Even separate convexity in $l$ fails in this example by the exponential negative growth at $+\infty$ versus a supporting line. Exact profile scaling gives separate concavity in $l$ for $b>0$ by composition of a nonincreasing concave function with $b e^{\alpha l}$. For general limits I have no such sign for $f_{ll}$. Stationary increments alone allow $H(x)=\cos(U\cdot x+\theta)-\cos\theta$ with independent uniform direction $U$ and uniform phase $\theta$. The same two-site test is bounded nonconstant on the whole log axis and therefore neither concave nor convex. This last example is outside the passage class.

## 6. A bounded two-copy test with the exact gap exponent

Keep one incoming $H_E$ and draw two independent outgoing copies of $D$. Let $Y_1,Y_2$ be the two winners at amplitude one and duration $t$. Define
$$
 \mathcal B_{D,E}(t)=
 \mathbb E\min\left(1,\frac{|Y_1-Y_2|}{w_E(t)}\right).
$$
The denominator is the incoming width. This test measures how much the independent futures change the decision at the cut.

**Theorem 6.1.** With $a=q_E(t)/q_D(t)$,
$$
 \frac{c}{1+a}\le\mathcal B_{D,E}(t)
 \le\frac{C(1+\log(1+a))^C}{1+a}.
\tag{23}
$$
In particular
$$
 \boxed{\displaystyle
 \kappa_+-\kappa_-=
 \lim_{n\to\infty}\frac{-\log\inf_{D,E\in\mathcal R}\mathcal B_{D,E}(2^n)}
 {n\log 2}.}
\tag{24}
$$
The pair $(D^-,D^+)$ again suffices. This gives a geometric alternative to measuring a large negative mean. There is no reciprocal of a random unbounded height in the observable.

### 6.1. Two auxiliary estimates

**First, a bound for three near minimizers.** In (12), with the same conventions, the probability of three points of $\mathcal C_d$ at pairwise distances greater than $C\ell^C w(u)$ is at most
$$
 C\left(\ell^C d/q(u)\right)^2+C_P N^{-P}.
\tag{25}
$$
To see the improvement over the pair bound, thin the squares just as there, so any designated separated triple survives with probability at least an absolute constant. Given the list and the exterior, suppose the lowest retained value is $V_i=v$. For an upper bound integrate over $V_i$ and require a specified set of two other values to be regular in $[v,v+d]$, with all remaining ones at least $v$. Each of the two interval probabilities is bounded by $C m^C d/q(u)$ times the probability of being strictly below $v$, by the discount lemma. After both replacements and summation over the two indices this is the probability that **exactly two** other values are strictly below $V_i$, times the squared factor. Summing over $i$ costs at most one for distinct values. To avoid any atom issue, on the good event require the remaining values to be strictly above $v$. Ties at a regular minimum have zero probability by the interval estimate and conditional independence. After replacement there is then at most one index with two strictly lower values and all others strictly higher, even with irregular values present. Drop the good event before using independence. This proves (25). The same proof gives the power $j-1$ for any fixed $j$. This argument uses the one-sided probability on the right of the discount lemma before the final absolute bound in that lemma.

**Second, two distant evaluations of a correction can favor either end.** In any outgoing unit frame there are $z_*,p_*,L_*>0$ such that, if $|x-y|\ge L_*$,
$$
 \mathbb P\{S_{D,1}(x)-S_{D,1}(y)>z_*\}\ge p_*
\tag{26}
$$
and likewise with the sign reversed. Indeed both marginal variances equal one. The covariance tends uniformly to zero by the proof of the averaging lemma in *Pairs* §3. In detail, by reversing time replace the short common-source layer of length $\delta$ by the kinetic cost. In coordinates along each chord the cut lies in a ball of bounded moments by the full kinetic excess, for either minimization. The $L^2$ error is $O(q_D(\delta)(1+|\log\delta|)^C)$ by the short correction estimate there. For fixed $\delta$, confine the remaining pieces to tubes of large fixed width about their chords and clip the values, with arbitrarily small $L^2$ error by the uniform motion and moment bounds. These tubes are separated once $\delta|x-y|$ is sufficiently large, giving independence. This proves the covariance assertion. The difference is symmetric by reflection and stationarity of the correction, and has bounded fourth moment. Cauchy–Schwarz applied above a small fixed threshold proves (26).

### 6.2. Upper bound

Take $a$ large and work in (14) with $\ell=1+\log a$. Both winners belong to the same unperturbed near-minimum set of width $d=\ell^C/a$ on a deterministic ball of logarithmic radius except with probability $O(a^{-P})$. Apply (12) at the dyadic durations from one down to order $a^{-2}$. The summation of §5.1, with $1/a$ replacing the small time difference, gives
$$
 \mathbb E\min(1,|y_1-y_2|)\le C\ell^C/a.
$$
This part needs just the pair estimate.

### 6.3. Lower bound by tilting the parabolic center

In incoming units let $x(p)$ minimize
$$
 H_{E'}(y)+|y|^2/2-p\,e\cdot y
$$
for a fixed unit vector $e$. Denote the untilted objective by $W$. Write $x_0=x(0)$ and $x_1=x(\lambda)$. We require two nearly tied positions with a definite *integrated* separation. The following argument keeps that separation even when susceptibility is concentrated on rare events.

Stationary increments imply that $x(p)-p e$ has the law of $x(0)$, and that $x(p+\lambda)-x(p)$ has the same law as $x(\lambda)-x(0)$. Almost surely $e\cdot x(p)$ is nondecreasing by the two optimality inequalities, using any measurable minimizing selection at ties. The fixed-$p$ uniqueness suffices by Fubini. There are fixed $K,R,c_0>0$ so that for $0<\lambda<1$,
$$
 \mathbb E\big[|x_1-x_0|\,{\bf1}_{|x_1-x_0|\le 2R}\big]\ge c_0\lambda .
\tag{27}
$$
Indeed choose $K>4$ large so the projected positions at $1$ and $K$ differ by at least $K/2$ with probability at least $3/4$, in increasing order. This uses the uniform moment bounds and the translation law. With probability at least $3/4$ all minimizers for $0\le p\le K+1$ lie in a fixed ball of radius $R$, by coercivity. On the intersection integrate $e\cdot(x(p+\lambda)-x(p))$ over $[0,K]$. The two endpoint intervals give at least $\lambda K/2$ by monotonicity. Take expectations using stationarity of the differences and nonnegativity. This proves (27).

Take $\lambda=\epsilon/a$ with $2R\epsilon<z_*/8$. On the event in (27),
$$
 0\le W(x_1)-W(x_0)\le\lambda |x_1-x_0|\le z_*/(8a).
\tag{28}
$$
Truncate all positions to the same large deterministic logarithmic ball as in §6.2, including both tilt winners, with arbitrarily small polynomial failure. Choose $d=\ell^C/a$ large enough there to capture (28) and both outgoing winners with failure $O(a^{-4})$.

Set $u=1/a$ and $r=C\ell^C w_{E'}(u)$ from (25), increasing the logarithmic power if needed. The probability of a separated triple is
$$
 O(\ell^C a^{-2(1-\rho)})+O(a^{-4})=o(1/a).
$$
We can also omit $b=|x_1-x_0|\le a^{-1/4}$ at cost $o(1/a)$ in (27). On that event the tilt inequality puts both sites within $\lambda a^{-1/4}$ of the unperturbed minimum. The pair estimate and dyadic summation of §5.1 down to duration $a^{-4}$ bound this contribution by $C\ell^C\lambda a^{-1/4}+C\ell^C a^{-2}+O(a^{-4})$. These omissions involve only the incoming sample. Thus on a set of incoming samples carrying at least $c/a$ of the expectation in (27), the whole near-minimum set lies in the two radius-$r$ balls about $x_0,x_1$. Otherwise a third separated point exists. In outgoing units the centers are at distance $\sqrt a\, b\ge a^{1/4}$, whereas each ball has radius $\sqrt a\, r\le C\ell^C a^{-\sigma/2}=o(1)$.

Condition on these incoming data. By (26) with probability bounded below the first correction favors $x_1$ by more than $z_*$ and the second favors $x_0$ by more than $z_*$. The oscillations of both corrections in their two balls are at most $z_*/8$ with conditional probability tending uniformly to one by the stationary Hölder estimate. On this joint event (28) forces the two actual minima into opposite balls provided both are captured by the near-minimum set. Indeed throughout the disfavored ball $W\ge W(x_0)$ and the correction disadvantage exceeds the possible cost of testing the favored center. The unconditional capture failure $O(a^{-4})$ can be subtracted at the end because the payoff is bounded by one. The payoff on success is at least $c_R b$, since $4r<b\le 2R$. This proves the lower bound for large $a$.

### 6.4. Bounded ratios and conclusion

For $0<a\le A$ fixed above, work in outgoing units. The input $aH_{E'}(x/\sqrt a)$ is bounded in absolute value by $U_A(1+|x|)^p$ with $p<1$ and uniform tails, by the spatial growth bound. With probability at least $1/2$ this holds with a deterministic coefficient. In each outgoing copy require the one-site prescribed-well event in the proof of the initial-condition lemma of *Pairs* §4, time reversed. Choose the two sites separated by more than $2+\sqrt A$. Take a well deeper than the common deterministic bound at its site plus the possible exterior saving against the quadratic lower bound. Then each winner lies within distance one of its specified site in outgoing coordinates, so the capped payoff is one.

Here the probabilities can be taken uniformly positive. To detail this use of *Pairs*, in its construction use an earlier-profile bound and modulus holding with probability $1/2$ uniformly, then fix the large depth and a sufficiently small common last-layer duration. The cheap confined crossing and the overlapping exterior estimates there leave at least a fixed fraction of the probability of the confined crossing. Its required normalized depth is bounded above at that fixed duration by the lower power bound for $q$. The axial negative-tail probability at any fixed large depth is uniformly positive by the unit-frame fast-trip estimates (*Midpoints* §2 and *Pairs* §4). Equivalently, strict well inequalities can first be imposed on a compact ball and the spatial tail handled by the global estimates in that construction. Independence of the two copies completes the bounded-ratio lower bound. The upper bound here is trivial after changing $C$.

Finally use the uniform polynomial upper bound for $a$ at dyadic $t$ and the extremal quotient formula of *Rays* C. The logarithm of the extra factor in (23) is $O(\log(2+n))$. This proves (24). $\square$

**What changed relative to the original tests.** The crucial inputs in (23) are the *relative* bend discount, a third-candidate exclusion at a scale much smaller than the outgoing width, and competition between spatially separated outgoing corrections. The inequality $2(1-\rho)>1$ is enough for that exclusion. A one-column observation at a mean-matched amplitude has no such large ratio. The two-copy observable at amplitude one is sensitive to its emergence. As a check, on the diagonal (23) gives a uniform nonzero response to replacing the future at every duration.

## 7. A same-metric realization and the order of the limits

Here is a microscopic interpretation of (24) with **one** original realization. It uses three locations, two different magnifications and bounded observation windows. Write $a(n)$ for the microscopic standard deviation, $\ell_n=\sqrt{na(n)}$, and $\tau$ for the original passage metric with time constant one. At fixed $t>0$ and aperture $K$ take

$$
 \begin{aligned}
 L_m(x)&=\frac{\tau(0,(m^2,\ell_m x))-\tau(0,(m^2,0))}{a(m)},\\
 C_{n,i}(x)&=\frac{\tau(o_i+(0,\ell_n x),o_i+(nt,0))-nt}{a(n)}
 \quad(i=1,2),\\
 d_m(t)&=\ell_{mt}/\ell_m .
 \end{aligned}
$$

Choose deterministic translations $o_i$ so the three experiments on $|x|\le K$ have independent underlying noises. This is possible in the given model. The uniform upper and positive lower speed-density bounds confine every competing near-shortest trip to a deterministic ball with radius a constant times the maximum endpoint distance plus the aperture in physical units and one. Enlarge by the support radius of the convolution kernel and separate the three balls. All of these are restrictions of one sample.

Let $y_i$ minimize $L_m+C_{n,i}$ on this ball in $x$ coordinates, using a measurable choice. Write $B^K_{n,m}(t)=\mathbb E\min(1,|y_1-y_2|/d_m(t))$. Then
$$
 \lim_{K\to\infty}\liminf_{\min(n,m)\to\infty} B^K_{n,m}(t)
 =\inf_{D,E\in\mathcal R}\mathcal B_{D,E}(t).
\tag{29}
$$

**Proof.** Extract subsequences giving limits $D$ at $n$ and $E$ at $m$. The late-observation proposition of *Palm* §2 gives $L_m\Rightarrow H_E$ along that subsequence. *Pulses* B and convergence of variances give the two column limits and $d_m(t)\to w_E(t)$. The joint law is the product of the three marginal laws, with the same first coordinate used for both minima. On a fixed compact ball the two minimizers are almost surely unique by the independent note, so the bounded payoff converges in mean. Conversely every ordered pair is obtained by separately choosing the two sequences, with the translations as above. This identifies the inner lower limit with the infimum of the truncated continuum expectations. At each fixed $t$ the truncation error vanishes uniformly by the uniform growth estimates and quadratic localization. This proves (29). $\square$

A finite grid in $|x|\le K$ works too if its mesh tends to zero during the inner limit, by local uniform convergence and uniqueness. Thus (29) is a test with directly specified microscopic data. No uniformity of convergence as $t$ grows has been used.

Two facts delimit this coupling.

* Taking $m/n\to T\in(0,\infty)$ forces $E=\Phi_TD$. By (8)–(9) and (23), at each such fixed ratio the continuum lower bound is positive uniformly in the observing time. The same holds for microscopic scale ratios in a compact subinterval of $(0,\infty)$ after taking the inner limit. If $\kappa_+>\kappa_-$, a pair with the full positive decay rate cannot be obtained this way.
* Separating translated experiments realizes exactly the independent competition in the drift. Using the same noise at overlapping locations instead would require a comparison to this product experiment. In particular localization and equality in law of a translated slab alone give no lower bound for the infimum in (29) at unbounded ratios.

The microscopic statement still needed along this route is a subpower lower bound on the left side of (29) along any unbounded sequence of dyadic observing times. An estimate at correlated pairs of magnifications alone would need a further argument controlling the infimum.

## 8. A single min-plus model with independent slabs and different indices

This example strengthens the abstract tower obstruction in Track 159 (55) in a particular direction. It has a real spatial optimization, an independent stationary input, exact centering, a free-start gap, and one original law giving both limiting powers. Its space is hierarchical. It does **not** have the Euclidean action or the continuum estimates of §1.

### 8.1. Construction and stationarity

Take the additive group of sequences $x=(x_j)_{j\in\mathbb Z}$ with $x_j\in\mathbb Z/3\mathbb Z$ and $x_j=0$ for all sufficiently large positive $j$. For instance give it distance $2^{\max\{j:x_j\ne y_j\}}$ for distinct points. For each coordinate run an independent stationary Poisson clock of rate $2^{-j}$ on the whole time line. At each ring take two independent uniform labels $U,V$ in the three-element group, independently at all rings. Give the ring the transition cost
$$
 A_j(x_j)+B_j(y_j)
 =d_j\big({\bf1}_{x_j=U}+{\bf1}_{y_j=V}\big),
$$
where $d_j>0$. Between rings that coordinate has to stay fixed at zero cost. Use rings in $(s,t]$ for the kernel on a time interval. Assume
$$
 2^{k_1}\le d_{j+1}/d_j\le2^{k_2},\qquad 0<k_1<k_2<1/4 .
$$

At successive rings the intermediate minimization of $B_{\rm old}(z)+A_{\rm new}(z)$ is exactly zero because two excluded labels leave at least one choice. Hence every refreshed coordinate contributes just the first $A$ and the last $B$ of the interval. An unrefreshed coordinate contributes the equality constraint (infinite cost for a change). Sum these kernels to obtain $D_{s,t}$. There are almost surely only finitely many refreshed positive coordinates on every bounded interval, and $\sum_{j\le0}d_j<\infty$. Coordinatewise minima thus compose exactly and can be attained simultaneously in the group. The resulting extended costs have independent stationary time slabs, spatial translation invariance in law and time reversal in distribution at deterministic times. The independent random labels act at every possible starting site of their coordinate.

Let $B_j^s$ be the outgoing cost function at the last ring before or at $s$. Define
$$
 H_s(x)=\sum_j(B_j^s(x_j)-B_j^s(0)).
$$
The sum is continuous on the group, with stationary increments. It uses only the past. The unanchored height change at zero across $(s,t]$ is $\sum_{j\ {\rm refreshed}}(B_j^t(0)-B_j^s(0))$. Indeed, adding $H_s$ to the transition and minimizing leaves precisely $H_t$ after anchoring, by the same intersection of the allowed labels. The displayed change is centered and additive across cuts. Anchoring is essential since the separate sum of all $B_j^s(0)$ diverges. The distribution modulo constants is stationary. On every fixed ball all relevant coordinates have refreshed after sufficiently long past time almost surely, since $\sum_{j\le J}\exp(-T2^{-j})\to0$. On that ball the relative output for a finite well-defined minimum is then independent of its input, by the separable endpoint terms.

### 8.2. Exact drift and exponents

Write $p=1/3$, $\pi_j(t)=1-\exp(-t2^{-j})$. For an outgoing weight sequence $d$ and independent incoming weights $e$ with the same clock indexing, direct calculation gives
$$
\begin{aligned}
 m_d(t)&=2p\sum_j\pi_j(t)d_j,\qquad
 g_{d,e}(t,c)=p\sum_j\pi_j(t)(d_j-c e_j),\\
 q_d(t)^2&=\sum_j d_j^2
 \big[(2p+2p^2)\pi_j(t)-4p^2\pi_j(t)^2\big].
\end{aligned}
\tag{30}
$$
For the drift use the intersection of allowed labels for the first ring and the incoming profile, valid for every $c\ge0$. For the variance, conditional on refresh the axial cost divided by $d_j$ is a sum of two independent Bernoulli variables of parameter $p$, even for just one ring. Independence over coordinates gives the formula. All moment sums used here converge by the two ratio bounds.

For $2^n\le t\le 2^{n+1}$ we have $q_d(t)\asymp m_d(t)\asymp d_n$. Indeed the variance bracket is comparable to $\min(1,t2^{-j})$, as is $\pi_j$, and the two tails are bounded geometric sums after division by $d_n^2$ or $d_n$. In particular the flat value is uniformly positive in normalized units, the diagonal root is one, and the analogue of (49) holds. The root is the ratio $\sum\pi_j d_j/\sum\pi_j e_j$.

For **one original model**, set $d_0=1$, use a fixed allowed exponent for $j<0$, and for $j\ge0$ choose
$$
 \log_2(d_{j+1}/d_j)
 =\tfrac12(k_1+k_2)+\tfrac12(k_2-k_1)\sin\sqrt{1+j}.
$$
The growth indices are $k_1,k_2$. The quotient bounds follow from the weight ratios and comparability. For either endpoint, there are arbitrarily long, arbitrarily late blocks on which every log ratio is as close to that endpoint as desired, since the mesh in the argument of the sine tends to zero. This proves sharpness.

Changing time by $2^n$ and recentering the coordinate labels by $j\mapsto n+j$ restores the same clock rates in the new indices. Along subsequences with local slope tending to $k$, the new weights $d_{n+j}/d_n$ converge at each fixed $j$ to $2^{kj}$. This is an actual coupling on the common recentered clocks. On any fixed bounded time window the high positive tail has refresh probability at most $C 2^{-J}$ above index $J$, and the negative tail costs are uniformly summable. Thus the finite kernel entries and relative profiles on bounded balls converge under truncation, with the same infinite-cost constraints in the coupled frames. Division by $q_d(2^n)$ instead gives a fixed positive normalization of the limiting weights by (30). The two endpoint laws have different exponents and their cross drift realizes the analogue of Track 159 (50) on dyadic blocks.

Even the normalized axial variance need not admit a continuously self-similar member here. General scale sequences add a phase $r\in[1,2]$ in the rates $r2^{-j}$ and a scalar normalization. In a constant-slope limit put $z=t r2^{-j}$. Its variance bracket in (30) equals
$$
 (2p-6p^2)(1-e^{-z})+4p^2(1-e^{-2z})=4p^2(1-e^{-2z})
$$
at $p=1/3$. The variance is therefore a positive multiple of $\sum_j 2^{2kj}(1-\exp(-2r2^{-j}t))$. Its derivative is the Laplace transform of a positive discrete measure on the geometric frequencies. It cannot equal the derivative of a positive multiple of $t^{2k}$, whose representing measure has density proportional to $x^{-2k}$ on $(0,\infty)$ by substitution in the gamma integral. For uniqueness, multiply both measures by $e^{-x}$ to make them finite and push them forward by $x\mapsto e^{-x}$. The transforms at the positive integers give all moments including order zero, so polynomial approximation identifies the measures. A law fixed under every time rescaling would have multiplicative continuous normalized standard deviation and hence a pure power. This excludes it even at the scalar level.

**Precise exclusions.** The example defeats an inference from min-plus composition, exact stationary optimization, independent time slabs, common origin and quotient powers alone. The field has jumps, forbidden moves, no Euclidean quadratic action and no separated-tube independence. For example a high coordinate clock is common to many spatial regions. It also lacks the required tail estimates. It supplies neither a counterexample to the triangular shear theorem nor a pair in $\mathcal R$. The Gaussian obstruction remains relevant on the other side, where the full outgoing Euclidean geometry is kept.

## 9. Two smooth ways to measure the exponent, with no scaling hypothesis

Write $\Psi_vD=\Phi_{e^v}D$ and introduce two scalar readings at unit time,
$$
 j(D)=\frac{N_D(1)}{J_D(1)},\qquad
 r(D)=\frac{A_D(1)}{M_D(1)}R(D,D)-1 .
$$
A finite version is $r_h(D)=A_D(1)P_h(D\mid D)/M_D(1)-1$. By (17), $\sup_D|r_h-r|\le C h^\eta$. In particular these readings use just one metric at a time.

**Theorem 9.1 (diagonal integral formula).** For every real $v$,
$$
\begin{aligned}
 \int_0^v j(\Psi_sD)\,ds
 &=\log\frac{J_D(e^v)}{J_D(1)},\\
 \int_0^v r(\Psi_sD)\,ds
 &=\log\frac{M_D(e^v)}{e^v M_D(1)} .
\end{aligned}
\tag{31}
$$
Either integral differs from $\log q_D(e^v)$ by a uniformly bounded endpoint difference. Thus for $z=j$ or $r$,
$$
 \kappa_+-\kappa_-=
 \lim_{V\to\infty}\frac1V
 \left(\sup_D\int_0^V z(\Psi_sD)\,ds-
       \inf_D\int_0^V z(\Psi_sD)\,ds\right).
\tag{32}
$$
In particular
$$
 \inf_D r_h(D)-Ch^\eta\le \kappa_-\le\kappa_+
 \le\sup_D r_h(D)+Ch^\eta.
\tag{33}
$$

**Proof.** The first equality is (16) and change of units. For $t=e^s$, $M_{\Phi_tD}(u)=M_D(tu)/(tq_D(t))$, $A_{\Phi_tD}(1)=A_D(t)/q_D(t)$. Corollary 2 in the independent note gives $R(\Phi_tD,\Phi_tD)=M'_D(t)/A_D(t)$. Thus $r(\Psi_s D)=tM_D'(t)/M_D(t)-1$. Integration proves (31). The bounds (17) control the endpoint differences, and the dyadic extremal limits extend to every $V$ by the bounded change over a partial block. This proves (32)–(33). $\square$

The factor $A/M$ matters. A simple average of the unweighted diagonal response does not follow from the independent note's result for a *fixed* outgoing law. In particular (33) translates the target upper bound $1/4$ into a test against $5/4$ for $A P_h/M$ including the approximation margin. The lower target $1/5$ corresponds to $6/5$. These are sufficient pointwise tests, with weaker tests by averaging. I get neither numerical comparison from the cited estimates. The signed-area identity in *Triangles* §7 concerns three prescribed starts at a common endpoint. Its pairwise reflection cancellation has no weighting by selection from a stationary input. The test following its Theorem B explicitly leaves the required power upper bounds open. The kinetic and motion estimates in *Braids*, *Rays* and *Midpoints* used here control sizes, without supplying either numerical constant.

### 9.1. Exact relation with a fixed outgoing reference

Put $x_D(v)=\frac12(v+\log J_D(e^v))$. Its derivative is $(1+j(\Psi_vD))/2$, bounded above and away from zero, so it gives a smooth change of logarithmic coordinate in the $C^1$ sense. For any one fixed $F$ set
$$
 C_D(v\mid F)=\log[J_D(e^v) B_D(x_D(v)\mid F)].
$$
This function is uniformly bounded. Indeed $e^{x_D(v)}$ is comparable to $w_D(e^v)$ by (17), hence every hitting duration is comparable to $e^v$ by the quotient bounds. Differentiating **only the smooth quantities** yields
$$
 \frac{d}{dv}C_D(v\mid F)
 =j(\Psi_vD)-\frac{1+j(\Psi_vD)}2 R(D_{x_D(v)},F).
\tag{34}
$$
Thus the response averaged in the spatial coordinate and the parabolic measurement averaged in the time coordinate differ, after the displayed weighting, by an exact derivative with bounded primitive. The same holds for $r$ in place of the first $j$ after adding $\log[M_D(e^v)/(e^vJ_D(e^v))]$ to $C_D$. This joins the two virials without equating their winners. In the exactly scaling case $J(t)=J(1)t^\kappa$ and $N(t)/(tJ(t))=\kappa$. On the ray, $M(t)/(tA(t))=2\kappa/(1+\kappa)^2$. Equations (31)–(34) require neither specialization.

### 9.2. A comparison restricted to past records

There is a smaller domain than all ordered pairs on which one can try to prove a sign. Define
$$
 F_{E,D}(v)=
 \log\frac{J_E(e^v)J_D(1)}{J_D(e^v)J_E(1)},\qquad
 \mathcal C_L=\{(E,D):F_{E,D}(v)\le0\text{ for }-L\le v\le0\}.
$$
Write $\mathcal C_\infty=\bigcap_{L>0}\mathcal C_L$. These are compact by continuity of the profile laws and (16). For that continuity one may approximate the heights on any fixed ball by costs from a fixed remote axial point, with uniform failure tending to zero by the cone proposition of *Rays*, then use tightness and the global profile bounds. The parabolic optimizer is unique, so $j$ is continuous too.

**Proposition 9.2 (record bound).** For every $L>0$ including infinity,
$$
 \kappa_+-\kappa_-\le
 \max_{(E,D)\in\mathcal C_L}\{j(E)-j(D)\}.
\tag{35}
$$
More precisely, if $0<\theta<\kappa_+-\kappa_-$, a pair exists with $F_{E,D}(v)\le\theta v$ for **every** $v\le0$ and $j(E)-j(D)\ge\theta$.

**Proof.** Start with $(D^+,D^-)$. The continuous function $F(v)-\theta v$ tends to infinity at positive infinity. Take successive running maxima on $[0,n]$ at times $s_n\to\infty$. Translate both laws by $\Psi_{s_n}$. By (53) of Track 159 the new $F(v)$ equals the old $F(s_n+v)-F(s_n)$. On $[-s_n,0]$ this is at most $\theta v$. Pass to a convergent subsequence and differentiate from the left at zero. This proves the assertion and (35), including the zero-gap case by the diagonal. $\square$

The right side of (35) is a nonincreasing family of bounds converging to the infinite-record bound by compactness. One can use finitely many past times for outer approximations, then increase through a dense list. The identical argument works with $M_D(t)/t$ in place of $J_D(t)$ and $r$ in place of $j$, using ray continuity under convergence of laws. For detail, at a fixed positive time the partial costs and anchored incoming profiles converge jointly by independence and the uniform cone approximation. Uniqueness, quadratic localization and uniform integrability give convergence of $M,A$. For $r$ use the uniform approximation by $r_h$, whose intermediate optimizer is likewise unique by the independent note.

**Conditional criterion.** It would suffice that at a present upper record of the relative parabolic gain, the normalized parabolic second moment of the numerator is no greater than that of the denominator. The inequalities defining the record already force the reverse weak sign by differentiation. What is required is exclusion of a strictly positive slope at such a record. In (35) one needs no match of full profiles or control of all cross-law responses. This criterion even permits a common nonconstant periodic variation of $j$ across phases. If all $J_D(e^v)$ are $e^{kv}$ times positive periodic factors of a common period, every relative past record over a full period is a two-sided maximum and its derivative is zero. This last assertion is about the criterion, without claiming such a family in $\mathcal R$.

## 10. An infinitesimal test for a fixed point and a weaker test for the indices

Here is a version of the two-match argument that uses only the first variation at one law. A finite list $I$ consists of distinct sites $x_i$ including $x_0=0$ and deterministic prices $p_i$ with $p_0=0$. Define
$$
 f_I^D(l,b)=\mathbb E\min_i\{b H_D(e^l x_i)+p_i\},\qquad
 \beta_D=\frac{2j(D)}{1+j(D)},\qquad
 V_I(D)=(\partial_l-\beta_D\partial_b) f_I^D(0,1).
\tag{36}
$$
This is measurable by a short incoming segment. If $Y$ wins and $X_h$ is its predecessor, then
$$
 V_I(D)=\mathbb E\left[Y\cdot(Y-X_h)/h-\beta_D H_D(Y)\right]+O_I(h^\eta)
\tag{37}
$$
uniformly in $D$. No derivative of the rescaling map on measures is required.

**Theorem 10.1 (one point of the orbit).** The following are equivalent.

1. $\mathcal R$ contains a law fixed at every scale.
2. There is one $D$ with $V_I(D)=0$ for every rational list.
3. For an enumeration of these lists, for every $n$ there is some $D_n$ with $\max_{i\le n}|V_{I_i}(D_n)|\le 1/n$.

The orbit closure of any witness in 2 contains a fixed law. In 3 one may use (37) with the error tending to zero for each fixed test, with a threshold enlarged to include that error. Thus failure of fixed-point existence has a certificate consisting of finitely many tests with positive uniform separation. This does not make optimization over $\mathcal R$ automatic.

**Proof.** A fixed point has a multiplicative continuous $q$ and an exactly scaling profile, so (16) gives the correct $\beta_D$ and (36) vanishes. For each fixed list the short-segment expectation in (37) is continuous in the law. Approximate the profile at $-h$ by a finite past as in §9, use independent subsequent layers, and use the unique winning site and unique optimizing predecessor. Localization and uniform moments justify passage to expectations at fixed $h$. Uniform approximation gives continuity of $V_I$. The same proof for varying sites and prices, locally within the distinct-site domain, uses the uniform bounded-ball error of Theorem 1 of the independent note. Compactness proves 3 implies 2 and extends the identities at the witness to real lists.

Fix one such witness and abbreviate $\beta=\beta_D$. Apply the identities at $(0,1)$ to the new list with sites $e^l x_i$ and prices $p_i/b$. Multiplying its expected minimum by $b$ gives
$$
 \partial_l f_I^D(l,b)=\beta b\,\partial_b f_I^D(l,b)
$$
for every $b>0$ and every real $l$. Thus $f_I^D(l,e^{-\beta l})$ is constant. These expected minima determine all finite-dimensional distributions by the common competitor price derivative in Track 159 (52). In detail, adding $z$ to all nonzero-index prices gives the right derivative at zero equal to the probability that some competitor has strictly negative priced height. Its complement gives the simultaneous weak upper orthant probability. Vary prices and use continuity. We obtain the complete scaling identity
$$
 H_D(e^l\,\cdot)\ \stackrel{\rm law}{=}\ e^{\beta l}H_D .
\tag{38}
$$

With $k=\beta/(2-\beta)$, (16) gives $J_D(t)=t^kJ_D(1)$. The profile in time-$t$ units has the law of $\mathcal P_{t^k/q_D(t)}H_D$, where $\mathcal P_a H(x)=aH(x/\sqrt a)$. Hence the normalized profile of Track 159 (53) is constant on the orbit, so Track 159 (54) applies. For completeness, on the orbit closure $J_E(1)$ determines the amplitude and hence the normalized metric law by *Palm* C. This is a continuous embedding into the line. A nonconstant orbit cannot be periodic since a circle cannot embed in the line. It is then strictly monotone and has fixed endpoints by compactness and continuity of the flow. This proves 1. $\square$

The test extracts the strength of the required hypothesis. Vanishing for all prices at one law already implies (38). It is no justification for imposing the vanishing of every integrated switch as in Track 148. It uses no estimate on a hybrid transition. It can be checked one finite test at a time at a single scale.

**A genuine reduction in information for equality alone.** Even the full family of lists of (36) can be replaced, for the exponent question, by the zero-price pair $0,e$ if one averages in the spatial log coordinate. Set
$$
 L_D(r)=\mathbb E|H_D(re)|,\qquad
 \lambda(D)=\left.\frac{d}{dl}\log L_D(e^l)\right|_{l=0}.
$$
The pair minimum has expectation $-L_D(r)/2$. Theorem 1 gives the derivative and a uniform short-segment approximation since $L_D(1)\asymp1$. The change of units gives
$$
 \int_0^L\lambda(D_l)\,dl=\log L_D(e^L)-\log L_D(1)
 =\log q_D(t_L)+O(1),\qquad w_D(t_L)=e^L.
\tag{39}
$$
In particular any agreement of subsequential averages in (39) for the two selected extremizers, even along different unbounded sequences, proves equality. Another sufficient condition uses no averages or derivatives of the metric. If for every $D$ the number $\lambda(D)$ is a common constant, then applying this also at $D_l$ gives $L_D(r)=L_D(1)r^\lambda$. The comparability of *Rays* implies $q_D(t)\asymp t^{\lambda/(2-\lambda)}$ uniformly. This condition tests a single real moment, without identifying even one full increment distribution.

The distinction between the criteria is substantive at the level of observations. For example, multiply a fractional Brownian price of a given index by an independent bounded positive nonconstant random scalar of mean one. Its absolute first moments at every distance are unchanged and its normalized fourth moment changes. This example only separates the information in the tests. I do not assert strict logical separation on the unknown set of actual FPP limits. Equations (23)–(24), (35) and (39) give other tests which tolerate nonconstant shape as a function of scale.

## 11. Sharpening the comparison to a binary event with no logarithmic loss

The following refinement of sections 4–6 removes the logarithms in (23) and eliminates the displacement weight. It uses a translation of the *parabolic center* to charge the exceptional event of the bend estimate only when a switch is possible.

**Theorem 11.1.** There is a threshold uniform over the given family, $\epsilon_0\in(0,1)$, such that
$$
 \boxed{\quad
 \frac{c}{1+q_E(t)/q_D(t)}
 \le \mathbb P\{|Y_1-Y_2|\ge\epsilon_0 w_E(t)\}
 \le C\mathcal B_{D,E}(t)
 \le \frac{C'}{1+q_E(t)/q_D(t)} .\quad}
\tag{40}
$$
In particular (24) holds with the probability in (40). The same comparison holds with $w_E(t)$ replaced by $\sqrt{tJ_E(t)}$ after adjusting the threshold and constants, by (17).

### 11.1. An exceptional-event estimate for a translated parabola

Use unit variables for the incoming profile. For $p\in\mathbb R^2$ put $W_p(x)=H(x)+|x-p|^2/2$, let $x(p)$ be a minimizer, and set
$$
 C_d(p)=\{x:W_p(x)\le\min W_p+d\}.
$$
For any fixed $2\rho<\gamma<1$ there is $C_\gamma$ with
$$
 \mathbb P\{\mathrm{diam}\,C_d(0)\ge r\}
 \le C_\gamma d\,r^{-\gamma},\qquad 0<r\le1,\quad 0<d\le1.
\tag{41}
$$
In particular
$$
 \mathbb E\min(1,\mathrm{diam}\,C_d(0))\le C d.
\tag{42}
$$

**Proof.** By stationary increments the left side in (41) equals its average over centers $p$ in the unit square. Work with $r$ small, using a fixed smaller radius for larger $r$. In the proof of (12) take $N=1/r$, $u=r^2$. Choose the truncation radius logarithmic in $N$ to contain all $C_1(p)$ for $p$ in that square, with failure $O_P(r^P)$. The motion, margin and bend events there hold simultaneously for **all** these centers, since they concern every possible terminal site in the truncation and the same incoming profile before the last layer. Call the union of failures $B$. It depends on the field but is one event for the whole square. The square side in the proof is $O((1+|\log r|)^C r^{1+\sigma})=o(r)$. Hence the bound for the good part at each center is
$$
 C(1+|\log r|)^C d/q(r^2)\le C_\gamma d\,r^{-\gamma}.
$$
Here we use the good-event part of the proof of (12) before adding the failure probability. We do not condition the discount argument on $B^c$.

To handle $B$, it suffices to treat $d\le r/8$, since otherwise $\mathbb P(B)$ suffices. If the diameter is at least $r$, some coordinate $i$ has a projected range at least $r/\sqrt2$. Set $h=8d/r$. For every near minimizer $z$, optimality at $p\pm h e_i$ gives
$$
 x_i(p+h e_i)\ge z_i-d/h,\qquad
 x_i(p-h e_i)\le z_i+d/h.
$$
Here $x_i$ means the $i$th component. Thus the difference of these two components is at least $c r$ for some $i$. All such differences are nonnegative by monotonicity. Integrate over $p$ in the square. For each coordinate the integral telescopes to boundary strips and is at most $4h\,U$, where $U$ bounds the norms of all winners on the enlarged square $[-1,2]^2$. This random bound has uniformly bounded second moment by coercivity. Consequently the exceptional contribution to the averaged probability is at most
$$
 C d r^{-2}\mathbb E[U{\bf1}_B]\le C_P d r^{P/2-2}.
$$
Take $P$ large. This proves (41), and integrating in $r$ proves (42). $\square$

The factor $d$ on the exceptional part matters even when $r$ is fixed and $d$ tends to zero. A choice of mesh just in terms of the near-tie tolerance would lose that feature.

### 11.2. Proof of the binary comparison

Take $a$ large as in §6 and retain the same logarithmic ball and near-minimum cutoff $d_*=(1+\log a)^C/a$, with constants large enough that capture fails with probability $O(a^{-4})$. With probability $1-o(1/a)$ over the incoming sample the truncated set of near winners is covered by **at most two** balls of radius $r_*=C(1+\log a)^C w_{E'}(1/a)$. This is (25) and greedy selection of a maximal separated set. Measurable centers can also be chosen with a fixed factor enlargement by using a countable grid of possible covers. The set used here is the near-minimum set for the truncated unperturbed problem. Include failure of localization of its global minimum in the exceptions.

For the upper bound, given the past on this event let $U_*$ be one plus twice the maximum absolute outgoing correction over these balls in both copies, in outgoing coordinates. Their radii there tend to zero. By independence and stationarity of the corrections, $\mathbb P\{U_*>k\mid H_{E'}\}\le C\exp(-c k^{c})$ for $k\ge1$, uniformly in both centers. On capture the two winners belong to $C_{U_*/a}(0)$ by testing the unperturbed minimizer. Bin $U_*$ in unit intervals. Since each deterministic $C_{k/a}(0)$ is a function of the past, the expectation of the capped distance is at most
$$
 o(1/a)+C\sum_{k\ge1}\exp(-c k^c)
 \mathbb E\min(1,\mathrm{diam}\,C_{k/a}(0))\le C'/a .
$$
For $k>a$ use the trivial bound one. This proves the claimed improvement over (23).

For the lower bound repeat (27)–(28). Now, for any fixed $0<r_0<1$, the contribution from $b=|x_1-x_0|\le r_0$ to (27) is at most
$$
 \mathbb E\min(1,\mathrm{diam}\, C_{\lambda r_0}(0))\le C\lambda r_0.
$$
Choose $r_0$ small enough to leave at least $c_0\lambda/2$ in (27). Since $b\le2R$ on the retained event, its probability is at least $c/a$. The triple exclusion and localization errors cost $o(1/a)$. The same independent two-column comparison (26) now forces separation at least $r_0/2$ in incoming units with probability at least $c'/a$. For bounded ratios use the separated wells in §6.4. This proves (40). $\square$

**A microscopic consequence.** In (29) the payoff can be a continuous function of the normalized distance, zero up to $\epsilon_0/2$, linear up to $\epsilon_0$, and one thereafter. This avoids an atom question in weak convergence. It still gives the two-sided bounds (40), since the payoff is bounded by $2/\epsilon_0$ times the original capped distance. Thus even a measurement restricted to switches by a fixed macroscopic fraction sees exactly the gap.

## 12. A second variation from translations and a two-winner inequality

There is a sharper version of (22) that needs no short-slab localization. It concerns a single stationary-increment profile with the growth and uniqueness used in (16).

**Proposition 12.1.** In two transverse dimensions, for $t'\ge t>0$,
$$
 1\le \frac{N(t')}{N(t)}\le (t'/t)^{8/3}.
\tag{43}
$$
In particular $N$ is locally Lipschitz, $J$ is locally $C^{1,1}$, and for almost every $v$, writing $j=j_D(e^v)$,
$$
 -j(1+j)\le \frac{dj}{dv}\le j(5/3-j).
\tag{44}
$$
Thus the second derivatives in (21) are ordinary locally bounded weak derivatives.

**Proof.** For $\varepsilon>0$ put the probability density proportional to
$$
 \exp\big(-(H(x)+|x-p|^2/(2t))/\varepsilon\big)
$$
on the plane, conditional on $H$. Write $\langle\cdot\rangle$ for its average, $z=x-p$, and $L_\varepsilon(t)=\mathbb E\langle |z|^2\rangle$. It is independent of $p$ by stationary increments. Differentiation gives
$$
 L_\varepsilon'(t)=\frac{1}{2\varepsilon t^2}
 \mathbb E\left[\langle |z|^4\rangle-\langle |z|^2\rangle^2\right].
\tag{45}
$$
Take the divergence in $p$ of the constant vector $\mathbb E\langle |z|^2z\rangle$. Differentiating $z$ contributes $-4 L_\varepsilon$ and differentiating the density gives
$$
 4 L_\varepsilon=
 \frac1{\varepsilon t}\mathbb E\left[
 \langle |z|^4\rangle-\langle |z|^2 z\rangle\cdot\langle z\rangle
 \right].
\tag{46}
$$
For two conditionally independent samples $z,z'$,
$$
\begin{aligned}
 (|z|^2 z-|z'|^2 z')\cdot(z-z')
 &=\tfrac12(|z|^2+|z'|^2)|z-z'|^2
   +\tfrac12(|z|^2-|z'|^2)^2\\
 &\ge \tfrac34(|z|^2-|z'|^2)^2 .
\end{aligned}
$$
Indeed $|z+z'|^2\le2(|z|^2+|z'|^2)$. Half the conditional average on the left gives the bracket in (46), hence that bracket dominates $3/4$ of the bracket in (45). We obtain $0\le tL_\varepsilon'\le (8/3)L_\varepsilon$.

All differentiations are justified first at fixed positive temperature on compact parameter ranges. Uniformly for $0<\varepsilon\le1$, a unit ball supplies a lower bound for the normalizing integral by its area times $\exp(-C(1+U)/\varepsilon)$, where $U$ is the global sublinear coefficient. Outside a ball of radius polynomial in $1+U$ the quadratic penalty absorbs this exponent and gives a Gaussian tail. Thus all required conditional moments have integrable bounds, also for the zero-temperature limit. By continuity, coercivity and uniqueness the densities concentrate at the minimizing point as $\varepsilon$ decreases to zero. Consequently $L_\varepsilon(t)\to 2N(t)$. Integrate before passing to the limit to get (43). Substitute into $j=N/(tJ)$ to get (44). $\square$

The new sign is on the derivative of $t^{-8/3}N(t)$, in addition to that of $N(t)$. It does not choose the sign of the derivative of $N(t)/t$. A pure power $J=Ct^k$ has $N=kCt^{1+k}$, so (43) permits every candidate in the input range. This demonstrates directly why this second variation alone gives no numerical improvement of the stated exponent bounds.

## 13. Rare switches and an exact second-moment identity in the large-ratio limit

Let $Z_1,\ldots,Z_4$ be independent copies of the unit axial cost for a normalized law $F$, and put
$$
 c(F)=\mathbb E|Z_1-Z_2-Z_3+Z_4|.
$$
It is bounded above and away from zero by unit variance and uniform fourth moments. Use the independent outgoing copies from §6.

**Theorem 13.1.** Uniformly as $a=q_E(t)/q_D(t)\to\infty$, for any unit vector $e$,
$$
 \frac{\mathbb E[(e\cdot(Y_1-Y_2))^2]}{w_D(t)^2}
 =c(\Phi_tD)+o(1).
\tag{47}
$$
In the very same regime $(Y_1-Y_2)/w_D(t)\to0$ in probability by (15). Thus the squares are not uniformly integrable along any such sequence. The constant in (47) uses the **outgoing** axial law, even though the site spacing before resampling is controlled by the incoming parabolic problem.

### 13.1. A tilted interval and localization

Use (14), write $h=1/a$, $F=\Phi_tD$, $H=H_{\Phi_t E}$ and $W(y)=H(y)+|y|^2/2$. For a real $s$ let $x(s)$ minimize $W(y)-hs e\cdot y$, and let $y_i(s)$ minimize
$$
 W(y)-hs e\cdot y+h S_i(y/\sqrt h),
$$
where $S_1,S_2$ are two independent unit corrections of $F$. Put $m(s)=e\cdot x(s)$. By stationary increments and stationary corrections, translating by $hs e$ gives
$$
 \mathbb E m(s)=\mathbb E m(0)+hs,\quad
 \mathbb E[(e\cdot(y_1(s)-y_2(s)))^2]
 =\mathbb E[(e\cdot(y_1(0)-y_2(0)))^2],
\tag{48}
$$
where both projected moments are in incoming units. Let $\phi\ge0$ be a smooth probability density supported inside $(-1,1)$, $\phi_L(s)=L^{-1}\phi(s/L)$. The monotone function $m$ has a positive Stieltjes derivative. Thus $\mathbb E\int\phi_L\,dm=h$. We will compare the two integrated quantities
$$
 I=\int\phi_L(s)(e\cdot(y_1(s)-y_2(s)))^2\,ds,\qquad
 T=\int\phi_L\,dm.
$$

Choose a small $\delta>0$ with $2(1-\delta-\rho)>1$, $\delta<1/8$, and put $L=h^{-\delta}$, $\tau=h^{\delta/2}$. Below $P_0$ denotes a sufficiently large fixed power of $1+|\log h|$, allowed to increase in bounds. Throughout $|s|\le L$, with failure smaller than any prescribed power of $h$ after fixing the logarithmic constants, all the winners lie in a fixed ball of radius $P_0$ and in $C_d(0)$ of §11 for
$$
 d=hL(1+|\log h|)^B
$$
with fixed large $B$. Indeed the tilt costs at most $hL$ times the radius and the corrections at most a logarithmic power there. Choose the radius first by the uniform growth estimates, then $B$. One may use the truncated near-minimum set on that ball, discarding the event that the global parabolic minimum is outside. All untruncated winner radii on the interval have moments of every fixed order uniformly in $h$, by the same growth bounds.

By (25), with failure $O(P_0 h^{2(1-\delta-\rho)})+O(h^4)$ over the past, the truncated near-minimum set is covered by at most two balls of radius
$$
 r=P_0 h^{(1+\sigma)/2}.
$$
Use $u=h$ there, absorbing fixed enlargements into $P_0$. Choose covering balls by taking a point of the set and then a farthest point if necessary, with radius enlarged by a fixed factor. In each intersection of the truncated near-minimum set with a covering ball, choose a minimizer of $W$ as the representative, breaking ties lexicographically. Call these representatives the centers below. Each cluster lies within $2r$ of its representative and all choices are measurable from the incoming sample. The exceptions so far contribute $o(h)$ to both expectations by Hölder's inequality with a sufficiently high moment. For $T$ use $T\le C\sup_{|s|\le L}|x(s)|/L$.

### 13.2. Small projected separations

If there is just one ball set $z=0$, otherwise let $z\ge0$ be the absolute projected difference of the two centers along $e$. On $z\le\tau$ both the oscillation of $m$ on the interval and the absolute projected difference of the two perturbed winners are at most
$$
 \min(2\tau,\mathrm{diam}\,C_d(0))
$$
on capture, for small $h$. By (41),
$$
 \mathbb E\min(2\tau,\mathrm{diam}\,C_d(0))
 \le C d\,\tau^{1-\gamma}
$$
for any fixed $2\rho<\gamma<1$. This gives $o(h)$ for the small-projection contribution to $\mathbb E T$ after division by $L$. For $I$ one needs to avoid the factor $L$ in the cutoff $d$. At each fixed $s$ both perturbed winners are within $hP_0$ of the minimum of the **tilted** unperturbed objective on the same growth event, by comparison at $x(s)$. Its near-minimum diameter has the law in (41) by translation. The contribution at that $s$ is at most $C hP_0\tau^{2-\gamma}$ in expectation by integrating the diameter tail. Integrate against $\phi_L$. This is $o(h)$ as well.

### 13.3. Two competing centers

On the remaining good incoming event order the centers $u,v$ by $e\cdot(v-u)=z>\tau$. The probability of this event is at most $C d\,\tau^{-\gamma}$ by (41). In the unperturbed problem restricted to the two centers the jump is at
$$
 s_*=\frac{W(v)-W(u)}{h z}.
$$
For copy $i$ put $\Delta_i=S_i(v/\sqrt h)-S_i(u/\sqrt h)$. Its two-center jump is at $s_i=s_*+\Delta_i/z$.

When $z>\tau$ the clusters are disjoint. Since each representative minimizes $W$ in its cluster, the error from optimizing within a cluster comes only from the extra price terms. In either cluster the unperturbed minimum with tilt differs from its value at the representative by at most $C h L r$. The same error for copy $i$ is at most $C h(Lr+\omega_i)$, where $\omega_i$ bounds the oscillations of its correction in the two balls. Uniformly conditional on the incoming sample,
$$
 \mathbb E[\omega_i\mid H]\le C (r/\sqrt h)^\zeta
$$
for some $\zeta>0$ by the local Hölder estimate and independence. Enlarging radii by a fixed factor is harmless. Uniform measurability of these comparisons follows by compact minimization, or choosing the lexicographically first optimizer in each compact cluster.

For the unperturbed problem, except within $C Lr/z$ of $s_*$ the winning cluster agrees with the center comparison. Within a chosen cluster the projected position differs from its representative by at most $C r$. Integrating by parts against $\phi_L$ therefore gives
$$
 |T-z\phi_L(s_*)|\le C r/L .
\tag{49}
$$
Indeed the interval error costs at most $C L^{-2}z(Lr/z)$, and the position error costs $C r\int|\phi_L'|$. For the perturbed winners the uncertain intervals have lengths at most $C(Lr+\omega_i)/z$. Off these intervals the squared separation agrees with the two-center value up to $C P_0 r$, and on them it costs at most $C z^2$. Consequently, on capture,
$$
 \left|I-z^2\left|\int_{s_1}^{s_2}\phi_L(s)\,ds\right|\right|
 \le C P_0\big(r+(\omega_1+\omega_2)/L\big).
\tag{50}
$$
The capture failures may be subtracted unconditionally, with error $o(h)$ also for the center quantities by the logarithmic radius bound. After multiplying the conditional error bounds by $C d\,\tau^{-\gamma}$, both (49) and (50) have expected errors $o(h)$ provided $\delta$ is sufficiently small. Explicitly it suffices that
$$
 \delta(1+\gamma/2)<(1+\sigma)/2,\qquad
 \delta\gamma/2<\sigma\zeta/2 .
$$
These choices are compatible with §13.1.

### 13.4. Evaluation of the coefficient

Since $\|\phi_L'\|_\infty\le C/L^2$, conditionally on the past the expected two-center expression in (50) differs from
$$
 z\phi_L(s_*)\,\mathbb E[|\Delta_1-\Delta_2|\mid H]
$$
by at most $C/L^2$. Indeed before averaging the error is bounded by $C(|\Delta_1|+|\Delta_2|)^2/L^2$, with the powers of $z$ canceling. The total expected error is $O(d\,\tau^{-\gamma}/L^2)=o(h)$.

The two evaluation points have distance at least $\tau/\sqrt h\to\infty$ in outgoing units. The tube approximation in (26) actually gives
$$
 \mathbb E[|\Delta_1-\Delta_2|\mid H]=c(F)+o(1)
$$
uniformly on the retained incoming event. Indeed the clipped confined approximants in each of the two copies are independent across the two sites. Replacing them by independent axial variables in the expectation of the absolute difference costs at most the sum of their marginal $L^1$ approximation errors by the Lipschitz inequality. Let the truncation errors go to zero. No density or independence at a selected outgoing winner is used.

By (49), positivity and the small-projection estimate, the expectation of $z\phi_L(s_*)$ on the retained event is $h+o(h)$. Thus $\mathbb E I=h c(F)+o(h)$. By (48) the left side is the projected second moment in incoming units. Since $w_D(t)^2=h w_E(t)^2$, this proves (47). $\square$

## 14. A moment threshold and a comparison that would suffice

Use the outgoing-normalized displacement
$$
 U_{D,E}(t)=|Y_1-Y_2|/w_D(t).
$$

**Theorem 14.1.** For every fixed $p\ge1$ there are positive uniform constants depending on $p$ such that
$$
 \mathbb E [U_{D,E}(t)^p]\asymp_p (1+q_E(t)/q_D(t))^{p/2-1}.
\tag{51}
$$
In particular the second moment stays of order one on the whole class. For each $p>2$,
$$
 \kappa_+-\kappa_-=\frac{2}{p-2}
 \lim_{n\to\infty}
 \frac{\log\sup_{D,E}\mathbb E U_{D,E}(2^n)^p}{n\log2}.
\tag{52}
$$
For $1\le p<2$ replace the supremum by an infimum and retain the signed prefactor. At the borderline,
$$
 1+\mathbb E[U_{D,E}(t)^2\log(1+U_{D,E}(t))]
 \asymp 1+\log(1+q_E(t)/q_D(t)).
\tag{53}
$$

**Proof.** For bounded $a=q_E/q_D$ use the uniform moment bound and separated wells of §6.4 in outgoing units. For $a$ large (40) gives the lower moments by a jump of size at least $\epsilon_0\sqrt a$ in outgoing units with probability at least $c/a$.

For the upper moments extend (41) to large radii. For $r\ge 8$, $0<d\le1$, use the projected displacement argument there with $h=8d/r$. If a center in the unit square has diameter at least $r$, the maximal radius of $C_1(p)$ over that square is at least $r/2$. This event has probability $C\exp(-c r^{c})$ as an upper bound by the profile estimate. The boundary-strip integration and Cauchy–Schwarz give
$$
 \mathbb P\{\mathrm{diam}\,C_d(0)\ge r\}\le C d\,\exp(-c r^{c}).
$$
Use (41) at one for the intervening bounded range. Hence $\mathbb E(\mathrm{diam}\,C_d(0))^p\le C_p d$ for every $p\ge1$. For $d>1$ the same expectation is at most polynomial in $1+d$ by coercivity. Repeat the two-ball and conditional binning argument in §11.2 with this moment bound, without capping. The exceptions have probability $O(a^{-1-\delta'})$ for some $\delta'>0$ by (25) and $2(1-\rho)>1$, so by the uniform incoming-unit radius moments and Hölder's inequality their contribution to each fixed incoming-unit moment is $o(1/a)$. We obtain $\mathbb E|y_1-y_2|^p\le C_p/a$. Multiply by $a^{p/2}$. This proves (51), and (52) follows by the same extremal argument as (24). For (53) use the same jump event for the lower bound. For the upper bound split the logarithm using $1+U\le(1+\sqrt a)(1+|y_1-y_2|)$ when $a$ is large and use the incoming-unit second and third moment estimates. $\square$

**Conditional consequences.**

* A uniform $2+\varepsilon$ moment bound, or even uniform integrability of the squares, forces uniformly bounded fluctuation ratios for $t\ge1$. This is stronger than equality of the indices. Indeed an unbounded ratio contradicts uniform integrability by (47) and convergence in probability, also directly by (40).
* It suffices that for every fixed pair $D,E$ and one fixed $p>2$ the lower limit of $\log\mathbb E U_{D,E}(t)^p/\log t$ be at most zero as $t\to\infty$. No uniformity in the pair is needed. A positive gap contradicts this for $(D^-,D^+)$ by (51). Conversely equal indices imply this by the quotient bounds. Equivalently one can ask for $\liminf_{t\to\infty}\mathbb E[U^2\log(1+U)]/\log t=0$ for every fixed pair.
* A qualitative sufficient comparison is that for every fixed pair the outgoing-normalized displacements do not converge to zero in probability as $t\to\infty$. It suffices to find any positive lower bound on the probability of exceeding some fixed positive threshold along any unbounded sequence, both allowed to depend on the pair. A gap forces collapse for the selected pair. An alternative by (47) is to rule out saturation of the projected second moment at the four-axial-cost coefficient along the entire positive time tail for the candidate pair. A lower bound on that second moment alone cannot work.

These are tests of a winning position under replacement of one independent future. There are no equalities to verify between priced profile distributions. The unresolved comparison is precisely at the level of rare changes of the winner. Boundedness at the critical moment follows here without any exponent equality.

## 15. What the outgoing-path measurement sees before the root is reached

There is a direct way to combine the group-specific shear and the large-drift experiment. It matters whether the initial amplitude has already been adjusted. For the winner $Y$ at amplitude $c>0$, denote by $Z_{ht}^+$ the location along its outgoing trip at time $ht$. Define
$$
 \mathcal Q_h(D,E;t,c)=
 \frac{\mathbb E|Y|^2-\mathbb E|Z_{ht}^+|^2}
 {2ht\,\mathbb E G_{D,t}(Y)},\qquad 0<h\le1/2.
$$
The denominator is positive by the free-start lemma. This uses precisely the measurements defining $P_h$.

**Theorem 15.1 (amplitude interpolation).** Put
$$
 b_*=\frac{c q_E(ct)}{q_D(t)}.
$$
For every fixed $0<\epsilon<1/2$, uniformly in both laws, durations and amplitudes with $b_*\ge 2$,
$$
 \sup_{0<h\le1/2}|\mathcal Q_h(D,E;t,c)-(2-h)|
 \le C_\epsilon b_*^{-1/2+\epsilon}.
\tag{54}
$$
At the calibrating amplitude the exact formula is instead
$$
 \mathcal Q_h(D,E;t,a_t)=P_h(\Phi_u E\mid \Phi_tD),
 \qquad w_E(u)=w_D(t).
\tag{55}
$$
In particular for $a=q_E(t)/q_D(t)\to\infty$ and any fixed $0\le\theta<1$, (54) gives convergence to $2-h$ uniformly in $h$ at $c=a_t^\theta$. It gives no such conclusion at $\theta=1$.

### 15.1. Units and chord estimates

The normalized incoming price in outgoing units is
$$
 b_* H_{\Phi_{ct}E}(x/\sqrt{b_*}),
$$
since $w_E(ct)^2=b_* w_D(t)^2$. Thus it suffices to treat the unit outgoing column with this input, writing $b=b_*$ and using $Y,Z_h$ in outgoing units for this proof. Formula (55) follows directly from (3).

Set $B_2=\mathbb E|Y|^2$, $A_*=\mathbb E G_{F,1}(Y)$ with $F=\Phi_tD$. Then
$$
 B_2\asymp b,\qquad A_*=\tfrac12 B_2+O((1+\log b)^C),\qquad A_*\asymp b .
\tag{56}
$$
For large $b$ use (14)–(15) with ratio $b$, the moment bounds and (17) for the parabolic winner, then the global logarithmic correction. For a bounded ratio use the free-start lemma for $A_*$ and the separated wells of §6.4 for $B_2$. The proofs of sections 4 and 6 used only the normalized incoming and outgoing laws and the displayed form of the price.

Write $D_h=Z_h-(1-h)Y$ just within this proof. The motion bound along the chord gives
$$
 \|D_h\|_2\le C(1+\log b+|\log h|)^C w_F(h).
\tag{57}
$$
To justify the bound at a random start, first take all starts in a unit square about a fixed $y$. Apply the affine change of frame given by the chord from $y$ to zero. The *Midpoints* §2 initial-segment estimate in these coordinates follows by doubling segment lengths and using the correction bound in each frame, as in §6 of the independent note. It holds with logarithmic losses for every start in the square. A union bound over $|y|\le \sqrt b$ times a logarithmic factor and the stretched exponential radius tail in (14) give (57). More explicitly one may enlarge the logarithmic parameter by $z\ge1$ throughout for failure at most $C\exp(-c z^{c'})$ and integrate. The same proof bounds the whole maximal deviation from the chord on the first piece of length $h$.

For $J_h^*=\mathbb E[Y\cdot(Y-Z_h)]/h$, this gives
$$
 |J_h^*-B_2|\le C\sqrt b(1+\log b+|\log h|)^C w_F(h)/h.
\tag{58}
$$
This suffices down to $h_0=b^{-\delta}$ for small fixed $\delta>0$ and sufficiently large $b$. We next control the smaller times. A bound on the uncentered excursion by $w_F(h)$ would be incorrect at large starting radius.

### 15.2. The group argument in coordinates along the chords

For any fixed $K$ and $2\le b\le h^{-K}$ one has, for small $h$ and $h/2\le r\le 3h/4$,
$$
 |J_h^*-J_r^*|\le C_K h^{\eta'}
\tag{59}
$$
for some $\eta'>0$. Here is the modification of the independent note needed to have a polynomially growing aperture.

At depth $s$ from the starting face use the exterior column
$$
 G_s^*(y)=F_{s,1}((1-s)y,0)+s|y|^2/2.
$$
After subtraction of $|y|^2/2$ the correction is evaluated at the same chord parameter $y$ at every depth. For $s=0,h$ and $v=h$ or $h^{1-\delta_1}$ as needed, the change $G_s^*(y)-G_{s+v}^*(y)$ is bounded by $q_F(v)$ times a power of $1+|\log h|$ simultaneously on any polynomially large ball, with failure $O(h^P)$ for each prescribed $P$. Indeed use a unit-square covering in $y$ and shear along the center chord as in (57). In the new coordinates $y$ is replaced by its bounded offset from the center. The added deterministic terms from the shear in $G_s^*$ and $G_{s+v}^*$ are identical, since their common kinetic term is $|y|^2/2$. Apply the short-column comparison of the independent note §6 to the offset, reconnecting at $s+2v$. The two starting positions in the shifted frame differ by at most $C v$, which is $O(w_F(v))$, so the same proof bounds both short costs by logarithmic multiples of $q_F(v)$. The corresponding witnesses remain within a logarithmic multiple of $w_F(v)$ of $(1-\cdot)y$ during that layer.

Keep competitive sites after deleting the first layer, using the original price plus $G_h^*(y)$ and the preceding error bound. Localize to a polynomial ball using (14). Group in $y$ coordinates at radius
$$
 R_*=w_F(h^{1-\delta_1})(1+|\log h|)^A .
$$
For precision, in the extra layer $[h,h+h^{1-\delta_1}]$, the minimization for a square uses the original price plus $h|y|^2/2$ at $(1-h)y$, and the ordinary remaining column at the far face. Confine to tubes of radius $3R_*$ around the square-center chords. Tubes for squares separated by ten steps are at positive distance since $1-s$ is close to one. The bend test is unchanged by subtracting an affine chord. The conditional interval estimate and the packing proof of the independent note §2 therefore apply, with only polynomially many squares. Equivalently use the fixed-$j$ version of (25) from its thinning proof on this layer, since $q_F(h)/q_F(h^{1-\delta_1})\le C h^{\sigma\delta_1}$. On success the kept set has groups of diameter $O_P(R_*)$ separated by at least $R_*$, using only the exterior. The notation here means a deterministic multiple depending on the prescribed failure power. One can connect occupied squares at grid distance at most two and use a sufficiently large separated subset in any large component.

On $[0,h]$ confine the group paths to narrow neighborhoods of their moving chords, for example radius $R_*/5$ around the set of chord positions at each time. These are separated moving tubes. Replace each group by an independent unrestricted copy with the same negligible error as in the original group proof. For these errors, sample a polynomial list of independent copies independently of the exterior and assign them in order. Apply the simultaneous motion bounds unconditionally to each member of this list with the common remaining column, then take a union bound. Apply a triangular translation of height proportional to the group center at time $r$, zero at both ends of this layer. In the copy experiment the expected first variation with the center replacing $Y$ is zero. When replacing the center by $Y$ in the difference of the two velocities, the common chord velocity cancels **exactly**,
$$
 (Y-Z_h)/h-(Y-Z_r)/r=-D_h/h+D_r/r .
$$
Thus the error is at most a logarithmic multiple of $R_* w_F(h)/h$ plus $O(h^2)$ after taking $P$ large. Polynomial moments on the enlarged aperture suffice on failures. Choosing $\delta_1(1+\rho)<\sigma$ as in the independent note proves (59). The exterior construction also ensures the true winner is kept, since the deleted-slab comparison is uniform over the price domain.

### 15.3. Completing the estimate

Use $K=1/\delta$ in (59) and sum over halvings below $h_0$, comparing an intermediate ratio above $3/4$ by going to half the larger time. From (58) and $w_F(h)/h\le C h^{-(1-\sigma)/2}$,
$$
 \sup_{0<h\le1/2}|J_h^*-B_2|\le C_\epsilon b^{1/2+\epsilon}
$$
by taking $\delta$ small. Bounded $b$ is covered by (59) below a fixed small time and (58) above it. Finally
$$
 \frac{\mathbb E|Y|^2-\mathbb E|Z_h|^2}{2h}
 = (1-h/2) B_2 +(1-h)(J_h^*-B_2)-\frac{\mathbb E|D_h|^2}{2h}.
$$
The last term is $O((1+\log b)^C)$ by (57) and the upper bound $q_F(h)\le C h^\sigma$. Divide by (56) to obtain (54).

For the interpolation assertion let $c_0=u/t$. Then $c_0 q_E(c_0t)=q_D(t)$, $a_t\asymp c_0$, and $c_0\to0$ for large $a$. For $c=a_t^\theta$, $c/c_0\to\infty$ when $\theta<1$, so $b_*\ge c_{\rm low}(c/c_0)^{1+\sigma}\to\infty$. At the root $b_*$ stays bounded above and away from zero. This proves all assertions. $\square$

The value $2-h$ describes a selected start very far away in outgoing units with motion dominated by the straight chord. The limit at the root probes the order-one optimization instead. In particular it would be invalid to pass from (54) to (55) by sending $\theta\uparrow1$ after the large-time limit.

## 16. One outgoing law, one observation time, and sensitivity to amplitude

This last criterion reverses the type of comparison in (6.2) of the independent note. It suffices to retain some sensitivity to a change in **amplitude**. There is no request that two stationary profile laws give the same response.

Fix $D\in\mathcal R$ arbitrarily. In a unit outgoing metric $F$ let $Q_h^{\rm flat}(F)$ denote the same position/action quotient with zero initial price. For all sufficiently small fixed $h>0$ the two endpoint values $Q_h^{\rm flat}(F)$ and $2-h$ are at distance at least one, uniformly in $F$. Indeed the reversed-column shear proof of the independent note §6 applies with price zero. Dilation of the entire free domain leaves its minimum unchanged. The mean first variation is therefore zero, and the short squared motion term and the positive free-start lemma give $|Q_h^{\rm flat}(F)|\le C h^\eta$ after reducing $\eta$.

**Lemma 16.1.** At any such fixed $h$ there are $\zeta>0,C_h<\infty$ such that, for $0<b_*=c q_E(ct)/q_D(t)\le1$,
$$
 |\mathcal Q_h(D,E;t,c)-Q_h^{\rm flat}(\Phi_t D)|
 \le C_h b_*^\zeta .
\tag{60}
$$

**Proof.** Write $b=b_*$ and work in outgoing units as in §15. The added price is bounded in absolute value by $U b^{1-p/2}(1+|x|)^p$ for a fixed $p<1$ by the global profile estimate. All the starting and intermediate positions for both trips have moments of every order uniformly and lie in a ball of logarithmic radius in $1/b$ with failure $O(b^P)$, by the quadratic cost and the motion bounds. The perturbed winning trip has slack at most $d=b^{1-p/2}(1+|\log b|)^C$ in the flat problem on this event, by comparison at the two starts. This also bounds the change in expected outgoing action up to a negligible failure term.

At time zero the two starts are therefore near minimizers of the outgoing column. At time $h$ the two positions are near minimizers of
$$
 z\longmapsto \min_x F_{0,h}(x,z)+F_{h,1}(z,0).
$$
This follows by allowing reoptimization on both sides of the cut. The first term is a continuous exterior price independent of the second, by coercivity and slab independence. Apply the column version of (12) in the two respective frames on deterministic logarithmic balls, using $N=1/b$ and short-layer length $u=b$ in each frame for small $b$. The remaining duration $1-h$ costs only bounded changes of units. The failure probability is at most a logarithmic multiple of $b^{1-p/2-\rho}$ and the distances on success are at most logarithmic multiples of $b^{(1+\sigma)/2}$. Both powers are positive. Hölder's inequality and the moment bounds give a power for both squared-position differences in mean. Divide using the free-start lower bound and fixed $h$. Bounded $b$ away from zero is covered by localization. $\square$

Define one bounded quantity, using $h$ fixed from now on,
$$
 S_h(D,E;t)=\sup_{c>0}\min(c,c^{-1})
 \left|\mathcal Q_h(D,E;t,c)-\mathcal Q_h(D,E;t,1)\right|.
\tag{61}
$$
Positive rational $c$ suffice by uniqueness, localization and continuity. This requires neither the calibration root nor derivatives. The weight prevents a large change of units from being free.

**Theorem 16.2 (one-reference criterion).** There exist $\delta>0$ and positive constants, uniform in the laws and $t$, such that with $a=q_E(t)/q_D(t)$,
$$
 c_h\,\min(a,1/a)
 \le S_h(D,E;t)
 \le C_h\,\min(a,1/a)^\delta.
\tag{62}
$$
In particular for **any single fixed outgoing law** $D$, the following is equivalent to equality of the indices,
$$
 \liminf_{n\to\infty}
 \frac{-\log\inf_{E\in\mathcal R} S_h(D,E;2^n)}{n\log 2}=0.
\tag{63}
$$
For sufficiency in (63) one can even take the minimum over just $E=D^-,D^+$.

**Proof.** The function $\mathcal Q_h$ is uniformly bounded by (54), (60) and ordinary localization for intermediate $b_*$. Write $A=\max(a,1/a)$. If $A$ is large and $A^{-\omega}\le c\le A^\omega$ with $\omega=1/(2(1+\rho))$, the quotient bounds give $b_*\ge c_{\rm low} A^{1/2}$ when $a=A$ and $b_*\le C A^{-1/2}$ when $a=1/A$. In either case the responses at $c$ and at one are within a power error of the same endpoint by (54) or (60). Outside this interval the weight itself is at most $A^{-\omega}$. This proves the upper bound.

For the other direction choose $u$ with $w_E(u)=w_D(t)$ and put $c_0=u/t$. At $c=c_0$ we have $b_*=1$. At $c=c_0/K$ and $Kc_0$ with one sufficiently large constant $K$, the two $b_*$ values are respectively at most $C K^{-1-\sigma}$ and at least $c_{\rm low} K^{1+\sigma}$. The responses differ by at least $1/2$ by the endpoint separation. At least one therefore differs from the value at one by $1/4$. Its weight is at least $K^{-1}\min(c_0,1/c_0)$, which is at least $c'/A$ by (3) and the quotient bounds. This proves (62).

If the indices agree then $\log A=o(\log t)$ uniformly, so (62) gives (63). If the gap is $g>0$, then at each sufficiently large $t$ one of the two extremizers satisfies
$$
 |\log q_{D^\pm}(t)-\log q_D(t)|\ge (g/2-o(1))\log t
$$
by the triangle inequality. Hence the lower limit in (63) is at least $\delta g/2$. This proves the criterion. $\square$

A concrete **sufficient** estimate would use just two prescribed positive amplitudes at this $h$. If along an unbounded sequence of dyadic times the absolute difference of their two responses is at least $t^{-o(1)}$ for both incoming extremizers, then (63) holds by the triangle inequality. This is a lower bound involving only positions and actions in one outgoing law after selection. The two amplitudes need not solve any calibration equation. I have not established such a lower bound. Letting the amplitudes vary without the weight would make separation automatic by the two endpoint estimates, and would give no information about the exponent.

## 17. Conclusion and remaining comparison

My strongest reduction with one outgoing law is (63). My strongest geometric reduction is (40) with the microscopic realization (29). They leave the following alternatives for a positive gap $g$.

* On the extremal pair with the larger incoming power, $a=t^{g+o(1)}$. At amplitude one the drift is $-J_{D^+}(t)+m_{D^-}(t)$ up to a power saving on the smaller scale. The effect of resampling the future on the winning start is concentrated on rare switches. Switches by a fixed fraction of the incoming width have probability $t^{-g+o(1)}$. The outgoing-normalized displacement tends to zero in probability, but its projected second moment is $c(\Phi_tD^-)+o(1)$. The estimate for a fixed pair that would rule this out can be as weak as a subpower bound along a subsequence on one absolute moment of order greater than two.
* For **any** one outgoing reference and both incoming extremizers, at least one of the two experiments at each sufficiently large time has a polynomial mismatch, possibly in the opposite direction. Its position/action measurement is then close either to the free-start value or to $2-h$ throughout a polynomial band of amplitudes about one. This is the precise obstruction to the lower bound in (63). Controlling the rate of convergence to the calibrated derivative as $h$ decreases does not prevent this.
* On the same orbit at bounded ratios the necessary displacement lower bound already holds. Formula (8) explains why that fact does not propagate to all pairs of limits of one original model. The same-metric construction realizes every such pair, but does not estimate it beyond (40).
* For a fixed point, Theorem 10.1 is an infinitesimal replacement for two priced matches. It still requires a common zero of a family of responses. A single fixed point by itself would not compare all invariant measures. The scalar tests (35), (39), (52) and (63) address equality without requiring that zero.

No proof of $\kappa_-=\kappa_+$, of a sharper numerical exponent bound, or of existence of a fixed point follows here. The example in §8 shows why stationarity, the tower, spatial minimization and common origin in isolation cannot settle the question. The geometric comparison uses additional Euclidean structure. I do not have a model satisfying all the continuum hypotheses with distinct indices, or a proof that a microscopic input beyond those hypotheses is logically necessary. Establishing any one of the stated sufficient comparisons within the continuum class would settle the equality. The source checks and calculations in this note are manuscript-level, without formal verification.

