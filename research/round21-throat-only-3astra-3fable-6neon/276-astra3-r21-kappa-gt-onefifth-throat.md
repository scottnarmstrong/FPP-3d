# Can the incoming price pick the better of two finalists?

**Track 276 · Three-dimensional isotropic first-passage percolation**

**Status.** I did not prove $\kappa_->1/5$. I obtain a two-candidate test with a numerical threshold. The one missing inequality is (12) below. All FPP statements use the supplied limit and collision results and Track 260. The arguments here are mathematical proofs conditional on those inputs, without formal verification.

Put a Poisson cloud on the cut. Rank its sites by the sum of incoming and outgoing prices. Take the best two. Challenge each separately against a new cloud using a fresh future and the retained part of the past. Write $a_1,a_2$ for the probabilities of surviving, in order of original rank. The target comparison is
$$
                         a_2/a_1\ \le\ 3/4
$$
in a logarithmic average specified below. At a fixed intensity the ratio $3/4$ would give odds of $4:3$ favoring the first finalist among successful fair choices between the two. Equality in the averaged bound would suffice. The proof uses the loss from deleting off-center disks to get strictness.

There are two steps. The first is an exact differentiation formula for the first two ranks. The second compares the rank probabilities to true minimizing locations, even after deleting observations separately for every candidate. A local change of the **future** gives both directions of this comparison.

## 1. The experiment

Work in a normalized law $D\in\mathcal R$. Write
$$
 q(h)=\sqrt{\mathbb E (D_{0,h}(0,0)-\mathbb E D_{0,h}(0,0))^2},
 \quad w(h)=\sqrt{h q(h)},\qquad a_*(w(h))=q(h).
$$
Use any hit of a width, with $q(1)=1$. By the supplied uniform power bounds, for $0<u\le h$,
$$
 c(h/u)^\sigma\le q(h)/q(u)\le C(h/u)^\rho,
 \qquad 0<\sigma\le\rho<1/3 .
$$
Thus the choice of hit costs a bounded factor. Write $P(v)$ for the probability of distance at most $v$ between two unit midpoint winners with common past and independent futures. We use the supplied law
$$
              P(v)\asymp v^2/a_*(v)^3.                         \tag{1}
$$
This comparison also holds with a cut in a fixed compact subinterval of the trip, by the interior-cut input in Track 260, §1.1. Same-square probabilities at mesh $v$ are comparable. Indeed a pair at distance at most $v$ lies in neighboring squares, and $2ab\le a^2+b^2$ bounds the sum over neighbors. Subdivision gives the reverse comparison and also $P(V)\le C(V/v)^2 P(v)$ for $V\ge v$. Localization gives $P(v)\ge c v^2$ for $v\le1$.

Let
$$
 A(x)=D_{-1,0}(0,x),\qquad B(x)=D_{0,1}(x,0),\qquad F=A+B .
$$
The two arms are independent. Write $Y$ for the minimizer and $\mu$ for its law given $A$.

Fix $9/10<\beta<\gamma<1$, $r=2^{-n}$, $W=r^\beta$, and $T=r^{-2}$. Choose a unit vector $e$ and $0<\xi<1/20$. Use the side-$r$ grid. For each square $R$ with center $z_R$ delete from the incoming price
$$
 U_R=\bigcup_{j:\ r^\gamma\le w_j\le W}
           B(z_R+w_j e,\xi w_j),\qquad s_j=8^{-j},\quad w_j=w(s_j),\quad j\ge1 .
$$
Here and below $B(z,v)$ denotes a ball when there are two arguments. Take
$h=\max\{s_j:w_j\le W,\ j\ge1\}$. Then $w(h)\asymp W$ by the bounded ratios of consecutive widths. For large $n$ we have $h<1/4$. The observations $\mathcal O_x$ for $x\in R$ consist of

* all pair differences of $A$ on $U_R^c$,
* the earlier price $A_{-h}(z)=D_{-1,-h}(0,z)$ for all $z$.

These data are allowed by Track 260, Theorem 1. Its changes occur strictly between $-h$ and zero since their depths are at most $2\tau s_j$ with $2\tau<1$. The earlier price is measurable from the time exterior. The same holds for any sublist of these changes. We use a countable dense encoding of each continuous price.

For $1\le t\le T$ do the following.

1. With $A,B$ as above, rank an independent homogeneous Poisson process of intensity $t$ per unit area by increasing $F$. Call the first two locations $X_1,X_2$.
2. For $i=1,2$ use $x=X_i$. Draw another incoming price from the **fixed-square** conditional law given $\mathcal O_x$. Use a fresh independent future and an independent Poisson cloud of the same intensity. Count a success if the candidate $x$ beats every point of this new cloud.

Let $a_i(t)$ be the unconditional success probabilities, suppressing $D,n,\beta,\gamma$. The second draw uses the kernel for the deterministic square containing the candidate. It receives no information that the site was selected beyond the specified observations. This distinction matters because selection biases the hidden price.

## 2. A rank identity

For a deterministic site let
$$
 U(x)=|\{y:F(y)<F(x)\}|,\qquad
 f_t(x)=\mathbb E_B e^{-t U(x)},\quad
 g_t(x)=\mathbb E[f_t(x)\mid\mathcal O_x],\qquad
 Z(t)=\int_{\mathbb R^2}\mathbb E g_t(x)^2\,dx .
$$
Vertical bars about a set mean area. The observations stay fixed when $t$ varies.

**Proposition 1.** Put $L(t)=t^{3/2}Z(t)$. Then $c\le L(1)\le1$ uniformly and
$$
 a_1(t)=tZ(t),\qquad a_2(t)=-\tfrac12t^2 Z'(t),\qquad
 \frac1{\log T}\int_1^T\frac{a_2(t)}{a_1(t)}\,\frac{dt}{t}
 =\frac34-\frac{\log(L(T)/L(1))}{2\log T}.                 \tag{2}
$$

*Proof.* Coercivity follows from the uniform kinetic correction estimate of *Midpoints*, §2. Almost surely every level has area zero. In fact $F(x)-|x|^2$ is stationary by the affine shift symmetry separately on each arm. For fixed $v\ne0$ the difference $F(x+v)-F(x)$ has the law of a fixed random variable plus $2x\cdot v+|v|^2$. Its probability of vanishing is zero for almost every $x$ since the variable has at most countably many atoms. Integrate first in $x$ and then in $v$. A positive-area level in any bounded box would give a positive four-dimensional measure of equal pairs. Thus the continuous sublevel volume maps area to Lebesgue measure on $[0,\infty)$ under $x\mapsto U(x)$. Indeed the volume starts at zero, is continuous, tends to infinity and is strictly increasing above the minimum by continuity and connectedness. In particular
$$
                \int e^{-tU(x)}\,dx=1/t.                        \tag{3}
$$

Given $F$, the densities of $X_1,X_2$ are $t e^{-tU(x)}$ and $t^2 U(x)e^{-tU(x)}$. These follow by inserting one point at $x$ and asking for zero or one points of lower cost. Equivalently, on a bounded box condition on the Poisson count, sum over the possible labels of the inserted point and then exhaust the plane. The conditional probability of a fresh win at $x$ is $g_t(x)$. Multiplication and integration give the two identities, using $g_t'=-\mathbb E[U e^{-tU}\mid\mathcal O_x]$. Differentiation is legitimate on compact positive intensity intervals by $u e^{-tu}\le C t^{-1}e^{-tu/2}$ and (3). Taking the logarithmic derivative proves (2).

The upper bound at one follows from (3). For the lower bound the mean density $\mathbb E g_1$ has mass one in total, and at least half in a fixed disk. To see the latter, the kinetic estimate gives a variable $K\ge1$ of uniform stretched exponential tail such that $U(x)\ge c|x|^2$ for $|x|\ge K$. Indeed then all sites within $|x|/2$ of the origin have lower cost by quadratic growth and a polylogarithmic bound on the corrections. Use (3) on the event $K$ exceeds the disk radius and integrate the Gaussian tail otherwise. Cauchy–Schwarz on the disk proves the claim. $\square$

There is also a pooled probability interpretation of the constant. Take $\sqrt t$ uniform on $[1,\sqrt T]$, tag one finalist by a fair coin, and let $E$ be its success event and $J$ its rank. Then
$$
 7\mathbb P(J=1,E)-4\mathbb P(E)
             =\frac{L(T)-L(1)}{2(\sqrt T-1)} .
$$
Indeed the left side integrates $(3a_1-4a_2)/2$ against $dt/(2\sqrt t(\sqrt T-1))$, and $(3a_1-4a_2)/\sqrt t=2L'(t)$. Thus the conditional first-place probability crosses $4/7$ exactly when $L(T)$ crosses $L(1)$. Equation (2) retains the size of the gain on the logarithmic scale.

The factor $3/4$ comes from the two-dimensional sampling area $r^2$ and the desired collision power $r$. In transverse dimension $d$ the same differentiation would put the threshold for collision dimension $d/2$ at $3/4$ as well. A strict gain requires another input.

## 3. Comparing ranks with true winners

For $v>0$ put $m_v(x)=\mu(B(x,v))$. In the next result $x$ is deterministic. The errors are functions of the incoming arm.

**Proposition 2.** Fix $0<\delta<1/10$, $s=r^{1+\delta}$, $V=r^{1-\delta}$. Given $M,b>0$, for $|x|\le n^b$ there are errors $0\le e_\pm(x)\le1$ with $\mathbb E e_\pm(x)\le C r^M$ such that
$$
 m_s(x)\le C n f_T(x)+e_-(x),\qquad
 f_T(x)\le C n m_V(x)+e_+(x).                               \tag{4}
$$
The result persists under conditional expectation on any observations of the past, including ones depending on $x$.

*Proof.* We give the details because a small volume of better sites alone gives no deterministic bound on the distance to the true minimum.

Use two lists of indices with widths in
$$
 [r^{1+3\delta/4},r^{1+\delta/2}]
 \quad\text{and}\quad
 [r^{1-\delta/2},r^{1-3\delta/4}],                           \tag{5}
$$
respectively. Both have between $c_\delta n$ and $C_\delta n$ entries by the power bounds. For example between the last crossing of the upper width and the first subsequent crossing of the lower one, each log step has bounded size. All indices are $O(n)$.

Here are the exact local inputs from Track 260, Lemmas 4 and 6 and §2.2. In units $s_j,w_j,q_j=q(s_j)$ centered at $x$, take the regularity test (12) of that paper on the two arms. Outside probability $O(r^{M+2})$ all but a quarter of each list are regular, with a fixed sufficiently large regularity constant. The proof of Lemma 4 counts spoiled indices in an interval of length $O(n)$, so applies to both lists, including indices finer than $r$. At a regular index, increments on the unit disk have a uniform positive Hölder exponent and bounded Hölder norm in those units.

At every index make a separate coupling of the original future to a changed future $B^{(j)}$ using only the slab of depths $[\tau s_j,2\tau s_j]$ and auxiliary randomness there. Each output separately has law dominated by $C_\tau$ times the future law and is independent of the past. At regular indices, on success,
$$
 B^{(j)}(x)\le B(x)-q_j/2,\qquad
 B^{(j)}=B\quad\text{outside }B(x,w_j/20).                    \tag{6}
$$
This is the unit discount of Lemma 6 with the short trip centered at the origin of the local coordinates. To see the recentering explicitly, in its proof the restored near-optimal path from $u$ reaching the change ball satisfies $|u|\le H l+C\sqrt{2\tau}(1+|u|)$ in place of the bound for $|u-e|$. Here $v=q(\tau s_j)/q_j$, $H=1/v$, $l=\sqrt{\tau v}$, so $Hl\to0$. This confines any strict change to the stated ball. The comparison from the center reconnects the old optimizer at depth $\sqrt\tau$ and loses $O(\sqrt\tau)+o(1)$ against the unit discount, as in that lemma. Its success test is on the changed slab alone and has failure probability tending uniformly to zero as $\tau\downarrow0$. The slabs are disjoint. Make the couplings independently on them, always testing one change against the original future. The binomial bound, with $\tau$ sufficiently small, makes the chance of more than a quarter failures in either list at most $O(r^{M+2})$. No conditioning on regularity is used in this bound.

If $Y\in B(x,s)$, at a regular index of the first list $F(x)-F(Y)=o(q_j)$ by the Hölder estimate and $s/w_j\to0$. With (6), the changed objective at $x$ beats every point outside $B(x,w_j/20)$. Its better-site area is at most $\pi w_j^2/400=o(1/T)$. Its exponential rank weight is at least $1/2$. Integrate over the future and couplings with $A$ fixed, bounding the probability of the exceptional event by its conditional probability. The sum of the changed weights has conditional expectation at most $C_\tau$ times the list length times $f_T(x)$. This proves the first bound of (4).

For the second bound we use a high-probability modulus around the global winner. Take $l_0=r^{1-\delta/4}$ and a hit $w(u)=l_0$. With failure $O(r^{M+2})$,
$$
               \sup_{|z-Y|\le l_0}(F(z)-F(Y))\le n^C q(u).
$$
Indeed localization puts $Y$ in a polynomial window in $n$. The simultaneous geodesic motion and correction bounds of *Midpoints*, §2, with large parameter $1/r$, give displacement at most $n^C w(u)$ at depth $u$ on both arms of the optimizer and corrections bounded by $n^C q(u)$ on the connectors. Connect $z$ to the same two positions instead of $Y$. The increase of each kinetic term is at most $n^C w(u)^2/u=n^C q(u)$. These simultaneous bounds apply to the random optimizer.

On the second list $n^C q(u)=o(q_j)$ uniformly by the power bounds. If $U(x)\le (M+2)\log(1/r)/T$, the displayed modulus implies $F(x)-F(Y)\le n^C q(u)$, since the alternative would put the whole $l_0$-disk below $F(x)$ and $T l_0^2\gg n$. Hence a successful regular change on this list forces the new true winner into $B(x,V)$. For larger ranks the weight is at most $r^{M+2}$. Integrate as before, now summing the changed winner indicators. Absorb the exceptional probabilities and the negligible weight into the errors, truncating them at one. This proves (4). Conditional expectation preserves both inequalities. $\square$

## 4. The gain and the cost of deleting observations

**Theorem 3.** For the observations in §1 there is $c_0=c_0(\beta,\gamma,\xi)>0$ such that for every $\eta>0$ and all large $n$,
$$
 c_\eta r^\eta (r/W)^2 P(W)
       \ \le\ a_1(T)\ \le\ C r^{c_0} P(r).                  \tag{7}
$$
With the whole past observed the corresponding probability $a_1^{\rm full}(T)$ satisfies
$$
 c_\eta r^\eta P(r)\le a_1^{\rm full}(T)
                       \le C_\eta r^{-\eta}P(r).             \tag{8}
$$

*Proof.* All spatial integrals can be restricted to $|x|\le n^b$ at error $O(r^M)$ for arbitrary fixed $M$, choosing $b$ large. For the rank integral use $g_T^2\le g_T$, (3) and the tail argument of Proposition 1. For the ball probabilities use the winner tail and $\int m_v(x)\,dx=\pi v^2$. Polynomial factors in $n$ or $1/r$ can be absorbed by starting with larger $M$.

First observe
$$
                \int\mathbb E m_v(x)^2\,dx\asymp v^2 P(v).
$$
The integral weights two independent conditional winners by the intersection area of their $v$-disks. This area is at least $c v^2$ for separation at most $v$ and vanishes beyond $2v$. Thus (4), squaring, integrating and multiplying by $T$, gives (8) by $P(V)\le C(V/r)^2P(r)$ and $P(s)\ge c(s/r)^2P(r)$. The losses are at most $C n^2 r^{-4\delta}$ in either direction, and $\delta$ is arbitrary.

For the upper bound in (7) take fixed $\beta<\beta'<\gamma'<\gamma$. Let $m=\lfloor(1-\delta)n\rfloor$ and $v=2^{-m}\asymp V$. If $\delta$ is sufficiently small, the deletion window $[v^{\gamma'},v^{\beta'}]$ is contained in $[r^\gamma,r^\beta]$. On each side-$v$ grid square $Q$ use a concentric square $Q^*$ of side $4v$ containing $B(x,V)$ for all $x\in Q$. The center of $Q^*$ is within $O(v)=o(v^{\gamma'})$ of the actual deletion center $z_R$. Apply the per-test estimate of Track 260, Theorem 1, to $Q^*$ at resolution $v$ with the subwindow and that deletion center. Its observations include $\mathcal O_x$. The projection inequality in $L^2$ therefore gives
$$
 \mathbb E\big(\mathbb E[m_V(x)\mid\mathcal O_x]\big)^2
 \le C 2^{-c m}\mathbb E\mu(Q^*)^2+C_K e^{-K m}.             \tag{9}
$$
Here $c>0$ can be fixed independently of sufficiently small $\delta$ since the primed window and the absolute error rate $K$ are fixed. The enlarged squares have bounded overlap and diameter $O(v)$, so $\sum_Q\mathbb E\mu(Q^*)^2\le C P(v)$. Integrate (9) using (4) and $a_1(T)=T Z(T)$. The result is
$$
 a_1(T)\le C n^2 r^{-4\delta}2^{-c m} P(r)+O(r^M).
$$
Fix $K$ large first, then $\delta$ so that $4\delta<c(1-\delta)$. This proves the upper bound.

For the lower bound let $\mathcal H$ be the earlier price information alone. It is common to all candidates. By projection and (4),
$$
 Z(T)\ge c n^{-2}\int\mathbb E\big(\mathbb E[m_s(x)\mid\mathcal H]\big)^2\,dx
                       -O(r^M).                             \tag{10}
$$
Generate two trips sharing the past up to $-h$ and independent thereafter. Given the earlier price, the two positions at zero have independent law $\nu$. Indeed the entire later optimization uses the past only through this price. Write $Y_i^-$ and $Y_i$ for their positions at $-h$ and at zero. By (1) at the earlier cut, $\mathbb P(|Y_1^--Y_2^-|\le W)\ge c P(W)$. By the simultaneous motion bound of *Midpoints*, §2, each $|Y_i-Y_i^-|$ is at most $n^C W$ with failure $O(r^M)$. Consequently
$$
                    \mathbb P(|Y_1-Y_2|\le C n^C W)\ge c'P(W).
$$
Apply the grid subdivision inequality to the conditional measure $\nu$ and then average. The chance of distance at most $s$ is at least $c n^{-C}(s/W)^2 P(W)$. Since $\mathbb E[m_s(x)\mid\mathcal H]=\nu(B(x,s))$, the disk intersection argument bounds the integral in (10) below by $c n^{-C}s^2(s/W)^2 P(W)$. Multiply by $T$ and take $4\delta<\eta$. The lower bound in (7) follows. $\square$


## 5. The single missing inequality

Define
$$
 \mathcal B_n(D;\beta,\gamma)
  =\frac1{\log T}\int_1^T
           \frac{a_1(t)-a_2(t)}{a_1(t)}\,\frac{dt}{t}.
$$
The denominator is positive by (3). Use a superscript “full” for the same experiment retaining the entire incoming price. Write $d_n=-\log P(r)/\log(1/r)$. Equations (2), (7) and (8) prove
$$
 \begin{split}
 \mathcal B_n^{\rm full}
       &=\frac{2-d_n}{4}+o(1),\\
 \frac{c_0}{4}-o(1)
       &\le \mathcal B_n^{\rm full}-\mathcal B_n
       \le \frac{2(1-\beta)}4
              -\frac{\log(P(W)/P(r))}{4\log(1/r)}+o(1).
 \end{split}                                                \tag{11}
$$
Indeed $L(T)=a_1(T)/r$ and $\mathcal B_n=1/4+\log(L(T)/L(1))/(4\log(1/r))$. The arbitrary power losses in (7) and (8) contribute $o(1)$ after taking logarithms and dividing by $\log(1/r)$. Thus deleting even a narrow family of off-center disks strictly reduces the first finalist's average advantage.

Here is the remaining estimate, with $e,\xi$ fixed in advance.
$$
 \boxed{\quad
 \text{For every }D\in\mathcal R\text{ there exist }9/10<\beta<\gamma<1
 \quad\text{such that}\quad
 \limsup_{n\to\infty}\mathcal B_n(D;\beta,\gamma)\ \ge\ \frac14 .
 \quad}                                                     \tag{12}
$$

**Theorem 4.** Inequality (12) implies the requested strict lower bound. It is equivalent to the uniform continuum conclusion $P(v)\ge c v^{1-\varepsilon}$ for some $\varepsilon>0$ over $\mathcal R$.

*Proof.* Suppose (12) holds. For each law (11) gives $\liminf_n d_n\le 1-c_0$, allowing $c_0$ to depend on its window. We give the compactness step to avoid assuming uniformity of that gain.

Write $a(N)$ for the original axial standard deviation and consider the lower **ratio** index, the supremum of $k$ such that $a(N)/a(m)\ge c_k(N/m)^k$ for all large integers $N\ge m$. This is unchanged by allowing real distances since the bounded density gives $|a(x)-a(\lfloor x\rfloor)|\le C$ and $a(x)$ grows at least as a positive power. If it is at most $1/5$, take $k_l=1/5+1/l$ and integers $N_l\ge m_l\ge l$ with
$$
 a(N_l)/N_l^{k_l}\le l^{-1}a(m_l)/m_l^{k_l}.
$$
Minimize $a(u)/u^{k_l}$ at an integer $u_l$ in this interval. Bounded-ratio comparability of axial deviations from *Pulses* gives $u_l/m_l\to\infty$. Along a convergent subsequence in the units of $u_l$, for each fixed $0<h<1$ the minimum property gives
$$
          q(h)=\lim_l a(\lfloor h u_l\rfloor)/a(u_l)\ge h^{1/5}.
$$
Here we used the supplied local convergence and uniform moment bounds, also valid at the rounded times. Hence $q(h)^6\ge hq(h)=w(h)^2$. By (1) this law has $P(v)\le C v$ for all small $v$, contradicting (11)–(12).

We therefore have a ratio bound with some $k>1/5$. Passing that bound to every normalized law gives $q(h)\le C h^k$ for $0<h<1$. Solving $w(h)^2=hq(h)$ gives $a_*(v)\le C' v^{2k/(1+k)}$, so (1) gives $P(v)\ge c v^{2-6k/(1+k)}$ uniformly. The exponent is strictly below one. Fixing a large $m$ in the ratio bound gives $\mathbb E(T(0,Ne_1)-\mathbb E T(0,Ne_1))^2\ge c N^{2k}$ and in particular the requested liminf statement.

Conversely, if $P(v)\ge c v^{1-\varepsilon}$ uniformly, (7) yields $L(T)\ge c_\eta r^{\eta+1-\beta(1+\varepsilon)}$. Choose $\beta$ close enough to one, then $\gamma>\beta$ and $\eta>0$ small enough to make this exponent negative. Formula (2) gives even $\liminf_n\mathcal B_n>1/4$. This proves the equivalence. The proof uses the ratio index to derive the liminf conclusion and needs no identification of these two indices. $\square$

### What has to survive selection

The integrand in (12) is a signed two-site comparison. Set $p_x=e^{-tU(x)}$, $S_{xy}=1$ if $F(x)<F(y)$ and $-1$ otherwise. Then
$$
 a_1-a_2=\frac{t^2}{2}\iint
    \mathbb E\big[\min(p_x,p_y)\,S_{xy}\,(g_t(x)-g_t(y))\big]\,dx\,dy .
$$
Indeed the unordered pair is selected when both points occur and no other point beats the worse one. Its density on ordered pairs counted with weight $1/2$ is $t^2\min(p_x,p_y)/2$ by the same Poisson calculation as in Proposition 1. The sign is decided by comparing just $A(x)-A(y)$ with $B(y)-B(x)$.

For calibration take two fixed sites at equal distance from zero and compare only these sites in each trial with the full incoming arm. The incoming difference is symmetric by reflection and the outgoing difference has the same law by time reversal. Atomlessness follows from the bend estimate of *Midpoints*, §5. For two distinct fixed sites take a sufficiently short deterministic slab near the cut and two disjoint closed disks around the sites. With probability tending to one as the slab approaches the cut, both optimizers stay within the concentric disks of half the radii there, by continuity. The boundary margins then exceed one in short-slab units. Compute the costs with these confinements and condition on the time exterior and the data in the second disk. The first confined value on the regular bend event has probability at most $C_m |I|$ in any interval $I$ in slab units, by the bend discount bound, since the endpoint prices are fixed. Here the grid parameter $m$ can be sent to infinity at fixed slab to eliminate bend failure, using the simultaneous bend estimate on bounded endpoints. The two disks have positive separation. Taking $|I|\downarrow0$, then $m\to\infty$, then the slab toward the cut excludes any fixed difference atom.

Thus the conditional chance that the first site wins is uniform on $[0,1]$ by the probability integral transform. The probability of repeating the winner is $\int_0^1(u^2+(1-u)^2)\,du=2/3$, and the probability of choosing the loser is $1/3$. The relative advantage in (12) is $1/2$ in this binary comparison. The required $1/4$ is half that value. In the actual experiment the factor $\min(p_x,p_y)$ weights the comparison and $g_t$ tests against a whole new cloud. I have no bound showing that half the advantage survives these changes and the deleted observations.

The dimensional checks concern different steps. In a cylindrical projection, two sums minimized over a hidden coordinate need not compare by a single incoming difference. In particular (6) at one fixed lift need not lower the price of the projected candidate. The strict loss used in (9) is precisely the scalar cut input of Track 260. In one transverse dimension the sampling scale is $T=r^{-1}$. With a collision law $P(r)\asymp r^{1/2}$, a rank comparison of the form (8) in those units would give $\log L(T)=o(\log T)$ under full observation. Hence (2) would put the advantage at the threshold. Any power loss under deletion would put it strictly below. The bare binary calculation cannot justify (12) there or in the plane.
