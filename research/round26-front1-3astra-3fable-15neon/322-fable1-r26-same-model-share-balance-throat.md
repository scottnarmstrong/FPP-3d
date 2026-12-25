# Track 322 (Round 26 · Fable #1): Same-Model Comparison and Share Balance

**Path-space stationarity, the scale filtration, and the octave identity: what the exact symmetries of the homogeneous model give, and where they stop short of `(O1)`.**

---

## 0. Verdict

**$\kappa_-=\kappa_+$ is not proved.** None of Targets 1–3 is proved. I did not obtain a same-model comparison with loss $M^{o(1)}$ in any regime, and I did not find a one-sided bound on $J(m,M)$ of `Track 310 Prop 5`.

The brief asks for a cancellation that holds in the homogeneous finite-range Gaussian model but fails on the graph of `Track 310 Thm 3`, for `Osc-Riesz` and for `Osc-Pareto`. I looked for it among exact consequences of spatial translation, Gaussian interpolation and scale. The outcome is three exact structures, each proved below, and a classification of where each one holds.

| # | Result | Status | Fails on Thm 3 graph | Fails for Osc-Riesz | Fails for Osc-Pareto |
|---|---|---|---|---|---|
| **Theorem 1** (§2) | Path-space stationarity. Slab-wise shifts make $\phi\mapsto T[\tau_\phi A]$ a stationary field on path space. A deterministic time-dependent force $f$ changes the joint law of passage time and geodesic only by the free elastic response: $(T^f,z^{\ast,f})\overset d=(T-\tfrac12\langle f,L^{-1}f\rangle,\ z^\ast+L^{-1}f)$. | Proved, any i.i.d.-slab stationary law | yes | **no** | **no** |
| Cor. 1.1 | A random linear-in-space potential decouples exactly: it adds an independent explicit quadratic form. Its first-order variance share is zero. | Proved | yes | no | no |
| Cor. 1.2–1.3 | Finite-force identities ($\mathrm{Var}(D_h)=2\mathrm{Cov}(T,D_h)$, $\mathbb E[z^\ast\mid T]=0$) and tail transfer $\mathbb P(\langle h,z^\ast\rangle\ge\sqrt{2s\langle h,L^{-1}h\rangle})\le\mathbb P(\lvert T-\mathbb ET\rvert\ge s/2)$, valid on every $D\in\mathcal R$. | Proved | yes | no | no |
| **Theorem 2** (§3) | Scale filtration. Under the equal-variance property, building the noise up in any order makes $T$ a supermartingale whose martingale part is exactly a Brownian motion in the clock $q$; $\mathrm{Var}(T)=q-2\mathbb E\int(X-\mathbb EX)\,dA$; Clark–Ocone formula by scale. | Proved, finite path families | **no** | no | yes |
| **Proposition 3** (§4) | Octave identity. For $d_\perp=2$ the time-$t$ model with spectrum $\hat{\mathcal C}$ is the time-one model with spectrum $\hat{\mathcal C}(k/\sqrt t)$. If $\hat{\mathcal C}$ is radially nonincreasing, the laws of $D_{0,t}(0,0)$, $t>0$, are the marginals of one scale supermartingale with clock $\mathcal C(0)\,t$. | Proved at the level of rigour of `Track 310 Prop 5` | yes | yes | yes |

**Answer to the mandate.** Proposition 3 is the only exact structure I found that fails in all three decoys. It is an identity between laws, equivalent to the scaling step of `Track 310 Prop 5(1)`, and by itself gives no estimate. It reduces `(O1)` to a statement about one explicit semimartingale (§4.2), and it locates the mechanism of `Osc-Riesz` exactly: there the octave dynamics is not autonomous. Theorem 1 holds verbatim for `Osc-Riesz` and for heavy-tailed i.i.d. slabs, and Theorem 2 holds verbatim on the graphs of `Track 310 Thm 3`. So no consequence of Theorem 1 alone, or of Theorem 2 alone, can prove `(O1)`. I could not extract a comparison from the three together (§6, §8).

**What is missing** is stated in §8: a stability statement for an autonomous dynamics, namely that the growth of $\log\mathrm{Var}(X_t)$ over a factor $M$ of scale does not depend on the starting scale up to $o(\log M)$. Every identity here is a statement inside one law at one scale, and such statements are compatible with a slowly drifting exponent (`Track 293 Thm 7`).

**Rigour.** Theorem 1 and its corollaries are proved for discrete-time slab models with arbitrary laws, and for sheets of $\mathcal R$ with finitely many intermediate times. Theorem 2 is proved for finite path families. Proposition 3 is for the continuum white-in-time model of `Track 310 §5.2`. Nothing here is proved for the isotropic base model directly. Remarks marked *formal* are not proved.

**Overlap with Round 26.** After finishing the analysis I read the opening sections of the sibling reports 331, 332, 333 and 338. The share identity $\alpha_{\mathcal C}+\alpha_m=\tfrac23(1+\kappa_{\rm loc})$, the spectral share density and its UV edge identity, which I had also derived, are in `Track 331 Thm 3` and `Track 332 Thm 1`. I do not repeat them. A text search of those reports and of the archive found neither the path-space form of the tilt symmetry with its finite-force identities, nor the scale filtration, nor the octave identity (§9).

---

## 1. Setting

### 1.1 Slab models

Let $d\ge1$ and $\mathbb G\in\{\mathbb R^d,\mathbb Z^d\}$. Fix $n\ge2$ and time steps $\Delta_1,\dots,\Delta_n>0$. Let $A_1,\dots,A_n$ be random fields on $\mathbb G\times\mathbb G$ with:

- **(H1)** $A_1,\dots,A_n$ are independent.
- **(H2)** Each $A_j$ is bi-stationary: $A_j(\cdot+a,\cdot+b)\overset d=A_j$ for all $a,b\in\mathbb G$.
- **(H3)** Almost surely, $\inf_{x,y}[A_j(x,y)+\epsilon(|x|^2+|y|^2)]>-\infty$ for every $\epsilon>0$.

A path is $z=(z_1,\dots,z_{n-1})\in E:=\mathbb G^{n-1}$, with $z_0=z_n=0$. Let $L$ be the symmetric matrix on $(\mathbb R^d)^{n-1}$ defined by
$$\langle z,Lz\rangle=\sum_{j=1}^n\frac{|z_j-z_{j-1}|^2}{\Delta_j},\qquad z_0=z_n=0 .$$
It is positive definite. For unit steps, $(L^{-1})_{jj}=j(n-j)/n$ times the identity of $\mathbb R^d$. For a force $f\in(\mathbb R^d)^{n-1}$ put
$$S(z)=\tfrac12\langle z,Lz\rangle+\sum_{j=1}^nA_j(z_{j-1},z_j),\qquad T^f=\inf_{z\in E}\big[S(z)-\langle f,z\rangle\big],\qquad T=T^0 .$$
By (H3) and positivity of $L$, $T^f$ is finite almost surely. When a minimiser exists I write $z^{\ast,f}$ for a measurable choice, and $z^\ast=z^{\ast,0}$.

Examples.

1. *Site potentials.* $A_j(x,y)=X_j(y)$ with $X_1,\dots,X_n$ independent stationary fields. This contains the Gaussian slab model with covariance $\mathcal C$, the lattice sheets of `Track 310 §5.1` with quadratic offsets and site weights, time discretisations of the model of `Track 310 §5.2`, white-in-time long-range Gaussian noise (`Osc-Riesz`), and i.i.d. heavy-tailed site weights.
2. *Sheets of $\mathcal R$.* For $D\in\mathcal R$ and times $0=t_0<\dots<t_n=t$ let $A_j(x,y)=D_{t_{j-1},t_j}(x,y)-|x-y|^2/(2\Delta_j)$ with $\Delta_j=t_j-t_{j-1}$. Then (H1) is (S2). For (H2), given $a,b$ choose $\alpha,v$ with $\alpha+t_{j-1}v=a$ and $\alpha+t_jv=b$ and apply (S3) to the slab $[t_{j-1},t_j]$ alone. By (S1), $T^0=D_{0,t}(0,0)$ and $z^\ast$ is a geodesic sampled at the times $t_j$. The growth condition (H3) follows from the tails of cell suprema in `Track 310 Thm 2(a)` by a union bound over cells.

### 1.2 Gaussian min-functionals

Let $\mathcal E$ be a finite set and $\Gamma$ a finite set of paths, each given by a vector $v_\gamma\in\mathbb R^{\mathcal E}$ and an offset $c_\gamma\in\mathbb R$. Put $T(g)=\min_{\gamma\in\Gamma}[c_\gamma+\langle v_\gamma,g\rangle]$ for $g\in\mathbb R^{\mathcal E}$. This covers the site-potential slab model on a finite window with $g=(X_j(z))$, $v_\gamma$ the indicator of the sites visited, and $c_\gamma$ the kinetic cost plus any deterministic potential. It also covers last- and first-passage problems on finite graphs.

### 1.3 The continuum white-in-time model

As in `Track 310 §5.2`, for a smooth covariance $\mathcal C$ on $\mathbb R^d$,
$$D^{(\mathcal C)}_{0,t}(x,y)=\inf_{\gamma(0)=x,\ \gamma(t)=y}\int_0^t\Big(\tfrac12|\dot\gamma|^2ds+W(ds,\gamma(s))\Big),$$
with $W$ Gaussian, white in time, with spatial covariance $\mathcal C$, and $a(t)=\sigma(D^{(\mathcal C)}_{0,t}(0,0))$. I write $\mathcal C(x)=\int e^{ik\cdot x}\hat{\mathcal C}(k)\,dk$. `Track 310 Prop 5` states that with $\mathcal C_m(z)=\frac m{a(m)^2}\mathcal C(\sqrt{m\,a(m)}\,z)$ one has $a(mM)/a(m)=\sigma(D^{(\mathcal C_m)}_{0,M}(0,0))$, and that $\kappa_-=\kappa_+$ for this model if and only if $\limsup_m|J(m,M)|=o(\log M)$, where $J(m,M)=\log\frac{a(mM)^2}{a(m)^2a(M)^2}$. This is `(O1)`.

---

## 2. Theorem 1: path-space stationarity and the exact tilt law

For $\phi\in E$, with $\phi_0=\phi_n=0$, let
$$\tau_\phi A=\big(A_j(\cdot+\phi_{j-1},\,\cdot+\phi_j)\big)_{j\le n},\qquad\Theta(\phi)=T^0[\tau_\phi A].$$

**Theorem 1.** Assume (H1)–(H3).

- **(a) Pathwise identity.** For all $\phi\in E$ and $g\in(\mathbb R^d)^{n-1}$,
$$T^{\,g+L\phi}[A]=T^{\,g}[\tau_\phi A]-\langle g,\phi\rangle-\tfrac12\langle\phi,L\phi\rangle, \tag{2.1}$$
and $z$ is a minimiser on the left if and only if $z-\phi$ is a minimiser on the right.
- **(b) Stationarity.** $\tau_\phi A\overset d=A$ for every $\phi\in E$. Hence $(\Theta(\phi))_{\phi\in E}$ is a stationary random field on the group $E$, and for every $f\in LE$,
$$\big(T^f,\ z^{\ast,f}\big)\overset d=\big(T-\tfrac12\langle f,L^{-1}f\rangle,\ z^\ast+L^{-1}f\big). \tag{2.2}$$
The first components are equal in law without further assumption. The joint statement is for almost surely unique minimisers, or for any selection rule that commutes with the shifts $\tau_\phi$.
- **(c) Concavity.** $f\mapsto T^f$ is concave. If $\mathbb G=\mathbb R^d$, then $\phi\mapsto\Theta(\phi)-\frac12\langle\phi,L\phi\rangle$ is concave.

If $\mathbb G=\mathbb R^d$ then $LE$ is the whole force space. If $\mathbb G=\mathbb Z^d$ and the steps are unit, $LE$ is the lattice $L\,\mathbb Z^{d(n-1)}$.

*Proof.* (a) Substitute $z=y+\phi$. By the definition of $L$ as a bilinear form,
$$\tfrac12\langle z,Lz\rangle-\langle g+L\phi,z\rangle=\tfrac12\langle y,Ly\rangle+\langle y,L\phi\rangle+\tfrac12\langle\phi,L\phi\rangle-\langle g,y\rangle-\langle g,\phi\rangle-\langle L\phi,y\rangle-\langle\phi,L\phi\rangle,$$
which is $\tfrac12\langle y,Ly\rangle-\langle g,y\rangle-\langle g,\phi\rangle-\tfrac12\langle\phi,L\phi\rangle$. Also $A_j(z_{j-1},z_j)=(\tau_\phi A)_j(y_{j-1},y_j)$, and $y$ runs over $E$ when $z$ does, with the same end conditions because $\phi_0=\phi_n=0$. Take the infimum.

(b) By (H2) each $A_j(\cdot+\phi_{j-1},\cdot+\phi_j)$ has the law of $A_j$, and by (H1) the joint law is the product. Since $\tau_\phi\tau_\psi=\tau_{\phi+\psi}$, the field $\Theta(\phi+\psi)=\Theta(\phi)[\tau_\psi A]$ is stationary. Put $g=0$ and $\phi=L^{-1}f$ in (a) and use $\langle\phi,L\phi\rangle=\langle f,L^{-1}f\rangle$.

(c) $T^f$ is an infimum of functions affine in $f$. The second claim is (2.1) with $g=0$. $\square$

In words: $T$ is the value at the origin of the Hopf–Lax (Moreau) envelope, in the metric $L$, of the potential $\sum_jA_j(z_{j-1},z_j)$ on path space, and this envelope is a stationary, $L$-semiconcave random field on $E$. For constant shear this is (S3). The statement for arbitrary time-dependent shifts is the statistical tilt symmetry of the physics literature (Schulz, Villain, Brézin and Orland, 1988). It uses neither Gaussianity, nor finite range, nor moments.

### 2.1 A random linear potential decouples exactly

**Corollary 1.1.** Assume (H1)–(H3). Let $f$ be a random force with values in $LE$, independent of $A$. Then $T^f+\frac12\langle f,L^{-1}f\rangle$ is independent of $f$ and has the law of $T$. In particular, if $\mathbb G=\mathbb R^d$ and $f$ is centred Gaussian with covariance $sK$, then
$$\mathbb E\,T^f=\mathbb E\,T-\tfrac s2\,\mathrm{tr}(KL^{-1}),\qquad\mathrm{Var}(T^f)=\mathrm{Var}(T)+\tfrac{s^2}2\,\mathrm{tr}\big[(KL^{-1})^2\big]. \tag{2.3}$$

*Proof.* Condition on $f$ and apply (2.2). For Gaussian $f$, $\mathrm{Var}(\langle f,L^{-1}f\rangle)=2s^2\mathrm{tr}[(KL^{-1})^2]$. $\square$

In the site-potential model the force term is the potential $-f_j\cdot z$ in slab $j$. So along the covariance ray $\delta_{jj'}\mathcal C(z-z')+s\,z^{\mathsf T}K_{jj'}z'$ the law of $T$ is an explicit convolution, and
$$\frac{d}{ds}\mathrm{Var}(T)\Big|_{s=0}=0\qquad\text{for every }K. \tag{2.4}$$
The variance share of every linear-in-space mode is exactly zero, at every length $n$ and for every homogeneous law. The share of the constant mode (the same constant added to a whole slab) is trivially the variance of the constants. These are the two lowest terms of the expansion of a long-wave mode $e^{ik\cdot z}$ in powers of $k$.

### 2.2 Finite-force identities

For $h\in LE$ put $D_h=T-T^h$ (the energy gained when the force $h$ is switched on in the same environment) and $c_h=\frac12\langle h,L^{-1}h\rangle$.

**Corollary 1.2.** Assume (H1)–(H3) and $\mathbb E\,T^2<\infty$. For every $h\in LE$:

- **(i)** $\mathbb E\,D_h=c_h$.
- **(ii)** $\mathrm{Var}(D_h)=2\,\mathrm{Cov}(T,D_h)$, and $\sigma(D_h)\le2\,\sigma(T)$.
- **(iii)** Pathwise, $\langle h,z^\ast\rangle\le D_h\le\langle h,z^{\ast,h}\rangle$ for any minimisers.
- **(iv)** Let $\mathbb G=\mathbb R^d$, let the $A_j$ be continuous, and let the minimiser be almost surely unique for each fixed force. Then $\mathbb E[z^{\ast,f}\mid T^f]=L^{-1}f$ for every $f$. In particular $\mathbb E[z^\ast\mid T]=0$.

*Proof.* (i) and (ii): by (2.2), $T^h\overset d=T-c_h$. So $\mathbb E\,T^h=\mathbb E\,T-c_h$ and $\mathrm{Var}(T-D_h)=\mathrm{Var}(T)$. Expanding gives $\mathrm{Var}(D_h)=2\mathrm{Cov}(T,D_h)$, and $\sigma(D_h)\le\sigma(T)+\sigma(T^h)$.

(iii) $T^h\le S(z^\ast)-\langle h,z^\ast\rangle=T-\langle h,z^\ast\rangle$, and $T\le S(z^{\ast,h})=T^h+\langle h,z^{\ast,h}\rangle$.

(iv) By (2.2) it is enough to treat $f=0$. Let $\Psi$ be bounded with bounded Lipschitz derivative. By (2.2), $\mathbb E\Psi(T^{\epsilon h})=\mathbb E\Psi(T-\epsilon^2c_h)$, whose derivative at $\epsilon=0$ is zero. By (iii), for $\epsilon>0$,
$$-\langle h,z^{\ast,\epsilon h}\rangle\le\frac{T^{\epsilon h}-T}{\epsilon}\le-\langle h,z^\ast\rangle .$$
As $\epsilon\to0$ the minimisers $z^{\ast,\epsilon h}$ stay bounded by (H3), and every limit point minimises $S$ by continuity, so $z^{\ast,\epsilon h}\to z^\ast$. By Corollary 1.3 below and (2.2), $\langle h,z^{\ast,\epsilon h}\rangle$ is bounded in $L^2$ for $\epsilon\le1$. So the difference quotient converges in $L^1$, and $\mathbb E[\Psi'(T)\langle h,z^\ast\rangle]=0$ for all such $\Psi$ and all $h$. $\square$

*Remark 2.1 (formal Ward identities).* Differentiating (2.2) twice in $f$ at $f=0$, with $R=\partial z^{\ast,f}/\partial f$ the response matrix of the geodesic (a nonnegative matrix-valued distribution with an elastic part and a part carried by jumps between competing geodesics), gives
$$\mathbb E\big[\Psi(T)\,(R-L^{-1})\big]=\mathbb E\big[\Psi'(T)\,z^\ast\otimes z^\ast\big]\qquad\text{for all }\Psi,$$
so $\mathbb E\,R=L^{-1}$ (the mean response is the free one) and $\mathrm{Cov}(T,R)=\mathbb E[z^\ast\otimes z^\ast]$. Corollary 1.2(i),(ii) are the rigorous finite-force forms for $\Psi(t)=t$ and $\Psi(t)=t^2$. Both sides of the second identity scale like $t\,a(t)$, so it contains the scaling relation $w^2\asymp t\,a$ and no further information on exponents.

*Remark 2.2 (formal: the long-wave end of the spectral share density).* In the Gaussian site-potential model let $s_n(k)$ be the derivative of $\mathrm{Var}(T)$ in the direction of the slab-white covariance $\cos(k\cdot(z-z'))$. Expanding in $k$, the constant mode contributes $n$, the linear mode contributes $0$ by (2.4), and the remaining second-order term contributes $-\sum_j\mathbb E(k\cdot z^\ast_j)^2$ with no response term. So
$$s_n(k)=n-\sum_{j<n}\mathbb E(k\cdot z^\ast_j)^2+O(|k|^4).$$
The share density has a plateau of height exactly $n$ whose curvature is exactly the second moment of the geodesic. For finite range in $d_\perp=2$ the plateau carries a bounded part of the variance (Corollary 2.2). For Riesz spectra it carries all of it.

### 2.3 Tail transfer from the passage time to the geodesic

**Corollary 1.3.** Assume (H1)–(H3), $\mathbb G=\mathbb R^d$, $\mathbb E|T|<\infty$, and let $z^\ast$ be any minimiser. Write $\tilde T=T-\mathbb E\,T$. For every $h\in(\mathbb R^d)^{n-1}$ and $s>0$,
$$\mathbb P\Big(\langle h,z^\ast\rangle\ge\sqrt{2s\,\langle h,L^{-1}h\rangle}\Big)\le\mathbb P\big(|\tilde T|\ge s/2\big),\qquad\mathbb E\langle h,z^\ast\rangle^2\le8\,\langle h,L^{-1}h\rangle\,\mathbb E|\tilde T| . \tag{2.5}$$
In particular, for $D\in\mathcal R$, $0<r<t$, a unit vector $e$ and any geodesic $\gamma$ from $(0,0)$ to $(t,0)$,
$$\mathbb P\Big(e\cdot\gamma(r)\ge\sqrt{2s\,r(t-r)/t}\Big)\le\mathbb P\big(|D_{0,t}(0,0)-\mathbb E D_{0,t}(0,0)|\ge s/2\big),\qquad\mathbb E|\gamma(r)|^2\le2d\,t\,a_D(t).$$

*Proof.* Let $\lambda>0$. By Corollary 1.2(iii) and (i) applied to $\lambda h$,
$$\lambda\langle h,z^\ast\rangle\le T-T^{\lambda h}=\lambda^2c_h+\tilde T-\tilde T^{\lambda h},$$
where $\tilde T^{\lambda h}=T^{\lambda h}-\mathbb E\,T^{\lambda h}$ has the law of $\tilde T$ by (2.2). Hence $\{\langle h,z^\ast\rangle\ge\lambda c_h+s/\lambda\}$ is contained in $\{\tilde T\ge s/2\}\cup\{\tilde T^{\lambda h}\le-s/2\}$, of probability at most $\mathbb P(\tilde T\ge s/2)+\mathbb P(\tilde T\le-s/2)$. Choose $\lambda=\sqrt{s/c_h}$, so that $\lambda c_h+s/\lambda=2\sqrt{s\,c_h}$. For the second moment, the tail bound says that $\langle h,z^\ast\rangle_+^2/(2\langle h,L^{-1}h\rangle)$ is stochastically dominated by $2|\tilde T|$. Integrate, and apply the same to $-h$. For $\mathcal R$ use example 2 of §1.1 with $n=2$, where $L^{-1}=r(t-r)/t$, and sum over $d$ coordinates with $r(t-r)/t\le t/4$. $\square$

This is the inequality $2\xi\le1+\chi$ with explicit constants and no input other than the tilt law. Confinement on the scale $w(t)=\sqrt{t\,a(t)}$ is already in the base package and in `Track 310 Thm 2`. What is added is that every linear functional of the geodesic is controlled at once by the two-sided tail of the single variable $T$. On $\mathbb Z^d$ the same proof works with integer $\lambda$.

### 2.4 Where Theorem 1 holds and where it fails

It holds for every law with (H1)–(H2): finite-range Gaussian, long-range Gaussian (`Osc-Riesz`), heavy-tailed i.i.d. slabs (`Osc-Pareto` weights placed as stationary site fields), and all of $\mathcal R$. It fails as soon as stationarity is broken: with a deterministic pinning line or with one column of larger variance, the mean identity fails by 177 and 48 standard errors and the variance identity by 12.6 and 12.1 standard errors (§7). On the graphs of `Track 310 Thm 3` there is no group acting on the paths, and the statement has no analogue.

Since `Osc-Riesz` satisfies every conclusion of this section and has $\kappa_-<\kappa_+$, **no consequence of (H1)–(H2) alone can prove `(O1)`**. This is the same decoy check as for condition (6.3) of `Track 312 Prop 8`.

---

## 3. Theorem 2: the scale filtration

In the setting of §1.2 let $\Sigma_\lambda=\int_0^\lambda\dot\Sigma_\mu\,d\mu$, $0\le\lambda\le1$, with $\dot\Sigma_\mu$ bounded, measurable and positive semidefinite. Let $(G_\lambda)$ be a continuous centred Gaussian process with independent increments and $\mathrm{Cov}(G_\lambda)=\Sigma_\lambda$, with its filtration $(\mathcal F_\lambda)$, and
$$X_\lambda=T(G_\lambda)=\min_\gamma Y^\gamma_\lambda,\qquad Y^\gamma_\lambda=c_\gamma+\langle v_\gamma,G_\lambda\rangle .$$
The parameter $\lambda$ orders the noise in any way one likes: by time, by spatial frequency, or by any mixture of the two.

- **(EV) Equal variance.** There is a function $\dot q$ with $\langle v_\gamma,\dot\Sigma_\mu v_\gamma\rangle=\dot q(\mu)$ for all $\gamma\in\Gamma$ and almost every $\mu$. Put $q(\lambda)=\int_0^\lambda\dot q$.
- **(ND)** $\langle v_\gamma-v_{\gamma'},\Sigma_1(v_\gamma-v_{\gamma'})\rangle>0$ for $\gamma\ne\gamma'$.

In the Gaussian site-potential slab model, (EV) holds for every family $\dot\Sigma_\mu$ that is slab-diagonal with constant pointwise variance in each slab, because each path visits each slab once. It does not need stationarity, and it allows arbitrary deterministic potentials in $c_\gamma$.

**Theorem 2.** Let $J_\mu$ be the minimiser of smallest index at scale $\mu$, for a fixed enumeration of $\Gamma$.

- **(a)** $X$ is a continuous supermartingale, and
$$X_\lambda=X_0+N_\lambda-A_\lambda,\qquad N_\lambda=\int_0^\lambda\langle v_{J_\mu},dG_\mu\rangle,$$
with $A$ continuous, nondecreasing, adapted, $A_0=0$, and $\mathbb E A_\lambda=X_0-\mathbb E X_\lambda$.
- **(b)** Under (EV), $N$ is a Gaussian process with independent increments and $\mathrm{Var}(N_\lambda)=q(\lambda)$: it is a Brownian motion run with the deterministic clock $q$. Moreover
$$\mathrm{Var}(X_\lambda)=q(\lambda)-2\,\mathbb E\int_0^\lambda(X_\mu-\mathbb E X_\mu)\,dA_\mu,\qquad\big|\sigma(A_\lambda)-\sqrt{q(\lambda)}\big|\le\sigma(X_\lambda). \tag{3.1}$$
- **(c)** Under (ND), with $g_\mu=\mathbb E[v_{J_1}\mid\mathcal F_\mu]$,
$$\mathrm{Var}(X_1)=\int_0^1\mathbb E\,\langle g_\mu,\dot\Sigma_\mu\,g_\mu\rangle\,d\mu,\qquad\langle\bar g,\dot\Sigma_\mu\bar g\rangle\le\mathbb E\langle g_\mu,\dot\Sigma_\mu g_\mu\rangle\le\mathbb E\langle v_{J_1},\dot\Sigma_\mu v_{J_1}\rangle, \tag{3.2}$$
where $\bar g=\mathbb E\,v_{J_1}$. Under (EV) the right side is $\dot q(\mu)$.

*Proof.* (a) Each $Y^\gamma$ is a continuous martingale. For continuous semimartingales $U,U'$, Tanaka's formula applied to $(U-U')^+$ gives
$$U\wedge U'=U_0\wedge U'_0+\int\mathbf 1_{\{U\le U'\}}dU+\int\mathbf 1_{\{U>U'\}}dU'-\tfrac12L^0(U-U'),$$
with $L^0$ the local time at zero, which is continuous and nondecreasing (Revuz–Yor, *Continuous Martingales and Brownian Motion*, Ch. VI, §1). Enumerate $\Gamma=\{\gamma_1,\dots,\gamma_p\}$ and put $m_i=\min_{l\le i}Y^{\gamma_l}$. Suppose $dm_{i-1}=\sum_{l<i}\mathbf 1_{\{J^{(i-1)}=l\}}dY^{\gamma_l}-dA^{(i-1)}$, where $J^{(i-1)}$ is the smallest minimising index among the first $i-1$. Applying the formula to $m_i=m_{i-1}\wedge Y^{\gamma_i}$, and noting that $\{m_{i-1}\le Y^{\gamma_i},\ J^{(i-1)}=l\}=\{J^{(i)}=l\}$ for $l<i$ and $\{m_{i-1}>Y^{\gamma_i}\}=\{J^{(i)}=i\}$, gives the same form for $m_i$ with $dA^{(i)}=\mathbf 1_{\{m_{i-1}\le Y^{\gamma_i}\}}dA^{(i-1)}+\frac12dL^0(m_{i-1}-Y^{\gamma_i})$. The integrand of $N$ is bounded, so $N$ is a square-integrable martingale, and taking expectations gives $\mathbb E A_\lambda$.

(b) $d\langle N\rangle_\mu=\langle v_{J_\mu},\dot\Sigma_\mu v_{J_\mu}\rangle\,d\mu=\dot q(\mu)\,d\mu$, whatever $J_\mu$ is. A continuous martingale with deterministic quadratic variation is Gaussian with independent increments (Lévy's characterisation after a time change). By Itô's formula, $X_\lambda^2=X_0^2+2\int X\,dN-2\int X\,dA+q(\lambda)$. Take expectations, subtract $(\mathbb E X_\lambda)^2=(X_0-\mathbb E A_\lambda)^2$, and use $2\int_0^\lambda\mathbb E X_\mu\,d\,\mathbb E A_\mu=2X_0\mathbb E A_\lambda-(\mathbb E A_\lambda)^2$. The last claim is the triangle inequality in $L^2$ for $N_\lambda=X_\lambda-X_0+A_\lambda$.

(c) This is the Clark–Ocone formula for the Lipschitz function $T$ of the Gaussian martingale $G$: by (ND) the minimiser at $\lambda=1$ is almost surely unique, $T$ is differentiable at $G_1$ with gradient $v_{J_1}$, and $T(G_1)=\mathbb E\,T(G_1)+\int_0^1\langle g_\mu,dG_\mu\rangle$ (Nualart, *The Malliavin Calculus and Related Topics*, 2nd ed., §1.2 for Lipschitz functions of Gaussian vectors and §1.3 for the Clark–Ocone formula, after a linear change of variables onto the range of $\Sigma_1$). The Itô isometry gives the formula. The bounds are Jensen's inequality for the quadratic form $\dot\Sigma_\mu$, conditionally and unconditionally. $\square$

**Corollary 2.1 (time–frequency fillings).** Consider the Gaussian site-potential model on a finite window of $\mathbb Z^d$, with finitely many admissible paths and slab covariance $\mathcal C(x)=\int e^{ik\cdot x}\rho(dk)$, where $\mathcal C(x)<\mathcal C(0)$ for $x\ne0$ (this gives (ND)). Choose for each slab $j$ a nondecreasing absolutely continuous family of measures $\rho_{j,\lambda}$ from $0$ to $\rho$. Then (EV) holds with $q(\lambda)=\sum_j\rho_{j,\lambda}(\mathbb T^d)$, and
$$\mathrm{Var}(T)=\sum_{j}\int_0^1d\lambda\int\dot\rho_{j,\lambda}(dk)\ \mathbb E\Big|\mathbb E\big[e^{ik\cdot z^\ast_j}\mid\mathcal F_\lambda\big]\Big|^2 ,$$
where $z^\ast$ is the final geodesic. Each inner expectation lies between $|\mathbb E e^{ik\cdot z^\ast_j}|^2$ and $1$.

*Proof.* $\langle v_\gamma,\dot\Sigma v_{\gamma'}\rangle=\sum_j\int\cos(k\cdot(z_j-z'_j))\,\dot\rho_{j,\lambda}(dk)$, which is the real part of $\sum_j\int e^{ik\cdot z_j}\overline{e^{ik\cdot z'_j}}\dot\rho_{j,\lambda}(dk)$. Apply (3.2). $\square$

Filling slab by slab gives the usual martingale decomposition in time. Filling by increasing $|k|$ in all slabs at once is the scale filtration. The variance is the same integral over the time–frequency plane of a "predictability" of the phase $e^{ik\cdot z^\ast_j}$, and only the conditioning changes.

**Corollary 2.2 (first-level term).** In the setting of Corollary 2.1 with $\rho(dk)=\hat{\mathcal C}(k)\,dk$ on the torus and $p_j$ the law of $z^\ast_j$,
$$\sum_j\int\hat{\mathcal C}(k)\,|\mathbb E e^{ik\cdot z^\ast_j}|^2\,dk\ \le\ \mathrm{Var}(T),\qquad\sum_j\int\hat{\mathcal C}(k)\,|\mathbb E e^{ik\cdot z^\ast_j}|^2\,dk\ \le\ (2\pi)^d\,\|\hat{\mathcal C}\|_\infty\sum_j\max_zp_j(z).$$

*Proof.* The first is the lower bound in Corollary 2.1. The second is Parseval, $\int_{\mathbb T^d}|\mathbb E e^{ik\cdot z^\ast_j}|^2dk=(2\pi)^d\sum_zp_j(z)^2$. $\square$

If the geodesic is delocalised on its natural scale, $\max_zp_j(z)\le C\,w_j^{-d}$ with $w_j^2\asymp\min(j,n-j)\,a(\min(j,n-j))$, then for $d=2$ and bounded $\hat{\mathcal C}$ the first-level term is at most $C\sum_j(j\,a(j))^{-1}<\infty$. So for finite range in $d_\perp=2$ the whole growth of the variance sits in the nonlinear part $\mathbb E|\mathbb E[e^{ik\cdot z^\ast_j}\mid\mathcal F_\lambda]|^2-|\mathbb E e^{ik\cdot z^\ast_j}|^2$. For a spectrum that blows up at $k=0$ the first-level term is unbounded and of Flory order. I did not prove the delocalisation bound, so this paragraph is conditional.

**Where Theorem 2 holds.** It is a theorem about equal variance, not about homogeneity. On the graphs of `Track 310 Thm 3` all terminal paths have the same number of edges, so with i.i.d. Gaussian edge weights (EV) holds and Theorem 2 applies verbatim. Under (EV) alone the sign in (3.1) is not controlled, and the loss can be a power. Take the diamond graph $H_j$ of `Track 310 Thm 3` (all paths have $\ell=b^j$ edges) in parallel with one chain of $\ell$ edges, give all edges i.i.d. $N(0,q)$ weights, and add the offset $c\,\ell$ to the paths through $H_j$. By `Track 310 (4.4)`, which holds for every log-concave law, the diamond has mean $c\,\ell-\sqrt q\,\ell\,(\pi b)^{-1/2}(1+\eta_b)$ with $|\eta_b|\le\frac12$ for $b\ge b_0$, and variance at most $q\,\ell^{\,1-\log(10/7)/\log b}$. So for $\sqrt q\le\frac12c\sqrt{\pi b}$ the chain is optimal up to an event of exponentially small probability and the variance is $q\,\ell\,(1+o(1))$, while for $\sqrt q\ge4c\sqrt{\pi b}$ the diamond is optimal up to such an event and the variance is at most $q\,\ell^{\,1-\log(10/7)/\log b}(1+o(1))$. Along the amplitude filling $q\mapsto\sqrt q\,G$, which satisfies (EV), the variance falls by a power of the number of edges. Hence **no consequence of (EV) alone can prove `(O1')`**.

---

## 4. Proposition 3: the octave identity

### 4.1 Statement

**Proposition 3.** Consider the model of §1.3 in dimension $d$ and let $t>0$.

- **(a)** $D^{(\mathcal C)}_{0,t}(0,0)$ has the law of the time-one minimal action from $0$ to $0$ under white-in-time noise with spatial spectral density
$$\hat{\mathcal C}_{[t]}(k)=t^{(2-d)/2}\,\hat{\mathcal C}\big(k/\sqrt t\big).$$
For $d=2$ this is $\hat{\mathcal C}(k/\sqrt t)$: time acts on the spectrum by pure dilation, and $\hat{\mathcal C}_{[t]}(0)=\hat{\mathcal C}(0)$ for all $t$.
- **(b)** Let $d\le2$ and let $\hat{\mathcal C}$ be radially nonincreasing and locally Lipschitz. Then $t\mapsto\hat{\mathcal C}_{[t]}(k)$ is nondecreasing for every $k$. So there is one Gaussian process $(W_{[t]})_{t>0}$ with independent increments in $t$ such that $W_{[t]}$ is white in time on $[0,1]$ with spatial spectrum $\hat{\mathcal C}_{[t]}$. For every fixed path the noise part of its action under $W_{[t]}$ is a Brownian motion in $t$ with variance $\mathcal C(0)\,t$. Consequently, for every finite family $\Gamma$ of paths on $[0,1]$, the restricted minimal action $X^\Gamma_t$ satisfies Theorem 2 with clock $q(t)=\mathcal C(0)\,t$:
$$X^\Gamma_t=c^\Gamma+B^\Gamma_{\mathcal C(0)t}-A^\Gamma_t,\qquad\mathrm{Var}(X^\Gamma_t)=\mathcal C(0)\,t-2\,\mathbb E\int_0^t(X^\Gamma_s-\mathbb E X^\Gamma_s)\,dA^\Gamma_s .$$
- **(c)** For $d=2$, doubling the time is equal in law to adding one octave: the time-$2t$ model is the time-$t$ model plus an independent noise with spectrum $\psi(k/\sqrt t)$, where $\psi(k)=\hat{\mathcal C}(k/\sqrt2)-\hat{\mathcal C}(k)\ge0$ and $\psi(0)=0$.

*Proof.* (a) Substitute $s=ts'$ and $\gamma(s)=\sqrt t\,\gamma'(s')$. The kinetic term is invariant. The noise $W'(ds',x')=W(t\,ds',\sqrt t\,x')$ is white in time with spatial covariance $t\,\mathcal C(\sqrt t\,x')$, whose Fourier transform is $t\cdot t^{-d/2}\hat{\mathcal C}(k/\sqrt t)$. This is the scaling step of `Track 310 Prop 5(1)` without the normalisation by $a(m)$.

(b) For $d\le2$ the prefactor is nondecreasing and so is $t\mapsto\hat{\mathcal C}(k/\sqrt t)$. Let the increment over $[t,t']$ be an independent white-in-time field with spectrum $\hat{\mathcal C}_{[t']}-\hat{\mathcal C}_{[t]}\ge0$. For a fixed path, the noise part of the action under $W_{[t]}$ is centred Gaussian with variance $\int_0^1ds\int\hat{\mathcal C}_{[t]}(k)\,dk=t\,\mathcal C(0)$, in every dimension, and its increments in $t$ are independent. So (EV) holds exactly with $\dot q=\mathcal C(0)$, and Theorem 2 applies to finite families.

(c) By (a), time $2t$ corresponds to the spectrum $\hat{\mathcal C}(k/\sqrt{2t})=\hat{\mathcal C}(k/\sqrt t)+\psi(k/\sqrt t)$. $\square$

*What is not proved in (b).* Passing from finite families to the full infimum needs convergence of the minimisers in $L^2$ of the clock. I did not prove it. The identity in law (a) does not depend on it.

### 4.2 `(O1)` in octave form

Take $d=2$ and write $X_t$ for the time-one minimal action under $W_{[t]}$. All $X_t$ live on one probability space, $a(t)=\sigma(X_t)$ for every $t$, and
$$\frac{a(mM)}{a(m)}=\frac{\sigma(X_{mM})}{\sigma(X_m)}.$$
So by `Track 310 Thm 1(d)` and `Prop 5(3)`:

> **`(O1)` is equivalent to:** $\limsup_{m\to\infty}\big|\log\sigma(X_{mM})-\log\sigma(X_m)-\log\sigma(X_M)\big|=o(\log M)$ as $M\to\infty$, for the single process $X$. By Proposition 3(b), restricted to finite families of paths this process has the form $B_{\mathcal C(0)t}-A_t$ with $A$ nondecreasing.

Target 1 is the same statement restricted to $M\le m\le M^{1+\varepsilon}$ with loss $\exp(\log N/(\log\log N)^{1+\delta})$. Each octave adds an independent field of fixed shape $\psi$ at a geometrically growing wavenumber, with $\psi(0)=0$. The step "add one octave, then dilate by $\sqrt2$" is one fixed map on laws of environments. The dynamics is **autonomous**.

Three points follow.

1. *Where finite range enters.* Only through $0<\hat{\mathcal C}(0)<\infty$ and continuity of $\hat{\mathcal C}$ at $0$: under dilation every such spectrum becomes flat near the origin, and the octave step does not change with $t$. For a Riesz spectrum $\hat{\mathcal C}(k)=|k|^{-\alpha}\ell(|k|)$ one has $\hat{\mathcal C}_{[t]}(k)=t^{\alpha/2}|k|^{-\alpha}\ell(|k|/\sqrt t)$. The octave step then depends on $t$ through $\ell(\cdot/\sqrt t)$. `Osc-Riesz` is the case where $\ell$ oscillates: the dynamics is forced from outside, and the forcing is read off by the first-level term of Corollary 2.2.
2. *Dimension.* For $d=1$ the bare strength grows like $\sqrt t$ (relevant), for $d=2$ it is exactly conserved (marginal), for $d=3$ it decays and the family is not nested. Parts (a) and (b) hold for $d=1$ as well, where the exponent $\frac13$ is known. Any argument on the scale supermartingale can be tested there first.
3. *The mixture path of `Prop 5`.* The spectrum $\theta\,\hat{\mathcal C}(k)+(1-\theta)\,a(m)^{-3}\hat{\mathcal C}(k/\sqrt{m\,a(m)})$ has two plateaus, of heights in ratio $1+\theta a(m)^3/(1-\theta)$. In octave language it is the model at scale $m$ with extra bare noise on the first plateau. `(O1)` says that the two ends of this family, no extra noise and only extra noise, have the same variance at time $M$ up to $M^{o(1)}$.

Autonomy does not give convergence. A deterministic autonomous flow on a compact set can have several invariant measures with different growth rates. What Proposition 3 gives is a correct bookkeeping in which the decoys are visibly different objects. It does not give the estimate.

---

## 5. Which structure survives in which decoy

| Structure | Homogeneous finite-range Gaussian, $d_\perp=2$ | Graphs of `310 Thm 3` | `Osc-Riesz` | `Osc-Pareto` slabs |
|---|---|---|---|---|
| Path-space stationarity and tilt law (Thm 1, Cor 1.1–1.3) | holds | fails (no group; controls P and R in §7) | holds | holds |
| Equal variance, Brownian martingale part, scale Clark–Ocone (Thm 2) | holds | holds (equal path lengths, i.i.d. Gaussian edges) | holds | fails (not Gaussian) |
| Octave identity with a $t$-independent step (Prop 3) | holds | fails (no dilation) | fails (step depends on $t$) | fails |
| First-level term bounded (Cor 2.2, conditional) | holds for $d_\perp=2$ | not applicable | fails | not applicable |

Consequences, each a matter of logic once the table is granted:

- An argument using only rows 1 and 3 never uses Gaussianity beyond the scaling of the covariance. An argument using only rows 1 and 2 holds for `Osc-Riesz`. An argument using only row 2 holds on the graphs of `Track 310 Thm 3`. None of these can prove `(O1)`.
- A proof must use row 3 together with something quantitative about the octave step, that is, about how the fresh field with spectrum $\psi(k/\sqrt t)$ interacts with the landscape already built. Rows 1 and 2 give exact identities for that interaction (Corollary 1.1 for its long-wave part, (3.1) for its effect on the variance). They do not bound it.

---

## 6. Routes that failed, with the reason for each

1. **Monotone functionals of the spectrum.** Jensen in the scale filtration gives that $\mathbb E\,\Phi(-X_t)$ is nondecreasing in $t$ for convex nondecreasing $\Phi$. This sees only the linear drift $\mathbb E A_t\asymp t$, which is larger than $a(t)$ by a power. Between $\mathcal C$ and $\mathcal C_m$ the spectra cross, so no pointwise order is available (`Track 310`, end of §5.2). The Sudakov–Fernique version meets the same wall (`Track 331 Thm 3`).
2. **Concavity of the variance in the noise strength.** If $q\mapsto\mathrm{Var}(T(\sqrt q\,G))$ were concave under (EV), scaling would give $\frac{d\kappa_{\rm loc}}{d\log t}\le(1+\kappa_{\rm loc})(1-2\kappa_{\rm loc})$. This bound is of order one per $e$-fold, and a slow drift has derivative tending to zero, so it would not help. It is also false in general under (EV). On the star graph with one edge of offset $0$ and $N$ edges of offset $c>0$, all i.i.d. $N(0,q)$, the variance is about $q$ for $q\ll c^2/(2\log N)$ and about $c'q/\log N$ beyond, with a drop in between.
3. **Coupling by amplitude.** $T_\beta=\min_\gamma[K(\gamma)+\beta\,\mathcal N(\gamma)]$ is concave in $\beta$ and $T_\beta/\beta$ is monotone. By scaling, amplitude is time, so the derivative identities are the virial identities of `Track 293 Thm 2`. Comparing two amplitudes in one environment is blocked by disorder chaos (`Track 305`, Arc 6), and the common part of the two is the leading term.
4. **Superposition and splitting of the kinetic term.** $T^{W+W'}$ with kinetic weight $1$ is at least $T^W$ with weight $\theta$ plus $T^{W'}$ with weight $1-\theta$. This bounds means at precision of order $t$, not $a(t)$.
5. **A conserved quantity.** In $d_\perp=1$ the invariant measure fixes $2H=1$. For $d_\perp=2$ the candidate is the bare strength $\hat{\mathcal C}_{[t]}(0)$, exactly conserved by Proposition 3(a). It is dimensionless, so its conservation fixes no exponent. The Ward identities of Remark 2.1 are covariant under scaling and give only $w^2\asymp t\,a$.
6. **The variance budget (3.1).** It rewrites $a(t)^2$ as $\mathcal C(0)\,t$ minus twice a covariance between the current value and the gain from fresh noise. Controlling it at precision $a^2\ll t$ is the same problem as the sign of $\beta$ in `Track 310 Thm 4`, in another filtration.
7. **Any identity at one scale.** All identities of §§2–3 hold in one law at one scale. By `Track 293 Thm 7` a slow drift of the exponent is compatible with every such property.

For Targets 1 and 3, I have nothing beyond the octave reformulation of §4.2. `Track 331` and `Track 333` of this round treat them directly.

---

## 7. Numerical sanity check N1, with adversarial controls

This checks Theorem 1 and nothing else. It says nothing about large scales.

**Model.** $d=1$, $n=32$ slabs, unit steps, i.i.d. $N(0,1)$ site weights $X_j(z)$, endpoints $0$, jumps at most $8$, window $|z|\le30$. Force $f=L\phi$ with $\phi_j$ the nearest integer to $4\sin(\pi j/32)$, so $\frac12\langle f,\phi\rangle=4$.

**Controls.** (P) a deterministic pinning line $-1.5\cdot\mathbf 1_{\{z=0\}}$ in every slab. (R) the column $z=0$ has standard deviation $2.5$. Both break stationarity. P keeps (EV), R breaks it too.

**Tests.** (a) The pathwise identity (2.1), in which the shift carries the defect with it, on $2\times10^4$ environments per case. (b) Equality in law (2.2), from two independent samples of $2\times10^5$ environments per case.

| Case | (a) max deviation | $\mathrm{Var}(T)$ | $\mathrm{Var}(T^f)$ | Difference | $\mathbb E T^f+4-\mathbb E T$ |
|---|---|---|---|---|---|
| Homogeneous | $1.8\times10^{-14}$ | 10.067 (32) | 10.060 (32) | $-0.2$ s.e. | $+0.008$ (10), $+0.8$ s.e. |
| Control P | $2.8\times10^{-14}$ | 27.445 (87) | 25.941 (82) | $-12.6$ s.e. | $+2.896$ (16), $+177$ s.e. |
| Control R | $2.8\times10^{-14}$ | 55.30 (18) | 52.27 (17) | $-12.1$ s.e. | $+1.111$ (23), $+48$ s.e. |

Numbers in parentheses are standard errors in units of the last digit. The pathwise identity held to rounding in all $6\times10^4$ coupled samples, so the window and the jump bound were never active. The law identity holds in the homogeneous case and fails in both controls.

**Run.** One core, lowest priority, no threads, 64 seconds:
`gcc -O2 -o n1_tilt n1_tilt.c -lm; OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19 ./n1_tilt 200000`.
Files: `track322/n1_tilt.c`, `track322/n1_out.txt`.

---

## 8. The exact remaining gap

In the coupling of §4.2 put $u(x)=\log\sigma(X_{e^x})$. What is needed is
$$\lim_{v\to\infty}\frac1v\,\limsup_{x\to\infty}\big|u(x+v)-u(x)-u(v)\big|=0 .$$
What is available:

- $X_t=B_{\mathcal C(0)t}-A_t$ with $A$ nondecreasing, and $\sigma(X_t)^2=\mathcal C(0)\,t-2\mathbb E\int_0^t(X_s-\mathbb EX_s)\,dA_s$ (for finite families).
- The octave step is the same at every scale.
- The landscape at every scale is stationary on path space, with the exact response laws of §2.

What is not available is any statement that the octave step forgets its starting point: a contraction, a Lyapunov functional that is not dominated by the drift, or uniqueness of the invariant measure of the octave dynamics on $\mathcal R$ at the level of growth rates. This is the same missing statement as `(O1)`, in a form where the three decoys are excluded by the setting itself and not by an estimate.

Two tests that the octave form makes possible, and that I did not carry out:

1. For $d_\perp=1$, where the answer is known, find out whether (3.1) can be closed without integrability. If not, the scale supermartingale is unlikely to close the case $d_\perp=2$.
2. In (3.1), split $dA$ by Corollary 2.1 into the gain from the fresh octave and the loss of predictability of the older octaves. `(O1)` asks that the ratio of the two be the same at all scales up to $M^{o(1)}$ after integration over $\log M$ octaves. Corollary 1.1 gives the long-wave part of the older octaves exactly. A bound on the remainder, uniform in the scale, would be a quantitative form of the autonomy.

---

## 9. Provenance and limits

- **Theorem 1.** The tilt symmetry is classical, and constant shear is (S3) of the base package. A text search of the archive and of the Round 26 reports found the phrase "statistical tilt" in two files and no statement of the time-dependent law (2.2), of Corollary 1.1, of the finite-force identities of Corollary 1.2, or of the tail transfer (2.5). The content of (2.5), confinement at scale $w(t)$, is known. The proof and the constants are new here.
- **Theorem 2.** Tanaka's formula, Lévy's characterisation and the Clark–Ocone formula are standard. The search found no use of a filtration by spatial scale, and no statement of the Brownian martingale part under equal variance. The lower bound in (3.2) is the familiar first-chaos bound.
- **Proposition 3.** Part (a) is the scaling of `Track 285 (1.1)` and `Track 310 Prop 5(1)` read as a dilation of the spectrum. The nested coupling and the octave form of `(O1)` are new as far as the search shows.
- **Not proved:** $\kappa_-=\kappa_+$; `(O1)`, `(O1')`, condition (6.3) of `Track 312`; any narrow-window comparison; the passage from finite families to the full infimum in Proposition 3(b); the delocalisation bound used after Corollary 2.2; Remarks 2.1 and 2.2, which are formal.
- **Not checked:** I read only the opening sections of the sibling reports of this round, so overlap beyond what is stated in §0 is possible. The proofs here have not been refereed or formalised.
