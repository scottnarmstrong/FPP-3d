# Track 308 (Round 24, `Opus 5.6-max` #2): Exponent rigidity for exact-scaling laws in $\mathcal C_{\rm black}$

## 0. Verdict

**The target is NOT proved.** I found no contradiction to a continuum of exact-scaling laws with varying exponent from (A1), (A2), (A3), (A4), (A6). I also did not exclude Case A heteroclinic cycles. $\kappa_-=\kappa_+$ in 3D stays open.

What came out instead:

| # | Result | Status |
|---|---|---|
| Prop. 1 | The mandate's "equivalently" is false. Even *at most two* exact-scaling laws (or none) is compatible with $\Sigma_{\rm erg}$ being a full interval, and a finite $\Sigma_{\rm erg}$ is compatible with $\kappa_-<\kappa_+$. | Proved (abstract dynamics) |
| Thm. 3 | **Sard-type theorem.** A family of exact-scaling laws of finite length can change its exponent only through a genuine Jordan block (a linear response $c\,t^{k}\log t$ with $c\ne0$), at almost every exponent. The alternative $c=0$ left open in `secants.tex` is impossible for one neutral direction, off a null set of exponents. | Proved, conditional on `secants.tex` |
| Thm. 4 | **Exact finite-size identity** for *any* two exact-scaling laws, near or far: switching $N$ slabs one at a time changes $\log\mathrm{Var}$ by exactly $2(k'-k)\log N$ in total. | Proved, unconditional |
| Thms. 5, 6 | **Foreign-slab law.** An isolated slab of law $E$ in a medium of law $D$ has no first-order effect beyond $O(h)$; the rest is a mixed second difference. On a finite cylinder this is an exact identity. | Proved, unconditional; also checked in exact arithmetic |
| Thm. 7 | **No pathwise deformation.** Two different exact-scaling laws in $\mathcal C_{\rm black}$ have no local coupling except the independent one, however close the laws are. All three decoys do have such couplings. | Corollary of `coincidence.tex`; for *different* exponents already Track 220 Thm 3.2 |
| Prop. 8 | In any functional setting where the doubling map is analytic, its linearisation is Fredholm and tail tests are bounded, a law with at most one neutral direction beyond the cost unit lies on no small continuum with varying exponent. | Proved, conditional on such a setting (none is known) and on `tails.tex` |
| §9 | A sign principle ("a foreign slab always lowers the energy") would have given a variational characterisation of fixed points. It is **false**, with an exact rational counterexample. | Proved |

**Net effect on Front 1.** Suppose a continuum exists. Then at almost every one of its exponents, its members have a Jordan block or at least two neutral directions beyond the cost unit. If the family has finite length, Jordan blocks occur at almost every exponent. In all cases no local coupling other than the independent one links two different members. This narrows the target but does not reach it.

**What is new and what is not.** For a *differentiable* arc the Jordan block was already known (Track 123 Thm 1, Track 220 Thm 3.4), and Track 196 Thm 4.3 already found that an arc violates none of the inequalities known then. New in Thm. 3 are that no differentiability is needed, that $c=0$ is excluded for one neutral direction, and that almost every exponent suffices. Thms. 4–6 are elementary; I did not find them in the earlier reports I searched, but I did not search exhaustively.

"Conditional on `X.tex`" means I took that note's inputs and stated results as given. I re-read the parts of `secants.tex`, `exit.tex`, `tails.tex` and `coincidence.tex` that I use, but did not re-audit the manuscripts behind them.

---

## 1. The target is three statements, not one

Let $\mathcal R$ be the compact limit set, $X_s=\Phi_{e^s}$ the zoom-out flow, $m_D(t)$ the mean axial excess with $m_D(1)=1$, and $f(D)=\log m_D(e)$, so that $\log m_D(e^n)=\sum_{i<n}f(X_iD)$. Write

- $\mathrm{Fix}\subset\mathcal R$ for the exact-scaling laws, with $m_D(t)=t^{\kappa(D)}$ for $D\in\mathrm{Fix}$;
- $\Sigma_{\rm fix}=\kappa(\mathrm{Fix})$;
- $\Sigma_{\rm erg}=\{\int f\,d\mu:\mu\text{ ergodic for }X_1\}$. Its minimum and maximum are $\kappa_-$ and $\kappa_+$, and $\Sigma_{\rm fix}\subset\Sigma_{\rm erg}$.

In Case B of Track 299, $\alpha(c)=\max\{\int f\,d\mu:\mu\text{ invariant on }K_c\}=c$ for every $c\in(\kappa_-,\kappa_+)$. The maximum is attained at an ergodic measure, so **Case B implies $\Sigma_{\rm erg}\supseteq[\kappa_-,\kappa_+]$**.

**Proposition 1.** For a compact metrisable space with a continuous, internally chain transitive flow and a continuous $f$, none of these implications holds:

1. $\mathrm{Fix}$ is finite $\Rightarrow$ $\Sigma_{\rm erg}$ has empty interior.
2. $\mathrm{Fix}=\varnothing$ $\Rightarrow$ Case B is impossible.
3. $\Sigma_{\rm erg}$ is finite $\Rightarrow$ $\kappa_-=\kappa_+$.

*Proof.*

1. Take a smooth bump $\chi$ supported in $(-1,1)$ with $\chi(0)=1$ and $\sum_i\chi(\cdot-i)\equiv1$. Let $\mathcal R$ be the set of functions $\theta(u)=\sum_ix_i\chi(u-i-r)$ with $x\in\{0,1\}^{\mathbb Z}$ and $r\in\mathbb R$, with the locally uniform topology and the translation flow. It is compact and has a dense forward orbit that returns near every point, so it is chain transitive. Its only fixed points are $\theta\equiv0$ and $\theta\equiv1$. Put $f(\theta)=k_0+(k_1-k_0)\int_0^1\theta$. Bernoulli($p$) sequences give ergodic averages $k_0+(k_1-k_0)p$ for all $p\in[0,1]$.
2. Take $\mathbb T^2\times[k_0,k_1]$ with a minimal linear flow on the torus, the identity on the interval, and $f=k$. There are no fixed points. The flow is chain transitive because small jumps may move $k$. Here $K_c=\{k\le c\}$ and $\alpha(c)=c$.
3. Take a circle with two semi-stable fixed points $a,b$, the flow running clockwise, and $f(a)\ne f(b)$. This is a heteroclinic cycle, and $\Sigma_{\rm erg}=\{f(a),f(b)\}$. $\square$

Example 1 is in **Case A**, although it has nothing to do with a cycle between a few fixed points. Changing the distant past of a sequence changes its small-scale exponent but hardly moves the law, so $K_c=\mathcal R$ for every $c\in(k_0,k_1)$. Excluding heteroclinic cycles is therefore less than excluding Case A.

Example 1 can be written into the decoys as they stand. Replace the clock $\theta_{ad}$ by a smooth interpolation of a generic 0–1 sequence. The hull is then the space in the proof. For Riesz the exponent of an ergodic clock with mean slope $\bar\gamma$ is $\kappa=\frac{2-\bar\gamma}{4+\bar\gamma}$, which fills an interval although only two members scale exactly.

So Front 1 needs three separate exclusions:

- **(R1)** no continuum of exact-scaling laws (this is the mandate);
- **(R2)** no continuum of recurrent laws that have a definite exponent but are *not* exact-scaling, for instance periodic or quasi-periodic ones (the rest of Case B);
- **(R3)** no approach to a recurrent law by laws with a uniformly smaller exponent (Case A: cycles, but also chaotic dynamics as in Example 1).

Even a complete proof that $\Sigma_{\rm fix}$ is a singleton would settle only (R1). Section 10 names one statement that would cover all three.

---

## 2. What two nearby exact-scaling laws force: a Sard-type theorem

### 2.1 Setting

I use the notation of `secants.tex`. $F^D_t(p,g,l)$ is the expected minimum over trips of duration $t$ with end prices $p,g$ and alternative $l$. $n(\cdot)$ is its weighted norm over durations at most one, and $d(A,B)=n(F^A-F^B)$. The axial test is $o$. $P_D$ is the derivative of $F^D$ under a change of cost unit, so $(P_D)_1(o)=1$. $\mathcal E_D$ is the finite-dimensional space of admissible solutions of the linearised composition equation. $\mathcal G_{\lambda,v}$ changes the cost unit by $e^\lambda$ and the duration by $e^v$.

For $D\in\mathrm{Fix}$ with exponent $k$, let $N_D$ be the space of real $u\in\mathcal E_D$ with $u_1(o)=0$ for which some real $c=c_D(u)$ satisfies
$$\mathcal G_{-k\log s,\;\log s}\,u\;=\;u+c\,(\log s)\,P_D\qquad(s>0). \tag{2.1}$$
Then $u_s(o)=c\,s^k\log s$. Here $N_D$ is a finite-dimensional linear space and $c_D$ is a linear functional on it. Call $D$ a **Jordan point** if $c_D\not\equiv0$.

**Lemma 2 (secants).** Let $A_j\ne B_j$ be exact-scaling laws, both converging to $D$. Along a subsequence $(F^{A_j}-F^{B_j})/d(A_j,B_j)\to u$ in $n$, with $n(u)=1$, $u\in N_D$ and
$$c_D(u)=\lim_j\frac{\kappa(A_j)-\kappa(B_j)}{d(A_j,B_j)}.$$

*Proof.* This is the proof of part 2 of the last theorem of `secants.tex`, which is written there for $B_j=D$. Put $a_j=d(A_j,B_j)$, $\delta_j=\kappa(A_j)-\kappa(B_j)$ and $u^j=(F^{A_j}-F^{B_j})/a_j$. Testing at duration $1/2$ gives $|\delta_j|\le Ca_j$. Exact scaling of *both* laws gives
$$\mathcal G_{-\kappa(B_j)\log s,\;\log s}\,u^j=u^j+\frac{(\mathcal G_{\delta_j\log s,\,0}-1)F^{A_j}}{a_j}.$$
At duration one the right side is bounded by $1+C|\log s|\,e^{C|\delta_j\log s|}$. Undoing the change of units gives $s^{-\varepsilon}|u^j_s|_m\le C(1+|\log s|)s^{\zeta/2}$ for $s\le1$ and large $j$. So no norm escapes to short durations. The passage lemma, stated in `secants.tex` for arbitrary pairs, gives a limit $u\in\mathcal E_D$ with $n(u)=1$ and $u_1(o)=0$. The limit of the display is (2.1). $\square$

### 2.2 The theorem

**Theorem 3.** Assume the inputs of `secants.tex`. Hausdorff measure is taken for the metric $d$.

- **(a)** If $Z\subset\mathrm{Fix}$ contains no Jordan point and has $\sigma$-finite one-dimensional Hausdorff measure, then $\kappa(Z)$ is Lebesgue-null.
- **(b)** If $\dim N_D\le1$, then near $D$ the set $\mathrm{Fix}$ is bi-Lipschitz equivalent to a compact subset of $\mathbb R$. Hence the exponents of all non-Jordan $D$ with $\dim N_D\le1$ form a null set.
- **(c)** If $\mathcal R=\mathrm{Fix}$ and $\kappa_-<\kappa_+$, then for almost every $k\in[\kappa_-,\kappa_+]$ every member with exponent $k$ is a Jordan point or has $\dim N_D\ge2$.
- **(d)** On a curve of finite $d$-length in $\mathrm{Fix}$ along which $\kappa$ is not constant, there are Jordan points at almost every exponent between its extreme values. Neither the curve nor $\kappa$ is assumed differentiable.

*Proof of (a).* Let $D\in Z$. Lemma 2 with $B_j=D$ shows that $|\kappa(A)-\kappa(D)|/d(A,D)\to0$ as $A\to D$ in $\mathrm{Fix}$. Otherwise some limit $u\in N_D$ would have $c_D(u)\ne0$.

We may take $\mathcal H^1(Z)<\infty$. Fix $\epsilon>0$ and let $Z_i$ be the set of $D\in Z$ with $|\kappa(A)-\kappa(D)|\le\epsilon\,d(A,D)$ whenever $A\in\mathrm{Fix}$ and $d(A,D)\le1/i$. These sets increase to $Z$. Cover $Z_i$ by sets $U_l$ of diameter at most $1/i$ with $\sum_l\mathrm{diam}\,U_l\le\mathcal H^1(Z)+1$. Two points of $Z_i\cap U_l$ have exponents within $\epsilon\,\mathrm{diam}\,U_l$. So the outer measure of $\kappa(Z_i)$ is at most $\epsilon(\mathcal H^1(Z)+1)$. Outer measure is continuous along increasing sequences. Let $i\to\infty$, then $\epsilon\to0$.

*Proof of (b).* If $N_D=0$, Lemma 2 shows that $D$ is isolated in $\mathrm{Fix}$. Otherwise $N_D=\mathbb Ru_D$. Choose a compact test at which $u_D\ne0$, and let $\varphi$ be evaluation at it. Then $|\varphi(F^A-F^B)|\le C\,d(A,B)$. If the reverse inequality failed on every neighbourhood of $D$, there would be $A_j\ne B_j\to D$ with $|\varphi(F^{A_j}-F^{B_j})|\le d(A_j,B_j)/j$. The limit $u$ from Lemma 2 would satisfy $n(u)=1$, $u\in\mathbb Ru_D$ and $\varphi(u)=0$, which is impossible. So $\varphi$ is bi-Lipschitz on $\mathrm{Fix}$ near $D$. In particular this part of $\mathrm{Fix}$ has finite $\mathcal H^1$. Countably many such neighbourhoods cover the set in question, and (a) applies in each.

*Proof of (c) and (d).* $\mathcal R$ is connected and contains laws with both extreme exponents, so $\kappa(\mathrm{Fix})=[\kappa_-,\kappa_+]$. Remove the null set from (b). For (d), apply (a) to the curve minus its Jordan points. $\square$

### 2.3 What this changes

- **The case $c=0$ is gone for one neutral direction.** The last theorem of `secants.tex` allows its constant $c$ to vanish. Theorem 3 shows that this cannot be the mechanism at more than a null set of exponents, unless a second neutral direction is present.
- **Almost every exponent is enough.** To refute $\kappa_-<\kappa_+$ when $\mathcal R=\mathrm{Fix}$, one may discard any null set of exponents first, for instance accidental resonances such as $jk=1-k$ with integer $j$ ($k=\frac13,\frac14,\frac15$). This does **not** remove every logarithm. The one found in Track 159 (§8.3) for the second-cumulant channel comes from $2\kappa+\xi(2-3\alpha)=1$ with $\xi=\frac{1+\kappa}2$ and $\alpha=\frac{2\kappa}{1+\kappa}$. Since $\xi\alpha=\kappa$, this holds for *every* $\kappa$. That logarithm has to be cancelled; it cannot be avoided by genericity.
- **A Jordan point is a log-enhanced slab response.** With $h=1/N$, (2.1) gives $u_h=h^k[u_1-c\log N\,(P_D)_1]$ in rescaled prices. Telescoping the linear equation over $N$ slabs then gives
$$\sum_{j=1}^{N}\mathbb E_D\big[h^k\,u_1(\text{environment of slab }j)\big]=u_1+c\,(\log N)\,(P_D)_1. \tag{2.2}$$
This is the criterion of Track 123. Theorem 3 says it only has to be checked at almost every exponent, and that no smooth family is needed to arrive at it.

**Remark (families without Jordan points; not verified).** Suppose in addition $|\kappa(A)-\kappa(D)|\le C_D\,d(A,D)^2$ near each non-Jordan $D$. This is what a left null functional $\ell$ of the linearisation with $\ell(P_D)=1$ would give, combined with the quadratic remainder of `products.tex`. The covering argument of (a) then shows that a non-Jordan family with a non-null set of exponents has *positive two-dimensional* Hausdorff measure. I did not check that the norm $d_{\gamma,r}$ of `products.tex` is compatible with the spectral theory needed here, so I do not count this as a result.

---

## 3. Exact finite-size identity for arbitrary pairs

Section 2 concerns close pairs. The next statement has no closeness, smoothness or compactness hypothesis.

Let $D,E$ be exact-scaling laws with exponents $k,k'$, each normalised to standard deviation one on a unit slab. For a word $w\in\{D,E\}^N$ let $V(w)$ be the variance of the axial cost through $N$ independent unit slabs, the $i$-th one having law $w_i$.

**Theorem 4.**

- **(a)** Switch the slabs from $D$ to $E$ one at a time in any order, giving words $D^N=w_0,w_1,\dots,w_N=E^N$. Then
$$\sum_{i=1}^{N}\log\frac{V(w_i)}{V(w_{i-1})}=2(k'-k)\log N. \tag{3.1}$$
- **(b)** Let $M_p=(1-p)D+pE$ be the i.i.d. mixture of slab laws. For each $N$ there is $p_N\in(0,1)$ with $\frac{d}{dp}\log\mathrm{Var}(M_p^{\odot N})\big|_{p_N}=2(k'-k)\log N$. Moreover, for every $G$ with finite expectations,
$$\mathbb E_{E^N}G-\mathbb E_{D^N}G=\int_0^1\sum_{j=1}^N\Big(\mathbb E\big[G\mid\text{slab }j\text{ is }E\big]-\mathbb E\big[G\mid\text{slab }j\text{ is }D\big]\Big)_{M_p}dp .$$

*Proof.* $V(D^N)=N^{2k}$ and $V(E^N)=N^{2k'}$, and the sum in (a) telescopes. In (b), the expectation under $M_p^{\odot N}$ is a polynomial in $p$ because composition is linear in the law of each slab. Differentiate, and use the mean value theorem for $\log\mathrm{Var}$, which is finite because $\mathrm{Var}(M_p^{\odot N})\ge(1-p)^N\,\mathrm{Var}(D^{\odot N})>0$ for $p<1$, and similarly near $p=1$. $\square$

So **every** exponent gap, however small and for laws however far apart, forces the average single-slab response of $\log\mathrm{Var}$ to be $2(k'-k)\frac{\log N}{N}$ at every $N$. The following criterion is therefore equivalent to exponent rigidity on a class of exact-scaling laws:
$$\text{for each pair, along some }N\to\infty,\text{ the average switch response in (3.1) is }o\big(\tfrac{\log N}{N}\big). \tag{$\star$}$$

Two cautions:

- ($\star$) is an equivalent form of the target, not a reduction to something easier. For $k=k'$ the sum is exactly zero.
- Use (a), not (b), when (A3) matters. In (a) the switched medium still has independent layers, and each layer satisfies (A3), (A4), (A6). In (b) a slab's label is shared by all sites, which breaks (A3) and adds label fluctuations of order $\sqrt N$ whenever the two slab types cost different amounts.

---

## 4. A foreign slab in a pure medium

### 4.1 Continuum version

Let $D,E$ be any two members of $\mathcal R$; exact scaling is not needed. Put $I=[1,2]$, let $\odot$ be min-plus composition of independent slabs, and let
$$M_{DE}(s,u)=\mathbb E\min_z\big(D_{0,s}(0,z)+E_{0,u}(z,0)\big),\qquad g=M_{DE}-M_{DD}.$$
For slab laws $A,V,C$ let $T_h(A,V,C)=\int_{I^2}\mathbb E\,[A_s\odot V_h\odot C_u](0,0)\,ds\,du$, extended linearly to signed laws. Write $v=E-D$, used at whatever duration the slot requires.

**Theorem 5.** For $0<h\le1$,
$$\big|\,T_h(D,v,D)+T_h(D,v,v)\,\big|\;\le\;4h\sup_{[1,3]^2}|g|. \tag{4.1}$$

*Proof.* Merging neighbouring slabs of the same law gives
$$T_h(D,v,E)=\int_{I^2}\big[M_{DE}(s,u+h)-M_{DE}(s+h,u)\big]\,ds\,du .$$
Since $M_{DD}(s,u)=m_D(s+u)$, the same expression for $M_{DD}$ vanishes, so $M_{DE}$ may be replaced by $g$. Shifting the integration variable leaves four boundary strips of area $h$. So $|T_h(D,v,E)|\le4h\sup|g|$. Finally $T_h(D,v,E)=T_h(D,v,D)+T_h(D,v,v)$. $\square$

In words: *replacing one thin slab of a pure $D$ medium by an $E$ slab has the effect $-T_h(D,v,v)$, a second-order quantity in $E-D$, up to $O(h)$ times the distance of the laws.*

When $E$ is rougher than $D$ below a scale $h_*$, Track 299 Thm 3(2) bounds $T_h(D,v,D)$ from above. With (4.1) this gives the size and sign of the second-order term for $h\ll h_*$:
$$T_h(D,v,v)\ge c\,q_E(h)\,(\log K(h))^{1/\beta}-Ch .$$
Here $\beta$ is the exponent of the fast-crossing bound, and $K(h)\to\infty$ is the number of independent $E$-cells in a region where $D$ varies by at most $q_E(h)$.

### 4.2 Exact version on a cylinder

On a torus with finitely many sites, let $A$ and $V$ be two slab laws with finite means for which the profile chains modulo constants converge to equilibrium. This holds for instance if one slab can, with positive probability, make a single site win against all others. Let $\mu(A),\mu(V)$ be the energies per slab of the pure media. Let $\ell_{B|C}(V)$ be the mean cost of inserting one $V$ slab between an infinite past of $B$ slabs and an infinite future of $C$ slabs.

**Theorem 6.** In the hybrid medium each species has exactly its own pure energy:
$$\ell_{A|V}(A)=\mu(A),\qquad \ell_{A|V}(V)=\mu(V). \tag{4.2}$$
Hence the insertion gap $\Gamma(A;V):=\mu(V)-\ell_{A|A}(V)$ is a mixed second difference,
$$\Gamma(A;V)=\big[\ell_{A|V}(V)-\ell_{A|V}(A)\big]-\big[\ell_{A|A}(V)-\ell_{A|A}(A)\big],$$
and it equals $e(1)-e(0)-e'(0)$, where $e(p)$ is the energy per slab of the i.i.d. mixture with density $p$ of $V$.

*Proof.* Let $\phi(s,u)$ be the mean minimum through $s$ slabs of law $A$ followed by $u$ slabs of law $V$. Write each side as a height plus a profile modulo constants. The profile laws converge, so $\phi(s+1,u)-\phi(s,u)\to\mu(A)$ and $\phi(s,u+1)-\phi(s,u)\to\mu(V)$ as $s,u\to\infty$. Slabs are independent, so adding an $A$ slab to the past or a $V$ slab to the future is the same in law as inserting it at the junction. That is (4.2). The formula for $\Gamma$ follows from (4.2) and $\ell_{A|A}(A)=\mu(A)$. Finally $e'(0)=\ell_{A|A}(V)-\ell_{A|A}(A)$. $\square$

### 4.3 What it does and does not give

(4.1) holds for any pair in $\mathcal R$. That includes the exact-scaling laws of a continuum, a heteroclinic orbit and its end points, and all three decoys. It is a clean book-keeping rule for comparing two nearby laws, but by itself it carries no information about whether nearby laws exist.

It would become a real constraint if $T_h(D,v,v)$ or $\Gamma$ had a sign for structural reasons. They do not; see §9.

---

## 5. A continuum could not be realised pathwise

All known continua (the decoys) come with a *tape*. One noise, or one set of weights, drives every member of the family, and a small change of the parameter changes the output a little, realisation by realisation. In $\mathcal C_{\rm black}$ this is impossible.

Call a coupling of $D$ and $E$ **local** if the pair has stationary independent time layers, is invariant under common changes of moving frame, and is jointly independent over separated tubes.

**Theorem 7** (consequence of the corollary in `coincidence.tex`, conditional on its inputs). If $D\ne E$ are exact-scaling laws, their only local coupling is the product. Consequently, for a continuum $\theta\mapsto D_\theta$ of distinct laws and $\rho(\pi)=\mathbb E_\pi\min(1,|D_{0,1}(0,0)-E_{0,1}(0,0)|)$,
$$\liminf_{\theta'\to\theta}\ \inf_{\pi\ \text{local}}\rho(\pi)=\mathbb E\min(1,|Z-Z'|)>0,$$
where $Z,Z'$ are independent copies of $D_{0,1}(0,0)$ under $D_\theta$.

For laws with different exponents, Track 220 Thm 3.2 already gives this from independent time layers alone, through Track 192 Thm 26, and Track 219 Thm 2.2 writes down the couplings of the Riesz and Pareto decoys. `coincidence.tex` adds the case of different laws with the *same* exponent.

*Proof.* The corollary says that a local coupling of two exact-scaling laws that is not the product forces the laws to be equal. So the infimum is over the product alone, and the product is weakly continuous in $\theta'$. $\square$

So the members of a continuum would be arbitrarily close *in law* and never close *under any local coupling*. This is the one conclusion in the report that is false for every decoy, and it fails for each exactly at its missing pillar:

| Decoy | Natural coupling of $\theta$ and $\theta'$ | Condition or input that fails |
|---|---|---|
| `Adiabatic-Riesz` | same white noise, two convolution kernels | independence of separated tubes (A3) |
| `Adiabatic-Pareto` | same points, weights matched by quantiles | stretched-exponential corrections (A6) |
| `Adiabatic-q-Shape` | same weights, two kinetic costs | invariance under common moving frames (A4) |

(The decoys are taken at the level of rigour at which they were defined in Track 280.)

This is not a contradiction. Weak convergence $D_{\theta'}\to D_\theta$ does not produce a local coupling. It does mean that **the decoys are not models of what a continuum in $\mathcal C_{\rm black}$ would look like**. They show which hypotheses are needed, but their mechanism is unavailable. Any argument that couples two nearby fixed points locally can only be about the product coupling.

---

## 6. Too much smoothness also kills a continuum

**Proposition 8.** Let $D\in\mathrm{Fix}$ have exponent $k$. Suppose there is a Banach space $\mathcal B$ of signed slab laws, containing the exact-scaling laws of $\mathcal R$ near $D$, such that

1. $(\kappa,\mu)\mapsto S_\kappa(\mu\odot\mu)$ is real-analytic near $(k,D)$, where $S_\kappa$ is the change of units for one doubling;
2. its $\mu$-derivative at $(k,D)$ minus the identity is Fredholm;
3. the tail tests $\mu\mapsto\mathbb E_\mu(-x-Z_1)_+$ are bounded on $\mathcal B$ uniformly in $x\ge x_0$;
4. with the cost unit fixed, the linearised equation $(L_D-1)u\in\mathbb R P_D$ has at most a one-dimensional solution space in $\mathcal B$.

Then no connected set of exact-scaling laws of $\mathcal R$ that contains $D$ and lies in a small $\mathcal B$-neighbourhood of $D$ has a non-constant exponent.

*Proof.* The solution space in (4) is the kernel of the derivative of $(\kappa,\mu)\mapsto S_\kappa(\mu\odot\mu)-\mu$ with the cost unit fixed. By the analytic Lyapunov–Schmidt reduction, the solutions near $(k,D)$ are $(\kappa(a),\mu(a))$ with analytic $\kappa(\cdot),\mu(\cdot)$, where $a$ runs over the zeros of an analytic map $R$ on an interval. A connected set of solutions with at least two exponents contains the image of a whole interval of $a$. Every $\mu(a)$ on that interval is then a genuine exact-scaling law, and $\kappa(a)$ is not constant there. By (3), on a compact subinterval the tail tests are analytic in $a$ with a uniform radius of convergence and a uniform bound, so the quantity $B_N$ of `tails.tex` stays bounded. The corollary there gives $B_N\ge c\log N$ for a curve of exact-scaling laws with continuous non-constant exponent. This is a contradiction. $\square$

Condition (4) is needed for this proof. With more neutral directions the solution set is a higher-dimensional analytic set, but only some of its points need be probability laws. An analytic arc through the solution set then need not consist of laws, and `tails.tex` does not apply to it.

I do not know a space with (1)–(3). The capped-minima norms do not give (1): $S_\kappa$ acts by spatial dilation, so each $\kappa$-derivative costs one derivative of the law. The thresholds recorded in `tails.tex` and `rescaling.tex`, namely $n!\,(c\log n)^n$ at unit duration and $(n!)^2$ at short durations, are the trace of this loss.

Theorem 3 and `tails.tex` bracket the regularity of a possible continuum. A family of finite length needs Jordan points at almost every exponent, and an analytic curve is impossible. Nothing I have excludes the range in between, for example a smooth non-analytic arc made of Jordan points.

---

## 7. Audit against the three decoys

**Each decoy continuum is made of Jordan points, for one common reason.** Its tape is a homogeneous object that the flow does not renormalise. Differentiating a homogeneous object in its degree multiplies it by the logarithm of the scale variable, and a change of scale then turns the logarithm into an added constant.

| Decoy | Tape | Neutral direction $u$ | Effect of zooming out by $e^s$ | $\kappa(\theta)$ |
|---|---|---|---|---|
| `Adiabatic-Riesz` | covariance $\lvert x\rvert^{-\gamma}$ | $-\lvert x\rvert^{-\gamma}\log\lvert x\rvert$ | adds $-\frac{1+\kappa}{2}s$ times the amplitude mode | $\frac{2-\gamma}{4+\gamma}$ |
| `Adiabatic-Pareto` | intensity $M^{-1-\alpha}$ | $-M^{-1-\alpha}\log M$ | adds $-\kappa s$ times the amplitude mode | $\frac{2}{\alpha-1}$ (2+1D) |
| `Adiabatic-q-Shape` | kinetic cost $\lvert v\rvert^{q}$ | $\lvert v\rvert^{q}\log\lvert v\rvert$ | adds $-\frac{1-\kappa}{q}s$ times the kinetic amplitude | $\frac{q-1}{2q-1}$ (1+1D) |

The definition of the solution space in `secants.tex` rejects each of these directions, as it should. The Riesz direction correlates distant regions, which violates locality (A3). The Pareto direction needs power tails (A6). The q-Shape direction breaks the moving-frame symmetry (A4). What is missing is a proof that *nothing else* is left.

How each result of this report fares:

| Result | Holds for the decoys? | Comment |
|---|---|---|
| Prop. 1 | yes | realised by decoys with a generic 0–1 clock |
| Thm. 3 | consistent | the decoys are the surviving alternative, Jordan points with $c\ne0$ |
| Thm. 4 | yes, exactly | the log-enhanced response is really there; see the last two rows of the second table in §8 |
| Thms. 5, 6 | yes, exactly | pure book-keeping |
| Thm. 7 | **fails for each, at its missing pillar** | the only step here that passes the decoy test |
| Prop. 8 | its hypotheses should fail | by the argument of `tails.tex` one expects no uniform analyticity of the tail tests; I did not check this decoy by decoy |

So the only conclusion that separates $\mathcal C_{\rm black}$ from the decoys (Thm. 7) is not a contradiction. The conclusions about exponents (Thms. 3, 4) do not separate them: Thm. 3 uses the pillars only as inputs for compactness, and Thm. 4 does not use them at all. **This is why the target is not reached.**

---

## 8. Numerical checks

Single core, `nice -n 19`, no threads. Scripts are in `round24/track308/`. Brackets give one standard error in the last digits.

**(i) Exact arithmetic** (`exact_checks.py`, `cylinder_sign.py`, `cylinder_exact.py`). The mixture formula of Thm. 4(b) and the telescoping of (3.1) hold exactly on a 3-site example (the check is for the second moment). The hybrid identity (4.2) holds exactly in rational arithmetic for four pairs of laws. It holds to $3\cdot10^{-15}$ for thousands of random pairs on a 3-site cylinder.

**(ii) Insertion gap** (`insertion.c`). Parabolic FPP on a cylinder of 256 sites in 1+1D and $32^2$ sites in 2+1D. The background $A$ is standard Gaussian noise. "Hybrid defects" are $\ell_{A|V}(V)-\mu(V)$ and $\ell_{A|V}(A)-\mu(A)$, which Thm. 6 says are zero.

| Slab $V$ | $\Gamma(A;V)$, 1+1D | hybrid defects | $\Gamma(A;V)$, 2+1D | hybrid defects |
|---|---|---|---|---|
| Gauss, sd 0.5 | 0.0406(2) | −0.0004(3), −0.0004(5) | 0.0559(9) | −0.0002(7), 0.0007(13) |
| Gauss, sd 0.7 | 0.0142(3) | 0.0003(4), 0.0005(5) | 0.0205(10) | 0.0011(9), 0.0022(11) |
| Gauss, sd 0.85 | 0.0039(3) | −0.0001(4), −0.0001(5) | 0.0059(11) | −0.0010(11), −0.0010(12) |
| Gauss, sd 1.15 | 0.0037(5) | −0.0002(5), −0.0003(5) | 0.0065(13) | 0.0005(14), 0.0011(12) |
| Gauss, sd 1.3 | 0.0124(5) | −0.0003(5), −0.0006(4) | 0.0192(14) | 0.0011(12), 0.0013(11) |
| Gauss, sd 2 | 0.1168(8) | −0.0003(9), −0.0002(5) | 0.1668(19) | −0.0020(19), 0.0005(11) |
| Exp − 1 | 0.0443(3) | 0.0000(2), −0.0002(4) | 0.0932(7) | 0.0008(5), 0.0005(12) |
| 1 − Exp | 0.0782(8) | −0.0016(8), −0.0005(4) | 0.368(3) | −0.0021(30), −0.0010(16) |
| Uniform | 0.0045(4) | −0.0004(4), −0.0004(4) | 0.0339(9) | −0.0002(8), 0.0002(10) |

The hybrid defects vanish within about two standard errors. The gap vanishes quadratically at $V=A$, with $\Gamma/(\text{sd}-1)^2\approx0.16$ in 1+1D and $0.2$–$0.3$ in 2+1D near sd 1.

**(iii) Response of $\log\mathrm{sd}$ to foreign slabs** (`charge.c`). Every fourth slab is replaced, and $R_N=\log\mathrm{sd}_N(\text{pattern})-\log\mathrm{sd}_N(\text{pure})$ is measured from a flat start. The systems have 65536 sites in 1+1D and $512^2$ sites in 2+1D, with 40 runs each. Power-law weights have $\mathbb P(\omega<-s)=s^{-\alpha}$ with $\alpha=3.5$ (1+1D) and $5.5$ (2+1D). Long-range noise is a dyadic multiscale Gaussian field with covariance of order $\lvert x\rvert^{-\gamma}$, $\gamma=0.1$ (1+1D) and $0.2$ (2+1D). A marginal slab would give growth proportional to $\log N$.

| Foreign slab | 1+1D: $R_{64}$, $R_{512}$, $R_{4096}$ | slope in $\log N$, $N\ge256$ | 2+1D: $R_{32}$, $R_{128}$, $R_{512}$ | slope, $N\ge128$ |
|---|---|---|---|---|
| Gauss, sd 2 | 0.252, 0.259, 0.261 | 0.003(3) | 0.217, 0.242, 0.244 | 0.009(10) |
| Exp − 1 | −0.087, −0.101, −0.100 | 0.001(3) | −0.073, −0.087, −0.086 | 0.003(9) |
| 1 − Exp | 0.263, 0.289, 0.295 | 0.006(3) | 0.422, 0.491, 0.491 | 0.004(11) |
| Uniform | −0.040, −0.051, −0.056 | 0.000(3) | −0.055, −0.054, −0.060 | −0.002(9) |
| Rare wells | 0.154, 0.164, 0.157 | 0.000(3) | 0.123, 0.125, 0.097 | −0.014(9) |
| **Power-law weights** (drops A6) | 0.528, 0.854, 1.101 | **0.132(7)** | 0.091, 0.242, 0.363 | **0.091(16)** |
| **Long-range noise** (drops A3) | 0.230, 0.376, 0.488 | **0.067(5)** | 0.244, 0.351, 0.448 | **0.070(12)** |

Slabs with independent sites and light tails saturate. Slabs that violate a pillar keep growing. (The pure exponent gaps are 0.167 and 0.130 in 1+1D, and about 0.20 and 0.19 in 2+1D; the measured slopes are still below them.) The q-Shape decoy was not simulated, because on a lattice the small-velocity singularity is rounded off.

This is weak evidence *against* a marginal direction among five ordinary slab laws. It proves nothing. A logarithmic slope below about $0.01$ in 1+1D or $0.03$ in 2+1D (three standard errors) would not have been seen, and slower crossovers at larger $N$ are not excluded.

---

## 9. Doors closed on the way

1. **"A foreign slab always lowers the energy" is false as a general principle.** I hoped for $\Gamma(A;V)\ge0$ for structural reasons. By Thm. 6 this would be a Gibbs-type variational characterisation of $D$ among all slab laws, and a second-order sign in (4.1). For *two* exchangeable sites it is true and is an energy distance:
$$\mathbb E\min(X+X')+\mathbb E\min(Y+Y')-2\,\mathbb E\min(X+Y)=\tfrac12\big(2\,\mathbb E|\xi-\eta|-\mathbb E|\xi-\xi'|-\mathbb E|\eta-\eta'|\big)\ge0,$$
where $\xi,\eta$ are the differences of the two site values of $X,Y$. It fails beyond that:
   - for three exchangeable sites the left side can equal $-\frac16$ (one law opens one random site or all three, with probability $\frac12$ each; the other opens a random pair; a closed site costs 1);
   - for i.i.d. sites it fails for many pairs of laws once there are at least three sites;
   - for the stationary chain on a 3-site cylinder with hop cost 1 and i.i.d. noise on $\{0,1,2,3\}$ with laws $(0,\frac9{10},0,\frac1{10})$ and $(\frac15,0,\frac7{10},\frac1{10})$, exact arithmetic gives $\Gamma=-0.00388$.

   The positive signs in table (ii) are therefore a property of those laws, not a theorem.
2. **Gluing half-spaces has no sign either.** Let each side offer a free tunnel along a time interval of length one, and cap the total cost. With intervals $[0,1]$, $[0.9,1.9]$, $[1.8,2.8]$, total time 3 and cap $1.1$, the quadratic form of the glued cost equals $-\frac15$ at $(1,-2,1)$ and $+\frac15$ at $(1,0,-1)$. So no reflection-positivity argument is available in the spatial direction.
3. **($\star$) is the target in other words.** With $h=1/N$, bounding each switch by its size gives $N\cdot h^{k}=N^{1-k}$ against the needed $o(\log N)$. The missing cancellation is the log-free slab bound of Tracks 121–150. In 2+1D that bound is available only under two inputs that those reports leave open, `(DETILT-MIX-TV-CEN)` (Wall A) and `PALM-FR(1)` (Wall B). (The original single-slope `(DETILT-TV)` was shown in Track 110 to be unattainable at the required rate.) Nothing here proves either input.
4. **Case A gets nothing from comparing pairs.** (4.1) holds along heteroclinic orbits as well, so it cannot tell a cycle from a fixed point. This agrees with the pair-level no-go of Track 280.

---

## 10. What is left, stated exactly

**(S1) One fixed point, everything at once.** By Theorem 1 of `exit.tex`: if some $D\in\mathrm{Fix}$ has *no* admissible solution outside the cost-unit direction with $0\le\mathrm{Re}\,\lambda\le1-k-c$, then $\mathcal R=\{D\}$ (as seen by the priced tests) and $\kappa_-=\kappa_+$. This covers (R1), (R2) and (R3), hence also Case A. It needs $\mathrm{Fix}\ne\varnothing$. If $\mathrm{Fix}=\varnothing$, the second theorem of `exit.tex` is the substitute.

**(S2) Continuum of fixed points only.** By Theorem 3: if, for almost every $k$, exact-scaling laws with exponent $k$ are not Jordan points and have $\dim N_D\le1$, then $\mathcal R=\mathrm{Fix}$ with $\kappa_-<\kappa_+$ is impossible. The Jordan part is the log-free bound for (2.2), needed only for almost every exponent and only at first order in the perturbation.

**Recommendation.** Aim at (S1) rather than at the mandate of this track. Both are statements about the same finite-dimensional space $\mathcal E_D$. (S2) is weaker in two ways: it may ignore null sets of exponents and does not have to exclude unstable directions. But it leaves (R2) and (R3) untouched, and Proposition 1 shows that this gap is real.

**A concrete next test.** The Jordan part of (S2) makes sense in 1+1D without planarity and without using the known exponent. It says that a unit perturbation of one slab, in any direction allowed by locality, moving frames and light tails, changes the mean over $N$ slabs by $O(1/N)$ in rescaled units, without a logarithm. A proof there that avoids integrability would be the first real step towards this target. I do not have one.

**Not checked.** The manuscript inputs behind `secants.tex`, `exit.tex`, `coincidence.tex` and `tails.tex`; the remark on families without Jordan points at the end of §2; and continuum limits of the decoys beyond the level at which Track 280 defined them.
