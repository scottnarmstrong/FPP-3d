# Replacing one thin central layer by a layer from a different limit

Use [Heat](../../../heat.tex), §3, and *Pairs*, §2 and the ordinary field estimates at the beginning of its action section, with their geometric inputs. No assumption of equal transitions in *Pairs* is used. Work in the one-model compact family and use the standard deviation for the cost unit. Thus $q_D(s)$ denotes the standard deviation at duration $s$, $q_D(1)=1$, $W_D(s)^2=s q_D(s)$, and
\[
 c (h/s)^\rho\le q_D(h)/q_D(s)\le C(h/s)^\sigma
       \qquad(0<h\le s,\quad 0<\sigma\le\rho<1/3).
\]
Write $D^{[s]}$ for the law in the units at $s$.

## 1. Statement

Take independent fields of laws $E$ and $D$. Write $L_E$ for the cost from zero to zero on $[-1,1]$ in the first field. Write $L_{E,D}(h)$ for that same cost after replacing just $[-h/2,h/2]$ by the second field and using composition. The original costs on both exterior intervals remain unchanged. Set
\[
              Q=\max\{q_D(h),q_E(h)\},\qquad
              V_h=\frac{L_E-L_{E,D}(h)}Q.
\]
Let $H$ be the first time at or above $h$ with $q_E(H)=Q$, and $R=H/h$. For all sufficiently small $h$ this is well-defined, $H\to0$ uniformly by the power bounds, and $R>1$ implies $Q=q_D(h)$. The role of $R$ will be that of an area ratio.


Use the negative tail rate $I=I_{D^{[h]}}$ of the inserted field in its own units, with the convention
\[
           I_F(v)=\lim_{T\to\infty}
                -T^{-1}\log\mathbf P\{F_{0,T}(0,0)\le -Tv\}.
\]
It is convex, $I(0)=0$, and strictly increasing for sufficiently large arguments.

**Theorem 1.** There is $R_0>1$ such that for every finite $p\ge1$ the following estimates hold uniformly in the two laws and sufficiently small $h$. If $R\ge R_0$, put $A=I^{-1}(\log R)$. Then
\[
            \|V_h-A\|_p\le C_p\frac{A\log(2+A)}{\log R}=o(1)
                                \qquad(R\to\infty).                     \tag{1}
\]
On all ranges,
\[
 \left\| I\big((V_h)_+\big)-\log R\right\|_p
                     \le C_p\big(1+\log(1+\log R)\big).                 \tag{2}
\]
For bounded $R$, $\|V_h\|_p$ is also bounded.

In particular, changing one short layer at *larger* fluctuation scale causes a systematic saving, exceeding every fixed multiple of its own standard deviation as the ratio of the two scales tends to infinity. In the proof, both endpoints can move but there is only one two-dimensional volume factor in the leading term. The relative displacement is limited by the kinetic cost.


**Corollary 2.** Suppose $D,E$ have exponents $k_D,k_E$ at zero, i.e. $\log q_F(h)/\log h\to k_F$ for each of $F=D,E$. Then
\[
           \frac{I_{D^{[h]}}\big((V_h)_+\big)}{|\log h|}
          \longrightarrow \left(1-\frac{k_D}{k_E}\right)_+             \tag{3}
\]
in every finite moment norm and almost surely along dyadic $h\downarrow0$. The supremum over all pairs of laws of the limit in (3) is $1-\kappa_-/\kappa_+$, restricting to pairs for which the two exponents exist. The supremum over *all* pairs of the expectation on the left converges to the same constant. In particular uniform sublogarithmic growth in (2) of the expected rate itself would prove equality of the indices.

When both laws are exactly scaling with distinct powers $k_D<k_E$, $q_D(s)=s^{k_D}$ and $q_E(s)=s^{k_E}$, the more explicit conclusion of (1) is
\[
     V_h=
       \left(\frac{(1-k_D/k_E)|\log h|}{I_D(1)}\right)^{1-k_D}
             + O_{L^p}\big(|\log h|^{-k_D}\log|\log h|\big).
\]
Here exact scaling gives $I_D(v)=I_D(1)v^{1/(1-k_D)}$ by the rate change identity in *Pairs*. No such pair is known in the one-model family.


## 2. Two bounds in the units of the inserted field

For its unit point cost $Z$ the estimates of *Pairs* give
\[
  (2+v)^{-C} e^{-I(v)}
       \le \mathbf P(Z\le -v)\le e^{-I(v)},\qquad
  c v\le I(v)\le C v^C,\qquad I(2v)\le C I(v)
                            \quad (v\ge1).
\]
In fact $I(v)\ge c v^{1/(1-\sigma)}$ there. For large $v$ take $s=(C_0/v)^{1/(1-\sigma)}$ with large fixed $C_0$, so $q_{D^{[h]}}(s)/s\le v$. Then $s I(v)\ge I_{D^{[sh]}}(1)\ge c$ by monotonicity and the rate change identity. This proves also the claimed decay in (1). By convexity and doubling, slopes throughout $[v/2,2v]$ are between $c I(v)/v$ and $C I(v)/v$ for large $v$.

Write $S(x,y)=D^{[h]}_{0,1}(x,y)-|x-y|^2/2$ for the correction. In any two deterministic unit disks, one on each face, at arbitrary locations,
\[
       \mathbf P\{\inf S\le -v\}\le C(2+v)^C e^{-I(v)}
                              \qquad(v\ge1).                           \tag{4}
\]
Use an affine change of frame moving both disks to the origin. On these windows the Hölder modulus is bounded by a fixed polynomial of a variable with stretched exponential tail. Truncate at a large fixed power of $v$ so that the failure probability is smaller than $C e^{-I(v)}$. Now approximate on a polynomial net with error $v^{-B}$, with $B$ large enough that $I(v-v^{-B})\ge I(v)-1$ by the slope bound. The union bound proves (4).


Conversely in a disk of radius $A^B$ about any fixed site, the cost joining that site to itself with the path confined to the disk is at most $-v$ with probability at least
\[
                            c A^{-C}e^{-I(v)}
                   \quad(A/2\le v\le A,\ A\text{ large}).              \tag{5}
\]
Here $B$ is a sufficiently large fixed power. On failure of confinement of a minimizing path, a cut at radius $A^B$ costs at least $c A^{2B}$ in kinetic excess. Simultaneous corrections on the disk on subintervals of the unit interval are bounded by a fixed power of $\log(2+A^B)$ times a variable with stretched exponential tail. Thus the failure probability is smaller than half the point lower bound at $A$ by taking $B$ large enough. Trials (5) on any number of positively separated disks are independent by regional independence.

## 3. Conditioning on the exterior

Use time, space and cost units $H,W_E(H),Q$ for the exterior law, centering the whole gap of length two at zero. Reveal both arms outside $[-1,1]$ in these units. Use letters $a,c$ for the incoming and outgoing offers at $-1,1$ respectively. Subtract a constant to put
\[
                      \inf_{z,z'}\big(a(z)+c(z')+|z'-z|^2/4\big)=0 .
\]
This subtracts the same constant from the full old and new minima $L,L'$ in these units, hence $V_h=L-L'$.

Use the following consequence of the velocity count drift of Heat §3. For each desired finite moment order there are a deterministic exponent $B_0$ and a variable $M\ge1$ with that moment uniformly bounded such that for every dyadic $j\ge1$, the outer pairs through kinetic level $2j$ are covered by
\[
                  C M j^{B_0}\ \text{ balls of radius }C\sqrt j
\]
in the product space.


Every chord velocity on that sublevel has size at most $C M j^{B_0+1}$. These are the covering and individual velocity bounds from the definition of the count, with bounded changes of units for duration two and the comparable mean normalization. Apply the drift from the initial axial trip, whose starting count is bounded. All covers can be taken from grid boxes depending just on the exterior. We may choose $B_0,M$ anew for any requested moment order.

Set
\[
           \varepsilon=R^{-1/2},\qquad \alpha=q_D(h)/Q,\quad
           \Delta=1-\varepsilon^2/2.
\]
Thus $0<\alpha\le1$, and $\alpha=1$ unless $R=1$. The inserted interval is $[-\varepsilon^2/2,\varepsilon^2/2]$. It has correction
\[
                     \alpha S\left(\frac{x}{\varepsilon\sqrt\alpha},
                                   \frac{y}{\varepsilon\sqrt\alpha}\right)
                        =:B(x,y)
\]
for the sites $x,y$ at its ends. The new objective has the form
\[
                 \mathcal E+S_-(z,x)+B(x,y)+S_+(y,z'),                  \tag{6}
\]
where $S_-,S_+$ are the two exterior-law corrections across duration $\Delta$ between the outer faces and the inserted interval, and
\[
 \mathcal E=a(z)+c(z')+
         \frac{|x-z|^2+|z'-y|^2}{2\Delta}
                               +\frac{|x-y|^2}{2\varepsilon^2}.
\]
It is nonnegative by the kinetic identity, and $L'$ is the minimum of (6). In particular $L'$ is finite. One may use the finite-interval composition and confinement for the given positive lengths, or the coercive estimates below.


At $\mathcal E\le2j$, the sites $x,y$ are within $C\sqrt j$ of their interpolating chord sites. Moreover
\[
           |y-x-\varepsilon^2(z'-z)/2|\le C\varepsilon \sqrt j .
\]
This follows by subtracting the chord in each kinetic term. In particular for each outer covering ball and after moving in the frame of its center chord, $x,y$ are in disks of radius $C\sqrt j$ with distance at most $C\varepsilon\sqrt j$ from each other. In the units of $S$ these pairs admit a cover by at most
\[
                          C R\alpha^{-2} j^2                           \tag{7}
\]
products of unit disks. Use at most $C R j/\alpha$ choices on the first face and $C j/\alpha$ on the second given the first. In any such product we may use (4) conditionally on the revealed offers.

We detail the truncations used below. On each enlarged ball in the moving frame take the simultaneous correction bounds of *Pairs* for the old law on $[-1,1]$ in a disk of radius $C\sqrt j$ and the Hölder bound for durations at least $1/2$. Apply the bounds to each level and ball, conditionally on the exposed fields. We obtain a common variable $U$ with a uniform stretched exponential upper tail, taking the conditional estimates first and then integrating. In particular
\[
  |S_-|+|S_+|\le C U(1+\log j)^C
                             \qquad(\mathcal E\le2j).                  \tag{8}
\]
For the Hölder bound in each frame the coefficient is polynomial in $1+j+U$. Indeed one may divide the random coefficient before polynomial losses by $(1+\log j)^C$, take the maximum, and sum the tail bounds paying $CMj^{B_0}$ with sufficiently large logarithm exponent. The same estimates hold on the whole interval at the corresponding outer pairs. In particular $|L|$ has bounded moments of every finite order by comparison at a kinetic minimum pair and the kinetic lower bound on higher levels.


By (4) and (7), the variable
\[
                        T=\sup_{z,x,y,z'}(-B(x,y)-\mathcal E/4)_+
\]
satisfies
\[
                    \mathbf P(T>v)\le C R (2+v)^C e^{-I(v)}
                         \qquad(v\ge1).                               \tag{9}
\]
Indeed on $\mathcal E\in[j,2j]$ use the threshold $(v+j/4)/\alpha$ for (4), and on $\mathcal E\le2$ use $v/\alpha$. Convexity above unit size gives exponential decay in $j+v(\alpha^{-1}-1)$ on the first range after extracting $e^{-I(v)}$, absorbing all powers in $j$ and $\alpha^{-1}$. On the lowest range use just the gain in $v(\alpha^{-1}-1)$. Integrate the count bound after summation.

The new objective is at least $\mathcal E/2-T-C(1+U)^C$, by (8). For an upper bound $L'$ is no larger than the score at a kinetic minimum pair with $x,y$ on its chord. The two exterior-law corrections then satisfy (8) and the inserted correction has all finite moment bounds, by independence from the revealed offers and the unit point bound. Together with (9), convexity and the doubling estimates of §2 this gives, setting $A=1$ for $R<R_0$,
\[
           \|L\|_p+\|L'\|_p+\|\mathcal E_{\rm win}\|_p
                                     \le C_p (1+A),                    \tag{10}
\]
where the last estimate holds simultaneously for the energy of each optimizer. For example for $v\ge2 A$ and $R$ large we have $I(v)\ge2\log R$, so the tail (9) is integrable to every order above $2A$ with a uniform bound. This proves the claimed boundedness on the range $R<R_0$.


## 4. The saving on a layer of much larger fluctuation scale

Suppose now that $R\to\infty$. In particular $\alpha=1$. Fix an arbitrary $N>0$. We work outside events of probability $C_N A^{-N}$. By (10) the new energy and the kinetic level of the outer pair for the old optimizer are at most $A^2$ up to these errors, enlarging the cutoff by a fixed factor if needed. For the latter use (8) on the whole interval. Use the count with moment order larger than $N$ to retain $M\le A$, and take $U\le A$. All apertures and chord velocities for these retained levels are then bounded by fixed powers of $A$ about the respective translated origins.

First, the objective (6) at any retained pair and its intervening sites at energy $\mathcal E\le A^2$ is at least
\[
                            L+B(x,y)-O_N(A^{-N}).                      \tag{11}
\]
To see this write the two exterior-law terms as full costs $E_{-1,-\varepsilon^2/2}(z,x)$ and $E_{\varepsilon^2/2,1}(y,z')$ in the scaled old field. Replace them by $E_{-1,0}(z,x)$ and $E_{0,1}(x,z')$, respectively. Both changes are $O_N(A^{-N})$ by the Hölder bound in §3. Indeed $|y-x|\le C\varepsilon A^C$ and the time changes are at most $\varepsilon^2$, with $\varepsilon=\exp(-I(A)/2)$. In each moving frame both coordinate changes and the changes of the kinetic polynomials have the same smallness, by the velocity bound. Drop the nonnegative inserted kinetic cost. The modified old costs plus the two offers are at least $L$ by composition. This gives (11).


Take
\[
                        b=C_N'\frac{A\log(2+A)}{I(A)} .
\]
By (4) and (7), with the number of level and ball labels bounded by a fixed power of $A$ apart from the factor $R$ in (7), except with our error no retained pair has
\[
                           -B(x,y)>A+b .
\]
Indeed $I(A+b)-I(A)\ge C_N'\log(2+A)$ by convexity, so we can absorb every required fixed power by taking $C_N'$ large enough after the count choices. One can condition only on the originally revealed offers and use all tests for these deterministic level bounds, keeping the exceptional event for (11) separate. Thus $V_h\le A+b+O_N(A^{-N})$.

For the other direction use outer endpoints of the old optimizer and its own position $x_*$ at zero. In the corresponding moving frame, this position is within a fixed power of $A$ of the origin with our reliability. This follows by cutting at zero and using the simultaneous logarithmic corrections even outside the initial aperture. More explicitly, on the whole interval at each covering ball the correction coefficient in the bound of *Pairs* with spatial factor $(1+\log(2+|x|+|y|))^C$ is also bounded by $CU(1+\log j)^C$, by the union bound of (8). Thus the kinetic quadratic excess at a cut bounds its displacement by a polynomial in $U+j$. Enlarge the radius for the Hölder estimate to this polynomial range, at polynomial cost as before.


Take $x=y$ anywhere in the disk of radius $A^{-B_1}$ about $x_*$, with $B_1$ sufficiently large. Comparing as in (11), now using that the old path through $x_*$ realizes the old minimum, gives
\[
                        L'\le L+B(x,x)+O_N(A^{-N})
\]
for each such trial. Indeed the Hölder bound is polynomial in $A$, the locations change from $x_*$ by at most $A^{-B_1}$, and the inserted kinetic cost is zero.

Condition on the entire old field. In the units of the inserted field the disk has radius $\sqrt R\,A^{-B_1}$. Thus there are at least $c R A^{-C}$ trials (5) with mutually separated disks and centers in it. The probability of no cost below $-(A-b)$ is at most
\[
                \exp\{-c R A^{-C}e^{-I(A-b)}\}
                              \le C_N A^{-N}.
\]
Here and in using non-strict inequalities one can test for costs at most the indicated bound. Increase $C_N'$ if necessary, using $I(A-b)\le (1-b/A)I(A)$ and $b=o(1)$. This proves $V_h\ge A-b-O_N(A^{-N})$.

The two bounds give the asserted errors with failure probability $C_N A^{-N}$, taking $N$ arbitrarily large before fixing the constants. Use (10) and the polynomial growth of the rate to take all desired moments, by Cauchy–Schwarz on the failures. On success the rate error is $O_N(\log(2+A))$ by the slope bound. This proves (1) and (2). $\square$


## 5. The uniform indices

Under the hypothesis of Corollary 2,
\[
  \lim_{h\downarrow0}\frac{\log H}{\log h}
   =\lim_{h\downarrow0}
      \frac{\log Q}{\log h}
          \frac{\log H}{\log q_E(H)}
   = \frac{\min(k_D,k_E)}{k_E}.
\]
Thus (2) gives the moment statement. Since $\log R\le |\log h|$ for all sufficiently small $h$, along the dyadic sequence the squared errors divided by $|\log h|^2$ are summable in expectation, giving the almost sure conclusion. This works under any common realization with the indicated marginals at each width.

For clarity, the standard uniform-index correspondence used for the last assertion follows directly from compactness and the cost ratios. For each fixed $n$, $q_D(2^{-n})$ in the one-model family ranges over the limit values of the original ratios $a_{m2^{-n}}/a_m$ as $m$ tends to infinity, by passage of the moments. Therefore for each $\epsilon>0$
\[
       c_\epsilon h^{\kappa_++\epsilon}\le q_D(h)
                     \le C_\epsilon h^{\kappa_- -\epsilon}
                       \qquad(0<h\le1)
\]
uniformly. The extreme logarithmic averages along the dyadic rescaling are $\kappa_-,\kappa_+$. Indeed $-\log_2 q_D(2^{-n})$ is the sum of the first $n$ translates of the continuous function $-\log_2 q_D(1/2)$. If one of its extreme asymptotic averages improved the indicated index strictly, choose a fixed sufficiently long block with this strict improvement everywhere. The input ratio characterization would give a corresponding improved bound at all sufficiently large original distances, and iteration over blocks plus the fixed power bounds within a block contradicts the index definition.


Taking limits of empirical probabilities for the two extreme averages gives invariant probabilities attaining them. The ergodic theorem and the uniform bounds give laws with individual exponents at zero equal to each index, using the power comparisons between dyadic radii. These laws attain the lower bound on the supremum claimed in Corollary 2. Conversely for arbitrary $D,E$ and $\epsilon<\kappa_-$, we have
\[
  c_\epsilon H^{\kappa_++\epsilon}
       \le q_E(H)=Q\le C_\epsilon h^{\kappa_- -\epsilon},
\]
so $\log R/|\log h|$ is uniformly at most $1-(\kappa_- -\epsilon)/(\kappa_++\epsilon)+o(1)$. Now use (2) and send $\epsilon$ to zero. $\square$

The calculation does not give the needed sublogarithmic upper bound on the rate. It isolates the area effect in a two-law experiment, including when $q_D(h)/q_E(h)$ diverges very slowly.
