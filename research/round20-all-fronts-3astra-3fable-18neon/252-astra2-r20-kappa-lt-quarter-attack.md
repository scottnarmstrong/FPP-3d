# Track 252 · An explicit gap below one third and the tail of the conditional winner measure

Round 20 · Three-dimensional first-passage percolation

**Research manuscript.** The proofs below are paper arguments relative to the supplied foundation manuscripts. They have not been independently refereed or formally verified. The explicit estimate comes from making the planar exchange argument of *Braids* effective. It does not require the proposed Fisher information estimates. The last part relates the estimate to Track 223 and treats the effect of differentiating at a rare cell.

## 1. Statement

Use the smooth Gaussian length metric of *Pulses* A in $\mathbb R\times\mathbb R^2$, with time constant one. The density is a positive bounded function, bounded away from zero, of white noise convolved with a smooth nonnegative radial kernel of positive integral supported in the unit ball. The response is twice continuously differentiable with bounded first two derivatives and first derivative of one strict sign. Write $a(n)$ for the standard deviation of the axial passage time of length $n$ and
$$
 \kappa_+=\inf\{b:\ a(N)/a(n)\le C_b(N/n)^b\quad(N\ge n\gg1)\}.
$$
Define the following integers by ordinary finite recursion,
$$
 T_0=2^{2^{20000}},\qquad T_{i+1}=2^{T_i}.
$$

**Theorem 1.** Subject to the directed-limit inputs specified in §2,
$$
 \boxed{\displaystyle \kappa_+<\frac13-\frac1{T_{100}}.}                 \tag{1}
$$
In particular the right side is a single specified rational number for the entire model class. The starting distance and multiplicative constant in the growth bound can depend on the model.

The size of this improvement on the stated numerical endpoint is minute. *Pulses* already proves the existence of an absolute gap. I do not have a comparison between the number $1/T_{100}$ and the best gap implicit in that proof. I obtain neither $2/7$ nor $1/4$.

Here is the consequence for the experiment in the question. Use standard deviation units in this paragraph. At the middle of a point trip of duration two keep its left column, or keep the zero-slope stationary price and attach an independent unit point column. Write $\mu$ for the conditional distribution of the minimizer given the retained price. Let $\mathcal D_l$ be the half-open squares of side $2^{-l}$, sample $Y$ from $\mu$, and put
$$
 I_l=-l^{-1}\log_2\mu(Q_l(Y)),\quad
 P_l=\mathbb E\sum_{Q\in\mathcal D_l}\mu(Q)^2,\quad
 d(k)=\frac{2-4k}{1+k}.
$$

**Corollary 2.** With $b=1/3-1/T_{100}$, uniformly over the normalized limits of the fixed model,
$$
 P_l\le C\,2^{-l d(b)},\qquad
 \mathbb P(I_l\le u)\le C\,2^{-l(d(b)-u)}\quad (u\ge0),\qquad
 d(b)>\frac12+\frac{3}{T_{100}}.                                      \tag{2}
$$
The second bound is of the form of Track 223 (83) at the one-third endpoint. It applies to all the heavy cells together. Its slope alone would give a logarithmic loss if integrated back to estimate $P_l$.

**Proof given Theorem 1.** Use Track 177 Theorem 10.1 as in Track 223 (2). For $r=2^{-l}$ and $r^2=tq(t)$, with $q$ the axial standard deviation in the limit, $P_l\asymp r^2/q(t)^3$. The index bound transferred to limits gives $q(t)\ge c t^b$ for $0<t\le1$, hence $q(t)\ge c' r^{2b/(1+b)}$. Apply Markov to $2^{-l I_l}$ of mean $P_l$. Finally $-d'(k)=6/(1+k)^2$. $\square$

Following Track 223, say that a normalized limit is at **$k$-contact** if $q(2^{-j})\le2^{-jk}$ for all $j\ge1$. Here and in §14 take $1/4\le k<1/3$. Its compactness argument in §1 gives such a law if $\kappa_+\ge k$. In fact, otherwise the continuous log ratios $\log(2^k q(1/2))$ under repeated changes of units by $1/2$ have some positive partial sum at each law. A finite subcover bounds the waiting time and gives a uniform positive gain. Iteration with the bounded last remainder contradicts the upper extremizer. At contact the short-time power comparisons give $q(t)\le C t^k$ for $0<t\le1$. The same collision formula now gives $P_l\ge c 2^{-l d(k)}$. The values at the two stronger endpoints are $d(2/7)=2/3$ and $d(1/4)=4/5$.

**A second result on the obstruction at contact.** Theorems 17 and 21 concern the stationary experiment. In a square sampled with weight $\mu(Q)^2$, the logarithm of the mass loss to each child has bounded moments of every finite order, uniformly in the level. Raising a smooth plateau over that square at the natural height scale gives a conditional mass function with Lipschitz constant $D_Q$. We obtain $\sum_Q\mathbb E D_Q^2\le C P_l$. In particular the collision density has bounded relative Fisher information in this direction. The estimate uses the selected path in both the numerator and denominator of a local probability comparison. Section 14 explains the obstacle to using it across many consecutive scales.

### The route to (1)

The central variable in *Braids* is a signed derivative at two competing entrances. At time mesh $h$ the maximum mass of one site costs, up to logarithms, $R(h)^{3/2}/\sqrt h$, with $R$ an envelope of the **uncentered exponential norm**. A count using a very short fast crossing costs $h^{-o(1)}$ in the sense that any fixed small power loss is possible. The essential quantitative problem is the probability of missing a change that exchanges the entrances. It is here that two transverse dimensions enter. We bound that probability in the weighted count, with an explicit positive power.

The following distinction saves a substantial number of estimates. A constant multiplying $h^\delta$ can be left unspecified, even if it depends on an auxiliary loss parameter. The fraction of available scales, the success probability of an exchange and the spacing between trials all enter $\delta$ and must be specified. The proof gives bounds on these three quantities without using a rate of convergence to a limiting law. The proof also gives an explicit cost for the failure of stability at too many scales under the weighted count.

| Steps | Output used later |
|---|---|
| §§2–4 | Controlled units, negative tail, pins and a density of scales |
| §§5–6 | Effective separation and stability, uniform over prices |
| §§7–8 | Signed sites, their mass, and conditional stability along nested cylinders |
| §§9–10 | Two calibrated connections and exact matching of incoming profiles |
| §11 | An exchange with a specified power saving and proof of (1) |
| §§12–14 | Collision tails, the score under tilting, and the limitations of these estimates |

## 2. Inputs and choice of law

Use *Pulses* A–B, including its upper extremizer, and the directed field properties in *Braids* §§2–3 and *Pulses*, “Closing the collection of limit laws”. We use the following inputs.

* The continuous directed cost $D_{u,v}(x,y)$ composes by minimization, with attained minima and additive action on continuous paths. Write $K_s(x,y)=|x-y|^2/(2s)$ and $S=D-K$. The correction is invariant in law under common affine changes of frame. We use stationarity, independent disjoint time layers, spatial independence of action data on closed sets at positive distance, association and both disjoint-occurrence inequalities of *Braids* Lemma 3.3. We use the exterior data, conditional renewal, restoration of paths and local lowering of *Braids* §3. These operations have exact probability constants. In particular lowering on a confined decreasing crossing of probability $p$ has output density at most $1/p$ and preserves avoided actions.
* We use the initial qualitative modulus on bounded windows, compactness of action sublevels, the finite moments of the cost and its nonnegative mean. We need the cutting inequality with exponent **one**. In the units of any deterministic dilation let $Y_j$ be the minimum cost of duration $s$ from square zero to square $j$ on any equal square grid. Then
$$
                 1\le\sum_{j\in\mathbb Z^2}\mathbb E e^{-\lambda Y_j}
                    \quad(\lambda>0).                               \tag{3}
$$
Indeed, the $k$th power of the sum bounds $\mathbb E e^{-\lambda D_{0,ks}(0,0)}$ from above by composition, stationarity and time independence. The axial mean is $o(k)$ by *Pulses* B, so Jensen and $k$th roots give (3). No constant from the microscopic dependence range enters this step.
* We use the signed derivative identity and localization from *Braids* §6, including the transfer rule at a window. We give their precise use in §7. For the deterministic comparison and counting arguments of §§7–11 of *Braids* we give the estimates and parameter choices below. The qualitative bound already in *Pulses* is used to get the law and power regularity. Its unspecified gap never enters the numerical calculation.

For clarity about membership in the class in *Pulses*, every ordinary limit used here is a fixed dilation of a record limit after a further subsequence. Indeed choose a microscopic record exponent smaller than one fourth the lower power in *Pulses* A. At distance $n$ take a maximizing distance $m\le n$ for the microscopic exponential norm divided by that power of distance. The lower growth bound and comparability to the standard deviation imply $m\ge c n$ eventually. Bounded $m$ are excluded by positive power growth. The ratios of the two time units and of the two cost units are bounded above and below, so pass to convergent ratios. The corresponding change in space units is the square root of the product. This justifies using the directed disjoint-path comparisons in these limits, independently of any failure of a fixed-distance microscopic upper estimate.

From here through §11 use
$$
 Q(t)=\|D_{0,t}(0,0)\|_{\psi_1},\qquad
 \|X\|_{\psi_1}=\inf\{c>0:\mathbb E e^{|X|/c}\le2\}.
$$
Suppose $\kappa_+\ge b$ and take the upper extremizer, so $Q(t)=t^{\kappa_++o(1)}$ as $t\downarrow0$. One may first put it in units with $Q(1)=1$ and $Q(v)\le v^\chi$ for $0<v\le1$, where $\chi=1/3-2/T_{100}$. Maximize $Q(t)t^{-\chi}$ on $(0,1]$ and use the maximizing time, its cost norm and the square root of their product. Continuity and the strict inequality $\chi<\kappa_+$ justify this choice. We keep the short-time exponent after the change. All estimates from now on apply to this one law. In particular $3/10\le\chi<1/3$.

For $1/100\le d\le1/5$ define
$$
 R_d(t)=\max_{0<v\le t}(t/v)^d Q(v),\qquad w_d(t)=\sqrt{tR_d(t)}.
$$
Call $t$ a record for $d$ if $R_d(t)=Q(t)$. A maximizing $v$ is a record. In units $t,R_d(t),w_d(t)$ for time, cost and space respectively, the short point norm is at most $s^d$ for $s\le1$. At a record its value at one is exactly one. Unless specified, $d=1/5$ and the subscript is omitted. In particular
$$
                         R(h)\le h^\chi\quad(0<h\le1).               \tag{4}
$$

**Numerical convention.** All estimates with a $T_i$ are inequalities, with no asymptotic dependence on the model. Logarithms without a subscript are natural. We use $x^{10^{30}}<2^{x^{1/10^{20}}}$ for $x\ge T_0$, obtained by taking logarithms. We use the much looser next level of the recursion whenever convenient. Integer meshes may be rounded up and lengths rounded down to the next dyadic length where stated. Constants denoted by $C$ in asymptotic estimates in $h=2^{-n}$ need not be effective. They do not enter a choice of a fixed power of $h$.

## 3. From point norms to a quantitative fast trip

### Lemma 3. Local estimates

In any of the units with short point norm at most $s^d$ the following estimates hold.

1. For a fixed duration $s\le64$ and a pair of squares of side $s^{(1+d)/2}$ let $V$ be the supremum of $|S|/s^d$ on the pair. For $\lambda\ge1$ and integer $k\ge (10^{16}\lambda)^{100}$,
$$
                    \mathbb E e^{\lambda V}\le e^{k^3}.              \tag{5}
$$
In particular $\|V\|_{\psi_1}\le10^{5000}$.
2. On any fixed interval of length at most 64, in coordinates centered at any deterministic spatial origin, there is a coefficient $Z\ge1$ with
$$
 \mathbb P(Z>x)\le e^{-x^{1/4}}\quad(x\ge T_0),\qquad
 |S_{a,a+s}(x,y)|\le Z s^d(1+|\log s|+\log(2+|x|+|y|)).             \tag{6}
$$
For endpoints of norm at most $B$, durations at least $\delta\le1$ and changes of all arguments of size at most $u\le1$, the change in $D$ or $S$ is at most
$$
        10^{100}(1+Z+B+\delta^{-1})^{100}u^{1/1000}.                 \tag{7}
$$

**Proof.** Here are details of the constants in the cell argument of *Braids* §4. By affine invariance center both squares at zero. For $s\le1/2$ use fixed axial chords shortened at both ends by $s/16$ for an upper bound and extended by that amount for a lower bound. Connect the centers to a variable position by nested dyadic subcube centers, with times remaining $2^{-j}s/16$ at generation $j\ge0$. Use either time orientation. At generation $j$ the jump is at most $2s^{(1+d)/2}2^{-j}$ and the time step is $s2^{-j}/32$. The kinetic sum per end is at most $128s^d$. For at most $4^{j+1}$ errors of point norm at most $s^d2^{-jd}$ the maximum has norm at most $10(j+1)s^d2^{-jd}$ by the exponential moment and Jensen. The last short connection tends to zero by the initial qualitative modulus and the displacement bound. Adding the two comparisons and the fixed chords gives $\|V\|_{\psi_1}\le10^{12}$, using $\sum_{j\ge0}(j+1)2^{-jd}<10^5$.

For general $s$ split into $k$ pieces of duration $l=s/k$, in the common centered frame. Label the cells of side $l^{(1+d)/2}$ by $\mathbb Z^2$. The lower bound on each piece divided by $l^d$ is
$$
        |i-j|^2/4-4-V_{ij}
$$
with $\|V_{ij}\|_{\psi_1}\le10^{12}$. At $\theta=\lambda k^{-d}\le10^{-16}$ the exponential of the negative cost is bounded in expectation by $3e^{-\theta|i-j|^2/4}$. The row sum is at most $10^4/\theta$. Sum over all lists starting in the initial square (at most $25k^2$ choices there), using time independence, and allow $2\lambda$ in the exponent for the full kinetic term. For the upper tail use the row through zero differing only on the two end pieces, summing over at most $(25k^2)^2$ end choices. The two end kinetics together cost at most $4k s^d$. These bounds sum to less than $e^{k^3}$. Taking $k=10^{1600}$ at $\lambda=1$ gives the asserted norm bound by Jensen.

For (6) cover the interval by one of length 64 and use consecutive dyadic steps of sizes $s=64\cdot2^{-j}$. On each pair of cells $i,i'$ the bound
$$
 V\le 10^{5002} L(1+j+\log(2+|i|+|i'|))
$$
holds simultaneously except with probability at most $e^{-L}$ for $L\ge2$, by the union bound. Convert the cell labels to positions and use the maximal dyadic decomposition of a dyadic-endpoint interval, with at most two steps of each size. If $E$ is the kinetic excess of a list over its chord, all positions are within $\sqrt{2s E}$ of that chord for total duration $s$. Thus the summed errors are bounded by
$$
 10^{5020} L s^d(1+|\log s|+\log(2+|x|+|y|)+\log(2+E)).
$$
The straight list gives the upper estimate. For the lower one absorb $E$ using $\log(2+E)\le 2+\sqrt E$ and $s^d\le3$. This allows $Z=10^{10100} L^2$ for the least passing integer $L\ge2$. Continuity gives all intervals and the tail in (6). To see (7), on lengths at least $\delta/2$, a single cut of an optimizer has position bounded by $10^6(1+Z+B+\delta^{-1})^4$ by (6) and kinetic excess. For $u<(\delta/20)^3$ change one end at a time using a common cut at distance between $u^{1/3}$ and $3u^{1/3}$. The change of short kinetic cost is at most $10^{20}(1+Z+B+\delta^{-1})^{12}u^{1/3}$ by differentiation. Both short errors satisfy (7) with room to sum, since $d/3\ge1/300$. Larger $u$ use (6) directly. $\square$

### Lemma 4. A negative value with specified probability

At any record for any exponent in the stated range,
$$
           \mathbb P\{D_{0,1}(0,0)\le-1/T_5\}\ge1/T_5             \tag{8}
$$
in record units.

**Proof.** Suppose the probability is smaller. Put $X=D_{0,1}(0,0)$. We have $\mathbb E e^{|X|}=2$ and $\mathbb E e^{2|X|}\le T_0$ by (5) with $k=10^{1700}$, since $\log T_0=(\log 2)2^{20000}>10^{5100}$. Cauchy–Schwarz on $|X|\ge1/4$ gives $\mathbb P(X\ge1/4)\ge T_0^{-2}$. Set
$$
 l=T_0^{-10^7},\quad k=T_0^{10},\quad \lambda=(k/l)^{10},
 \qquad \delta_0=(k\lambda)^{-2}.
$$
By (6)–(7) with $Z\le T_0$, a unit step has $S\ge1/8$ on the whole endpoint box $[-2l,2l]^4$ with probability at least $T_0^{-3}$. Call such a step positive. In $k$ consecutive unit steps the probability of no positive step is at most $\exp(-T_0^7)$.

Except on probability at most $e^{-T_1}$, every step also satisfies simultaneously
$$
             S(x,y)\ge-\delta_0-(\delta_0/k^3)(|x|^2+|y|^2).                       \tag{9}
$$
Indeed take $Z\le T_2$ on all steps. Outside $|x|+|y|\le T_3$ (6) suffices. Inside use a $1/T_4$ net with at most $T_4^{10}$ pairs and (7). The pointwise failure probability at threshold $-1/T_5$ is less than $1/T_5$ by the supposition and affine invariance. The net error plus $1/T_5$ is less than $\delta_0$.

For a list starting in square zero of side $l$ write $K$ for the sum of step kinetics. Every position has squared norm at most $2l^2+4kK$. On (9) its cost is at least $K/2-2k\delta_0$. If any node leaves $[-2l,2l]^2$ then $K\ge l^2/(2k)$. If none leaves and one step is positive, the cost is at least $1/8-2k\delta_0$ by applying (9) only on the other steps. Therefore for $Y_j$ of (3) at duration $k$, on (9),
$$
 Y_j\ \ge\ \frac{l^2}{8k}(|j|-2)_+^2-2k\delta_0
          +\mathbf1_{\{\text{some positive step}\}}\,\frac{l^2}{8k}.
$$
We used $K\ge l^2(|j|-2)_+^2/(2k)$ and split the kinetic lower bound in half. The contribution on (9) to (3) is less than $1/4$ by summing the Gaussian bound (the sum of the weights with $(|j|-2)_+^2$ is below 100).

For precision about the complement, retain half the endpoint kinetic lower bound and subtract the supremum of the absolute correction between the two cells. They have side at most $k^{(1+d)/2}$. Put $m=\lceil(10^{16}\cdot 2\lambda k^d)^{100}\rceil$. Formula (5) at duration $k$ with right side $e^{m^3}$ still applies here, since $k/m\le1/2$ and the subdivision proof uses only that inequality. Thus the complement contributes at most
$$
 100\exp((m^3-T_1)/2)<1/4
$$
by Cauchy–Schwarz and the same Gaussian sum. This contradicts (3). $\square$


## 4. Records and fast crossings

### Lemma 5. Ratios and numbers of records

Write $\beta=11/20$. For $s\le t\le1$,
$$
       (t/s)^d\le R_d(t)/R_d(s)\le T_7(t/s)^\beta.                    \tag{10}
$$
In units of a record at exponent $d\ge1/50$, for $0<v\le1/T_9$ there is a record $z$ for $d/2$ with units $z,U,W$ satisfying
$$
 v^{100}\le z\le v,\qquad T_7^{-1} z^\beta\le U\le z^d,\qquad W=\sqrt{zU}.
                                                                         \tag{11}
$$

**Proof.** At a record (8) and the nonnegative mean give axial variance at least $T_5^{-3}$. In $s,R_d(s)$ units divide $[0,t/s]$ into $k=\lceil t/s\rceil$ equal steps. For unit cell labels a step has lower bound $|i-j|^2/4-10-V_{ij}^*$ with $\|V_{ij}^*\|_{\psi_1}\le10^{5010}$ by a cover using (5). For $P=\sum|j_i-j_{i-1}|^2$, the expected supremum over lists from zero of $\sum V^*_{j_{i-1}j_i}-P/8$ is at most $10^{5020}k$. Exponentiate at $10^{-5011}$ and use the row sum at most $10^{5020}$. A zero-motion trial and the lower bound thus give $\mathbb E P\le10^{5030}k$ on a minimizing list. The same calculation works on steps of lengths in $[1,4]$ with $P/16$ in the denominator of the kinetic lower bound and $P/32$ subtracted in the supremum.

Redraw step $i$ independently. Its positive effect on the minimum is bounded by the sum of the old and new absolute correction bounds at the original labels. For each step the maximum of these sums divided by $\log(2+|j|+|j'|)$ over pairs of labels has fourth norm at most $10^{5030}$ by the cell tails and summation. The selected labels have norm at most $\sqrt{kP}+2$. By Markov on $P$ and integration, $\|\log(6+2\sqrt{kP})\|_4\le10^6\log(2+k)$. The independent replacement variance inequality gives
$$
           \mathbb E (D_{0,t/s}(0,0)-\mathbb E D_{0,t/s}(0,0))^2
                 \le 10^{10100}k\log^2(2+k)
$$
in these units. At a record $t$ this proves (10) since $\log(2+k)\le100 k^{1/20}$. For a general $t$ use the maximizing record in $R_d(t)$, treating a maximizer below $s$ by the lower ratio, which follows from inclusion of the maximizing domains. For (11) choose a maximizer at $v$ for exponent $d/2$. Then
$$
 T_7^{-1}v^\beta\le(v/z)^{d/2} U\le v^{d/2}z^{d/2}.
$$
Use $d/2\ge1/100$ and $v\le1/T_9$, and apply (10) also at $z$. $\square$

For the coarse scales set
$$
 h=2^{-n},\qquad a=1/10^5,\qquad b_0=1/200,\qquad c_R=1/T_9.
$$
Select one $1/5$-record per dyadic bin $(2^{-j-1},2^{-j}]$ meeting $[h^{b_0},h^a]$ in a record, taking that record in the range. Keep a subset with gaps in $j$ at least three. There are at least $c_R n$ retained for all sufficiently large $n$. Indeed the nondecreasing sequence $-\log_2(2^{j/5}R(2^{-j}))$ has increments at most $1+\log_2 T_7$, and an increase requires a record in that bin. Its growth on the indicated range, dropping end bins, is at least $0.0004n$ for large $n$ by (4), (10) and $R(1)=1$. Greedy spacing loses at most a factor three. In the fine range $[h^{1-\eta/2},h^{1-\eta}]$, $0<\eta<1/10$, there are at least $c_\eta n$ records in distinct bins for large $n$ since $R(t)=t^{\kappa_++o(1)}$. This last assertion follows by taking the envelope between the two point powers $\kappa_+\pm\epsilon>1/5$. We need no numerical estimate on $c_\eta$.

### Lemma 6. Pins

In a record of exponent $d\ge1/50$ put $p(H)=\mathbb P(D_{0,1}(0,0)\le-H)$ and $I(H)=-\log p(H)$. For $H\ge T_{10}$,
$$
          H/2\le I(H)\le H^{1100}.                                   \tag{12}
$$
The probability lower bound $\exp(-H^{1100})$ holds even with confinement to the unit ball.

For $J\ge T_{11}$ one can choose $J\le H\le J^{10^6}$ so that the following hold with $\epsilon_p=10^{-8}$ and $\zeta=10^{-12}$.

* There is a crossing of cost at most $-H$ from zero to zero in the ball of radius $H/8$ with probability at least $p(H)/2$.
* Except on probability at most $p(H)/100$, corrections of all path segments staying in the ball of radius $3H$, and sums of two consecutive such corrections, are at least $-(1+\zeta)H$. Any two segments there, each saving at least $(1-\epsilon_p)H$ relative to its own kinetic cost, meet in space-time. The segments may lie on different subintervals of the unit time interval.

**Proof.** The point norm gives the lower rate. For the upper take $v=H^{-10}$ in (11). Use $\lfloor1/z\rfloor$ zero-to-zero trips with threshold $-U/T_5$ and confine each to the unit ball in the original coordinates. In the small units confinement to radius $T_7$ loses less than $1/(2T_5)$ by cutting a geodesic at first exit and using (6) with $Z\le T_6$. The ball fits since $W\le\sqrt z$. The remainder has cost at most $T_0^2$ inside the unit ball with probability at least $1/2$ by (6) and the same kinetic comparison at duration at most $z$ (omit a zero remainder). The saving exceeds $H$ because $z^{\beta-1}/(2T_5 T_7)\ge H^{4.5}/(2T_5 T_7)$. Independence and $z\ge H^{-1000}$ give (12).

Here are numerical details of the level selection in *Braids* §4. Put $b'=1+\zeta/2$, $m=\lceil-\log(1-2\epsilon_p)/\log b'\rceil$, $\gamma=\log(4/3)$ and $A_j=\log I((b')^j)$. Then $m\le 50000$, $1100m\log b'<\gamma/4$. Starting at the first power above $J$ take consecutive blocks of $m$ increments up to $J^2$. At least one has sum at most $\gamma/2$, since the total is at most $2200\log J$ and the number of full blocks is at least $\log J/(2m\log b')$. From its right endpoint take the first index $j$ whose next increment is at least $\log b'/2$. This occurs by $J^{10^6}$ by the lower bound in (12). The previous $m$ increments have sum at most $\gamma/2+m\log b'/2<\gamma$. Thus at the selected $H$,
$$
 I((1-2\epsilon_p)H)\ge3I(H)/4,\qquad
 I((1+\zeta/2)H)\ge(1+10^{-13})I(H).                                \tag{13}
$$

A fixed correction or consecutive sum below $-x$ has probability at most $2p(x-4)$ by affine invariance, time independence and an axial trial on the unused duration. With probability at least $1-e^{-H^{2500}}$ take $Z\le H^{10000}$ in (6). Durations below $H^{-10^7}$ have correction at most one in absolute value in radius $4H$. Discard these durations in a bad sum. A net of mesh $H^{-10^{14}}$ on the remaining parameter domains has size below $H^{10^{16}}$ and error at most one per correction by (7). One may take representatives inside each domain. Thus the failure probability for the lower correction test is at most
$$
 e^{-H^{2500}}+2H^{10^{16}}p((1+\zeta/2)H).
$$
For the meeting test use *Braids* Lemma 3.3(1) with relaxed threshold $(1-3\epsilon_p/2)H$. The bound is the square of $e^{-H^{2500}}+2H^{10^{16}}p((1-2\epsilon_p)H)$. By (12)–(13) their sum is below $p(H)/100$. The estimate for the unrestricted sum of chord corrections also rules out exit to $H/8$ on the axial fast event by cutting at that radius. For subsequent conditioning take the tests on confined actions, which depend only on data inside radius $3H$. $\square$

## 5. Quantitative separation

We give details because a qualitative modulus of stability at this step would leave the final exponent unspecified. All paths in this section have an upper action bound. They need not minimize.

**Lemma 7.** For $i\ge12$, write $M=T_i$. Work in $1/5$-record units on any fixed interval of length $L\in[M^{-1},32]$. The probability of two disjoint paths of positions and upper actions bounded by $M$ whose difference is within $1/T_{i+12}$ uniformly of some affine function is at most $1/M$.

**Proof.** We implement the interval exchanges of *Braids* §5 with finite lists. First record a numerical version of the list bound. In record units of any exponent $d\ge1/100$ on $m$ steps of lengths in $[1,4]$, from a fixed initial cell, with failure probability at most $e^{-m}$, all paths of action at most $m$ satisfy
$$
          P+\sum_{\text{steps}}|\mathcal A(X,\text{step})|
                 \le C_L m,\qquad C_L=10^{5100}.                    \tag{14}
$$
Indeed use the exponential sum from Lemma 5 for $\sum V^*-P/32$ at $10^{-5011}$ and threshold $10^{5040}m$. The step lower bound controls $P$ and the negative parts, hence the absolute sum. There are at most $\exp(2C_L m)$ lists with $P\le C_Lm$ by summing $e^{C_Lm-P}$. For tests at the successive starting labels of deterministic lists using only the two fields of that step, failure probabilities at most $\exp(-1000 C_L)$ imply at most $m/16$ failures on every such list, except on probability $e^{-m}$, by independence and the binomial sum. We multiply these error bounds by the number of starting labels when necessary.

On all but $m/8$ steps of every eligible path it stays in radius $B_0=T_2$ about the initial cell center, up to the two exceptions just described. In fact (14) bounds jumps and absolute actions by $100 C_L$ off at most $m/16$ steps. Use (6) with $Z\le T_0$, centered at the initial label, as the additional test. Cutting at first exit would give kinetic cost at least $(B_0-2)^2/8$, which dominates the two correction bounds and the action allowance.

**A list on one block.** In $1/10$-record units take two independent fields on $[0,3]$. There is a deterministic list of at most $T_{16}$ ways of exchanging subintervals of $[1,2]$, with common subdivision of minimum spacing at least $1/T_{16}$. With failure at most $\nu=\exp(-2000C_L)$, some choice makes the unrestricted cost in the changed first field between *every* two endpoints in radius $B_0$ at least one cheaper than any path between them confined to radius $B_0+1$ in that same field.

To verify this at the origin take a remote ball $E$ of radius $T_4$ centered at distance $3T_4$. In the first field choose a central loop in its half ball on $[1,2]$ of cost at most $T_5$, using only the data there. Failure costs less than $\nu/10$ by (6) with $Z\le T_2$ and a first-exit cut. Both connectors from or to the original endpoint ball cost at most $T_5$ on the two unit end pieces with the same failure allowance. All actions in the original enlarged ball over $[0,3]$ are at least $-T_5$ except with probability less than $\nu/10$ by (6). This last estimate holds in the changed field for choices determined by the two remote data sets on $[1,2]$. For every fixed choice the changed field has ordinary law and its confined action data in the enlarged original ball are independent of the remote data of both fields. This uses the time subdivision of confined actions.

Use (11) at $v=1/T_{13}$. Divide the middle unit into $m'=\lfloor1/z\rfloor-1$ full steps of duration $z$ and a remainder in $[z,2z)$. In the small units the selected path has action at most $T_5/U\le m'$ by (11). On at least $m'/2$ full steps its kinetic cost between step endpoints and absolute action are at most $C_6=1000 C_L$ by (14), except with probability below $\nu/10$. Conditional on the first field, the other field on each such step offers a confined connection in $E$ saving one small unit with probability at least $1/T_{12}$. Use Lemma 6 at threshold $T_{10}>2C_6+2$ on the chord by affine invariance. The unit tube in the small coordinates fits. Test just the existence of the improvement in $E$ on **all** full steps and exchange on success, so no information from outside $E$ enters the choice. By the binomial bound, with failure at most $\nu/10$ the number of improvements is at least $m'/(4T_{12})$. Since $m'U/(4T_{12})>5T_5+1$, this proves the required improvement. The list has $2^{m'}$ entries. Subdivide each piece including the end pieces further into equal substeps of length between $1/(2T_{15})$ and $1/T_{15}$. With failure at most $\nu$ every minimizing connection between endpoints in radius $B_0$ on each substep in both fields stays inside $B_0+1$. Indeed the chord stays inside $B_0$, so exit costs excess at least $1/(2s)$ at length $s$ against (6) on the whole block with $Z\le T_2$. The new subdivision satisfies the claimed bounds.

**Two independent paths.** Take now in the original $1/5$-record units two independent fields, position and upper action bounds $M^{10}$, and distance at most
$$
                         10r_*,\qquad A=T_{i+8},\qquad r_*=A^{-10^{12}}.
$$
Use (11) with $v=1/T_{i+8}$, and take $m=\lfloor L/(3z)\rfloor-1$ full blocks of length three in the smaller units, splitting the remainder into two equal pieces. We have
$$
 A^{0.9}\le m\le A^{102},\qquad m U\ge A^{0.35},\qquad
 W\ge A^{-100}.
$$
Indeed $m\ge 1/(5Mz)$, so $mU\ge z^{-0.45}/(5MT_7)$. The number of initial cells is at most $A^{300}$ and $M^{10}/U\le m$. Applying the list bounds on the $m+2$ pieces shows that at least $m/2$ full blocks on every eligible first path have the confinement, list improvement and substep properties above, except on probability $10A^{300}e^{-m}$. The last two tests are at the initial label of each block. Translation leaves the menu of exchange **times** unchanged.

On the refined subdivision, exchanging any substep changes the sum of the two node costs along the two paths by at most
$$
                   A^{10^6}(10r_*/W)^{1/1000}
$$
in small units, except on probability $2m e^{-A^{1/4}}$. Apply (6)–(7) on every full block to both fields with $Z\le A$ in the full spatial range, and use the minimum spacing. This bound times the number of substeps per block (at most $4T_{16}$) is less than $1/(100T_{16})$.

On existence select a witnessing pair and independently choose a uniform menu entry on each block. On at least $m/(4T_{16})$ blocks the first field improves by one on the sum of its changed node costs with conditional probability at least $1/2$, by the independent binomial bound. Indeed each changed substep geodesic of the first list stays in the enlarged ball, so their concatenation is a confined competitor. The original sums of node costs are at most the two actions. The sum of the two new unrestricted endpoint costs is consequently at most
$$
                  2M^{10}-mU/(8T_{16}).
$$
The changed pair has its ordinary joint law. By (6) on the original interval the probability of such a low pair anywhere in the endpoint bounds is at most $2e^{-A^{1/25}}$ (use $Z\le A^{1/5}$). Combining with the exceptions and the conditional probability $1/2$, the probability of the independent path event is below $\exp(-A^{1/40})$.

Use mesh $r_*$ to cover the affine functions of endpoint norms at most $2M+1$ by a net of size at most $(100M/r_*)^4$. At each fixed net function use *Braids* Lemma 3.3(2) with allowance $2r_*$, then translate the second independent path by the affine function. The change in action is bounded by $100M^3$ by the shear formula. The independent estimate applies with the allowances just proved. The net sum is smaller than $1/M$. The original requested tolerance $1/T_{i+12}$ is smaller than the coarser one. $\square$


## 6. Stability and regularity at a site

### Lemma 8. Uniform stability with arbitrary prices

Let $i\ge12$, $M=T_i$. In $1/5$-record units use a time interval of length in $[12,24]$ and paths confined to the closed ball of radius $D\le M$, with any continuous endpoint price on the product of endpoint balls. Set $\tau=1/T_{i+20}$. Except on probability $1/M$, every two paths staying at distance at least $1/M$ from the boundary, of upper action at most $M$ and slack at most $2\tau$ relative to the confined priced minimum, are at uniform distance less than $1/M$ and meet in every closed subinterval of length $1/M$. The same estimate holds conditionally on the time exterior and avoided actions outside a ball strictly containing the closed constraint ball, for prices given by the time exterior.

**Proof.** The conditional assertion follows from spatial separation and time independence. Work with fixed prices. By (6) with $Z\le T_{i+1}$, every indicated path has subinterval upper action and square-root modulus constant at most $T_{i+2}$, except on probability $1/(10M)$. Cut twice, bounding the two complementary actions below by (6) and the intervening kinetic term from above.

On a uniform mesh of lengths between $1/(2T_{i+3})$ and $1/T_{i+3}$ no disjoint pair under these bounds on any one mesh interval has difference within $1/T_{i+16}$ of an affine function, except on probability below $1/(10M)$. This is Lemma 7 at index $i+4$ and a union bound.

We force the difference to be within that tolerance of the affine interpolation of its endpoints. At an interior time $s$ use a triangular shear of amplitude $\theta$ in one coordinate, zero at the interval ends $a',b'$, with $|\theta|\le1/(4M)$. For the inverse path $X$ the linear coefficient in the transformed objective is
$$
 L_s(X)=\left(\frac1{s-a'}+\frac1{b'-s}\right)
 e\cdot\left(X_s-\frac{b'-s}{b'-a'}X_{a'}-\frac{s-a'}{b'-a'}X_{b'}\right).
$$
The quadratic term is common. For qualifying paths at $\theta<\theta'$ the inverse images $X,Y$ are feasible in each other's problem by the margin. Comparing the two inequalities gives $L_s(Y)\le L_s(X)+4\tau/(\theta'-\theta)$. This implies the probability of a range greater than $\lambda$ among qualifying slopes at zero is at most
$$
              10^4 M(1+B_s)\tau/\lambda^2\qquad(0<\lambda<1)
$$
where $B_s=10M((s-a')^{-1}+(b'-s)^{-1})$. Indeed at parameters spaced by at least $8\tau/\lambda$ with such a range, the successive suprema decrease by at least $\lambda/2$. Cover by twice this spacing around a maximal separated set, divide by the parameter length and use shear invariance. Slope differences are unchanged by pulling back at a common parameter.

Use a uniform mesh of lengths between $1/(2T_{i+17})$ and $1/T_{i+17}$, both coordinates and $\lambda=1/T_{i+18}$. The sum of the last probability bounds is less than $1/(10M)$. The square-root modulus fills the gaps, giving the required affine tolerance. If the distance reaches $1/M$, the modulus gives a disjoint interval of length at least $(4MT_{i+2})^{-2}$ to one side. This contains a full interval of the first mesh. A missed meeting for length $1/M$ also contains one. Both cases are excluded. $\square$

### Local tests at a site

We record precisely the quantitative form of *Braids* §7 used below. At a fixed site $(t,x_0)$ the two shells of label $j$ have depths $[2^{-j-1},2^{-j}]$ from $t$, one on either side. Use the units of $2^{-j},R(2^{-j})$ at $x_0$, extending the field beyond the original time horizon as needed. Take the least admissible coefficients in (6) on each shell, so the resulting $Z_j^\pm$ depend only on those shells. A record $r\in(2^{-k-1},2^{-k}]$ passes with bound $Z$ if
$$
                    Z_j^\pm\le Z 2^{|k-j|/100}\quad(j\ge0).           \tag{15}
$$
Call it ready if it passes and the conditional probability of passing in a renewal on the specified cylinder is at least $9/10$. The cylinder for each deterministic site and scale is fixed before sampling.

**Lemma 9.** On the spaced coarse records, $Z=T_{12}$ suffices for readiness except on a fraction $10^{-3}$, simultaneously over at most $h^{-10}$ deterministic sites, with probability of any exception $O(h^{30})$. With ordinary tests alone including the maximum with a spare copy on each negative shell, $Z'=T_{34}$ suffices even for fraction $1/(10T_{31})$ if the augmented shells are independent and both versions have the ordinary marginal. On the fine records the first assertion holds with some finite $Z_\eta$.

**Proof.** Require the conditional failure probability on a pair of shells after renewal to be at most $2^{-|j-k|}/40$. The renewal splits over shells by the exterior convention. By Markov, for the combined old and conditional tests the probability of a failure for $j,k$ is at most
$$
          100\,2^{|j-k|}\exp[-(Z2^{|j-k|/100})^{1/4}]
$$
by (6). This also covers the spare test. If $N_j$ counts failed $k$ at $j$, then $e^{p N_j}-1$ is at most the sum over failed $k$ of $e^{p(2|j-k|+1)}$ by taking the farthest one. For $p=10^4/(c_R f)$ with $f$ the permitted fraction, the sum of the expectations of these upper bounds is at most $n$ for large $n$. Indeed the sum for each $k$ is below $1/2$ by $Z^{1/4}>10^6 p$ and $2^{m/400}\ge1+m/1000$. Independence over $j$ and exponential Markov give the result including the site count. Use $c_\eta$ in place of $c_R$ and increase $Z$ for the fine assertion. For independent single-shell tests on the coarse labels we will also use
$$
       \mathbb P(\text{at least } f m\text{ failures})\le 2^m u^{fm} \tag{16}
$$
on $m\ge c_R n$ labels with individual failure at most $u$. In particular $u\le1/T_{16}$ works for $f=10^{-3}$ and $u\le1/T_{34}$ works for $f=1/(10T_{31})$, with the same site allowance. $\square$

The deterministic estimates are needed for the two families of *Braids* §6. Their starting prices are
$$
 a_i(x)=\ell(\sqrt{1+|x-x_i|^2}-1),\qquad
 x_1=0,\quad x_2=q_0 e,\qquad \ell=(1+\log(1/h))^{A_0},
$$
where $e$ is a fixed unit vector, $q_0$ ranges in a compact subinterval of $(0,\infty)$ and $A_0$ is a sufficiently large fixed power. The other end at time one is free. Denote the minimum totals by $F_i$, the arrival functions by $A^i$, and the common continuation by $C$. Use local units $r,R(r),w(r)$ around the site and subtract price constants only in differences. Distances of times in the next lemma are in these units.

**Lemma 10.** Under (15) with $Z\ge T_{12}$ at a selected radius, the correction on a chord of length $s$ in $[-D,D]$, $D\ge1$, within the time horizon satisfies
$$
 |S|\le Z^{100}D^{0.60}(1\wedge s)^{0.08}
                 (1+\log(2+|x|+|y|))^2.                             \tag{17}
$$
A path to either boundary, with slack at most $K$ from a prescribed position of norm at most $H$ at local time of absolute value at most 32, has position at time distance $v$ bounded by
$$
             Z^{10^5}(1+K+H)^4(1\vee v)^{0.83}.                     \tag{18}
$$
For $Z=T_{12}$, on the time range $[-30,30]$, paths of slack at most one visiting the unit ball at a time in $[-2,2]$ have positions, subinterval absolute actions and square-root modulus constant bounded by $T_{13}$. For a visit instead in radius $2T_{13}$ these bounds are $T_{14}$. On radius $T_{32}+10$ and that time range, the oscillations of each profile are at most $T_{33}$ and their moduli for changes $u\le1$ are at most $T_{33}u^{1/1000}$. These last profile estimates hold with indices $j,j+1$ replacing $32,33$ for any fixed $j\ge13$. The chord modulus on durations at least $1/4$ obeys the same bound. The estimates are for sufficiently small $h$.

**Proof.** For a piece in shell $j$ put $v=2^{-j}/r$. The conversion costs at most $v^{1/5}$ for $v\le1$ and $T_7 v^\beta$ otherwise. The coefficient in (15) costs at most $2Z\max(v,v^{-1})^{.01}$. The change inside the position logarithm adds at most $10(1+\log T_7+|\log v|)$ by (10). For piece length $s'\le v$, use $(s'/v)^{.2}(1+|\log(s'/v)|)\le20(s'/v)^{.08}$. The resulting error is at most
$$
 Z^4\max(v^{.06},v^{.57})(1\wedge s')^{.08}
                         (1+\log(2+|x|+|y|)).
$$
Sum the geometric series to $v\le 2D$ on each side as in (6). For intermediate positions allow $\sqrt{4DE}$ from kinetic excess $E$. Use $\log(2+E)\le 100(1+E)^{.01}$ and absorb against $E$, using $.57/.99<.60$ and the remaining room for $\log(2+D)$. This proves (17), also when only the shells intersected are tested. Accumulating cuts are justified by continuity of action and straight interpolation as in *Braids* §7.

The Lipschitz constant of the end price in these units is at most $\ell\sqrt{r/R(r)}\le r^{.21}$ eventually by (10). Comparing at the far end with a stationary endpoint gives, for its displacement $l$ and $V=1\vee v$,
$$
 l^2/(2v)\le r^{.21}l+K+Z^{110}V^{.60}(1+H+l)^{.02}.
$$
Since $v\le1/r$, this yields (18) there with $Z^{1000}$ in place of $Z^{10^5}$. For a cut halfway to position $y$ the deviation from linear interpolation is bounded by
$$
 Z^{1000}(1+K)V^{.8/.99}(1+H+|y|)^{.011}
$$
by (17) on the three chords and the kinetic identity, absorbing the deviation on the right. Induct down by halves using $1/2<2^{-.83}$ and $.8/.99+.011\cdot .83<.83$, first with factor $Z^{10^4}$. At intermediate distances use a single extra split with the same deviation bound, which proves (18). The same proof applies to a full near optimizer on either side of a visit, since it has the stated slack for each part separately.

For bounded local times cut a path twice and use (17) on the complementary intervals and the intervening segment. The total on the bounded interval is bounded above by a chord trial with slack if the duration is at least one. For a shorter interval enlarge it within the domain to length at least one, or at a near boundary use the end-price comparison above. The full time horizon has length $1/r$. These estimates give the stated action and modulus bounds, using at most $(Z(1+H+K))^{10^6}$ for $v\le 64$. For the profile modulus use a common cut at distance between $u^{1/3}$ and $3u^{1/3}$ and keep the old optimizer beyond it. The change of short kinetics is bounded by a constant times $u^{1/3}$ as in (7), with positions controlled by (18). The corrections cost a factor $u^{.08/3}$. At a closer time boundary compare to the price at the queried position in both problems, using the Lipschitz bound, kinetic penalty and (17). For the oscillation at distances greater than one chain these local comparisons. All factors here are bounded by $(Z(1+T_j))^{10^8}$ for radius $T_j+10$, proving the assertions. $\square$


## 7. The signed quantity and the count of sites

Here we use the signed variables of *Braids* §6. To identify the interface with that proof, put $L_h=1+\log(1/h)$ and
$$
 d_h=w(h)L_h^{A_1},\qquad B_h=R(h)L_h^{A_2},\qquad
 M_h=2L_h^{A_2+A_3}R(h)w(h)/h.
$$
The fixed powers $A_0,\ldots,A_3$ are as in that section. None enters the power of $h$. The sites are $o=(t,z)$ with $t=(i-1)h$, $1\le i\le1/h$, $z\in w(h)\mathbb Z^2$, $|z|\le 2h^{-1}$. There are at most $h^{-10}$ eventually by (10).

We use these consequences, with negligible errors meaning $O_P(h^P)$ for each fixed $P$.

1. For signed variables $X_o$ and nonnegative masses $\Lambda_o$,
$$
 -2\frac{d}{dq_0}\mathop{\rm Cov}(F_1,F_2)
     =\sum_o\mathbb E X_o+\text{negligible error},\qquad
 |X_o|\le\Lambda_o\le M_h\le 2L_h^{A_2+A_3}h^{(3\chi-1)/2}.          \tag{19}
$$
2. Outside negligible exceptions a site of positive mass has $t>h^{a/2}$. There is one full path from each family of slack at most $4B_h$, within $2d_h$ of $z$ at $t$, and the two prefixes through $t$ are disjoint.
3. Suppose two fields agree after $u<t$ and in each field all paths of slack at most $30B_h$ in each family use a specified common compact window at $u$. If the arrival functions there agree up to separate additive constants in a permutation of the families, $\Lambda_o$ is unchanged and $X_o$ is multiplied by the sign of the permutation, on the simultaneous good events of §6 of *Braids*.
4. Except on probability $O(h^{1/20})$ the paths of slack at most $h^{3/20}$ have diameter less than $h^{1/100}$ in uniform distance within each family. Indeed the quantitative proof under “Motion and uniqueness” in *Braids* §6 gives $L_h^C h^{3/20-2/100-1/25}$ by the slope estimates and mesh union, plus negligible errors. The powers used here fit strictly within this exponent.

For orientation, the signed identity differentiates the two prices using a partition of unity of triangular shifts. It introduces a relative delay between the two arrivals, then subtracts the signed derivative with entrances restricted away from the opposite strict preference set. Conditional shear symmetry gives zero mean for the separated derivative up to the motion error. In the remaining term the delay relative to $F_1-F_2$ is integrated over $[-B_h,B_h]$ and the derivative is capped at $L_h^{A_3} w(h)/h$. Integrating its absolute value defines $\Lambda_o$. This centering of the delay is essential to item 3. It removes the additive constants. The assumptions used in that derivation are exactly the qualitative estimates and symmetries in §2, (4), (10) and the profile bounds at the global scale in *Braids* §6. All sitewise transfers below use item 3 on both marginals of measure-preserving changes.

Define the measure $\mathfrak m(E)=\sum_o\mathbb E[\Lambda_o\mathbf1_E]$, allowing auxiliary randomness. We will use the following weighted estimates with $\Gamma=3$, a slight enlargement of $1+(1+\beta)$.

### Lemma 11. Marking a meeting

On the coarse records take the centers
$$
 y=(s,v),\quad s=r\lfloor t/r\rfloor,\quad
 v\in w(r)\mathbb Z^2\text{ nearest to }z.
$$
Use the time interval $I_y=[s-12r,s+12r]\cap[0,1]$ and the open spatial ball about $v$ of radius $H^3w(r)$ for the renewal cylinder. Take $H$ from Lemma 6 with $J=T_{18}$, the same for all centers at a given scale. Thus $H\le T_{19}$. Denote the exterior by $\mathcal F_y$. There are events $J_y$ with
$$
 \sum_{y\text{ at }r}\mathbf1_{J_y}\le T_{22},\qquad
 \mathbb P(J_y\mid\mathcal F_y)\ge 1/T_{22}                            \tag{20}
$$
where the second assertion is on the good inputs of items 1–2 at an active site ready at $r$ with center $y$. In the second assertion one can also require the following comparison to the given input. Paths can be transferred in either direction at cost increase at most $T_{21}R(r)$, keeping both endpoints of $I_y$ and everything outside. Replaced portions and their endpoints in the replacement lie within $T_{21}w(r)$ of $v$. More precisely a kernel of density at most $T_{21}$ relative to the conditional law achieves the mark and comparison with probability at least $4/5$. The fine records have the same conclusions with finite constants depending on $\eta$.

**Proof.** This is the marking construction of *Braids* §8. We give the quantitative checks. Work in $r$ units at $y$, so the site is within one in time and space. Call paths close when their full slack is at most $\theta H$ for $\theta=10^{-10}$. Require in $J_y$ that some close pair from opposite families has disjoint prefixes through time $-12$, every such pair meets by $-4$, and all first-family close paths are within $T_{21}$ of the center at $-4$. For a fixed $r$ the latest possible time through which a close pair can stay disjoint is common to the count (the slack is common). This restricts $s$ to at most 12 grid times. A single first-family minimizer bounds the possible centers at each such time by $(4T_{21}+10)^2$. This gives the first assertion.

Renew the cylinder conditionally on its exterior. With probability at least $9/10$ the renewed field is regular at the site. Between the original and regular renewed fields, replace between first and last visits to the ball as in *Braids* §3. The error by (17), in either direction and also on subintervals, is bounded by
$$
                        E_H=T_{15}(1+\log H)^2.
$$
Here and below this bound also covers the sum of ten such errors and the bounded connections at the old witnesses, by (17)–(18). A replacing geodesic stays within radius $2H^3$ by the kinetic cost at first exit. Lower the renewed field on $[-5,-4]$ within the open ball of radius $H/4$ by conditioning on the confined crossing of Lemma 6. The output conditional density is at most $2e^{H^{1100}}\le T_{21}$. The confined tests in Lemma 6 are independent of the exterior prior to conditioning, and cost conditional failure at most $1/50$ after conditioning. The regularity requirement pertains to the pre-lowering field. The union bound suffices.

For clarity, the part of a path between first and last contacts with the small ball during the lowered interval costs at least its chord kinetic cost minus $(1+\zeta)H$. If it reaches $2H$, split at the first such visit and at the next return to radius $H$, repeating to the last contact. Each outward piece has displacement at least $H$ compared with chord displacement at most $H/2$, and pays kinetic excess at least $H^2/8$. Pieces up to the outward hits and the final interior piece use the confined test, and the returns are unchanged with correction at least $-E_H$. Even one excursion makes the net correction nonnegative. This gives the two-way transfer, since the lowering itself only helps in the forward direction. In reverse use a renewed chord at the contacts and then restore the original field. These replacements stay in the asserted bound.

The old witnesses have slack $o(1)$ and bounded positions at $-12,-3$ by (10), (17)–(18). One can retain their prefixes to $-12$, connect to the pin, use it and return to the old positions at $-3$, restoring the remaining suffix as necessary. The changed minima lie between $F_i-(1+\zeta)H-2E_H$ and $F_i-H+2E_H$ in these units. The constructed pair is close because $\zeta H+4E_H<\theta H$. Any close path must visit the pin ball and save at least $(1-\theta)H-4E_H$ between its visits relative to its chord, by restoring that portion. Thus no excursion occurs and the two savings force a meeting by Lemma 6. Restoring to the renewed field gives a path of slack at most $4H$ with a contact in radius $H/4$ and the same position at $-4$. Equation (18) bounds this position by $T_{21}$. All inequalities used here hold at $H\ge T_{18}$. The pin lies inside the time horizon because $t>h^{a/2}$ and $r\le h^a$.

The conditional kernel assertion implies (20) by its density bound. At the fine radii increase $J$ to absorb $Z_\eta$ in (17)–(18) and the two-way comparison. Only fixed constants change. $\square$

### Lemma 12. Mass and diameter

For large $n$,
$$
 \mathfrak m(1)\le C_\eta M_h n h^{-3\eta}.                            \tag{21}
$$
Except on mass at most $C_\eta M_h n h^{1/20-3\eta}$ all active sites satisfy the global diameter bound $2h^{1/100}$ within each family at slack $30B_h$.

**Proof.** Every active site outside the exceptions has a ready fine radius. At fixed radius sum the indicators that the conditional probability of the mark is above the lower bound of Lemma 11. Their expected sum is bounded by a constant depending on $\eta$ by (20). A fine center covers at most
$$
 C(s'/h)(w(s')/w(h))^2\le C h^{-3\eta}
$$
sites at radius $s'$ by (10). Sum over at most $n$ fine choices. Lemma 9 and the negligible errors are absorbed.

If the stronger diameter conclusion fails at an old input, transfer both witnesses using the same successful fine mark. The resulting slacks are at most $30B_h+2C_\eta R(s')\le h^{3/20}$ by (4). A separation inside the cylinder persists at its left end to within $o(h^{1/100})$ by the original square-root modulus bounded by a logarithmic power outside negligible errors. Thus the conditional mark bound applies with the additional event of item 4 failing in the output. The deterministic count multiplied by its probability, then the same site count, proves the assertion. $\square$

## 8. Stability under the weighted choice of site

In the coarse cylinder use the true arrival and continuation prices at the two time faces, restricting the paths between them to radius $D=T_{16}$ in center coordinates. Set $K=T_{16}$. Say that a stability test with parameters $(\delta,l,\tau)$ fails if in one family two paths in radius $D/2$, of upper action at most $K$ on this interval, of slack at most $\tau$ relative to the restricted minimum, reach separation $\delta$ or miss each other on some interval of length $l$. Enlarge failure by replacing the bounds by
$$
                   3D/4,\ K+1,\ 2\tau,\ \delta/2,\ l/4.
$$
Write $B_y$ for the union of the enlarged failures of the two tests below.

Take the first separation parameter $\sigma_0=1/T_{29}$, and use
$$
 \begin{array}{c|ccc}
 &\delta&l&\tau\\ \hline
 1&\sigma_0&1/10&1/T_{52}\\
 2&w_0/10&1/10&1/T_{75}
 \end{array}
 \qquad w_0=1/T_{54}.                                                 \tag{22}
$$
Lemma 8 with $i=32,55$ gives
$$
                  \mathbb P(B_y\mid\mathcal F_y)\le 1/T_{24}.         \tag{23}
$$
The time faces give fixed prices under the conditioning, the open renewal ball strictly contains the constraint ball, and $|I_y|/r\in[12,24]$.

**Lemma 13.** The mass of sites with at least half the coarse radii ready and failures of (22) at at least $10^{-3}$ of the ready radii is at most
$$
                     C_\eta M_h n h^{1/T_{78}-3\eta}.                \tag{24}
$$

**Proof.** We spell out the dependence in the chain count of *Braids* §8. If such a failure occurs at a ready center $y$ and $y'$ is a smaller ready center for the same site with dyadic labels differing by at least $B_c=T_{77}$, then the two-way change at $y'$ in Lemma 11 preserves the enlarged failure at $y$. Indeed $r'/r\le 2^{1-B_c}$, $R(r')/R(r)\le(r'/r)^{1/5}$, $w(r')/w(r)\le(r'/r)^{3/5}$. Hence the replacement region is inside radius $D/3$ at $y$, and the larger prices are unchanged. The two-way error in the restricted minimum and the error on each path together are at most $2T_{21}(r'/r)^{1/5}<1/T_{75}$. A separation inside the changed time interval persists at its left end within half the smaller tolerance, using the square-root modulus at $y$ for paths of bounded action confined to $D$. Cutting twice in (17) bounds this modulus constant by $T_{17}$. A missed meeting persists on a subinterval of length at least $l/4$ outside the change.

Consequently for such inputs the indicator of
$$
                  \mathbb P(J_{y'}\cap B_y\mid\mathcal F_{y'})
                              \ge 1/T_{22}
$$
is one. For each fixed smaller radius the conditional expected sum of these indicators over nested centers given $\mathcal F_y$ is at most $T_{22}^2/T_{24}$ by the tower property, (20) and (23). The first mark indicator alone has expected sum at most $T_{22}^2$. Earlier indicators are measurable in each later exterior, so summing over a chain of $m$ failed ready radii in a fixed spaced list costs at most
$$
                       T_{22}^2(T_{22}^2/T_{24})^{m-1}.
$$
Append a ready fine radius with the ordinary mark indicator only, at a cost $C_\eta$. This uses the fine count directly, without requiring the last failure to persist at the fine mark. For sufficiently large $n$ the fine cylinders are nested for sites under consideration.

Some residue class modulo $B_c$ has at least $c_R n/(2000 B_c)$ failed ready labels. The number of sublists in all classes is at most $B_c2^{1+n/B_c}$. Since $\log_2(T_{24}/T_{22}^2)>10^5/c_R$, the summed chain bound is at most $C_\eta h^{1/T_{78}}$ before the fine-radius choice and site count. Append the factor $n h^{-3\eta}$ as in (21) and multiply by $M_h$. This proves (24). In particular no independence after the site selection has been used. $\square$


## 9. Two calibrated connections

Fix an active site and a ready coarse radius outside the failures in (22). Work in site coordinates. Write $d'=2^{-k}/r\in[1,2)$, so the incoming shell is $[-d',-d'/2]$. At all but $10^{-3}$ of the coarse radii there is no pair of disjoint paths on this shell, with positions and actions bounded by $T_{13}$, staying within $4\sigma_0$ of one another, outside probability $O(h^{30})$ simultaneously at all sites. Use Lemma 7 with $i=16$ and the zero affine function, followed by (16) and independence of the shells. The two witnesses in §7 have local positions $o(1)$ at time zero and slack $o(1)$ uniformly, by (10), and satisfy the bounds of Lemma 10. Consequently on the indicated good radii their separation exceeds $4\sigma_0$ somewhere on the incoming shell. Subdivide it into $N_0=T_{31}$ equal bands. The square-root modulus in Lemma 10 gives a band $J=[u_-,u_+]$ with separation at least $3\sigma_0$ at both ends.

Denote the two entrance positions by $P_i$, the exits by $Q_i$ and put $A_i^\pm=A^i_{u_\pm}$. For either permutation $\pi$ join the entrances $P_i$ to the exits $Q_{\pi i}$ by two Lipschitz curves. Interpolate the midpoint linearly. Interpolate the half-distance linearly, rotating its direction by a shortest arc on the unit circle. This works also for antipodal vectors. Round the positions first to a deterministic finite grid within $1/T_{77}$, fixing arc choices on this grid. The curves have norm and Lipschitz constant below $D_1=T_{35}$ and separation at least $\sigma=1/T_{30}$. The offsets needed are
$$
          \omega_{ij}=(F_i-A_i^-(P_i))-(F_j-A_j^+(Q_j)),\qquad j=\pi i.
                                                                         \tag{25}
$$
They are bounded by $D_1$ by comparing to the oscillation of $C$ in Lemma 10 and using the witness slacks. In a single spatial coordinate, one of the permutations would force the interpolating curves to intersect.

### Lemma 14. A band with specified offsets

Use the time band just specified with the open spatial ball of radius $D_1+2$ at the site, and call this cylinder $E_J$. There is a test of its spatial exterior during the band with failure probability at most $1/T_{34}$. For any passing exterior, any of the rounded curve choices $f_i$ and offsets $|\omega_i|\le D_1$, there is a coupling of an ordinary conditional sample and a lowered sample. The latter has density at most $T_{82}$ relative to the ordinary conditional law. With probability at least $4/5$ the following hold together.

1. For the ordinary sample, all corrections on the band with endpoints within radius $D_1+2$ and duration $d''$ are bounded in absolute value by $T_{38}(d'')^{1/10}$.
2. The change preserves paths avoiding the closed boxes constructed below and decreases actions weakly. For a common $S_*>T_{45}$ there is a crossing on each curve's prescribed endpoints of action at most $-S_*+\omega_i+\delta_*$, where $\delta_*=1/T_{77}$.
3. For any path take the part between its first and last visits to the boxes. If this part costs at most $-S_*+T_{41}$, its first and last times are within $\delta_*$ of the two band faces and its positions there within $\delta_*$ of the two prescribed endpoints for the same curve $i$. Its cost is at least $-S_*+\omega_i-\delta_*$.

**Proof.** This is an effective version of the feedback construction of *Braids* §9. We detail the error sizes. In (11) use $v=1/T_{79}$, and write $\alpha$ for the band length. Take $k'=\lfloor\alpha/(4z)\rfloor$ equal steps, of lengths between $4z$ and $5z$. For this proof write $m=k'$ and $L=\log m$. We have
$$
 T_{79}^{.9}\le m\le T_{79}^{101},\quad
 m^{-.56}\le U\le m^{-.2},\qquad W=\sqrt{zU},\qquad z/W\le m^{-.21}.
                                                                         \tag{26}
$$
These follow from (11), $1/(2T_{31})\le\alpha\le1/T_{31}$ and $z\in[\alpha/(5m),\alpha/(4m)]$.

In the ordinary sample impose item 1 and the following simultaneous estimates for any chord in $j$ consecutive steps, $1\le j\le m$, with endpoints in radius $D_1+2$,
$$
                         |S|\le (L^{100}/100) j^\beta U .             \tag{27}
$$
For item 1 use (6) with $Z\le T_{36}$ in the coarse record. For (27) use (6) in the units of the length of the block of steps, with envelope exponent $1/10$. Its cost unit is at most $T_7(5j)^\beta U$ by (10) at the small record. Its spatial unit is at least $W$ and $W^{-1}\le m^2$. Use coefficient $L^{10}$ and the boundedness of $s^{1/10}(1+|\log s|)$ for $s\le1$. Sum the tail over at most $m^2$ blocks. The combined failure is at most $1/(100T_{34})$ since $L>T_{78}/3$. Require conditional failure probability at most $1/20$ as the exterior test. This costs at most $1/T_{34}$. It depends on no curves.

Put anchors at the curve positions at step boundaries. Center two closed boxes of duration $z$ and spatial radius $2W$ at the two curve positions at each step midpoint. The corresponding closed tubes of radius $\sigma/10$ have separated spatial projections within each step by (26). The boxes are well inside those tubes. An ordinary connection from an adjacent anchor to a point of its box, in the appropriate direction, costs at most $P U$, $P=L^{100}$, inside its tube. Indeed the duration is comparable to $z$ and displacement at most $3W$ by (26). For exit the chord stays within $\sigma/100$ of the curve and the excess at a first exit is at least $\sigma^2/(10^5 z)$, contradicting (27) and a chord trial. The same upper connection bound remains available under lowering.

Use two strengths and two error bounds
$$
 H_1=L^{200},\qquad B_1=L^{10^7},\qquad H_2=20B_1,\qquad
 B_2=L^{10^{12}} .
$$
Here $H_1,H_2$ are local to this construction. For each tube and step the crossing event of strength $i$ is a loop in its box from the center to the center on the middle interval, confined to radius $W$, of cost at most $-H_i U$. By (12) in the smaller record its probability is at least $\exp(-H_i^{1100})$. Condition on the intersection of the chosen two events in a step by the lowering kernel of *Braids* §3. The same proof applies to this finite intersection. Its indicator is decreasing, and equality of the exterior follows from order and equality in law there, with the modification region the union of the two open boxes. They are independent of each other and jointly independent of the exterior. The kernel can use the two open spatial balls of radius $2W$ because the closed confinement balls are strictly inside. In the changed field require every path portion in a tube between two visits to its box on the step to cost at least $-B_i U$. Before conditioning, failure has probability at most $\exp(-(B_i/100)^{1/4})$ by (6) at the box in small units. The confined failure and same-box crossing together are independent of the other crossing and exterior. The conditional failure is therefore at most
$$
           \exp(H_i^{1100}-(B_i/100)^{1/4})\le m^{-4}.
$$
Generate all four pairs of strengths from the ordinary sample of each step, using the kernels separately. Time subdivision factors the conditional sampling. Every deterministic choice across steps has conditional output density at most $\exp(2m H_2^{1100})$, so even a choice made after all samples are seen costs at most
$$
                     4^m\exp(2m H_2^{1100})\le e^{m^2}\le T_{82}.
$$
The union bound costs at most $8m^{-3}$ in addition to the ordinary failure. No independence between the four outputs of a step is needed.

For a fixed tube let $V_j$ be the minimum cost from its first anchor to anchor $j$ inside the tube, $V_0=0$. If step $j$ uses strength $i$ then
$$
               -(B_i+100P)U\le V_j-V_{j-1}\le-(H_i-2P)U.             \tag{28}
$$
The upper bound uses the two connectors. For the lower, if the last visit before this step was in step $l$, the cost to it is at least $V_l-PU$ by completion to anchor $l$. With no prior visit start at $l=0$. Between first and last visits in step $j$ use $-B_iU$. The remaining pieces after the specified prior visit use ordinary actions, costing at least $-3P(j-l+1)^\beta U$ by (27), also if this step has no visit. By the upper bound $V_l\ge V_{j-1}+(j-1-l)H_1 U/2$. This gives (28).

Set $S_*=4B_1mU$ and target $(-S_*+\omega)j/m$. Choose strength one if at or below target at the preceding anchor, and strength two otherwise. The target saving per step lies between $3B_1 U$ and $5B_1 U$. The error moves toward zero with overshoot at most $3B_2 U$, so
$$
                  |V_j-(-S_*+\omega)j/m|\le3B_2 U.                 \tag{29}
$$
The choices in the two tubes can be made together. In particular $S_*>T_{45}$ and $100 B_2 U<\delta_*$ by (26).

For a general path group visits into runs in one tube without leaving that tube. There are finitely many runs by continuity and the fixed margin from the boxes. A run in tube $i$ from step $a'$ through step $b'$ costs at least
$$
        (-S_*+\omega_i)(b'-a'+1)/m-10B_2 U
$$
by appending connectors and (29). For a gap between runs put $j=a'_{\rm next}-b'-1\ge-1$ and charge its ordinary cost plus $4B_1jU$. Include also the charges $4B_1jU$ for the two unvisited ends, counting their full unused steps. Run counts and signed gap counts sum to $m$. An internal charge is bounded below by
$$
            (4B_1 j-10P(j+2)^\beta)U
$$
plus the kinetic contribution. For a return to the same tube after exit one may cut at the first tube boundary, applying (27) twice. For $j+2\ge m^{3/4}$ the lower bound exceeds $10T_{41}$ by (26). Otherwise the gap has duration at most $5m^{-1/4}$, and either a change of tubes or exit from the given tube requires a displacement at least $\sigma/20$ on a piece of this gap. The kinetic contribution exceeds $\sigma^2 m^{1/4}/10^4$, while the possible negative charge is at most $100 B_2 U$. Thus every internal charge exceeds $10T_{41}$, as does each end charge for $j\ge m^{3/4}$. Summing shows that a qualifying path must use just one run and have short unvisited ends. Keep its actual offset in (29) and the nonnegative end charges, losing at most $2D_1 m^{-1/4}+10B_2U<\delta_*$. The time and position errors are bounded by $10(1+D_1)m^{-1/4}+2W<\delta_*$. This proves all parts. $\square$

## 10. Matching the arrival profiles exactly

Set $g=1/T_{78}$, $u=-gd'$ and $W_0=\overline B(0,w_0)$ in the local coordinates. Write $\tau_1,\tau_2$ for the two tolerances in (22) and $\kappa_0=\tau_2/4$. We use $\kappa_0$ only as a slack. The band lies before $[-0.4,-0.2]$, which in turn lies before $u$.

**Lemma 15.** Under the good conditions of §9 including a passing exterior, for either permutation $\pi$, a conditional ordinary replacement of the band given its exterior has probability at least $p_1=1/T_{83}$ of both conclusions below.

* The new family $i$ arrival function on $W_0$ at $u$ equals the old family $\pi i$ arrival function up to a constant.
* Every new path of slack at most $\kappa_0$ in either family passes inside $B(0,w_0/2)$ at $u$.

The assertion remains true for smaller dyadic $g$.

**Proof.** We verify the deterministic implications in *Braids* §10, because matching only to a small fixed error in the profiles would be insufficient. Every old full path of slack at most one visiting a unit neighborhood of a band endpoint position or of zero at a time in $[-2,0]$ has the bounds $D/2,K$ in §8 by Lemma 10 and the bounded translation to $y$. Its restricted slack there is at most its full slack. Thus
$$
        (A_i^-(P_k)-F_i)-(A_k^-(P_k)-F_k)\ge\tau_1/2
                           \quad(i\ne k).                            \tag{30}
$$
Otherwise a minimizing prefix from $i$ at $P_k$ followed by the old witness suffix of $k$ contradicts the first diameter bound. Also
$$
       A_j^+(Q_j)+D_{u_+,u}(Q_j,x)+C_u(x)
                  \le F_j+\tau_1/100 \quad (x\in W_0).              \tag{31}
$$
At time zero and the witness position the bound holds with $o(1)$ slack. Use the profile and chord moduli from Lemma 10 with $T_{33}(2w_0+2gd')^{1/1000}<\tau_1/1000$ for large $n$ after absorbing the witness error. At $u$ the witnesses are within $w_0/10$ by the square-root modulus. Every indicated old path of slack at most $\tau_2$ is thus within $w_0/4$ at $u$ by the second stability test.

Take the output of Lemma 14 with (25). Between the ordinary band sample and the old field the restoration bound of *Braids* §3 is at most $T_{39}$ on every subinterval by (17) and Lemma 14(1). On a subinterval of length at most $\delta_*$ this can be reduced to $T_{39}\delta_*^{.08}$. In the following comparisons write $e_0$ for accumulated small errors, always less than $\tau_2/100$. They are bounded by $1000 T_{40}(4\delta_*)^{1/1000}$ plus a fixed multiple of the $o(1)$ witness slacks. This follows by the preceding restoration estimate, the grid approximation, Lemma 14 and the profile moduli of Lemma 10 at radius $T_{35}+10$. All comparisons use fewer than 100 values or subintervals.

The trial along the prescribed crossing gives $F'_i\le F_i-S_*+e_0$, and via each $x\in W_0$ gives the same upper bound with an extra $\tau_1/100$ by (31). Any new path of total at most $F_i-S_*+\tau_1/10$ must visit a box by restoration. Write its first and last visits as $(a',x'),(b',y')$. Its prefix and suffix including price cost at least
$$
               A^i_{a'}(x')+C_{b'}(y')-2T_{39}\ge F_i-T_{40}.
$$
The second bound uses the oscillation from the old witness on the bounded band range. Hence Lemma 14(3) applies. For the identified tube $k$, $j=\pi k$, the short-end restoration gives the lower total
$$
 A_i^-(P_k)-S_*+\omega_{kj}+C_{u_+}(Q_j)-e_0
 \ \ge\ F_i-S_*+(A_i^-(P_k)-F_i)-(A_k^-(P_k)-F_k)-e_0 .
$$
Equation (30) forces $k=i$. Restore the suffix from the last visit onward to the old field and prepend the minimizing old prefix there from $j=\pi i$. If the new total was at most $F_i-S_*+\lambda$ with $\lambda\le\tau_1/10$, this gives an old path of slack at most $\lambda+e_0$ by subtracting the new prefix and run lower bounds and using (25). It visits near $Q_j$ and is unchanged from the end of the band onward. For new slack at most $\kappa_0$ this proves the second conclusion.

Now complete any new optimal prefix to $x\in W_0$ optimally. Its restored old path has slack less than $\tau_1$ by (31). A completed old optimal prefix from $j$ to any $y'\in W_0$ has the same property. Both paths qualify for the first stability test and hence meet in $[-0.4,-0.2]$. On this part the fields agree. Splicing at the meeting gives
$$
       (A^i_u)'(y')+A^j_u(x)\le (A^i_u)'(x)+A^j_u(y').
$$
Reverse $x,y'$ for equality. This proves the first conclusion for every point of the window. The density and success probability in Lemma 14 give the bound $p_1$ for an ordinary draw. The curves can be chosen from the finite menu at the given input. The offsets influence only a finite sequence of strength choices, already paid for in the density estimate. $\square$


## 11. Counting missed exchanges and finishing Theorem 1

At each site separately, independently choose one of the $N_0$ bands uniformly at every coarse radius. In each chosen band add a spare sample, conditionally independent given its exterior. Different bands use independent kernels. Given all these exteriors in their respective bands and the time pieces left over, we have independent pairs of identically distributed conditional samples. Let $\sigma_r$ interchange the original and spare at $r$. Assignment zero is the original field, and assignment one at $r$ uses just this swap. This is the paired construction of *Braids* §11.

### 11.1. A symmetric decision

Use the inner cylinder $H_r$ with times $[u,0]$ and open spatial ball of radius one in site units. Let $K_r$ require that the two assignments' window arrivals agree up to constants in exchanged order, and in **each** assignment require the following property of the exterior of $H_r$.

For almost every completion whose corrections on all subintervals in $[u,0]$ between points of norm at most one have absolute value at most $\kappa_0/16$, every full path of slack at most $\kappa_0/2$ in either family uses $W_0$ at $u$.

This is an exterior event by conditional probability. A sufficient condition is one completion obeying that correction bound with all paths of slack at most $\kappa_0$ using $B(0,w_0/2)$ there. Indeed restoring in either direction costs at most $\kappa_0/8$ and keeps the position at $u$. The statement uses completions agreeing on the exterior action data. Conditional laws can be taken supported on these fibers almost surely.

Write $g=2^{-m_0}$ and $\bar Z_j^-$ for the maximum of the original negative-shell coefficient and that with its spare band substituted, using just the original if there is no such band. Set
$$
 A_r^*=\bigcap_{j\ge k+m_0}\{\bar Z_j^-\le T_{34}2^{(j-k)/100}\},
 \qquad G_r^*=K_r\cap A_r^* .
$$
The inner test implies the required correction bound by (17), since $T_{34}^{100}(2g)^{.08}(1+\log4)^2<\kappa_0/16$. It applies to both assignments. Hence on success $G_r^*$ the paths have the claimed confinement, almost surely. All uses here are on ordinary marginals, and there are finitely many swaps for each fixed $n$.

Use lists of decreasing radii whose labels differ successively by at least $B=T_{85}$. Then every later band cylinder lies inside the earlier inner cylinder by (10), (26) and the spatial radius $T_{35}+2$. Swap the first successful pair, with the identity if none succeeds. This is a measure-preserving involution. Indeed a given swap preserves its own success by symmetry and preserves all earlier decisions because their exteriors are unchanged and their coefficient maxima are symmetric. By item 3 of §7 the signed contribution reverses on success. Here $30B_h/R(r)=o(1)$ on the coarse range and $u<t$ in original time. The exceptions in (19) and its transfer property still have negligible cost after summation by invariance.

### 11.2. Availability of a change

To estimate the mass before the first success, renew **both** members of the pair at $r$ from their common conditional law, keeping the exterior. Write $\Xi_r$ for the kernel, which preserves the joint law. Define
$$
 P_r^*=\{\bar Z_k^-\le T_{34}2^{B/100}\},\qquad
 p_2=p_1^2/2,\qquad c_4=1/(4N_0).
$$
Call $r$ available when the following conditions hold.

* $A_r^*,P_r^*$ hold and (15) with $Z=T_{34}$ holds for the original shells outside the inner test.
* With conditional probability at least $p_2$, the renewal satisfies $P_r^*$ and $K_r$, and its assignment zero agrees on the window with the original assignment zero in direct order up to additive constants.

Only the symmetric inner test needs the interior of $H_r$. In particular such an earlier availability decision is unaffected by a renewal at a later label when that later $P_r^*$ holds before and after the renewal. At the changed shell both versions of the earlier inner bound then pass. The earlier conditional test integrates only the earlier chosen pair, with the relevant earlier exterior and window observations fixed.

**Lemma 16.** There is a retained set $\mathcal U$ of fields, sites and auxiliary data with
$$
             \mathfrak m(\mathcal U^c)
                    \le C_\eta M_h n h^{1/T_{80}-3\eta}.            \tag{32}
$$
At positive mass on $\mathcal U$ at least fraction $c_4$ of the coarse radii are available. For any spaced list, at an available entry before the first success, with conditional probability at least $p_2/2$ renewal makes that entry the first success, keeps $\Lambda_o$ unchanged and preserves all earlier availability decisions.

**Proof.** Apply Lemmas 9, 12 and 13, and the separation bound of §9. The union over $N_0$ band exterior failures in one shell has probability at most $T_{31}/T_{34}$ by Lemma 14. These tests are in disjoint time shells, so (16) applies. Thus outside the stated costs at least $9/10$ of the radii have at least one band usable in Lemma 15. Given the original field and site, independent choices hit such a band on at least fraction $1/(2N_0)$ of all coarse radii except on probability at most $\exp(-c_R n/(50N_0))$ by the binomial bound. Multiply by (21), since the choice did not change the original weight.

By Lemma 9 with the spare maxima the first condition of availability holds off fraction $1/(10N_0)$, up to the stated errors. On a usable chosen band with $A_r^*$ true, the two independent renewed assignments give direct and exchanged matches to the old profiles with probability at least $p_1^2$ by Lemma 15. Both have the stronger confinement, so the exterior tests hold. To keep $P_r^*$ as well, the mean probability that it fails after renewal is bounded by
$$
                2\exp[-(T_{34}2^{B/100})^{1/4}]
$$
by invariance. Markov at $p_1^2/2$ makes the probability of exceeding that conditional failure threshold below $1/T_{34}$. These conditional probabilities are single-shell tests, so (16) removes at most another fraction $1/(10N_0)$ except for the allowed mass. This proves the availability count. All the displayed exponential errors, including the chain error in (24), have at least the power in (32).

At every available radius the complete original bound (15) holds with $T_{34}$. At the site time all paths of slack at most $30B_h$ are within $2h^{1/100}+2d_h$ of the site position by Lemma 12. This is $o(w(r))$ by (10) and $r\ge h^{1/200}$. Bound their displacement back to $u$ by the local square-root estimate of Lemma 10, now with constant at most $T_{35}$ for visits in the unit ball with $Z=T_{34}$, using its proof. Thus they use $W_0$. This part applies even when availability was achieved without the stability hypotheses at that particular radius.

On the renewal event in the second condition the original and new assignments zero therefore have the transfer property of §7, in direct order. The inner test is unchanged, and earlier successes and availabilities are preserved as explained above. The exceptional probability that some renewal has conditional probability greater than $p_2/2$ of violating the simultaneous good estimates of §7 is negligible, by invariance, Markov and the union over at most $n$ labels. Remove it. The resulting conditional success probability is at least $p_2/2$. This proves the lemma. $\square$

### 11.3. Summing the changes

For a fixed spaced list of $J$ entries let $j_*$ denote the first success, or $J+1$ if there is none. Write $a_j$ for the number of available entries strictly before $j$, and $L_j$ for availability at $j$. Set $q_*=1+1/T_{86}$. Lemma 16 and invariance under renewal applied to the nonnegative weight $\Lambda_o\mathbf1_{\{j_*=j\}}q_*^{a_j}$ give
$$
 \mathfrak m(\mathbf1_{\mathcal U}\mathbf1_{\{j_*>j\}}
                         \mathbf1_{L_j}q_*^{a_j})
 \le (2/p_2)\mathfrak m(\mathbf1_{\{j_*=j\}}q_*^{a_j}).
$$
On summing the left-hand geometric series and using disjointness on the right,
$$
 \mathfrak m(q_*^{a_{j_*}})\le\mathfrak m(1)
      +(q_*-1)(2/p_2)\mathfrak m(q_*^{a_{j_*}})
      +q_*^n\mathfrak m(\mathcal U^c).
$$
The middle coefficient is below $1/2$ and $\log_2 q_*<1/T_{80}$, so (21) and (32) give
$$
                 \mathfrak m(q_*^{a_{j_*}})
                            \le C_\eta M_h n h^{-3\eta}.              \tag{33}
$$

Partition the decreasing coarse records into consecutive blocks of $L=\lceil 8B/c_4\rceil$ entries and discard the last incomplete block. Select one entry uniformly from the first $L-B$ entries of each full block, independently of everything else. The list is spaced and $J\ge c_R n/(2L)$ for large $n$. On $\mathcal U$ the conditional mean of $a_{J+1}$ over lists is at least $c_4 J/2$ since at most $B$ entries per block and one remainder were discarded. Its probability of falling below $c_4 J/4$ is at most $e^{-c_4J/16}$. On a miss above this threshold apply (33). If $\mathbb E_*$ averages over lists, then
$$
 \mathbb E_*\mathfrak m(j_*=J+1)
             \le C_\eta M_h n h^{1/T_{90}-3\eta}.                    \tag{34}
$$
Indeed $c_4 c_R/(32L)>1/T_{90}$ and $c_4 c_R\log q_* /(8L)>1/T_{90}$, using $\log q_*\ge 1/(2T_{86})$ and $L\le T_{86}$. The error (32) also fits. This step averages the choice of a list after estimating its moment under the weighted law.

**Completion of the proof of Theorem 1.** On each fixed list the signed expectation on success cancels under the involution of §11.1, up to negligible errors. The sum in (19) does not depend on the auxiliary list. Taking $\eta=1/T_{92}$ in (34) gives locally uniformly in $q_0>0$
$$
 \left|\frac{d}{dq_0}\mathop{\rm Cov}(F_1,F_2)\right|
 \le C_\eta L_h^{A_2+A_3} n
               h^{\,1/T_{90}-3/T_{92}-3/T_{100}}+O(h^5)
       \longrightarrow0.                                           \tag{35}
$$
This is where the effective constants are needed. All thresholds on how small $h$ must be may depend on the law and the fixed separation interval.

Integrate on any such interval. As the price steepness tends to infinity the minima converge in $L^2$ to $V(0),V(q_0 e)$ with $V(x)=\min_y D_{0,1}(x,y)$ by the global bounds of *Braids* §6. Thus their limiting covariance is constant at positive separations. It tends to zero at infinity by approximating $V$ in $L^2$ by truncated minima on bounded spatial cylinders and using spatial independence. By mean square continuity at separation zero this gives zero variance for $V(0)$. If the constant value is $c$, affine invariance gives simultaneously for rational vectors $v$
$$
              \min_y(D_{0,1}(0,y)+v\cdot y+|v|^2/2)=c
$$
almost surely. Any optimizer at $v=0$ must therefore be zero, by testing all such $v$. The axial cost is deterministic, contradicting (8) and the nonnegative mean at the record one. This proves (1). $\square$

### Constant audit

The table gives bounds needed for the exponent, with extra room in the index of the last row.

| Quantity | Bound | Source in this proof |
|---|---:|---|
| Probability and saving at a record | $\ge T_5^{-1}$ | (3), Lemma 4 |
| Envelope ratio prefactor | $\le T_7$ | Lemma 5 |
| Fraction of coarse labels among $n$ | $\ge T_9^{-1}$ | §4 |
| Coarse regularity and augmented regularity bounds | $T_{12},T_{34}$ | Lemma 9 |
| Mark count and reciprocal conditional probability | $\le T_{22}$ | Lemma 11 |
| Spatial separation, number of bands | $1/T_{29},T_{31}$ | §9 |
| Two stability slacks | $1/T_{52},1/T_{75}$ | Lemma 8, (22) |
| Chain loss before fine counting | $\le C_\eta h^{1/T_{78}}$ | Lemma 13 |
| Probability of each prescribed assignment | $\ge1/T_{83}$ | Lemmas 14–15 |
| Spacing and moment parameter | $T_{85},1+1/T_{86}$ | §11 |
| Power gained before fine counting | $1/T_{90}$ | (34) |
| Fine loss and exponent deficit in (35) | $3/T_{92},3/T_{100}$ | (4), (19), (35) |

The most costly uses of the library are the disjoint-path comparison, the signed localization with its exact window transfer and the existence of the upper extremizer. None is claimed as a new argument here. The numerical estimates above use subdivision, cutting and exchange in their directed units. No effective microscopic convergence rate is invoked.


## 12. A uniform estimate at the terminal heavy cell

Return to standard deviation units $q(s)$, $w(s)=\sqrt{s q(s)}$ and the stationary experiment of Corollary 2. Write $A=H_D$, $G(x)=D_{0,1}(x,0)$ and $Y=\arg\min(A+G)$. We now use *Rays* A–B, the uniform power and motion estimates in *Midpoints* §2, the uniform confined fast connection in *Delta* §2 and the short fast trips in *Pairs* §4. In particular write
$$
 c(t/s)^\sigma\le q(t)/q(s)\le C(t/s)^\rho,\qquad
                  0<\sigma\le\rho<1/3,\quad t\ge s>0.
$$
No constant from this section enters (1). At each $0<s\le1$ let $\mathcal Q_s$ be a mesh of width $w(s)$ with deterministic origin. Put
$$
 M_p(s)=\mathbb E\sum_{Q\in\mathcal Q_s}\mu(Q)^p,\qquad
 d\widehat\nu_{p,s}
       =\frac{\mu(Q_s(Y))^{p-1}}{M_p(s)}\,d\mathbb P,\qquad 1\le p<\infty .
                                                                         \tag{36}
$$
This is a law on one actual winner and both fields. Its marginal on the retained field and the cell is the $p$th power weighting. At $p=2$ it is the one-fresh-arm marginal of the terminal collision law. Conditional on $A,Q$ the fresh sample is ordinary conditional on winning in $Q$.

The next result addresses a different difficulty from (35). The probability of a particular terminal square under (36) can be very small. The visit estimate below recovers the normalizing moment in the numerator of the local failure bounds.

**Theorem 17.** For any fixed $p\ge1$ and $R\ge1$, use coordinates at the center $z$ of the winning square with units $w(s),q(s)$. For $U=A,G$ put
$$
              U_z(x)=\frac{U(z+w(s)x)-U(Y)}{q(s)} .
$$
Uniformly over $s$ and normalized laws, the variables
$$
 \max_{U=A,G}\sup_{x\in\mathbb R^2}\frac{|U_z(x)|}{1+|x|^2},
 \qquad
 \sup_{|u|\le R}
   \log_+\frac{\mu(Q_s(Y))}{\mu(B(z+w(s)u,w(s)/R))}
                                                                         \tag{37}
$$
have every finite moment under $\widehat\nu_{p,s}$. A zero denominator in the logarithm means infinity. One may also take the supremum of the displacement from $z$ in width units up to depth $s$ on either selected arm.

This removes the resolution logarithm in Track 225 Theorem 3 for the stationary price and controls both signs. The second assertion concerns the actual conditional winner law, including disks in neighboring squares, and applies at a fixed terminal scale even with real powers of the mass. Constants can depend on $p,R$ and the moment order. No numerical size for a child fraction is inferred.

### 12.1. Closing a visit estimate by changing the observation scale

Orient each arm from the cut into positive depth. In the retained arm take a calibrated zero-slope ray from $Y$ into the past. In the fresh arm take the geodesic from $Y$ to the destination. Use measurable choices. The existence and calibration follow from *Rays* A–B and its eternal solution construction. We only need a path realizing the optimal price along its prefix. All the bounds below apply to any such choice. Write $\mathcal A$ for the complete retained data. For either chosen arm define
$$
 v_z(s)=\mathbb P\{X\text{ visits }\overline B(z,2w(s))
                     \text{ by depth }s\mid\mathcal A\},\qquad
 N_p(s)=\left(\sum_z\mathbb E v_z(s)^p\right)^{1/p},                  \tag{38}
$$
summing over the mesh centers. The fresh sample remains random in (38) even when $X$ is in the retained arm. In estimates of norms below use counting measure on the centers and probability on $\mathcal A$.

**Lemma 18.** In both cases,
$$
                          N_p(s)\le C_p M_p(s)^{1/p}.                  \tag{39}
$$
In addition, suppose $E_z$ is an event in the chosen arm using only the confined actions through depth $s$ in the closed ball of radius $R w(s)$ about $z$, with $\sup_z\mathbb P(E_z)\le u$. For any fixed $0<\epsilon<1$ the joint visit-and-event probabilities given $\mathcal A$ have norm bounded by
$$
 C_{p,\epsilon}(1+R)^4 u^{(1-\epsilon)/p} M_p(s)^{1/p}.
                                                                      \tag{40}
$$

**Proof.** Two comparisons for the norms will be used. For $s\le t\le1$,
$$
 \frac{M_p(t)^{1/p}}{M_p(s)^{1/p}}\le C_p(t/s)^2,\qquad
                          M_p(s)^{1/p}\ge c_p s^2.                   \tag{41}
$$
Indeed the number of fine cells meeting a coarse cell is at most $C(t/s)^2$ and the reverse multiplicity bounded, even allowing a reversal of comparable widths. Use the triangle inequality or the row and column sums of this incidence matrix. The lower bound follows from localization on a fixed ball and Jensen. For $R'\ge1$ the norm, on the $s$-grid, of the conditional probabilities of a visit through $t$ in radius $R'w(t)$ is at most
$$
                       C(1+R')^2(t/s)^2 N_p(t).                     \tag{42}
$$
Cover by the balls of (38) on the $t$-grid. Each row has at most $C(1+R')^2$ entries and each column at most $C(1+R')^2(t/s)^2$. The same covering with initial positions in place of visits uses $M_p(t)^{1/p}$.

Here is the first good length argument used for (38). In $s$ units centered at $z$ write $Q(a)=q(sa)/q(s)$ and $W(a)=w(sa)/w(s)$ just in this section. On a visit let $k$ be the first integer $k\ge0$ at which, for $m=8^k$,
$$
 \sup_{0\le v\le m}|X_v|\le D_* W(m),\qquad
              \text{action on }[0,m]\ \ge -D_* Q(m).                \tag{43}
$$
Use only $k\le K_s=\lfloor\log_8(1/s)\rfloor$ initially. For the stationary arm we may continue to infinity. For every $A_*>0$ we can take $D_*$ so that a first success at $k$ implies a local event of probability at most $C_{A_*}8^{-A_*k}$, using the chosen arm up to $m$ in radius
$$
                       C_{A_*}(1+k)^C W(m).                          \tag{44}
$$
The polynomial exponent can be fixed independently of $A_*$. In the finite arm the norm of the probabilities of visits with no success through $K_s$ is at most $C_{B,p}s^B M_p(s)^{1/p}$ on increasing $A_*$. In the stationary arm a success occurs almost surely.

We give details about the fact that the visit is allowed to be at positive depth, as well as about the local nature of the event. Use annuli $[0,1]$ and $[8^{i-1},8^i]$ for $1\le i\le k$. The short-interval correction coefficients in their own units have uniform stretched exponential tails and are independent. Except on probability $C_{A_*}8^{-A_*k}$ some $j\in[k/4,k/2]$ has every coefficient bounded by $L_0 8^{\epsilon_1|i-j|}$, with $\epsilon_1>0$ small compared with $\sigma,1-\rho$ and $L_0$ large depending on $A_*$. This follows from the count of spoiled labels in Lemma 9 with the stretched exponential tail in place of (6), or Track 223 Lemma 4. In units at $a=8^j$ a geodesic ending at time $m/a$ in radius $D_* W(m)/W(a)$ has terminal position divided by duration at most $C D_*(m/a)^{-(1-\rho)/2}$. This is at most one for large $k$ after fixing $D_*$. The visited point is bounded in these units and its time is at most $1/a$.

For completeness, write $x$ for the possibly unknown initial position in $a$ units. The velocity descent in Track 177 §10.1 then gives bounded $x$ as follows. On a prefix of length $b'\ge1$ ending with average velocity $v_{b'}$, the kinetic excess at a cut is at most
$$
                C (b')^{\,\gamma}(1+|x|+|v_{b'}|^2),\qquad\gamma<1 .
$$
Indeed the annular error sum before absorption is at most $C (b')^{\rho+\epsilon_1}$ times a fixed power of $1+\log(2+b'+|x|+|v_{b'}|+E)$ with kinetic excess $E$. Use a chord trial and absorb the excess logarithm, slightly increasing the power of $b'$. This also works at cuts in the innermost interval. At comparable lengths the speed difference is bounded by $C (b')^{-(1-\gamma)/2}(1+\sqrt{|x|}+|v_{b'}|)$. Descend by halving to length one. The product of the factors $1+C (b')^{-(1-\gamma)/2}$ is bounded. Hence $|v_1|\le C(1+\sqrt{|x|}+|x|a/m)$. Cutting at the visit now yields $|x|\le C(1+\sqrt{|x|}+|x|a/m)$, using the kinetic excess at length one. Thus $x$ is bounded independently of $D_*$ for large $k$. The same cut estimate bounds the whole unit prefix and its action in these units. Choose $D_*$ larger than these bounds, then increase the lower cutoff on $k$ as needed. This proves an earlier success at $j$, contradicting a first success at $k$. All comparisons hold simultaneously for eligible geodesics.

For a certificate use existence of a confined geodesic satisfying the visit and the specified first success in the ball (44). The real witness qualifies. Except with probability $C_{A_*}8^{-A_* k}$ the unrestricted geodesics between all endpoints in radius $D_*W(m)$ stay inside that ball by the simultaneous motion bound in $m$ units. Thus a confined minimizer there with those endpoints is an unrestricted geodesic, and the preceding argument applies. The certificate is measurable in the confined actions by the compact action convention of *Braids* §3. Bounded $k$ are covered by increasing the constant. For the stationary ray include **all** annuli $i>k$ in the coefficient test. The extra terms are summable by their distance from $[k/4,k/2]$. At the passing $j$ descend from arbitrarily large terminal depths with speed tending to zero in the fixed $a$ units. This proves success almost surely without imposing a rate of convergence to the limiting velocity.

For the finite arm use $m=8^{K_s}$, with $sm\in(1/8,1]$, and include the remaining segment up to depth one in the last annular bound (one extra annulus up to $8m$ suffices). For $|z|\le s^{-\epsilon_2}$ in the original coordinates, with $\epsilon_2<(1-\rho)/8$, the destination divided by duration in $a$ units is bounded by $C s^{-\epsilon_2}(sa)^{(1-\rho)/2}$, at most one eventually. The argument gives the asserted arbitrarily high power on no success. There are polynomially many such centers. For the others sum the ordinary visit probabilities using the stretched exponential tail of the entire unit winning path. This bounds also the sum of $p$th powers of the conditional probabilities. Use (41). For $s$ bounded away from zero increase the constants. The selected stationary ray through depth one also has stretched exponential radius in ordinary units. For starts in a unit ball apply the end bound of *Rays* §2 with terminal velocity tending to zero, and cut once to control the segment. For starts in radius $L$ use a translated cover by $C(1+L)^2$ unit balls and the ordinary winner tail outside radius $L$. In particular $N_p(s)$ is bounded on each compact subinterval of $(0,1]$ and grows at most polynomially at zero.

**Payment by a larger visit.** Fix a first $k$ and condition on the time exterior through $m$ and the actions avoiding an open ball of radius $R'W(m)$ there, where
$$
                  R'=C_{A_*}(1+k)^C+C(1+R)
$$
is large enough to have a margin around (44), the extra event and the fixed fast connections below. Use the time exterior in the chosen arm, retaining the other arm for the comparison. If a realization with (43) and the visit has positive conditional probability, a confined crossing between **every** pair of endpoints in radius $D_*W(m)$ with cost below $-(D_*+1)Q(m)$ forces a visit to the enlarged ball. Such a simultaneous offer costs probability at least $p_*>0$ by the construction of *Delta* §2 and separation. For uniformity over the normalized family, work in the units of $sm$. On the first and last thirds require bounded connections between the endpoint window and zero, confined to a fixed larger ball. Each requirement has probability at least $1/2$ by the simultaneous correction estimate and the kinetic exit bound. In the middle third use the axial confined trip of *Pairs* at a fixed sufficiently large strength to beat both connection costs and $D_*+1$. The powers at duration $1/3$ and the uniform fast tail give a fixed positive lower bound. Increase the radius before defining the exterior. The three time pieces are independent. Keep the witness's endpoints and the exterior continuation. A trip avoiding the enlarged ball cannot beat this trial because it had the same action and was available in the witnessing realization. For the stationary arm keep the incoming price at depth $m$, up to a common additive constant. This argument works for conditional samples of a common exterior and does not condition the offer on the certificate.

Let $v_{z,k,E}$ denote the conditional probability given $\mathcal A$ of the visit, first $k$ and $E_z$, and $v_z'$ the enlarged visit probability through $sm$. We claim
$$
 \mathbb E v_{z,k,E}^{\,p}
 \le C_{A_*,p}
           \min(u,C_{A_*}8^{-A_* k})\,\mathbb E (v_z')^p .           \tag{45}
$$
For the fresh arm condition also on $\mathcal A$. The certificate and $E_z$ together are independent of the chosen exterior, with probability bounded by the minimum. The conditional witness indicator is bounded by the conditional enlarged visit probability divided by $p_*$. Integrate and raise to $p$, using that the minimum is at most one. For the retained arm write $b$ for the conditional probability over fresh samples, with the retained exterior fixed, that the first-$k$ witness has positive conditional probability in a retained filling. Then $v_{z,k,E}$ is at most $b$ times the indicator of the local certificate intersected with $E_z$. On the simultaneous offer $v_z'\ge b$ almost surely by the comparison for each fresh sample and Fubini. Thus conditionally on the retained exterior the $p$th moment on the left is at most $b^p$ times the minimum, and the enlarged one is at least $p_* b^p$. This proves (45) for noninteger powers too.

**Absorption.** First take $E_z$ certain, $R=1$. For the retained arm, terms $k>K_s$ can be discarded into the same no-success error as follows. At a fixed center the event of no success through $K_s$ has probability $O_{A_*}(8^{-A_* K_s})$ by the infinite-annulus argument above. Use the same polynomial window and far-center estimate as in the finite arm. For $k\le K_s$ take the norm in (45) and apply (42) at $t=s8^k$. For $k<k_0$ a better bound uses just (43), which puts the initial position inside radius $D_* w(t)$. Equations (41)–(42) therefore give
$$
 \frac{N_p(s)}{M_p(s)^{1/p}}\le C_{k_0,p,A_*}
       +C_{p,A_*}\sum_{k=k_0}^{K_s}
            (1+k)^C8^{(4-A_*/p)k}\frac{N_p(s8^k)}{M_p(s8^k)^{1/p}} .
                                                                         \tag{46}
$$
Take $A_*>10p$, then $k_0$ so large the full coefficient sum is below $1/2$. Take the supremum on $s\in[s_0,1]$, finite for every $s_0>0$, and absorb. Sending $s_0$ down proves (39). This is the step removing the logarithmic enlargement in a simultaneous motion cutoff.

For (40) use (45) at all $k\le K_s$ with the minimum bounded by $u^{1-\epsilon}(C_{A_*}8^{-A_*k})^\epsilon$ and increase $A_*$ after fixing $\epsilon,p$. Apply (39), (41)–(42) and sum. In either arm the remaining event of a visit, $E_z$ and no success through $K_s$ has conditional probabilities with norm at most $C_{B,p}s^B M_p(s)^{1/p}$ for arbitrary prescribed $B$ by increasing $A_*$. Their norm to the $p$th power is also bounded by
$$
 \sum_z\min(u,C e^{-c|z|^c})\le C_\epsilon s^{-2}u^{1-\epsilon/2}
$$
by the ordinary position estimate and interpolation in the minimum. Take weight $\epsilon/2$ on the first norm bound and $1-\epsilon/2$ on the second. By (41) sufficiently large $B$ absorbs all powers of $1/s$ after division by $M_p(s)^{1/p}$. This proves (40). $\square$

### 12.2. Proof of Theorem 17

Write $z(Y)$ for the winning center. Hölder over $\mathcal A$ and the mesh in (40), pairing the conditional probabilities with $\mu(Q_z)^{p-1}$, gives
$$
 \widehat\nu_{p,s}(E_{z(Y)})\le C_{p,\epsilon}(1+R)^4 u^{(1-\epsilon)/p}.
                                                                         \tag{47}
$$
Indeed the visit at that center occurs at time zero. At $p=1$ the multiplier is one. The same calculation with (45) and (39)–(42) bounds the probability of a first $k$ at that center by $C_{A_*,p}(1+k)^C8^{(4-A_*/p)k}$ for $k\le K_s$. On that event the displacement through unit depth in $s$ units is at most $C D_*8^k$. For any prescribed moment choose $A_*$ large. On no success through $K_s$ the tilted probability is $O_B(s^B)$ with $B$ as large as needed. The displacement itself has moments of every order with at worst polynomial growth in $1/s$ under the tilt by (41), the ordinary unit path tail and $w(s)\ge c s^{(1+\rho)/2}$. Cauchy–Schwarz treats this last event. Thus the displacement has the stated uniform moments.

In the same units on either arm let $H$ be the least number at least one with
$$
 |S_{a,b}(x,y)|\le H(1+|x|+|y|)\qquad(0\le a<b\le1).                 \tag{48}
$$
It too has every finite moment. Here are details of localization as in Track 223 §9.2. Test $H>v\ge1$ on shells $L\le1+|x|+|y|<2L$ with $L$ dyadic. An upper violation implies a cost confined to the ball of radius $J=100(v+L)^2$ exceeding the kinetic cost by more than $vL$. Its probability at a deterministic center is at most $C\exp(-c(v+L)^c)$ by *Midpoints* §2. Indeed the unrestricted error has this tail and an exit of a geodesic would require compensation of kinetic excess of order $J^2$ by corrections on the two parts and the whole chord. The estimate is simultaneous because $Q(l)(1+|\log l|)^C$ is bounded for $l\le1$. One may use rational witnesses of unrestricted strict violations for the upper test. A lower violation has a confined witness in radius $J$ or one in radius $2^{j+1}J$ reaching $2^jJ$ for some $j\ge0$. Use the unrestricted lower bound in the first case and the kinetic excess at a cut at radius $2^jJ$ in the second, giving respective bounds $C\exp(-c(v+L)^c)$ and $C\exp(-c(2^jJ)^c)$. All tests use confined actions. Sum (47) against these tails.

For either $U$ use the selected prefix ending at $X_1$ and reconnect from $x$ to $X_1$, keeping the continuation. Calibration gives
$$
 U_z(x)\le |x-X_1|^2/2+
                 H(2+|x|+|(Y-z)/w(s)|+2|X_1|).
$$
Since $A_z(x)+G_z(x)\ge0$, each upper bound gives a lower bound for the other price. This proves the first assertion of (37). In particular we have simultaneous bounds with every finite moment for both signs even though the retained profile at the chosen center has been biased by the power $p$.

For the other assertion condition on $\mathcal A,Q_z$. Call a fresh sample good when the first variable of (37), the fresh displacement and the fresh $H$ are all at most $v$, where $v\ge2$. Except on marginal probability at most $C_{p,N}v^{-N}$ under (36), at least half the conditional winning mass in $Q_z$ is good. This follows by Markov for the conditional bad fraction. Fix such a retained realization and square. In $s$ units prescribe a target $u$ in radius $R+1$ and a desired radius $\xi=1/(2R)$. In the fresh arm apply the lowering coupling of *Braids* §3 over $[0,\tau]$ in the open ball of radius $\xi/4$ at $u$ for a trip from $u$ to itself of cost at most $-M$ confined to radius $\xi/8$.

Here $M=C_R(1+v)^4$ suffices for strict improvement. Start at $u$, take the trip, connect to the old $X_1$ and use the old continuation. The price difference, the connector for $\tau<1/2$ and the negative of the old prefix cost are bounded above in sum by $C'_R(1+v)^3$ by the good bounds. Every new minimizer must therefore enter the closed modification ball by depth $\tau$. If its start $x$ is at distance at least $\xi$ from $u$, its first touch $w$ at depth $a$ costs, including the price relative to the old winning price, at least
$$
 -v(1+|x|^2)+|x-w|^2/(2a)-v(1+|x|+|w|).
$$
The action up to first touch is unchanged. Starting at $w$ and returning there by $a$ costs at most $C_R v$ by the price bound, (48) and ordering. The lower bound is larger for all $0<a\le\tau$ as soon as $\tau$ is sufficiently small polynomially in $1/(1+v)$, since $|x-w|\ge3\xi/4$.

Choose $\tau=c_R(1+v)^{-C}$ small enough also that $h=M/Q(\tau)$ is large and $hW(\tau)=M\sqrt{\tau/Q(\tau)}\le \xi/2$. This uses the power bounds. By *Pairs*, “Short fast trips”, and its §2 fast tail the conditioning probability is at least $\tfrac12\mathbb P(Z_1\le-h)$ in $\tau$ units, hence at least $\exp(-C_R(1+v)^C)$. The output law is dominated by the ordinary law times the reciprocal of this probability. Consequently
$$
 \mu(B(z+w(s)u,w(s)\xi))
       \ge \tfrac12 e^{-C_R(1+v)^C}\mu(Q_z).
$$
One can take a countable dense set of $u$ and then double the radii. The discarded marginal probability was $O_{p,N}(v^{-N})$ for arbitrary $N$. This proves (37). $\square$

**Corollary 19.** For the stationary price and each fixed $p>1$ there is $c_p>0$ such that at every dyadic level
$$
 \mathbb E\sum_{Q\in\mathcal D_{l+1}}\mu(Q)^p
 \ \le\ (1-c_p)\,\mathbb E\sum_{Q\in\mathcal D_l}\mu(Q)^p .           \tag{49}
$$
More precisely the minimum of the four child fractions has negative logarithm with all finite moments under the terminal $p$th power law on the parent. The analogous statement holds for any fixed finite depth and bounded collection of neighbors.

**Proof.** Solve $w(s)=2^{-l}$ by continuity. Place a disk strictly inside each specified square and apply (37). On a set of terminal probability at least $1/2$ every child has fraction at least some $\lambda_p>0$. The sum of the $p$th powers of the fractions there is at most $(1-3\lambda_p)^{p-1}$. On the complement use one. $\square$

The qualification about the terminal level matters. Under collision selection at level $n$ a parent $Q$ at level $l<n$ is weighted by $\sum_{Q'\subset Q,\ Q'\in\mathcal D_n}\mu(Q')^2$. The extra factor relative to $\mu(Q)^2$ can range from $4^{-(n-l)}$ to one. Thus (49) does not give the triangle frequency in Track 223 Theorem 17. It supplies a uniform fixed-level estimate complementary to that track's many-level assertion.


## 13. Testing the stationary score at a rare cell

We first control an integrated response at the terminal collision, then bound its derivative and the relative Fisher information of the tilt. We restrict here to the hypotheses of *Frequencies* §2, in particular its uniform continuum construction. Fix a smooth $0\le f\le1$ equal to one on the radius-five ball and supported inside the radius-six ball. Set
$$
 f_z(x)=q(s) f((x-z)/w(s)),\qquad
 p_z(t)=\mu_{A+t f_z}(Q_z),\qquad
 L_{p,s}(t)=M_p(s)^{-1}\sum_z\mathbb E p_z(t)^p,\qquad t\ge0.       \tag{50}
$$
Each term uses its own perturbation. Heights are taken modulo constants. Let $B_z$ denote the score of the retained law in direction $f_z$, with the convention $\mathbb E D_{f_z}F=\mathbb E B_z F$. By the *Scores* theorem and the uniform version in *Frequencies*, $\|B_z\|_2$ is bounded independently of $z,s$ by recentering and changing units. Under exact scaling the squared norm equals
$$
 I\int |\widehat f(\xi)|^2|\xi|^{2+2\alpha}\,
                          \frac{d\xi}{(2\pi)^2}.
$$
Indeed $q(s)=w(s)^\alpha$ cancels the scale factor in the homogeneous norm. The full-plane equivalence for smooth shifts follows from *Translations* in that setting and *Frequencies* in the general family. In particular uniqueness at a fixed perturbation follows by absolute continuity. No assertion about a simultaneous choice of unique optimizers for every perturbation is needed.

**Theorem 20.** For $1\le p<\infty$ the nonnegative function
$$
             J_{p,s}(t)=-\frac{\sum_z\mathbb E[B_z p_z(t)^p]}{M_p(s)}
                                                                         \tag{51}
$$
is a probability density on $[0,\infty)$, with survival function $L_{p,s}$. Uniformly in the resolution, for $0<a\le1\le b'$, $0<\epsilon<1$ and $N<\infty$,
$$
 \int_0^a J_{p,s}(t)\,dt\le C_{p,\epsilon} a^{1-\epsilon},\qquad
 \int_{b'}^\infty J_{p,s}(t)\,dt\le C_{p,N}(b')^{-N}.                \tag{52}
$$
In particular the response in these units cannot collapse into an arbitrarily short interval at zero. At $t=0$ the expression in (51) is minus the mean of the selected score under (36). The constants in (52) need not stay bounded as $\epsilon\downarrow0$.

### 13.1. The derivative and the large-perturbation bound

For bounded Borel $F$ of the anchored profile,
$$
 \mathbb E F(A+t f_z)-\mathbb E F(A)
   =\int_0^t\mathbb E[B_z F(A+u f_z)]\,du .                           \tag{53}
$$
Use the fundamental theorem of calculus and the score formula for smooth cylinders. Both sides define finite signed measures tested against $F$, and smooth cylinders determine those measures. The integrand is continuous in $u$ for fixed $F$. Indeed the law translated by $u f_z$ is continuous in total variation by the score bound. Approximation by bounded continuous functions in $L^2$ of the translated law at a fixed $u$ and Cauchy–Schwarz then suffice. This justifies using (53) without any differentiability of a winning event.

An origin in $Q_z$ pays the maximal increase. If it wins after the increase then it won before, using uniqueness for the two fixed parameters. Thus $p_z(t)$ is decreasing in the sense of pairwise almost sure comparisons. Apply (53) to the $p$th power of the conditional winning probability. The resulting continuous derivative is nonpositive. For fixed $s$ the sum of absolute expectations in (51) is locally uniformly convergent by Cauchy–Schwarz, $p_z(t)\le p_z(0)$ and the stretched exponential position tail. This proves $J_{p,s}=-L_{p,s}'$. If the old winner survives, comparison with $x=z+7w(s)e_1$ gives $A_z(7e_1)+G_z(7e_1)\ge t$. Since $p_z(t)^p\le \mu(Q_z)^{p-1}p_z(t)$, Theorem 17 gives $L_{p,s}(t)\le C_{p,N}t^{-N}$. Together with $L_{p,s}(0)=1$ this proves normalization and the second estimate of (52).

### 13.2. The small-perturbation bound

By $x^p-y^p\le p x^{p-1}(x-y)$ for $0\le y\le x$, it suffices to bound the probability under (36) of losing the winning cell after adding $a f_{z(Y)}$. Work in $s$ units at that center. Discard at most $C_{p,N}v^{-N}$ probability to put the fresh displacement and the coefficient in (48) below $v\ge2$.

We give a comparison that also works with any old price $A+t f_z$ on loss to $A+(t+a) f_z$, $0<a\le1$. Denote the old price in local units by $P$, and the old path by $X$. Its start is in the square, so $|X_0|\le1/\sqrt2$. Choose $\tau=c(1+v)^{-C}<1/8$ with $C$ sufficiently large. The old winner stays within radius one through $4\tau$. Indeed comparison at a cut $b\le4\tau$ of its prefix of length one against the chord gives $|X_b-X_0|^2/(2b)\le C(1+v)^3$ under the fresh bounds. Also optimality and the trial from $x$ to $X_1$ give
$$
          P(x)-P(X_0)\ \ge\ -C(1+v)^3(1+|x|^2).
$$
The new winner on loss starts at some $|x|\ge5$ by the plateau and uniqueness. If it reaches $|w|=3/2$ at depth $b\le4\tau$, compare its prefix with the trial from $X_0$ to $w$ in the new problem. The latter pays at most one more in perturbation. But
$$
       |x-w|^2-|X_0-w|^2\ge\tfrac15(1+|x|^2)\qquad(|x|\ge5).
$$
Indeed subtract $(3/2+1/\sqrt2)^2$ from $(|x|-3/2)^2$. After division by $2b$ this dominates the possible price advantage and the two errors from (48). Thus it stays outside radius $3/2$. This argument uses no independent bound on $P$. It works with polynomial bounds in $1+v$ throughout by decreasing $\tau$ polynomially.

Keep all prices and all time layers outside $[\tau,2\tau]$ fixed. In the **old** objective let $V$ be the minimum with start in the closed winning square and path in the closed ball of radius $5/4$ on that time interval. Let $U$ be the minimum with start of norm at least five and path avoiding the open ball of radius $3/2$ on the interval. Use infinity for infeasibility. Loss on the retained good event implies
$$
                      V\le U\le V+a,\qquad V<\infty.               \tag{54}
$$
The old winner witnesses $V$ with a margin of at least $1/4$. The new winner gives the upper bound for $U$ after removing its perturbation. The two constrained tests in the layer use spatially separated action data. Conditional on the time exterior and $A$, one may realize the data for $V$ with an independent full layer while keeping the avoided data for $U$. This separation is needed because an affine motion of the entire layer need not preserve a given realization of the avoided data.

We record the regularity used on the winning segment. Measure positions and times in the units of $\tau$ within this layer, keeping the radii above expressed in the original $s$ units. Use $k=\lceil C_0(1+v)^2\rceil$ equal steps of length $l=1/(2k)$ in the middle half. With failure $O_{p,N}(v^{-N})$ under (36), the segment of interest has a node $i$ and coordinate $j$ with
$$
          |(2X_i-X_{i-1}-X_{i+1})\cdot e_j|/l\ge k^{-C_1} .        \tag{55}
$$
Here $X_i$ denotes the position at the mesh node in layer units. To see the required localization, test existence of a minimizing path confined to radius $5/4$ with endpoints and trace in radius one and with no such bend. Minimize between the given endpoints in the radius-$5/4$ ball. This is a local action event. At a deterministic center, except with probability $C\exp(-c\tau^{-c})$, every unrestricted geodesic between these endpoints lies inside radius $5/4$ by (48) in ordinary sampling and the exit excess $c/\tau$ relative to the chord. Thus the confined witness would be unrestricted. For the latter use the two-step exclusion of *Midpoints* Lemma 5.2 as in the bend test of *Pairs*. Without (55) the positions are within $C k^2 l k^{-C_1}$ of an affine line, negligible in step widths for large fixed $C_1$. Net the two line endpoints at a small fixed fraction of a step width. There are at most $C\tau^{-C} k^C$ choices. Disjoint pairs of steps exclude the prescribed three small position balls with independent probabilities bounded below by a positive constant, by shear invariance and the strict improvement in that lemma. The failure probability is at most $C\tau^{-C} k^C e^{-ck}$ plus the exit error. Apply (47) to this local test. In particular the discarded probability is relative to the tilted law.

With $U$ fixed consider (54) with a witnessing minimizer for $V$ with margin and a fixed signed bend. Translate the independent layer for $V$ by a triangle in time with height $\theta e_j$ of the favorable sign at $i$, vanishing at both neighbors and elsewhere. Piecewise affine correction invariance and time independence preserve its law. The change in the witness cost in layer units is
$$
        \theta (2X_i-X_{i-1}-X_{i+1})\cdot e_j/l+\theta^2/l .
$$
For $|\theta|\le l k^{-C_1}/2$ it is at most $-|\theta|k^{-C_1}/2$ and the path stays admissible. Use all positive multiples in magnitude of $4 k^{C_1} a/Q(\tau)$ up to that cutoff. Each image has $V<U$ and the images are disjoint. Indeed the difference of two ordered shifts would lower the earlier preimage's minimum below $U-a$ by the witness trial, contradicting (54) for the other preimage. This is the relative version of the triangular translation in *Pairs*. If there are too few multiples, one still has the direct visit bound for the **actual loss** below.

More explicitly, when there are at least two multiples, counting and summing the $4k$ signs, nodes and coordinates bounds the probability of the regular comparison at a fixed center, conditional on $A$ and integrated over time exteriors, by
$$
 C k^{C} a/Q(\tau)\ \mathbb P(V<U\mid A).
$$
At $t=0$ in the original joint realization $V<U$ forces a fresh visit to radius five by depth $2\tau$, since otherwise the actual minimizer qualifies for $U$. The right side therefore costs at most $C(1+v)^C a$ times that enlarged visit probability. With fewer multiples the prefactor can be taken at least one, and actual loss with old start in the square already forces that visit. The comparison tests defining the regular event use only the separated data even though the earlier discarded events could depend on the whole layer. We dropped the latter restrictions before counting.

Multiply by $\mu(Q_z)^{p-1}$, sum, integrate and divide by $M_p(s)$. By (39), (42) and Hölder the resulting enlarged visit factor is bounded uniformly. We have proved
$$
                    1-L_{p,s}(a)\le C_{p,N}v^{-N}+C_p(1+v)^C a .
$$
The polynomial exponent is fixed before $N$. Taking $v=2a^{-\epsilon/(2C+2)}$ and then $N$ large proves (52). $\square$


### 13.3. A conditional Lipschitz estimate up to the full moment order

One can keep the cost of the large-coefficient cases in the packing argument. The key is to prepare two possible time intervals for the bend. An error on an earlier test of regularity can then be recorded entirely outside the interval used for translation.

**Theorem 21.** For $1\le p<\infty$ put
$$
 D_z=\sup_{0\le t<t'<\infty}
                 \frac{|p_z(t')-p_z(t)|}{t'-t}.
$$
Use the continuous version given below. Then
$$
                \boxed{\quad\sum_z\mathbb E D_z^p\le C_p M_p(s).\quad}
                                                                         \tag{56}
$$
In particular at $p=2$ the conditional relative loss rate $D_z/\mu(Q_z)$ under the terminal collision law has a bounded second moment, uniformly in resolution. For $p>1$ the response in (51) satisfies
$$
       0\le J_{p,s}(t)\le C_p L_{p,s}(t)^{1-1/p}
              \le C_{p,N}(1+t)^{-N}\qquad(t\ge0,\ N<\infty).         \tag{57}
$$
At $p=1$ the response is uniformly bounded. Thus one may take exponent one in the first estimate in (52). The bound at zero controls a signed first moment. It does not assert an $L^2$ bound on the unprojected selected score.

**Proof.** Denote the fresh visit through unit depth in $s$ units to radius six by $\mathcal V_z$, and its conditional probability given $\mathcal A$ by $V_z^*$. We use the following norm, in which $d_z$ is a nonnegative function of the retained data,
$$
 \|d\|_*=\left(\frac{\sum_z\mathbb E d_z^p}{M_p(s)}\right)^{1/p}.
$$
Then $\|V^*\|_*\le C_p$ by (39) and (42).

For a fresh local test of ordinary probability at most $u$, in time through $t_0\in[s,1]$ in original units and radius $R w(t_0)$, we have
$$
 \left\|\mathbb P(\mathcal V_z\cap E_z\mid\mathcal A)\right\|_*
    \le C_p(1+R)^4(t_0/s)^4 u^{1/(2p)} .                             \tag{58}
$$
Indeed cover the visit ball by a bounded number of $t_0$-grid balls using the lower width ratio. For each center in the covering apply (40) with $\epsilon=1/2$ and a fixed enlargement of the test radius. More explicitly, group the fine centers assigned to each covering center into at most $C(t_0/s)^2$ lists, each with multiplicity one at every covering center. On each list (40) permits a different test at every center. Sum the norms and use (41). This proves (58) also when the tests refer to a time subset of the larger interval.

**Decomposing the bad events.** We construct tests with parameter $v\ge v_0\ge 2$, all with the following property. For their individual failures $E_z$ the sum of the norms
$$
                  \sum_{\text{tests}}
             \left\|\mathbb P(\mathcal V_z\cap E_z\mid\mathcal A)\right\|_*
                      \le C_{p,N} v^{-N}                            \tag{59}
$$
for arbitrary $N$. Each failure is measurable in the retained data and fresh times outside at least one of any two distinct dyadic annuli $[2^{j-1},2^j]$ in $s$ units. They are independent of the perturbation parameters.

First test $|z|s/w(s)\le v$. Otherwise $\mathcal V_z$ requires the ordinary fresh path to reach at least $|z|/2$ in original coordinates for $v\ge12$, with $|z|\ge c v s^{-(1-\rho)/2}$. The sum of the $p$th powers of the conditional probabilities in expectation is bounded by the sum of the ordinary probabilities. The stretched exponential path tail over these centers absorbs the polynomial inverse of $M_p(s)$ and all fixed powers of $v$.

Write $L_s'=1/s$ for the fresh horizon in local units. On each dyadic annulus $[2^{j-1},2^j]\cap[0,L_s']$ of positive length test the following bounds on all corrections of its subintervals, in the coordinates at $z$,
$$
 \begin{array}{ll}
 v\,2^{j\sigma/2}(1+|x|+|y|)^{1/10}
                & (j\le0),\\[2pt]
 v\,2^{j/20} Q(m_j)
       (1+(|x|+|y|)/W(m_j))^{1/10}
                & (j>0),\qquad m_j=\min(2^j,L_s').
 \end{array}                                                         \tag{60}
$$
Each line is an upper bound on the absolute correction. To see (59) for these tests, localize as in (48) by shells $L$ in the position factor before its power $1/10$. For $j>0$ use the units of $m_j$ and threshold $b L^{1/10}$ with $b=v2^{j/20}$. For $j\le0$ use $s$ units and $b=v2^{|j|\sigma/4}$. The unrestricted probability on the shell is at most $C\exp(-c(b+L)^c)$ by *Midpoints* §2. In the second case the available duration factor, including time logarithms, is at most $C2^{3j\sigma/4}$, which gives this bound after division. Use a first confinement radius $100(b+L)^2$ and the further doubled radii for negative violations exactly as for (48). These certificates use only the annulus. Applying (58) with $t_0=sm_j$ for $j>0$ or $t_0=s$ otherwise costs a polynomial in the radius and at most $C 2^{4\max(j,0)}$. The tails remain summable over shells, radii and $j$, with total $O_{p,N}(v^{-N})$.

Here are the deterministic consequences of (60). On the first unit interval they give (48) with coefficient $C(1+v)^C$ by geometric summation over the negative labels and kinetic absorption. For every geodesic starting in the square and ending at the destination, $|X_1|\le C(1+v)^C$. To verify the second assertion, on a prefix of length $b\ge1$ and average velocity $v_b$ use all annular cuts and any one further cut. If $E$ is the excess kinetic sum over the chord, all positions are at most $1+b|v_b|+\sqrt{2bE}$ in norm. The accumulated error on the list and the chord trial is at most
$$
 C v b^{\rho+1/20}(2+b|v_b|+\sqrt{2bE})^{1/10}.
$$
At the accumulating end use first a finite truncation with the remaining interval taken as one chord. Its correction tends to zero by the ordinary simultaneous modulus on bounded path ranges. Equivalently, compare the cost of the geodesic and the straight trial on these finite partitions before passing to the limit. The resulting excess is at most $C(1+v)^2 b^{7/10}(1+|v_b|)$ by absorption. The same calculation for arbitrary bounded-length chords with general endpoints gives the asserted (48). At comparable lengths the speed difference is at most $C(1+v)b^{-3/20}(1+|v_b|)^{1/2}$. The terminal speed is bounded by $v+2$ by the deterministic test. Sum down to one by halving and solve for the square root of the supremum of the speeds. This gives the polynomial bound and by a further cut the same bound on motion through depth one.

It follows as in §13.2 that on loss between $t$ and $t'$ with $0<t'-t\le1$ the winning path for $t$ stays in radius one and the winning path for $t'$ stays outside radius $3/2$ up to depth $4\tau$, where $\tau$ is dyadic comparable to $c(1+v)^{-C}$. Test also the bend condition of §13.2 for both $[\tau,2\tau]$ and $[2\tau,4\tau]$ using the same polynomial mesh prescription. More precisely exclude the localized bad witnesses used in the proof of (55). These are single-annulus tests and satisfy (59) by (58) and the deterministic-center estimates there. This finishes the construction.

**Counting with a failure kept fixed.** Take $v_i=2^i v_0$, $i\ge0$, with $v_0$ a sufficiently large fixed constant. Almost surely on an old start in the square some level passes. Indeed an old start there at parameter $t\ge0$ was an unperturbed start there as well, and (59) tends to zero. This argument suffices on the support of the norm, for each fixed pair of parameters. For $i=0$ count losses on passage of the tests at $v_0$ as in §13.2. For $i\ge1$ a first passing level $i$ has a failed test at $i-1$. Sum over that list of failures, dropping all the other requirements of the previous levels. For each particular failed test choose one of the two translating intervals at level $i$ **disjoint in time interior** from the annulus of that failed test. For a deterministic failure either choice works.

Run (54)–(55) with old objective $A+t f_z+G$ and gap $t'-t$ in local units. Keep the failed test in the time exterior. The bound by the translated probability now retains this very same test, since its truth is determined outside the translation interval. Moreover $V<U$ implies $\mathcal V_z$ for the unperturbed field. If the unperturbed winner never visits radius six through depth one, its start pays zero perturbation and its path qualifies for $U$. Removing $t f_z$ from the trial for $V$ could only improve upon that winner, a contradiction. This is the reason for using radius six in (58) even though a competing start need only be outside radius five. In the case of too few shifts, the old start in the square already forces the unperturbed visit.

Consequently for a fixed pair of rational parameters with $0<t'-t\le1$ the loss probability divided by $t'-t$ is bounded, conditionally on $\mathcal A$, by the same random variable
$$
 C(1+v_0)^C V_z^*
  +\sum_{i\ge1} C(1+v_i)^C
       \sum_{E\text{ failed test at }v_{i-1}}
                 \mathbb P(\mathcal V_z\cap E_z\mid\mathcal A).
                                                                         \tag{61}
$$
The sum runs over the failure events of the deterministic list. All upper bounds in the packing are independent of the two parameters. By (59) and the triangle inequality the norm of (61) is at most $C_p$. Take a common full set for rational pairs, subdivide longer intervals into rational pieces of length at most one and extend by continuity. The monotone probabilities for each fixed real parameter agree with this extension by bounding with neighboring rationals. On cells of zero original mass all the nonnegative-parameter probabilities vanish. This proves (56).

Finally bound a right difference quotient of $L_{p,s}$ using $p_z(t)^{p-1}D_z$ times $p$. Hölder on the retained field times counting measure gives the upper bound $p\|D\|_* L_{p,s}(t)^{1-1/p}$ for its absolute value when $p>1$. At $p=1$ use $\|D\|_*$ alone. Apply (52) with arbitrarily large $N$ and the differentiability in (53). This proves (57). $\square$

**Corollary 22.** Write $\mathcal I$ for the observations of the terminal cell and of the retained profile modulo constants and the one-dimensional space spanned by the corresponding $f_z$. In particular these include all differences between positions outside the support and all differences inside the plateau. For $1\le r\le p$,
$$
 0\le -\mathbb E_{\widehat\nu_{p,s}}[B_{z(Y)}\mid\mathcal I],
 \qquad
 \left\|\mathbb E_{\widehat\nu_{p,s}}[B_{z(Y)}\mid\mathcal I]\right\|_{L^r}
                              \le C_{p,r}.                           \tag{62}
$$
This remains true on passing to a smaller sigma field of those observations.

**Proof.** A Borel representative of the quotient at $z$ is obtained by anchoring off the support and subtracting the value at the center times $f_z/q(s)$. For any bounded test $b_z$ of that representative, apply (53) to $b_z(A)\mu(Q_z)^p$. The first factor is invariant in the translation direction. Sum and take the right derivative at zero as in §13.1. Thus the negative selected score paired against $b_{z(Y)}$ is the limit of the pairings under (36) against
$$
          \frac{1-(p_z(a)/\mu(Q_z))^p}{a}\quad(a\downarrow0).
$$
These nonnegative variables are bounded by $pD_z/\mu(Q_z)$ on the sampled cells. By (56) the latter has bounded $r$th moment. Test against nonnegative functions to bound the projected negative score between zero and the conditional expectation of this majorant. This proves (62). $\square$

### 13.4. Relative Fisher information of the collision density

For a fixed $s$ use the reference measure $d\lambda=d\mathcal L(A)$ times counting measure on centers. The density of the retained profile and cell under (36) is $g_p(A,z)=\mu_A(Q_z)^p/M_p(s)$. Differentiate in the direction $f_z$ at each center, without changing the normalizing constant. Denote this operation by $\partial$. Then, on the positive density set, put
$$
                 h_z=-\partial\log\mu_A(Q_z).
$$
Take $h_z=0$ on the complement. We have
$$
  h_z\ge0,\qquad
  \int h_z^p g_p\,d\lambda\le C_p,\qquad
  \int_{\{g_2>0\}}|\partial\log g_2|^2g_2\,d\lambda
                =4\int h_z^2 g_2\,d\lambda\le4C_2 .                \tag{63}
$$
In the last display $C_2$ is the constant in (56) at two. This is a relative information bound with a single prescribed direction for each cell. The derivative of $\sqrt{g_2}$ also exists as a strong right derivative in $L^2(\lambda)$.

Indeed, view the winning probability as a Borel function of the price, using a fixed measurable minimizing choice with a default on exceptional inputs. Almost surely its restriction to positive shifts coincides at all rational parameters with the Lipschitz version of Theorem 21. For one common full set it is continuous at every real parameter in the interior in the following sense. Between two rational parameters, the probability of a square win at any intermediate value is sandwiched by the two endpoint probabilities. On a given fresh draw a later win in the square implies the same earlier win whenever the earlier minimizer is unique, since the price increase is maximal throughout the square. In the converse use uniqueness at the later endpoint. More precisely, if some point in the square minimizes at an intermediate parameter, it is still a minimizer at the earlier endpoint, and the unique winner in the square at a later endpoint remains unique on going backwards. Coercivity persists under the bounded shifts on every compact parameter interval. Thus rational endpoint uniqueness suffices for the sandwich, regardless of ties in between.

It follows that the derivative exists at almost every positive parameter for almost every retained sample. By Fubini take one positive parameter with almost sure two-sided differentiability there. Equivalence under the deterministic shift by this parameter transfers differentiability to zero, separately at each of countably many centers. At zeros the derivative of the nonnegative mass is zero. Now $|\partial\mu_A(Q_z)|\le D_z$, so (56) proves (63) and dominated convergence gives the strong right derivative assertion.

For smooth bounded cylinder tests $b_z$ with only finitely many nonzero entries and bounded derivatives we obtain the more precise identity
$$
       \int \partial b_z\,g_p\,d\lambda
          =\int b_z(B_z+p h_z)\,g_p\,d\lambda .                     \tag{64}
$$
Apply (53) to the product with the $p$th power of the mass. Differentiate on the right, using the bound $p\mu(Q_z)^{p-1}D_z$ for the magnitude of the change quotient of the power, integrable by (56). This also identifies the projection in (62) as $-p$ times the conditional mean of $h_z$ given $\mathcal I$, by the invariant-test argument of Corollary 22.

The quotient in Corollary 22 can distinguish, for example, unusual oscillations across the winning square and their relation to the height differences far away. It discards the relative offset between the plateau and infinity. That offset influences the size of the winning probability itself. Conditioning on the full mass or the full retained field is a different operation.


## 14. Consequences for the tail and the remaining thresholds

### 14.1. Interpolating with the ordinary exceptional probability

Here we use the ordinary tail in Track 223 Theorem 31 in addition to the collision estimate. Write $a_1=1+\gamma$ and let $\tau>0$ be any exponent in its (88), so that
$$
                 \mathbb P(I_l<a_1)\le C2^{-\tau l}.
$$
For the next formulas set $d_l=-l^{-1}\log_2 P_l$, $d_0'=d(b)$ with $b$ as in Corollary 2, and $M_l(t)=\mathbb E 2^{-tl I_l}$. Thus $M_l(t)$ is the moment at order $1+t$. The formulas apply in both experiments. To compare ranges of parameters one may take $\tau\le1/10$, decreasing a valid exponent if necessary.

**Proposition 23.** For $0<t<1$,
$$
 \begin{split}
 M_l(t)&\le 2^{-t a_1 l}+C\,2^{-l((1-t)\tau+t d_l)},\\
 \underline D^{\rm ann}_{1+t}
 &\ge \min\left(a_1,\ d_0'+\tau(1-t)/t\right).
 \end{split}                                                         \tag{65}
$$
In particular the dimension exceeds one for
$$
              0<t<\frac{\tau}{1-d_0'+\tau}.
                                                                         \tag{66}
$$
The full lower bound $1+\gamma$ holds up to and including $t=\tau/(1+\gamma-d_0'+\tau)$ when $\tau\le1/10$. For the same small $\tau$ this strictly extends the direct cutoff $\tau/(1+\gamma)$ of Track 223. The improvement is an interpolation consequence and leaves $\tau,\gamma$ uncomputed.

**Proof.** On $I_l\ge a_1$ use the first term. On the other event apply Hölder with exponents $1/t,1/(1-t)$ to the $t$th power of $2^{-lI_l}$ and the indicator. Use (2) for the lower dimension. $\square$

There is a direct tail interpretation. In the range $0\le u<a_1$ the ordinary probability of $I_l\le u$ is at most
$$
                     C\,2^{-l\max(\tau,d_0'-u)} .                   \tag{67}
$$
For the terminal collision law $\nu_l$ on price and square the reverse implication is stringent. With $0<\lambda<\tau$,
$$
 \nu_l\{I_l>d_l-\lambda\}
       \le C\,2^{-(\tau-\lambda)l}
                       +2^{-(a_1-d_l)l}.                             \tag{68}
$$
Indeed on $d_l-\lambda<I_l<a_1$ the likelihood ratio against an ordinary winner is at most $2^{\lambda l}$, and above or at $a_1$ use $2^{-(a_1-d_l)l}$. At $k$-contact, $d_l\le d(k)+O(1/l)$, so (68) works for **every** fixed $\lambda<\tau$. The threshold deficit in Track 223 Theorem 32 can thus be taken arbitrarily close to this ordinary tail exponent. No differentiability of a limiting spectrum is needed.

For example, in bits one obtains at contact
$$
 \limsup_l l^{-1}H_{\nu_l,2}(Q_l\mid A)\le d(k)-\tau,\qquad
 \liminf_l l^{-1}{\rm KL}_2(\nu_l\Vert\nu^{[1]}_l)\ge\tau .        \tag{69}
$$
Here $\nu^{[1]}_l$ is the ordinary joint law. To pass to the mean in (68) use $\nu_l(I_l>u)\le 2^{-l(u-d_l)}$ above $a_1$, integrate, and let $\lambda\uparrow\tau$. Conditional entropy is at most the cross entropy against $\mu$. The relative entropy against the ordinary joint law equals $l(d_l-\mathbb E_{\nu_l}I_l)$. These are the directions of the two inequalities. In particular (69) is a necessary cost of contact. It does not exclude it.

### 14.2. Price sensitivity of the exceptional cells

The direction of (68) makes it possible to locate the response in (51) without taking a derivative of the heavy-cell cutoff. In the stationary experiment choose $w(s)=2^{-l}$ and use the dyadic grid. Fix $0<\lambda<\tau$ and keep the following set fixed at the **old** price,
$$
          \mathcal H_l(A)=\{z:\ \mu_A(Q_z)\ge 2^{-l(d_l-\lambda)}\}.
$$
At $k$-contact its ordinary sampled mass is at most $C 2^{-\tau l}$ for large $l$, since $d_l-\lambda<a_1$. Its collision mass tends to one exponentially by (68).

**Corollary 24.** Let $R_z=D_z/\mu_A(Q_z)$ on the sampled cells. Uniformly at every resolution, for $1\le p<\infty$ and each fixed $N>0$,
$$
       \mathbb E_{\widehat\nu_{p,s}}\!\left[R_{z(Y)}^p+
                                  R_{z(Y)}^{-N}\right]\le C_{p,N}.    \tag{70}
$$
Under $k$-contact for $1/4\le k<1/3$, define
$$
     L^{\rm H}(t)=P_l^{-1}\sum_z\mathbb E
                          [\mathbf1_{\{z\in\mathcal H_l(A)\}}p_z(t)^2].
$$
Then the nonnegative loss rate $-(L^{\rm H})'$ exists almost everywhere. For some $c>0$,
$$
 \int_0^\infty \left|J_{2,s}(t)+(L^{\rm H})'(t)\right|dt
       \le C2^{-cl},\qquad
 \mathop{\rm ess\,sup}_{t\ge0}
       \left|J_{2,s}(t)+(L^{\rm H})'(t)\right|\le C2^{-cl}.          \tag{71}
$$
In particular a fixed interval bounded away from zero and infinity contains at least half the total normalized loss from heavy cells for all sufficiently large $l$, in the sense that the integral of $-(L^{\rm H})'$ there is at least $1/2$.

**Proof.** The positive moment is (56). If $R_z\le 1/(2b')$, $b'\ge1$, then $p_z(b')\ge\mu_A(Q_z)/2$. The tilted probability is therefore at most $2^p L_{p,s}(b')$. Apply (52) with an arbitrarily high power and integrate. This proves (70). It concerns the supremum of slopes on the positive half-line. It need not give a lower bound for the derivative at zero.

For $t'>t$ bound the loss of the light contribution by
$$
 0\le (L_{2,s}-L^{\rm H})(t)-(L_{2,s}-L^{\rm H})(t')
   \le 2(t'-t)\,
         \mathbb E_{\widehat\nu_{2,s}}
          [\mathbf1_{\{z(Y)\notin\mathcal H_l(A)\}}R_{z(Y)}].
$$
By (68), (70) and Cauchy–Schwarz the last expectation is exponentially small. Both contributions are decreasing Lipschitz functions tending to zero. The integral of the light loss rate equals the initial collision mass of the light cells. This gives both bounds in (71). Apply (52) with tails totaling less than $1/4$ and then (71). $\square$

The rate in (71) keeps the old indicator fixed inside the expectation. Replacing it by a score paired directly with an indicator depending on the shifted mass would differentiate the boundary of the event as well. In particular (71) gives no such identity for a discontinuous cutoff.

### 14.3. What the local information still misses

Let $X=\log\mu(Q_l(Y))$ under an ordinary winner and $K_l(t)=\log\mathbb E e^{tX}$. Then
$$
 K_l''(t)=\mathbb E_t[(X-\mathbb E_t X)^2],\qquad
 \int_0^1(1-t)K_l''(t)\,dt=K_l(1)-K_l'(0).
                                                                         \tag{72}
$$
The expectation on the right in the first identity is at tilt $e^{tX}$. These derivatives are legitimate for fixed level, including from the right at zero. For instance sum the cell means on spatial shells using the ordinary position tail and $x|\log x|^j\le C_j x^{1/2}$ for $0<x\le1$, with Jensen for the square root. The second identity is the natural-log relative entropy of the ordinary joint law against the collision law. The local bounds (56), (62) and (63) are for perturbations **of the retained price**. The derivative in (72) perturbs **the power of the mass**. In the dyadic expansion of $X$ into log child fractions the law in (72) weights every increment by the mass of the last cell. Even a uniform second moment for each increment under this same law would leave the off-diagonal covariances. No estimate here gives the required coefficient $2/5$ multiplying $l\log 2$ for the variance in (72).

The size of the missing estimate can also be expressed using the dyadic collision ratios. Formula (49) at $p=2$ bounds each ratio by $1-c_2$. Formula (2) bounds the geometric mean of the first $l$ ratios by $2^{-d_0'}$ up to a factor tending to one. For the two stronger endpoints one needs a strict gain past $2^{-2/3}$ or $2^{-4/5}$ in a suitable limiting comparison, or a zero-margin criterion of Track 223. For instance a uniform lower bound on the ordinary exceptional exponent $\tau$ strictly above $d(k)(1-d_0')/(1-d(k))$ in (65) would reach the moment criterion at $t=d(k)$. This last sufficient test uses the formulas with the original $\tau$, before any optional reduction of it. A more economical direct test from (68) is $\tau>d(k)$, which would itself contradict contact since $I_l\ge0$. In fact Track 223 Corollary 33 supplies a further small improvement. Take $\beta_0>0$ with maximal mass at most $C 2^{-\beta_0 l}$ outside price probability $O(2^{-3l})$, as in its proof. The heavy part $I_l<a_1$ then contributes at most $C2^{-(\tau+\beta_0)l}+O(2^{-3l})$ to $P_l$. Thus $\tau+\beta_0>d(k)$ suffices. There is no estimate of this size here.

### 14.4. Counterchecks and scope of the inputs

**The sparse negative-valley cascade.** In Track 225 §4.2 a path in the tree accumulates negative Bernoulli offers with sizes $2^{-2j/5}$. The oscillation in a subtree is deterministically at most the sum of the remaining sizes. The hierarchy admits monotone underlying coordinates. The reported small collision dimensions thus directly warn against deriving a numerical split bound from an oscillation estimate. On the tree the Hölder statement is in the common-prefix metric. A smooth random bump implementation on a plane is a separate model. We use no transfer of collision exponents from the tree to such an implementation.

The argument here would already fail at the crossing construction. In the bounded cascade each fresh descendant can save at most a fixed multiple of the first remaining scale. A unit axial offer of arbitrarily large strength as in (12), in a ball while preserving all avoiding actions, is unavailable. Neither (3) for directed time nor the transport of two disjoint tubes with calibrated prices follows from independence of the Bernoulli levels. In (45) the denominator is recovered by a fast crossing working for every entrance and exit of a fixed window in an independent time interval. In (56) a geometric displacement of a segment inside that interval preserves the law and changes the action by a signed linear term and a quadratic term. Neither assertion concerns only the distribution of heights on the cut. For a further distinction, a field with a deterministic bound on a nonconstant height difference cannot have equivalence under all smooth deterministic additions. A large enough shift makes the supports of that difference disjoint. Thus the score input to §13 also has independent content.

**The embedded landscape and the diamond.** On a line two disjoint continuous connections cannot exchange order. The construction preceding Lemma 14 fails at the rotation, even if a one-dimensional field has all the longitudinal power and action estimates. On a straight embedding, (37) fails for a disk away from the support. The top midpoint in the hierarchical diamond $\mathcal G(2,2)$ has two channels. Subdivision inside those channels supplies neither a plane of off-axis conditional crossings nor the piecewise affine shear used for (55). The numerical growth estimates for the diamond in earlier tracks enter none of the proofs.

**Gaussian comparison.** Track 224 §2 identifies the exponent ceiling of structure-free Gaussian comparisons at correlation $1/2$. We use no Gaussian comparison for the joint probability of the two winning events. In particular replacing an independent time half conditional on the other half does not act as scalar Ornstein–Uhlenbeck noise at correlation $1/2$ on the stationary profile. The signed derivative of §7 and the second late-layer choice in §13 both use the action law.

**Clock and spectral comparisons.** The variation theorem of *Clocks* controls a clock derivative on one axial trip, with the weighted displacement term and the conditioning on its cost. Its Poincaré inequality has no identified test here that produces (72). *Encounters* gives a rate for perturbing the microscopic field by a common noise parameter. *Overlaps* identifies the covariance derivative for that perturbation by marked time spent at equal spatial positions. The almost everywhere single spatial fiber there is with respect to the spectral mass measure. A claim at every spectral time is stronger. In particular neither an equality of two path positions nor an exchange of two incoming prices produces two distinct spectral marks at a common time in the spectrum of one axial cost. The criterion in Track 222 Theorem 2.3 would require positive probability of such a double time for each law. The low-frequency issue in Track 226 §2 concerns precisely the inference from layer counts to an event at a limiting time. This article makes no such inference.

### 14.5. Dependency and review guide

* The numerical argument uses *Pulses* A–B and “Closing the collection of limit laws”, and *Braids* §§2–3 and §6. The estimates in §§3–11 above quantify the method of *Braids* §§4–11. The geometric construction, the centered delay, the conditional comparison and the signing method are due to that manuscript. The contribution here is a proposed explicit uniform choice of the constants that determine the final power. In checking it, the scales in Lemma 7, the conditional density in Lemma 14 and the survival of earlier decisions in Lemma 16 are particularly important. The number in (1) is independent of all the later moment and score estimates.
* The transfer to the two collision experiments uses Track 177 Theorem 10.1 as recorded in Track 223 §1. The interpolation, entropy consequences and heavy-cell application (71) also use Track 223 Theorem 31. Its strict gain above one is an independent input to §14.1.
* The proof of (39)–(40) develops the relative visit argument of Track 223 §9 with a norm over the retained field and all centers. It uses *Rays*, *Midpoints*, *Delta* and the spatial separation in *Braids*. The fast connection for (37) uses *Pairs*. The derivative estimates additionally use the smooth translation inputs stated in *Frequencies* §2 and *Velocity* §1. The exact Sobolev normalization is asserted only in the scaling setting of *Scores* and *Translations*.
* All bounds are analytical. No finite-size fit, numerical estimate of an unknown probability or conjectured limiting distribution is an input. The foundation results have the status of the supplied manuscripts. This work has no independent verification. In particular the explicit one-third gap is a claim relative to those results. The two stronger strict inequalities $\kappa_+<2/7$ and $\kappa_+<1/4$ remain open in this analysis.

