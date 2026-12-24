# Conditional law at a thin interface

In the two-law experiment of [Splice](splice.md), the short layer with larger fluctuations gives a random effective minimum on a longer spatial scale. We identify its conditional distribution and the distribution of its location. Assume also the inputs of [Extremes](gumbel.md), and [Switch](switch.md), Lemma 1. All estimates use only the ordinary field, rate and compactness hypotheses there, including Quantiles.

## 1. Normalization

Consider any sequence of the experiments of Splice, with $h\downarrow0$ and $R=H/h\to\infty$. Thus $Q=q_D(h)=q_E(H)$, and
\[
       I=I_{D^{[h]}},\qquad A= I^{-1}(\log R),\qquad w=1/I'(A).
\]
Use the first time $K$ at or above $h$ for which $q_E(K)=Qw$. Write
\[
           \delta=Qw,\qquad
           S=\frac{W_E(K)^2}{W_D(h)^2}=\frac{w K}h .
\]
These definitions apply for all large indices. Indeed $q_E(h)/Q\le CR^{-\sigma}\ll w$ since $w$ is bounded below by an inverse power of $A$ and tends to zero. We have
\[
           c w^{1/\sigma}\le K/H\le C w^{1/\rho},
 \qquad   |\log S-I(A)|\le C_0\log A .
\]
Use $b$ from Extremes (1) at these parameters, for $D^{[h]}$. This is deterministic given the laws and $h$.
Let $x_*$ be the winning position at time zero in the old field $E$ on the trip from $(-1,0)$ to $(1,0)$, and put $p(t)=x_*+W_E(K)t$ for $t\in\mathbb R^2$. Introduce the excess profile in the old field at time zero,
\[
  J_h(t)=
    \frac{E_{-1,0}(0,p(t))+E_{0,1}(p(t),0)-L_E}{\delta},
 \qquad
  Z_h=\int_{\mathbb R^2} e^{-J_h(t)}\,dt,\qquad
  \pi_h(dt)=Z_h^{-1}e^{-J_h(t)}\,dt.
\]
We have $J_h\ge0$, $J_h(0)=0$ and $0<Z_h<\infty$ by continuity and quadratic confinement.

Choose the entry and exit locations $X_h,Y_h$ of any measurable optimizer after the layer replacement. Set
\[
  U_h=\frac{L_E-L_{E,D}(h)-Q b}{\delta},\qquad
  T_h=\frac{X_h-x_*}{W_E(K)}.
\]

**Theorem 1.** With $\mathcal G$ standard Gumbel, the conditional laws given the entire old field satisfy
\[
 d_{\rm BL}\left(
   \mathcal L(U_h-\log Z_h,T_h\mid E),\
                      \mathcal L(\mathcal G)\otimes\pi_h
           \right)\longrightarrow0                                   \tag{1}
\]
in probability. Here $d_{\rm BL}$ is bounded Lipschitz distance. The assertion holds equally using $Y_h$. The comparison law on the right of (1) is random through its second factor.
Both $U_h$ and $\log Z_h$ are bounded in every finite moment norm. In particular with $\gamma_{\rm E}$ Euler's constant, for each finite $p\ge1$,
\[
 \left\|\mathbf E[U_h\mid E]-\log Z_h-\gamma_{\rm E}\right\|_p
               + \left\|\operatorname{Var}(U_h\mid E)-\pi^2/6\right\|_p
                         \ \longrightarrow\ 0.                       \tag{2}
\]
There is no exact scaling hypothesis on either law. The condition $R\to\infty$ would hold, in particular, along any pair with ordinary exponents at zero satisfying $k_D<k_E$.

## 2. A profile seen from the winning site

We record uniform estimates at any sufficiently small scale $r$. Write $J^{(r)}$ for the excess profile in units $W_E(r),q_E(r)$ centered at $x_*$ as above. For each desired finite moment order $p$ there are $B,\eta>0$ and a variable $V\ge1$ with $\|V\|_p\le C_p$ uniformly, such that

* For each $j\ge1$, the sublevel $J^{(r)}\le j$ is covered by $V(1+j)^B$ unit disks.
* On every centered disk of radius $L\ge1$, the $C^\eta$ norm of $J^{(r)}$ is bounded by $V(1+L)^B$.

Here and below random covers may be chosen using countable grids. In particular
\[
  \sup_r\left\|\int e^{-c J^{(r)}(t)}dt\right\|_p<\infty
                      \qquad(c>0).
\]
Also $\log\int e^{-J^{(r)}(t)}dt$ is bounded in these moment norms, using the lower bound by the area of the unit disk times the exponential of minus the supremum there.
To prove the two estimates expose outside $[-r,r]$ and work in $r$ units. Use the labels, kinetic levels and simultaneous logarithmic bounds of Splice, §3. Given the outer pair $z,z'$ and a prescribed central site $x$ in these units the energy, after normalizing the kinetic minimum to zero, is
\[
        e(z,z')+|x-m|^2,\qquad
 e(z,z')=a(z)+c(z')+|z-z'|^2/4,\qquad m=(z+z')/2.
\]
Let $U\ge1$ control the logarithmic estimates as there. For $n\ge1$ dyadic and $e(z,z')\le 2n$, the sum of absolute values of the two corrections is at most
\[
                   C U(1+\log(n+2+|x-m|))^C.
\]
In addition on $|x-m|\le b'$ their Hölder coefficient in $x$ is bounded by a fixed power of $U+n+b'$. Use the moving frames of the covering balls as in Splice (8), applying also the Hölder bound on dyadically enlarged radii and absorbing logarithms. $U$ has all moments. The normalized unrestricted minimum is bounded in absolute value by $C(1+U)^C$.

It follows that every minimizer through a site with $J^{(r)}\le j$ has
\[
                      e(z,z')+|x-m|^2\le C (U+j)^C.                  \tag{3}
\]
Thus the old kinetic covers give the first estimate with $V=C M(1+U)^C$, using an initial count $M$ with twice the required moment. The final exponent on $U$ may depend on the count power. For the second estimate, using the winning pair at every site in the disk gives an upper bound $C(U+L)^C$ for the excess there.
By (3) and the displayed energy formula all pairs minimizing somewhere on this disk have uniformly bounded kinetic variation there by a polynomial in $U+L$. The velocity cancels when moving the central site in the two kinetics. The correction variation has the same bounds with a fixed Hölder exponent. Taking the infimum preserves the modulus, which proves the second estimate.

For each fixed $j>0$, the sublevel sets $J^{(r)}\le j$ are also bounded in radius in probability as $r\to0$. Take $l>2j$ and then $r$ small, with $r'\ge r$ the first larger scale satisfying $q_E(r')=l q_E(r)$. Thus $W_E(r')/W_E(r)\le C l^{(1+1/\sigma)/2}$. Expose the arms outside the interval of length $r'$ centered at zero. A site with $J^{(r)}\le j$ at distance at least $W_E(r')$ from the winning site in physical units gives a competitor of slack at most $j/l$ in this unit filling, by retaining a path through the site. By Switch, Lemma 1, the probability of such a site is at most
\[
                          C (j/l)(1+\log(2+l/j))^C.                   \tag{4}
\]
Indeed the conditional count has a uniformly bounded positive moment by Heat, so its logarithmic powers are harmless. Sending $l\to\infty$ proves the assertion. This argument uses the statement of Switch for two power bounds, including the fixed-time test for arbitrary competing paths.

## 3. The common-site comparison

Given $E$, center the middle layer spatially at $x_*$ and read it in its own units at $h$. Its cost between positions $u,v$ in those coordinates is $Q D'(u,v)$ in physical units, where $D'$ has the unit law of $D^{[h]}$ independently of $E$. In particular the physical entry location is $p(u/\sqrt S)$. Write
\[
             F(u,v)=\frac{-D'(u,v)-b}{w}-J_h(u/\sqrt S).
\]
Let $u_h,v_h$ be the two coordinates of $X_h,Y_h$ respectively. For any fixed $a>0$, any fixed $d\ge1$ and any $N>0$, the following hold except with probability $O_{a,d,N}(A^{-N})$:
\[
 \begin{split}
 U_h &\le F(u_h,v_h)+A^{-N},\qquad
                  |u_h-v_h|\le A^{C_N},\\
 U_h &\ge F(u,v)-A^{-N}\qquad
         (|u|\le d\sqrt S,\quad |v-u|\le A^a).                        \tag{5}
 \end{split}
\]

Work in $H$ units. Use the high-probability bounds of Splice, §4, taking the velocity count with a sufficiently high moment. As in Splice, the new winner has energy $\mathcal E$ bounded by $C A^2$, so both outer pair and moving-frame apertures are retained and its displacement across the new layer in the inserted coordinates is at most a fixed power of $A$. Replace the two exterior-law terms in Splice (6) by the full old terms going to and from the common central site corresponding to $u_h$. Keep the inserted cost **including** its kinetic term. The replacement error is smaller than $w A^{-N}$ since $R^{-1/2}$ is smaller than every inverse power of $A$, and all apertures, velocities and Hölder coefficients are bounded by fixed powers of $A$. The new lower bound on the cost is therefore the old minimum plus the prescribed excess $w J_h(u_h/\sqrt S)$ and the inserted term, with that error. This gives the first comparison.
For the second comparison, for any allowed $u$ use the old minimizing arms through the site corresponding to $u$. Its distance to the old winning site is at most $C d$ in $H$ units. The estimates in §2 applied at $H$ give polynomial bounds in $A$ for the excess and the kinetic levels and apertures of these trials, with the same reliability. Keep the two outer endpoints at times $\pm H$ and change the long costs to terminate and start at the corresponding sites for $u,v$ at times $\mp h/2$ respectively. The spatial change is at most $A^a/\sqrt R$ in the $H$ units, and the time change $1/(2R)$. The same Hölder and kinetic estimate gives the second comparison simultaneously on this whole list.

## 4. Truncation and the limiting law

We first show that $U_h$ is tight from below. Use the second comparison of (5) with $d=1$ and with $a$ larger than the tile power of Extremes. Use only tests within the same tile, wholly inside this disk in the coordinates $u/\sqrt S$. The maximum of $(-D'-b)/w$ in this test has a tight centered distribution by the independent tiles proof there, and $\sup_{|t|\le1}J_h(t)$ is tight by §2.

Conditionally on the old field, for any fixed $J\ge1$ the probability of some pair with $F(u,v)\ge-J$ and $J_h(u/\sqrt S)\ge 2J+n$ is bounded by
\[
                       C V \sum_{j\ge \lfloor2J+n\rfloor}
                                  (2+j)^B e^{-c j}
                                 \qquad(n\ge1).                      \tag{6}
\]
Indeed cover each integer unit band by the disks of §2 at $K$ and apply Extremes (4) at level $j-J$, decreasing it by one if necessary. Here $V$ may be taken integrable. In addition every fixed sublevel is bounded in radius in probability by (4).
Consequently, by first increasing $J$, then the sublevel and lastly $d$, the winner after replacement has $|T_h|\le d$ up to arbitrarily small error, by (5). In the same way, using §2 with the weight $e^{-J_h}$ and the lower bound for $Z_h$, the mass $\pi_h(|t|>d)$ can be made arbitrarily small in probability.

On a fixed disk of radius $d$, let $(M_d,T_d)$ be the maximum of $F$ and the scaled entry site at this maximum, using arbitrary exit. Its conditional approximation by (3) of Extremes holds in probability, with $f=J_h$ restricted to this disk. Indeed §2 implies tightness of these restrictions in $C$ of the disk, and the independent field $D'$ is available after conditioning on $E$. Up to a vanishing probability all maximizing pairs for $M_d$ have $|u-v|\le A^a$ for sufficiently large fixed $a$, by (7) of Extremes and tightness from below on this disk. Hence on $|T_h|\le d$, (5) gives
\[
           |U_h-M_d|=o_{\mathbf P}(1),\qquad
           |T_h-T_d|=o_{\mathbf P}(1)                                 \tag{7}
\]
in the sense that the probability of violating either comparison by any fixed tolerance on that event tends to zero. For the location use the strict limiting gap in the separated tiles proof, now for both selected pairs at once. The proof there applies uniformly to the profile on compact families. Equivalently, on any event where both pairs are nearly optimal on this disk they are within a vanishing spatial distance of one another in scaled coordinates except with probability tending to zero. Select the pairs before the independent grid translation.
The comparison on the disk uses $\pi_h$ restricted and renormalized there, shifting the Gumbel variable by $\log(Z_h\pi_h(|t|\le d))$. Replacing these by $\pi_h$ and $\log Z_h$ has vanishing bounded Lipschitz error in probability as $d$ increases after the limit in $h$. Together with (7) and tightness of $T_h$ this proves (1), since small unconditional probabilities give small conditional probabilities in probability. For exit instead of entry use (5) and $A^{C_N}/\sqrt S\to0$.

## 5. Moments

For the positive tail use the first comparison of (5). By the same disk count as (6), the probability that $\sup F(u,v)>z$ is at most $C e^{-cz}$ for $z\ge0$. This gives bounded positive-part moments on success in (5).

For the negative tail use the second comparison there on the unit disk. The profile supremum has all finite moment bounds. For the unpenalized maximum $M^\circ$ of the normalized saving over pairs in common tiles inside this disk, the proof of Extremes, §2, gives for some fixed small $c_1>0$
\[
       \mathbf P(M^\circ<-z)\le \exp(-c e^{c z})
                    \qquad(0\le z\le c_1 I(A)).
\]
Indeed on this range $b-wz\ge A/2$. Integrating the lower logarithmic slope bound for the upper tail of one tile gives a factor at least $\exp(cz)$ relative to its probability at $b$. The independent confined tests retain at least half the tile probability even at $z=0$, since the confinement error is $O(S^{-2})$. There are at least $cS/L^2$ of these tests. On $M^\circ\ge -c_1 I(A)$ this gives bounded negative-part moments.
The exceptions here and in (5) are harmless by taking $N$ arbitrarily large, since every finite moment norm of $U_h$ is at most polynomial in $A$ by Splice. This proves the claimed uniform integrability of all powers. Applying (1) with truncations of the first and second powers, then using these moment bounds and conditional Jensen, gives (2). $\square$

The effective conditional cost shift in physical units is $-Qb-\delta(\log Z_h+\gamma_{\rm E})+o_{L^p}(\delta)$. The exponent question remains whether a one-model pair can generate this regime at a power-law separation of the two scales.
