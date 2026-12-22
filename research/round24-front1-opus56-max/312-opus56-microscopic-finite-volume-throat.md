# Track 312 · A purely finite-volume attack on the fluctuation exponent of 3D first-passage percolation

## 0. Verdict

**The existence of $\chi=\lim \log a(L)/\log L$ is not proved here, and neither is $\kappa_-=\kappa_+$.** Both remain open. What follows is a set of statements proved directly at finite distance, a proof that a large family of finite-volume tools cannot suffice, and the exact inequality that is still missing.

| | Statement | Status |
| --- | --- | --- |
| Theorem 1 | Endpoint identities. The local exponent equals $L\,\mathrm{Cov}(T_L,\rho(0)\cos\theta_L)/a(L)^2$, where $\theta_L$ is the departure angle of the geodesic. Also $b'(L)=2\mathbb E[\rho(0)(\cos\theta_L-\cos\theta_{2L})]$. | Proved, exact |
| Theorem 2 | Dilation identity. $b(L)=2L\int_L^{2L}V(s)s^{-2}ds$, where $V(s)=-\mathbb E\int_{\gamma_s}\sigma'(g)\hat g$ is the mean of a line integral along the geodesic. Along any deterministic curve the same integral has mean zero. | Proved, exact |
| Theorem 3 | Dependence on a coupling constant $s$. The non-random fluctuation $E_s(L)=\mathbb ET_s-L\mu_s$ obeys a Harnack inequality uniform in $L$ wherever $\mu_s$ is affine, and a square-root bound wherever $\mu_s$ has a second derivative. The square root is sharp for the convexity used. | Proved |
| Theorem 5 | The average of $T(0,L\omega)$ over the sphere has bounded variance. Hence $b(L)$ can be read off one environment with mean-square error $O(1)$. | Proved from Lean-verified inputs |
| Theorem 6 | If the kernel $f$ is allowed a power tail, however small, then **every** profile $\varphi'(u)=\kappa(u)$ with values in a compact part of $(\frac12,1)$ occurs, up to $O(1)$ in $\varphi=\log a(e^u)$. | Proved |
| Proposition 7 | $\kappa_+-\kappa_-$ equals an explicit infimum over one scale ratio $\ell$. The open inequality $(\star)$ is read off from it. | Equivalence proved, inequality open |
| Proposition 8 | A sufficient condition in terms of influences under distance doubling. | Conditional |
| Lemma 9 | Shear bound for directed models with a velocity cost $\psi$. For $\psi(v)=\lvert v\rvert^q$ with $1<q<2$ the noise rounds off the cusp in the limit shape. | Proved. For $q>2$ there is only numerical evidence |

Theorem 6 is the main negative result. It realizes benchmark 4 (slow drift) inside benchmark 1 (long-range Gaussian) for the undirected isotropic metric $\sigma(f*\mathcal W)$ itself, with $f$ arbitrarily close to any admissible kernel. Theorem 5 is the main positive one. It uses finite range, isotropy and light tails together, and shows that randomness is not the obstruction. What is missing concerns only the deterministic sequence $b(2^j)$.

**One premise of the task could not be confirmed.** It says that a non-quadratic velocity cost ($q\ne2$) alone permits $\kappa_-<\kappa_+$. I found no proof of this, and Section 7.1 gives evidence against the example in the archive. For finite range and for light tails the corresponding statements are proved (Theorem 6, and Track 304, Theorem 2).

The report is organized as follows. Section 1 fixes notation and the inputs. Sections 2 to 5 contain the theorems with proofs. Section 6 states what is missing. Section 7 tests everything against the four benchmark classes. Sections 8 to 10 record failed routes, numerical checks and provenance.

---

## 1. Setting and inputs

**Model.** $\rho=\sigma(g)$, $g=f*\mathcal W$ on $\mathbb R^3$, with $\mathcal W$ white noise. The kernel $f$ is smooth, nonnegative, radial, supported in the unit ball, with positive integral. The response $\sigma$ is $C^2$ with bounded first and second derivatives, $0<\sigma_-\le\sigma\le\sigma_+$, and $\sigma'$ has one strict sign. Put $\Lambda=\sigma_+/\sigma_-$ and
$$T(x,y)=\inf_\gamma\int_\gamma\rho\,ds,\quad T_L=T(0,Le),\quad m(L)=\mathbb ET_L,\quad a(L)=\sqrt{\mathrm{Var}(T_L)},\quad b(L)=2m(L)-m(2L).$$
$\mu$ is the time constant, $E(L)=m(L)-\mu L\ge0$ is the non-random fluctuation and $X(p,q)=T(p,q)-\mu|p-q|$. Constants $c,C$ depend on the model and may change from line to line.

**Elementary facts.** Every minimizing curve $\gamma$ from $x$ to $y$, parametrized by arclength, satisfies
$$\Lambda^{-1}|s-s'|\le|\gamma(s)-\gamma(s')|\le|s-s'|, \tag{1.1}$$
because $\sigma_-|s-s'|\le T(\gamma(s),\gamma(s'))\le\sigma_+|\gamma(s)-\gamma(s')|$. So its length is at most $\Lambda|x-y|$ and it stays in $B(x,\Lambda|x-y|)$. Also $T$ is $\sigma_+$-Lipschitz in each endpoint.

**Cited inputs.** These come from the base package (`Growth.md`, `Scaling.md`, `Orbit.md`, `Indices.md`), where they are Lean-verified for this model. Here $\mu=1$.

* **(F1) Growth.** There are $50/1099<\sigma_0\le\beta_0<1/3$ and $M$ with $c(n/m)^{\sigma_0}\le a(n)/a(m)\le C(n/m)^{\beta_0}$ for $n\ge m\ge M$.
* **(F2) Tails.** $\mathbb P(|X(0,x)|\ge u)\le2\exp(-cu/a(|x|))$ for $|x|\ge M$, $u\ge0$.
* **(F3)** $E(n)\asymp a(n)$. **(F4)** $b(n)\asymp a(n)$, both for $n\ge M$.

**A uniform version of (F2).** Let $\mathfrak M(R)=\sup\{|X(p,q)|:p,q\in B(0,R)\}$. Then for $R\ge M$ and $u\ge C$
$$\mathbb P(\mathfrak M(R)\ge u)\le CR^6\exp(-cu/a(R)). \tag{1.2}$$
Indeed $X$ is Lipschitz in both endpoints, so a net of unit mesh with $CR^6$ pairs suffices. For a pair at distance $d\ge M$ use (F2) and $a(d)\le Ca(R)$ from (F1). For $d<M$ the variable is bounded. By stationarity the same bound holds for balls with any centre.

The upper growth index $\kappa_+$ is the infimum of the $\beta$ for which there are $C,M'$ with $a(n)\le C(n/m)^\beta a(m)$ for all $n\ge m\ge M'$. The lower index $\kappa_-$ is defined symmetrically from below. By (F1), $50/1099<\kappa_-\le\kappa_+<1/3$. If they agree, $\chi$ exists and equals both.

---

## 2. Exact identities at finite distance

### 2.1 Moving the endpoint

For $r>0$ let $\theta_r$ be the angle at $0$ between $e$ and the initial tangent of the minimizing curve from $0$ to $re$. Let $H_r=\{x\cdot e=r\}$, let $z_r$ be a minimizer of $T(0,\cdot)$ on $H_r$, and let $m_{\mathrm{pl}}(r)=\mathbb E\,T(0,H_r)$.

**Theorem 1.** *Let $\rho$ be a random $C^2$ density with $\sigma_-\le\rho\le\sigma_+$ whose law is invariant under all isometries of $\mathbb R^3$. For almost every $r>0$ the minimizing curve from $0$ to $re$ is almost surely unique, and*

1. $m'(r)=\mathbb E[\rho(0)\cos\theta_r]$ *and* $b'(r)=2\,\mathbb E[\rho(0)(\cos\theta_r-\cos\theta_{2r})]$;
2. $(a^2)'(r)=2\,\mathrm{Cov}(T_r,\rho(0)\cos\theta_r)$;
3. $\mathbb E[\rho(0)^2\sin^2\theta_r]+\mathrm{Var}(\rho(0)\cos\theta_r)=\mathbb E[\rho(0)^2]-m'(r)^2$;
4. $m_{\mathrm{pl}}'(r)=\mathbb E[\rho(z_r)]$. *This part needs no invariance of the law.*

*The functions $m,b,a^2,m_{\mathrm{pl}}$ are locally Lipschitz, so the identities may be integrated.*

*Proof.* Fix a realization and put $u=T(0,\cdot)$. Suppose $u$ is differentiable at $x\ne0$, and let $\gamma$ be a minimizing curve from $0$ to $x$ of length $\ell$. Then $u(x)-u(\gamma(\ell-h))=\int_{\ell-h}^{\ell}\rho(\gamma)ds$ gives $\nabla u(x)\cdot\gamma'(\ell)=\rho(x)$. On the other hand $|u(x+v)-u(x)|\le T(x,x+v)\le(\rho(x)+o(1))|v|$ gives $|\nabla u(x)|\le\rho(x)$. Equality in Cauchy–Schwarz yields
$$\nabla u(x)=\rho(x)\gamma'(\ell). \tag{2.1}$$
The terminal tangent is therefore determined. The geodesic equation has locally Lipschitz coefficients since $\rho\in C^2$, so $\gamma$ is unique.

By Rademacher and Fubini, for almost every $x$ the function $u$ is almost surely differentiable at $x$. The probability of this event depends only on $|x|$, so it equals one for almost every $r=|x|$ and every direction. For such $r$ the difference quotients of $r\mapsto u(re)$ are bounded by $\sigma_+$. Dominated convergence and (2.1) give $m'(r)=\mathbb E[\rho(re)\cos\theta'_r]$, where $\theta'_r$ is the angle between $e$ and the terminal tangent, and in the same way $(\mathbb ET_r^2)'=2\mathbb E[T_r\rho(re)\cos\theta'_r]$.

The isometry $x\mapsto re-x$ preserves the law. Applied to the reversed curve it maps the terminal tangent at $re$ to the initial tangent at $0$. Hence $(T_r,\rho(re),\theta'_r)$ and $(T_r,\rho(0),\theta_r)$ have the same law. This proves 1 and 2. Part 3 follows from $\mathbb E|\nabla u(re)|^2=\mathbb E\rho(0)^2$ on splitting $\nabla u$ into its component along $e$ and the rest.

For 4 let $w(r)=\min_{H_r}u$. Then $w(r+h)\le u(z_r+he)\le w(r)+(\rho(z_r)+o(1))|h|$, so $w'(r)\le\rho(z_r)$ at every point of differentiability. Conversely, let $\gamma$ be a minimizing curve to $z_r$. It meets $H_r$ only at its end, since an earlier visit would be cheaper. Hence its first hitting point of $H_{r-h}$ tends to $z_r$ as $h\downarrow0$, and the remaining piece has length at least $h$. This gives $w(r-h)\le w(r)-(\rho(z_r)-o(1))h$, so $w'(r)\ge\rho(z_r)$. Take expectations. $\square$

**Corollary 1.1 (the exponent as a logarithmic average).** *For $R\ge r\ge M$,*
$$\log\frac{a(R)}{a(r)}=\int_r^R\frac{s\,\mathrm{Cov}(T_s,\rho(0)\cos\theta_s)}{a(s)^2}\,\frac{ds}s,\qquad
\log\frac{b(R)}{b(r)}=\int_r^R\frac{2s\,\mathbb E[\rho(0)(\cos\theta_s-\cos\theta_{2s})]}{b(s)}\,\frac{ds}s. \tag{2.2}$$
*So $\chi$ exists if and only if the logarithmic average of either integrand converges.*

The first formula uses nothing but Theorem 1. The second uses (F4) to pass from $b$ to $a$. It is the continuous form of the dyadic criterion in `Orbit.md`, with the summand identified as the rate at which the departure direction of the geodesic changes when the target is moved from $s$ to $2s$.

**Corollary 1.2 (relaxation rates).** *There are $K,c,C$ such that for all large $r$*
$$\frac1r\int_r^{Kr}\mathbb E\big[\rho(0)\,|\cos\theta_s-\cos\theta_{2s}|\big]ds\ \ge\ c\,\frac{a(r)}r,\qquad
\Big|\frac1r\int_r^{2r}\mathbb E[\rho(z_s)]\,ds-\mu\Big|\le C\,\frac{a(r)\log r}r .$$

*Proof.* By (F1) and (F4), $b(Kr)\ge c'K^{\sigma_0}a(r)$ and $b(r)\le C'a(r)$. Take $K$ large and use part 1. For the second estimate, $m_{\mathrm{pl}}(r)\le m(r)\le\mu r+Ca(r)$. Also $T(0,H_r)\ge\mu r-\mathfrak M(Cr)$, and $\mathbb E\,\mathfrak M(Cr)\le Ca(r)\log r$ by (1.2). $\square$

So the mean density at the first point of a distant plane reached from $0$ equals the time constant in the averaged sense, with a correction governed by the fluctuations. By part 3 the mean square slope (the left side there) falls short of $\mathbb E\rho(0)^2-\mu^2$ by exactly $2\mu E'(r)+E'(r)^2$. This is a rigorous isotropic form of the finite-size correction of Krug and Meakin.

**What this does not give.** The identities hold for every isotropic elliptic density, including all the decoys of Theorem 6. They express the local exponent. They do not prevent it from drifting. The counterpart for directed models with noise that is white in time is Theorem 1(a) of Track 293.

### 2.2 Changing the correlation length

For $\lambda>0$ let $f_\lambda(x)=\lambda^{3/2}f(\lambda x)$. Then $f_\lambda*\mathcal W$ has the law of $g(\lambda\,\cdot)$. Put
$$\dot f=\partial_\lambda f_\lambda|_{\lambda=1}=\tfrac32f+x\cdot\nabla f,\qquad \hat g=\dot f*\mathcal W .$$
With $\mathcal C=f*f$ the covariance of $g$, we have $\mathrm{Cov}(g(x),\hat g(y))=\frac12\,z\cdot\nabla\mathcal C(z)$ at $z=x-y$. This function and its gradient vanish at $z=0$. So **at each fixed point $\hat g(x)$ is independent of $(g(x),\nabla g(x))$**, and $\mathbb E\int_\Gamma\sigma'(g)\hat g\,ds=0$ for every deterministic curve $\Gamma$.

**Theorem 2.** *For almost every $L$, with $\gamma_L$ the minimizing curve from $0$ to $Le$,*
$$V(L):=m(L)-Lm'(L)=-\,\mathbb E\int_{\gamma_L}\sigma'(g)\,\hat g\,ds, \tag{2.3}$$
*and for every $L$*
$$E(L)=L\int_L^\infty\frac{V(s)}{s^2}\,ds,\qquad b(L)=2L\int_L^{2L}\frac{V(s)}{s^2}\,ds . \tag{2.4}$$
*In particular $L\int_L^{2L}V(s)s^{-2}ds\asymp a(L)$ for large $L$.*

*Proof.* Let $F(\lambda)$ be the passage time from $0$ to $Le$ in the density $\sigma(f_\lambda*\mathcal W)$. This density has the law of $\rho(\lambda\,\cdot)$, so $\mathbb EF(\lambda)=m(\lambda L)/\lambda$. Take $L$ as in Theorem 1, so that $\gamma_L$ is almost surely unique. The field $(\lambda,x)\mapsto f_\lambda*\mathcal W(x)$ is almost surely $C^1$. As $\lambda\to1$ the minimizing curves $\gamma^\lambda$ of the perturbed densities converge to $\gamma_L$ in $C^1$, by compactness of their initial velocities, continuity of the geodesic equation, and uniqueness. Testing with $\gamma_L$ from above and with $\gamma^\lambda$ from below,
$$\int_{\gamma^\lambda}\big(\sigma(f_\lambda*\mathcal W)-\sigma(g)\big)ds\ \le\ F(\lambda)-F(1)\ \le\ \int_{\gamma_L}\big(\sigma(f_\lambda*\mathcal W)-\sigma(g)\big)ds ,$$
so $F'(1)=\int_{\gamma_L}\sigma'(g)\hat g\,ds$. The difference quotients are dominated by $\Lambda L\|\sigma'\|_\infty$ times the supremum of $|\partial_\lambda(f_\lambda*\mathcal W)|$ over $|x|\le\Lambda L$, $\lambda\in[\frac12,2]$, which is integrable. Differentiating $m(\lambda L)/\lambda$ at $\lambda=1$ gives $Lm'(L)-m(L)$, and (2.3) follows.

Since $(m(s)/s)'=-V(s)/s^2$ and $m(s)/s\to\mu$, integration over $[L,\infty)$ and over $[L,2L]$ gives (2.4). The last claim is (F4). $\square$

The identity isolates what the geodesic does. A fixed curve collects nothing on average from the dilation field $\hat g$. The geodesic collects, over each dyadic range of distances, a total of exactly the order of the fluctuations. Integrating by parts once more in $\hat g$ gives formally $V=-\frac12\iint z\cdot\nabla\mathcal C(z)\,\mathbb E[D^2_{xy}T]\,dx\,dy$, $z=x-y$, a second variation that must include the jumps of the geodesic. I do not use this form.

**Remark (uniqueness and isotropy are not needed in Theorem 2).** Fix a realization. The cost $\int_\gamma\sigma(f_\lambda*\mathcal W)ds$ has a second derivative in $\lambda$ that is bounded uniformly over the curves of length at most $\Lambda L$ from $0$ to $Le$. So $F$ is semiconcave near $\lambda=1$, and $F'(1^+)\le\int_\gamma\sigma'(g)\hat g\,ds\le F'(1^-)$ for every minimizing curve $\gamma$. If $m$ is differentiable at $L$, then $\mathbb EF'(1^+)=\mathbb EF'(1^-)$, and equality holds almost surely. Hence (2.3) is true at every $L$ where $m$ is differentiable, with any measurable choice of the minimizing curve. The argument is the same for $\rho(x)N(dx)$ with an arbitrary norm $N$.

**What this does not give.** Theorem 2 holds for any smooth covariance with $\dot f\in L^2$, so it too is satisfied by all the decoys of Theorem 6. Its counterpart for directed white-in-time noise is the mean virial identity in Theorem 4(2) of Track 304.

---

## 3. How the non-random fluctuation depends on a coupling constant

To compare fluctuations at two block scales one has to change the law of the environment and control $E(L)$ or $b(L)$ uniformly in $L$. This section determines what convexity alone gives. The mechanism is old (Hammersley and Welsh differentiate the time constant in a weight shift). The uniform statements for $E_s(L)$ below did not turn up in a search of the archive.

**Setting.** Let $J$ be an open interval and $\rho_s=\rho_A+s\rho_B$, $s\in J$, where $\rho_A,\rho_B$ are bounded random functions whose joint law is invariant under translations along $e$. Assume $\rho_s$ is bounded above and away from zero, uniformly for $s$ in compact parts of $J$. Write $T_s$ for the passage times, $m_s(L)=\mathbb ET_s(0,Le)$, $\mu_s=\lim m_s(L)/L$ and $E_s(L)=m_s(L)-L\mu_s$. No isotropy, independence or tail assumption is made. The same statements and proofs hold on $\mathbb Z^d$ with edge weights $t_e+s\tau_e$.

For each curve the cost is affine in $s$, so $T_s$ and $m_s(L)$ are concave in $s$. By subadditivity $\mu_s=\inf_Lm_s(L)/L$. Hence $\mu_s$ is concave and $E_s(L)\ge0$. If $\gamma_s$ is any measurable choice of minimizing curve for $T_s(0,Le)$, then $T_{s'}\le T_s+(s'-s)\int_{\gamma_s}\rho_B$, so
$$q_s(L):=\mathbb E\int_{\gamma_s}\rho_B\,ds\quad\text{is a supergradient of } m_{\,\cdot}(L)\text{ at }s. \tag{3.1}$$

**Theorem 3.**

1. *(Affine faces.) If $\mu_s$ is affine on $(\alpha,\beta)\subset J$, then for all $\alpha<s<s'<\beta$ and **all** $L>0$*
$$\frac{\beta-s'}{\beta-s}\,E_s(L)\ \le\ E_{s'}(L)\ \le\ \frac{s'-\alpha}{s-\alpha}\,E_s(L), \tag{3.2}$$
*where a ratio is read as $1$ if the endpoint in it is infinite.*
2. *(Second-order points.) Suppose $\mu_s\ge\mu_{s_0}+p(s-s_0)-\frac K2(s-s_0)^2$ for $|s-s_0|\le\delta_0$, with $K>0$. If $2E_{s_0}(L)\le KL\delta_0^2$, then*
$$|q_{s_0}(L)-pL|\le\sqrt{2KL\,E_{s_0}(L)},\qquad \sqrt{E_s(L)}\le\sqrt{E_{s_0}(L)}+\sqrt{KL/2}\,|s-s_0|\quad(|s-s_0|\le\delta_0). \tag{3.3}$$
*The hypothesis holds, with some $K$ and $\delta_0$, at Lebesgue-almost every $s_0\in J$.*
3. *(Mean square, without regularity.) For a compact interval $I\subset J$ there is $C_I$ with*
$$\int_I|q_s(L)-L\mu'_s|^2\,ds\le C_I\,L\,\sup_{s\in I}E_s(L)\qquad\text{for all }L>0. \tag{3.4}$$

*Proof.* 1. On $(\alpha,\beta)$ the function $E_{\,\cdot}(L)$ is concave minus affine, hence concave, and it is nonnegative. Such a function $h$ satisfies $h(s)\ge\frac{s-\alpha}{s'-\alpha}h(s')$ and $h(s')\ge\frac{\beta-s'}{\beta-s}h(s)$. If $\alpha=-\infty$ it is nonincreasing and if $\beta=\infty$ it is nondecreasing.

2. By (3.1), $m_s(L)\le m_{s_0}(L)+q_{s_0}(L)(s-s_0)$. Subtract $L$ times the lower bound for $\mu_s$:
$$0\le E_s(L)\le E_{s_0}(L)+(q_{s_0}(L)-pL)(s-s_0)+\tfrac{KL}2(s-s_0)^2. \tag{3.5}$$
Let $d=|q_{s_0}(L)-pL|$ and choose $s-s_0=\mp t$ with the sign that makes the linear term $-dt$. Then $d\le E_{s_0}(L)/t+KLt/2$ for $0<t\le\delta_0$. The choice $t=\sqrt{2E_{s_0}(L)/(KL)}\le\delta_0$ gives the first bound (let $t\downarrow0$ if $E_{s_0}(L)=0$). Insert it in (3.5) and complete the square to get the second. A finite concave function on an interval has a second-order Taylor expansion at almost every point, which gives the hypothesis with $p=\mu'_{s_0}$, $K=|\mu''_{s_0}|+1$ and small $\delta_0$.

3. Put $h=E_{\,\cdot}(L)=m_{\,\cdot}(L)-L\mu_{\,\cdot}$ on $I$. Both terms are concave with derivatives bounded by $C_1L$, since the minimizing curves have length at most $CL$ and $\rho_B$ is bounded. So $h'$ exists almost everywhere, equals $q_s(L)-L\mu'_s$ there, satisfies $|h'|\le2C_1L$ and has total variation at most $4C_1L$. Integrating by parts, $\int_Ih'^2ds=[hh']_{\partial I}-\int_Ih\,dh'\le8C_1L\sup_Ih$. $\square$

**Example 3.1 (a wall of any strength).** Let $\rho$ be the isotropic density and $\rho_s=\rho\,(1+s\mathbf 1_{\{x_2<0\}})$ for $s>-1$, with trips along the interface from $0$ to $Le_1$. For $s\ge0$ we have $\mu_s=\mu$. The lower bound is clear. For the upper bound start and end with straight segments of length $h_L=\sqrt{La(L)}\log L$ in the direction $e_2$. The unrestricted geodesic between the shifted endpoints stays in $\{x_2>0\}$ off an event of probability $O(L^{-10})$, by (1.2) and the ellipsoid estimate (4.4) below, and $h_L=o(L)$. So (3.2) with $\alpha=0$, $\beta=\infty$ gives
$$E_{s'}(L)\le E_s(L)\le\frac s{s'}\,E_{s'}(L)\qquad(0<s'<s,\ L>0).$$
All wall strengths have the same non-random fluctuation up to a constant independent of $L$, whether or not any exponent exists. The same holds for a repulsive line defect.

**Example 3.2 (length of geodesics).** Take $\rho_A=\rho$ and $\rho_B=1$. For each $s>-\sigma_-$ the density $\rho+s=(\sigma+s)(g)$ belongs to the same class of models. So (F1) and (F3) apply to each of them, and $q_s(L)$ is the expected Euclidean length $\mathbb E|\gamma_s|$ of the geodesic. For almost every $s$,
$$\big|\,\mathbb E|\gamma_s|-L\mu'_s\,\big|\le C_s\sqrt{L\,a_s(L)}\ \le\ C_s\,L^{2/3-\varepsilon}\qquad\text{for all large }L .$$

**Remark 3.3 (the square root is sharp for these axioms).** Let $\delta_j=2^{-j}$, let $j(L)$ be nondecreasing with $\delta_{j(L)}^2\asymp L^{\chi-1}$, and put
$$u_L(s)=L\min_{t\in\delta_{j(L)}\mathbb Z}\big(\tfrac{t^2}2-ts\big).$$
Each $u_L$ is concave in $s$. Since $u_L/L$ is nonincreasing in $L$, $u_L$ is subadditive in $L$. The limit of $u_L/L$ is $\mu_s=-s^2/2$ and $E_s(L)=\frac L2\mathrm{dist}(s,\delta_{j(L)}\mathbb Z)^2$, whose maximum is of order $L^\chi$. At a midpoint between two grid points $E_s(L)=\frac L8\delta_j^2$, and the extreme supergradients differ from $L\mu'_s$ by exactly $\frac L2\delta_j=\sqrt{2L\,E_s(L)}$. This is equality in (3.3) with $K=1$. So **concavity in a coupling together with subadditivity in $L$ cannot control the response better than $\sqrt{L\,E(L)}$**, whereas a comparison of exponents needs a response of order $E(L)L^{o(1)}$.

**Remark 3.4 (why block comparison is not on an affine face).** Part 1 is precisely the bounded response one would like to have between block laws at two scales. The obstruction is that $\mu_s$ is not affine along such paths, even when the endpoints agree. If $A$ and $B$ are independent copies of one i.i.d. nondegenerate weight field on $\mathbb Z^d$, the interpolation $(1-s)A+sB$ has the same law at $s=0$ and $s=1$. At $s=\frac12$ the weights are strictly less variable and the time constant is strictly larger, by the strict inequality of van den Berg and Kesten for useful laws. Adding a compensating shift $\psi(s)$ to restore a constant speed requires a convex $\psi$, which destroys the concavity on which (3.2) rests. This is the static form of the speed-matching obstruction found in Track 305.

---

## 4. Rotational averages: randomness is not the obstruction

Here all structural hypotheses are used at once: finite range, isotropy (through the quadratic excess of the Euclidean norm), exponential tails, and $\kappa_+<1/3$. Normalize $\mu=1$.

### 4.1 Confinement at all intermediate distances

For $p,q\in\mathbb R^3\setminus\{0\}$, projecting $q-p$ onto the direction of $q$ gives
$$|p|+|q-p|-|q|\ \ge\ |p|\,(1-\cos\angle(p,q))\ \ge\ \tfrac2{\pi^2}\,|p|\,\angle(p,q)^2. \tag{4.1}$$
If $p$ lies on a minimizing curve from $0$ to $q$, then $T(0,p)+T(p,q)=T(0,q)$, that is
$$|p|+|q-p|-|q|=X(0,q)-X(0,p)-X(p,q). \tag{4.2}$$

**Lemma 4.** *There are $h_0,s_0,c,C$ such that for all $s\ge s_0$, $h\ge h_0$ and all $x\in\mathbb R^3$, with probability at least $1-Cs^{-ch^2}$ every point $z$ with $s\le|z|\le2s$ on every minimizing curve from $0$ to $x$ satisfies*
$$\angle(z,x)\le h\,\sqrt{\log s}\,\sqrt{a(s)/s}. \tag{4.3}$$

*Proof.* Let $\Theta$ be the right side of (4.3). If $|x|<s/\Lambda$ there is no such $z$.

*Case $s/\Lambda\le|x|\le8s$.* By (4.1) and (4.2), an angle $\angle(z,x)\ge\Theta$ forces $3\mathfrak M(8s)\ge\frac2{\pi^2}s\Theta^2=c\,h^2(\log s)\,a(s)$. By (1.2) this has probability at most $Cs^6e^{-c'h^2\log s}$.

*Case $|x|>8s$.* Put $y_0=z$. Let $J$ be the largest integer with $2^J|z|\le|x|$. For $1\le j\le J$ let $y_j$ be the first point of the curve after $y_{j-1}$ with $|y_j|=2^j|z|$, and let $y_{J+1}=x$. Then $\angle(z,x)\le\sum_{j=0}^J\angle(y_j,y_{j+1})$. If $\angle(z,x)\ge\Theta$, some $j$ has $\angle(y_j,y_{j+1})\ge c_12^{-j/6}\Theta$, where $c_1=1-2^{-1/6}$. All points involved lie in $B(0,2^{j+2}s)$ and $|y_j|\ge2^js$. So (4.1), (4.2) for the pair $y_j,y_{j+1}$ and (F1) with $\beta_0<1/3$ give
$$3\mathfrak M(2^{j+2}s)\ \ge\ c\,2^{j}s\,2^{-j/3}\Theta^2=c\,2^{2j/3}h^2(\log s)\,a(s)\ \ge\ c'\,2^{j/3}h^2(\log s)\,a(2^{j+2}s).$$
By (1.2) this has probability at most $C(2^js)^6\exp(-c\,2^{j/3}h^2\log s)$. For $h\ge h_0$ the sum over $j\ge0$ is at most $Cs^{-ch^2}$. $\square$

For a trip between two points $p,q$ with $|p-q|\le L$, (4.2) and (1.2) show in the same way that, off an event of probability $CL^{-10}$, each point $z$ of every minimizing curve satisfies $|p-z|+|z-q|-|p-q|\le Ca(L)\log L$, and therefore
$$\mathrm{dist}(z,[p,q])\le C\sqrt{L\,a(L)\log L}. \tag{4.4}$$

### 4.2 The spherical average has bounded variance

Put $U_r=\frac1{4\pi}\int_{S^2}T(0,r\omega)\,d\omega$. By isotropy $\mathbb EU_r=m(r)$.

**Theorem 5.** $\sup_{r\ge1}\mathrm{Var}(U_r)<\infty$.

*Proof.* Let $s_k=2^k$ and $\delta_k=\sqrt{a(s_k)/s_k}$. Partition $S^2$ into $N_k\le C\delta_k^{-2}$ Borel sets $A_{k,i}$ of diameter at most $\delta_k$. For $k\ge k_0$ let $B_{k,i}=\{z:s_k\le|z|<s_{k+1},\ z/|z|\in A_{k,i}\}$, and let $B_0=\{|z|<2^{k_0}\}$. The restrictions of $\mathcal W$ to these blocks are independent, and $U_r$ depends on finitely many of them. Let a superscript $(B)$ mean that the noise in $B$ has been replaced by an independent copy. The Efron–Stein inequality gives
$$\mathrm{Var}(U_r)\le\tfrac12\sum_B\mathbb E\big(U_r-U_r^{(B)}\big)^2 .$$

*Influence of one block.* Resampling $B$ changes the density only in $B^+=\{z:\mathrm{dist}(z,B)\le1\}$. For $B=B_0$, following a minimizing curve from its last exit from $B_0^+$ shows that every $T(0,x)$ changes by at most $\sigma_+(2^{k_0}+1)$. Now let $B=B_{k,i}$. If $T^{(B)}(0,x)>T(0,x)$, a minimizing curve $\gamma$ for $T(0,x)$ meets the closure of $B^+$. Let $p,q$ be its first and last points there. Replacing the part of $\gamma$ between $p$ and $q$,
$$T^{(B)}(0,x)\le T(0,x)-T(p,q)+T^{(B)}(p,q)=T(0,x)+X^{(B)}(p,q)-X(p,q).$$
With the symmetric inequality this gives
$$|T(0,x)-T^{(B)}(0,x)|\le(M_B+M_B^{(B)})\,\mathbf 1\{\text{a minimizing curve of }T(0,x)\text{ or }T^{(B)}(0,x)\text{ meets }\overline{B^+}\},$$
where $M_B=\sup\{|X(p,q)|:p,q\in\overline{B^+}\}$. Let $G_B$ be the fraction of $\omega\in S^2$ for which some minimizing curve from $0$ to $r\omega$ meets $\overline{B^+}$. Then $|U_r-U_r^{(B)}|\le(M_B+M_B^{(B)})(G_B+G_B^{(B)})$, and by Hölder
$$\mathbb E(U_r-U_r^{(B)})^2\le16\,\|M_B\|_{L^4}^2\,\|G_B\|_{L^4}^2 .$$

*The two factors.* Write $s=s_k$. By (1.2), $\|M_B\|_{L^4}\le Ca(s)\log s$. For $G_B$, note that $\delta_k\gg1/s$. If the curve to $r\omega$ meets $\overline{B^+}$ at $z$, then $z/|z|$ is within $2\delta_k$ of $A_{k,i}$. So either $\omega$ is within $(2+h\sqrt{\log s}\,C)\delta_k$ of $A_{k,i}$, or (4.3) fails on one of three dyadic shells near $s$. The first set of $\omega$ has measure at most $C_h(\log s)\delta_k^2$. The measure $G'$ of the second set lies in $[0,1]$ and $\mathbb E(G')^4\le\mathbb EG'\le Cs^{-ch^2}$. Fix $h$ so large that $ch^2\ge8$. Since $\delta_k^2=a(s)/s\ge c/s$, we get $\|G_B\|_{L^4}\le C(\log s)\,a(s)/s$.

*Summation.* Uniformly in $r$,
$$\mathrm{Var}(U_r)\le C+C\sum_{k\ge k_0}N_k\,\big(a(s_k)\log s_k\big)^2\Big(\frac{a(s_k)\log s_k}{s_k}\Big)^2\le C+C\sum_{k\ge k_0}\frac{a(s_k)^3(\log s_k)^4}{s_k}<\infty,$$
because $a(s)^3/s\le Cs^{3\beta_0-1}$ and $\beta_0<1/3$. $\square$

In dimension $d$ the same computation converges as soon as $\kappa_+<\frac{d-1}{d+3}$. For $d=3$ the threshold is $1/3$, the bound supplied by (F1), with nothing to spare. For $d=2$ it is $1/5$, below the planar value $1/3$.

**Corollary 5.1 (the saving is visible in one environment).** *Let*
$$\mathcal B_L=\frac1{4\pi}\int_{S^2}\big[T(0,L\omega)+T(L\omega,2L\omega)-T(0,2L\omega)\big]d\omega\ \ge0 .$$
*Then $\mathbb E\mathcal B_L=b(L)$ and $\sup_L\mathrm{Var}(\mathcal B_L)<\infty$. Almost surely $|\mathcal B_{2^j}-b(2^j)|\le j$ for all large $j$. So almost surely $\mathcal B_{2^j}/b(2^j)\to1$, and $\chi$ exists if and only if $\frac1j\log_2\mathcal B_{2^j}$ converges in almost every single environment.*

*Proof.* The mean is $b(L)$ by isotropy and stationarity. Theorem 5 covers the first and third terms. For $U'_L=\frac1{4\pi}\int T(L\omega,2L\omega)d\omega$ write the variance as a double integral of covariances. Let $\phi$ be the angle between $\omega$ and $\omega'$, and let $h_L=C\sqrt{La(L)\log L}$ be the radius in (4.4). If $\phi\ge C'h_L/L$, the passage times restricted to the $h_L$-neighbourhoods of the two segments are independent. They agree with the original ones off an event of probability $CL^{-10}$, and all variables are $O(L)$. So the covariance is $O(L^{-3})$. Pairs with smaller $\phi$ have measure $C(h_L/L)^2$ and covariance at most $a(L)^2$. Hence $\mathrm{Var}(U'_L)\le CL^{-3}+Ca(L)^3(\log L)/L\to0$. Chebyshev's inequality and $\sum_jj^{-2}<\infty$ give the almost sure bound. By (F1) and (F4), $b(2^j)$ grows like a power of $2^j$, so the ratio tends to one. $\square$

**What this gives and what it does not.** The estimate of $b(L)$ from one sample has error $O(1)$ in mean square, while $b(L)\to\infty$ like a power. So nothing random stands between us and $\chi$: the open question concerns the deterministic numbers $b(2^j)$ alone. Theorem 5 is false for the long-range decoys of Section 5, where $\mathrm{Var}(U_r)\asymp a(r)^2$. But it is compatible with a drifting exponent below $1/3$, so it cannot settle existence.

**Relation to the archive.** For lattice models, Theorem A of the *Chorus* manuscript gives a stronger result: the average over normals converges to a stationary height. *Arcs* gives a different single-environment criterion on one circle. The point here is a short proof in the isotropic model from Lean-verified inputs, and the application to $b(L)$.

---

## 5. Without compact support every slow drift occurs

**Theorem 6.** *Let $\frac12<\kappa_1\le\kappa_2<1$ and let $\kappa:[0,\infty)\to[\kappa_1,\kappa_2]$ be any measurable function. There is a smooth, positive, radial $F\in L^2(\mathbb R^3)$, with $|\nabla^jF(x)|\le C_j(1+|x|)^{-j}F(x)$, such that the following holds. Let $f_0$ be zero or any admissible kernel, let $\varepsilon>0$, and let $\sigma$ be an admissible response. In the model $\rho=\sigma\big((f_0+\varepsilon F)*\mathcal W\big)$,*
$$\sup_{L\ge1}\Big|\log a(L)-\int_0^{\log L}\kappa(v)\,dv\Big|<\infty. \tag{5.1}$$

For instance $\kappa(v)=\kappa_0+\delta\sin\log(1+v)$ gives $\liminf\frac{\log a(L)}{\log L}<\limsup\frac{\log a(L)}{\log L}$, and alternating $\kappa$ between $\kappa_1$ and $\kappa_2$ on longer and longer intervals gives $\kappa_-=\kappa_1<\kappa_+=\kappa_2$. As $\varepsilon\downarrow0$ the kernel tends to $f_0$ in $L^2$ and in every $C^j$. The only hypothesis of the model that is dropped is the compact support of $f$.

### 5.1 Proof

We may assume $\sigma'>0$. Set $\gamma=2(1-\kappa)\in[\gamma_1,\gamma_2]\subset(0,1)$, $\Gamma(u)=\int_0^u\gamma$ for $u\ge0$, and $S(r)=\exp(-\Gamma(\log^+r))$. Then $S$ is nonincreasing and
$$(r/r')^{\gamma_1}\ \le\ S(r')/S(r)\ \le\ (r/r')^{\gamma_2}\qquad(1\le r'\le r). \tag{5.2}$$
Let $\eta\in C_c^\infty(B(0,2))$ be radial and nonnegative with $\eta\ge1$ on $B(0,1)$, and
$$F(x)=\int_1^\infty R^{-3/2}S(R)^{1/2}\,\eta(x/R)\,\frac{dR}R=\sum_{k\ge0}F_k(x),$$
where $F_k$ is the integral over $[2^k,2^{k+1}]$. Then $F_k$ is supported in $|x|\le2^{k+2}$ and $\|F_k\|_{L^2}\le C\epsilon_k$ with $\epsilon_k:=S(2^k)^{1/2}\le2^{-\gamma_1k/2}$. After rescaling lengths by $2^k$ and values by $\epsilon_k$, the fields $F_k*\mathcal W$ have uniformly smooth covariances. The integral is dominated by $R$ of order $1+|x|$, so
$$F(x)\asymp(1+|x|)^{-3/2}S(|x|)^{1/2}. \tag{5.3}$$
In particular $F\in L^2$, the derivative bounds hold, and $g=(f_0+\varepsilon F)*\mathcal W$ is a smooth stationary isotropic Gaussian field. Constants below may depend on $f_0,\varepsilon,\sigma$.

**Step 1: the covariance.** Let $\mathcal C=(f_0+\varepsilon F)*(f_0+\varepsilon F)$. Then
$$c\,S(|x|)\le\mathcal C(x)\le C\,S(|x|)\qquad(x\in\mathbb R^3). \tag{5.4}$$
For $r=|x|\ge1$ the lower bound comes from $\{r\le|y|\le2r\}$, where $F(y)F(x-y)\ge cr^{-3}S(r)$. For $r\le1$ it comes from the unit ball. For the upper bound let $r\ge1$ and consider first $F*F$.

* On $|y|\le r/2$ use $F(x-y)\le Cr^{-3/2}S(r)^{1/2}$ and $\int_{|y|\le r/2}F\le C\int_0^r(1+t)^{1/2}S(t)^{1/2}dt\le Cr^{3/2}S(r)^{1/2}$, which follows from (5.2) and $\gamma_2<1$. The region $|x-y|\le r/2$ is the same.
* On the rest use Cauchy–Schwarz and $\int_{|y|\ge r/2}F^2\le C\int_{r/2}^\infty S(t)\frac{dt}{1+t}\le CS(r)/\gamma_1$.

The term $f_0*f_0$ has compact support. Finally $f_0*F(x)\le Cr^{-3/2}S(r)^{1/2}\le CS(r)$, since $S(r)\ge r^{-1}$.

**Step 2: upper bound.** For almost every $L$ the geodesic $\gamma_L$ is almost surely unique, and the Malliavin derivative of $T_L$ is $y\mapsto\int_{\gamma_L}\sigma'(g(x))f(x-y)ds(x)$ with $f=f_0+\varepsilon F$. Its squared $L^2$ norm is
$$\|DT_L\|^2=\int_{\gamma_L}\int_{\gamma_L}\sigma'(g(x))\sigma'(g(x'))\,\mathcal C(x-x')\,ds\,ds'.$$
By (1.1), (5.4) and (5.2) it is at most
$$CL\int_0^{\Lambda L}S(v/\Lambda)\,dv\le CL\Big(1+S(L)\int_1^L(L/v)^{\gamma_2}dv\Big)\le CL^2S(L), \tag{5.5}$$
using $L\,S(L)\ge L^{1-\gamma_2}\ge1$. This bound holds surely. The Gaussian Poincaré inequality gives $\mathrm{Var}(T_L)\le CL^2S(L)$.

**Step 3: the geodesic does not live at extreme values of $g$.** *There is $M_0$ such that for large $L$ the expected length of $\gamma_L\cap\{|g|\le M_0\}$ is at least $L/2$.*

Write $g=\sum_kg_k$ with $g_0=(f_0+\varepsilon F_0)*\mathcal W$ and $g_k=\varepsilon F_k*\mathcal W$ for $k\ge1$. Let $\delta=\gamma_1/4$ and $M_k=(1-2^{-\delta})2^{-\delta k}M$, so that $\sum_kM_k=M$. If $|g(x)|>M$ then $|g_k(x)|>M_k$ for some $k$. Partition $\mathbb R^3$ into cubes of side $2^k$. Call a cube *$k$-bad* if $|g_k|>M_k$ somewhere on it. By the uniform regularity of the rescaled layers, the probability $p_k$ of being $k$-bad satisfies
$$p_k\le C\exp(-cM_k^2/\epsilon_k^2)\le C\exp(-c'M^22^{\gamma_1k/2}). \tag{5.6}$$
Badness is a function of the noise within distance $2^{k+2}$ of the cube. So the cubes split into $K_0=16^3$ classes, within each of which badness is independent.

The geodesic has length at most $\Lambda L$. It meets at most $n_k=\lceil C(1+L2^{-k})\rceil$ cubes of side $2^k$. These form a connected set (with respect to touching) containing the cube of the origin. By (1.1) the geodesic has length at most $C2^k$ inside any one of them. Let $Z_k$ be the maximal number of $k$-bad cubes in a connected set of at most $n_k$ cubes containing the cube of the origin. There are at most $e^{C_an}$ connected sets of size $n$. Counting bad cubes in one class, for $0<\theta<1$ with $eK_0p_k\le\theta$,
$$\mathbb P(Z_k\ge\theta n_k)\le K_0e^{C_an_k}\Big(\frac{eK_0p_k}\theta\Big)^{\theta n_k/K_0}.$$
Choose $\theta_k=4K_0(C_a+1)/\log(1/p_k)$. For $M$ large, $eK_0p_k/\theta_k\le p_k^{1/2}$, and the right side is at most $K_0e^{-n_k}$. The same probability is at most $\mathbb P(Z_k\ge1)\le Cn_k^3p_k$. Taking the geometric mean of the two bounds,
$$\mathbb EZ_k\le n_k\big(\theta_k+C\sqrt{p_k}\big)\le C\,n_k\,M^{-2}2^{-\gamma_1k/2}.$$
For $2^k\le L$ the expected length of $\gamma_L$ in $k$-bad cubes is therefore at most $CLM^{-2}2^{-\gamma_1k/2}$. For $2^k>L$ only boundedly many cubes can be met, and the expected length is at most $\Lambda L\cdot Cp_k$. Summing over $k$, the expected length of $\gamma_L\cap\{|g|>M\}$ is at most $CM^{-2}L$. This is at most $L/2$ for a suitable $M=M_0$. Since $\gamma_L$ has length at least $L$, the claim follows.

**Step 4: lower bound.** Let $\nu_L$ be the positive measure $\mathbb E[\sigma'(g)\,\mathcal H^1|_{\gamma_L}]$. The projection of $T_L$ onto the first Wiener chaos is $\mathcal W(\mathbb E\,DT_L)$, and $\mathbb EDT_L(y)=\int f(x-y)\nu_L(dx)$. Hence
$$\mathrm{Var}(T_L)\ \ge\ \iint\mathcal C(x-x')\,\nu_L(dx)\,\nu_L(dx')\ \ge\ c\,S(2\Lambda L)\,\nu_L(\mathbb R^3)^2, \tag{5.7}$$
because $\nu_L$ lives on $B(0,\Lambda L)$ and (5.4) holds. By Step 3, $\nu_L(\mathbb R^3)\ge\frac L2\min_{|t|\le M_0}\sigma'(t)$. With (5.2) this gives $\mathrm{Var}(T_L)\ge cL^2S(L)$ for large $L$.

Both bounds extend from almost every $L$ to every $L$ because $a$ is Lipschitz, and $a$ is bounded above and below on compact subsets of $[1,\infty)$. So $\log a(L)=\log L-\frac12\Gamma(\log L)+O(1)=\int_0^{\log L}\kappa+O(1)$. $\square$

### 5.2 Which tools are ruled out

The models of Theorem 6 have all of the following properties.

* Invariance under all isometries, uniform ellipticity, a $C^2$ density, and a Euclidean ball as limit shape.
* A Gaussian environment with a nonnegative radial kernel. So positive association, the Gaussian Poincaré and logarithmic Sobolev inequalities, hypercontractivity, chaos expansions and all covariance and overlap identities for $\mathcal W$ are available.
* Tails lighter than required. The sure bound (5.5) and $\mathrm{Var}(T_L)\asymp L^2S(L)$ give $\mathbb P(|T_L-\mathbb ET_L|\ge t\,a(L))\le2e^{-ct^2}$ for all $L\ge1$ and $t\ge0$.
* Subadditivity of $m$, and Theorems 1, 2 and 3 of this report.

Therefore **no combination of these properties implies existence of $\chi$**. Any proof must use the finite range of $f$, and must use it in a way that is not stable under perturbations of $f$ that are small in $L^2$ and in every $C^j$. The conclusion of Theorem 5 fails for these models. Averaging $\nu_L$ over directions in (5.7) gives $\mathrm{Var}(U_r)\ge c\,r^2S(r)\asymp a(r)^2$.

**Scope.** The exponents here lie in $(\frac12,1)$. In this range the fluctuations are common to all nearby paths, and I expect $b(L)\ll a(L)$. For constant $\gamma$ a scaling argument suggests $b(L)\approx L^{(3-\gamma)/(3+\gamma)}$, which is smaller than $a(L)\asymp L^{1-\gamma/2}$ for $0<\gamma<1$. I have not proved this. So Theorem 6 does not exclude an argument that uses $b\asymp a$ as an input, and it says nothing about the exponent of $b$ in these models. For directed models with noise that is white in time, Theorem 2 of Track 286 gives oscillating covariances for which $b\asymp a$ is retained (Track 304). Its argument is by compactness and uses exponents below $\frac12$. The two results complement each other.

---

## 6. What is missing

### 6.1 The exact gap

For $n\ge M$ and $\ell\ge1$ put $D_n(\ell)=\log\frac{b(n\ell)}{b(n)}$. These increments satisfy
$$D_n(\ell\ell')=D_n(\ell)+D_{n\ell}(\ell'). \tag{6.1}$$

**Proposition 7.**
$$\kappa_+-\kappa_-=\inf_{\ell>1}\ \frac{\limsup_{n\to\infty}D_n(\ell)-\liminf_{n\to\infty}D_n(\ell)}{\log\ell},$$
*and the infimum is also the limit as $\ell\to\infty$.*

*Proof.* Let $\overline D(\ell)$ and $\underline D(\ell)$ be the upper and lower limits. By (F1) and (F4) both are bounded by $C(1+\log\ell)$. By (6.1), $\overline D$ is subadditive and $\underline D$ is superadditive in $\log\ell$. So $\overline D(\ell)/\log\ell\to k_+:=\inf_\ell\overline D(\ell)/\log\ell$ and $\underline D(\ell)/\log\ell\to k_-:=\sup_\ell\underline D(\ell)/\log\ell$. The difference $\overline D-\underline D$ is subadditive, so its quotient by $\log\ell$ converges to its infimum, which is $k_+-k_-$.

It remains to see that $k_\pm=\kappa_\pm$. If $\beta>k_+$, choose $\ell$ with $\overline D(\ell)<\beta\log\ell$. Then $D_n(\ell)\le\beta\log\ell$ for all $n\ge n_\ell$. Iterating (6.1), $D_n(\ell^k)\le\beta k\log\ell$ for all $k$ and all $n\ge n_\ell$. Ratios between consecutive powers of $\ell$ cost a constant, so (F4) gives $\kappa_+\le\beta$. Conversely, if $\beta>\kappa_+$ then $D_n(\ell)\le\beta\log\ell+C$ for large $n$, so $k_+\le\beta$. The lower index is symmetric. $\square$

So $\kappa_-=\kappa_+$ is equivalent to the following statement, in which one ratio $\ell$ is enough for each $\delta$.

> **Open inequality $(\star)$.** For every $\delta>0$ there is an $\ell\ge2$ such that
> $$\limsup_{n,n'\to\infty}\ \Big|\log\frac{b(n\ell)}{b(n)}-\log\frac{b(n'\ell)}{b(n')}\Big|\ \le\ \delta\log\ell .$$

What is known is $(\star)$ for each fixed $\delta>\beta_0-\sigma_0$, by (F1). Here $\beta_0-\sigma_0<\frac13-\frac{50}{1099}=\frac{949}{3297}\approx0.288$. **I have no improvement of this range.** By (2.2) the difference inside equals
$$\int_1^\ell\big[\mathcal K(ns)-\mathcal K(n's)\big]\frac{ds}s,\qquad\mathcal K(s)=\frac{2s\,\mathbb E[\rho(0)(\cos\theta_s-\cos\theta_{2s})]}{b(s)},$$
so $(\star)$ asks that the normalized relaxation rate of the departure direction have asymptotically the same logarithmic averages over all windows of one large length. It is the finite-distance form of the pair test in `Orbit.md`. For the existence of $\chi$ alone, either one of the inequalities $a(mn)\le C(\log n)^pa(m)a(n)$ and $a(mn)\ge c(\log n)^{-p}a(m)a(n)$ suffices (Track 304, Theorem 1). Both are open.

### 6.2 A sufficient condition on influences under distance doubling

This is the form in which I would attack $(\star)$. It uses the subsequential directed limits $D\in\mathcal L$ of `Scaling.md` only to have exactly independent slabs. Every $B_D(k)=2m_D(k)-m_D(2k)$ is a limit of finite-distance ratios $b(kn)/a(n)$.

Take $D,D'\in\mathcal L$ and $s\in[0,1]$. Let $K_1,K_2,\dots$ be independent kernels, each with the law of $D'_{0,1}$ with probability $s$ and of $D_{0,1}$ with probability $1-s$. Let
$$Z_k=\inf_{x_1,\dots,x_{k-1}\in\mathbb R^2}\ \sum_{i=1}^kK_i(x_{i-1},x_i),\quad x_0=x_k=0,\qquad m_s(k)=\mathbb E_sZ_k,\qquad b_s(k)=2m_s(k)-m_s(2k).$$
Let $\Delta_iZ_k$ be the change of $Z_k$ when the $i$th kernel is switched from an independent copy of $D_{0,1}$ to an independent copy of $D'_{0,1}$. Integrability of $Z_k$ follows from the exponential tails on unit cells and the quadratic cost.

**Proposition 8 (conditional).** *One has*
$$\partial_sb_s(k)=2\sum_{i=1}^k\big(\mathbb E_s[\Delta_iZ_k]-\mathbb E_s[\Delta_iZ_{2k}]\big). \tag{6.2}$$
*Suppose that for some sequence $k=2^j\to\infty$ and some $\varepsilon_k\to0$, for all $D,D'\in\mathcal L$ and $s\in[0,1]$,*
$$\Big|\sum_{i=1}^k\big(\mathbb E_s[\Delta_iZ_k]-\mathbb E_s[\Delta_iZ_{2k}]\big)\Big|\ \le\ \varepsilon_k\,(\log k)\,b_s(k). \tag{6.3}$$
*Then $\kappa_-=\kappa_+$.*

*Proof.* $m_s(k)$ is a polynomial in $s$ with derivative $\sum_{i\le k}\mathbb E_s[\Delta_iZ_k]$. Kernels in $\mathcal L$ have the same law after exchanging their arguments, so $\mathbb E_s[\Delta_iZ_{2k}]=\mathbb E_s[\Delta_{2k+1-i}Z_{2k}]$, and (6.2) follows. By composition and independence of slabs, $b_0(k)=B_D(k)$ and $b_1(k)=B_{D'}(k)$, which are positive. Integrating (6.3) gives $|\log B_{D'}(k)-\log B_D(k)|\le2\varepsilon_k\log k$. Since $B_D(1)$ is bounded above and below over $\mathcal L$, the logarithmic sums of `Orbit.md` for the two laws differ by at most $2\varepsilon_kj+C$ at $k=2^j$, which is less than $\delta j$ for some $j$. The pair test there gives $\kappa_+-\kappa_-<\delta$ for every $\delta>0$. $\square$

Condition (6.3) says that moving the far endpoint from $k$ to $2k$ changes the total mean influence of the first $k$ slabs by little more than the saving $b_s(k)$. The trivial bound for the left side is $O(k)$. Heuristically the $i$th term decays like $(k+1-i)^{\chi-1}$, which would give a sum of order $k^\chi$ and hence (6.3). I cannot prove such a decay for a general perturbation. Theorem 1 gives it, in averaged form, for one special observable, the departure direction.

**Distance from what convexity gives.** For additive perturbations Theorem 3 bounds the analogous sum by $C\sqrt{k\,E(k)}$. This exceeds the target by the factor $\sqrt{k/E(k)}\approx k^{(1-\chi)/2}$, and Remark 3.3 shows that concavity and subadditivity cannot remove it.

**Decoy check.** The proof of Proposition 8 applies to every directed model with independent slabs, reflection symmetry and quadratic cost, provided the pair test holds. The oscillating Riesz noise of Track 286 is of this kind and has $\kappa_-<\kappa_+$. So (6.3) is false there, and a proof of (6.3) must use independence in the **transverse** directions.

### 6.3 Requirements on any proof

1. It must use finite range in a way that small perturbations of $f$ in $L^2\cap C^j$ destroy (Theorem 6).
2. It must use tails stronger than a third moment (Track 304, Theorem 2). The task also requires the exact quadratic cost. I could not confirm that this is necessary (Section 7.1).
3. It must compare widely separated scales. On bounded windows a slow drift is asymptotically a pure power. So no scalar inequality on such windows that holds for all pure powers in a range of exponents can exclude it (Track 293, Theorem 7).
4. If it compares the laws of blocks at two scales, it needs a bound of order $E(L)L^{o(1)}$ for the response of the mean to the change of law. Convexity gives $\sqrt{L\,E(L)}$ and no more (Remark 3.3).

---

## 7. Test against the benchmark classes

| | Long-range Gaussian | i.i.d. Pareto tails | $q\ne2$ | Slow drift of $\varphi'$ |
| --- | --- | --- | --- | --- |
| Theorem 1 | holds | only as a lattice difference | part 4 holds, parts 1–3 use isotropy | compatible |
| Theorem 2 | holds | not applicable | holds for $\rho(x)N(dx)$ with any norm $N$ | compatible |
| Theorem 3 | holds | holds if means are finite | holds | compatible |
| Theorem 5 | **false** (Section 5.2) | does not apply: tails enter through (1.2), and $\limsup\ge0.94>\frac13$ | threshold becomes $\kappa_+<\frac1{q+1}$ if the limit shape has power $q$ | compatible if $\kappa_0+\delta<\frac13$ |
| $(\star)$ | **false** (Theorem 6) | **false** (Track 304) | not known to fail (Section 7.1) | **false** |

Among the theorems, only Theorem 5 uses all three structural hypotheses. None excludes the fourth column. That is why existence stays open after this report.

For $\mathbb Z^3$ (the second model in the task), Theorem 3 holds verbatim. Theorem 6 has the same proof for weights $t_e=\sigma(g(e))$ with a long-range Gaussian field $g$. Theorem 5 is replaced by the Chorus result. Theorem 1 loses its derivative form because there are no small rotations.

### 7.1 The class $q\ne2$ is not an established counterexample

The archive names one homogeneous short-range example (Track 280, Section 6.2, repeated in Track 305, Theorem 4), with a velocity cost $\psi(v)\approx|v|^{q(\log(1/|v|))}$ and $q$ switching slowly between two values above $2$. The only argument given is the scaling formula $\kappa(q)=\frac{q-1}{2q-1}$ in $1+1$ dimensions. That formula assumes that the limit shape inherits the power $q$ from the microscopic cost. The following bound and the numerical test N4 speak against this.

**Lemma 9 (shear bound).** *Let $\omega_1,\omega_2,\dots$ be i.i.d. uniformly bounded continuous random fields on $\mathbb R^d$, whose law is invariant under translations and under $x\mapsto-x$. Let $\psi(v)=|v|^q$ with $q>1$ and*
$$T_n(z)=\min\Big\{\sum_{i=1}^n\big[\psi(x_i-x_{i-1})+\omega_i(x_i)\big]:\ x_0=0,\ x_n=z\Big\}.$$
*Let $\Delta_1,\dots,\Delta_n$ be the steps of a measurably chosen minimizer for $T_n(0)$. Then for every $v\in\mathbb R^d$*
$$\mathbb ET_n(nv)-\mathbb ET_n(0)\ \le\ \frac12\sum_{i=1}^n\mathbb E\big[\psi(\Delta_i+v)+\psi(\Delta_i-v)-2\psi(\Delta_i)\big]. \tag{7.1}$$

*Proof.* The fields $\omega_i^v(x)=\omega_i(x+iv)$ have the same joint law as the $\omega_i$. Let $(x_i)$ be the chosen minimizer from $0$ to $0$ for the fields $\omega^v_i$. The path $x_i+iv$ is admissible for $T_n(nv)$, so $T_n(nv)\le\sum_i[\psi(x_i-x_{i-1}+v)+\omega_i^v(x_i)]$. In expectation this reads $\mathbb ET_n(nv)\le\mathbb ET_n(0)+\sum_i\mathbb E[\psi(\Delta_i+v)-\psi(\Delta_i)]$. The same holds for $-v$, and $\mathbb ET_n(-nv)=\mathbb ET_n(nv)$ by reflection. Average the two bounds. $\square$

Let $\mathfrak g(v)=\lim_n\frac1n\mathbb ET_n(nv)$ be the limit shape, which exists by subadditivity.

* **Case $1<q<2$.** By concavity of $t\mapsto t^{q/2}$ the bracket in (7.1) is at most $2(|\Delta_i|^2+|v|^2)^{q/2}-2|\Delta_i|^q\le2\min\big(|v|^q,|v|^2|\Delta_i|^{q-2}\big)$. Suppose that small steps have small frequency, that is, $\limsup_n\frac1n\sum_{i\le n}\mathbb P(|\Delta_i|\le\epsilon)\to0$ as $\epsilon\to0$. Splitting at $|\Delta_i|=M|v|$ and letting first $v\to0$ and then $M\to\infty$ gives $\mathfrak g(v)-\mathfrak g(0)=o(|v|^q)$. So the cusp of the microscopic cost does not survive in the limit shape. If $\frac1n\sum_{i\le n}\mathbb E|\Delta_i|^{q-2}$ is bounded, then $\mathfrak g(v)-\mathfrak g(0)\le C|v|^2$.
* **Case $q>2$.** Here (7.1) gives only $\mathfrak g(v)-\mathfrak g(0)\le C|v|^2$ for $|v|\le1$. This does not exclude a flatter shape such as $|v|^q$. The evidence in this case is numerical. In N4 the effective cost for $q=4$ is quadratic at small velocities in $1+1$ and in $2+1$ dimensions, and the growth exponent in $1+1$ dimensions is $0.328\pm0.011$. This agrees with $\frac13$ and not with $\frac{q-1}{2q-1}=\frac37\approx0.429$.

The heuristic reason is simple. The noise makes the slopes random at unit scale, and averaging a non-quadratic cost over random slopes produces a quadratic one near zero. A slowly varying microscopic $q$ should then not produce a drifting exponent. I know of no homogeneous model with finite range and light tails for which $\kappa_-<\kappa_+$ has been proved.

For the isotropic model nothing changes. Its shape is exactly quadratic, and the proofs in Section 4 and the inputs (F1) to (F4) use this. What changes is the list of proved requirements. It contains finite range and light tails. The quadratic cost is not on it.

---

## 8. Routes that failed

* **Concavity of $m$ in $L$.** For boundary points of a planar half-plane, geodesics between interlaced pairs must cross, and exchanging their ends gives concavity of $m$. In $\mathbb R^3$ they need not meet. Even in the half-plane one gets only $E(\lambda L)\le\lambda E(L)$ for $\lambda\ge1$.
* **Trading a coupling for distance.** In the directed white-in-time Gaussian model, elasticity $s$ and length are tied by $m_s(L)=s^{1/3}m_1(Ls^{-2/3})$. Concavity in $s$ then reads $m_1-3tm_1'-2t^2m_1''\ge0$. With $m_1=-ct+E$ this is $E-3tE'-2t^2E''\ge-2ct$. The drift term $2ct$ swamps the fluctuation term.
* **Laplace transform.** Positive association gives $\mathbb Ee^{-\lambda T_{L+M}}\ge\mathbb Ee^{-\lambda T_L}\,\mathbb Ee^{-\lambda T_M}$. So $q(\lambda)=\sup_L\frac1L\log\mathbb Ee^{-\lambda(T_L-\mu L)}$ is a limit and is convex. One expects $q(\lambda)\asymp1/L$ at $a(L)\asymp1/\lambda$, which would turn the question into regularity of $q$ at $0$. This restates the problem, since convexity says only that $q(\lambda)/\lambda$ is nondecreasing.
* **Chaos spectrum and hypercontractivity.** The covariance of $T_L$ under Ornstein–Uhlenbeck resampling is completely monotone in time for each $L$. This gives one-sided bounds in the resampling time and nothing on how the spectrum moves from $L$ to $2L$. For finite range, hypercontractivity improves the Poincaré bound $a(L)\le C\sqrt L$ only by a logarithmic factor. The same tools are available in the models of Theorem 6.
* **Changing the block law by absolute continuity.** Comparing two block laws by a change of measure over all blocks near the geodesic costs a power of $L$, because the number of relevant blocks grows.
* **Placing two laws on one affine face of $\mu$.** This would make Theorem 3 decisive. Remark 3.4 explains why it fails.

---

## 9. Numerical sanity checks

No proof uses these. They are small, single-core and in part planar, and they were meant to catch mistakes. The scripts are in `track312/`.

**N1. Spherical averages** (`shellvar.c`, 1500 samples each). First-passage percolation with edge weights $0.1+\mathrm{Exp}(1)$. $U_r$ is the average over lattice points with $r-\frac12\le|x|<r+\frac12$. The standard error of $\mathrm{Var}(U_r)$ is about 4%.

| $r$ | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $d=3$: mean of $\mathrm{Var}(T(0,x))$ | 0.330 | 0.373 | 0.429 | 0.515 | 0.636 | | | |
| $d=3$: $\mathrm{Var}(U_r)$ | 0.0658 | 0.0660 | 0.0678 | 0.0723 | 0.0760 | | | |
| $d=2$: mean of $\mathrm{Var}(T(0,x))$ | 0.673 | 0.880 | 1.218 | 1.722 | 2.482 | 3.633 | 5.495 | 8.364 |
| $d=2$: $\mathrm{Var}(U_r)$ | 0.195 | 0.228 | 0.278 | 0.338 | 0.405 | 0.490 | 0.618 | 0.756 |

In $d=2$ the variance grows by about $1.2$ per doubling. The bound in the proof of Theorem 5 allows $2^{(5\kappa-1)/2}\approx1.26$ at $\kappa=\frac13$. In $d=3$ it grows by 16% over four doublings while the pointwise variance nearly doubles. This is consistent with boundedness and does not demonstrate it at these radii.

**N2. Prescribed profiles** (`decoy2d.py`, planar analogue with Gaussian bumps in place of $\eta$, 300 samples). The table gives $\mathrm{Var}(T_L)$ divided by the variance $S_*(L)$ of $\int g$ along the straight segment, which is comparable to $L^2S(L)$. Theorem 6 predicts a bounded ratio for long-range kernels.

| $L$ | 8 | 16 | 32 | 64 | 128 | 256 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| $\gamma\equiv0.2$ | 0.036 | 0.040 | 0.043 | 0.044 | 0.042 | 0.038 |
| $\gamma\equiv0.8$ | 0.035 | 0.039 | 0.040 | 0.039 | 0.035 | 0.030 |
| $\gamma=0.95$, then $0.05$ from $R=16$ | 0.035 | 0.039 | 0.041 | 0.040 | 0.037 | 0.033 |
| short range (control) | 0.034 | 0.030 | 0.024 | 0.020 | 0.014 | 0.011 |

**N3. Exact identities** (`dilation2d.py`, `dilation2d_width.py`, planar, 16-neighbour grid with unit spacing). Theorem 2 needs no isotropy, so the grid norm is harmless, but the grid spacing breaks exact dilation covariance. At field width $w=3$, pooling 1250 samples, the difference $b(L)-2L\int_L^{2L}Vs^{-2}ds$ is $-0.23\pm0.11$, $0.01\pm0.19$, $0.01\pm0.26$, $0.00\pm0.30$, $-0.05\pm0.35$ at $L=20,40,60,80,100$, where $b(L)$ rises from $3.6$ to $8.7$. A longer run at small $L$ showed a significant offset, for example $-0.11\pm0.02$ at $L=10$. To find its origin I varied the width at fixed $L/w$. An error in the identity would survive in units of $w$. A grid effect would vanish.

| $w$ | $L$ | $b(L)$ | $2L\int_L^{2L}Vs^{-2}ds$ | difference divided by $w$ |
| ---: | ---: | ---: | ---: | ---: |
| 1.5 | 5 | $0.902\pm0.006$ | $1.061\pm0.007$ | $-0.106\pm0.006$ |
| 3 | 10 | $1.754\pm0.014$ | $1.812\pm0.015$ | $-0.019\pm0.007$ |
| 6 | 20 | $3.449\pm0.030$ | $3.414\pm0.034$ | $+0.006\pm0.007$ |
| 6 | 40 | $7.28\pm0.10$ | $7.27\pm0.10$ | $+0.002\pm0.025$ |

The offset is a grid effect, and at the finest resolution the identity holds within the statistical error of 1 to 2%. The first three rows have $L/w=\frac{10}3$ and the last has twice that ratio. It comes from 3000 samples and replaces a first run with 120 samples, whose difference at $L=40$ was $+1.64\pm0.75$ before division by $w$. For part 4 of Theorem 1, the increments of $m_{\mathrm{pl}}$ and $\int\mathbb E\rho(z_r)dr$ agree to a relative $0.24\%$ at $w=3$ and to about $0.05\%$ at $w=6$, again as expected from the grid.

**N4. Non-quadratic velocity costs** (`qcost.c`, `qcost2.c`, `qbulk.c`). The model is $h_{t+1}(x)=\min_k[h_t(x-k)+\psi(k)]+\omega_{t+1}(x)$ on a ring or a torus, with independent uniform weights on $[0,1]$. The cost is $\psi(k)=c|k|^q$ in $1+1$ dimensions and $c(|k_1|^q+|k_2|^q)$ in $2+1$. Imposing a mean tilt $u$ and measuring the change of the velocity gives the effective Hamiltonian $\bar H(u)=\sup_v(uv-\mathfrak g(v)+\mathfrak g(0))$. If the shape kept the power $q$, then $\bar H(u)$ would behave like $|u|^{q/(q-1)}$. A quadratic shape gives $u^2$. The column "bare cost" is the Legendre transform of $\psi$ on the continuum, at $u_0$. The last column lists $\log_2(\bar H(2u)/\bar H(u))$ for $u=u_0,2u_0,4u_0,\dots$

| Model | $c$ | $\frac q{q-1}$ | $u_0$ | $\bar H(u_0)$ | bare cost | local powers |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| $1+1$, $q=4$ | $2\cdot10^{-5}$ | 1.33 | 0.00125 | $0.000289\pm0.000008$ | 0.002344 | 1.98, 1.97, 1.93, 1.81 |
| $2+1$, $q=4$ | $10^{-3}$ | 1.33 | 0.0025 | $0.000222\pm0.000018$ | 0.001603 | 1.96, 1.98, 1.90 |
| $1+1$, $q=\frac32$ | $0.1$ | 3 | 0.01 | $0.000397\pm0.000014$ | 0.000015 | 2.01, 1.99, 2.01, 2.10 |
| $1+1$, $q=2$ (control) | $0.05$ | 2 | 0.01 | $0.000498\pm0.000011$ | 0.000500 | 2.01, 1.99, 2.00, 2.00 |

The growth exponent was measured from a flat start on a ring of $2^{17}$ sites, with 12 runs up to $t=2^{14}$. The increments of the spatial variance between $t=2^5$ and $t=2^{14}$ give $0.328\pm0.011$ for $q=4$, $c=10^{-3}$, and $0.339\pm0.011$ for the control $q=2$. For $q=4$ the bound (7.1) reads $\mathfrak g''(0)\le12c\,\mathbb E\Delta^2$ in one transverse dimension, with $\Delta$ a step in the bulk of the geodesic. Tracing geodesics gives $0.0037$ for the right side at $c=2\cdot10^{-5}$ and $0.037$ at $c=10^{-3}$. The measured curvatures $u^2/(2\bar H(u))$ are $0.0027$ and $0.027$.

---

## 10. Provenance and limits

* **Inputs.** Theorems 1, 2, 3 and 6 use only standard facts: Rademacher's and Alexandrov's theorems, the Gaussian Poincaré inequality and basic Malliavin calculus. The corollaries of Theorem 1, the last claim of Theorem 2 and the examples in Section 3 also use the inputs (F1) to (F4). Theorem 5, its corollary and Section 6 use the same Lean-verified inputs, and Proposition 8 also the pair test and the limits of `Scaling.md`. Lemma 9 is elementary. The new proofs are not formalized and have not been refereed.
* **Overlap with the archive.** For directed white-in-time noise, the counterpart of Theorem 1 is Track 293, Theorem 1(a), and that of Theorem 2 is Track 304, Theorem 4(2). Theorem 5 overlaps with the Chorus manuscript, Theorem A. A single-environment criterion of another kind is in the Arcs manuscript. $(\star)$ restates the pair test of `Orbit.md` at finite distance. A directed version of Theorem 6 is Theorem 2 of Track 286.
* **New relative to the archive, as far as a text search shows:** the uniform bounds of Theorem 3 with the sharpness remark, Theorem 6 for the undirected metric with an arbitrary profile, the isotropic endpoint formulas of Theorem 1, Corollary 5.1, the influence condition (6.3), and the test of the class $q\ne2$ in Section 7.1. The shear argument behind Lemma 9 is standard.
* **Not proved:** existence of $\chi$, equality of $\kappa_-$ and $\kappa_+$, the inequality $(\star)$ for any $\delta$ below the range given by (F1), and condition (6.3). It is also not proved that short-range noise turns a cost with $q>2$ into a quadratic one. That statement rests on N4.
