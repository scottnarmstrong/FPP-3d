# Zero-Integrability Four-Parameter Universality for Undirected Planar First-Passage Percolation and Directed Planar Last-Passage Percolation

> **Status of this text.** This is a proof draft for conversion to LaTeX and for formalization. It is *conditional on the external inputs listed in Section 1*, which are quoted, not proved. Appendix A records where the inputs come from, what has been checked, and where the argument departs from earlier drafts.

## Abstract

We prove that the rescaled passage-time field of undirected nearest-neighbor first-passage percolation (FPP) on $\mathbb Z^2$, under an exponential moment and the usual condition on the atom at the bottom of the support, converges along the full sequence, locally uniformly in all four space-time parameters. We prove that the limit is the same random directed metric $\mathcal P_{\mathrm{univ}}$ as for every directed nearest-neighbor planar last-passage percolation (LPP) model in a broad class of vertex weights. The identification compares two arbitrary subsequential limits directly. It uses no Fredholm determinant, no Airy kernel, no RSK correspondence, no Burke theorem, no Brownian-queue (O'Connell–Yor) invariance and no exactly solvable model. One solvable model enters only in Corollary 2, to attach the name "directed landscape" to the limit.

The proof has four parts. First, a bridge from the undirected lattice metric to a directed continuum metric controls backtracking and yields composition, planarity, independence and a monotone van den Berg–Kesten (BK) inequality. Second, a subadditive bootstrap raises the upper tail exponent of the limit from $1/2$ to $3/2$. Third, a two-barrier comparison shows that the transition from one fixed initial condition is the same for any two limits. Fourth, an exchange argument over short time intervals upgrades equality from one initial condition to the joint law over all pairs of endpoints.

---

## 0. Global architecture

### 0.1 Main results

**Undirected FPP.** Let $(\tau_e)$ be i.i.d. nonnegative weights of law $\nu$ on the unoriented nearest-neighbor edges of $\mathbb Z^2$, let $\tau_*=\inf\mathrm{supp}(\nu)$, and let $T(u,v)$ be the infimum of the weight sums over lattice paths from $u$ to $v$. Let $p_c=1/2$ and $\vec p_c$ be the critical probabilities of ordinary and oriented bond percolation on $\mathbb Z^2$. The hypothesis is

$$
\mathbb E e^{b\tau_e}<\infty\ \text{ for some } b>0,\qquad
\begin{cases}\nu(\{0\})<p_c&\text{if }\tau_*=0,\\ \nu(\{\tau_*\})<\vec p_c&\text{if }\tau_*>0.\end{cases}
\tag{U}
$$

Let $\mu$ be the time constant, $g(\theta)=\mu(1,\theta)$, and for $|\theta|\le1$ put

$$
P_\theta(z)=z_2-\theta z_1,\qquad \ell_\theta(z)=g(\theta)z_1+g'(\theta)P_\theta(z).
\tag{0.1}
$$

Let $\sigma(\theta)>0$ be the deterministic Brownian rate constructed in Proposition 2.12, and define the units

$$
a_\theta=\Big(\frac{2\sigma(\theta)^2}{g''(\theta)^2}\Big)^{1/3},\qquad b_\theta=\tfrac12 g''(\theta)a_\theta^2,
\qquad\text{equivalently}\qquad \frac{g''a_\theta^2}{2b_\theta}=1,\quad \frac{\sigma^2a_\theta}{b_\theta^2}=2 .
\tag{0.2}
$$

A site $u$ has coordinates $x(u)=P_\theta(u)/(a_\theta n^{2/3})$ and $s(u)=u_1/n$. The rescaled field is, at sites with $s(u)<s(v)$ and by linear interpolation otherwise (first in the transverse variable on each column, then in time),

$$
D^{(n)}\big(x(u),s(u);x(v),s(v)\big)=\frac{T(u,v)-\ell_\theta(v-u)}{b_\theta n^{1/3}} .
\tag{0.3}
$$

**Directed LPP.** Let $(Y_w)$ be i.i.d. nonconstant weights on $\mathbb Z^2$, and write $[i,t]=(i,t-i)$. Let $L_{s,t}(i,j)$ be the maximal weight sum over up-right paths from $[i,s]$ to $[j,t]$, counting the sites at times in $(s,t]$. Let $F$ be the distribution function and $S=1-F$. The hypothesis is that, after a translation with $\mathbb EY>0$ and $0<F(0)<1$, there are $a\ge0$ and $C,c>0$ with

$$
S(u+v+a)\le C\,S(u)S(v),\qquad F(-u-v)\le Ce^{-cv}F(-u)\qquad(u,v\ge0).
\tag{S}
$$

Let $f$ be the shape on the simplex and $\mathcal V=\{v\in(0,1):f(v)<\mathrm{ess\,sup}\,Y\}$. For $v\in\mathcal V$ put $d=f'(v)$, $\lambda=-f''(v)$, $b(d)=f(v)-dv$. Let $\mathsf D(d)\in(d^2,\infty)$ be the variance rate of the directional Busemann function, and put $\beta=(2\mathsf D/\lambda^2)^{1/3}$, $\alpha=(\mathsf D^2/(2\lambda))^{1/3}$. The rescaled field is, at lattice arguments and by multilinear interpolation,

$$
M_N\Big(\tfrac sN,\tfrac{i-vs}{\beta N^{2/3}},\tfrac tN,\tfrac{j-vt}{\beta N^{2/3}}\Big)=\frac{L_{s,t}(i,j)-d(j-i)-b(d)(t-s)}{\alpha N^{1/3}} .
\tag{0.4}
$$

Put $\mathbb R^4_\uparrow=\{(x,s;y,t):s<t\}$, and give $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$ the topology of locally uniform convergence. It is a Polish space.

> **Theorem 1 (zero-integrability four-parameter universality).** Assume the inputs of Section 1. There is a unique law $\mathcal P_{\mathrm{univ}}$ on $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$ with the following properties.
>
> 1. *(FPP)* If $\nu$ satisfies (U), then for every sequence $\theta_n\in[-1,1]$ the fields $D^{(n)}$ with $\theta=\theta_n$ satisfy $D^{(n)}\Rightarrow\mathcal P_{\mathrm{univ}}$ in $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$ along the full sequence $n\to\infty$.
> 2. *(LPP)* If $Y$ satisfies (S) and $v\in\mathcal V$, then $-M_N\Rightarrow\mathcal P_{\mathrm{univ}}$ in $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$ along the full sequence $N\to\infty$.
> 3. *(Structure)* $\mathcal P_{\mathrm{univ}}$ is stationary in space and time, invariant under space-time reversal, has independent time slabs, and satisfies composition (2.8) and planarity (2.9) simultaneously at all arguments. It is invariant under the scaling $D\mapsto D^{(r)}$ and the shear $D\mapsto D^{[c]}$ of (0.8) as a four-parameter field, and two-sided Brownian motion of variance $2$ is stationary for it up to height.
>
> The proof uses only the inputs of Section 1 and the classical tools (K1)–(K5) listed there. None of these is an exact formula for a lattice model.

Directions of slope outside $[-1,1]$ are covered by the symmetries of $\mathbb Z^2$.

> **Corollary 2 (the name of the limit; optional, not used anywhere else).** $\mathcal P_{\mathrm{univ}}\overset d=-\mathcal L$, where $\mathcal L$ is the directed landscape with parabola $-(y-x)^2/(t-s)$.
>
> *Proof.* The law $\mathrm{Exp}(1)$ satisfies (S) after a translation, and $\mathcal V=(0,1)$ for it. By Theorem 1(2), $-M_N\Rightarrow\mathcal P_{\mathrm{univ}}$ for this model. By Dauvergne and Virág (2021), $M_N\Rightarrow\mathcal L$ for this model in the same normalization. $\square$

### 0.2 One sign convention and the notation dictionary

**Convention.** All continuum statements are in **min-plus** form, for a *cost* field $D$. The only place where the sign changes is the definition

$$
K:=-D ,
\tag{0.5}
$$

which translates to the *reward* (max-plus) form of the LPP literature. Thus LPP enters through $D=-M$, where $M$ is a limit of $M_N$, and $K$ is not used in Sections 2–5. The **slow tail** is $\mathbb P(D\ge a)$, the lower tail of $K$. The **fast tail** is $\mathbb P(D\le-a)$, the upper tail of $K$.

| Symbol | Meaning |
|:--|:--|
| $D_{s,t}(x,y)$ | $D(x,s;y,t)$, the cost from $(x,s)$ to $(y,t)$, $s<t$; $D_t$ stands for $D_{s,s+t}$ with $s$ suppressed |
| $\mathsf k_\tau(x,y)=(y-x)^2/\tau$ | kinetic cost |
| $\mathsf S_{s,t}=D_{s,t}-\mathsf k_{t-s}$ | correction |
| $\mathcal D_{s,t}f(y)=\inf_x\{f(x)+D_{s,t}(x,y)\}$ | forward action on an initial condition |
| $\mathcal D^\top_{s,t}g(x)=\inf_y\{D_{s,t}(x,y)+g(y)\}$ | backward action on a final condition |
| $B$, $B_m(x)=B(x)+mx$ | two-sided Brownian motion of variance $2$, $B(0)=0$, independent of $D$; with drift $m$ |
| repinned $f$ | $f-f(0)$ |
| one-initial-condition law (1-IC law) | the law of $\mathcal D_{s,t}f$ for one fixed $f$ |
| sheet law | the joint law of $(x,y)\mapsto D_{s,t}(x,y)$ |
| $q_r=r^{1/3}$, $w_r=r^{2/3}$ | height and space units at duration $r$ |
| $L_h=1+\lvert\log h\rvert$ | logarithmic factor at mesh $h$ |
| $C,c$ | positive constants that may change from line to line |

Two identities are used throughout. The first is duality,

$$
\inf_y\{\mathcal D_{s,t}f(y)+g(y)\}=\inf_x\{f(x)+\mathcal D^\top_{s,t}g(x)\}.
\tag{0.6}
$$

The second is the **kinetic identity**: for $p,q>0$ and $z_*=(qx+py)/(p+q)$, the position of the chord at the cut,

$$
\frac{(z-x)^2}p+\frac{(y-z)^2}q-\frac{(y-x)^2}{p+q}=\frac{(p+q)(z-z_*)^2}{pq}\ \ge\ \frac{4(z-z_*)^2}{p+q}.
\tag{0.7}
$$

The left side is the **kinetic excess** of the cut. For $r>0$ and $c\in\mathbb R$ put

$$
D^{(r)}_{s,t}(x,y)=r^{-1/3}D_{rs,rt}(r^{2/3}x,r^{2/3}y),\qquad
D^{[c]}_{s,t}(x,y)=D_{s,t}(x+cs,y+ct)-2c(y-x)-c^2(t-s).
\tag{0.8}
$$

Both maps preserve composition. Expanding the square shows that the correction of $D^{[c]}$ at $(x,s;y,t)$ is the correction of $D$ at $(x+cs,s;y+ct,t)$. For an affine function $\phi(t)=\phi_0+ct$, write $D^{[\phi]}$ for the same formula with $x+\phi(s)$ and $y+\phi(t)$.

### 0.3 Dependency graph

Each item uses only items above it and the inputs named in its row. Two items appear here earlier than in the text: Lemma 2.4, which is a statement about fields with given one-point tails and the inequality in (2.8), and Proposition 2.12(a), which concerns the lattice profiles and fixes the units (0.2).

| Item | Statement | Uses |
|:--|:--|:--|
| Proposition 2.12(a) | the rate $\sigma(\theta)$, hence the units (0.2) | F2, F5, F6 |
| Theorem 2.1 | strip cost equals free cost up to $O(1)$ in probability | F1–F3, F5 |
| Lemma 2.2 | tightness, uniform one-point tails with exponent $1/2$ (FPP) and $1$ (LPP) | 2.12(a), F1–F3, F5, L1 |
| Lemma 2.4 | simultaneous bound on all corrections from one-point tails | only its hypotheses |
| Proposition 2.3 | stationarity, reversal, composition, planarity, independent slabs | 2.1, 2.2, 2.4, F5, L1 |
| Lemma 2.5 | geodesics, action, constrained kernels | 2.3, 2.4 |
| Lemma 2.6 | short segments on the lattice | F2, L2 |
| Lemma 2.7 | tube restriction, monotone local approximants | 2.1–2.4, 2.6 |
| Proposition 2.8 | spatial independence, including unbounded sets | 2.5, 2.7 |
| Lemma 2.9, Theorem 2.10 | monotone splitting; continuum BK inequality | 2.4, 2.5, 2.7 |
| Proposition 2.11 | closure of the FPP limits under scaling and shear | F1, 2.2, 2.12(a) |
| Proposition 2.12(b) | Brownian stationarity | F2, F5, F6, 2.12(a), 2.1–2.3 |
| Lemma 3.1 | slow-tail bootstrap $\tfrac12\to\tfrac34\to1\to\tfrac32$ | 2.2, 2.3 |
| Lemma 3.2 | fast-tail exponent $3/2$ by cell chains | 2.2, 2.3, F2, L1 |
| Theorem 3.3 | Properties 1–4 | 2.2–2.5, 2.8, 2.12(b), 3.1, 3.2, L1 |
| Theorem 4.1 | equality of 1-IC transitions | 3.3, K1, K2, K4, K5 |
| Corollary 4.2 | 1-IC scaling and shear for both models | 4.1, 2.11 |
| Lemma 5.1 | uniform estimates on cross-model pastings | 4.1, 4.2, 2.4, 2.5, 2.8, 2.10, 3.3 |
| Lemma 5.2 | $-\log p(H)=c_*H^{3/2}(1+o(1))$, $0<c_*<\infty$ | 4.2, 3.2, F4, K3 |
| Lemmas 5.3–5.4 | fast trips; two savings must meet | 5.1, 5.2, 2.10 |
| Lemma 5.5 | displacement and endpoint estimates | 5.1 |
| Lemma 5.6 | candidate entrances | 5.5 |
| Lemmas 5.7–5.9 | bend; anti-concentration; discount | 4.2, 5.1, 5.2 |
| Lemma 5.10 | components have bounded size | 5.1, 5.5–5.9, 2.5, 2.8 |
| Lemma 5.11 | compatible exteriors see no difference | 5.6, 4.1, 2.8 |
| Lemmas 5.12–5.13, Proposition 5.14 | few incompatible exteriors | 5.1, 5.3–5.6, 5.10, 2.5, 2.8 |
| Theorem 5.15, Theorem 1 | equality of sheets, full convergence | all of the above |

### 0.4 Order of constants

The parameters of Section 5 are chosen in the following order. Each depends only on earlier entries.

1. The model constants in Section 1, then the uniform constants $C,c$ of Lemmas 2.4, 3.1, 3.2, and $c_*$ of Lemma 5.2.
2. $\varepsilon=1/20$, $\vartheta=1/200$, $\delta_0=\vartheta/10=1/2000$, and $\nu=1/300$.
3. The finite list of endpoint pairs, and the target failure power $P$.
4. The logarithmic power $a$ in $B_h=q_hL_h^a$, then the bend exponent $C_1$, then $k=\lceil L_h^5\rceil$.
5. The cluster size $J=J(P,\nu,\text{list})$, then the slack power in $E_h=q_bL_h^C$.
6. The shell parameters: first the exponential-moment parameter, then $A$, then the bound $Z=Z(A)$ of Lemma 5.12.
7. $H=H(Z,\nu,P)$ for the fast trip, then the logarithmic power in condition (J3).
8. Finally $h\le h_0$, depending on everything above.

---

## 1. Pinned external inputs

The statements in this section are imported. Anchors refer to labels in the three source manuscripts, named here `planar` (*undirected FPP, fluctuations and curvature*), `landscape` (*undirected FPP, scaling limit*, only its Sections 7–9) and `lpp-general` (*directed LPP with general vertex weights*, only its Sections 1–14). A random variable $Z\ge0$ has a **uniform stretched exponential tail** if $\mathbb P(Z>v)\le Ce^{-cv^\omega}$ for $v\ge1$, with $C,c,\omega>0$ independent of all size parameters.

### 1.1 Undirected FPP under (U)

For sites $u,v$ with $l=v_1-u_1\ge2$, the **strip cost** $D^{\rm st}(u,v)$ is the minimal cost over paths inside the columns $u_1,\dots,v_1$ that use no vertical edge on the two face columns. Strips with disjoint interiors use disjoint edge sets. For $N\ge1$ and a tilt $q$ put

$$
F_{N,q}(i)=\min_{j\in\mathbb Z}\{D^{\rm st}((0,i),(N,j))-q(j-i)\},\qquad
\psi(q)=\min_\theta\{g(\theta)-q\theta\}.
\tag{1.1}
$$

Minima over paths are attained. All constants are uniform for slopes in a fixed bounded interval containing $[-1,1]$ in its interior.

* **(F1) Shape and point estimate** (`planar` Theorem A, labels `main:size`, `main:tail`, `main:shape`; `landscape` §7.1). Uniformly in $z\in\mathbb Z^2\setminus\{0\}$, $\mathrm{Var}(T(0,z))^{1/2}\asymp\mathbb ET(0,z)-\mu(z)\asymp|z|^{1/3}$, and
$$
\mathbb P\big(|T(0,z)-\mu(z)|>Cv^2|z|^{1/3}\big)\le e^{-v}\qquad(v\ge1).
\tag{1.2}
$$
For some $\gamma>0$, $g\in C^{2,\gamma}$ with $0<c\le g''\le C$ on the chart.

* **(F2) All walks from a window** (`planar` `d:allwalk`; `landscape` `eq:walk`). For $m\ge1$ take a rectangle of side lengths $m,m^{2/3}$ in the coordinates $(z_1,P_\theta(z))$. For each $v\ge1$, outside probability $Ce^{-cv}$, every walk $\pi$ starting in it, with displacement $z$, satisfies
$$
\ell_\theta(z)-T(\pi)\le C\Big(v+\frac{(z_1)_+}m\Big)m^{1/3}-c\,\frac{|P_\theta(z)|}{m^{1/3}} .
\tag{1.3}
$$
The same holds when the rectangle contains the final point instead.

* **(F3) Costs in a window** (`planar` `g:strip`, `g:cost`, (19.7)–(19.8); `landscape` `eq:window`). For bounded chord slopes, $D^{\rm st}(u,v)-T(u,v)$ has a uniform stretched exponential tail. In a time interval of length $8s$, $s\ge2$, let $Y$ be the vertical offset from a line of slope $\theta$. There are a fixed $u_*>0$ and one variable $Z\ge1$ with a uniform stretched exponential tail such that all pairs in the interval with $s\le l\le4s$, $w=P_\theta(v-u)$, $|w|\le u_*l$ satisfy
$$
|T(u,v)-\ell_\theta(v-u)|+|D^{\rm st}(u,v)-\ell_\theta(v-u)|\le C\frac{w^2}s+Cs^{1/3}\Big(Z+\log\Big(2+\frac{|Y(u)|+|Y(v)|}{s^{2/3}}\Big)\Big)^C .
\tag{1.4}
$$

* **(F4) A gain of typical order** (`planar` `g:trial`). Between sites nearest a line of slope $\theta$ at horizontal distance $s\ge s_0$, $\mathbb P(D^{\rm st}-\ell_\theta<-cs^{1/3})\ge c>0$.

* **(F5) Paths and profiles** (`planar` `g:root`, `g:rough`; `landscape` `eq:profile`). For a geodesic from $0$ with chord slope $\theta$ and horizontal length $N$, all visits to column $s$, $1\le s\le N$, satisfy $|P_\theta|\le Zs^{2/3}$ with $Z$ of uniform stretched exponential tail. The variables $|F_{N,q}(0)-N\psi(q)|/N^{1/3}$ and $|F_{N,q}(i)-F_{N,q}(j)|/\sqrt{|i-j|}$, $i\ne j$, have uniform stretched exponential tails. The increments of $F_{N,q}$ are stationary in $i$.

* **(F6) Brownian comparison along a subsequence of scales** (`planar` `h:gauss`, `j:BM`, Lemma 22.2, (22.13), (22.15); `landscape` `eq:lengths`, `eq:Brownian`). Fix $0<\zeta<1/100$. For $n=k^{20}$ let $\mathsf L=k^{19}$, $\mathsf M=\lceil n^{1+\zeta}/\mathsf L\rceil$ and $N=m\mathsf L$ with $\mathsf M\le m<2\mathsf M$. There are $a_0,\beta_0,c_0>0$ and numbers $c\le\sigma_n(\theta)\le C$, common to all these $N$ and to all tilts $|q-g'(\theta)|\le c_0n^{-1/3}$, such that for all $j,R$, all real $u_i$ and all integers $y_1<\dots<y_j$ in $[-Rn^{2/3},Rn^{2/3}]$ with gaps at least $n^{2/3-a_0}$,
$$
\Big|\mathbb E\min_i\{u_i+F_{N,q}(y_i)-F_{N,q}(0)\}-\mathbb E\min_i\{u_i+\sigma_n(\theta)\mathsf W(y_i)\}\Big|\le C_{j,R}\,n^{1/3-\beta_0},
\tag{1.5}
$$
with $\mathsf W$ a standard two-sided Brownian motion. Requiring the crossing in (1.1) to pass from strip to strip at one of the multiples of $\mathsf L$ increases the expected minimum by at most $Cn^{1/12}$.

### 1.2 Directed LPP under (S)

* **(L1) Compactness and the four properties** (`lpp-general` `prop:compact`, with `eq:rectangle`). For fixed $v\in\mathcal V$ the fields $M_N$ are tight. Every limit $M$, written as $D=-M$, satisfies: stationarity in space and time, reversal invariance, independence of consecutive slabs, and simultaneous composition; the bound
$$
\mathbb P\Big(\sup_{x\in I,\,y\in J}|\mathsf S_{0,t}(x,y)|>a\,t^{1/3}\Big)\le Ce^{-ca}\qquad(a\ge1)
\tag{1.6}
$$
uniformly in $t>0$ and in intervals $I,J$ of length $t^{2/3}$; and $\mathcal D_tB-(\mathcal D_tB)(0)\overset d=B$.

* **(L2) Penalty for all segments** (`lpp-general` `prop:regular`, `eq:penalty`, with `eq:kpz`). There are $\kappa_0>0$ and a variable $X$ with a uniform exponential tail such that, in a time interval of $\asymp N$ steps, all segments $\pi$ of $h>0$ steps with an endpoint at scaled position $x$ have rescaled reward at most
$$
X(h/N)^{\kappa_0}\log(2+|x|)-c(N/h)^{\kappa_0}\,\mathrm{diam}_x(\pi).
\tag{1.7}
$$

The lattice rewards compose exactly, and consecutive time slabs use disjoint sets of vertex weights, because the sum in $L_{s,t}$ counts the sites at times in $(s,t]$.

### 1.3 Classical tools

* **(K1)** Karlin and McGregor (1959): the density on the event of no collision for $k$ independent one-dimensional Brownian motions is $\det[\varphi(\zeta_j-x_i)]$. It is used only for $k=3$, to bound one probability.
* **(K2)** Vakhania (1975): the support of a centered Gaussian measure on a separable Banach space is the closure of the range of its covariance operator.
* **(K3)** Fekete's lemma for subadditive functions on $(0,\infty)$.
* **(K4)** Girsanov's formula, the reflection principle, and Skorokhod's representation theorem.
* **(K5)** Hoeffding's inequality, Dynkin's $\pi$-$\lambda$ theorem, and universal measurability of analytic sets.

### 1.4 What is not used

Sections 2–6 of `landscape` (scattering transforms, determinants and the identification with the directed landscape) are not used. Sections 16–18 of `lpp-general` (Brownian-queue invariance, the identification and the sharp constants) are not used. In particular, nondegeneracy of the limit is *not* taken from `lpp-general` `prop:sharp`, whose proof uses the identification. It comes from (F4) and Theorem 4.1 (see Lemma 5.2).

---

## 2. From the undirected lattice to a directed continuum metric

Throughout this section $\theta=\theta_n\in[-1,1]$ is an arbitrary sequence, $a=a_{\theta_n}$, $b=b_{\theta_n}$, and $D$ is a limit in law of $D^{(n)}$ along some subsequence. These are the **FPP limits**. An **LPP limit** is $D=-M$ with $M$ a limit of $M_N$ for fixed $v\in\mathcal V$. Statements about "a limit" hold for both, with constants uniform over the class considered.

The undirected metric raises a duality that the directed model does not have.

* The free cost $T$ composes exactly across a column, because every path visits the column, but it violates planarity. Give weight $0$ to the edges of the two edge-disjoint paths $(0,0),(-1,0),(-1,1),(-1,2),(0,2),(1,2),(2,2),(2,1)$ and $(0,1),(1,1),(1,0),(2,0)$, and weight $100$ to all other edges. Then $T((0,0),(2,1))+T((0,1),(2,0))=0$, while $T((0,0),(2,0))+T((0,1),(2,1))\ge200$.
* The strip cost $D^{\rm st}$ satisfies planarity and uses disjoint edges in disjoint strips, but it does not compose exactly.

Theorem 2.1 shows that the two costs have the same limits, so a limit inherits the good properties of both.

### 2.1 Backtracking confinement

> **Theorem 2.1 (strip cost versus free cost).** Let $u,v$ have horizontal distance $l=v_1-u_1\ge2$ and bounded chord slope. Then $D^{\rm st}(u,v)\ge T(u,v)$, and there are uniform $C,c,\omega_1>0$ with
> $$\mathbb P\big(D^{\rm st}(u,v)-T(u,v)>r\big)\le Ce^{-cr^{\omega_1}}\qquad(r\ge1).\tag{2.1}$$
> On each compact $\mathcal K\subset\mathbb R^4_\uparrow$, in raw units, $\max_{\mathcal K}(D^{\rm st}-T)=O_{\mathbb P}((\log n)^{2/\omega_1})$. Hence the rescaled fields built from $T$ and from $D^{\rm st}$ differ on $\mathcal K$ by $O_{\mathbb P}(n^{-1/3}(\log n)^{2/\omega_1})\to0$.

*Proof.* The bound (2.1) is part of (F3). We derive it from (F1), (F2), (F5) and the free part of (1.4), since the argument shows how backtracking is controlled. The inequality $D^{\rm st}\ge T$ holds because strip paths are lattice paths. Put $\mathsf p=g'(\theta)$ for the chord slope $\theta$ of $(u,v)$, so $P_\theta(v-u)=0$, and

$$
c_1:=\mu(0,1)-\max_{\theta}|g'(\theta)|>0 ,
$$

where the maximum is over the chart. This is positive because $g$ is even and strictly convex with $g(t)/|t|\to\mu(0,1)$. Let $\pi$ be a geodesic for $T(u,v)$, let $w$ be its last visit to column $u_1$, and let $w'$ be its first visit to column $v_1$.

*Step 1: order of the visits.* If $w'$ precedes $w$, the piece from $w'$ to $w$ has displacement $z$ with $z_1=-l$. By strict convexity of $\mu$ the supporting functional satisfies $\mu(z)-\ell_\theta(z)\ge c|z|\ge cl$ there. By (1.2), summed over the possible sites, this piece costs at least $\ell_\theta(z)+\tfrac c2|z|$ outside probability $Ce^{-cl^{\omega}}$. By (1.3) with $m=l$ and $v=c'l^{1/3}$ the two other pieces cost at least their supports minus $\tfrac c8l$. Adding, $T(u,v)\ge\ell_\theta(v-u)+\tfrac c4l$, which by (1.2) has probability at most $Ce^{-cl^\omega}$. So $w$ precedes $w'$ outside this probability, and the piece of $\pi$ from $w$ to $w'$ lies strictly between the face columns, except for its first and last edges, which are horizontal.

*Step 2: the last visit is close to $u$.* Let $r'=|w-u|$, a vertical distance. We show that $\mathbb P(r'>\rho)\le Ce^{-c\rho^{\omega_2}}$. Let $C_{\rm win}$ be the constant of (1.4) and set

$$
C_0=\max\Big(\Big\lceil\frac4{u_*}\Big\rceil,\Big\lceil\frac{32\,C_{\rm win}}{c_1}\Big\rceil\Big),\qquad c_0=\frac1{2C_0}.
\tag{2.2}
$$

*Large $r'$.* Apply (1.3) with $m=l$ to the prefix ending at $w$ and, with prescribed final rectangle, to the suffix starting at $w$. Adding and using (1.2) for $T(u,v)$ gives $r'\le Cv'l^{2/3}$ outside probability $Ce^{-cv'^{\omega}}$. Thus for $\rho\ge c_0l$ the event $r'>\rho$ has probability at most $C\exp(-c(\rho/l^{2/3})^\omega)\le C\exp(-c\rho^{\omega/3})$.

*Small $r'$.* Let $r$ be dyadic with $\rho\le 2r$ and $r\le c_0l$, and suppose $r\le r'<2r$. Put $\mathsf l=\lceil C_0r\rceil\le l/2+1$ and let $z_*$ be the first visit of $\pi$ to column $u_1+\mathsf l$ after $w$. Since $\pi$ is a geodesic, the cost of its prefix up to $w$ is $T(u,z_*)-T(w,z_*)$.

*Lower bound.* By (1.2) at the at most $4r$ possible sites $w$, outside probability $Cre^{-cr^{2\omega/3}}$,
$$T(u,w)-\ell_\theta(w-u)\ \ge\ (\mu(0,1)-|\mathsf p|)r'-\tfrac{c_1}2r'\ \ge\ \tfrac{c_1}2r .$$

*Upper bound.* By (F5) with chord slope $\theta$, $|P_\theta(z_*-u)|\le Z_1\mathsf l^{2/3}$. Outside probability $Ce^{-cr^{\omega'}}$ the variables $Z_1$ and $Z$ (in (1.4) at scale $s=\mathsf l$) are at most $r^{\eta_0}$, with $\eta_0$ small. Since $C_0\ge4/u_*$, the offsets are then at most $u_*\mathsf l$. Using $(A+B)^2\le2A^2+2B^2$ with $A=r'\le 2r$ and $B=Z_1\mathsf l^{2/3}$, (1.4) gives
$$T(u,z_*)-T(w,z_*)-\ell_\theta(w-u)\ \le\ \frac{8C_{\rm win}r^2}{\mathsf l}+C r^{1/3+C\eta_0}\ \le\ \frac{8C_{\rm win}}{C_0}\,r+Cr^{1/2}\ \le\ \frac{c_1}4r+Cr^{1/2}.$$

The factor $32$ in (2.2) makes the coefficient $c_1/4$, strictly below $c_1/2$, so the two bounds contradict each other for $r\ge r_0$. Summing over dyadic $r\ge\rho/2$ proves the claim. By reflection the same holds for $|w'-v|$.

*Step 3: repair.* On $\{|w-u|\le\rho,\ |w'-v|\le\rho\}$ replace the part of $\pi$ up to the site after $w$ by the horizontal edge from $u$ followed by at most $\rho$ vertical edges in column $u_1+1$, and do the same at the other end. The result is an admissible strip path. Its extra cost is at most the sum of at most $2\rho+2$ prescribed weights, chosen from $O(\rho)$ edges near $u$ and $v$. Since $\mathbb Ee^{b\tau_e}<\infty$, this is at most $C\rho$ outside probability $Ce^{-c\rho}$. This proves (2.1). For $l<C$ use a prescribed path.

*Step 4: compact sets.* At most $Cn^{10/3}$ lattice pairs enter the interpolation on $\mathcal K$. Take $r=(\log n)^{2/\omega_1}$ in (2.1) and sum. Interpolation is a convex combination, so it preserves the bound. $\square$

### 2.2 Tightness and one-point bounds

> **Lemma 2.2.** *(a)* The fields $D^{(n)}$ are tight in $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$. *(b)* There are $C,c>0$ such that for every FPP limit with $\omega_0=\tfrac12$, and for every LPP limit of a fixed model and direction with $\omega_0=1$,
> $$\mathbb P\big(|\mathsf S_{s,t}(x,y)|\ge v(t-s)^{1/3}\big)\le Ce^{-cv^{\omega_0}}\qquad(v\ge1)\tag{2.3}$$
> for all $s<t$ and all $x,y\in\mathbb R$.

*Proof.* For LPP, (b) is contained in (1.6) and tightness is in (L1).

*(b) for FPP.* Round the endpoints to sites $u,v$ and let $\theta'$ be the chord slope of $z=v-u$. Then $z_1=n(t-s)+O(1)$ and $\theta'-\theta=a(y-x)n^{-1/3}/(t-s)+O(1/n)$. By homogeneity, (F1) and (0.2),
$$\frac{\mu(z)-\ell_\theta(z)}{bn^{1/3}}=\frac{z_1\big(g(\theta')-g(\theta)-g'(\theta)(\theta'-\theta)\big)}{bn^{1/3}}\longrightarrow\frac{g''a^2}{2b}\cdot\frac{(y-x)^2}{t-s}=\mathsf k_{t-s}(x,y).\tag{2.4}$$
Since $g\in C^{2,\gamma}$, the relative error is $O(n^{-\gamma/3})$ for fixed arguments. By (1.2), $|T(u,v)-\mu(z)|\le Cv^2((t-s)n)^{1/3}$ outside probability $e^{-v}$. Dividing by $bn^{1/3}$ and passing to the limit gives (2.3) with $\omega_0=1/2$. The constants do not depend on $\theta_n$, $s,t,x,y$ or the subsequence.

*(a).* Fix a box $|x|,|y|\le R$, $|s|,|t|\le R$, $t-s\ge\delta$. All $L^p$ norms of $D^{(n)}$ at points of the box are bounded, by the same computation. Move the initial site from $u$ to $u'$, with common terminal site $v$, and put $l=\max\{2,|u_1-u_1'|,\lceil|P_\theta(u-u')|^{3/2}\rceil\}$. If $l\ge c\delta n$, the one-point bound suffices. Otherwise cut a geodesic from each of $u,u'$ to $v$ at its first hit of the column $3l$ beyond the earlier site. By (F5) both hits have transverse distance at most $C(R+z)l^{2/3}$ from both starts, outside probability $Ce^{-cz^\omega}$. Joining the other start to each hit and keeping the suffix compares the two costs. By (1.4) at scale $l$, and by prescribed paths when $l\le C(R+z)^3$, the difference is at most $C(1+R+z)^Cl^{1/3}$ in raw units. So the $L^p$ norm of the change of $D^{(n)}$ is at most
$$C_p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big).\tag{2.5}$$
Reversal gives the same for the terminal point. Kolmogorov's criterion on the four-dimensional box with $p>24$ gives tightness. $\square$

### 2.3 The structure of limits

> **Proposition 2.3.** Let $D$ be an FPP limit or an LPP limit.
>
> *(A1)* For all $x_0,s_0$, the field $D(\cdot+x_0,\cdot+s_0;\cdot+x_0,\cdot+s_0)$ has the law of $D$, and
> $$(x,s;y,t)\mapsto D(-y,-t;-x,-s)\quad\text{has the law of }D.\tag{2.6}$$
> *(A2)* For $I\subset\mathbb R$ an interval let $\mathcal F_I$ be generated by $D(x,s;y,t)$ with $s<t$ in $I$. If $I_1,\dots,I_j$ have disjoint interiors, then
> $$\mathcal F_{I_1},\dots,\mathcal F_{I_j}\ \text{are independent}.\tag{2.7}$$
> *(A2b)* Almost surely, simultaneously for all $s<r<t$ and $x,y$,
> $$D_{s,t}(x,y)=\min_{z\in\mathbb R}\{D_{s,r}(x,z)+D_{r,t}(z,y)\}.\tag{2.8}$$
> *(QUAD)* Almost surely, simultaneously for all $s<t$, $x\le x'$ and $y\le y'$,
> $$D_{s,t}(x,y)+D_{s,t}(x',y')\le D_{s,t}(x,y')+D_{s,t}(x',y).\tag{2.9}$$

*Proof.* For LPP the first three statements are in (L1), and (2.9) holds for lattice rewards with the reversed inequality, by exchanging two crossing up-right paths at a common site. It passes to the limit. We treat FPP.

*(A1).* Translation by the site $(\lfloor s_0n\rfloor,\lfloor\theta\lfloor s_0n\rfloor+ax_0n^{2/3}\rfloor)$ preserves the law of $T$ and commutes with $\ell_\theta$ and with interpolation. Its scaled coordinates converge to $(x_0,s_0)$. The reflection $u\mapsto-u$ preserves the law of the weights, and $T(-v,-u)\overset d=T(u,v)$ jointly because the metric is symmetric. Deterministic shifts act continuously on $C_{\mathrm{loc}}$.

*(A2).* Fix finitely many arguments whose times lie in one of the $I_j$. Round equal times to the same column. By Theorem 2.1 replace $T$ by $D^{\rm st}$ at these arguments. Strips with disjoint interiors use disjoint edges, even when they share a face column, because vertical edges on faces are omitted. So the lattice values are independent over $j$, and so are the limits. Finite-dimensional sets and continuity give (2.7).

*(A2b).* Let $u_1<k<v_1$ be columns. By the triangle inequality $T(u,v)\le T(u,w)+T(w,v)$ for each $w$ in column $k$, and every path from $u$ to $v$ visits column $k$, so cutting a geodesic at its first visit gives
$$T(u,v)=\min_{w:\,w_1=k}\{T(u,w)+T(w,v)\}\quad\text{exactly}.\tag{2.10}$$
The support $\ell_\theta$ is additive. Fix $(x,s),r,(y,t)$ and round. By (F5) the minimizing $w$ has tight scaled position. In a Skorokhod coupling with a.s. locally uniform convergence, the minimum over each compact window converges. This gives (2.8) at fixed arguments, hence at all rational ones. By Lemma 2.4 below, applied with $\omega_0=1/2$ — its proof uses only the inequality "$\le$" in (2.8), which follows from (2.10) and continuity — the right side of (2.8) tends to $+\infty$ as $|z|\to\infty$, locally uniformly in $(x,s,r,y,t)$. So the minimum is attained and continuous in these variables, and (2.8) holds everywhere.

*(QUAD).* Consider strip paths from $(0,i)$ to $(N,j')$ and from $(0,i')$ to $(N,j)$ with $i\le i'$, $j\le j'$. They lie in one strip and their endpoints interlace on its two faces, so as planar curves they intersect, and since $\mathbb Z^2$ is a planar graph they share a site. Exchanging the parts after this site gives two strip walks, from $(0,i)$ to $(N,j)$ and from $(0,i')$ to $(N,j')$, with the same total cost. So $D^{\rm st}$ satisfies (2.9) exactly. By Theorem 2.1 the limit does. $\square$

### 2.4 From one-point tails to a simultaneous bound

The next lemma is applied to FPP limits, LPP limits, and later to concatenations of both. We isolate its hypotheses.

> **Lemma 2.4 (simultaneous bound).** Let $D$ be a continuous random field on $\{(x,s;y,t):-4\le s<t\le5\}$ with $D_{s,t}(x,y)\le D_{s,r}(x,z)+D_{r,t}(z,y)$ always, and suppose that for some $\omega\in(0,3/2]$ and $C_1,c_1>0$
> $$\mathbb P\big(|\mathsf S_{s,t}(x,y)|\ge v(t-s)^{1/3}\big)\le C_1e^{-c_1v^\omega}\qquad(v\ge1)\tag{2.11}$$
> for all arguments. Then there is $U\ge1$ with $\mathbb P(U>v)\le Ce^{-cv^\omega}$, $C,c$ depending only on $C_1,c_1,\omega$, such that for all $0\le s<t\le1$ and all $x,y\in\mathbb R$
> $$|\mathsf S_{s,t}(x,y)|\le U\,(t-s)^{1/3}\big(1+|\log(t-s)|+\log(2+|x|+|y|)\big)^{1/\omega}.\tag{2.12}$$

*Proof.* Write $\Lambda_i(R)=1+i+\log(2+R)$. Let $\mathbb T_i=2^{-i}\mathbb Z\cap[-4,5]$ and $\mathbb X_i=2^{-i}\mathbb Z$, $i\ge0$. For $A\ge1$ let $\Omega_A$ be the event that for every $i\ge0$, all $s'<t'$ in $\mathbb T_{i+3}$ with $2^{-i-2}\le t'-s'\le2^{-i+2}$ and all $x',y'\in\mathbb X_{i+3}$,
$$|\mathsf S_{s',t'}(x',y')|\le A\,2^{-i/3}\Lambda_i(|x'|+|y'|)^{1/\omega}.\tag{2.13}$$
For given $i$ and $|x'|+|y'|\in[R,2R)$ there are at most $C2^{4i}(1+R)^2$ such choices. By (2.11) each fails with probability at most $C\exp(-cA^\omega\Lambda_i(R))$. For $A\ge A_0$ the sum over $i$ and dyadic $R$ is at most $Ce^{-cA^\omega}$.

*Upper bound.* Let $\delta=t-s\in(2^{-k},2^{-k+1}]$, $k\ge0$, and let $\mathsf v=(y-x)/(t-s)$ be the chord velocity. For $i\ge i_0:=k+3$ let $s_i$ be the smallest element of $\mathbb T_i$ with $s_i-s>2^{-i}$, and let $x_i\in\mathbb X_i$ be nearest to the chord position $x+\mathsf v(s_i-s)$. Then $s_i-s\in(2^{-i},2^{-i+1}]$ and $2^{-i-1}\le s_i-s_{i+1}\le2^{-i+1}$. Define $t_i,y_i$ in the same way from the right. The links $(x_{i+1},s_{i+1})\to(x_i,s_i)$, the middle step $(x_{i_0},s_{i_0})\to(y_{i_0},t_{i_0})$, whose duration is at least $2^{-k-1}$, and the links on the right are all covered by (2.13), the middle step with $i=k$. All positions are at most $|x|+|y|+1$ in absolute value. Nodes at distance $e_j\le2^{-i}$ from the chord have, by expanding the squares and telescoping the cross terms, total kinetic cost
$$\mathsf k_\delta(x,y)+\sum_j\frac{(e_{j+1}-e_j)^2}{\tau_j}\le\mathsf k_\delta(x,y)+C2^{-k}.\tag{2.14}$$
Subadditivity over the links with $i_0\le i<i_1$ therefore gives, on $\Omega_A$ and up to an error that tends to $0$ as $i_1\to\infty$ at fixed arguments,
$$\mathsf S_{s_{i_1},t_{i_1}}(x_{i_1},y_{i_1})\le CA2^{-k/3}\Lambda_k(|x|+|y|)^{1/\omega}+C2^{-k},\tag{2.15}$$
because $\sum_{i\ge k}2^{-i/3}(1+i)^{1/\omega}\le C2^{-k/3}(1+k)^{1/\omega}$. Let $i_1\to\infty$. The arguments on the left converge to $(x,s;y,t)\in\mathbb R^4_\uparrow$, where $\mathsf S$ is continuous. So (2.15) holds for $\mathsf S_{s,t}(x,y)$ itself, for all arguments simultaneously.

*Lower bound.* Let $\delta\in(2^{-k},2^{-k+1}]$ again. Take $s^-\in\mathbb T_{k+1}$ with $s-s^-\in[2^{-k-1},2^{-k}]$ and $x^-\in\mathbb X_{k+1}$ nearest to the chord extended backwards, and $(y^+,t^+)$ symmetrically. By subadditivity and (2.14),
$$\mathsf S_{s,t}(x,y)\ge\mathsf S_{s^-,t^+}(x^-,y^+)-\mathsf S_{s^-,s}(x^-,x)-\mathsf S_{t,t^+}(y,y^+)-C2^{-k}.$$
The first term is bounded below by (2.13) with $i=k$, since $2^{-k}\le t^+-s^-\le2^{-k+2}$, and the two others are bounded above by the first part, which holds on a slightly larger time interval. Here $|x^-|,|y^+|\le C(1+|x|+|y|)$, since the chord moves by at most $|y-x|$ in time $\delta$. $\square$

*Remarks.* (i) By scaling, if (2.11) holds at all arguments, the bound (2.12) holds on every bounded time interval, in any units, and centered at any fixed space-time point, with the same constants. (ii) The hypothesis (2.11) and the conclusion involve only the correction, so the constants do not change if $D$ is replaced by $D^{[\phi]}$ with $\phi$ affine. This uniformity in the slope is used in Lemma 5.7.

From now on the bound (2.12) is available for every limit, with $\omega=\omega_0$. Section 3 improves $\omega$ to $3/2$.

### 2.5 Geodesics, action and constrained kernels

For a continuous path $\pi:[s,t]\to\mathbb R$ let the **action** be the supremum over partitions
$$\mathsf A(\pi)=\sup_{s=t_0<\dots<t_m=t}\ \sum_jD_{t_{j-1},t_j}(\pi(t_{j-1}),\pi(t_j)).$$
By (2.8) refining a partition does not decrease the sum. By continuity of $D$ rational partitions (together with $s,t$) suffice, so $\mathsf A$ is a Borel function of $(D,\pi)$. For a closed set $F\subset\mathbb R$ define the **constrained kernel**
$$D^F_{s,t}(x,y)=\inf\{\mathsf A(\pi):\pi\in C([s,t],F),\ \pi(s)=x,\ \pi(t)=y\}\in(-\infty,\infty],\qquad x,y\in F.$$

> **Lemma 2.5.** Almost surely the following hold simultaneously for all arguments.
>
> 1. $\mathsf A$ is additive under concatenation and lower semicontinuous under uniform convergence, $\mathsf A(\pi)\ge D_{s,t}(\pi(s),\pi(t))$, and for bounded sets of endpoints and bounded $M$ the sets $\{\mathsf A\le M\}$ are compact, with a common modulus $|\pi(r)-\pi(r')|\le C|r-r'|^{1/2}$, $C$ random.
> 2. Each pair of endpoints is joined by a path with $\mathsf A(\pi)=D_{s,t}(x,y)$, called a **geodesic**. A geodesic from $x$ to $y$ passes through $z$ at time $r$ for some choice of geodesic if and only if $z$ is a minimizer in (2.8).
> 3. If $\mathsf A(\pi)<\infty$, then $\mathsf A(\pi|_{[r,r']})\to0$ as $r'\downarrow r$ and as $r\uparrow r'$.
> 4. Let $F$ be compact and let $D^{F,m,\gamma}_{s,t}(x,y)$ be the minimum of $\sum_{j=1}^{2^m}D(z_{j-1},r_{j-1};z_j,r_j)$ over nodes $z_j\in F$ at the times $r_j=s+j2^{-m}(t-s)$, with $z_0=x$, $z_{2^m}=y$ and $|z_j-z_{j-1}|\le\gamma$ (the minimum over the empty set is $+\infty$). Then for every $\gamma>0$ and every compact box $Q$ of arguments, $\min_QD^{F,m,\gamma}\to\min_QD^F$ as $m\to\infty$. The function $D^F$ is lower semicontinuous and its infimum is attained when finite.
> 5. If $x,y$ are interior points of one component of $F$, then $D^F_{s,t}(x,y)<\infty$.

*Proof.* (1) Additivity and the lower bound follow from the definition and (2.8). For each partition the sum is continuous in $\pi$, so $\mathsf A$ is lower semicontinuous. Let $\mathsf A(\pi)\le M$ with endpoints in $[-R,R]$. For $r\in(s,t)$, $D_{s,r}(x,\pi(r))+D_{r,t}(\pi(r),y)\le M$, and (2.12) with the kinetic terms bounds $|\pi(r)|$. Then for $r<r'$, $D_{r,r'}(\pi(r),\pi(r'))\le M-D_{s,r}-D_{r',t}\le M'$, and (2.12) gives $(\pi(r')-\pi(r))^2\le M''(r'-r)$. Compactness follows by the theorem of Arzelà and Ascoli and lower semicontinuity.

(2) Choose minimizers of (2.8) successively at dyadic times. If $z$ is chosen at the midpoint of an interval of length $\ell$ between chosen nodes, then (0.7) and (2.12) bound the square of its distance to the chord by $C\ell\cdot\ell^{1/3}(1+|\log\ell|)^{C}$. The increments over dyadic intervals of length $\ell$ are then $O(\ell^{1/2})$, so the nodes extend to a continuous path. Its dyadic partition sums equal $D_{s,t}(x,y)$, and by continuity of $D$ so does its action. The second statement follows by concatenation.

(3) Let $\mathsf A(\pi|_{[r,t]})<\infty$ and $\varepsilon>0$. Choose a partition $r<t_1<\dots$ of $[r,t]$ whose sum is at least $\mathsf A(\pi|_{[r,t]})-\varepsilon$. For $r'\in(r,t_1)$ the action on $[r',t]$ is at least the sum over $r',t_1,\dots$, which converges to the former sum as $r'\downarrow r$. By additivity $\limsup_{r'\downarrow r}\mathsf A(\pi|_{[r,r']})\le\varepsilon$. By (2.12) $\mathsf A(\pi|_{[r,r']})\ge D_{r,r'}(\pi(r),\pi(r'))\ge-o(1)$. The other end is symmetric.

(4) A path in $F$ with finite action has, by (1), increments at most $\gamma$ over the mesh for large $m$, and its partition sums are at most its action. So $\limsup_m\min_QD^{F,m,\gamma}\le\min_QD^F$. Conversely let nodes $z^m$ attain $\min_QD^{F,m,\gamma}$ along a subsequence on which these minima stay bounded. As in (1), the nodes have increments $O((r'-r)^{1/2})$ between mesh times, so a subsequence converges to a continuous path $\pi$ in the closed set $F$. Every dyadic partition sum of $\pi$ is a limit of partition sums of $z^m$ at a coarser level, and refining increases sums, so $\mathsf A(\pi)\le\liminf_m\min_QD^{F,m,\gamma}$. The same argument shows attainment and lower semicontinuity.

(5) Choose finitely many nodes on a straight path inside the component. By (2.12) and (0.7) geodesics between consecutive nodes with sufficiently small time steps stay near their chords, hence in $F$. Their concatenation has finite action. $\square$

Let $I$ be a compact time interval and $F$ closed. Let $\mathcal A_I(F)$ be the $\sigma$-algebra generated by the variables $\min_QD^F$, where $Q$ ranges over the countably many compact rational boxes of arguments with both times in $I$, intersected with $F$ in the spatial variables. A lower semicontinuous function is determined by these minima. For unbounded $F$ put $F_R=F\cap[-R,R]$. By (2.12) minimizing paths for arguments in $Q$ are bounded, so
$$\min_QD^F=\lim_{R\to\infty}\min_QD^{F_R}\quad\text{(the sequence is eventually constant)}.\tag{2.16}$$
If $\pi$ is a path in $F$, then $\mathsf A(\pi)$ is the supremum of the partition sums of $D^F$ along $\pi$: each such sum is at least the sum for $D$ and at most $\mathsf A(\pi)$. Hence:

$$\text{the actions of all paths in }F\text{ during }I\text{ are determined simultaneously by }\mathcal A_I(F).\tag{2.17}$$

In particular, if $D$ is resampled on $I$ from its regular conditional law given $\mathcal A_I(F)$, then almost surely no path in $F$ changes its action. Regular conditional laws exist because $C_{\mathrm{loc}}$ is Polish.

**Measurability convention.** Events of the form "there is a path (or pair of paths) with a given Borel property of positions and actions" are projections of Borel sets in a product of Polish spaces. They are analytic, hence measurable for the completed probability, and so are their complements. All probabilities below refer to completed spaces.

### 2.6 Short segments and restriction to tubes

We describe both lattice models by the same data. In the FPP model the **cost** of a path is the sum of $\tau_e$, its coordinates are $\eta_e=-\tau_e$, and the slab between two columns is crossed by strip paths. In the LPP model the cost is minus the sum of weights, the coordinates are $\eta_w=Y_w$, and slabs are crossed by up-right paths. In both cases costs are normalized as in (0.3) and (0.4) (with a minus sign in the latter), disjoint slabs use disjoint coordinates, and

$$
\text{the cost of every path is nonincreasing in every coordinate }\eta .
\tag{2.18}
$$

Let $N$ denote the scale in either model.

> **Lemma 2.6 (short segments are expensive).** Let $R,\gamma,M>0$. Consider segments of lattice paths, contained in the time window $[-R,R]$, with one endpoint at scaled position in $[-R,R]$, with scaled forward duration in $[0,\varepsilon]$ and transverse displacement at least $\gamma$. Then
> $$\lim_{\varepsilon\downarrow0}\limsup_{N\to\infty}\mathbb P\big(\text{some such segment has normalized cost at most }M\big)=0.\tag{2.19}$$
> Moreover the infimum of the normalized costs of all segments with one endpoint in $[-R,R]$ and scaled duration in $[0,2R]$ is bounded below in probability, uniformly in large $N$.

*Proof.* *FPP.* Take $m=\lfloor\varepsilon N\rfloor$ in (1.3) and cover the possible initial (or final) sites by $C_R\varepsilon^{-5/3}$ rectangles. With $v=K\log(1/\varepsilon)$ and $K$ large, outside probability $C_R\varepsilon^{-5/3+cK}$, every segment has normalized cost at least $c\gamma\varepsilon^{-1/3}-CK\varepsilon^{1/3}\log(1/\varepsilon)$, which tends to infinity. The last statement is (1.3) with $m=\lfloor2RN\rfloor$. *LPP.* By (1.7) the normalized cost is at least $c\gamma\varepsilon^{-\kappa_0}-X\varepsilon^{\kappa_0}\log(2+R)$ with $X$ tight, and in general at least $-CX\log(2+R)$. $\square$

For a mesh $\tau>0$, a step is a pair $\mathsf a=(x,s;y,s+\tau)$. Let $D^N(\mathsf a)$ be its normalized lattice cost across the slab (strip cost for FPP), and for $\gamma>0$ let $D^{N,\gamma}(\mathsf a)\ge D^N(\mathsf a)$ be the minimum over those paths whose vertices all have scaled transverse position within $\gamma$ of $x$.

> **Lemma 2.7 (tube restriction).** For $R\ge1$ and $\gamma\in(0,1]$ there is $\epsilon_{R,\gamma}(\tau)\to0$ as $\tau\downarrow0$ with
> $$\limsup_{N\to\infty}\mathbb P\big(D^{N,\gamma}(\mathsf a)\ne D^N(\mathsf a)\ \text{for some }\mathsf a\in\mathsf T_{R,\gamma}(\tau)\big)\le\epsilon_{R,\gamma}(\tau),\tag{2.20}$$
> where $\mathsf T_{R,\gamma}(\tau)$ is the set of lattice steps $\mathsf a=(x,s;y,s+\tau)$ with $s\in\tau\mathbb Z\cap[-R,R]$, $|x|\le R$ and $|x-y|\le\frac25\gamma$.

*Proof.* Fix $\tau$. Suppose the event in (2.20) occurs for $\mathsf a$. Follow a path attaining $D^N(\mathsf a)$ to its first vertex $w$ at distance at least $\gamma$ from $x$. The distance is $\gamma+O(N^{-2/3})$. Let $s+\tau'$ be the scaled time of $w$. The sup of $D^N$ over the steps considered is tight, for fixed $\tau$.

*Exit near an end.* If $\tau'\le\varepsilon\tau$ or $\tau'\ge(1-\varepsilon)\tau$, then one of the two pieces has duration at most $\varepsilon\tau$ and displacement at least $\gamma-\frac25\gamma-o(1)\ge\frac\gamma2$, and the other has cost bounded below in probability. By Lemma 2.6 the $\limsup_N$ of the probability of this case tends to $0$ as $\varepsilon\to0$.

*Exit in the middle.* If $\varepsilon\tau\le\tau'\le(1-\varepsilon)\tau$, then the cost of each piece is at least the cost between its endpoints in the field $D^{(n)}$ or $-M_N$ (free costs for FPP). Pass to a Skorokhod coupling with locally uniform convergence. The set of fields on $[-R,R+1]$ for which there are $s,x,y,z,\tau'$ in the stated closed ranges with $|z-x|=\gamma$, $|x-y|\le\frac25\gamma$ and $D_{s,s+\tau'}(x,z)+D_{s+\tau',s+\tau}(z,y)\le D_{s,s+\tau}(x,y)$ is closed. So the $\limsup_N$ of the probability is at most the probability that the limit $D$ has such a configuration. There the kinetic excess is at least
$$\frac{(|z-x|+|y-z|)^2-(y-x)^2}\tau\ge\frac{(\frac85)^2-(\frac25)^2}{\tau}\gamma^2=\frac{12}5\cdot\frac{\gamma^2}\tau,$$
by the Cauchy–Schwarz inequality, since $|y-z|\ge\frac35\gamma$. By (2.12) it is also at most $CU\tau^{1/3}(1+|\log\tau|+\log(2+R))^{1/\omega}$. So $U\ge c_{R}\gamma^2\tau^{-4/3}(1+|\log\tau|)^{-1/\omega}$, whose probability $\epsilon_{R,\gamma}(\tau)$ tends to $0$ as $\tau\to0$ and does not depend on $\varepsilon$. Let $N\to\infty$, then $\varepsilon\to0$. $\square$

The bound (2.20) is uniform over all lattice steps at once, so it applies to arbitrarily fine spatial nets at no cost. The restricted costs $D^{N,\gamma}(\mathsf a)$ depend only on coordinates in the slab of $\mathsf a$ and within $\gamma$ of $x$.

### 2.7 Spatial independence

> **Proposition 2.8 (A3).** Let $D$ be a limit, $I$ a compact time interval, and $F_1,F_2\subset\mathbb R$ closed sets at positive distance, possibly unbounded. Then $\mathcal A_I(F_1)$ and $\mathcal A_I(F_2)$ are independent. The same holds for finitely many closed sets at positive mutual distances, and conditionally on $\mathcal F_{I^c}$.

*Proof.* *Compact sets.* Let $F_1,F_2\subset[-R,R]$ have distance greater than $3\gamma$, and let $Q_1,\dots,Q_j$ be rational boxes. By Lemma 2.5(4) it suffices to prove that, for bounded continuous functions $\varphi_1,\varphi_2$ on $(-\infty,\infty]^j$,
$$\lim_{m\to\infty}\Big|\mathbb E\varphi_1(X_1^m)\varphi_2(X_2^m)-\mathbb E\varphi_1(X_1^m)\,\mathbb E\varphi_2(X_2^m)\Big|=0,\qquad X_\kappa^m=\big(\min_{Q_i}D^{F_\kappa,m,2\gamma/5}\big)_{i\le j}.$$
Fix $m$. By continuity of $D$ we may replace $Q_i$ and $F_\kappa$ by finite nets, with an error that vanishes as the nets become dense. After refining we may assume that all times used belong to one finite set. Then $X^m_\kappa$ is a continuous function of finitely many step costs $D(\mathsf a)$, with starting points in $F_\kappa$, displacement at most $\frac25\gamma$, and durations between $c2^{-m}$ and $C2^{-m}$. The proof of Lemma 2.7 applies to this finite set of time intervals. On the lattice the restricted costs $D^{N,\gamma}(\mathsf a)$ for starts in $F_1$ and for starts in $F_2$ use disjoint sets of coordinates, so they are independent. They agree with the unrestricted ones outside an event whose probability has $\limsup_N\le\epsilon(m)$, with $\epsilon(m)\to0$ as $m\to\infty$ uniformly in the nets. Let $N\to\infty$, then refine the nets, then let $m\to\infty$.

*Unbounded sets.* By the compact case $\mathcal A_I(F_1\cap[-R,R])$ and $\mathcal A_I(F_2\cap[-R,R])$ are independent for each $R$. By (2.16) each generator $\min_QD^{F_\kappa}$ of $\mathcal A_I(F_\kappa)$ is the a.s. limit of $\min_QD^{F_\kappa\cap[-R,R]}$. So bounded continuous functions of finitely many generators of $\mathcal A_I(F_1)$ and of $\mathcal A_I(F_2)$ are uncorrelated, by dominated convergence. The finite-dimensional cylinder sets form $\pi$-systems generating the two $\sigma$-algebras, and Dynkin's $\pi$-$\lambda$ theorem gives independence.

More than two sets are treated in the same way, and the conditional statement follows from (2.7). $\square$

### 2.8 The continuum BK inequality

> **Lemma 2.9 (monotone splitting).** Let $\eta=(\eta_1,\dots,\eta_n)$ have independent coordinates and let $\eta'$ be an independent copy. Let $(E_\kappa,F_\kappa)_{\kappa\in\mathcal I}$ be a finite family of pairs of increasing events such that $E_\kappa$ depends only on the coordinates in $I_\kappa$, $F_\kappa$ only on those in $J_\kappa$, and $I_\kappa\cap J_\kappa=\emptyset$. Then
> $$\mathbb P\Big(\bigcup_\kappa E_\kappa\cap F_\kappa\Big)\le\mathbb P\Big(\bigcup_\kappa\{\eta\in E_\kappa\}\cap\{\eta'\in F_\kappa\}\Big)\le\mathbb P\Big(\bigcup_\kappa E_\kappa\Big)\mathbb P\Big(\bigcup_\kappa F_\kappa\Big).\tag{2.21}$$

*Proof.* Let $\mathsf P_i$ be the probability of $\bigcup_\kappa\{\zeta\in E_\kappa\}\cap\{\zeta'\in F_\kappa\}$ when $\zeta_j,\zeta_j'$ are independent copies for $j\le i$ and $\zeta_j=\zeta_j'$ for $j>i$. Compare $\mathsf P_{i-1}$ and $\mathsf P_i$ conditionally on all coordinates other than the $i$th. Each pair $\kappa$ uses coordinate $i$ in at most one of its two events. So the union is, in terms of the $i$th coordinates $u,u'$, either certain or of the form $\{u\in A\}\cup\{u'\in A'\}$ with $A,A'\subset\mathbb R$ upward closed, possibly empty. Upward closed subsets of $\mathbb R$ are nested. If $u=u'$, the probability is $\max(\mathbb P(u\in A),\mathbb P(u\in A'))$, which is at most the probability for independent $u,u'$. So $\mathsf P_{i-1}\le\mathsf P_i$. The second inequality in (2.21) is inclusion and independence. $\square$

The monotonicity (2.18) is what makes this elementary splitting available: both members of each pair are increasing in the same coordinates $\eta$, namely $-\tau_e$ for edges and $+Y_w$ for vertices. No inequality for general events is needed.

**Pastings.** Let $0=r_0<r_1<\dots<r_j=1$ be a deterministic subdivision and mark each interval by one of two limits (from either model). Let $\mathbf L$ be the field on $[0,1]$ obtained by filling the intervals independently from their marked laws and extending by composition: $\mathbf L_{s,t}(x,y)$ is the minimum over the nodes at the subdivision times in $(s,t)$. We call $\mathbf L$ a **pasting**. Outside $[0,1]$ it is extended when needed by independent slabs of the first law. A single limit is a pasting with one mark. Section 5 gives uniform estimates for pastings. Here we only need that the lemmas above hold for each fixed pasting: (2.11) holds with some constants, by finite composition, so (2.12), Lemma 2.5 and Proposition 2.8 hold, the last one slab by slab; and Lemma 2.7 holds for meshes containing the subdivision points, with independent lattice approximations in the pieces.

For a pasting $\mathbf L$, a time interval $I\subset[0,1]$, $R\ge1$ and $a>0$ put
$$\mathsf P_{\mathbf L}(R,a)=\mathbb P\big(\exists\,s<t\text{ in }I,\ |x|,|y|\le R:\ \mathsf S_{s,t}(x,y)\le-a\big).$$
A path $\pi$ on $[s,t]$ **saves** at least $a$ if $\mathsf A(\pi)\le\mathsf k_{t-s}(\pi(s),\pi(t))-a$. Two paths **meet** if they have a common position at a common time.

> **Theorem 2.10 (continuum BK inequality).** Let $\mathbf L$ be a pasting of FPP limits and LPP limits in any order. For $a>a'>0$ and $R\ge1$, the probability that there are two paths on subintervals of $I$, with values in $[-R,R]$, which do not meet and each save at least $a$, is at most $\mathsf P_{\mathbf L}(R+1,a')^2$.

*Proof.* Let $a''=(a+a')/2$. Let $\mathsf E(\eta)$ be the event that there are two such paths whose distance at common times is at least $\eta\in(0,1]$ (no condition if there are no common times). Two paths that do not meet have positive distance at common times, by compactness, so it suffices to bound $\mathbb P(\mathsf E(\eta))$ for each $\eta$.

*Step 1: lists of nodes.* Let $\tau$ be a mesh containing the subdivision points and the endpoints of $I$, and $\delta\le\eta/12$ a spatial net size. A **list** is a sequence of net points $\zeta_{j}\in\delta\mathbb Z\cap[-R-1,R+1]$ at consecutive mesh times $j\tau$, $j_0\le j\le j_1$, with $|\zeta_{j+1}-\zeta_j|\le\eta/10$. It **passes** if
$$\sum_{j}\mathbf L_{j\tau,(j+1)\tau}(\zeta_j,\zeta_{j+1})<\mathsf k_{(j_1-j_0)\tau}(\zeta_{j_0},\zeta_{j_1})-a''.$$
A pair of lists is **allowed** if $|\zeta^1_j-\zeta^2_j|\ge5\eta/6$ at the initial times of all common steps. There are finitely many lists. On $\mathsf E(\eta)$, for all sufficiently small $\tau$ and then all sufficiently small $\delta$, there is an allowed pair of passing lists. Indeed take the mesh times inside the two time intervals and round the positions to the net. By Lemma 2.5(3) the actions, and by continuity the kinetic costs, change by $o(1)$ as $\tau\to0$. Partition sums are at most the action. For fixed $\tau$ rounding costs $o(1)$ as $\delta\to0$. The paths oscillate by less than $\eta/60$ per step for small $\tau$, so the increments of the lists are at most $\eta/60+2\delta$, which is below $\eta/10$ for small $\delta$. The separation at common times is at least $\eta-2\delta\ge5\eta/6$.

*Step 2: lattice approximation.* Approximate each piece of $\mathbf L$ by its own lattice model, independently. The coordinates are then a family of independent variables, $(-\tau_e)$ in FPP pieces and $(+Y_w)$ in LPP pieces. Restrict each step with start $\zeta_j$ to the tube of radius $\eta/4$ about $\zeta_j$. Its displacement is at most $\eta/10=\frac25\cdot\frac\eta4$, so Lemma 2.7 applies with $\gamma=\eta/4$. For an allowed pair $\kappa$ let $E_\kappa$ and $F_\kappa$ be the events that its first and its second list pass with the restricted lattice costs. By (2.18) these are increasing in all coordinates. Their coordinate sets are disjoint. In different slabs this is clear. In a common slab the tube and the chord of each list lie within $\eta/4+\eta/10$ of its node, and
$$2\Big(\frac\eta4+\frac\eta{10}\Big)=\frac{7\eta}{10}<\frac{5\eta}6 .\tag{2.22}$$
(A tube of radius $\eta/3$ would not suffice in (2.22).) By Lemma 2.9 the probability that some allowed pair passes with restricted costs is at most the square of the probability that some list passes with restricted costs. Removing the restriction lowers costs, so the latter is at most the probability that some list passes with unrestricted lattice costs.

*Step 3: limits.* The event that an allowed pair passes is open in the finite vector of step costs. Hence, by Lemma 2.7,
$$\mathbb P(\text{some allowed pair passes in }\mathbf L)\le\liminf_N\mathbb P(\text{some allowed pair passes with restricted costs})+\epsilon(\tau),$$
where $\epsilon(\tau)\to0$ as $\tau\to0$, uniformly in $\delta$. By Step 2 and the closed form of the limiting event, the right side is at most $\mathbb P(\text{some list in }\mathbf L\text{ has sum}\le\mathsf k-a'')^2+\epsilon(\tau)$. If a list has such a sum, then by composition $\mathsf S(\zeta_{j_0},\zeta_{j_1})\le-a''\le-a'$. So the bound is $\mathsf P_{\mathbf L}(R+1,a')^2+\epsilon(\tau)$. Let $\delta\to0$ and then $\tau\to0$; by Step 1 and Fatou's lemma $\mathbb P(\mathsf E(\eta))\le\mathsf P_{\mathbf L}(R+1,a')^2$. Let $\eta\downarrow0$. $\square$

### 2.9 Scaling and shear of the class of FPP limits

> **Proposition 2.11 (A4).** Let $D$ be an FPP limit along a sequence of slopes $\theta_n$. For $r>0$ and $c\in\mathbb R$ the fields $D^{(r)}$ and $D^{[c]}$ of (0.8) are FPP limits, along suitable sequences of slopes.

*Proof.* *Scaling.* $D^{(r)}$ is the limit of the fields at scale $\lfloor rn\rfloor$ with the slopes $\theta_n$, since $a,b$ depend only on the slope and the rounding of $rn$ changes coordinates by $o(1)$.

*Shear.* Let $\theta'_n=\theta_n+ca_{\theta_n}n^{-1/3}$ (if $|\theta_n'|>1$, use the chart on a slightly larger interval). Write $\theta,\theta',a,a'$ for the values at $n$. If a site $u$ has coordinates $(x,s)$ in the chart of $\theta'$, then $P_\theta(u)=P_{\theta'}(u)+(\theta'-\theta)u_1=n^{2/3}(a'x+cas)$, so its coordinates in the chart of $\theta$ are $((a'/a)x+cs,s)$. For $z=v-u$,
$$\ell_{\theta'}(z)-\ell_\theta(z)=z_1\big(g(\theta')-g(\theta)-g'(\theta)(\theta'-\theta)\big)+P_{\theta'}(z)\big(g'(\theta')-g'(\theta)\big).$$
By Taylor's formula with $g\in C^{2,\gamma}$, with $z_1=n(t-s)$ and $P_{\theta'}(z)=a'n^{2/3}(y-x)$,
$$\frac{\ell_{\theta'}(z)-\ell_\theta(z)}{bn^{1/3}}=\frac{g''a^2}{2b}\big(c^2(t-s)+2c(y-x)\big)+O(n^{-\gamma/3})+o(1)=c^2(t-s)+2c(y-x)+o(1),\tag{2.23}$$
locally uniformly. The error $O(n^{-\gamma/3})$ is the Taylor error. The $o(1)$ comes from $a'/a\to1$ and $b'/b\to1$, which hold because $g''$ and $\sigma$ are continuous. Hence the field in the chart of $\theta'$ converges along the same subsequence to $D(x+cs,s;y+ct,t)-2c(y-x)-c^2(t-s)=D^{[c]}(x,s;y,t)$. $\square$

### 2.10 The Brownian rate and Brownian stationarity

> **Proposition 2.12.** *(a)* The numbers $\sigma_n(\theta)$ of (F6) converge, along twentieth powers $n$, uniformly on the chart to a positive continuous function $\sigma(\theta)$. In particular the units (0.2) are deterministic and do not depend on a subsequence. *(b)* For every FPP limit $D$ and $t>0$, $\mathcal D_tB-(\mathcal D_tB)(0)\overset d=B$.

*Proof of (a).* Write $\mathsf p=g'(\theta)$. For an integer $w\asymp n^{2/3}$ use (1.5) with two zero prices at $0$ and $w$. The increments are centered by stationarity, and $\mathbb E\min(0,X)=-\frac12\mathbb E|X|$ for centered $X$. Hence
$$\sqrt{\frac{\pi}{2w}}\ \mathbb E|F_{N,\mathsf p}(w)-F_{N,\mathsf p}(0)|=\sigma_n(\theta)+O(n^{-\beta_0}).\tag{2.24}$$
Let $n\le n'\le\frac65n$ be twentieth powers. Their admissible ranges of $N$ overlap in an interval of length comparable to $n^{1+\zeta}$, so we may choose admissible lengths $N$ for $n$ and $N'$ for $n'$ with $|N-N'|\le Cn^{19/20}$. Call the shorter one $\mathsf s$ and the longer one $\mathsf s+\Delta$, and use one environment for both. For $i\in\{0,w\}$ we claim
$$\mathbb E\big|F_{\mathsf s+\Delta,\mathsf p}(i)-F_{\mathsf s,\mathsf p}(i)-\Delta\psi(\mathsf p)\big|\le C(1+\Delta)^{1/3}\log^2n.\tag{2.25}$$
For the upper bound on the longer profile, extend a minimizer for length $\mathsf s$ by an independent optimal tilted crossing of length $\Delta$ and use (F5). For the lower bound, cut a minimizer for length $\mathsf s+\Delta$ at its first visit to column $\mathsf s$. Its prefix is admissible for length $\mathsf s$. The height of the cut is at most $n^3$ outside a stretched exponentially small probability. From all these sites apply (1.3) with $m=\max(\Delta,1)$ and $v=\log^2n$ to the remaining walk, which may revisit earlier columns. Since $\ell_\theta(z)=\Delta\psi(\mathsf p)+\mathsf pz_2$ when $z_1=\Delta$, the loss is at most $C(1+\Delta)^{1/3}\log^2n$. Exceptional events are controlled by (F5) and the Cauchy–Schwarz inequality.

Use the same $w$ for $n$ and $n'$ in (2.24). After division by $\sqrt w\asymp n^{1/3}$, (2.25) contributes $O(n^{19/60-1/3}\log^2n)=O(n^{-1/60}\log^2n)$. So $|\sigma_n-\sigma_{n'}|\le Cn^{-\chi}$ for some $\chi>0$. Consecutive twentieth powers have ratio tending to $1$, so any two can be joined by a chain with ratios in $[\frac{21}{20},\frac65]$ except possibly the last, and summing gives uniform convergence. For fixed $n,N,w$, the left side of (2.24) is continuous in $\theta$, since $F_{N,q}(i)$ is finite and concave in $q$ and has uniform moments. So the uniform limit $\sigma$ is continuous. It is positive because $\sigma_n\ge c$.

*Proof of (b).* For general $n$ use the nearest twentieth power in (F6). Let $|q-g'(\theta)|\le c_0n^{-1/3}$, and let $j_0$ be any integer.

*Step 1: long profiles are Brownian.* We claim that
$$X_n(x)=\frac{F_{N,q}(j_0+an^{2/3}x)-F_{N,q}(j_0)}{bn^{1/3}}\Longrightarrow B\quad\text{in }C_{\mathrm{loc}}(\mathbb R),\tag{2.26}$$
uniformly over admissible $N$. Tightness follows from (F5) and Kolmogorov's criterion. For distinct nonzero points $x_1,\dots,x_j$, include the origin in (1.5). With (a) and $\sigma^2a/b^2=2$, every limit $(V_i)$ of $(X_n(x_i))$ satisfies $\mathbb E\min\{u,V_1-c_1,\dots,V_j-c_j\}=\mathbb E\min\{u,B(x_1)-c_1,\dots,B(x_j)-c_j\}$ for all real $u,c_i$. The right derivative at $u=0$ of this function is $\mathbb P(V_i>c_i\ \forall i)$, and these probabilities determine the law.

*Step 2: adding one strip.* Take $q=g'(\theta)$. Let $r$ be the multiple of $\mathsf L$ nearest to $nt$ and let $N$ be admissible with $N+r$ admissible. Use independent environments for the strip of length $r$ and for its continuation of length $N$, and let
$$G(i)=\min_k\{D^{\rm st}((0,i),(r,k))-q(k-i)+F_{N,q}(k)\}.$$
This is the profile of length $N+r$ with one imposed cut. By (F6), $0\le G(i)-F_{N+r,q}(i)$ and $\mathbb E[G(i)-F_{N+r,q}(i)]\le Cn^{1/12}=o(n^{1/3})$. Let $j_0$ be the integer nearest to $\theta r$. By (0.1),
$$\frac{G(i)-F_{N,q}(j_0)-r(g(\theta)-q\theta)}{bn^{1/3}}=\min_k\Big\{\widehat D^{(n)}(x_i,0;y_k,r/n)+X_n(y_k)\Big\},\tag{2.27}$$
where $x_i,y_k$ are the scaled coordinates, $\widehat D^{(n)}$ is the rescaled strip cost and $X_n$ is as in (2.26), independent of the strip. By (1.3) with $m$ a small multiple of $nt$, $\widehat D^{(n)}(x_i,0;y_k,r/n)\ge2|y_k-x_i|-Z_n$ with $Z_n$ tight, and by (F5) $|X_n(y)|\le Z'_n(1+|y|)^{3/4}$ with $Z'_n$ tight. So the minimizing $k$ are tight, and the right side converges in law, jointly for finitely many $x_i$, to $(\mathcal D^\top_tB)(x)=\inf_y\{D_{0,t}(x,y)+B(y)\}$.

Subtract the value at $x=0$ in (2.27). By the cut estimate the left side has the same limit as the increments of $F_{N+r,q}$, which is $B$ by Step 1. So $\mathcal D^\top_tB-(\mathcal D_t^\top B)(0)\overset d=B$. By the reversal symmetry (2.6), $\mathcal D_tB\overset d=x\mapsto(\mathcal D_t^\top\widetilde B)(-x)$ with $\widetilde B(x)=B(-x)$, which proves (b). $\square$

---

## 3. The slow-tail bootstrap and Properties 1–4

The one-point estimate (1.2) gives only the exponent $\omega_0=\frac12$ for the slow tail of an FPP limit. This section raises it to $\frac32$ using nothing but subadditivity and independence of slabs. No scaling or shear invariance is used.

### 3.1 The bootstrap

> **Lemma 3.1 (slow-tail bootstrap).** Let $D$ be a field with independent slabs and $D_{s,t}(x,y)\le D_{s,r}(x,z)+D_{r,t}(z,y)$ always. Suppose that for some $\omega\in(0,1]$, $C\ge1$ and $c>0$
> $$\mathbb P\big(\mathsf S_{s,t}(x,y)\ge v(t-s)^{1/3}\big)\le Ce^{-cv^\omega}\qquad(v\ge1)\tag{3.1}$$
> for all arguments. Then the same holds with $\omega$ replaced by $\min(\frac32\omega,1)$, and if $\omega=1$ then also with $\omega$ replaced by $\frac32$. The new constants depend only on $C,c,\omega$. Hence from $\omega_0=\frac12$ three steps give
> $$\tfrac12\ \longrightarrow\ \tfrac34\ \longrightarrow\ 1\ \longrightarrow\ \tfrac32 .\tag{3.2}$$

*Proof.* Replace $c$ by $\min(c,1)$. Fix $s<t$ and $x,y$, let $m\ge1$, and cut $[s,t]$ into $m$ equal pieces along the chord from $x$ to $y$. The kinetic costs of the pieces add up to $\mathsf k_{t-s}(x,y)$. So
$$\mathsf S_{s,t}(x,y)\le\Big(\frac{t-s}m\Big)^{1/3}\sum_{j=1}^m\xi_j,\tag{3.3}$$
where $\xi_j$ is the correction of the $j$th piece divided by $((t-s)/m)^{1/3}$. The $\xi_j$ are independent and satisfy $\mathbb P(\xi_j\ge v)\le Ce^{-cv^\omega}$, $v\ge1$. Let $M_0\ge1$ be an upper bound for $\mathbb E\xi_j^+$ depending only on $C,c,\omega$. For $a\ge16M_0$ put
$$m=\Big\lfloor\Big(\frac a{4M_0}\Big)^{3/2}\Big\rfloor\ \ge8,\qquad\text{so that}\quad am^{1/3}\ge4M_0m .\tag{3.4}$$
Hence
$$\mathbb P\big(\mathsf S_{s,t}(x,y)\ge a(t-s)^{1/3}\big)\le\mathbb P\Big(\sum_{j}\xi_j\ge4M_0m\Big).\tag{3.5}$$

*Case $\omega\le1$, first conclusion.* Let $C_4=\max(e,2C)$ and
$$K_1=\Big(\frac2c\log(C_4m)\Big)^{1/\omega}.\tag{3.6}$$
Since $c\le1$, $C_4\ge e$ and $m\ge1$, we have $K_1\ge2^{1/\omega}\ge1$. This guard allows us to use (3.1) at all levels $v\ge K_1$. Write $\xi_j^+=\xi_j^+1_{\{\xi_j\le K_1\}}+\xi_j1_{\{\xi_j>K_1\}}$. If $\sum_j\xi_j\ge4M_0m$, then one of the following occurs.

* *Bounded part:* $\sum_j\xi_j^+1_{\{\xi_j\le K_1\}}\ge2M_0m$. The summands lie in $[0,K_1]$ and have mean at most $M_0$. By Hoeffding's inequality the probability is at most $\exp(-2M_0^2m/K_1^2)$.
* *Large part:* $\sum_j\xi_j1_{\{\xi_j>K_1\}}\ge2M_0m$. Since $\omega\le1$, $(\sum_jz_j)^\omega\le\sum_jz_j^\omega$ for $z_j\ge0$. By Markov's inequality the probability is at most
$$e^{-\frac c2(2M_0m)^\omega}\prod_{j}\mathbb E\exp\big(\tfrac c2\xi_j^\omega1_{\{\xi_j>K_1\}}\big).$$
Integrating the tail,
$$\mathbb E\big[e^{\frac c2\xi_j^\omega};\xi_j>K_1\big]\le Ce^{-cK_1^\omega}e^{\frac c2K_1^\omega}+\int_{K_1}^\infty Ce^{-cv^\omega}\,d\big(e^{\frac c2v^\omega}\big)=2Ce^{-\frac c2K_1^\omega}\le\frac{2C}{C_4m}\le\frac1m.$$
So the product is at most $(1+\frac1m)^m\le e$.

Since $m\asymp a^{3/2}$, the first bound is $\exp(-c'm(\log(C_4m))^{-2/\omega})$ and the second is $e\cdot\exp(-c'm^\omega)$. Both are at most $C'\exp(-c''a^{\omega'})$ with $\omega'=\min(\frac32\omega,1)$. For $1\le a\le16M_0$ enlarge $C'$.

*Case $\omega=1$.* Then $\varphi(\lambda)=\sup\log\mathbb Ee^{\lambda\xi_j^+}$, the supremum over all laws allowed by (3.1), is finite for $\lambda<c$ and $\varphi(\lambda)\le M_0\lambda+C\lambda^2$ for small $\lambda$. Fix $\lambda_1\in(0,c)$, depending only on $C,c$, with $\varphi(\lambda_1)\le2M_0\lambda_1$. By Markov's inequality the right side of (3.5) is at most $\exp(-4M_0\lambda_1m+2M_0\lambda_1m)=\exp(-2M_0\lambda_1m)\le C'e^{-c'a^{3/2}}$. $\square$

*Remark (an alternative route).* One can instead split the pieces into blocks and bound the number of bad blocks by a dual contour argument. This gives the recursion $\omega\mapsto9\omega/(6+2\omega)$, whose iterates from $\frac12$ are about $.643,.794,.942,1.075$. It also passes $1$ after finitely many steps, after which the last step of Lemma 3.1 applies. We do not use it.

### 3.2 The fast tail

> **Lemma 3.2 (cell chains).** Let $D$ be an FPP limit or an LPP limit. Then $\mathbb P(\mathsf S_{s,t}(x,y)\le-a(t-s)^{1/3})\le Ce^{-ca^{3/2}}$ for $a\ge1$ and all arguments, with uniform $C,c$.

*Proof.* The two models are treated separately, because an exponential moment for suprema over unit intervals is available at this point only for LPP.

*LPP limits.* Fix $s,t,x,y$. By scaling the argument we may write it for $t-s=1$, $s=0$; only (1.6), which is uniform in the duration, is used. Cut $[0,1]$ into $m$ slabs of length $1/m$. Let $\mathsf z_j=x+(y-x)j/m$ and let $J_{j,i}=\mathsf z_j+[im^{-2/3},(i+1)m^{-2/3})$, $i\in\mathbb Z$. For slab $j$ and cells $i,i'$ put
$$\chi_j(i,i')=m^{1/3}\sup\Big\{-D_{\frac{j-1}m,\frac jm}(z,z')+\mathsf l_j(z,z'):z\in J_{j-1,i},\ z'\in J_{j,i'}\Big\},$$
where $\mathsf l_j(z,z')=2(y-x)\big((z'-\mathsf z_j)-(z-\mathsf z_{j-1})\big)+(y-x)^2/m$ is the linear part of the kinetic cost about the chord. Expanding the square, $-D+\mathsf l_j=-\mathsf S-m\big((z'-\mathsf z_j)-(z-\mathsf z_{j-1})\big)^2$, so by (1.6), for $\lambda=c/2$,
$$\mathbb Ee^{\lambda\chi_j(i,i')}\le Ce^{-\lambda(|i-i'|-1)_+^2},\qquad\text{hence}\qquad\sup_{j,i}\sum_{i'}\mathbb Ee^{\lambda\chi_j(i,i')}\le C_1.\tag{3.7}$$
Cut a geodesic from $x$ to $y$ at the times $j/m$. The terms $\mathsf l_j$ add up to $(y-x)^2$ along it. So $-\mathsf S_{0,1}(x,y)\le m^{-1/3}\max\sum_j\chi_j(i_{j-1},i_j)$, the maximum over chains of cells starting at the cell of $x$. By independence of the slabs, summing over chains one slab at a time,
$$\mathbb E\exp\big(-\lambda m^{1/3}\mathsf S_{0,1}(x,y)\big)\le C_1^m.\tag{3.8}$$
So $\mathbb P(\mathsf S_{0,1}(x,y)\le-a)\le\exp(-\lambda m^{1/3}a+m\log C_1)$. With $m=\lfloor\delta a^{3/2}\rfloor$ and $\delta$ small, depending only on $\lambda,C_1$, the exponent is at most $-ca^{3/2}$.

*FPP limits.* Apply (1.3) to walks of scaled forward duration at most $t-s$, at scale $m=\lfloor(t-s)n/k\rfloor$ and with $v=k$, where $k=\lceil\delta a^{3/2}\rceil$. Use one rectangle containing the initial site. Outside probability $Ce^{-ck}$, every such walk with displacement $z$ has
$$\frac{\ell_{\theta'}(z)-T}{bn^{1/3}}\le C(t-s)^{1/3}k^{2/3},$$
where $\theta'$ is the chord slope, for which $P_{\theta'}(z)=0$. Since $\ell_{\theta'}(z)=\mu(z)$ for a displacement $z$ of slope $\theta'$, (2.4) shows that the left side converges to $-\mathsf S_{s,t}(x,y)$. For $\delta$ small the right side is less than $a(t-s)^{1/3}$. $\square$

*Remark (why the increments of a stationary profile do not suffice).* It is tempting to bound $-D_{0,n}(0,0)$ by writing $(\mathcal D_{0,n}B)(0)$ as the sum of the increments $(\mathcal D_{0,j}B)(0)-(\mathcal D_{0,j-1}B)(0)$, and to apply Cramér's theorem. These increments are identically distributed but they are *not* independent. If they were, the variance of $(\mathcal D_{0,n}B)(0)$ would grow linearly in $n$, while it grows like $n^{2/3}$. The chain of cells above replaces this argument. It uses only independent slabs and the bound (1.6).

### 3.3 Properties 1–4

> **Theorem 3.3.** Let $D$ be an FPP limit or an LPP limit. The following properties hold. The constants in Properties 2 and 4 are uniform over durations $t>0$.
>
> **Property 1.** $D$ is stationary in space and time, invariant under the reversal (2.6), has independent slabs, and satisfies (2.8) simultaneously.
>
> **Property 2.** For all $t>0$ and all intervals $I,J$ of length $t^{2/3}$,
> $$\mathbb P\Big(\sup_{x\in I,y\in J}|\mathsf S_{0,t}(x,y)|>at^{1/3}\Big)\le Ce^{-ca^{3/2}}\qquad(a\ge1).\tag{3.9}$$
> More generally (2.12) holds with $\omega=\frac32$: on each bounded time interval, $|\mathsf S_{s,t}(x,y)|\le U(t-s)^{1/3}(1+|\log(t-s)|+\log(2+|x|+|y|))^{2/3}$ with $\mathbb P(U>v)\le Ce^{-cv^{3/2}}$.
>
> **Property 3.** $\mathcal D_tB-(\mathcal D_tB)(0)\overset d=B$.
>
> **Property 4.** Let $\Delta=\mathcal D_1B-B$. Let $\mathcal O_+$ consist of the function $B|_{[0,\infty)}$ and of $\Delta|_{[r,\infty)}$, and $\mathcal O_-$ of $B|_{(-\infty,0]}$ and $\Delta|_{(-\infty,-r]}$, $r\ge1$. The joint law of $(\mathcal O_-,\mathcal O_+)$ differs from the product of its marginals by at most $Ce^{-cr}$ in total variation. The same holds in normalized units for every duration, at every deterministic cut (with the increments of $B$ on each side), and for $\mathcal D^\top$.

*Proof.* Property 1 is Proposition 2.3. Property 3 is Proposition 2.12(b) for FPP and (L1) for LPP. By Lemma 2.2(b), Lemma 3.1 (three steps for FPP, one step for LPP) and Lemma 3.2, the hypothesis (2.11) holds with $\omega=\frac32$. Lemma 2.4 gives the second part of Property 2. For (3.9) normalize $t=1$. By Lemma 2.4 with $D^{[c]}$ for suitable $c$ and spatial translation (Remark (ii) after Lemma 2.4), we may assume that $I$ and $J$ are near the origin, where the logarithms are bounded.

It remains to prove Property 4, for $t=1$. We first record two estimates that are also used in Section 4.

*Localization.* Let $f=B+\phi$, where $\phi$ is deterministic and Lipschitz with constant $\mathsf b$. For every unit interval $J$,
$$\begin{aligned}
\mathbb P\Big(\sup_{J}|\mathcal D_1f-f|>a\Big)&\le C_{\mathsf b}e^{-c_{\mathsf b}a}&&(a\ge1),\\
\mathbb P\big(\text{for some }y\in J\text{ a minimizing start is farther than }r\text{ from }y\big)&\le C_{\mathsf b}e^{-c_{\mathsf b}r^2}&&(r\ge1).
\end{aligned}\tag{3.10}$$
To see this let $J=[0,1]$ and $I_i=[i,i+1]$. The competitor $x=y$ gives $\mathcal D_1f(y)-f(y)\le\mathsf S_{0,1}(y,y)$. For $x\in I_i$,
$$f(x)+D_{0,1}(x,y)-f(y)\ge(|i|-1)_+^2-\mathsf b(|i|+1)-\mathrm{osc}_i(B)-\sup_{I_i\times J}|\mathsf S_{0,1}|,$$
where $\mathrm{osc}_i(B)$ is the oscillation on the interval spanned by $I_i\cup J$. By the reflection principle $\mathbb P(\mathrm{osc}_i(B)>v)\le Ce^{-cv^2/(1+|i|)}$. Use (3.9) with thresholds that are small multiples of $a+i^2$. Since $(a+i^2)^2/(1+|i|)\ge c(a+i^2)$ and $(a+i^2)^{3/2}\ge a+i^2$, summing over $i$ gives the first bound. If a minimizing start lies in $I_i$ with $|i|\ge r-1$, then the oscillation or one of the corrections is at least $c_{\mathsf b}i^2$ for $|i|\ge C_{\mathsf b}$, and the same estimates give the second bound.

*Confinement to half-lines.* Let $F_+=[\frac r4,\infty)$ and let $G$ be the event that for every $y\ge r$ all minimizing starts for $\mathcal D_1B(y)$ are at least $\frac r2$, and that for all $x\ge\frac r2$ and $y\ge r$ every geodesic from $(x,0)$ to $(y,1)$ stays in $F_+$. We show $\mathbb P(G^c)\le Ce^{-cr^2}$ for large $r$. By (3.10), summed over unit intervals of $y$, the first requirement fails with probability at most $\sum_{j\ge r-1}Ce^{-c(j/2)^2}$. If a geodesic from $x\ge\frac r2$ to $y\ge r$ touches $\frac r4$ at time $\tau$, then its kinetic excess is at least
$$\Big(x-\frac r4+y-\frac r4\Big)^2-(y-x)^2=4\Big(x-\frac r4\Big)\Big(y-\frac r4\Big)\ge\frac32xy\ge c\,r(x+y),$$
by the Cauchy–Schwarz inequality, $x-\frac r4\ge\frac x2$ and $y-\frac r4\ge\frac34y$. By Property 2 it is at most $CU(1+\log(2+x+y))^{2/3}$. So $U\ge cr^{4/3}$, which has probability at most $Ce^{-cr^2}$.

On $G$ we have for $y\ge r$, with $D^{F_+}$ the constrained kernel,
$$\Delta(y)=\inf_{x\ge r/2}\big\{B(x)+D^{F_+}_{0,1}(x,y)\big\}-B(y)=:\Delta^+(y).$$
The function $\Delta^+$ on $[r,\infty)$ is determined by $B|_{[0,\infty)}$ and $\mathcal A_{[0,1]}(F_+)$. Define $\Delta^-$ symmetrically with $F_-=(-\infty,-\frac r4]$. By Proposition 2.8 and the independence of the two halves of $B$, the pairs $(B|_{[0,\infty)},\Delta^+)$ and $(B|_{(-\infty,0]},\Delta^-)$ are independent. Replacing $\Delta$ by $\Delta^\pm$ changes the joint law and the product of the marginals by at most $C\mathbb P(G^c)$ each. This proves Property 4 with the better bound $Ce^{-cr^2}$, which is at most $Ce^{-cr}$. Other durations follow because all estimates hold in normalized units, other cuts by stationarity, and $\mathcal D^\top$ by reversal. $\square$

We have used that the constants of (3.10) depend on the drift only through a bound for the Lipschitz constant in normalized units. For durations $t\le T_0$ and a fixed drift $m$ this constant is at most $|m|T_0^{1/3}$.

---

## 4. One initial condition determines the transition

In this section $P$ and $Q$ are two random fields with Properties 1–4, not necessarily from the same model. We write $\mathcal P_t$, $\mathcal Q_t$ for their forward actions over a time interval of length $t$ and $\mathcal P_t^\top,\mathcal Q_t^\top$ for the backward actions. Different symbols in one formula use independent fields, unless stated otherwise.

> **Theorem 4.1 (uniqueness of the transition).** For every $T>0$:
>
> 1. $(B,\mathcal P_TB)\overset d=(B,\mathcal Q_TB)$, including the absolute height.
> 2. $\mathcal P_Tf\overset d=\mathcal Q_Tf$ in $C_{\mathrm{loc}}(\mathbb R)$ for every continuous $f$ with $|f(x)|\le C(1+|x|)$, for every $f$ that is finite on a nonempty finite set and $+\infty$ elsewhere, and for every $f$ that is continuous on a compact interval and $+\infty$ elsewhere.
>
> In particular, for one fixed $x$, the law of the function $y\mapsto D_{0,T}(x,y)$ is the same for $D=P$ and $D=Q$.

*Idea.* Place $B+c$ below an upper barrier and its image $\mathcal S_TB+c$ above a lower barrier, and measure the length of the interval of allowed shifts $c$. We replace $Q$ by $P$ in one short time step after another. In each step we observe one of the two paths at a time and change to the other one when its constraint is about to bind. The record of these observations has almost the same law for both fields. Both constraints are nearly binding only if three Brownian paths stay ordered from nearly equal starting points, which is rare enough to sum over all steps.

### 4.1 Drifts

> **Step 4.1.** For $\mathcal S\in\{\mathcal P,\mathcal Q\}$, $m\in\mathbb R$ and $t>0$,
> $$\mathcal S_tB_m-(\mathcal S_tB_m)(0)\overset d=B_m,\qquad\mathbb E(\mathcal S_tB_m)(0)=-\frac{tm^2}4.\tag{4.1}$$

*Proof.* *Increments.* Fix $w>0$ and $n\ge1$, put $Y=\mathcal S_tB$ and $\rho(f)=\exp\{\frac m2(f(nw)-f(0))-\frac{m^2}4nw\}$. By Property 3, $\mathbb E\rho(B)=\mathbb E\rho(Y)=1$. Under the probability with density $\rho(B)$ the path $B$ has drift $m$ on $[0,nw]$ and no drift elsewhere, so it is $B+\phi$ with $\phi$ Lipschitz with constant $|m|$. By (3.10) the expectation of $|\log(\rho(B)/\rho(Y))|=\frac{|m|}2|(Y-B)(nw)-(Y-B)(0)|$ under this probability is at most $C_{m,t}$.

Let $\varphi$ be a bounded continuous test of a path on $[0,w]$. Under $\rho(Y)$ the blocks $(Y((i-1)w+\cdot)-Y((i-1)w))$, $i\le n$, are independent Brownian blocks with drift $m$. Let $\pi_n$ be the probability under $\rho(Y)$ that the empirical mean of $\varphi$ over the blocks differs from its expectation by more than $\varepsilon$. Then $\pi_n\to0$. For the same event $E$ and every $\tau>0$,
$$\mathbb E[\rho(B);E]\le e^\tau\,\mathbb E[\rho(Y);E]+\mathbb E\big[\rho(B);\log(\rho(B)/\rho(Y))>\tau\big]\le e^\tau\pi_n+C_{m,t}/\tau.$$
Let $n\to\infty$, then $\tau\to\infty$. The empirical means converge in probability under $\rho(B)$ too. Since $\varphi$ is bounded, the averages over $i$ of the expectations of $\varphi$ on the $i$th block converge. Now extend the drift of the input to the whole line, with the same $B$ and the same field. The output on a block at distance $d$ from the ends of $[0,nw]$ changes its increments only if a minimizing start of one of the two inputs lies outside $[0,nw]$, which by (3.10) has probability at most $Ce^{-cd^2}$. So the average over $i$ changes by $O(1/n)$. For the input $B_m$ all blocks have the same law, by stationarity of the field and of the increments of $B_m$. Hence each block of $\mathcal S_tB_m$ has the law of a block of $B_m$. Since $w$ is arbitrary, the first part of (4.1) follows.

*Mean.* By composition, independence and the first part, $\mathbb E(\mathcal S_{t+s}B_m)(0)=\mathbb E(\mathcal S_tB_m)(0)+\mathbb E(\mathcal S_sB_m)(0)$. Completing the square, $mx+x^2/t=(x+\frac{mt}2)^2/t-\frac{m^2t}4$. Put $x_0=-\frac{mt}2$ and $x=x_0+\xi$. Then
$$(\mathcal S_tB_m)(0)=-\frac{m^2t}4+B(x_0)+\inf_\xi\Big\{B(x_0+\xi)-B(x_0)+\mathsf S_{0,t}(x_0+\xi,0)+\frac{\xi^2}t\Big\}.$$
The expectation of $B(x_0)$ is $0$. The infimum has expected absolute value at most $Ct^{1/3}$, uniformly in $x_0$, by the argument for (3.10) and (3.9), which is uniform over pairs of intervals. Use this at time $nt$ together with additivity, divide by $n$, and let $n\to\infty$. $\square$

### 4.2 Boundary increments

Let $h\in(0,1]$ be small, and put
$$g=h^{3/5},\qquad l=h^{19/30}.$$
Write $O(h^\infty)$ for a quantity that is at most $C_\kappa h^\kappa$ for every $\kappa>0$, uniformly in the stated parameters. Since $l/h^{2/3}=h^{-1/30}$, Property 4 separates observations at clearance $l$ or more with error $O(h^\infty)$.

Let $\mathcal R\in\{\mathcal P_h,\mathcal Q_h,\mathcal P_h^\top,\mathcal Q_h^\top\}$ and $Y=\mathcal RB$. For a deterministic interval $[p,q]$, possibly a point, and $r>0$ put
$$\Delta^-_r=Y(p)-B(p-r),\qquad Z=(Y(x)-Y(p))_{p\le x\le q},\qquad\Delta^+_r=B(q+r)-Y(q).\tag{4.2}$$

> **Step 4.2.** Uniformly in $[p,q]$: (i) the law of $(\Delta_g^-,Z,\Delta_g^+)$ is within $O(h^\infty)$ in total variation of the product of its marginals; (ii) the law of $\Delta_g^-$ for one choice of $\mathcal R$ and the law of $-\Delta_g^+$ for any other choice are within $O(h^\infty)$ in total variation.

*Proof.* For measurable $|\varphi|\le1$ let
$$F_\varphi(u,v)=\mathbb E\big[\varphi(Z)e^{u\Delta^-_l+v\Delta_l^+-l(u^2+v^2)}\big],\qquad\mathsf L(u)=F_1(u,0),\quad\mathsf N(v)=F_1(0,v).$$
We use formal Taylor series at $0$ and write $\simeq$ if each fixed coefficient agrees up to $O(h^\infty)$, uniformly in $\varphi$ and $[p,q]$. By (3.10) in the units of $h$, $\|\Delta_l^\pm\|_{L^k}\le C_k\sqrt l$ for each $k$.

*Factorization.* We claim
$$F_\varphi(u,v)\,\mathsf N(u)\,\mathsf L(v)\simeq\mathbb E\varphi(Z).\tag{4.3}$$
Add $B(p-l)-Y(p-2l)$ to $\Delta_l^-$ and $Y(q+2l)-B(q+l)$ to $\Delta_l^+$. The sums are $Y(p)-Y(p-2l)$ and $Y(q+2l)-Y(q)$, which by Property 3 are independent normal variables of variance $4l$, independent of $Z$. Their joint exponential moment is $e^{2l(u^2+v^2)}$. The two added variables have the laws of $\Delta_l^+$ and $\Delta_l^-$ at the points $p-2l$ and $q+2l$. Cut at $p-l$ and at $q+l$. The first added variable is $B(p-l)-B(p-2l)-(Y-B)(p-2l)$, and the triple is determined by increments of $B$ in $[p-l,q+l]$ and by $Y-B$ on $[p,q]$. So Property 4, applied at the two cuts, shows that the two added variables and the triple are independent up to $O(h^\infty)$. On a coupling, the Cauchy–Schwarz inequality transfers this to the coefficients. The factor $e^{-2l(u^2+v^2)}$ on the left side cancels the Gaussian moment.

*The functions $\mathsf L$ and $\mathsf N$.* For $p=q$, $\Delta_l^-+\Delta_l^+=B(p+l)-B(p-l)$ has variance $4l$, so $F_1(\xi,\xi)=1$, and (4.3) gives $\mathsf L\mathsf N\simeq1$. Therefore $F_1(u,v)\simeq\mathsf L(u)\mathsf N(v)$. Differentiate in $u$ and set $u=v=\xi$:
$$\frac{\mathsf L'}{\mathsf L}(\xi)\simeq\partial_uF_1(\xi,\xi)=\mathbb E\Big[(\Delta_l^--2l\xi)\,e^{\xi(B(p+l)-B(p-l))-2l\xi^2}\Big].$$
For real $|\xi|\le1$ the exponential is the density that adds the drift $2\xi$ on $[p-l,p+l]$. Under it $B(p)-B(p-l)$ has mean $2l\xi$, so the right side is the mean of $Y(p)-B(p)$ for the input with this drift. By (3.10), extending the drift to the whole line changes this by $O(h^\infty)$, and by stationarity and (4.1) with $m=2\xi$ the mean is $-h\xi^2$. To pass from real $\xi$ to coefficients, note that all fixed derivatives in $\xi$ are bounded. A difference quotient of order $j$ with step $h^\kappa$ has truncation error $O_j(h^\kappa)$, and division by $h^{\kappa j}$ preserves $O(h^\infty)$. Hence $\mathsf L'/\mathsf L\simeq-h\xi^2$ and
$$\mathsf L(\xi)\simeq e^{-h\xi^3/3},\qquad\mathsf N(\xi)\simeq e^{h\xi^3/3},\qquad\mathsf L(\xi)\simeq\mathsf N(-\xi).\tag{4.4}$$
These series do not depend on the choice of $\mathcal R$. By (4.3), $F_\varphi(u,v)\simeq\mathsf L(u)\mathsf N(v)\mathbb E\varphi(Z)$.

*From coefficients to total variation.* We have $\Delta_g^-=\Delta_l^-+(B(p-l)-B(p-g))$ and $\Delta_g^+=\Delta_l^++(B(q+g)-B(q+l))$. By Property 4 at the cuts $p-l$ and $q+l$, the added increments are, up to $O(h^\infty)$, independent of the triple at $l$ and of each other. They are normal with variance $2(g-l)\ge g$. So, up to $O(h^\infty)$, the expectation of a test $|\Psi|\le1$ of $(\Delta_g^-,Z,\Delta_g^+)$ equals $\mathbb E\widetilde\Psi(\Delta_l^-,Z,\Delta_l^+)$, where $\widetilde\Psi$ has derivatives of order $k$ in the outer variables bounded by $C_kg^{-k/2}$. Expand $\widetilde\Psi$ to order $k-1$ in the outer variables about $0$. The coefficients are bounded functions of $Z$ times powers of $g^{-1/2}$, so by (4.4) and (4.3) the expected Taylor polynomials agree up to $O(h^\infty)$ for the law of the triple and for the product law. The expected remainders are at most $C_k(l/g)^{k/2}=C_kh^{k/60}$. Since $k$ is arbitrary, (i) follows. For (ii) apply the same argument to one variable: the coefficients of $\mathsf L(u)$, for $\Delta_l^-$, agree with those of $\mathsf N(-u)$, for $-\Delta_l^+$. $\square$

### 4.3 Observing one path at a time

For $\mathcal S\in\{\mathcal P,\mathcal Q\}$ compare the two pairs
$$(+)\quad(X,Y)=(B,\mathcal S_hB),\qquad\qquad(-)\quad(X,Y)=\big(-\mathcal Q_h^\top(-B),\,B\big).\tag{4.5}$$
Take a deterministic interval with left endpoint $x_0$, divided into at most $h^{-C}$ cells of length $2g$. An **observation rule** starts by observing $X$ on the first cell. After each observed cell, as a function of everything observed so far, it either observes the same path on the next cell, or skips one cell and observes the other path on the cell after it. The **record** consists of the choices and of the observed values, all relative to $X(x_0)$.

> **Step 4.3.** The laws of the record under $(+)$ and $(-)$ differ by $O(h^\infty)$ in total variation, uniformly over all observation rules.

*Proof.* For a run of observations of a path $C\in\{X,Y\}$ from $p$ to $q$ consider the incoming, internal and outgoing increments
$$C(p)-B(p-g),\qquad(C(x)-C(p))_{p\le x\le q},\qquad B(q+g)-C(q).\tag{4.6}$$
When a run ends at $q$ and the next run, of the other path $C'$, starts at $p'=q+2g$, the observed jump is $C'(p')-C(q)=[C'(p')-B(p'-g)]+[B(q+g)-C(q)]$, the incoming increment of the new run plus the outgoing increment of the old one.

For a deterministic run $[p,q]$ the triple (4.6) has, up to $O(h^\infty)$, independent components. If $C=B$ this is exact. If $C=\mathcal S_hB$ it is Step 4.2(i). If $C=-\mathcal Q_h^\top(-B)$ it is Step 4.2(i) for the input $-B$, with all signs changed. The internal increments are Brownian of variance rate $2$ in all cases, by Property 3.

*Random runs.* Define the **ideal record**: internal increments are those of a Brownian motion, observed until the rule ends the run; after a run from $X$ to $Y$ or from $Y$ to $X$ an independent jump is drawn from the convolution of the corresponding outgoing and incoming laws. We compare the actual record to the ideal one by replacing runs in decreasing order of their starting points $p$. Fix a bounded test function of the record. Suppose that all runs starting to the right of $p$ have been replaced, so that the test is now a bounded function $\Phi$ of the record up to the end of the last run starting at or before $p$, and of its outgoing increment. The event that a run of $C$ starts at $p$, and the record up to then, depend only on increments of $B$ to the left of $p-g$ and on values of $X-Y$ to the left of $p-2g$. The incoming increment at $p$, and the candidate run on $[p,q]$ with its outgoing increment, depend only on increments of $B$ to the right of $p-g$ and on values of $X-Y$ to the right of $p$. Cut at $p-g$ with clearance $g$. By Property 4 the two collections are independent up to $O(h^\infty)$. For each of the polynomially many candidate ends $q$, multiply by the indicator that the run starts at $p$ and ends at $q$, which is a function of the past and of the incoming and internal increments only, and replace the triple on $[p,q]$ by independent components. The incoming law does not depend on $q$, the internal increments for different $q$ are restrictions of one Brownian motion, and the outgoing law does not depend on $q$ by stationarity. So the sum over $q$ is the ideal run from $p$. There are at most $h^{-C}$ pairs $(p,q)$, so the total error is $O(h^\infty)$. The first run has no past and no incoming increment.

*The ideal records agree.* Let $\mathcal N_g$ be a centered normal variable of variance $2g$. The jumps have the following laws, with independent summands.

| Change | under $(+)$ | under $(-)$ |
|:--|:--|:--|
| from $X$ to $Y$ | $\mathcal N_g+\Delta_g^-$ for $\mathcal S_h$ | $-\Delta_g^+$ for $\mathcal Q_h^\top$, plus $\mathcal N_g$ |
| from $Y$ to $X$ | $\Delta_g^+$ for $\mathcal S_h$, plus $\mathcal N_g$ | $\mathcal N_g-\Delta_g^-$ for $\mathcal Q_h^\top$ |

By Step 4.2(ii) the laws in each row agree up to $O(h^\infty)$. There are at most $h^{-C}$ jumps. $\square$

### 4.4 Two barriers

For functions $A,U,X,Y$ put
$$\mathsf H_{A,U}(X,Y)=\mathrm{length}\{c\in\mathbb R:X+c\le A,\ Y+c\ge U\ \text{everywhere}\}=\big[\inf(A-X)-\sup(U-Y)\big]_+.\tag{4.7}$$
Let $L=L_0+c_1$ and $V=V_0+c_2$, where $L_0,V_0$ are independent random functions whose laws have bounded densities with respect to the law of $x\mapsto B(x)+|x|$, and $c_1,c_2$ are constants. All barriers, fields and $B$ are independent. For $\mathcal S\in\{\mathcal P,\mathcal Q\}$ and $0\le s\le T$ put
$$J_{\mathcal S}(s)=\mathbb E\,\mathsf H_{\mathcal Q_{T-s}L,\,-\mathcal S_s^\top V}(B,B),\tag{4.8}$$
where the actions at duration $0$ are the identity.

> **Step 4.4 (telescoping).** For $0<h\le T-s$ let $A=\mathcal Q_{T-s-h}L$ and $U=-\mathcal S_s^\top V$. With $(X,Y)$ as in (4.5), independent of $(A,U)$,
> $$J_{\mathcal S}(s+h)-J_{\mathcal S}(s)=\mathbb E_+\mathsf H_{A,U}(X,Y)-\mathbb E_-\mathsf H_{A,U}(X,Y).\tag{4.9}$$
> Moreover $J_{\mathcal S}(0)$ does not depend on $\mathcal S$, and $J_{\mathcal S}(T)=\mathbb E\,\mathsf H_{L,-V}(B,\mathcal S_TB)$.

*Proof.* In $J_{\mathcal S}(s+h)$ the conditions are $B+c\le A$ and $B+c\ge-\mathcal S_{s+h}^\top V$. By composition $\mathcal S_{s+h}^\top V=\mathcal S_h^\top\mathcal S_s^\top V=\mathcal S_h^\top(-U)$ in law. By (0.6),
$$\inf\big(B+c+\mathcal S_h^\top(-U)\big)\ge0\iff\inf\big(\mathcal S_hB+c-U\big)\ge0 .$$
So the conditions are $X+c\le A$, $Y+c\ge U$ for $(X,Y)=(B,\mathcal S_hB)$. In $J_{\mathcal S}(s)$ the conditions are $B+c\ge U$ and $B+c\le\mathcal Q_hA$. The second one says that $B(y)+c\le A(x)+Q_h(x,y)$ for all $x,y$, that is, $-\big(\mathcal Q_h^\top(-B)\big)(x)+c\le A(x)$ for all $x$. So the conditions are $X+c\le A$, $Y+c\ge U$ for the pair $(-)$. The last statements are the cases $s=0$, and $s=T$ with (0.6) again. $\square$

Testing (4.7) at the origin,
$$\mathsf H_{A,U}(X,Y)\le|A(0)|+|U(0)|+|X(0)|+|Y(0)|,\tag{4.10}$$
and the same bound holds for $|c|$ for every allowed $c$, and when the conditions are imposed only on a set containing $0$. By (3.10) the right side has exponential tails, uniformly in $s$. So events of probability $O(h^\infty)$ contribute $O(h^\infty)$ to (4.9).

Put $\Lambda=\log(1/h)$ and
$$\eta=\sqrt g\,\Lambda^2=h^{3/10}\Lambda^2,\qquad M=2g\Big\lceil\frac{\Lambda^2}{2g}\Big\rceil .$$

> **Step 4.5 (local comparison with Brownian motion).** Let $|x|\le M+2$, and let $E$ be an event depending on the increments on $[x-1,x+1]$ of $A$, of $U$, and on variables independent of $(A,U)$. Let $\varpi$ be its probability when the increments of $A$ and $U$ are replaced by those of two independent Brownian motions of variance rate $2$. Then
> $$\mathbb P(E)\le h^{-o(1)}\varpi^{9/10}+O(h^\infty).\tag{4.11}$$

*Proof.* Write $A=\mathcal Q_tL$ with $t=T-s-h\in[0,T]$. Replace the laws of $L_0$ and $V_0$ by the law of $B+|\cdot|$, at the cost of a constant factor. Let $\Lambda_1=\Lambda^{2/3}$. By (3.10), in the units of $t$, all minimizing starts for outputs in $[x-1,x+1]$ lie in $\mathsf I=[x-\Lambda_1,x+\Lambda_1]$ outside an event of probability at most $C(1+t^{-2/3})\exp(-c_T\Lambda_1^2/t^{4/3})=O(h^\infty)$, since $\Lambda_1^2=\Lambda^{4/3}$. This holds for the input $B+|\cdot|$ and for the input $B$. With the starts restricted to $\mathsf I$, the increments of the output depend only on the field and on the increments of the input on $\mathsf I$. On $\mathsf I$ the law of the increments of $B+|\cdot|$ has a density $\rho$ with respect to that of $B$, with
$$\|\rho\|_{L^{10}}=\exp\Big(\tfrac{9}{4}\cdot2\Lambda_1\Big)=h^{-o(1)} ,$$
because the drift is $\pm1$ (split at $0$ if $0\in\mathsf I$). The same holds for $U=-\mathcal S_s^\top V$. By Hölder's inequality with exponents $10$ and $\frac{10}9$, the probability is at most $\|\rho\|_{L^{10}}^2$ times the $\frac9{10}$th power of the probability for the input $B$ in both barriers, with restricted starts. Remove the restriction at cost $O(h^\infty)$, and use Property 3 for $\mathcal Q_t$ and for $\mathcal S_s^\top$. At duration $0$ no localization is needed. $\square$

> **Step 4.6 (three ordered Brownian motions).** Three independent Brownian motions of variance rate $2$ started at $-\epsilon,0,\epsilon$ keep their order for one unit of time with probability at most $C\epsilon^3$, $0<\epsilon\le1$. Starting in order with gaps at most $\epsilon$ does not increase the bound.

*Proof.* Enlarging the gaps increases the probability, so the second statement follows from the first. By (K1) the density of the endpoints $\zeta_1<\zeta_2<\zeta_3$ on the event of no collision is $\det[\varphi(\zeta_j-x_i)]_{i,j\le3}$, $x=(-\epsilon,0,\epsilon)$, with $\varphi$ the normal density of variance $2$. Add the first row to the third and subtract twice the second. The new third row is a second difference, bounded by $C\epsilon^2$ in $L^1$. Subtract the second row from the first. The new first row is bounded by $C\epsilon$ in $L^1$. Expanding the determinant and integrating gives $C\epsilon^3$. $\square$

> **Step 4.7 (good events).** Outside an event of probability $O(h^\infty)$ the following hold, uniformly in $s$.
>
> 1. $A,U,X,Y$ oscillate by at most $\eta$ over distances at most $6g$ in $[-M-2,M+2]$, and $|X-Y|\le\eta$ there.
> 2. For $|x|\ge M-6g$: $A(x)\ge\frac58|x|$, $U(x)\le-\frac58|x|$, $|X(x)|,|Y(x)|\le\frac18|x|$.
> 3. Every shift $c$ allowed on $[-M,M]$ satisfies $|c|\le\frac M8$.
>
> Moreover the expectation of $\mathsf H_{A,U}(X,Y)1\{\inf_{[-M,M]}(A-U)<40\eta\}$ is at most $h^{33/25-o(1)}$.

*Proof.* (1) By the reflection principle an oscillation of $\eta$ over $6g$ has Brownian probability $C\exp(-c\eta^2/g)=C\exp(-c\Lambda^4)$, and (4.11) transfers this to the barriers. There are $h^{-C}$ intervals. By (3.10) in the units of $h$, $|X-Y|\le\eta$ fails with probability at most $h^{-C}\exp(-c\eta/h^{1/3})=O(h^\infty)$, since $\eta h^{-1/3}\ge h^{-1/30}$. (2) The inputs of the barriers have drift $\pm1$. By (3.10) and the reflection principle, summed over unit intervals with thresholds that are small multiples of $|x|\ge M/2\ge\Lambda^2/2$, the probability of failure is at most $Ce^{-c\Lambda^2}$. (3) This follows from (4.10) and $M\ge\Lambda^2$.

For the last statement, suppose that (1) holds, that $c$ is allowed, and that $(A-U)(z)<40\eta$ for some $z\in[-M,M]$. Let $x$ be the cell endpoint nearest to $z$. By (1), $(A-U)(x)\le42\eta$, and by (4.7) the length is at most $(A-U)(x)+(Y-X)(x)\le43\eta$. On $[x-1,x+1]$, $X+c\le A$, $Y+c\ge U$ and $|X-Y|\le\eta$ give $U-\eta\le B+c\le A+\eta$, whichever of $X,Y$ is $B$. At $x$ the gaps between $U$, $B+c$ and $A$ are at most $43\eta$. So for $y\in[x-1,x+1]$
$$U(y)-U(x)-46\eta\ <\ B(y)-B(x)\ <\ A(y)-A(x)+46\eta .$$
The three increments are independent. After replacing those of $A$ and $U$ by Brownian ones, the two sides of $x$ are independent and by Step 4.6 each has probability at most $C\eta^3$. So $\varpi\le C\eta^6$, and by (4.11) and summation over the at most $C(1+M/g)$ cell endpoints the expectation is at most
$$C(1+M/g)\,h^{-o(1)}\,\eta\cdot\eta^{54/10}+O(h^\infty)=h^{-\frac35+\frac3{10}\cdot\frac{64}{10}-o(1)}=h^{\frac{33}{25}-o(1)}.\qquad\square$$

> **Step 4.8 (causal switching).** $|\mathbb E_+\mathsf H_{A,U}(X,Y)-\mathbb E_-\mathsf H_{A,U}(X,Y)|\le h^{33/25-o(1)}$, uniformly in $s$.

*Proof.* Discard barriers with $\inf_{[-M,M]}(A-U)<40\eta$ by Step 4.7. This is a condition on the barriers only. For the other barriers fix a number $z$ with $|z|\le M/2$ and test the shift $c=z-X(-M)$, so that $X(-M)+c=z$. Take the cells of length $2g$ in $[-M,M]$. While observing $X$ we test $X+c\le A$ on the observed cells, and the **untested margin** is $X+c-U$. While observing $Y$ we test $Y+c\ge U$, and the untested margin is $A-Y-c$. The rule is the following.

*At the right endpoint of each observed cell, if the untested margin is at most $10\eta$, skip one cell and observe the other path on the cell after it. Otherwise continue with the same path.*

The margins are functions of the barriers, of $z$ and of the record, so this is an observation rule given the barriers. The number $z$ **passes** if all tests on observed cells succeed.

*Margins.* Work on the good event of Step 4.7. At the start, $X(-M)+c-U(-M)\ge-\frac M2+\frac58M=\frac M8>10\eta$. Over one cell a margin changes by at most $2\eta$. The untested margin of one path plus the tested margin of the same path is $A-U\ge40\eta$. Since $|X-Y|\le\eta$, at each point the margins $X+c-U$ and $A-Y-c$ add up to at least $39\eta$.

* During a run the untested margin exceeds $10\eta$ at the left endpoint of every observed cell except possibly the first one of the run, where it is at least $27\eta$ (shown below) or at least $\frac M8$. So it is at least $8\eta$ on every observed cell. The other path differs by at most $\eta$, so the omitted constraint holds on these cells.
* At a switch at the point $q$ the untested margin lies in $[8\eta,10\eta]$, so on the skipped cell $[q,q+2g]$ it lies in $[6\eta,12\eta]$. For the old path the other margin is then at least $40\eta-12\eta=28\eta$ there, and for the new path at least $27\eta$. Both constraints hold on the skipped cell: one with margin at least $27\eta$, the other with margin at least $6\eta-\eta>0$. The new run starts with untested margin at least $27\eta$.

By induction all omitted constraints hold. The last cell, if skipped, is covered by the same estimate. Therefore $z$ passes if and only if $c$ is allowed on $[-M,M]$. In that case $|c|\le\frac M8$ by Step 4.7(3), and for $|x|\ge M$ we have $X(x)+c\le\frac{|x|}8+\frac{|x|}8<\frac58|x|\le A(x)$ and similarly $Y(x)+c>U(x)$. So $c$ is allowed everywhere. Conversely an allowed $c$ gives a passing $z=c+X(-M)$ with $|z|\le\frac M8+\frac M8=\frac M4$. Hence on the good event
$$\mathsf H_{A,U}(X,Y)=\int_{-M/2}^{M/2}1\{z\text{ passes}\}\,dz .\tag{4.12}$$

*Comparison.* For fixed barriers and fixed $z$, the event that $z$ passes is a function of the record of an observation rule. By Step 4.3 its probabilities under $(+)$ and $(-)$ differ by $O(h^\infty)$, uniformly. Integrate over $z$, which costs a factor $M=O(\Lambda^2)$, and over the barriers. $\square$

**Conclusion of the interpolation.** Take $h=T/n$ and sum (4.9) over $s=0,h,\dots,(n-1)h$. The total error is $\frac Th\,h^{33/25-o(1)}=h^{8/25-o(1)}\to0$, since $\frac{33}{25}>1$. With Step 4.4,
$$\mathbb E\,\mathsf H_{L,-V}(B,\mathcal P_TB)=\mathbb E\,\mathsf H_{L,-V}(B,\mathcal Q_TB).\tag{4.13}$$

### 4.5 Recovering the law

*Deterministic barriers.* Let $E$ be the space of continuous $f$ with $f(x)/(1+|x|)\to0$ as $|x|\to\infty$, with norm $\|f\|_E=\sup|f(x)|/(1+|x|)$. It is separable. The law of $B$ is a centered Gaussian measure on $E$. By (K2) its support is the closure of the range of the covariance operator. The range contains, for $0<\delta\le|x|$, the functions $y\mapsto\mathbb E[B(y)(2B(x)-B(x-\delta)-B(x+\delta))]$, which are triangles supported on $[x-\delta,x+\delta]$. Their span is dense in $E_0=\{f\in E:f(0)=0\}$. So the support is $E_0$.

Given $f_1,f_2\in E_0$ and $\epsilon>0$, take for $L_0-|\cdot|$ and $V_0-|\cdot|$ the law of $B$ conditioned on the ball of radius $\epsilon$ about $f_1$, respectively $f_2$. These balls have positive probability, so the densities are bounded and (4.13) holds. Let $\epsilon\to0$. By (4.1) and the law of large numbers $B$ and $\mathcal S_TB$ are sublinear, so for small $\epsilon$ the infima in (4.7) are attained in a common random compact set, and they converge. The bound (4.10) gives uniform integrability. Hence (4.13) holds for all deterministic $L,V\in|\cdot|+E$.

*Finite lists.* For sites $x_1,\dots,x_j$ and $y_1,\dots,y_k$ and real $l_i,v_i,a$ put
$$L_n(x)=\min\{n+|x|,\ a+n|x|,\ \min_i(l_i+n|x-x_i|)\},\qquad V_n(y)=\min\{n+|y|,\ \min_i(v_i+n|y-y_i|)\}.$$
For $n\ge2$ these belong to $|\cdot|+E$. As $n\to\infty$,
$$\inf(L_n-B)\to\min\{a,\min_i(l_i-B(x_i))\}=:\min(a,\mathsf m),\qquad\inf(V_n+\mathcal S_TB)\to\min_i(v_i+\mathcal S_TB(y_i))=:\mathsf w,$$
since $\inf(n+|x|-B(x))\to\infty$ and the minima localize at the listed sites. By (4.13) and dominated convergence (test the infima at $0$ and at $y_1$) $\mathbb E[\min(a,\mathsf m)+\mathsf w]_+$ is the same for $\mathcal S=\mathcal P$ and $\mathcal S=\mathcal Q$, for every $a$. Its right derivative at $a=0$ is, by bounded difference quotients,
$$\mathbb P(\mathsf m>0,\ \mathsf w\ge0)=\mathbb P\big(B(x_i)<l_i\ \forall i,\ \mathcal S_TB(y_i)\ge-v_i\ \forall i\big).$$
These events form a $\pi$-system that determines the joint law of $(B,\mathcal S_TB)$. This proves part 1 of Theorem 4.1.

*Fixed inputs.* Let $f\in E_0$. Condition both sides of part 1 on $\|B-f\|_E<\epsilon$. The field is independent of $B$, and $f\mapsto\mathcal S_Tf$ is continuous from $E$ to $C_{\mathrm{loc}}(\mathbb R)$ almost surely, by Property 2. Let $\epsilon\to0$ to get $\mathcal P_Tf\overset d=\mathcal Q_Tf$. Adding constants covers $E$. If $f$ is continuous with $|f(x)|\le C(1+|x|)$, then $f_n=\max(-n,\min(n,f))\in E$, $f_n\to f$ locally uniformly with a common linear lower bound, and by Property 2 $\mathcal S_Tf_n\to\mathcal S_Tf$ locally uniformly. If $f$ is finite exactly on $\{x_1,\dots,x_j\}$, use $f_n(x)=\min\{n,\min_i(f(x_i)+n|x-x_i|)\}\in E$. On a compact set of outputs the minimizing starts converge to the listed sites, so $\mathcal S_Tf_n\to\mathcal S_Tf$. If $f$ is continuous on a compact interval and $+\infty$ elsewhere, use finite subsets that become dense, and the continuity of the field. $\square$ (Theorem 4.1)

### 4.6 Scaling and shear for one initial condition

> **Corollary 4.2.** Let $P$ be an FPP limit and $Q$ an FPP limit or an LPP limit. For all $T,r>0$, $c\in\mathbb R$ and all $f$ as in Theorem 4.1(2),
> $$\mathcal Q_Tf\overset d=\mathcal P_Tf,\qquad\mathcal Q^{(r)}_Tf\overset d=\mathcal Q_Tf,\qquad\mathcal Q^{[c]}_Tf\overset d=\mathcal Q_Tf,\tag{4.14}$$
> where $\mathcal Q^{(r)}$ and $\mathcal Q^{[c]}$ are the actions of the fields $Q^{(r)}$ and $Q^{[c]}$ of (0.8). The same holds for backward actions. In particular $\mathsf S_{s,t}(x,y)$ has, for both models, the law of $(t-s)^{1/3}D_{0,1}(0,0)$.

*Proof.* The first identity is Theorem 4.1 with Theorem 3.3. By Proposition 2.11 the fields $P^{(r)}$ and $P^{[c]}$ are FPP limits. So Theorem 4.1 gives $\mathcal P^{(r)}_Tf\overset d=\mathcal P_Tf\overset d=\mathcal P_T^{[c]}f$. For $Q$ observe that $\mathcal Q^{(r)}_Tf$ is the image, under a deterministic map, of $\mathcal Q_{rT}f_r$ with $f_r(x)=r^{1/3}f(r^{-2/3}x)$, and that, with the time interval $[0,T]$,
$$\mathcal Q_T^{[c]}f(y)=\big(\mathcal Q_T(f+2c\,\cdot)\big)(y+cT)-2cy-c^2T .\tag{4.15}$$
By the first identity these have the same law as the corresponding expressions for $P$. So the last two identities pass from $P$ to $Q$. (Other starting times differ by a spatial translation.) Backward actions follow by reversal. For the last statement take $f$ finite at one point, and use translation, shear with $c=(y-x)/(t-s)$, and scaling. $\square$

Thus the invariances of $Q$ under scaling and shear, *for one initial condition*, come for free from the freedom to choose the slope in FPP. Nothing has been proved at this point about the joint law of $Q(x,0;\cdot,T)$ for several $x$. That this is a real distinction is shown by a finite example. Let $(a,b,c,d)\in\{0,1\}^4$ be uniform on the vectors of even parity, respectively of odd parity, and let $\mathsf M=\begin{pmatrix}a&3+b\\3+c&d\end{pmatrix}$. Any three of the four entries have the same joint law in both cases. For a fixed input $(f_1,f_2)$ the output $(\min(f_1+a,f_2+3+c),\min(f_1+3+b,f_2+d))$ depends, for each value of $f_1-f_2$, on at most three of the variables: if $f_1-f_2\le2$ the first output does not involve $c$, and if $f_1-f_2\ge-2$ the second does not involve $b$. So the two laws have the same output from every fixed input, while the laws of $\mathsf M$ are disjointly supported.

---

## 5. From one initial condition to the joint law over all endpoints

Fix two laws $\mathbf P,\widetilde{\mathbf P}$, each the law of an FPP limit or of an LPP limit, and write $D,\widetilde D$ for fields with these laws. By Corollary 4.2 they have the same 1-IC transitions, and these are invariant under scaling and shear. The goal is Theorem 5.15: $D\overset d=\widetilde D$.

The strategy is to exchange $\widetilde D$ for $D$ on the intervals of a mesh of size $h$, in random order. The exchange on one interval is invisible to finitely many passage times if, near each group of candidate entrances, the relevant initial costs differ by constants. In that case only one initial condition matters and Corollary 4.2 applies. If they do not differ by constants, two geodesics from different sources have stayed apart up to that time. Such an event leaves a trace: with probability bounded below, a local change of the field forces the two geodesics together just before that time. This can be charged to only a few time scales and places, so there are few bad intervals.

**Parameters.** The spatial dimension is one, and heights and distances at duration $r$ have units $q_r=r^{1/3}$ and $w_r=r^{2/3}$. Let
$$\nu=\tfrac1{300},\qquad d_0=h^{1-20\nu}=h^{14/15},\qquad b=h^{1-\nu},\qquad u=h^{1-\nu/2},\qquad\varepsilon=\tfrac1{20},\quad\vartheta=\tfrac1{200},\quad\delta_0=\tfrac\vartheta{10}=\tfrac1{2000}.\tag{5.1}$$
Here $h=2^{-n}$ is small. (In this section $b$ is a time scale, not the height unit of (0.2).) A statement holds **with high probability** (w.h.p.) if it fails with probability $O(h^P)$, where $P$ is as large as we like, and constants and powers of $L_h=1+|\log h|$ may depend on $P$ and on a fixed finite list of endpoints.

### 5.1 Uniform estimates on cross-model pastings

Recall the pastings $\mathbf L$ of Section 2.8: each interval of a finite deterministic subdivision is filled independently from $\mathbf P$ or $\widetilde{\mathbf P}$. The pieces may come from different models. Constants in this section are uniform over the subdivision and the marks.

> **Lemma 5.1 (uniform estimates).** Let $\mathbf L$ be a pasting.
>
> 1. *(1-IC laws, scaling and shear)* For every $f$ as in Theorem 4.1(2), $s<t$ and every affine $\phi$, the forward action of $\mathbf L^{[\phi]}_{s,t}$ on $f$ has the law of $\mathcal D_{s,t}f$. The same holds for backward actions and after rescaling. In particular every $\mathsf S_{s,t}(x,y)$ of $\mathbf L$ has the law of $(t-s)^{1/3}D_{0,1}(0,0)$.
> 2. *(Global bound)* There is $U$ with $\mathbb P(U>v)\le Ce^{-cv^{3/2}}$ and, simultaneously for $s<t$ in $[0,1]$ and $x,y\in\mathbb R$,
> $$|\mathsf S_{s,t}(x,y)|\le U(t-s)^{1/3}\big(1+|\log(t-s)|+\log(2+|x|+|y|)\big)^{2/3}.\tag{5.2}$$
> The same holds for $\mathbf L^{[\phi]}$ with constants that do not depend on $\phi$, in any units, and centered at any fixed point.
> 3. *(Modulus)* For $\kappa\in(0,\frac12)$ there is a polynomial $\mathsf p$ such that for $|x|,|x'|,|y|,|y'|\le R$ and $t-s\ge\delta$,
> $$|\mathbf L_{s,t}(x,y)-\mathbf L_{s,t}(x',y')|\le\mathsf p(1+R+\delta^{-1}+U)\big(|x-x'|+|y-y'|\big)^\kappa.\tag{5.3}$$
> A similar bound holds for changes of $s$ and $t$ with some exponent $\kappa'>0$. It holds for $\mathbf L^{[\phi]}$ with constants independent of $\phi$.
> 4. *(Locality)* Lemma 2.5, Proposition 2.8 and Theorem 2.10 hold for $\mathbf L$.

*Proof.* (1) The shear (0.8) commutes with composition, and on one piece it agrees, up to a spatial translation, with the shear of that piece. Apply (4.14) to the pieces one after another, conditionally on the earlier ones: the output profile after some pieces is independent of the next one, and it is a random continuous function which is bounded below by $\frac c{t-s}|x|^2-C$ and bounded above by a quadratic function. For such initial conditions use restrictions to compact intervals, which are covered by Theorem 4.1(2), and (2.12) for the piece. Scaling is the same. For backward actions use (2.6) for each piece. The last statement follows as in Corollary 4.2.

(2) By part 1, Theorem 3.3 and Lemma 3.2, the one-point bound (2.11) holds for $\mathbf L$ with $\omega=\frac32$ and with constants not depending on the subdivision and marks. Apply Lemma 2.4 and the remarks after it.

(3) It suffices to move $x$ to $x'$. Put $\rho=|x-x'|^{3/2}$, and assume $4\rho\le\delta$; otherwise (5.2) suffices. Let $\pi$ be a geodesic from $(x,s)$ to $(y,t)$. Consider the intervals $[s,s+2^{-i}(t-s)]$. If $\mathsf v_i$ is the mean velocity of $\pi$ on the $i$th one, with length $\ell_i$, then by (0.7) and (5.2) applied at the midpoint, the squared deviation from the chord is at most $C\ell_i\cdot U\ell_i^{1/3}(1+|\log\ell_i|+\log(2+R'))^{2/3}$, where $R'$ bounds the positions of $\pi$ and is polynomial in $1+R+U+\delta^{-1}$. So $|\mathsf v_{i+1}-\mathsf v_i|\le\mathsf p_1\ell_i^{-1/3}(1+|\log\ell_i|)$, and summing down to length $\rho$, $|\pi(s+\rho)-x|\le\mathsf p_2\rho^{2/3}(1+|\log\rho|)$. Go from $x'$ to $\pi(s+\rho)$ during $[s,s+\rho]$ and then follow $\pi$. By (5.2) this costs at most $\mathbf L_{s,t}(x,y)+\mathsf p_3\rho^{1/3}(1+|\log\rho|)^2$, and $\rho^{1/3}=|x-x'|^{1/2}$. Exchange $x$ and $x'$. For a change of $s$ by $\rho$ insert or delete a step of duration $\rho$ in the same way. All bounds used are (5.2) and the subadditivity of $\mathbf L^{[\phi]}$, so the constants do not depend on $\phi$.

(4) The proofs in Section 2 apply, as explained there before Theorem 2.10. $\square$

Part 3 gives in particular the following uniform statement, which needs no invariance of the joint law of $\mathbf L$ in several starting points: for the sheared fields $\mathbf L^{[\phi]}$ in any units, the modulus (5.3) is bounded in probability uniformly over subdivisions, marks and $\phi$.

### 5.2 The probability of a fast trip

Let $p(H)=\mathbb P(D_{0,1}(0,0)\le-H)$. By Corollary 4.2 this is the same function for $D$ and $\widetilde D$, for all pastings, and in all units.

> **Lemma 5.2.** There is $c_*\in(0,\infty)$ with $p(H)\le e^{-c_*H^{3/2}}$ for all $H>0$ and $-\log p(H)=c_*H^{3/2}+o(H^{3/2})$ as $H\to\infty$.

*Proof.* Let $\varphi(t)=-\log\mathbb P(D_{0,t}(0,0)\le-t)=-\log p(t^{2/3})$ for $t>0$, by scaling. The function $\varphi$ is nondecreasing. Since $D_{0,t+t'}(0,0)\le D_{0,t}(0,0)+D_{t,t+t'}(0,0)$ with independent summands, $\varphi(t+t')\le\varphi(t)+\varphi(t')$.

*Finiteness.* By (F4) and Theorem 2.1 an FPP limit satisfies $p(v_0)>0$ for some $v_0>0$. By Corollary 4.2 this holds for all limits considered. So $\varphi(t_0)<\infty$ for $t_0=v_0^{3/2}$, and by subadditivity and monotonicity $\varphi<\infty$ everywhere.

By Fekete's lemma $\varphi(t)/t\to c_*:=\inf_{t>0}\varphi(t)/t<\infty$. With $t=H^{3/2}$ this is the second statement, and the first is the definition of the infimum.

*Positivity.* By Lemma 3.2, $p(H)\le Ce^{-cH^{3/2}}$, so $c_*\ge c>0$. $\square$

Two consequences are used. For fixed $0<\varsigma<1$, $C_0$ and large $H$,
$$H^{C_0}\,p\big((1+\varsigma)H-C_0\big)=o\big(p(H)\big),\qquad H^{C_0}\,p\big(\tfrac{37}{40}H-C_0\big)^2=o\big(p(H)\big).\tag{5.4}$$
The second one holds because $2(\frac{37}{40})^{3/2}=1.7793\ldots>1$. Also $D_{0,1}(0,0)$ is not constant: taking expectations in $D_{0,2}(0,0)\le D_{0,1}(0,0)+D_{1,2}(0,0)$ and using scaling gives $(2-2^{1/3})\,\mathbb ED_{0,1}(0,0)\ge0$, while $D_{0,1}(0,0)\le-v_0$ with positive probability. So
$$\mathrm{Var}(D_{0,1}(0,0))>0.\tag{5.5}$$

> **Lemma 5.3 (fast trips).** Let $\mathbf L$ be a pasting on $[0,1]$. For $H\ge H_0$, uniformly over pastings:
>
> 1. outside an event of probability $o(p(H))$, $\mathsf S_{s,t}(x,y)\ge-(1+\delta_0)H$ for all $s<t$ in $[0,1]$ and $|x|,|y|\le H^4$;
> 2. with probability at least $\frac12p(H)$ there is a path from $(0,0)$ to $(0,1)$ with values in $[-\frac H4,\frac H4]$ and action at most $-H$.

*Proof.* (1) By (5.2), $\mathbb P(U>H^2)\le Ce^{-cH^3}=o(p(H)^2)$. Assume $U\le H^2$. If $t-s\le H^{-20}$, then (5.2) gives $\mathsf S_{s,t}(x,y)\ge-1$ for large $H$. Let $t-s\ge H^{-20}$ and $\mathsf S_{s,t}(x,y)\le-u$. Choose $K$ large and extend the chord by times between $H^{-K}$ and $2H^{-K}$ on both sides, to points of a net with spacing $H^{-K}$ in space and time (the positions change by at most $CH^{24-K}$ along the chord). As in the proof of Lemma 2.4, the correction of the extended pair is at most $-u$ plus the corrections of the two short pieces plus $CH^{-K}$, hence at most $-u+1$. Its duration is at most $1+4H^{-K}$. The net has $H^{C}$ points. By Lemma 5.1(1) and monotonicity of $p$,
$$\mathbb P\big(\exists\,s,t,x,y:\ \mathsf S_{s,t}(x,y)\le-u\big)\le H^Cp(u-2)+o(p(H)^2)\qquad(\tfrac H2\le u\le2H).\tag{5.6}$$
Take $u=(1+\delta_0)H$ and use (5.4).

(2) By Lemma 5.1(1), $\mathbb P(\mathbf L_{0,1}(0,0)\le-H)=p(H)$. Consider a geodesic on this event and suppose that it leaves $[-\frac H4,\frac H4]$, first at time $\tau$. By (0.7) the kinetic excess is at least $\frac{H^2}4$. Outside the event in part 1, $\mathbf L_{0,1}(0,0)\ge\frac{H^2}4-2(1+\delta_0)H>-H$ for large $H$, a contradiction. So the probability is at least $p(H)-o(p(H))$. $\square$

> **Lemma 5.4 (two large savings must meet).** Let $\mathbf L$ be a pasting on $[0,1]$. Outside an event of probability $o(p(H))$, uniform over pastings, any two paths on subintervals of $[0,1]$ with values in $[-H^4,H^4]$, each saving at least $(1-\varepsilon)H$, meet.

*Proof.* Apply Theorem 2.10 with $R=H^4$, $a=(1-\varepsilon)H$ and $a'=(1-\frac32\varepsilon)H=\frac{37}{40}H$. As in (5.6), $\mathsf P_{\mathbf L}(H^4+1,a')\le H^Cp(\frac{37}{40}H-2)+o(p(H)^2)$. By (5.4) its square is $o(p(H))$. $\square$

### 5.3 Displacements and moving an endpoint

The **slack** of a path is its action minus the cost between its endpoints. A subpath has at most the slack of the path. On $[0,1]$ we use $U\le L_h$ in (5.2), which holds w.h.p. since $\exp(-cL_h^{3/2})=O(h^P)$.

> **Lemma 5.5.** Let $\mathbf L$ be a pasting on $[0,1]$. Given $C$ there is $C'$ such that w.h.p. the following hold simultaneously for all $h\le r\le1$.
>
> 1. *(Motion)* Every path on an interval of length between $\frac12$ and $1$, with endpoints in a fixed bounded set and slack at most $q_rL_h^C$, oscillates by at most $w_rL_h^{C'}$ on every subinterval of length $r$.
> 2. *(Moving an endpoint)* Consider a chord from $(x,s)$ to $(y,t)$ with $t-s\ge4r$, positions at most $L_h^C$ in absolute value, and $|y-x|\,r/(t-s)\le w_rL_h^C$. If $|x'-x|\le w_rL_h^C$, then $|\mathbf L_{s,t}(x,y)-\mathbf L_{s,t}(x',y)|\le q_rL_h^{C'}$, and geodesics for both pairs move by at most $w_rL_h^{C'}$ during $[s,s+r]$. The same holds at the terminal end.

*Proof.* (1) Let $\pi$ be such a path on $[s,t]$. At a cut the kinetic excess is at most the slack plus three corrections. So $|\pi|^2\le C(1+L_h(1+\log(2+|\pi|)))+L_h^C$, and $\pi$ is bounded by a power of $L_h$. On a subinterval of length $\ell\ge r$, the excess at any cut is at most $q_rL_h^C+3\max_{\ell'\le\ell}U\ell'^{1/3}(1+|\log\ell'|+CL_h)^{2/3}\le q_\ell L_h^{C_2}$, where for $\ell'<h^2$ the factor $\ell'^{1/3}$ absorbs the logarithm. By (0.7) the deviation from the chord is at most $\frac12\sqrt{\ell q_\ell}L_h^{C_2}\le w_\ell L_h^{C_2}$. The mean velocities on nested intervals of lengths $\ell$ and $\frac\ell2$ differ by at most $C\ell^{-1/3}L_h^{C_2}$. Starting from the full interval, where the velocity is at most a power of $L_h$, and halving down to length comparable to $r$, the velocity is at most $Cr^{-1/3}L_h^{C_3}$. So the displacement over an interval of length $r$, together with the deviation from its chord, is at most $w_rL_h^{C'}$.

(2) The halving argument for a geodesic, on the intervals $[s,s+2^{-i}(t-s)]$, gives $|\pi(s+r)-x|\le|y-x|\frac r{t-s}+w_rL_h^{C_3}\le w_rL_h^{C_4}$. Go from $x'$ to $\pi(s+r)$ during $[s,s+r]$ and then follow $\pi$. The change of cost is at most $(w_rL_h^{C_4})^2/r$ plus two corrections at duration $r$, that is, $q_rL_h^{C'}$. The chord from $x'$ satisfies the same hypotheses with a larger power, so the roles can be exchanged. $\square$

### 5.4 Candidate entrances to a mesh interval

Fix pairs $(x_i,y_i)$, $1\le i\le m$, for trips from time $0$ to time $1$. Fix a pasting on $[0,1]$ whose subdivision contains a mesh interval $[t,t+h]$. The data outside this interval are the **exterior**. The interval itself is filled, independently, from $\mathbf P$ or from $\widetilde{\mathbf P}$. Assume first that it is **interior**: $t\ge d_0$ and $1-t-h\ge d_0$. Put
$$A_i(z)=\mathbf L_{0,t}(x_i,z),\quad C_i(z)=\mathbf L_{t+h,1}(z,y_i),\quad f_i=A_i+C_i,\quad M_i=\min f_i,$$
$$B_h=q_hL_h^a,\qquad\mathsf U_i=\{z:|z|\le h^{-1},\ f_i(z)\le M_i+B_h\}.\tag{5.7}$$
These are determined by the exterior. Deleting the interval and joining its two sides gives a pasting on $[0,1-h]$, for which $M_i$ is the cost from $(x_i,0)$ to $(y_i,1-h)$. We call it the **shortened field**. Let $F_i=\mathbf L_{0,1}(x_i,y_i)$.

> **Lemma 5.6.** For $a$ sufficiently large, w.h.p. for either filling:
>
> 1. $|F_i-M_i|\le\frac14B_h$, and every geodesic for the $i$th pair is in $\mathsf U_i$ at time $t$;
> 2. every path for the $i$th pair with action at most $M_i+B_h$ oscillates by less than $w_b/20$ on $[t,t+h]$.

*Proof.* Let $z$ attain $M_i$. By Lemma 5.5(1) for the shortened field, $|z|\le L_h^C$. Passing from $z$ to $z$ during $[t,t+h]$ costs at most $q_hL_h^C$ by (5.2), so $F_i\le M_i+q_hL_h^C$. Conversely let a geodesic for $F_i$ pass from $z$ to $z'$ during $[t,t+h]$. By Lemma 5.5(1) with $r=h$, $|z-z'|\le w_hL_h^C$, and the step costs at least $-q_hL_h^C$. The displacement on $[t+h,1]$, whose length is at least $d_0$, is at most $w_{1-t-h}L_h^C$, so the chord speed is at most $(1-t-h)^{-1/3}L_h^C\le h^{-1/3}L_h^C$, and Lemma 5.5(2) with $r=h$ gives $|C_i(z)-C_i(z')|\le q_hL_h^{C}$. So $f_i(z)\le F_i+q_hL_h^{C}$. Choose $a$ larger than all these powers. This proves part 1. A path as in part 2 has slack at most $2B_h$, so by Lemma 5.5(1) it moves by at most $w_hL_h^{C}=h^{\frac23\nu}w_bL_h^C<w_b/20$. $\square$

Divide $\mathbb R$ into closed grid cells of length $w_b$. Take the cells that meet some $\mathsf U_i$. A **component** is a maximal union of such cells that is connected (cells with a common endpoint are connected). Each component is an interval, and distinct components have distance at least $w_b$.

### 5.5 Bends

> **Lemma 5.7 (a uniform bend).** There are $\rho_0,c>0$ such that for every pasting $\mathbf L$ on $[0,2]$ and every affine $\phi$,
> $$\mathbb P\Big(\exists\,|x|,|z|,|y|\le\rho_0:\ \mathbf L^{[\phi]}_{0,2}(x,y)=\mathbf L^{[\phi]}_{0,1}(x,z)+\mathbf L_{1,2}^{[\phi]}(z,y)\Big)\le1-c .\tag{5.8}$$

*Proof.* *One configuration.* Let $\mathsf Z(z)=D_{0,1}(0,z)+D_{1,2}(z,0)$. If $\mathsf Z$ attained its minimum at $z=0$ almost surely, then by (2.8) $D_{0,2}(0,0)=D_{0,1}(0,0)+D_{1,2}(0,0)$ with independent summands. By scaling the variance of the left side is $2^{2/3}\mathrm{Var}(D_{0,1}(0,0))$, and that of the right side is $2\,\mathrm{Var}(D_{0,1}(0,0))$. Since $2^{2/3}\ne2$ this contradicts (5.5). So there are $c_0>0$ and $R$ with
$$\mathbb P\Big(\min_{|z|\le R}\mathsf Z(z)\le\mathsf Z(0)-c_0\Big)\ge c_0 .$$
The law of $\mathsf Z$ is determined by the laws of the two independent profiles $D_{0,1}(0,\cdot)$ and $D_{1,2}(\cdot,0)$, which are 1-IC laws. By Lemma 5.1(1) the same inequality holds for $\mathbf L^{[\phi]}$, with the same constants.

*Small balls.* If the equality in (5.8) holds for some $x,z,y$, then for all $z'$, $\mathbf L_{0,1}^{[\phi]}(x,z)+\mathbf L_{1,2}^{[\phi]}(z,y)\le\mathbf L_{0,1}^{[\phi]}(x,z')+\mathbf L_{1,2}^{[\phi]}(z',y)$. By (5.3) for $\mathbf L^{[\phi]}$, whose constants do not depend on $\phi$, the subdivision or the marks, the four terms change by less than $\frac{c_0}8$ when $x,y$, and $z$ on the left side, are replaced by $0$, simultaneously for $|z'|\le R$, outside probability $\frac{c_0}2$, if $\rho_0$ is small. Then $\mathsf Z(0)\le\min_{|z'|\le R}\mathsf Z(z')+\frac{c_0}2$. So the probability in (5.8) is at most $1-c_0+\frac{c_0}2$. $\square$

Note that the linear and quadratic terms of the shear cancel in $\mathbf L_{0,2}(x,y)-\mathbf L_{0,1}(x,z)-\mathbf L_{1,2}(z,y)$. So (5.8) is a statement about $\mathbf L$ near an arbitrary affine line. It is obtained from 1-IC laws and the global bound only.

**Units of $u$.** Consider the shortened field near its cut at $t$, in units of duration $u$ with time measured from $t$, and space centered at the center of a given cell. The layer $[t-u,t+u]$ becomes $[-1,1]$. It is inside the shortened field because $u\le d_0$. Let
$$k=\lceil L_h^5\rceil,\qquad l=\frac1{2k},\qquad s_j=-\tfrac34+jl\quad(0\le j\le k).\tag{5.9}$$
So the $k$ steps fill $[-\frac34,-\frac14]$. A path $X$ has a **bend** at the interior node $s=s_j$, $1\le j\le k-1$, if
$$|X_{s-l}+X_{s+l}-2X_s|\ge l\,k^{-C_1}.\tag{5.10}$$

> **Lemma 5.8.** For $C_1$ sufficiently large, w.h.p. every geodesic of the field on $[-1,0]$ with positions at most $h^{-3}$ in these units has a bend.

*Proof.* If $X$ has no bend, summing second differences shows that $|X_{s_j}-\psi(s_j)|\le k^2lk^{-C_1}$ for the affine function $\psi$ that agrees with $X$ at $s_0$ and $s_k$. Replace $\psi$ by a member $\phi$ of a net of $h^{-C}k^C$ affine functions, at distance at most $\frac12\rho_0l^{2/3}$. For $C_1$ large, $|X_{s_j}-\phi(s_j)|\le\rho_0l^{2/3}$ for all $j$. For fixed $\phi$ consider the disjoint double steps $[s_{2i},s_{2i+2}]$. On each one, in units of $l$ and in the frame of $\phi$, the event in (5.8) occurs, because $X$ is a geodesic. The double steps are independent, so the probability is at most $(1-c)^{\lfloor k/2\rfloor}$. The union bound over $\phi$ gives $h^{-C}k^Ce^{-ck}=O(h^P)$, since $k\ge L_h^5$. $\square$

### 5.6 Anti-concentration from one marginal

> **Lemma 5.9 (concave anti-concentration).** Let $\lambda>0$ and let $\mathsf h:\mathbb R\to\mathbb R$ be a random concave function such that the law of $Y(\theta)=\mathsf h(\theta)+\theta^2/\lambda$ does not depend on $\theta$ and $\mathbb E|Y(0)|<\infty$. Let $\mathsf h'_\pm(0)$ be the one-sided derivatives. For all $a\in\mathbb R$ and $B>0$,
> $$\mathbb E\Big[1\{Y(0)\in[a,a+2B]\}\big(\mathsf h'_+(0)^2+\mathsf h'_-(0)^2\big)\Big]\le\frac{20B}\lambda .\tag{5.11}$$
> Hence for $c>0$, with $\partial\mathsf h(0)=[\mathsf h'_+(0),\mathsf h'_-(0)]$ the set of slopes of supporting lines at $0$,
> $$\mathbb P\big(Y(0)\in[a,a+2B],\ \exists\,\mathsf g\in\partial\mathsf h(0):|\mathsf g|\ge c\big)\le\frac{20B}{\lambda c^2}.\tag{5.12}$$

*Proof.* Let $\Phi\in C^2(\mathbb R)$ be convex and nondecreasing with $\Phi=0$ on $(-\infty,a-2B]$, $0\le\Phi''\le1$, $\Phi''=1$ on $[a-B,a+3B]$, $\Phi''=0$ outside $[a-2B,a+4B]$, and symmetric ramps in between. Then $\int\Phi''=4B+2\cdot\frac B2=5B$, so $0\le\Phi'\le5B$. Let $\mathsf h_\epsilon=\mathsf h*\kappa_\epsilon$ with a smooth even probability density $\kappa_\epsilon$ supported in $[-\epsilon,\epsilon]$, and $Y_\epsilon=\mathsf h_\epsilon+\theta^2/\lambda$. Then $\mathsf h_\epsilon''\le0$. Let $0\le\rho\in C_c^\infty((0,\mathsf T))$ with $\int\rho=1$, $0<\mathsf T\le1$. Integrating $\rho\,(\Phi(Y_\epsilon))''$ by parts twice and using $(\Phi(Y_\epsilon))''=\Phi''(Y_\epsilon)Y_\epsilon'^2+\Phi'(Y_\epsilon)(\mathsf h_\epsilon''+\frac2\lambda)$,
$$\int\rho\,\Phi''(Y_\epsilon)Y_\epsilon'^2+\frac2\lambda\int\rho\,\Phi'(Y_\epsilon)=\int\rho''\Phi(Y_\epsilon)+\int\rho\,\Phi'(Y_\epsilon)(-\mathsf h_\epsilon'').\tag{5.13}$$
Drop the second term on the left, which is nonnegative. In the last term use $-\mathsf h''_\epsilon\ge0$ and $\Phi'\le5B$, and integrate by parts again:
$$\int\rho\,\Phi''(Y_\epsilon)Y_\epsilon'^2\le\int\rho''\,\Phi(Y_\epsilon)-5B\int\rho''\,\mathsf h_\epsilon.\tag{5.14}$$
Since $\mathsf h$ is concave, on $[-2,2]$ it is bounded in absolute value by a constant times $|\mathsf h(-3)|+|\mathsf h(0)|+|\mathsf h(3)|$, which is integrable because $\mathbb E|\mathsf h(\theta)|\le\mathbb E|Y(0)|+\theta^2/\lambda$. Take expectations. As $\epsilon\to0$ the first term on the right of (5.14) tends to $\mathbb E\Phi(Y(0))\int\rho''=0$. Moreover $\mathbb E\mathsf h_\epsilon(\theta)=\mathbb EY(0)-\frac{\theta^2}\lambda-\mathrm{const}_\epsilon$, so the second term has expectation $\frac{5B}\lambda\int\rho''\theta^2=\frac{10B}\lambda$. By Fatou's lemma, since $\mathsf h_\epsilon'\to\mathsf h'$ almost everywhere,
$$\mathbb E\int\rho\,\Phi''(Y)\,Y'^2\,d\theta\le\frac{10B}\lambda .\tag{5.15}$$
Take $\rho(\theta)=\mathsf T^{-1}\rho_1(\theta/\mathsf T)$ and $\mathsf T\downarrow0$. If $Y(0)\in[a,a+2B]$, then $\Phi''(Y(\theta))=1$ for small $\theta$ by continuity. The derivative of a concave function is monotone, so $\mathsf h'(\theta)\to\mathsf h'_+(0)$ as $\theta\downarrow0$, and $Y'(\theta)\to\mathsf h'_+(0)$. Fatou's lemma gives $\mathbb E[1\{Y(0)\in[a,a+2B]\}\mathsf h'_+(0)^2]\le\frac{10B}\lambda$. The same argument on $(-\mathsf T,0)$ bounds $\mathsf h_-'(0)$. This proves (5.11). If some $\mathsf g\in\partial\mathsf h(0)$ has $|\mathsf g|\ge c$, then $\max(|\mathsf h'_+(0)|,|\mathsf h'_-(0)|)\ge c$, and (5.12) follows from Markov's inequality. $\square$

*Remark.* Only the one-dimensional marginals of $\theta\mapsto Y(\theta)$ are used. For the randomly translated periodic function that consists of arcs of $\theta^2/\lambda$, narrowing the ramps shows that the constant $20$ can be replaced by $8$, which is sharp. We do not use this.

### 5.7 Components are small

> **Lemma 5.10 (clusters).** There is $J=J(P,\nu,m)$ such that w.h.p. every component has diameter at most $Jw_b$.

*Proof.* *Constrained minima.* For a grid cell $\mathsf Q$ with center $c_{\mathsf Q}$ let $\mathsf B=[c_{\mathsf Q}-3w_b,c_{\mathsf Q}+3w_b]$ and $\mathsf B^{\rm in}=[c_{\mathsf Q}-3w_b+\frac12w_u,c_{\mathsf Q}+3w_b-\frac12w_u]$. Let $V_{i,\mathsf Q}$ be the minimal action, in the shortened field, of paths for the $i$th pair that are in $\mathsf Q$ at time $t$ and in $\mathsf B$ during the layer $[t-u,t+u]$. We claim that w.h.p., for all $i$ and all $\mathsf Q$ with $\mathsf Q\cap\mathsf U_i\ne\emptyset$,
$$M_i\le V_{i,\mathsf Q}\le M_i+B_h,\tag{5.16}$$
and $V_{i,\mathsf Q}$ is **regular**: it is attained by a path that during the layer stays at distance at least $w_u$ from the boundary of $\mathsf B$ and that has a bend at some node (5.9). To see this let $z$ minimize $f_i$ on $\mathsf Q$, so $f_i(z)\le M_i+B_h$. Concatenate geodesics from $(x_i,0)$ to $(z,t)$ and from there to $y_i$. This path has slack at most $B_h\le q_uL_h^C$ in the shortened field. By Lemma 5.5(1) it moves by at most $w_uL_h^{C}=o(w_b)$ on each half of the layer, so it satisfies the constraint with the stated margin. It attains $\min_{\mathsf Q}f_i$, a lower bound for $V_{i,\mathsf Q}$. It is a geodesic on the left half of the layer, so by Lemma 5.8 it has a bend.

*The discount.* Let $\mathcal H$ be the $\sigma$-algebra of the data outside the layer. We show that for every $\mathcal H$-measurable real $\mathsf a$, almost surely,
$$\mathbb P\big(V_{i,\mathsf Q}\text{ is regular and }V_{i,\mathsf Q}\in[\mathsf a,\mathsf a+2B_h]\,\big|\,\mathcal H\big)\le h^{\nu/12}.\tag{5.17}$$
Use the units of $u$ centered at $c_{\mathsf Q}$, and write $\mathsf B,\mathsf B^{\rm in}$ for the rescaled sets. Their boundaries are at distance $\frac12$. Put $\beta_h=B_h/q_u=L_h^ah^{\nu/6}$. Fix a node $s=s_j$ and let $\mathcal G$ be the $\sigma$-algebra of all data outside the time interval $[s-l,s+l]$. For $x,y\in\mathsf B^{\rm in}$ let $g_-(x)$ be the minimal cost from $x_i$ to $(x,s-l)$ of paths that are in $\mathsf B$ during $[-1,s-l]$, and let $g_+(y)$ be the minimal cost from $(y,s+l)$ to $y_i$ of paths that are in $\mathsf B$ during $[s+l,1]$ and in $\mathsf Q$ at time $0$. These functions are $\mathcal G$-measurable.

*Continuity of $g_\pm$ on $\mathsf B^{\rm in}$.* They are finite by Lemma 2.5(5), applied inside $\mathsf B$, and they are lower semicontinuous because sublevels of the action are compact and $\mathsf B,\mathsf Q$ are closed. For upper semicontinuity of $g_-$ at $x\in\mathsf B^{\rm in}$ take a path $\pi$ attaining $g_-(x)$. For small $\delta>0$ let $p_\delta=\pi(s-l-\delta)$. By Lemma 2.5(3) the action of $\pi$ on $[s-l-\delta,s-l]$ tends to $0$ as $\delta\to0$, so by (5.2) $(x-p_\delta)^2/\delta\to0$. For $x'$ near $x$ replace the last piece of $\pi$ by an unconstrained geodesic from $(p_\delta,s-l-\delta)$ to $(x',s-l)$. By (0.7) and (5.2) it stays within $o(1)$ of its chord, hence in $\mathsf B$, since $x$ has distance at least $\frac12$ from the boundary of $\mathsf B$. So
$$g_-(x')\le g_-(x)-\mathsf A(\pi|_{[s-l-\delta,s-l]})+\mathbf L_{s-l-\delta,s-l}(p_\delta,x').$$
Let $x'\to x$ at fixed $\delta$. By continuity of $\mathbf L$ the last term tends to $\mathbf L_{s-l-\delta,s-l}(p_\delta,x)$, which is at most the action it is compared with. So $\limsup_{x'\to x}g_-(x')\le g_-(x)$. The proof for $g_+$ is the same; the constraint at time $0$ is not affected, since $s+l\le-\frac14$. (The finiteness used here is part of the statement that $\mathsf A(\pi)<\infty$.)

*Triangular shifts.* For $\theta\in\mathbb R$ let
$$V^{(\theta)}=\min_{x,y\in\mathsf B^{\rm in},\,w\in\mathbb R}\Big\{g_-(x)+\mathbf L_{s-l,s}(x,w)+\mathbf L_{s,s+l}(w,y)+g_+(y)+\frac{2\theta}l(x+y-2w)\Big\}+\frac{2\theta^2}l .\tag{5.18}$$
Let $\phi_-$ be affine on $[s-l,s]$ with $\phi_-(s-l)=0$, $\phi_-(s)=\theta$, and $\phi_+$ affine on $[s,s+l]$ with $\phi_+(s)=\theta$, $\phi_+(s+l)=0$. Their slopes are $\pm\theta/l$. By (0.8), with $w=w'+\theta$,
$$\mathbf L^{[\phi_-]}_{s-l,s}(x,w')=\mathbf L_{s-l,s}(x,w)-\frac{2\theta}l(w'-x)-\frac{\theta^2}l=\mathbf L_{s-l,s}(x,w)+\frac{2\theta}l(x-w)+\frac{\theta^2}l,$$
$$\mathbf L^{[\phi_+]}_{s,s+l}(w',y)=\mathbf L_{s,s+l}(w,y)+\frac{2\theta}l(y-w')-\frac{\theta^2}l=\mathbf L_{s,s+l}(w,y)+\frac{2\theta}l(y-w)+\frac{\theta^2}l .$$
So $V^{(\theta)}$ is the minimum over $w'$ of the sum of two functions: the forward action of $\mathbf L^{[\phi_-]}_{s-l,s}$ on the initial condition $g_-$ (with value $+\infty$ off $\mathsf B^{\rm in}$), and the backward action of $\mathbf L^{[\phi_+]}_{s,s+l}$ on $g_+$. Given $\mathcal G$ the two slabs are independent, and by Lemma 5.1(1) each function has a law that does not depend on $\theta$. Here we need only continuous initial conditions on a compact interval. Hence, conditionally on $\mathcal G$, *the law of $V^{(\theta)}$ does not depend on $\theta$*. Its conditional mean is finite by (5.2).

The function $\mathsf h(\theta)=V^{(\theta)}-2\theta^2/l$ is a minimum of affine functions, hence concave. So Lemma 5.9 applies conditionally on $\mathcal G$ with $\lambda=\frac l2$ and $Y(\theta)=V^{(\theta)}$. If $(x,w,y)$ attains $V^{(0)}$, then testing it in (5.18) gives $\mathsf h(\theta)\le\mathsf h(0)+\theta\mathsf g_*$ for all $\theta$, with
$$\mathsf g_*=\frac2l(x+y-2w)\in\partial\mathsf h(0).\tag{5.19}$$

*Case 1: no minimizer leaves the ball.* Let $\mathsf E_s$ be the event that for some $x,y\in\mathsf B^{\rm in}$ a geodesic from $(x,s-l)$ to $(y,s+l)$ leaves $\mathsf B$. Suppose that $\mathsf E_s$ does not occur and that $V_{i,\mathsf Q}$ is regular, attained by a path $X$ with a bend at $s$. Since $X_{s\pm l}\in\mathsf B^{\rm in}$, $V^{(0)}\le V_{i,\mathsf Q}$. Conversely a minimizer $(x,w,y)$ of $V^{(0)}$ gives a geodesic from $(x,s-l)$ to $(y,s+l)$, which stays in $\mathsf B$, so joined to the constrained paths for $g_\pm$ it is admissible for $V_{i,\mathsf Q}$. Hence $V^{(0)}=V_{i,\mathsf Q}$, and $(X_{s-l},X_s,X_{s+l})$ attains $V^{(0)}$. By (5.10) the slope (5.19) has $|\mathsf g_*|\ge2k^{-C_1}$. By (5.12) with $\lambda=\frac l2=\frac1{4k}$, $c=2k^{-C_1}$ and $B=\beta_h$, the conditional probability given $\mathcal G$ that this happens with $V_{i,\mathsf Q}$ in a given interval of length $2\beta_h$ is at most
$$\frac{20\beta_h}{(l/2)\,(2k^{-C_1})^2}=20\,k^{2C_1+1}\beta_h .\tag{5.20}$$

*Case 2: a minimizer leaves the ball.* Suppose that $\mathsf E_s$ occurs, at a time that splits $[s-l,s+l]$ into parts of lengths $p$ and $q$, $p+q=2l$, at a boundary point $z$ of $\mathsf B$. Both $x$ and $y$ lie on the same side of $z$, at distance at least $\mathsf d\ge\frac12$, so $|z-x|+|y-z|\ge|y-x|+2\mathsf d$. By the Cauchy–Schwarz inequality the kinetic excess is at least
$$\frac{(|y-x|+2\mathsf d)^2-(y-x)^2}{2l}\ge\frac{2\mathsf d^2}l\ge\frac1{2l}=k .\tag{5.21}$$
For a geodesic this is at most the sum of three corrections over durations at most $2l=\frac1k$, at positions at most $h^{-1}$. By (5.2), centered at $c_{\mathsf Q}$, the sum is at most $CUk^{-1/3}L_h^{2/3}$. So $U\ge ck^{4/3}L_h^{-2/3}\ge cL_h^6$, which has probability at most
$$\mathbb P(\mathsf E_s)\le C\exp(-cL_h^9)\ll h^{100P}.\tag{5.22}$$
The event $\mathsf E_s$ depends only on the field in $[s-l,s+l]$, so this bound also holds conditionally on $\mathcal G$.

Adding (5.20) and (5.22) over the at most $k$ nodes, and taking conditional expectations given $\mathcal H$, the left side of (5.17) is at most $20k^{2C_1+2}\beta_h+kh^{100P}\le L_h^{C}h^{\nu/6}\le h^{\nu/12}$.

*Several cells.* Let $\mathsf Q_1,\dots,\mathsf Q_j$ be cells whose centers have mutual distances at least $8w_b$. Then the sets $\mathsf B$ have mutual distances at least $2w_b$. Given $\mathcal H$, the variable $V_{i,\mathsf Q}$ and the regularity event are functions of the constrained kernels $\mathcal A(\mathsf B)$ of the layer. By Proposition 2.8 they are conditionally independent over the $\mathsf Q$'s. Condition on $\mathcal H$ and on the data of $\mathsf Q_1$. On the event (5.16) all $V_{i,\mathsf Q_\kappa}$ lie within $B_h$ of $V_{i,\mathsf Q_1}$, hence in an interval of length $2B_h$ that is now fixed. By (5.17) the conditional probability is at most $h^{(j-1)\nu/12}$. This is the only place where several cells occur, and it uses no joint law beyond spatial independence.

*Conclusion.* If a component has diameter greater than $Jw_b$, it contains $J$ consecutive cells, each meeting some $\mathsf U_i$. Some index $i$ occurs for at least $J/m$ of them, and among these there are at least $j\ge J/(8m)-1$ with mutual distances at least $8w_b$. There are $h^{-C}$ choices of the first cell and at most $(2m)^{J}$ choices of the index and the subset. So the probability is at most $O(h^P)+h^{-C}(2m)^Jh^{(j-1)\nu/12}=O(h^P)$ for $J$ large, depending on $P,\nu,m$. $\square$

### 5.8 Compatible exteriors

An index $i$ **occurs** in a component $\mathsf V$ if $\mathsf U_i\cap\mathsf V\ne\emptyset$. The exterior is **compatible** if for every component $\mathsf V$ and all indices $i,j$ occurring in $\mathsf V$, the function $A_i-A_j$ is constant on $\mathsf V$. Let $\Psi$ be a function of $(F_1,\dots,F_m)$ with values in $[-1,1]$, and let
$$\mathsf G=\mathbb E[\Psi\mid\text{exterior},\ \widetilde{\mathbf P}\text{ on }[t,t+h]]-\mathbb E[\Psi\mid\text{exterior},\ \mathbf P\text{ on }[t,t+h]].\tag{5.23}$$

> **Lemma 5.11 (compatible exteriors).** $\mathbb E\big[|\mathsf G|\,1\{\text{the exterior is compatible}\}\big]=O(h^P)$ for every $P$.

*Proof.* For a component $\mathsf V$ let $\mathsf V^+$ be its closed $\frac14w_b$-neighborhood. Distinct sets $\mathsf V^+$ have distance at least $\frac12w_b$. For an index $i$ occurring in $\mathsf V$ let
$$G_{i,\mathsf V}=\min\Big(M_i+B_h,\ \min_{z\in\mathsf V,\,z'\in\mathsf V^+}\{A_i(z)+\mathbf L_{t,t+h}(z,z')+C_i(z')\}\Big),$$
and let $\widehat G_{i,\mathsf V}$ be the same with $\mathbf L_{t,t+h}$ replaced by the kernel constrained to $\mathsf V^+$. Write $G_{\mathsf V},\widehat G_{\mathsf V}$ for the vectors over the indices occurring in $\mathsf V$.

*One initial condition suffices.* If the exterior is compatible, then on $\mathsf V$ we have $A_i=A_{i_0}+\mathsf c_i$ for a fixed occurring $i_0$. So $G_{\mathsf V}$ is a function of the exterior and of one function on $\mathsf V^+$, the forward action of the step on the initial condition $A_{i_0}$ restricted to $\mathsf V$. By Theorem 4.1(2) its conditional law given the exterior is the same for both fillings.

*Confinement.* By Lemma 5.6, w.h.p. for either filling: any entry $G_{i,\mathsf V}<M_i+B_h$ is attained by a path of total action below $M_i+B_h$, which moves by less than $\frac1{20}w_b$ during the step, so $\widehat G_{i,\mathsf V}=G_{i,\mathsf V}$; and the geodesic for $F_i$ enters at a point of $\mathsf U_i$, hence in a component $\mathsf V$ in which $i$ occurs, and stays in $\mathsf V^+$. So w.h.p.
$$F_i=\min_{\mathsf V}\widehat G_{i,\mathsf V}\quad\text{for all }i.\tag{5.24}$$

*Comparison of product laws.* By Proposition 2.8 the vectors $\widehat G_{\mathsf V}$ are conditionally independent over $\mathsf V$ given the exterior, for each filling. The total variation distance between two product laws is at most the sum of the distances of the factors. On compatible exteriors the laws of $G_{\mathsf V}$ agree, so the distance of the laws of $\widehat G_{\mathsf V}$ for the two fillings is at most the sum over the two fillings of the conditional probabilities of $\widehat G_{\mathsf V}\ne G_{\mathsf V}$. Sum over the at most $h^{-C}$ components, add the conditional probabilities that (5.24) fails, and take expectations. With a larger failure power in Lemma 5.6 the result is $O(h^P)$. (No coupling of the unrestricted vectors for different components is needed.) $\square$

### 5.9 Incompatible exteriors leave witnesses

From here on fix a deterministic marking of *all* mesh intervals of length $h$ in $[0,1]$, and let $\mathbf L$ be the resulting pasting. For each interior mesh interval apply the test of Section 5.8 to the exterior obtained by omitting that interval from this one field. Let $\mathsf N$ be the number of interior mesh intervals whose exterior is incompatible.

Suppose that the exterior of $[t,t+h]$ is incompatible. Then there are a component $\mathsf V$, indices $i,j$ occurring in it, and $z,z'\in\mathsf V$ with
$$(A_i-A_j)(z)<(A_i-A_j)(z').\tag{5.25}$$

*Disjoint histories.* Let $\pi$ be a geodesic for $A_i(z)$ and $\pi'$ one for $A_j(z')$, on $[0,t]$. They do not meet, the initial time included. Otherwise exchanging the parts after the meeting would give $A_i(z')+A_j(z)\le A_i(z)+A_j(z')$, contrary to (5.25). In particular $x_i\ne x_j$.

*Small slack.* W.h.p. $\pi$ and $\pi'$ extend to paths for the pairs $i$ and $j$ on $[0,1]$ with slack at most
$$E_h=q_bL_h^C .\tag{5.26}$$
Indeed there is $\zeta\in\mathsf U_i\cap\mathsf V$, and $|z-\zeta|\le Jw_b$ w.h.p. by Lemma 5.10. The path through $\zeta$ has slack at most $B_h$ in the shortened field, so by Lemma 5.5(1) its chord speeds on $[0,t]$ and after $t$ are at most $d_0^{-1/3}L_h^C\le b^{-1/3}L_h^C$. Lemma 5.5(2) with $r=b$ (note $4b\le d_0$) gives $f_i(z)\le f_i(\zeta)+q_bL_h^C$. Extend $\pi$ by a step from $z$ to $z$ on $[t,t+h]$ and then by a geodesic to $y_i$. By (5.2) and Lemma 5.6 the slack is at most $q_bL_h^C+q_hL_h^C+2B_h$. The same holds for $\pi'$.

A **site** is a pair $(t,z_0)$ with $t$ the left end of an interior mesh interval and $z_0\in w_h\mathbb Z$, $|z_0|\le2h^{-1}$. A site **has witnesses** for $(i,j)$ if there are paths on $[0,1]$ for the pairs $i$ and $j$, each with slack at most $E_h$, which at time $t$ are within $2Jw_b$ of $z_0$ and which do not meet during $[0,t]$. Taking $z_0$ next to $z$, we have shown:
$$\text{w.h.p. each incompatible exterior gives a site }(t,z_0)\text{ with witnesses for some }(i,j).\tag{5.27}$$

### 5.10 Good scales

For a site $(t,z_0)$ use dyadic radii
$$h^{1-4\nu}\le r\le h^{1-5\nu}.\tag{5.28}$$
There are at least $c_\nu L_h$ of them. Uniformly in this range
$$\frac{E_h}{q_r}\le h^\nu L_h^C,\qquad\frac{w_b}{w_r}\le h^{2\nu},\qquad\frac r{d_0}\le h^{15\nu}.\tag{5.29}$$
Given $r$, let $s=r\lfloor t/r\rfloor$, let $v$ be the point of $w_r\mathbb Z$ nearest to $z_0$ (with a fixed rule for ties), put $y=(s,v)$, and let
$$I_y=[s-5r,s-4r].\tag{5.30}$$
Since $t-r<s\le t$, the interval $I_y$ lies between $t-6r$ and $t-4r$. So for a fixed site the intervals for different dyadic $r$ have disjoint interiors.

> **Lemma 5.12.** For every $P$ there is $Z$ such that w.h.p., at every site, at least three quarters of the radii (5.28) satisfy the following. Use units of $r$, with time measured from $s$ and space from $v$.
>
> 1. If the site has witnesses, then at the times $-12$ and $-3$ they have positions in $[-Z,Z]$.
> 2. For $-12\le\mathsf a<\mathsf a'\le0$ and all $p,p'$, $|\mathsf S_{\mathsf a,\mathsf a'}(p,p')|\le Z(1+\log(2+|p|+|p'|))^C$.

*Proof.* *Shells.* Fix the site. For $j\ge0$ let $\ell_j=2^{-j}$ and consider the time shell $[t-\ell_j,t-\ell_{j+1}]$ (extend the field to negative times by independent slabs). Let $Z_j\ge1$ be the best constant such that, in units of $\ell_j$ centered at $(t,z_0)$, $|\mathsf S_{\mathsf a,\mathsf a'}(p,p')|\le Z_j(1+\log(2+|p|+|p'|))$ for all $\mathsf a<\mathsf a'$ in the shell. By (2.7) the $Z_j$ are independent, and by (5.2) $\mathbb P(Z_j>v)\le Ce^{-cv^{3/2}}$. Fix $0<\lambda<\frac1{12}$. For a constant $\mathsf A$ call the radius $r=2^{-k}$ *passing* if
$$Z_j\le\mathsf A\,2^{\lambda|j-k|}\qquad\text{for all }j\ge0.\tag{5.31}$$

*Most radii pass.* Let $n_j$ be the number of $k$ in the range for which (5.31) fails at $j$. If $d$ is the largest $|j-k|$ among these $k$, then $n_j\le2d+1$. So for $\varkappa>0$
$$\mathbb Ee^{\varkappa n_j}-1\le\sum_{k}e^{\varkappa(2|j-k|+1)}\,C\exp\big(-c(\mathsf A2^{\lambda|j-k|})^{3/2}\big).$$
Summing over $j$, the right sides add up to at most $\epsilon_{\mathsf A,\varkappa}$ times the number $\mathsf K\ge c_\nu L_h$ of radii, with $\epsilon_{\mathsf A,\varkappa}\to0$ as $\mathsf A\to\infty$ for fixed $\varkappa$. By independence $\mathbb E\exp(\varkappa\sum_jn_j)\le e^{\epsilon_{\mathsf A,\varkappa}\mathsf K}$. The probability that more than $\frac14\mathsf K$ radii fail is at most $\exp(-(\frac\varkappa4-\epsilon_{\mathsf A,\varkappa})\mathsf K)$. Choose $\varkappa$ large and then $\mathsf A$ large, depending on $P$ and $\nu$, to absorb the union bound over the $h^{-C}$ sites.

*Corrections at a passing radius.* Use units of $r$ centered at $(t,z_0)$. Let $\mathsf D\ge1$ and $-\mathsf D\le\mathsf a<\mathsf a'\le0$, with $\mathsf D r\le t$. We show
$$|\mathsf S_{\mathsf a,\mathsf a'}(p,p')|\le C_{\mathsf A}\mathsf D^{\varrho}\big(1+\log(2+|p|+|p'|)\big)^C,\qquad\varrho=\tfrac13+2\lambda<1.\tag{5.32}$$
On the shell at distance $2^\iota$ (in units of $r$) the correction is at most $C\mathsf A2^{\lambda|\iota|+\iota/3}(1+|\iota|+\log(2+|p|+|p'|))$. Since $\lambda<\frac13$, the sum of the coefficients over $2^\iota\le\mathsf D$ is at most $C_{\mathsf A}\mathsf D^{1/3+\lambda}(1+\log\mathsf D)$. For the upper bound join the points of the chord at the shell boundaries. Its kinetic cost is additive. If $\mathsf a'=0$, stop at time $-\epsilon$ and use (5.2) for the last piece as $\epsilon\to0$. For the lower bound cut a geodesic at the shell boundaries and let $\mathsf e$ be the kinetic excess of the cuts. By (0.7) each cut is within $\sqrt{\mathsf D\mathsf e}$ of the chord, so
$$\mathsf S_{\mathsf a,\mathsf a'}(p,p')\ge\mathsf e-C_{\mathsf A}\mathsf D^{1/3+\lambda}(1+\log\mathsf D)\big(1+\log(2+\mathsf D+|p|+|p'|+\mathsf e)\big),$$
and the minimum over $\mathsf e\ge0$ is bounded below as in (5.32). Cuts accumulating at time $0$ are handled by letting the last interval shrink, with Lemma 2.5(3). Since the change of center from $(t,z_0)$ to $(s,v)$ is bounded in these units, (5.32) with $\mathsf D=13$ gives part 2.

*Witnesses.* In units of $r$ a witness has position at most $1$ in absolute value at time $0$ (relative to $(t,z_0)$), by (5.29). For $1\le d\le t/r$ let $\mathsf v_d$ be its mean velocity on $[-d,0]$. By Lemma 5.5(1) at duration $t$, whose use is permitted by (5.26), $|\mathsf v_{t/r}|\le\frac{w_t/w_r}{t/r}L_h^C=(r/t)^{1/3}L_h^C\le h^{5\nu}L_h^C\le1$. Halve the depth successively from $t/r$ to a given depth between $3$ and $13$, with a possibly shorter last step. Let $\frac d2\le d'<d$ be consecutive depths. The cut at depth $d'$ deviates from the chord on $[-d,0]$ by $d'|\mathsf v_{d'}-\mathsf v_d|$, so by (0.7) its kinetic excess is at least $\frac d2|\mathsf v_{d'}-\mathsf v_d|^2$. The excess is at most the slack, which is at most $1$ in these units, plus three corrections. By (5.32), with $\mathsf v_{\max}$ the maximal speed along the chain,
$$|\mathsf v_{d'}-\mathsf v_d|\le C_{\mathsf A}d^{-(1-\varrho)/2}\big(1+\log(2+d+\mathsf v_{\max})\big)^C .$$
Summing over the chain, $\mathsf v_{\max}\le1+C_{\mathsf A}(1+\log(2+\mathsf v_{\max}))^{C}$, so $\mathsf v_{\max}\le C'_{\mathsf A}$. The times $s-12r$ and $s-3r$ have depths between $3$ and $13$. So the positions there are at most $C''_{\mathsf A}$, which proves part 1. $\square$

### 5.11 Forcing a meeting

Let $H$ be a large constant, chosen after $Z$. A path on $[0,1]$ for a pair $i$ is **close** at radius $r$ if its slack is at most $\vartheta Hq_r$. For $y=(s,v)$ and a pair of indices $(i,j)$ let $\mathsf J_y$ be the event that

* (J1) there are close paths for $i$ and $j$ that do not meet during $[0,s-12r]$;
* (J2) all close paths $\pi$ for $i$ and $\pi'$ for $j$ meet at some time in $[0,s-4r]$;
* (J3) every close path for $i$ is within $w_rL_h^{C}$ of $v$ at time $s-4r$.

*Few marks.* For fixed $r$ and $(i,j)$, deterministically,
$$\sum_y1_{\mathsf J_y}\le CL_h^{C}.\tag{5.33}$$
Let $\mathsf c_*$ be the supremum of the times $\mathsf c$ such that some close paths for $i,j$ do not meet during $[0,\mathsf c]$. By (J1) $s-12r\le\mathsf c_*$, and by (J2) $\mathsf c_*\le s-4r$. So $s\in[\mathsf c_*+4r,\mathsf c_*+12r]$, which leaves at most $9$ grid times $s\in r\mathbb Z$. For each of them fix one geodesic for the pair $i$, which is close. By (J3) at most $CL_h^C$ points $v\in w_r\mathbb Z$ are possible.

*Filling a cylinder.* Use units of $r$ centered at $y=(s,v)$, so $I_y=[-5,-4]$. Let
$$\mathcal F_y=\sigma(\text{data at times outside }I_y)\vee\mathcal A_{I_y}\big(\{|x|\ge H^2\}\big).\tag{5.34}$$
The set $\{|x|\ge H^2\}$ is closed and unbounded, and Proposition 2.8 covers it. Let $\mathbf L'$ be obtained from $\mathbf L$ by resampling the field on $I_y$ from its conditional law given $\mathcal F_y$. Then $\mathbf L'\overset d=\mathbf L$, and by (2.17) no path that avoids $\{|x|<H^2\}$ during $I_y$ changes its action. Consider the following events for $\mathbf L'$.

* $\mathsf B_y$: there is a path from $(0,-5)$ to $(0,-4)$ with values in $[-\frac H4,\frac H4]$ and action at most $-H$. It belongs to $\mathcal A_{I_y}([-\frac H4,\frac H4])$. By Proposition 2.8 and Lemma 5.3(2), $\mathbb P(\mathsf B_y\mid\mathcal F_y)\ge\frac12p(H)$.
* $\mathsf G_y$: during $I_y$, $\mathsf S_{\mathsf a,\mathsf a'}(p,p')\ge-(1+\delta_0)H$ for $|p|,|p'|\le H^4$, and any two paths on subintervals of $I_y$ with values in $[-H^4,H^4]$, each saving at least $(1-\varepsilon)H$, meet. By Lemmas 5.3(1) and 5.4, $\mathbb P(\mathsf G_y^c)=o_H(p(H))$. By Markov's inequality
$$\mathbb P\Big(\mathbb P(\mathsf G_y^c\mid\mathcal F_y)>\tfrac18p(H)\Big)=o_H(1).\tag{5.35}$$
* $\mathsf M_y$: the conclusion of Lemma 5.5(1) at radius $r$ holds for all close paths of $\mathbf L'$. It fails with probability $O(h^{P'})$ for every $P'$, so $\mathbb P(\mathbb P(\mathsf M_y^c\mid\mathcal F_y)>\frac18p(H))\le8p(H)^{-1}O(h^{P'})=O(h^{P})$, since $p(H)>0$ does not depend on $h$.

No independence between $\mathsf B_y$ and $\mathsf G_y$ is used.

*Choice of $H$.* The random variable in (5.35) depends only on the field during $I_y$, because the data outside $I_y$ are independent of it. For a fixed site the intervals $I_y$ of different radii are disjoint, so the events in (5.35) are independent over the radii. The probability that at least a quarter of the $\mathsf K\ge c_\nu L_h$ radii fail is at most $2^{\mathsf K}o_H(1)^{\mathsf K/4}$. For $H$ large, depending on $Z,\nu,P$, this is $O(h^P)$ even after the union over sites. So w.h.p. at every site at least half of the radii satisfy the conclusions of Lemma 5.12 and neither (5.35) nor the bound for $\mathsf M_y$ fails.

> **Lemma 5.13.** For $H$ large and then $h$ small, w.h.p. every site with witnesses for $(i,j)$ has a radius in (5.28) with
> $$\mathbb P(\mathsf J_y\mid\mathcal F_y)\ge\tfrac14p(H).\tag{5.36}$$
> Here $\mathsf J_y$ refers to the resampled field $\mathbf L'$, which has the law of $\mathbf L$.

*Proof.* Take a radius as described above. Then $\mathbb P(\mathsf B_y\cap\mathsf G_y\cap\mathsf M_y\mid\mathcal F_y)\ge(\frac12-\frac18-\frac18)p(H)=\frac14p(H)$. We show that this event is contained in $\mathsf J_y$. Let $F_i,F'_i$ be the costs for the pair $i$ in $\mathbf L$ and $\mathbf L'$, in units of $q_r$. Put $E_Z=C_Z(1+\log H)^C$, where $C_Z$ is large enough for the uses of Lemma 5.12 below, and recall $\delta_0H=\frac\vartheta{10}H$.

*Lower bound for new costs.* Let $\pi$ be any path for the pair $i$ with action $\mathsf A'(\pi)$ in $\mathbf L'$. If $\pi$ visits $\{|x|<H^2\}$ during $I_y$, let $\mathsf a\le\mathsf a'$ be its first and last times in $I_y$ with $|\pi|\le H^2$, and let $p,p'$ be its positions. Outside $[\mathsf a,\mathsf a']$ the actions are the same in both fields. Replacing the piece on $[\mathsf a,\mathsf a']$ by a geodesic of $\mathbf L$ costs at most $\mathsf k(p,p')+E_Z$ by Lemma 5.12(2), while the piece had action at least $\mathsf k(p,p')-(1+\delta_0)H$ by $\mathsf G_y$. If $\mathsf a=\mathsf a'$ nothing is replaced. So in all cases
$$F'_i\ge F_i-(1+\delta_0)H-E_Z.\tag{5.37}$$

*Upper bound and* (J1). Let $\pi$ be a witness for $i$ at the site, in $\mathbf L$. Keep $\pi$ up to time $-12$, go from $\pi(-12)$ to $(0,-5)$, take the fast path of $\mathsf B_y$ to $(0,-4)$, go to $\pi(-3)$, and keep $\pi$ afterwards. The two connections run during $[-12,-5]$ and $[-4,-3]$, where the field has not changed. By Lemma 5.12 their costs are at most $E_Z$ in total, and the deleted part had action at least $-E_Z$. The slack of $\pi$ is $o(1)$ in these units by (5.29). So the new path has action at most
$$F_i-H+3E_Z .\tag{5.38}$$
By (5.37) its slack in $\mathbf L'$ is at most $\delta_0H+4E_Z\le\vartheta H$ for large $H$, so it is close. Do the same for the witness for $j$. Up to time $-12$ the two new paths are the old witnesses, which do not meet before time $t$. This proves (J1).

*(J2).* Let $\pi$ be a close path for $i$ in $\mathbf L'$. By (5.38), $\mathsf A'(\pi)\le F_i-H+3E_Z+\vartheta H<F_i$. So $\pi$ must visit $\{|x|<H^2\}$ during $I_y$, since otherwise its action in $\mathbf L$ would be the same. With $\mathsf a,\mathsf a',p,p'$ as above, replacing its piece on $[\mathsf a,\mathsf a']$ by a geodesic of $\mathbf L$ gives a path of action at least $F_i$, so the saving of the piece satisfies
$$\mathsf k(p,p')-\mathsf A'(\pi|_{[\mathsf a,\mathsf a']})\ge F_i-\mathsf A'(\pi)-E_Z\ge(1-\vartheta)H-4E_Z\ge(1-\varepsilon)H.\tag{5.39}$$
In particular $\mathsf a<\mathsf a'$. The piece stays in $[-H^4,H^4]$: if it first reached $|x|=H^4$ at some time, its kinetic excess at that point would be at least $(2H^4-2H^2)^2-(2H^2)^2\ge H^8$, and by $\mathsf G_y$ its action would be at least $\mathsf k(p,p')+H^8-2(1+\delta_0)H>\mathsf k(p,p')$, contrary to (5.39). The same holds for every close path for $j$. By $\mathsf G_y$ the two pieces meet. This happens during $I_y$, hence before time $-4$, that is, $s-4r$. This proves (J2).

*(J3).* A close path for $i$ is in $[-H^2,H^2]$ at some time in $I_y$, and by $\mathsf M_y$ it moves by at most $L_h^{C}$ in these units during $I_y$. This proves (J3) with a suitable power. $\square$

> **Proposition 5.14.** For every deterministic marking, $\mathbb E\mathsf N\le C_HL_h^{C}h^{-1/36}+O(h^2)$.

*Proof.* Fix $r$ and $(i,j)$. By the tower property and (5.33), applied to $\mathbf L'\overset d=\mathbf L$ for each $y$,
$$\mathbb E\,\#\big\{y:\mathbb P(\mathsf J_y\mid\mathcal F_y)\ge\tfrac14p(H)\big\}\le\frac4{p(H)}\sum_y\mathbb P(\mathsf J_y)\le C_HL_h^C .$$
A given $y=(s,v)$ arises from at most
$$C\,\frac rh\cdot\frac{w_r}{w_h}=C\Big(\frac rh\Big)^{5/3}\le Ch^{-\frac{25}3\nu}=Ch^{-1/36}\tag{5.40}$$
sites $(t,z_0)$. By (5.27) and Lemma 5.13, w.h.p. $\mathsf N$ is at most the sum over the $O(L_h)$ radii and the at most $m^2$ pairs $(i,j)$ of the number of sites whose $y$ satisfies (5.36). On the exceptional event use $\mathsf N\le h^{-1}$. $\square$

### 5.12 Random order of exchange and the end of the proof

> **Theorem 5.15 (the sheet is determined).** $D\overset d=\widetilde D$ in $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$.

*Proof.* Fix pairs $(x_i,y_i)$, $i\le m$, and a function $\Psi$ on $\mathbb R^m$ with values in $[-1,1]$ and Lipschitz constant $1$ for the maximum norm. Let $h=2^{-n}$. Mark the $1/h$ intervals of the mesh independently, with probability $\mathsf p\in[0,1]$ by $\widetilde{\mathbf P}$ and with probability $1-\mathsf p$ by $\mathbf P$, and given the marks fill the intervals independently. Let $\mathsf f_h(\mathsf p)=\mathbb E\Psi(F_1,\dots,F_m)$, where $F_i=\mathbf L_{0,1}(x_i,y_i)$.

*The derivative.* For a mesh interval $I$ let $\mathsf G_I$ be the difference (5.23), a function of the exterior of $I$ including its marks. Conditionally on the other marks and on the exterior, $\mathsf f_h$ is affine in the probability of the mark of $I$. Differentiating the product of the mark probabilities gives the Russo–Margulis formula
$$\mathsf f_h'(\mathsf p)=\mathbb E_{\mathsf p}\sum_I\mathsf G_I .\tag{5.41}$$
Since $\mathsf G_I$ does not depend on the mark and filling of $I$, all terms can be evaluated in one field with the marks of density $\mathsf p$. All estimates above hold conditionally on the marks, uniformly.

*Size of one term.* W.h.p., for both fillings, $|\mathsf G_I|$ is at most $q_hL_h^C$, for every mesh interval, including those near the ends. To see this take a geodesic for $F_i$ with the filling $\mathbf P$. It crosses $I$ between points $z,z'$ with $|z|,|z'|\le L_h^C$. With the other filling, use the same path outside $I$ and the optimal connection from $z$ to $z'$ in $I$. The kinetic costs are the same and the corrections are at most $q_hL_h^{C}$ in both fields by (5.2). Exchange the fillings. So for every event $\mathsf E_I$ determined by the exterior,
$$\mathbb E_{\mathsf p}\big[|\mathsf G_I|1_{\mathsf E_I}\big]\le q_hL_h^C\,\mathbb P_{\mathsf p}(\mathsf E_I)+O(h^P).\tag{5.42}$$

*Summation.* There are at most $2d_0/h+2\le Ch^{-20\nu}=Ch^{-1/15}$ mesh intervals that are not interior. On interior intervals use Lemma 5.11 if the exterior is compatible, and (5.42) with Proposition 5.14 if it is not. Altogether
$$\sup_{0\le\mathsf p\le1}|\mathsf f_h'(\mathsf p)|\le Cq_hL_h^C\big(h^{-1/15}+h^{-1/36}\big)+O(h^2)=O\big(h^{4/15}L_h^C\big)\longrightarrow0 ,\tag{5.43}$$
since $\frac13-\frac1{15}=\frac4{15}$ and $\frac13-\frac1{36}>\frac4{15}$.

*Conclusion.* For $\mathsf p=0$ the field on $[0,1]$ is composed of independent pieces with law $\mathbf P$, so by (2.7) and (2.8) it has the law of $D$, for every $h$. For $\mathsf p=1$ it has the law of $\widetilde D$. Integrating (5.43) over $\mathsf p$ and letting $h\to0$,
$$\mathbb E\Psi\big((D_{0,1}(x_i,y_i))_i\big)=\mathbb E\Psi\big((\widetilde D_{0,1}(x_i,y_i))_i\big).$$
Since the pairs and $\Psi$ are arbitrary and the fields are continuous, the unit sheets $D_{0,1}$ and $\widetilde D_{0,1}$ have the same law. For another duration $r$ apply the result to $D^{(r)}$ and $\widetilde D^{(r)}$. These satisfy the same hypotheses: their 1-IC transitions agree, all uniform estimates are scale invariant, and Lemma 2.7, Proposition 2.8 and Theorem 2.10 are preserved by scaling. So the sheets agree in law at every duration. By (2.7) the sheets over consecutive intervals of any finite time partition have the same joint law for $D$ and $\widetilde D$, by (2.8) these determine the costs between all partition times, and by continuity the laws on $C_{\mathrm{loc}}(\mathbb R^4_\uparrow)$ agree. $\square$

> **Proof of Theorem 1.** By Lemma 2.2 and (L1) the fields $D^{(n)}$, for any sequence $\theta_n\in[-1,1]$, and $-M_N$, for any law satisfying (S) and any $v\in\mathcal V$, are tight. By Theorem 5.15 any two subsequential limits have the same law, whether they come from the same model or from different ones. Call it $\mathcal P_{\mathrm{univ}}$. A tight sequence with only one possible limit law converges, so the convergence holds along the full sequences. This proves parts 1 and 2.
>
> For part 3, stationarity, reversal, independent slabs, (2.8) and (2.9) are Proposition 2.3. By Proposition 2.11 the fields $D^{(r)}$ and $D^{[c]}$ are FPP limits if $D$ is one, so by Theorem 5.15 they have the law $\mathcal P_{\mathrm{univ}}$. The stationarity of $B$ is Property 3. $\square$

---

## 6. Lean 4 formalization blueprint

This section is a plan, not a formalization. None of the proofs of Sections 2–5 has been formalized. The interfaces in 6.2 have been checked by Lean, in the sense stated there.

### 6.1 What exists and what is missing

The natural base is the repository `FPP-fluctuations` (Lean 4.35.0-rc2, with a pinned Mathlib), which builds on `KPZ-directed-landscape` for the type of continuous fields. On 19 December 2026 its documentation reports the four root theorems of `planar` as proved and audited, and the landscape part as in progress. The declarations below were located in the source. The repository was not rebuilt for this text.

Available definitions, in the namespace `KPZDirectedLandscape`: `R4up` (points ordered as $(x,s,y,t)$), `Field := C(R4up, ℝ)`, `FieldLaw := ProbabilityMeasure Field`, `fieldAt`, `shiftField`, `restrictSlab`, `slab_independent`. In the namespace `FPPFluctuations.Landscape`: `latticeField`, `latticeLaw`, `latticeUnits`, `is_sigma`, `continuum_criterion`. All of these use the reward convention, so the first module below transports them along $D=-K$.

| Input | Declaration | What must be added |
|:--|:--|:--|
| F1 | `evariance_and_mean_passageTime_oneThird_of_useful`, `measure_abs_passageTime_sub_gt_le_of_useful`, `contDiff_two_slopeCost_of_useful`, `curvature_limitShape_pos_holder_of_useful` | nothing |
| F2 | all-walk estimates below `Curvature/Profile/AllWalk` | export (1.3) as one theorem, with both versions of the window |
| F3, F5 | `FPPCurvature.stripCost` and the estimates around it | export (1.4), the localization of geodesics, and the profile bounds |
| F4 | the trial estimate behind the lower variance bound | export it for the strip cost |
| F6 | `tilted_strip_profile_tendsto_brownian` | this is close to (2.26); Proposition 2.12(a) also needs (1.5), or `is_sigma` |
| Section 2, FPP | `lattice_tight_and_subseq_criterion`: tightness, and `continuum_criterion` for every subsequential limit and every sequence of slopes | the five items listed next |
| L1, L2 | no formalization was found | keep as hypotheses |

The predicate `continuum_criterion` is weaker than what Sections 3–5 use:

1. **Tails at all slopes.** `criterion_geometry` bounds the cost from below by a non-sharp parabola, and from above only for $x=y$. The bound (2.3), with the sharp parabola at all $x,y$, must be derived from the F1 declarations and (2.4).
2. **Reversal.** The symmetry (2.6) is not part of the criterion. It follows from the symmetry of the lattice weights.
3. **Shear and scaling of the class of limits.** Proposition 2.11 is not available as a statement about subsequential limits.
4. **Tubes.** `criterion_local` gives monotone local approximants with error $C_p\rho^{-p}$ per interval of starting points of length $t^{2/3}$, where the tube has radius comparable to $\rho t^{2/3}$. With $\rho\asymp\gamma t^{-2/3}$, large $p$, and a union over $O(Rt^{-5/3})$ intervals this error tends to $0$ as $t\to0$. This gives Lemma 2.7 for the FPP limits, with a smaller admissible displacement than $\frac25\gamma$ and after a union over slabs. It can replace the proofs of Lemmas 2.6 and 2.7 for FPP.
5. **Brownian invariance** is stated there for backward actions. Reversal turns it into Property 3.

Two further root theorems, `lattice_two_slopes_tendsto` and `lattice_tight_subseq_isDLLaw_and_observables`, are formulated with the directed landscape. **They must not be imported**, since this would bring the identification, and with it integrable input, back into the proof. A script should check that no declaration of the identification part occurs among the dependencies of the main theorem.

### 6.2 Interfaces

The following listing was elaborated by Lean 4.35.0-rc2 against the pinned Mathlib and the compiled definitions of `KPZDirectedLandscape`, without errors. It contains definitions only. `SubsequentialMetric ω μ` collects what Sections 3–5 use about one limit. `PastingLaw μ μ'` is a concatenation of slabs of two laws. `ExternalInputs` is everything that the continuum part receives from the lattice part: it consists of (L1) for LPP, and of the results of Section 2 and Lemma 3.2 for FPP. The raw inputs F1–F6 and L2 are used only below this interface.

```lean
import Mathlib
import KPZDirectedLandscape.Frozen.Defs.FieldAt
import KPZDirectedLandscape.Frozen.Defs.FieldLaw
import KPZDirectedLandscape.Frozen.Defs.ShiftField
import KPZDirectedLandscape.Frozen.Defs.RestrictSlab
import KPZDirectedLandscape.Frozen.Defs.SlabIndependent

open MeasureTheory ProbabilityTheory Set Filter KPZDirectedLandscape
open scoped Topology ENNReal

namespace ZeroIntegrability

/-! Cost (min-plus) convention: `D = -K`, where `K` is the reward field of the landscape project. -/

/-- The correction `S = D - (y-x)^2/(t-s)`. -/
noncomputable def corr (D : Field) (s t : ℝ) (h : s < t) (x y : ℝ) : ℝ :=
  fieldAt D s t h x y - (y - x) ^ 2 / (t - s)

/-- Space-time reversal, (2.6). -/
def reverseField (D : Field) : Field :=
  D.comp ⟨fun z => ⟨(-z.1.2.2.1, -z.1.2.2.2, -z.1.1, -z.1.2.1), neg_lt_neg z.2⟩, by fun_prop⟩

/-- The shear `D^[c]` of (0.8). -/
def shearCost (c : ℝ) (D : Field) : Field :=
  D.comp ⟨fun z => ⟨(z.1.1 + c * z.1.2.1, z.1.2.1, z.1.2.2.1 + c * z.1.2.2.2, z.1.2.2.2), z.2⟩,
      by fun_prop⟩ -
    ⟨fun z => 2 * c * (z.1.2.2.1 - z.1.1) + c ^ 2 * (z.1.2.2.2 - z.1.2.1), by fun_prop⟩

/-- The scaling `D^(r)` of (0.8). -/
noncomputable def scaleCost (r : ℝ) (hr : 0 < r) (D : Field) : Field :=
  r ^ (-(1 : ℝ) / 3) • D.comp ⟨fun z => ⟨(r ^ ((2 : ℝ) / 3) * z.1.1, r * z.1.2.1,
      r ^ ((2 : ℝ) / 3) * z.1.2.2.1, r * z.1.2.2.2), mul_lt_mul_of_pos_left z.2 hr⟩, by fun_prop⟩

/-- (2.8): composition with an attained minimum, one null set for all arguments. -/
def CostComposition (μ : FieldLaw) : Prop :=
  ∀ᵐ D ∂(μ : Measure Field), ∀ (s u t x y : ℝ) (hsu : s < u) (hut : u < t),
    IsLeast (range fun z => fieldAt D s u hsu x z + fieldAt D u t hut z y)
      (fieldAt D s t (hsu.trans hut) x y)

/-- (2.9): planarity. -/
def Planar (μ : FieldLaw) : Prop :=
  ∀ᵐ D ∂(μ : Measure Field), ∀ (s t : ℝ) (h : s < t) (x x' y y' : ℝ), x ≤ x' → y ≤ y' →
    fieldAt D s t h x y + fieldAt D s t h x' y' ≤ fieldAt D s t h x y' + fieldAt D s t h x' y

/-- (2.11): one-point tails of exponent `ω`, uniform in all arguments. -/
def OnePointTail (ω C c : ℝ) (μ : FieldLaw) : Prop :=
  ∀ (s t : ℝ) (h : s < t) (x y v : ℝ), 1 ≤ v →
    (μ : Measure Field) {D | v * (t - s) ^ ((1 : ℝ) / 3) ≤ |corr D s t h x y|}
      ≤ ENNReal.ofReal (C * Real.exp (-c * v ^ ω))

/-- Lemma 2.7: monotone local approximation of finitely many steps of duration at most `τ`, with
an error that does not depend on the list.  The label of a coordinate is (time, position). -/
def TubeApprox (μ : FieldLaw) : Prop :=
  ∀ R γ : ℝ, 0 < R → 0 < γ → ∃ ε : ℝ → ℝ, Tendsto ε (𝓝[>] 0) (𝓝 0) ∧
    ∀ (τ : ℝ) (k : ℕ) (s t x y : Fin k → ℝ) (hst : ∀ j, s j < t j),
      (∀ j, t j ≤ s j + τ ∧ |s j| ≤ R ∧ |x j| ≤ R ∧ |x j - y j| ≤ 2 / 5 * γ) →
      ∀ δ > (0 : ℝ), ∃ (N : ℕ) (label : Fin N → ℝ × ℝ)
        (Q : ProbabilityMeasure (Field × (Fin N → ℝ))) (F : Fin k → (Fin N → ℝ) → ℝ),
        (Q : Measure (Field × (Fin N → ℝ))).map Prod.fst = (μ : Measure Field) ∧
        iIndepFun (fun i w => w.2 i) (Q : Measure (Field × (Fin N → ℝ))) ∧
        (∀ j, Measurable (F j) ∧ Antitone (F j) ∧
          DependsOn (F j) {i | (label i).1 ∈ Ioo (s j) (t j) ∧ |(label i).2 - x j| ≤ γ}) ∧
        (Q : Measure (Field × (Fin N → ℝ)))
            {w | ∃ j, δ < |F j w.2 - fieldAt w.1 (s j) (t j) (hst j) (x j) (y j)|}
          ≤ ENNReal.ofReal (ε τ + δ)

/-- `a` is the value at `y` of the forward action on the initial condition `f` on `A`
(and `+∞` off `A`). -/
def IsForwardValue (D : Field) (A : Set ℝ) (f : ℝ → ℝ) (s t : ℝ) (h : s < t) (y a : ℝ) : Prop :=
  IsGLB ((fun x => f x + fieldAt D s t h x y) '' A) a

/-- Admissible initial conditions of Theorem 4.1(2). -/
inductive InitialData : Set ℝ → (ℝ → ℝ) → Prop
  | linearGrowth (f : ℝ → ℝ) (hf : Continuous f) (C : ℝ) (hC : ∀ x, |f x| ≤ C * (1 + |x|)) :
      InitialData univ f
  | finite (A : Set ℝ) (hA : A.Finite) (hne : A.Nonempty) (f : ℝ → ℝ) : InitialData A f
  | compact (a b : ℝ) (hab : a ≤ b) (f : ℝ → ℝ) (hf : ContinuousOn f (Icc a b)) :
      InitialData (Icc a b) f

/-- Equality of all transitions from one initial condition. -/
def SameTransition (μ μ' : FieldLaw) : Prop :=
  ∀ (T : ℝ) (hT : 0 < T) (A : Set ℝ) (f : ℝ → ℝ), InitialData A f →
    ∀ H H' : Field → C(ℝ, ℝ), Measurable H → Measurable H' →
      (∀ᵐ D ∂(μ : Measure Field), ∀ y, IsForwardValue D A f 0 T hT y (H D y)) →
      (∀ᵐ D ∂(μ' : Measure Field), ∀ y, IsForwardValue D A f 0 T hT y (H' D y)) →
      (μ : Measure Field).map H = (μ' : Measure Field).map H'

/-- Two-sided Brownian motion of variance `2`, given by its Gaussian increments. -/
def IsBM2 (ν : ProbabilityMeasure C(ℝ, ℝ)) : Prop :=
  (∀ᵐ B ∂(ν : Measure C(ℝ, ℝ)), B 0 = 0) ∧
  ∀ (k : ℕ) (x : Fin (k + 1) → ℝ), StrictMono x →
    iIndepFun (fun (i : Fin k) (B : C(ℝ, ℝ)) => B (x i.succ) - B (x i.castSucc))
      (ν : Measure C(ℝ, ℝ)) ∧
    ∀ i : Fin k, (ν : Measure C(ℝ, ℝ)).map (fun B => B (x i.succ) - B (x i.castSucc)) =
      gaussianReal 0 (Real.toNNReal (2 * (x i.succ - x i.castSucc)))

/-- Property 3: Brownian motion is stationary up to height. -/
def BrownianStationary (μ : FieldLaw) : Prop :=
  ∀ ν : ProbabilityMeasure C(ℝ, ℝ), IsBM2 ν → ∀ (t : ℝ) (ht : 0 < t),
    ∃ H : Field × C(ℝ, ℝ) → C(ℝ, ℝ), Measurable H ∧
      ((μ : Measure Field).prod (ν : Measure C(ℝ, ℝ))).map H = (ν : Measure C(ℝ, ℝ)) ∧
      ∀ᵐ w ∂((μ : Measure Field).prod (ν : Measure C(ℝ, ℝ))),
        ∃ a : ℝ, ∀ y, IsForwardValue w.1 univ w.2 0 t ht y (H w y + a)

/-- Everything Sections 3-5 use about one limit. -/
structure SubsequentialMetric (ω : ℝ) (μ : FieldLaw) : Prop where
  shift : ∀ a b : ℝ, (μ : Measure Field).map (shiftField a b) = μ
  reversal : (μ : Measure Field).map reverseField = μ
  slabs : slab_independent μ
  comp : CostComposition μ
  planar : Planar μ
  tail : ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ OnePointTail ω C c μ
  tube : TubeApprox μ
  brownian : BrownianStationary μ

/-- A pasting: finitely many slabs carry the second law, all others the first. -/
structure PastingLaw (μ μ' : FieldLaw) where
  law : FieldLaw
  cut : ℤ → ℝ
  cut_strictMono : StrictMono cut
  cut_top : Tendsto cut atTop atTop
  cut_bot : Tendsto cut atBot atBot
  mark : ℤ → Bool
  mark_finite : {i | mark i = true}.Finite
  slabs : slab_independent law
  comp : CostComposition law
  piece : ∀ i, (law : Measure Field).map (restrictSlab (cut i) (cut (i + 1))) =
    ((bif mark i then μ' else μ : FieldLaw) : Measure Field).map
      (restrictSlab (cut i) (cut (i + 1)))

/-- `μ` is a limit in law of `law ∘ φ` along some subsequence. -/
def IsLimitLaw (law : ℕ → FieldLaw) (μ : FieldLaw) : Prop :=
  ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (law ∘ φ) atTop (𝓝 μ)

/-- Admissible slopes. The class must be stable under `θ n ↦ θ n + O(n ^ (-1/3))` (shear). -/
def Slopes (θ : ℕ → ℝ) : Prop := ∀ ε > 0, ∀ᶠ n in atTop, |θ n| ≤ 1 + ε

/-- `μ` is an FPP limit along some admissible sequence of slopes. -/
def IsFPPLimit (fpp : (ℕ → ℝ) → ℕ → FieldLaw) (μ : FieldLaw) : Prop :=
  ∃ θ, Slopes θ ∧ IsLimitLaw (fpp θ) μ

/-- What the continuum part receives from the lattice part. `fpp θ n` is the law of `D^(n)` with
slope `θ n`; `lpp n` is the law of `-M_n` for one weight law and one direction. -/
structure ExternalInputs (fpp : (ℕ → ℝ) → ℕ → FieldLaw) (lpp : ℕ → FieldLaw) : Prop where
  fpp_tight : ∀ θ, Slopes θ → IsTightMeasureSet (range fun n => (fpp θ n : Measure Field))
  fpp_limit : ∀ μ, IsFPPLimit fpp μ → SubsequentialMetric (1 / 2) μ
  fpp_scale : ∀ μ, IsFPPLimit fpp μ → ∀ (r : ℝ) (hr : 0 < r), ∃ μ' : FieldLaw,
    IsFPPLimit fpp μ' ∧ (μ : Measure Field).map (scaleCost r hr) = μ'
  fpp_shear : ∀ μ, IsFPPLimit fpp μ → ∀ c : ℝ, ∃ μ' : FieldLaw,
    IsFPPLimit fpp μ' ∧ (μ : Measure Field).map (shearCost c) = μ'
  fpp_gain : ∃ v₀ > (0 : ℝ), ∀ μ, IsFPPLimit fpp μ →
    0 < (μ : Measure Field) {D | fieldAt D 0 1 one_pos 0 0 ≤ -v₀}
  fpp_fast : ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ μ, IsFPPLimit fpp μ →
    ∀ (s t : ℝ) (h : s < t) (x y v : ℝ), 1 ≤ v →
      (μ : Measure Field) {D | corr D s t h x y ≤ -v * (t - s) ^ ((1 : ℝ) / 3)}
        ≤ ENNReal.ofReal (C * Real.exp (-c * v ^ ((3 : ℝ) / 2)))
  lpp_tight : IsTightMeasureSet (range fun n => (lpp n : Measure Field))
  lpp_limit : ∀ μ, IsLimitLaw lpp μ → SubsequentialMetric 1 μ
  lpp_rect : ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ μ, IsLimitLaw lpp μ →
    ∀ (t : ℝ) (ht : 0 < t) (x₀ y₀ a : ℝ), 1 ≤ a →
      (μ : Measure Field) {D | ∃ x ∈ Icc x₀ (x₀ + t ^ ((2 : ℝ) / 3)),
          ∃ y ∈ Icc y₀ (y₀ + t ^ ((2 : ℝ) / 3)), a * t ^ ((1 : ℝ) / 3) < |corr D 0 t ht x y|}
        ≤ ENNReal.ofReal (C * Real.exp (-c * a))
```

Comments on the statements.

* *Slopes.* `Slopes` requires only $\limsup|\theta_n|\le1$. If one required $|\theta_n|\le1$, the field `fpp_shear` would be false for slopes at the end of the interval, because the shear moves $\theta_n$ by $O(n^{-1/3})$. All inputs hold on a slightly larger interval.
* *Errors in `TubeApprox`.* The function `ε` is chosen before the list of steps. This uniformity is what allows the spatial net to be refined at fixed mesh in Proposition 2.8 and Theorem 2.10.
* *Actions.* `IsForwardValue` uses `IsGLB` and a set `A` of admissible starts. This avoids the value $+\infty$ and the default value of `sInf`.
* *Laws of outputs.* `SameTransition` speaks about measurable maps `H` that agree almost surely with the action. Their existence is a separate lemma, see 6.4.
* *Pastings.* The field `law` is determined by the other fields. This should be proved first, since uniqueness is used to identify the pastings for $\mathsf p=0$ and $\mathsf p=1$ in Theorem 5.15.

The same file contains proofs of four identities in which a sign error would be harmful, and the target statements. The identities are proved. The targets end in `sorry`.

```lean
/-! Algebraic identities, proved. -/

/-- (0.7), the kinetic identity. -/
theorem kinetic_identity (x y z p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    (z - x) ^ 2 / p + (y - z) ^ 2 / q - (y - x) ^ 2 / (p + q)
      = (p + q) * (z - (q * x + p * y) / (p + q)) ^ 2 / (p * q) := by
  have : p + q ≠ 0 := by positivity
  field_simp
  ring

/-- The correction of `D^[c]` is the correction of `D` at the sheared points. -/
theorem corr_shearCost (c : ℝ) (D : Field) (s t : ℝ) (h : s < t) (x y : ℝ) :
    corr (shearCost c D) s t h x y = corr D s t h (x + c * s) (y + c * t) := by
  have ht : t - s ≠ 0 := sub_ne_zero.mpr h.ne'
  have e : fieldAt (shearCost c D) s t h x y =
      fieldAt D s t h (x + c * s) (y + c * t) - (2 * c * (y - x) + c ^ 2 * (t - s)) := rfl
  unfold corr
  rw [e]
  field_simp
  ring

/-- The two triangular shears in (5.18) add up to the affine term with `2 θ² / l`. -/
theorem triangular_shift (θ l x y w : ℝ) (hl : l ≠ 0) :
    (-(2 * (θ / l) * ((w - θ) - x)) - (θ / l) ^ 2 * l)
      + (-(2 * (-(θ / l)) * (y - (w - θ))) - (θ / l) ^ 2 * l)
      = 2 * θ / l * (x + y - 2 * w) + 2 * θ ^ 2 / l := by
  field_simp
  ring

/-- (5.21): kinetic excess of a path that leaves the ball at distance at least `1/2`. -/
theorem ball_exit (a d l k : ℝ) (ha : 0 ≤ a) (hd : 1 / 2 ≤ d) (hk : 0 < k) (hl : l = 1 / (2 * k)) :
    k ≤ ((a + 2 * d) ^ 2 - a ^ 2) / (2 * l) := by
  subst hl
  rw [le_div_iff₀ (by positivity)]
  have : k * (2 * (1 / (2 * k))) = 1 := by field_simp
  rw [this]
  nlinarith [mul_nonneg ha (by linarith : (0 : ℝ) ≤ d)]
```

```lean
/-! Target statements. Every `sorry` below is open: this file only fixes the interfaces. -/

/-- Lemma 2.9. -/
theorem monotone_splitting {n : ℕ} (P : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (P i)]
    {ι : Type*} [Finite ι] (E F : ι → Set (Fin n → ℝ)) (I J : ι → Set (Fin n))
    (hE : ∀ κ, MeasurableSet (E κ) ∧ IsUpperSet (E κ) ∧ DependsOn (· ∈ E κ) (I κ))
    (hF : ∀ κ, MeasurableSet (F κ) ∧ IsUpperSet (F κ) ∧ DependsOn (· ∈ F κ) (J κ))
    (hIJ : ∀ κ, Disjoint (I κ) (J κ)) :
    Measure.pi P (⋃ κ, E κ ∩ F κ) ≤ Measure.pi P (⋃ κ, E κ) * Measure.pi P (⋃ κ, F κ) := by
  sorry

/-- One step of Lemma 3.1, for independent slab corrections. -/
theorem bootstrap_step (ω C c : ℝ) (hω : 0 < ω) (hω1 : ω ≤ 1) (hC : 1 ≤ C) (hc : 0 < c) :
    ∃ C' c' : ℝ, 0 < C' ∧ 0 < c' ∧ ∀ {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] (X : Ω → ℝ) (ξ : (m : ℕ) → Fin m → Ω → ℝ),
      (∀ m, (∀ j, Measurable (ξ m j)) ∧ iIndepFun (ξ m) P) →
      (∀ m j v, 1 ≤ v → P {w | v ≤ ξ m j w} ≤ ENNReal.ofReal (C * Real.exp (-c * v ^ ω))) →
      (∀ m : ℕ, 0 < m → ∀ᵐ w ∂P, X w ≤ (m : ℝ) ^ (-(1 : ℝ) / 3) * ∑ j, ξ m j w) →
      ∀ a, 1 ≤ a → P {w | a ≤ X w} ≤
        ENNReal.ofReal (C' * Real.exp (-c' * a ^ (if ω < 1 then min (3 / 2 * ω) 1 else 3 / 2))) := by
  sorry

/-- Lemma 5.9: marginal-only anti-concentration, in the form (5.12). -/
theorem concave_anticoncentration {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (lam : ℝ) (hlam : 0 < lam) (h : Ω → ℝ → ℝ)
    (hmeas : ∀ θ, Measurable fun w => h w θ) (hconc : ∀ w, ConcaveOn ℝ univ (h w))
    (hint : Integrable (fun w => h w 0) P)
    (hlaw : ∀ θ, P.map (fun w => h w θ + θ ^ 2 / lam) = P.map (fun w => h w 0))
    (a B c : ℝ) (hB : 0 < B) (hc : 0 < c) :
    P {w | h w 0 ∈ Icc a (a + 2 * B) ∧ ∃ g : ℝ, c ≤ |g| ∧ ∀ θ, h w θ ≤ h w 0 + g * θ}
      ≤ ENNReal.ofReal (20 * B / (lam * c ^ 2)) := by
  sorry

/-- Theorem 4.1(2). -/
theorem same_transition {μ μ' : FieldLaw} (h : SubsequentialMetric (3 / 2) μ)
    (h' : SubsequentialMetric (3 / 2) μ') : SameTransition μ μ' := by
  sorry

/-- Theorem 5.15. -/
theorem sheet_unique {μ μ' : FieldLaw} (h : SubsequentialMetric (3 / 2) μ)
    (h' : SubsequentialMetric (3 / 2) μ')
    (hscale : ∀ (r : ℝ) (hr : 0 < r) (ν : FieldLaw),
      (μ : Measure Field).map (scaleCost r hr) = ν → SameTransition μ ν)
    (hshear : ∀ (c : ℝ) (ν : FieldLaw),
      (μ : Measure Field).map (shearCost c) = ν → SameTransition μ ν)
    (hgain : ∃ v₀ > (0 : ℝ), 0 < (μ : Measure Field) {D | fieldAt D 0 1 one_pos 0 0 ≤ -v₀}) :
    μ = μ' := by
  sorry

/-- Theorem 1. -/
theorem zero_integrability_universality (fpp : (ℕ → ℝ) → ℕ → FieldLaw)
    (lpp : ℕ → FieldLaw) (inp : ExternalInputs fpp lpp) :
    ∃ μ : FieldLaw, (∀ θ, Slopes θ → Tendsto (fpp θ) atTop (𝓝 μ)) ∧ Tendsto lpp atTop (𝓝 μ) := by
  sorry

end ZeroIntegrability
```

### 6.3 Modules and ordered checklist

Each line may import only earlier lines. The last column names the statements used in the proof.

| No. | Module | Statements | Depends on |
|--:|:--|:--|:--|
| 1 | `Basic.Convention` | transport along $D=-K$; (0.6)–(0.8); measurability of `corr`, `reverseField`, `shearCost`, `scaleCost` | Mathlib, `KPZDirectedLandscape` definitions |
| 2 | `Basic.Interfaces` | the listing in 6.2 | 1 |
| 3 | `Prob.Splitting` | Lemma 2.9 | Mathlib |
| 4 | `Prob.ConcaveMarginal` | Lemma 5.9 | Mathlib |
| 5 | `Prob.Bootstrap` | Lemma 3.1 for abstract sums, then for fields | Mathlib, 2 |
| 6 | `Lattice.Rate` | Proposition 2.12(a) | F2, F5, F6 |
| 7 | `Lattice.StripFree` | Theorem 2.1 | F1–F3, F5 |
| 8 | `Lattice.OnePoint` | Lemma 2.2 | 6, 7, F1–F3, F5 |
| 9 | `Continuum.Chaining` | Lemma 2.4 and its remarks | 1 |
| 10 | `Lattice.Structure` | Proposition 2.3 | 7–9 |
| 11 | `Lattice.Shear` | Proposition 2.11 | 6, 8, F1 |
| 12 | `Lattice.Brownian` | Proposition 2.12(b) | 6–8, 10, F2, F5, F6 |
| 13 | `Continuum.Action` | Lemma 2.5, (2.16), (2.17) | 9, 10 |
| 14 | `Lattice.Tube` | Lemmas 2.6, 2.7, the field `tube` | 7–10, F2, or `criterion_local` |
| 15 | `Continuum.Spatial` | Proposition 2.8 | 13, 14 |
| 16 | `Continuum.Pasting` | existence and uniqueness of pastings; 9, 13–15 for pastings | 9, 13–15 |
| 17 | `Continuum.BK` | Theorem 2.10 | 3, 13, 14, 16 |
| 18 | `Tails.Fast` | Lemma 3.2 | 8–10, F2, L1 |
| 19 | `Lattice.Interface` | `ExternalInputs` for the two lattice models; LPP fields are hypotheses | 7–14, 18, F4 |
| 20 | `Tails.Properties` | (3.10), Theorem 3.3 | 5, 9, 13, 15, 19 |
| 21 | `Transition.Drift` | Step 4.1 | 20 |
| 22 | `Transition.Increments` | Step 4.2 | 20, 21 |
| 23 | `Transition.Record` | Step 4.3 | 22 |
| 24 | `Transition.Barriers` | Steps 4.4–4.7 | 20, 21, (K1) for three paths, reflection principle |
| 25 | `Transition.Switching` | Step 4.8, (4.13) | 23, 24 |
| 26 | `Transition.Recovery` | Section 4.5, Theorem 4.1 | 25, (K2) |
| 27 | `Transition.Invariance` | Corollary 4.2 | 11, 26 |
| 28 | `Sheet.Uniform` | Lemma 5.1 | 5, 9, 16, 20, 27 |
| 29 | `Sheet.FastTrip` | Lemmas 5.2–5.4 | 17, 18, 27, 28, F4, (K3) |
| 30 | `Sheet.Geometry` | Lemmas 5.5, 5.6 | 28 |
| 31 | `Sheet.Bend` | Lemmas 5.7, 5.8 | 28, (5.5) from 29 |
| 32 | `Sheet.Clusters` | Lemma 5.10 | 4, 13, 15, 28, 30, 31 |
| 33 | `Sheet.Compatible` | Lemma 5.11 | 15, 26, 30 |
| 34 | `Sheet.Witness` | (5.25)–(5.27) | 30, 32 |
| 35 | `Sheet.Scales` | Lemma 5.12 | 28, 30 |
| 36 | `Sheet.Charge` | (5.33)–(5.39), Lemma 5.13, Proposition 5.14 | 13, 15, 29, 30, 34, 35 |
| 37 | `Sheet.Exchange` | (5.41)–(5.43), Theorem 5.15 | 16, 30, 33, 36 |
| 38 | `Main` | Theorem 1 | 10, 11, 19, 20, 37 |
| 39 | `Name` | Corollary 2; imported by no other module | 38, convergence of exponential LPP |

Modules 3, 4, 5 and 9 are independent of the lattice models and of each other, so they can be started at once. Modules 21–27 and 28–37 need only the interfaces in 6.2, so they can be developed in parallel with the lattice modules 6–19.

**Constants.** Use one structure for the parameters of Section 5 whose fields appear in the order of Section 0.4, with the inequalities between them as fields. State each estimate "with high probability" in the form `∀ P, ∃ C, ∀ h ≤ h₀ P, … ≤ C * h ^ P`, where `C` and `h₀` are chosen before the subdivision and the marks.

### 6.4 Notes on formalization

1. **The space of fields.** With local compactness of `R4up` (an open subset of $\mathbb R^4$, instance `instLocallyCompactSpaceR4up`), Lean's instance search finds `PolishSpace Field`, `BorelSpace Field` and second countability. Tightness of a set of laws gives relative compactness by the Prokhorov theorem in `Mathlib.MeasureTheory.Measure.Prokhorov`. Theorem 1 then needs only this: if a sequence lies in a compact set of laws and all its subsequential limits equal $\mu$, it converges to $\mu$.
2. **No Skorokhod representation.** The pinned Mathlib contains no such theorem. It is used in Section 2 for convenience only. Each use can be replaced by the Portmanteau theorem, with `ProbabilityMeasure.limsup_measure_closed_le_of_tendsto` for closed events and `ProbabilityMeasure.le_liminf_measure_open_of_tendsto` for open events. In Lemma 2.7 the limiting event is closed because it is a projection of a closed set along a compact set of parameters. In Theorem 2.10 the event that an allowed pair of lists passes is open, and its closed form is used for the upper bound.
3. **Infima over countable dense sets.** For a field with the bound (2.12) and $f$ of at most linear growth, $x\mapsto f(x)+D_{0,t}(x,y)$ is continuous and tends to $+\infty$, locally uniformly in $y$. Hence the infimum over $\mathbb R$ equals the infimum over $\mathbb Q$, is attained, and is continuous in $y$. Prove this once, as a lemma that produces a measurable `H : Field → C(ℝ, ℝ)` agreeing almost surely with the action. Measurability into $C(\mathbb R,\mathbb R)$ follows from measurability of the evaluations at rational points. For starts in a compact interval or a finite set use dense, respectively all, points of the set.
4. **Simultaneous statements.** The statements (2.8), (2.9) and (2.12) hold on one null set for all arguments. Prove them at rational arguments with `ae_all_iff` and extend by continuity. For (2.8) the extension needs (2.12), which is why Lemma 2.4 is stated for fields that satisfy only the inequality. In Lean the order of modules 9 and 10 makes this visible.
5. **Events about paths.** The text uses universal measurability of analytic sets. The pinned Mathlib has `MeasureTheory.AnalyticSet`, but a search found no lemma that such sets are null measurable. There are two ways to avoid this. Upper bounds need nothing, because a measure in Mathlib is defined on all sets as an outer measure. Where a measurable event is needed, for conditioning or for a tower property, replace it by a Borel event: the constrained kernel $D^F$ is a limit of minima over finitely many nodes (Lemma 2.5(4)), and "there are two close paths that do not meet" can be replaced by a countable union over rational separations $\eta$ and over lists of nodes, as in Theorem 2.10. For Lemma 5.13 it suffices to have measurable events between which $\mathsf J_y$ lies, with thresholds $\vartheta H$ and $2\vartheta H$ for the slack.
6. **Conditioning.** Use `condDistrib` or `condExpKernel`; they exist because `Field` is a standard Borel space. The resampled field $\mathbf L'$ in Section 5.11 is best built on a product space: independent copies of the data in $I_y$ and outside, and a kernel for the conditional law given $\mathcal A_{I_y}(F)$. The statement to prove first is that the law of $\mathbf L'$ is that of $\mathbf L$ and that actions of paths in $F$ are unchanged, (2.17).
7. **Generators.** Define $\mathcal A_I(F)$ as `MeasurableSpace.comap` of the family of variables $\min_QD^F$ with values in `EReal`, indexed by rational boxes. Proposition 2.8 for unbounded sets is then an application of `IndepSets.indep` to the $\pi$-systems of finite-dimensional cylinders, after the limit (2.16).
8. **Total variation.** Formulate each comparison in Section 4 as a bound $|\int\varphi\,d\mu-\int\varphi\,d\mu'|\le\epsilon$ for all measurable $|\varphi|\le1$. Only the triangle inequality, products and images under measurable maps are needed.
9. **Formal series in Step 4.2.** Replace the relation $\simeq$ by a statement about finitely many derivatives at $0$: for each order $k$ and each $\kappa$, the difference is at most $C_{k,\kappa}h^\kappa$. Quantify over $k$ outside. No analytic functions are needed.
10. **Classical tools.** Mathlib has Hoeffding's inequality (`measure_sum_ge_le_of_iIndepFun` and Hoeffding's lemma) and Fekete's lemma for sequences (`Subadditive.tendsto_lim`). For Lemma 5.2 apply the latter to $\varphi(n)$, $n\in\mathbb N$, and interpolate by monotonicity of $\varphi$. The formula (K1) is needed only as an upper bound for three paths. The support theorem (K2) is needed only for $B$: every ball about a function in $E_0$ has positive probability. This also follows from Girsanov's formula for piecewise linear centers, together with positive probability of small balls about $0$ in $E$.
11. **Finite sums instead of $O(h^\infty)$.** The number of cells, sites and nodes is polynomial in $1/h$. Fix explicit exponents for these counts in the parameter structure, so that each union bound is one inequality between powers of $h$.
12. **Axioms.** At the end, check that the main theorem depends only on `propext`, `Classical.choice` and `Quot.sound`, and on no `sorry`. Check separately that the statement of `ExternalInputs` has not changed.

### 6.5 Points that need most care

* **Step 4.3.** The runs have random endpoints. The formal statement should be about a finite tree of deterministic candidates $(p,q)$ and an induction over the starting cell from right to left.
* **Proposition 2.8 for pastings.** It is applied to the layers of a pasting whose pieces come from different models. The lattice approximations of the pieces live on one product space, with a label in space and time for every coordinate. The structure `TubeApprox` has this form.
* **Lemma 5.10.** Regularity of $g_\pm$ is needed only on $\mathsf B^{\rm in}$. The proof of upper semicontinuity uses a path that attains the minimum and Lemma 2.5(3). It is the only place where small action near the end of a path matters.
* **Uniformity over marks.** All constants in Section 5 are chosen before the marks. In Lean the marks should be a variable bound after the constants in every statement.

---

## Appendix A. Status and provenance

**Origin.** This text was written by an AI system on the basis of three manuscripts and of earlier working notes. The three manuscripts were themselves produced with AI systems. The manuscript `lpp-general` carries the notice "AI-generated and unverified" and asks to be cited in that form; see the references. Section 4 adapts the argument of Section 15 of `lpp-general`. Section 5 adapts an exchange argument from working notes on pairs of passage times in first-passage percolation. The text has not been refereed. The inputs F1–F6 and L1–L2 were not checked again here. Their use is the main condition on the results. The formalization status in Section 6.1 is quoted from the repositories.

**What was checked.** The identities and exponents used in Sections 2–5 were tested numerically or by hand. Four identities, (0.7), the shear rule for corrections, the triangular shift (5.18) and the bound (5.21), were proved in Lean. The interfaces of Section 6.2 were elaborated in Lean. The proofs as such have been checked only by reading.

**Departures from the working notes.** These are points at which the argument above differs from the notes it is based on, because the notes were incomplete or wrong there.

1. *Positivity of $c_*$ in Lemma 5.2.* A short argument treated the increments $(\mathcal D_{0,j}B)(0)-(\mathcal D_{0,j-1}B)(0)$ as independent. They are not. Lemma 3.2 replaces it, and also supplies the exponent $\frac32$ for the fast tail of LPP limits.
2. *Slow tail for LPP.* The input (1.6) gives only the exponent $1$. The last step of Lemma 3.1 is therefore needed for LPP as well.
3. *Nondegeneracy.* It is derived from (F4) and Corollary 4.2, not from sharp constants, whose proof uses the identification of the limit.
4. *Tubes for LPP.* A penalty for long displacements alone does not control exits in the middle of a step. Lemma 2.7 treats them in the limit at a fixed mesh.
5. *Constants.* The constant in (2.2) is $32$, which leaves room between $c_1/4$ and $c_1/2$. The tube radius in (2.22) is $\eta/4$; radius $\eta/3$ does not give disjoint tubes. The level $K_1$ in (3.6) is at least $1$, as (3.1) requires.
6. *Lemma 5.10.* Continuity of $g_\pm$ is proved on $\mathsf B^{\rm in}$ only, with the unconstrained geodesic and the path compared over the same time interval.
7. *Lemma 5.7.* The bound is uniform over affine lines and over pastings, which are not invariant under shear as fields in several starting points. The proof uses the uniform modulus (5.3) and laws from one initial condition.
8. *Unbounded sets in Proposition 2.8.* They are needed in (5.34) and are reached by exhaustion with compact sets.
9. *The identity (5.13).* The sign of the term with $\mathsf h_\epsilon''$ has been corrected.
10. *Units in Theorem 2.1.* The logarithmic bound is in raw units; the factor $n^{-1/3}$ appears after rescaling.
11. *Shear and scaling for LPP.* They are used for one initial condition only, and are transferred from FPP by Corollary 4.2.
12. *Property 4.* It is proved by confinement to half-lines and spatial independence, without a choice among several geodesics.

---

## References

* J. van den Berg and H. Kesten, *Inequalities with applications to percolation and reliability*, J. Appl. Probab. 22 (1985), 556–569. (Context for Lemma 2.9; the elementary case needed here is proved in the text.)
* D. Dauvergne, J. Ortmann and B. Virág, *The directed landscape*, Acta Math. 229 (2022), 201–285. (Corollary 2 only.)
* D. Dauvergne and B. Virág, *The scaling limit of the longest increasing subsequence*, arXiv:2104.08210 (2021). (Corollary 2 only.)
* S. Karlin and J. McGregor, *Coincidence probabilities*, Pacific J. Math. 9 (1959), 1141–1164. (K1)
* N. N. Vakhania, *The topological support of Gaussian measure in Banach space*, Nagoya Math. J. 57 (1975), 59–63. (K2)
* `planar`: source manuscript on fluctuations and curvature for undirected planar FPP, with a Lean formalization in the repository `FPP-fluctuations`.
* `landscape`: source manuscript on the scaling limit of undirected planar FPP. Only Sections 7–9 are used, and no part of the identification.
* `lpp-general`: AI-generated text, unverified. *The directed landscape for last-passage percolation with general vertex weights.* Produced with AI agents run by A. Bou-Rabee, Z. Yang and L. Zhang. Version of 18 December 2026. <https://github.com/nitromannitol/KPZ-universality>. The inputs (L1) and (L2) come from its Sections 1–14, and Section 4 above adapts its Section 15.
