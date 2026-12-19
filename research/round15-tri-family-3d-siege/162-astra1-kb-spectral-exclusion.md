# Track 162 · Which signed stationary laws can obstruct Wall A?

**Research status. Both milestones remain open.** All statements about the directed metric are relative to the continuum inputs of Track 159 §1, including exact self-similarity. The spectral and smoothing inputs used below are Track 159 §§2, 6.3 and 7.1–7.2. The arguments here are mathematical derivations, without formal verification.

The main new reduction for $d=1$ is Theorem 11. For the stationary profile alone, let $A_R$ denote a smooth spatial average on a disk of radius $R$, and let $F_j$ be the centered determining tests in Track 159 (36a). An area-order bound for their static variances would suffice. Even
$$
 \liminf_{R\to\infty}\frac{R^2}{\log R}
                  \sum_j2^{-j}\mathbb E|A_R F_j|^2=0
$$
would imply a strict power improvement for whole-ball conditional prediction past one. The reason is that a mode at the borderline must add positive variance per area at every intermediate scale. Theorem 10 proves the positivity by turning its failure into a conservation identity for input prices. Section 11 gives a single-frequency criterion at both thresholds. Sections 5 and 7–8 give the signed virial identity and the two-branch estimate that remains to be proved. The dilation note below is the supplied independent note on dilation and the position of a stationary geodesic.

## 1. The slow projection is stationary in ordinary time

Use two transverse coordinates, $z=1/\xi=2-\alpha=1+\gamma$, $\gamma=1-\alpha$, $\beta=2\gamma$. At $\kappa=7/29$ these give
$$
 (\alpha,\gamma,1,\beta,z)=(7,11,18,22,29)/18.
$$
Write $S_c F(h)=F(c^\alpha h(\cdot/c))$, $R_x F(h)=F(\tau_x h)$ and $M_t F(h)=\mathbb E F(T_{0,t}h)$, modulo constants. Then
$$
 K_B=M_{1-B^{-z}}S_B,\qquad
 K_B M_t=M_{B^{-z}t}K_B,\qquad
 K_B R_x=R_{x/B}K_B .                                      \tag{1}
$$
In the second formula the two durations add before rescaling. $K_B$ has a forward probabilistic meaning for $B\ge1$. An inverse for $B<1$ on a finite spectral space will suffice.

Fix $b\ge2$ and $0<d\le\beta<s$, with $m\gamma>s$ and $\alpha<a<\alpha+s/m$ as in Track 159. Write $X=\mathcal X_{s,m}$, $P=P_d$ for the **whole** Riesz projection to $|\lambda|\ge b^{-d}$, $E=PX$, $L=K_b|_E$. Thus for some $\epsilon>0$
$$
 K_{b^n}F=L^n PF+O_X(b^{-n(d+\epsilon)}\|F\|_X).              \tag{2}
$$
The inclusion of $E$ into $L^1(\mu)$ is injective by Track 159 (33). Throughout, a left coefficient is a coordinate of $PF$, a functional on tests. A right eigenvector is a function of the input. Vanishing on a class of tests is a condition on the **left** coefficients.

**Theorem 1.** For every fixed $t\ge0$,
$$
                     P M_t=P .                                  \tag{3}
$$
In particular every slow left coefficient is stationary for the original evolution. The same proof works at any cutoff $d<\min(s,z)$.

**Proof.** $M_t$ is bounded on $X$ for fixed $t>0$. Use the restriction proof of Track 159 (31) with output radius $R$, initial restriction $J_0\asymp_t 1+R$, and no zoom. On escape at $J\ge J_0$ one needs negative depth $\gtrsim_t J^2$ or a large field constant. Comparing at the same origin costs $O_t(JR+U(1+\log J)^C)$ in oscillation. The ratio to the input envelope gives $C_t(R/J)^{m\gamma}$ after expectation, summable with weights $J^s$. $S_c$ for fixed $c>0$ is bounded by direct comparison at radius $\max(1,R/c)$ rounded up dyadically.

Use the probes
$$
 \nu(F)=\int_0^\infty \rho(u)\int G(h) M_uF(h)\,d\mu(h)\,du,
 \quad G\in L^\infty(\mu),\quad \rho\in C_c^\infty((0,\infty)).
$$
They are bounded on $L^1(\mu)$ and separate $E$. Indeed $M_u$ is strongly continuous there at zero by sample continuity on bounded continuous cylinders, contraction and density. Take $\rho$ approaching a unit mass at zero, then use Track 159 (33). Choose finitely many probes giving an injective coordinate map on $E$. By changing the time variable and extending $\rho$ by zero,
$$
 |\nu((M_v-I)H)|\le v\|\rho'\|_1\|G\|_\infty\|H\|_{L^1(\mu)} .
$$
Apply (1) with $B=b^n$, $v=tB^{-z}$, $H=K_BF$. Its $L^1$ norm is bounded by $\|F\|_{L^1(\mu)}$. Thus every probe of $K_B(M_t-I)F$ is $O_F(B^{-z})$. By (2) and finite-dimensional norm equivalence, $L^nP(M_t-I)F=o(B^{-d})$. An invertible Jordan block of modulus at least $b^{-d}$ cannot do this to a nonzero vector, as seen in the last nonzero coordinate of the block. This proves (3). No time regularity of an individual eigenfunction was needed. $\square$

For $c\ge2$, commutation of $K_c$ with $P$ and (3) give $PS_c=K_c|_E P$. The matrices $K_c|_E$ are invertible by factoring a sufficiently large $K_{b^n}$. By ratios, for all $c>0$,
$$
 PS_c=L_c P,\qquad L_{cc'}=L_cL_{c'},\qquad L_b=L .                \tag{4}
$$
The matrices are continuous. For $c\ge2$ this follows in $L^1(\mu)$ on all inputs in $X$ by density of continuous cylinders in $L^1$, stationarity of $K_c$ and sample continuity. Use ratios elsewhere. Hence $L_c=\exp(-D\log c)$ for a finite matrix $D$. This resolves possible coincidences of phases at a single $b$. We use $\Delta$ for dimensions, the eigenvalues of $D$, including complex ones. A scalar left eigenfunctional $\ell$ satisfies $\ell S_c=c^{-\Delta}\ell$.

On bounded tests on any fixed ball the coefficients of $P$ are countably additive finite signed or complex measures. Indeed $K_b$ sends bounded pointwise convergence there to norm convergence by the compactness and pointwise argument of Track 159, Corollary 7.2, and $P=L^{-1}P K_b$. The restrictions are consistent. In particular for a scalar $\ell$ the variation on a ball of radius $R$ about zero is exactly $R^{\Re\Delta}$ times its unit-ball variation, by (4) and the bijective change of local units. A generalized block has the corresponding matrix rule with powers of $\log R$. This does not give a finite signed measure on the entire profile space.

The cone estimate in Track 159 §7.2 and (33) leave only the constants at dimension zero. To see the density issue here, first use bounded local tests. For an atom on a fixed ball clip it at $B^\delta$, apply the uniform bounded-test cone estimate and pay the omitted part in $L^1(\mu)$ by arbitrary stationary moments and contraction. This gives a common positive exponent after centering. Use (2) and density of finite sums of atoms in $X$. The only projection at modulus one is $F\mapsto\mu(F)1$ and there are no larger eigenvalues. In particular the left and right eigenvectors at dimension zero are fixed by the full semigroup.

## 2. Translation, dipoles and the two thresholds

**Theorem 2.** On bounded local tests, allowing any fixed support, there are commuting matrices $N_i$ on $E$ such that
$$
 P R_x F=(I+\textstyle\sum_i x_i N_i)PF,\qquad
 N_iN_j=0,\qquad [D,N_i]=N_i.                                \tag{5}
$$
In particular all left coefficients through dimension one are translation invariant. At $d=\beta$, a nonconstant dependence on position requires a lower dimension with real part in $(0,2/9]$. If Milestone 1 holds, **every** left coefficient through $\beta$ is translation invariant.

**Proof.** $R_x$ need not be bounded on $X$ since reanchoring can see an uncontrolled positive height. We only apply it to bounded local functions or in $L^1(\mu)$. Use finitely many probes $\nu(H)=\int\psi(y)\int G R_y H\,d\mu\,dy$, $\psi$ smooth compactly supported, separating $E$ by strong continuity. Write $V$ for the column of probes and choose a left inverse $J$ to $V|_E$. The map $x\mapsto V R_x$ is smooth in the dual norm of $L^1$ by translating the kernel. Thus (1) and (2) give, with $B=b^n$,
$$
 L^n P R_x F= J V R_{x/B} L^n PF + O_{F,x}(B^{-d-\epsilon}).
$$
If $PF=0$, the Jordan argument gives $PR_x F=0$. A second difference in any two position directions on the right is $O(B^{-2})$ on bounded sets, since $L^n PF$ is bounded in $L^1$ by (2). Hence the second difference of $PR_xF$ is identically zero as $d<2$. The dependence on $x$ is locally bounded by the fixed-ball norm, so it is affine.

Bounded local functions span the projected space. Indeed a linear functional on $E$ vanishing on their projections also vanishes on the projection of each fixed-radius atom. For precision, if one coordinate alone vanishes one cannot simply propagate that coordinate by $L^n$. Instead use the invariant subspace spanned by the projections of bounded local functions as follows. For bounded local $F$, $M_t F$ is a norm limit of bounded local functions by the restriction proof, and $S_c F$ is bounded local. Thus this subspace is invariant under $L$, including its inverse by finite dimensionality. For a fixed-radius atom clip at $B^\delta$ with $0<\delta<\epsilon$. Its prediction changes in $L^1(\mu)$ by $O(B^{-A})$ for arbitrary $A$, and (2) costs $O(B^{-d-\epsilon+\delta})$ for the clipped test. Distance of $L^n PF$ to that subspace is therefore $o(B^{-d})$ in $E$. Use the Jordan argument on the quotient and density of finite sums of atoms.

We now have matrices as in (5). Composing translations gives $N_iN_j=0$. The identity $S_cR_x=R_{x/c}S_c$ gives $L_cN_i=c^{-1}N_iL_c$, proving the commutator. In particular $N_i$ raises right dimension by one, and $\ell\mapsto[x_i]\ell R_x$ lowers left dimension by one, also for generalized blocks. Since $N_i1=0$, dimension zero provides no source. This proves the first threshold assertion.

For the last assertion only the absence of nonconstant dimensions through $2/9$ is needed. Under Milestone 1 the strict quotient power at one implies that absence. For a smooth bounded local test with bounded tilt derivatives, telescope by removing gradients at radii $1,2,4,\ldots,B$ as in Track 159 §6.2. The centered first quotient test costs $O(B^{-1-\eta})$ for some $\eta>0$. Each quotient difference costs $O(r^{-\gamma}(r/B)^{1+\eta})$ after decreasing $\eta$ by Hölder as in Track 159 (25), and the last part costs $O(B^{-\gamma})$. This gives $O(B^{-\gamma})$ in $L^1$. Such tests determine the projection by the compactness and monotone class argument of Track 159, Corollary 7.2, on each fixed ball. Use the spanning argument above. Since $\gamma>2/9$, (5) finishes the proof. $\square$

The derivative of the orbit of a translation-invariant **left** functional is zero. On the right one has $K_b\partial_i=b^{-1}\partial_i K_b$ wherever the derivative exists. Equivalently a nonconstant coefficient on translates has a lower coefficient as its derivative. The first possible descendant of a linear slope response would have dimension $\gamma+1=29/18$, beyond the full cutoff. Equation (5) proves the restriction without postulating an expansion by spatial derivatives.

**The lower source really differentiates.** If $v$ lies in a generalized dimension block with $\delta=\Re\Delta\le d-1$, then
$$
                  \partial_i v=N_i v\quad\text{in every finite }L^p(\mu).
                                                                  \tag{5a}
$$
In fact choose a bounded local linear section $T$ of $P$ using the spanning argument above. Use (1) on $F_B=T L_B^{-1}v$, $B=b^n$. The support is fixed, and the sup norm costs $O(B^\delta(1+n)^C)$. For $|x|\le1$, (2) and (5) give
$$
 R_{x/B}v=v+B^{-1}(x\cdot N)v+
       O_{L^p}\big(B^{\delta-d-\epsilon}(1+n)^C\big).
$$
Here the translated residual has the same $L^p$ norm by stationarity. The error is $o(B^{-1})$. Choose $B$ so $1/b\le B|y|\le1$ to get the derivative at every small displacement $y$. Thus every nonzero spatial contribution in (5) comes from an actual derivative of a lower right vector. Conversely a nonconstant lower eigenvector cannot have both derivatives zero. That would make its translation orbit constant in $L^p$ by the group law, hence make the vector constant by spatial mixing of *Rays*, §5.

## 3. Exact tilt polynomials on the right, with a cutoff at infinity

For a continuous anchored input define
$$
 A_v h(x)=h(x+v)-h(v)+v\cdot x,\qquad C_v F(h)=F(A_v h).
$$
The added translation is chosen so that the shear displacement cancels at time one. The parabolic price $h(x)+|x|^2/2$ is translated modulo a constant. For bounded local tests the shear identity is
$$
              K_B F(A_v h)=K_B(C_{B^{-\gamma}v}F)(h).              \tag{6}
$$
Indeed at duration $u=1-B^{-z}$ the residual shift before zoom is $(1-u)v$ and $B^{1-z}=B^{-\gamma}$. The left side as a direct expectation is meaningful even though $A_v h$ need not be a state of $X$.

**Theorem 3.** For $d=1$ or $\beta$, each $\Phi\in E$ has a canonical evaluation on continuous profiles with a linear lower bound, obtained by truncating the negative growth at large distances. On the original states this agrees with the pointwise representative. There are commuting endomorphisms $H_i$ of $E$ with
$$
 \Phi(A_v h)=\big[\exp(\textstyle\sum_i v_i H_i)\Phi\big](h),
 \qquad [D,H_i]=-\gamma H_i .                                  \tag{7}
$$
The exponential terminates at degree $\lfloor d/\gamma\rfloor$. In particular the stationary tilted mean of the extended representative is a polynomial. For a common eigenvector it vanishes identically unless $\Delta=k\gamma$ for an integer $0\le k\le d/\gamma$, in which case it is homogeneous of degree $k$ or zero.

**Proof.** Write $e_h$ for the evaluation row on $E$. Use a linear section $T\colon E\to X$ of $P$ with range in bounded local tests such that $v\mapsto C_v T$ is smooth locally in the bounded sup norm. Such tests span after projection. Take bounded continuous cylinders, which suffice by the bounded convergence property in §1 and the spanning argument in §2, then convolve over the group $A_v$ with a compactly supported smooth approximate identity. Pointwise convergence at continuous profiles suffices here. Values on point data can be set separately since the transition to a positive time gives continuous profiles. The support radii of the convolved functions are bounded locally in $v$. Define $C_v$ on the resulting tests by the group convolution formula, using a fixed default on the point state. A change only at that state is killed by $P$.

For a continuous $g$ with $g(x)\ge-N(1+|x|)$ let $g[J]$ agree with $g$ on $B_J$ and multiply it by a continuous radial cutoff between zero and one, zero outside $B_{2J}$. Take $J=n^p$ for a sufficiently large fixed $p>0$, $B=b^n$. The evaluation norm in (29) of Track 159 is at most polynomial in $J,1+N$. For any fixed bounded local $F$,
$$
 |K_BF(g)-K_BF(g[J])|=O_{g,F,A}(B^{-A})                         \tag{8}
$$
for every $A$ if $p$ is sufficiently large, by comparison at zero and the stretched exponential tail in Track 159 (1). Here and below choose $p$ large enough for that tail. In fact the escape probability is bounded by $C\exp(-c J^{c'})$ once $J\ge C(1+N)$, uniformly for $B\ge2$. The same argument applies to two different cutoffs with the same linear lower bound and common values inside $B_J$.

The row $e_{g[J]}$ has a limit. Compare cutoffs at radii $J,J'$ with $J\le J'\le 2J$, using (2) on $T$ at $n=\lfloor J^{1/p}\rfloor$ and then multiplying on the right by $L^{-n}$. Its norm is $O(B^d(1+n)^C)$. The row difference is $O_g(B^{-\epsilon/2})$ by (8), after absorbing polynomial factors. Summing on doubled radii, with the comparison for intermediate radii, proves convergence and independence of the cutoff. The same comparison to the uncut input works for a state in $X$ by its finite evaluation norm. For a random input whose linear lower-bound coefficient has all moments, convergence holds in every fixed finite moment. On $N\le cJ$ use the uniform argument just given, and on its complement use the polynomial evaluation bounds at the two comparable radii and arbitrarily high moments. This also proves integrability of the limit. Denote it by $e_g$.

Apply (6), (8) and (2) at the cutoffs of both $h$ and $A_v h$. Taylor expansion of $P C_w T$ at zero gives homogeneous matrix polynomials $C_k(v)$, $C_0=I$. With $q=\lfloor d/\gamma\rfloor$ this yields
$$
 e_{A_vh[J]}= e_{h[J]}\sum_{k=0}^q B^{-k\gamma} L^n C_k(v)L^{-n}+o(1),       \tag{9}
$$
where the left subscript denotes $(A_v h)[J]$. The remainder works since $(q+1)\gamma>d$, $\|L^n\|$ is bounded, and the evaluation costs are polynomial in $n$. Select finitely many original continuous inputs giving a basis of evaluation rows by (33). Their cutoff rows converge to an invertible matrix. Thus the matrix sum in (9) converges for each $v$, and its limit $C(v)$ is polynomial of degree at most $q$ by finite interpolation. Equation (9) now gives $e_{A_v h}=e_h C(v)$ on all the stated continuous inputs. Composition gives the group law, hence the exponential in (7).

The same proof uses $B=cb^n$ for every fixed $c\ge2$, replacing $L^n$ by $L_cL^n$ in (9). The residual estimate follows by applying $K_c$ in (2). The unique cutoff limit therefore satisfies $C(v)=L_c C(c^{-\gamma}v)L_c^{-1}$. Differentiate, using ratios for all $c>0$, to obtain (7). By spatial stationarity, $A_v h$ for $h\sim\mu$ has law $\mu^v$. Thus the mean row is $\mu C(v)$. As $\mu$ kills every nonzero dimension and $H_i$ lowers by $\gamma$, only the stated degrees survive. The matrix commutator also transports the nilpotent part on generalized spaces. $\square$

These conclusions supply the missing justification for smooth tilt evaluation on **slow vectors**. Smoothness of the tilted stationary law on a compact ball alone would not have justified evaluation of an arbitrary infinite expansion at linear growth. In particular a vector at $\gamma$ with zero linear response satisfies $H_i\Phi=0$ for both $i$ and is invariant under every $A_v$. There is as yet no implication that such a function is constant. For a centered affine-invariant test $F$ with $PR_x F=PF$, (6) gives $C(v)PF=PF$. Indeed the right side of (6) has projected part $L^n PF$ since $C_w F=R_w F$ on continuous states. To pass to arbitrary projected vectors of this kind, take a basis of their span as the section of that subspace in (9). This span is invariant under $L_c$ by (4), scaling of the tests and the translation identity, so the inverse can be taken on the span. In particular, at one, and at $\beta$ after Milestone 1, all obstructing right vectors obtained from the quotient are invariant under these parabolic translations.

## 4. Local densities, the height and the current

**Theorem 4.** On each fixed ball the coefficients of $P$ have densities with respect to the stationary restriction in every finite $L^p$. In particular for a scalar left eigenfunctional, writing $Z_R=d\ell_R/d\mu_R$,
$$
 \|Z_R\|_p=R^{\Re\Delta}\|Z_1\|_p ,\qquad
 \mathbb E_\mu[Z_R\mid h|_{B_r}]=Z_r\quad(0<r<R).             \tag{10}
$$
The second formula uses anchored restrictions. For a block, use $L_{1/R}$ in the first formula before taking norms.

**Proof.** The extra point is that one can use arbitrarily deep spectral cutoffs to estimate a *fixed* slow coordinate. For any large $A>d$ use a second space as in Track 159 §7.1 with $s'>A$, $m'\gamma>s'$ and its own admissible growth exponent. For a bounded test on a fixed ball both expansions of $K_{b^n}F$ agree in $L^1(\mu)$. The terms through $d$ are identical there. Indeed subtract the two expansions and use uniqueness of finite sums of exponential polynomials modulo $o(b^{-nd})$. To see uniqueness apply bounded scalar functionals, divide by the largest modulus to the $n$ and highest associated power of $n$, then take Cesàro means against each phase and repeat. The two images of the slow part agree as functions by taking the resulting finite sums at $n=0$ in $L^1$.

On the deeper finite-dimensional space, project onto its terms through $d$ at time $n$ using an $L^1$-bounded projection on that finite-dimensional space. Invert the slow evolution there. Equivalence of norms and (33) give, for $|F|\le1$ supported as a function on an event of stationary probability $p_0$ in that ball,
$$
 \|PF\|_E\le C_A(1+n)^{C_A} b^{nd}\big(p_0+b^{-nA}\big).          \tag{11}
$$
Here the remainder uses the deeper expansion and contraction bounds the actual prediction. At $p_0=0$ send $n$ to infinity. Otherwise choose $b^{nA}\asymp p_0^{-1}$. Taking $A$ arbitrarily large gives $C_\delta p_0^{1-\delta}$ for each $\delta>0$, also for variation by taking the supremum over phases. Radon–Nikodym and application to density level sets give all finite moments. Scaling and consistency give (10). $\square$

Here are some details on extensions used below. On local functions having moments of all orders, use the local densities. They agree with $P$ on fixed-radius atoms by the clipping argument of §2 applied to the difference between the atom and its clip, inverting $L^n$ on the whole of $E$. In detail the clip has uniformly bounded $X$ norm as an atom, and its omitted $L^1$ mass at threshold $B$ is $O(B^{-A})$ for each $A$. The local density integral of the clip also converges. For arbitrary local tests of all moments the formulas for scaling and translation extend by truncation, using stationarity under translations. For a localized experiment with an independent finite time slab, integrate its restriction to $B_J$ against the local density and the independent field, then telescope by doubling $J$. A difference supported on a stationary event of probability $O(J^{-A})$ for all $A$ and having polynomial moment bounds is summable by (10) and Hölder. This applies to variational observations with compact terminal sets and bounded prices by quadratic localization. For bounded local terminal tests the result equals $P M_t F$ by the norm restriction proof of (3). For polynomially bounded terminal observations take clips, then use uniform integrability at fixed $J$ and the same summable bound for differences. Thus ordinary stationarity (3) extends to these tests. The same reasoning permits inserting an intermediate time. Restrict its sites first to a large ball, use (3) on that ball conditional on the later field, then remove the restriction. On a fixed total time interval the optimal paths from a fixed compact terminal set stay in the enlarged balls with superpolynomial accuracy in the stationary experiment, also for the two successive restrictions by comparison with the unrestricted winners. These conventions avoid integrating against a hypothetical globally finite signed measure.

**Corollary 5.** With $d=\beta$, let $h(x)$ denote an anchored height observation and let $b_t(h)=\mathbb E[T_{0,t}h(0)-h(0)]$. There are right vectors $U_i$ and $C$ such that
$$
          P h(x)=\sum_i x_i U_i,\qquad P b_t=t C,
 \qquad D U_i=\gamma U_i,\qquad DC=\beta C .                  \tag{12}
$$
These are eigenvectors with no logarithmic factors. On the tilted stationary law their means are $v_i$ and $-|v|^2/2$, respectively.

**Proof.** Write $u(x)=P h(x)$. By (5), $u(x+y)=u(x)+(I+x\cdot N)u(y)$. It is continuous by stationary increment bounds and (10). Subtracting $\tfrac12(x\cdot N)u(x)$ gives an additive function, since $(x\cdot N)u(y)=(y\cdot N)u(x)$ by symmetry and $N_iN_j=0$. Hence $u$ is linear plus quadratic. By (4), $L_c u(x)=c^\alpha u(x/c)$, so the quadratic part would have dimension $2-\alpha=z>\beta$. The height cocycle and (3) give additivity of $P b_t$ with local boundedness. Scaling gives $L_c P b_t=c^\alpha P b_{t/c^z}$, hence dimension $z-\alpha=\beta$. For the cocycle with a second height increment, condition at the intermediate time, first restricting starts for that increment and then using the summable localization argument above.

For the means, define the stationary Taylor rows through order two by the cutoff argument of Track 159 (39), now cutting at radius $|v|^{-1/\gamma}$. At radius $R$ the unit tilt is $R^\gamma v$. Tilt derivatives of order $j$ on atoms cost $O(R^{j\gamma})$ for $R^\gamma |v|\le1$ by §6.3 there and the polynomial-weight argument of §7.3. The tail of the cutoff evaluation is $O(|v|^{s/\gamma})$ since the added negative depth divided by $R^\alpha$ is bounded on larger radii. Taylor remainder on the smaller radii is $o(|v|^2)$ by summing with weight $R^s$ or using any order between two and $\min(3,s/\gamma)$. This gives bounded rows $J_k$ of dimension $k\gamma$, $k=0,1,2$, by the true tilt identity on each atom and superpolynomial localization at fixed duration, followed by norm density. Hence $J_kP=J_k$. On $E$ these rows are the Taylor rows in (7). Indeed the cutoff evaluation at radius $|v|^{-1/\gamma}$ differs from the extended evaluation by less than any power of $|v|$ in mean, by the proof of (8)–(9) on comparable radii with the stationary lower-bound coefficient. For this comparison one may cut off just the tilt and retain the original stationary tail. Its polynomial evaluation bound in every moment follows from (29) of Track 159 applied to the stationary input and the deterministic bound on the cutoff tilt. For $h(x)$ use bounded clips and the weighted derivative tails. For $b_t$ the restriction sums converge also in $X$ if $m,s$ are chosen with enough slack, for example $s=6,m=14$ at the benchmark. On escape due to negative depth $H\ge c_t J^2$ the extra factor $O(H)$ divided by $(1+H/J^\alpha)^m$ costs $O(J^{2-m(2-\alpha)})$. On noise escape the field tail pays the extra factor. The true tilted expectation of this height change is $-t|v|^2/2$ by shear. The cutoff argument applies directly, with negligible error from distant starts. The conclusions transfer to the common projected coordinates by (11) and restriction. This proves (12) and the stated means. $\square$

Consequently a dimension-$\gamma$ eigenvector is a linear combination of the two identified vectors plus a parabolic-translation invariant vector with zero tilted means. In particular any additional copy of the linear representation has to survive this subtraction. At $\beta$, (12) identifies a scalar current response. It does not construct the full matrix of limits (27) of Track 159 without further exclusion.

**The unconditioned identification in ordinary time.** One can go further for the scalar. Without (TI), in every fixed finite $L^p(\mu)$,
$$
 \partial_t b_t=t^{-\xi\beta} S_{t^{-\xi}} C,\qquad
 \left.\partial_{x_i}\mathbb E[T_{0,t}h(x)]\right|_{x=0}
             =t^{-\xi\gamma}S_{t^{-\xi}}U_i .                     \tag{12a}
$$
For the first formula put $B=u^{-\xi}$ and $c=(t+u)^\xi$. By the cocycle and scaling,
$$
 b_{t+u}-b_t=u^\kappa M_t S_B b_1
             =u^\kappa S_{1/c} K_{cB} b_1 .
$$
Apply (2) in the space with slack used above, then (12). The main term is $u c^{-\beta} S_{1/c} C$ and the error is $O(u^{1+\xi\epsilon})$ locally uniformly for $t>0$. Use strong continuity of scaling in $L^p$ and take both forward and backward differences. For the spatial formula put $B=1/r$, $c=(t+r^z)^\xi$ and start with $F(h)=h(e_i)$. Then $M_t[h(re_i)]/r=B^\gamma S_{1/c} K_{cB} F$. Here $F$ can have an uncontrolled positive part in $X$. To use (2), clip at $(cB)^\nu$ with $0<\nu<\epsilon$, which changes the actual prediction and the projected coefficient by less than any inverse power in $L^p$, by stationarity, (10) and the height moments. The error after multiplication tends to zero since $\beta>\gamma$. The negative direction follows from (12) with $-e_i$. This proves (12a). These identities do not identify a conditional second moment of a realized velocity.

## 5. A signed virial identity, including the dimension of the mode

Take a common left eigenfunctional $\ell$ of positive dimension in the sense $0<\Re\Delta\le\beta$. Write $[\cdot]_\ell$ for its pairing, using the time extension in §4. In a bounded experiment one can put the signed input at time $-1$, use the ordinary independent field thereafter, and anchor the evolved height $H$ at time zero. Observations of a calibrated position at time $-h$ use this same experiment for $0<h<1$. Consistency follows by (3) and composition. Use $g$ on a compact $K$, or an independent column as in the dilation note, and set
$$
 f(l,a)=\big[\min_{y\in K}\{a H(e^l y)+g(y)\}\big]_\ell ,\qquad a>0.
$$
Write $Y$ for the physical winning site and $X_h$ for its predecessor. Normalize the independent compact price by its minimum.

**Theorem 6.** Under the short-slab inputs of the dilation note §§1–3,
$$
 a\left[Y\cdot\frac{Y-X_h}{h}\right]_\ell
    =\Delta f(l,a)+\alpha a[H(Y)]_\ell+O(h^\eta).              \tag{13}
$$
The positive $\eta$ may be decreased. The constants are uniform on compact parameter ranges and bounded compact apertures, independently of the size of a finite price list. On a column $g(y)=D_{0,t}(y,0)$ take $l=0,a=1$. Put $Z_t$ for the position at depth $t$ on the stationary ray, and let
$$
 M_\ell(t)=\tfrac12[|Z_t|^2]_\ell,\quad
 A_\ell(t)=[D_{-t,0}(Z_t,0)]_\ell,\quad B_\ell(t)=\ell b_t.
$$
Then
$$
 \boxed{\quad M_\ell'(t)=\alpha A_\ell(t)-(\alpha+\Delta)B_\ell(t).\quad}       \tag{14}
$$
In particular $B_\ell(t)=0$ unless $\Delta=\beta$, and even at $\beta$ it vanishes on the kernel of the scalar current. Scaling gives $M_\ell(t)=t^{\xi(2+\Delta)}M_\ell(1)$ and $A_\ell(t)=t^{\xi(\alpha+\Delta)}A_\ell(1)$.

**Proof.** The extra term in (13) comes from scaling the signed law. Exactly,
$$
 f(l,a)=e^{l\Delta} f(0,ae^{\alpha l}),\qquad
 \partial_a f(l,a)=[H(Y)]_\ell .
$$
For the second identity use uniqueness and the envelope argument of the dilation note. Uniqueness under the local weights follows by absolute continuity. For unbounded experiments pass by localization as in §4. This proves the claimed formula for $\partial_l f$ algebraically. It remains to justify the velocity representation for a signed pairing. In particular a signed expectation cannot be applied directly to a trial-path inequality.

First start the field at time $-1$ with $\mu$ and put a fixed integrable multiplier $G$ on that initial profile, with $G\in L^2$. For the spatial derivative only, the argument of Theorem 1 of the dilation note holds with error $C\|G\|_2 h^\eta$. Here are the details of the change. Use nonnegative $G$ first. The localization, separated-candidate and confinement failures are under the original probability, with any prescribed power. Cauchy–Schwarz against $G$ and the polynomial moment bounds for positions and velocities preserve arbitrary accuracy by increasing that power. At scale $h$ the groups are formed outside $[-h,0]$, with diameter $O(w(h^{1-\delta})(1+|\log h|)^C)$. The multiplier is measurable there. Conditional on the exterior the product of independent copies still permits a separate triangular displacement of each group by its center times the shear parameter. The conditional centered first variation is unchanged. For $h/2\le r\le3h/4$ this cancels the group-center part of
$$
 \left[Y\cdot\left(\frac{Y-X_h}{h}-\frac{Y-X_r}{r}\right)\right].
$$
The error with the multiplier is at most
$C\|G\|_2 (1+|\log h|)^C w(h^{1-\delta})w(h)/h$ plus arbitrary powers, by the same good-event bound and Hölder on failure. Choose $\delta$ with $\kappa-\xi\delta>0$. This gives the Cauchy estimate and a common limit with power error. For a finite price list compare at $l$ and $l+u$ with a separate final linear displacement per site on a slab of length $|u|^{1/2}$, as in the note. For this identification the list is fixed. Both trial inequalities survive multiplication by $G\ge0$, with common anchoring terms canceling in expectation since the input at $-1$ is unchanged. The cost $O(u^2/|u|^{1/2})$ is $o(|u|)$. Uniqueness gives continuity at each fixed $h$ by dominated convergence. The uniform Cauchy bound then gives the derivative. Pass to compact price sets by finite nets, integrating the derivative in $l$ first. The column version follows by truncation, using the same localization bounds. Split real and imaginary parts into positive and negative parts only after establishing the assertion for nonnegative weights. This proves the weighted identity in the ordinary stationary experiment.

To take the signed limit use $G=Z_J$ at time $-1$. For any fixed parameters the weighted means of the minimum, of the winning height, and of the velocity pairing differ from the consistent signed experiments by $O_A((1+h^{-1})J^{-A})$ for every $A$, omitting $h^{-1}$ for heights. Indeed on a dyadic enlargement use paths restricted to start in $B_J$ as a common observable. Their contribution cancels by consistency of the densities. A change requires escape, of superpolynomially small probability under the unrestricted stationary input, with polynomial moment bounds from localization. For the compact problem this uses the simultaneous bound for all terminal sites and the anchor. For an independent column first include its winning radius in the localization. These estimates are uniform on the parameter ranges above. For rigor in passing the derivative, compare the weighted derivatives at cutoffs $J,2J$ using the common short velocity with $h=J^{-p}$, $p$ sufficiently large. Their difference is bounded by
$$
 C J^{\Re\Delta-p\eta}+ C_A(1+J^p)J^{-A}.
$$
By (10) this is summable on dyadic radii with a power tail. Thus the derivatives converge locally uniformly to the derivative of the signed mean. For a specified small $h$ use $J$ dyadic comparable to $h^{-1/p}$ and the same bounds. This proves (13) with possibly reduced exponent.

On the column, composition and (3) identify the positions as $(Z_t,Z_{t+h})$. The residual $[|Z_t-Z_{t+h}|^2]_\ell/h$ tends to zero locally uniformly in $t>0$. For example take a cutoff $J=h^{-u}$, use the stationary short-motion bound in $L^4$ and (10), and choose $u$ small enough that $h^\kappa J^{\Re\Delta}$ beats logarithms. The tail has arbitrary power as above. Expanding the scalar product gives the negative right derivative of $M_\ell$, and scaling already gives differentiability. Since $[H(Y)]_\ell=B_\ell(t)-A_\ell(t)$, this is (14). The scaling and drift assertions follow by changing units in the signed experiment and (12). $\square$

On a generalized block the term $\Delta f$ in (13) becomes the action of $D$ on the column of projected tests, by differentiating (4). In particular the calculation is available before semisimplicity. It probes the left law through a determining class. For finite wells containing zero, differentiate the expected minimum in the price of zero. This gives the signed mass of simultaneous lower half-lines $H(y_i)>a_i$ at all the other sites, with equality thresholds handled by one-sided limits. These orthants determine every local coefficient. Thus if $\alpha a[H(Y)]_\ell$ alone equaled the velocity pairing in (13) for every finite list, a positive-dimensional eigenfunctional would vanish. The ordinary virial theorem gives that equality for $\mu$ only. On the single column with $B_\ell=0$ the relation is just $\xi(2+\Delta) M_\ell(1)=\alpha A_\ell(1)$. Both signed numbers can be zero, for example in a nontrivial angular sector. There is no positivity comparison between them.

## 6. A one-sample criterion on a line in space and an interval in time

There is a way to avoid the two terminal evolutions in (36a). On one stationary history use an ordinary, unconditioned block average. The extra integration in time matters. The block needs only **one** direction of spatial averaging, even at $11/9$.

Let $e$ be any fixed unit vector. Use nonnegative smooth densities $\phi,\psi$ of integral one supported respectively in $(-a,a)$ and $(1,1+a)$ for a sufficiently small fixed $a>0$. Put $H_t$ for the stationary anchored profile. For a centered bounded local test $F$ define
$$
 V_W(F)=\int\!\int \phi(x)\psi(u)
                F(\tau_{Wxe}H_{W^zu})\,dx\,du.                    \tag{15}
$$
Tests still see the whole fixed ball about each center. Only the centers are on the line. Write $F_j$ for the centered determining tests of Track 159, with a common bounded normalization.

**Theorem 7.** At either cutoff $d=1,\beta$, strictly improved whole-ball (TI) is equivalent to
$$
            \liminf_{W\to\infty} W^{2d}
              \sum_j2^{-j}\mathbb E|V_W(F_j)|^2=0 .              \tag{16}
$$
In the good case the expression inside the lower limit is $O(W^{-\epsilon'})$ for some $\epsilon'>0$. In the other case one fixed summand before normalization is bounded below by $cW^{-2d}$ for all sufficiently large $W$. The upper implication from (TI) works for any fixed smooth averaging densities of compact support. For the converse one may use a countable family shrinking to $(0,1)$ to avoid choosing $a$ from the law.

**Proof of the upper estimate.** Suppose a family of bounded centered local tests has $\|M_{R^z}F\|_2\le C R^{-s_0}$ for $R\ge1$. The following bound holds for every $\epsilon>0$, including for a single test.
$$
 \|V_W(F)\|_2\le C_{\epsilon} W^{-\min(s_0,(1+z)/2)+\epsilon}.       \tag{17}
$$
Telescope each observation at time $t$ by conditioning on the past at lags $0,1,2^z,4^z,\ldots,R_*^z$, with $R_*\asymp W$. The last conditional mean costs $O(W^{-s_0})$. A difference with larger lag $R^z$ has pointwise norm $O(R^{-s_0})$ including the first step, and is centered conditional on the past at $t-R^z$. Two such differences are orthogonal whenever the time intervals are disjoint.

For overlapping times restrict each terminal experiment over its larger lag to a tube of radius $R(1+\log W)^C$ around its observation center, using the actual incoming price at the beginning of that lag. Take the difference of the two conditional expectations of this **same** restricted observation, with the original conditioning times. This costs $O(W^{-P})$ in $L^2$ for arbitrary $P$ by stationary localization, and preserves conditional centering. For disjoint spatial tubes these differences are orthogonal even at overlapping times. Condition at the later of the two starting times. The part of the earlier experiment still to be revealed uses only its own confined action data. The second difference, given its incoming profile, is a centered function of the independent second tube. This follows by independence on each subinterval cut at the conditioning times. No independence of the incoming prices is required. Thus the relevant pair volume in the normalized integral is at most
$$
 C\min(1,R(1+\log W)^C/W)\min(1,(R/W)^z).
$$
Use Cauchy–Schwarz on these pairs, take square roots and sum over dyadic $R$. This proves (17). Under strict (TI) take $s_0>d$ uniformly. At the benchmark
$$
             (1+z)/2=47/36,\qquad (1+z)/2-\beta=1/12 .
$$
Hence (17) gives the claimed strict improvement, even after summing the weights.

**Proof of the lower estimate.** Condition (15) on the past through zero, and express the input in units $W$. The prediction inside the integral is
$$
 R_{xe} M_u S_W F
     =R_{xe} S_{1/c} K_{Wc}F,\qquad c=(u+W^{-z})^\xi .
$$
This identity follows by composition and scaling. The expansion (2) holds for all large real ratios, with leading term $L_{Wc}PF$, by the bounded final factor in $[2,2b]$. The conditional integral is consequently
$$
   \mathcal B_W L_W PF+O_{L^2}(W^{-d-\epsilon}),\qquad
   \mathcal B_W v=\int\!\int\phi(x)\psi(u) R_{xe} S_{1/c} L_c v\,dx\,du .
$$
On $E$ the maps in this integral tend to the inclusion into $L^2(\mu)$ uniformly as $a\downarrow0$ and $W\to\infty$. This uses strong continuity of translations and scaling by cylinder approximation, invariance of $\mu$, and finite dimensionality. By (33) that inclusion is bounded below. Thus for small fixed $a$ the same holds for $\mathcal B_W$. If (TI) fails at the specified strict threshold, some $PF_j\ne0$ by Track 159. The Jordan lower bound and conditional Jensen give the assertion. $\square$

**A consequence for a putative new mode.** Let $E_{\rm aff}$ be the span of $P F$ for centered bounded affine-invariant local tests of arbitrary fixed radius. This is invariant under every $L_c$ by (4). It is already spanned by smooth bounded affine-invariant cylinders with bounded derivatives, by the local measure property. If nonzero it contains a common eigenvector $\Phi$, so one finite linear combination $F$ of such cylinders has $PF=\Phi$. Let $r$ decrease to zero and in (15) use the fixed macroscopic line and time interval, replacing the integrand by
$$
                  r^{-\Delta}(S_{1/r}F)(\tau_{xe}H_u).           \tag{18}
$$
Then these integrated observations converge in $L^2$ to a nonzero variable. Indeed the difference at scales $r/b$ and $r$ uses $G=b^\Delta S_b F-F$ with $PG=0$. By (2) it satisfies the hypothesis of (17) for some $s_0>d$. By self-similarity the difference costs $O(r^{\delta})$ for some $\delta>0$. Sum geometrically. The same bound holds uniformly for the intervening factors in $[1,b]$ by (4), boundedness of their supports and the common norm bound. The lower estimate in the proof of Theorem 7 after multiplying by $W^\Delta$ gives nonvanishing. The limit is unchanged by adding any spatially $C^2$ function with locally bounded second derivatives uniformly over the time interval. Subtract its affine Taylor polynomial on each stencil. The error is $O(r^{2-\alpha-\Re\Delta})$, which tends to zero since $2-\alpha=z$.

Thus failure entails a nonzero local limit of explicit functions of the rough profile, invariant under smooth additions in this sense. Ergodicity by itself gives no triviality theorem for such limits. In a purely spatial two-dimensional version of (17) the cap is exactly one, with a possible logarithm at equality. For $\Re\Delta<1$ the same construction at a single time works on a spatial disk, using an intermediate spectral cutoff strictly between $\Re\Delta$ and one if necessary. At equality the estimate no longer sums for a single time. The line and time version sums on both sides of one. In general the spatial averaging dimension $m_0$ in this argument must satisfy $m_0>2d-z$. At the benchmark the two required lower bounds are $7/18$ and $5/6$, respectively.

## 7. A deterministic two-branch test equivalent to exclusion

Here is a reduction of the moving-cut problem that needs neither bounded variation of a random middle profile nor regularity of an interface. It uses arbitrary finite wells on one side and **one** well on the other. The signed test is averaged over the gap price. No quantitative uniformity over the lists, the gap weights or the terminal stencils is required.

Take a finite set of distinct sites $z_j$ including zero, and prices $p_j$ modulo constants. Distinguish one site $z_+$ strictly separated from all the others by a hyperplane. For the argument it suffices to use exposed sites of the convex hull. Put
$$
 A(y)=\min_{j\ne +}\{p_j+D_{0,1}(z_j,y)\},\qquad
 B(y)=p_++D_{0,1}(z_+,y),\qquad g(y)=A(y)-B(y).
$$
For an additional price $c$ set $H_c=\min(A,B+c)$, $I_c(y)={\bf1}_{c<g(y)}$. Use a smooth bounded affine-invariant cylinder $F$ with bounded first derivatives, with stencil $x_i$ and defining function $f$ on unanchored heights. Thus $\sum f_i=0$ and $\sum x_i f_i=0$, where $f_i=\partial_i f$. Put $r=1/W$, $y_i=y+rx_i$, $f_{i,c}=f_i((r^{-\alpha}H_c(y_j))_j)$. For $\psi,\rho$ smooth and compactly supported in position and price respectively, define
$$
 \mathcal Q_r=\frac1r\int\psi(y)\,\mathbb E
     \int \rho(c)\sum_i f_{i,c}\{I_c(y_i)-I_c(y)\}\,dc\,dy .      \tag{19}
$$
This is signed. The normalization is what a smooth codimension-one boundary would suggest. No such geometry is assumed.

**Theorem 8.** At $d=1,\beta$, strict (TI) past $d$ is equivalent to the following condition for every fixed choice in (19) along one common sequence $r\downarrow0$.
$$
                        \mathcal Q_r=o(r^{d-\gamma}).             \tag{20}
$$
One may take countable dense data and smooth Fourier tests. The required exponents for this normalized integral are $7/18$ and $11/18$. Equivalently before division by $r$ the exponents are $25/18$ and $29/18=z$. In particular the second threshold asks for a signed error smaller than a time of order $r^z$.

**Proof.** Write $F_{r,c}(y)=f((r^{-\alpha}H_c(y_i))_i)$ and center $F$ at $\mu$. Absolute continuity in $c$ and the chain rule off the finitely many thresholds give
$$
 \mathcal Q_r=-r^{-\gamma}\int\psi(y)\int\rho'(c)
                         \mathbb E F_{r,c}(y)\,dc\,dy .           \tag{21}
$$
There is no derivative of a random interface. The measure-zero tie values make no contribution.

We give the necessary extension of (2) to this experiment. For a finite price list $p$ including zero use $e_p$ on $E$ by approximation with continuous steep wells. For example take $h_k(x)=\min_j(p_j+k|x-z_j|)$ anchored at zero, with $p_0=0$ and $k$ large. They have a common lower bound. On every fixed ball containing the sites in its interior, infima against continuous prices converge uniformly on compact sets of prices to the finite minimum, by the modulus of continuity. Use the proof of Track 159 (32)–(34) with these start restrictions, then (31), to get convergence for $K_b F$ for each $F\in X$. This defines $e_p$ by invertibility on $E$. In particular values are continuous in the finite prices, by the same comparison or uniform convergence of the infima. For arbitrary translated spatial centers use the positive-time evolution first, so that no shifted anchor at an infinite price is needed.

Keep a fixed positive initial duration using the exact factorization
$$
 R_y M_1 S_W=R_y M_{1/2+W^{-z}}\, S_{2^\xi} K_{W/2^\xi}.       \tag{22}
$$
Indeed $S_{2^\xi}$ converts the remaining duration to $1/2-W^{-z}$ and composes the terminal zoom. The left notation means evaluation at center $y$ after evolution. On the right translate the evolved profile by $y$ before the fixed scaling. With $p(c)$ the price list, define a row on $E$ by
$$
 T_{p(c),y}(v)=\mathbb E_{p(c)}[(S_{2^\xi}v)(\tau_y H_{1/2})]\,,
$$
where $H_{1/2}$ now denotes the evolved list. The corresponding rows with duration $1/2+W^{-z}$ converge locally uniformly to these rows. This follows by continuous minimization, the continuity of $E$ on locally uniformly convergent inputs with common lower growth bound from (32)–(34), and the uniform envelope moments. For the latter, compare the cost at the anchor with the trial from zero, and bound negative heights at all sites by a constant plus the logarithmic error in Track 159 (1). The same proof works for a continuous input with the growth bound of §1. The error in (2) after the first factor in (22) is thus uniformly $O(W^{-d-\epsilon})$ on the compact parameter ranges.

To avoid multiplying a mere continuity error by a possibly large slow coordinate, argue by normalization. If $PF\ne0$, along a subsequence
$$
 v_W=L_{W/2^\xi}PF/\|L_{W/2^\xi}PF\|\longrightarrow v,\qquad
 \|v\|=1,\qquad \|L_{W/2^\xi}PF\|\ge c_F W^{-d}.
$$
Equations (20)–(22) imply $\int\psi(y)\rho'(c)T_{p(c),y}(v)\,dc\,dy=0$. Hence this continuous function of $c,y$ is constant in $c$ for each $y$. Let $c\to+\infty$ to delete the exposed site, initially choosing only sites different from zero. The same envelope argument applies since the zero trial remains available. Every nontrivial finite list containing zero has an exposed nonzero site, and deleting successively reduces it to the point input. Thus the row applied to $v$ is independent of every price list at each $y$.

At $y=0$ the row is exactly $e_p K_{2^\xi}$ on $E$ by the duration $1/2$. Here $1<2^\xi<2$ is allowed by the fixed-ratio boundedness proof, or by factoring a larger transition. Its restriction to $E$ equals $L_{2^\xi}$ by commutation, (3) and (4). Finite lists approximate every continuous state by taking denser grids in increasing balls with prices equal to that state there, as in (34). The same uniform lower bound and restriction proof apply. Therefore $L_{2^\xi}v$ is constant on all continuous states. Its stationary mean is zero by centering. This contradicts (33) and invertibility. Conversely if all quotient projections vanish, (22) and (2) give (20) with a power to spare. Continuity and finite-list approximation justify the countable version, using a countable dense set of compactly supported smooth weights in the test-function topology. $\square$

For the point and flat states directly, the prediction at time $1-W^{-z}$ with zoom $W$ has expansion $e_h L_W PF+O_h(W^{-d-\epsilon})$ by (2). In a pure scalar dimension the leading evaluation is $W^{-\Delta}\Phi(h)$. The eigen-equation at either state does not imply a zero value. A single translated well has the same value as the centered point for a parabolic-translation invariant vector, in the sense of positive-time evaluation. Indeed (6) on a point at zero moves it to $-v$ up to an additive constant. For quotient tests with translation-independent projection, (6), (2) and fixed translations on the terminal ball show equality of the projected evaluations by the Jordan argument. For a general finite list the corresponding change is $z_j\mapsto z_j-v$, $p_j\mapsto p_j+v\cdot z_j$ modulo a common constant. It preserves the relative parabolic prices $p_j+|z_j|^2/2$. It does not change all relative prices independently. The deletion step in Theorem 8 is exactly the additional assertion that would be needed.

## 8. Flat cancellation, price integration and what synchronization would have to prove

**Proposition 9 (a planar cut in two transverse dimensions).** Fix a unit normal $e$. On a flat input let $Z(y)$ be an optimizing origin, and $H$ the output at any fixed positive duration. With the stencil in physical units,
$$
 \int_{\mathbb R}\mathbb E\sum_i f_i((H(se+x_j))_j)
               {\bf1}_{e\cdot Z(se+x_i)>0}\,ds=0 .              \tag{23}
$$
This is the signed integral per unit tangential length. There is no assumption that the color changes only once on a normal line.

**Proof.** Give the input slope $v e$. The mean test is constant in $v$ by shear, translation invariance and affine invariance. Differentiating the concave minima for almost every $v$ gives zero mean for $\sum f_i e\cdot Z_v(x_i)$. A compact range of slopes has integrable localization bounds. The projected optimizing origins agree among ties almost everywhere in $v$ by concavity, hence also at zero by shear and spatial stationarity. Shear translates the terminal arguments and adds an affine height, so the derivative expectation is the same at zero. Write $e\cdot Z_i$ as the integral over $a$ of $\mathbf{1}_{e\cdot Z_i>a}-\mathbf{1}_{0>a}$. After using $\sum f_i=0$, the absolute integral is bounded by a constant times the range of the projected origins. Translate by $ae$ and put $s=-a$. This gives (23). $\square$

For the finite-well problem of (19) define $g_0=g(y)$, $u_i=(A(y_i)-A(y))/r^\alpha$, $v_i=(B(y_i)-B(y))/r^\alpha$, and $t_i=u_i-v_i$. There is an exact scalar formula for the inner integral. With $f_i$ evaluated at $(\min(u_j,v_j+s))_j$, put
$$
 L(s)=\sum_i f_i\big((\min(u_j,v_j+s))_j\big)
                     ({\bf1}_{s<t_i}-{\bf1}_{s<0}),\qquad
 J_k=\int s^k L(s)\,ds .
$$
Changing variables $c=g_0+r^\alpha s$ gives $r^\alpha\int\rho(g_0+r^\alpha s)L(s)\,ds$. In particular
$$
                     J_0=f(u)-f(v).                             \tag{24}
$$
Indeed $L$ is the derivative of the cylinder along the minimum of the two branches. The constant translation $s$ on the all-$v$ side disappears. The leading signed coefficient in the smoothed switch therefore retains a correlation with the **actual gap**.

For clarity let $\langle X\rangle=\int\psi(y)\mathbb E X(y)\,dy$. At the benchmark the following truncation suffices.
$$
 r\mathcal Q_r=
  \sum_{k=0}^{k_*}\frac{r^{(k+1)\alpha}}{k!}
          \langle\rho^{(k)}(g_0)J_k\rangle+o(r^{d+\alpha}),
 \qquad k_*=2\ (d=1),\quad k_*=3\ (d=\beta).                   \tag{25}
$$
In fact $L$ is bounded and vanishes for $|s|>\max_i|t_i|$. The moments of the latter maximum are at most logarithmic in $1/r$ by the endpoint reconnection estimate of Track 159 §1, uniformly on the fixed compact sets. Minima over a fixed list inherit that modulus. Taylor's inequality bounds the remainder by $O(r^{(k_*+2)\alpha}(1+|\log r|)^C)$, which suffices since $4\alpha>1+\alpha$ and $5\alpha>z$. There is also some $a_0>0$ for which each bracket in (25) is $O(r^{a_0})$. In the reversed field the cone estimate in units $r,r^\alpha,r^z$ makes all minimizing paths from the terminal stencil and center to the finite initial list pass through a common point except with probability $O(r^{c})$. The speeds in these units are $O(r^{z-1})$, admissible as in Track 159 §7.2. On this event the two increments coincide by swapping, so $t_i=0$. Apply Hölder to the logarithmic bounds. This gives a positive power, with no numerical claim that it reaches even the first required exponent in (25).

Equation (25) identifies a finite signed sum on which a sufficient estimate is also necessary. Bounding terms individually would ask for the following little-oh exponents $d-k\alpha$ on the brackets.

| Cutoff | $J_0$ | $J_1$ | $J_2$ | $J_3$ |
| --- | --- | --- | --- | --- |
| $1$ | $1$ | $11/18$ | $4/18$ | unnecessary |
| $11/9$ | $22/18$ | $15/18$ | $8/18$ | $1/18$ |

Cancellation among the brackets is allowed. Lemma 7.5 of Track 159 matches two branches on a disk with positive probability. It neither samples the switch with weight $\rho(g_0)$ nor controls the signed terms with weights $\rho^{(k)}(g_0)$. For instance (24) does not reduce to the difference of two unweighted expectations when the gap is correlated with the increments. Even ideal matching given a flag leaves the mass difference times the difference of the two flag-conditioned means, as in Track 159 (41). The spatial dependence in (41a) rules out applying affine-quotient mixing directly to that flag.

In one transverse dimension Monge turns a half-space color into a single cut. In (19), when the added site is the rightmost one, the color is $\mathbf{1}_{y>Y}$ outside ties. At fixed price the integrated test in position, divided by $r$, is $\psi(Y)$ times the local cut functional of Track 138 (9) in units $r$, up to $O(r)$, by the change $y=Y+rs$. The leftmost case changes the sign. Price integration removes any exceptional tie prices by Fubini. In two transverse dimensions (23) is the corresponding exact flat centering. The normal-line identity supplies no single marked center transported by composition. There can be different competing regions on different lines and the selected branch at an intermediate time has to be retained. Equations (19) and (25) avoid a perimeter assertion but still require a signed estimate.

## 9. A restriction from positivity at zero spatial frequency

There is a stronger endpoint test than simply asking for small static variance. The exceptional case in deriving it would be a slow field with zero fresh-slab variance density. We can classify such fields using the prescribed-well construction and a second derivative on lattice prices.

Use a centered vector $\Phi$ in $E$, and fix $t>0$. Define its innovation and the zero-frequency variance density by
$$
 I_t(x)=\Phi(\tau_x H_t)-M_t\Phi(\tau_x H_0),\qquad
 q_t(\Phi)=\int_{\mathbb R^2}\mathbb E[I_t(x)\overline{I_t(0)}]\,dx . \tag{26}
$$
The second quantity is real and nonnegative. It is the limit of the variance of the integral on a square divided by the area. We use $t=b^z-1$ below.

**Theorem 10.** At $d=1$ or $d=\beta$ the exact kernel on the centered subspace is
$$
 \{\Phi\in E\,\mid\,\mu\Phi=0,\ q_t(\Phi)=0\}
       =\mathrm{span}\{U_1,U_2\}+\sum_i N_i E.                  \tag{26a}
$$
The second summand consists of actual spatial derivatives by (5a). In particular **every nonzero vector coming from the centered affine quotient has strictly positive innovation density** through one, and through $\beta$ after Milestone 1. In those two cases $N_i=0$.

### 9.1. Localizing a slow spectral vector

In this section any prescribed inverse power can be used in a stationary local approximation of $\Phi$. Indeed represent $\Phi=PF$ by a bounded local test and use the deeper spaces from the proof of (11). The right representatives agree under $\mu$ and on common continuous states with a lower growth bound admissible for both spaces. To check the second assertion, use the common approximating samples in Track 159 (34) with the smaller of the two allowed growth exponents, off the null set of disagreement. Apply the continuity assertion there to the vectors in the range of $K_b$. We only need inputs with growth exponent sufficiently close to $\alpha$. In a space with weight $s'$ take an expansion with terms supported at dyadic $R$ bounded by $C R^{-s'} E_R$. For stationary input these terms have all fixed moment norms $O(R^{-s'})$. We can choose $s'$ arbitrarily large, with $m'=\lceil s'/\gamma\rceil+1$ and admissible growth exponent just above $\alpha$.

At any fixed $t$, an observation at $x$ can therefore be replaced to error $O_A(L^{-A})$ in any fixed moment by using only terms with $R\le L/8$ and actions confined within distance $L$ of $x$ over the slab. One can use the trial from the center and the kinetic lower bound for localization, clipping the local approximation at a large polynomial level before confining it. Use high moments of the original truncation to pay for clipping. Center conditionally as in (26). For centers farther apart than $2L$ the replacements are orthogonal by confined independence. Thus the covariance in (26) decays faster than any power. This proves the claimed variance formula by dominated convergence. The same proof applies to cross covariances with
$$
                    Y(x)=G(\tau_x H_0)\,Z(x)
$$
where $G$ is bounded measurable and $Z(x)$ translates a bounded centered test of the fresh action data confined to a fixed compact cylinder. The covariance of $Y$ itself vanishes for sufficiently separated centers, even if $G$ uses the whole input.

If $q_t(\Phi)=0$, integrate the two fields over the same increasing squares, divide their covariance by area, and use Cauchy–Schwarz. This proves
$$
           \int\mathbb E[I_t(x)\overline{G(H_0) Z(0)}]\,dx=0 .    \tag{27}
$$
In particular a change of probability on any bounded part of the fresh slab preserves the spatially integrated mean, tested against the input. The localization argument also gives absolute integrability in $x$ of the $L^1(\mu)$ norm of $\mathbb E[I_t(x)\overline{Z(0)}\mid H_0]$, since the confined replacement has zero such expectation at large distances. Hence (27) gives the conditional integral identity for almost every incoming $h$. We will only need countably many changes of probability.

### 9.2. From a slab change to lowering finitely many input prices

Write $V_t(g,x)=\mathbb E_g\Phi(\tau_x H_t)$, defined also for a continuous price with isolated downward changes or a locally finite grid of allowed starts. Take a typical continuous $h$ and lower its values at a finite list $z_j$ by fixed amounts $a_j>0$, obtaining $h'$. We claim that
$$
                    \int (V_t(h',x)-V_t(h,x))\,dx=0 .          \tag{28}
$$
It suffices first to take rational sites and rational positive savings. We justify the conditioning and spatial tail in some detail since an arbitrary small unconditional error cannot be divided by the probability of the wells.

Use a layer of duration $\delta\downarrow0$ at the **beginning** of $[0,t]$. In its units put $H_j=a_j/q(\delta)$, $r_j=H_jw(\delta)$. Impose the confined cheap trips of *Pairs*, lemma on cheap crossings, in the balls of radius $r_j/4$, and the simultaneous confined lower tests in the balls of radius $3r_j$. Call this local event $E_\delta$. Its probability divided by that of the cheap trips alone tends to one, by the $o(p(H_j))$ error and independence across sites. Take $Z(0)=\mathbf{1}_{E_\delta}/\mathbb P(E_\delta)-1$ in (27) for each fixed $\delta$. Use a sequence of rational durations.

The exterior lower bounds for paths avoiding the open $r_j$ balls have a random constant with uniformly bounded moments of every order under this conditioning. Indeed the exterior data are independent of all the cheap trips jointly, and imposing the lower tests costs a factor at most two in the conditional **probability bound**. The same holds for upper trial paths away from the balls. More explicitly, on compact sets away from the sites the diagonal trips of duration $\delta$ stay within a vanishing distance of their endpoints with high probability by the kinetic bound at a cut. The existence of such confined trips with the usual upper bound is an exterior event. For upper trials needed uniformly over all positions one can use diagonal trips inside distance $1/4$ at positions outside a fixed enlarged ball of the sites, allowing radius $(1+|x|)/4$ farther away. The bound at a cut and the logarithmic correction give the usual upper trials except on failure of a large field-constant bound. For moment control on that failure one can instead use the following construction.

For $|x|$ outside a sufficiently large fixed ball, take the best diagonal connection on a grid of $2^k$ equal steps, all nodes at $x$, constrained to stay within distance $(1+|x|)/4$ of $x$. In the ordinary field, (1) of Track 159 at a cut ensures the unconstrained step optimizers stay inside once $2^k\ge C(1+U)^C$, simultaneously for such $x$ and $\delta\le1$. Their concatenation costs at most $C(1+U)^C(1+\log(2+|x|))^C$. Thus the least constant for these exterior upper trials has all moments also conditionally, by independence from the trips and the probability ratio. For a bounded region containing the sites use the cheap trip to one site and a connection during the remaining positive time. This gives bounds for the full experiment, with no need for a pointwise upper bound on the thin-layer output near a cheap trip.

For the lower bound split any path in the thin layer at visits and exits as in *Pairs*, “A finite list of prescribed minima”. Each completed exit pays at least $2H_j^2 q(\delta)-a_j-o(1)$. For clarity one need not absorb an unbounded random exterior error once per exit. On an exterior piece between bounded endpoints the negative error is at most $C U_{\rm ext} l^\kappa(1+|\log l|)^C$ at duration $l$. If there are $n$ exits, the sum is at most $C U_{\rm ext}(n+2)^{1-\kappa/2}$ by concavity and total duration at most one. For small $\delta$ each completed exit pays at least one, so this sum less the exit payments is bounded above by a polynomial in $1+U_{\rm ext}$. On the first and last exterior pieces absorb spatial logarithms with part of the kinetic cost. With $|h(x)|\le N(1+|x|)^{a}$, $a$ just above $\alpha$, this proves a lower bound $-C_*(1+|x|)^a$ on the thin-layer output, with all moments of $C_*$ uniformly bounded for fixed $h$ and list. On bounded exterior constants the exit payments diverge, a final visit without exit gives the prescribed saving up to $o(1)$ and the no-visit lower bound at a converging sequence of endpoints is the incoming value up to $o(1)$. The latter two statements use continuity of $h$ and the short kinetic penalty, exactly as for (34) of Track 159. The cheap trials and the exterior diagonal trials on a countable dense set away from the list give the matching upper comparisons against continuous prices.

Consequently, after the remaining independent time $t-\delta$, the output on compact sets converges in law to the evolution from $h'$ for time $t$. To see this, couple the remaining durations in one continuous field. Use the preceding lower bound for any convergent subsequence of optimizing starts and the upper trials at the list and at a dense set for the reverse inequality. Quadratic localization and uniform continuity of the remaining costs on compact sets make the convergence locally uniform in the terminal position. The estimates above and the independent field bound give polynomial growth bounds with all moments for the anchored output. Thus the expected local eigenfunction converges by the continuity of the range of $K_b$ and (29) of Track 159. Without the conditioning the same limit uses $h$.

Here and in the grid argument below, the spatial tails can be checked with the following explicit estimates. For $L=|x|$ large, consider the final ball $B(x,L/8)$. Output heights on $B(x,R)$ are bounded in absolute value, after any common price normalization used in the comparison, by $C_*(1+L+R)^a$ with $C_*$ of bounded moments. This follows by quadratic minimization for the lower bound and the stated trials for the upper bound. In the case of the conditioned layer a path entering a fixed neighborhood of the list and ending near $x$ pays a kinetic cost of order $L^2$ after its last visit. More generally, an optimizer ending in $B(x,L/8)$ that leaves $B(x,L/2)$ has probability $O_A(L^{-A})$ for all $A$. For paths avoiding the inner balls cut at the excursion and retain part of the kinetic penalty in the exterior and ordinary bounds. For paths hitting an inner ball use the last exit and the remaining travel to the endpoint, retaining part of that kinetic cost. The previous lower estimates pay all earlier visits. The resulting penalty dominates $C_*(1+L)^a$. These are simultaneous comparisons for all the endpoints in the smaller ball.

The terms of the eigenfunction expansion at radii $R>L/8$ cost in expectation at most $C L^{-s'+m'(a-\alpha)}$ by the output bounds. Choose $s'$ large and $a$ close enough to $\alpha$ to make this summable in the plane. For smaller radii clip the whole truncated expansion at $L^K$, with $K>am'+2$ and then use high moments to bound the omitted part by $O_A(L^{-A})$. The clipped confined experiment has the identical law under the conditioning and without it by separated independence. The excursion probability pays for the clip. This gives an integrable majorant independent of small $\delta$ for the **difference** of expectations. Taking the limit in (27) proves (28). The same estimates are locally uniform for strictly positive savings, with continuity at zero obtained by omitting the zero changes and using the direct positive-time comparison. After taking a countable intersection we can therefore fix one ordinary $h$ with this property for all finite rational-site lists and all positive real savings. Only this one $h$ will be used.

### 9.3. A grid calculation

Fix a rational mesh $\eta\in(0,1]$ and let $a=(a_i)_{i\in\mathbb Z^2}$ be real prices on $\eta\mathbb Z^2$ with $|a_i|\le N(1+|\eta i|)^{a_*}$, where $\alpha<a_*<1$ is sufficiently close to $\alpha$. Here $a_*$ is a growth exponent. For two grids differing at just one site,
$$
            \int (V_t(a',x)-V_t(a,x))\,dx=0 .                   \tag{29}
$$
Indeed use (28) twice with all lattice points of $B_n$ lowered to the two lists of values minus a common $M_n=C(1+n)^{a_*}$, taking $C$ large enough to put both below $h$ there. Normalize back by adding $M_n$. Off the lattice list the price is $h+M_n$. The resulting prices have a common lower growth bound and an upper trial within bounded distance at cost $O((1+|x|)^{a_*})$ uniformly in $n$. Outside $B_n$ use the background and inside it use a grid point. They converge against continuous coercive connection prices to the desired grid minima. The two evolutions agree on distant comparison balls unless a path visits the single changed start. Thus the same spatial tail argument as above, now with no conditioning, justifies passage to the integral. The argument works for each grid, without any uniformity in $N$.

Average $V_t(a,x)$ over a fundamental square of area $\eta^2$ with normalized measure and call the result $f(a)$. Write $(\theta_i a)_j=a_{i+j}$. It follows that
$$
          \sum_i (f(\theta_i a')-f(\theta_i a))=0                 \tag{30}
$$
for a single-site change. Also $f$ ignores additive constants. Smooth the prices by independent noises with a compact smooth density on $[-\delta,\delta]$, and denote the resulting function by $f^\delta$. Equation (30) persists. If $\partial_j$ denotes a derivative in grid price $j$, differentiation gives
$$
 \sum_j\partial_j f^\delta=0,\qquad
 \sum_i\partial_{-i} f^\delta(\theta_i a)=0,\qquad
 \sum_i\partial_{-i,k-i} f^\delta(\theta_i a)=0\quad\text{for every }k.       \tag{31}
$$

Here is a justification of the infinite differentiations and signed pairings. At observation centers in the fundamental square confine the experiment to starts and paths in $B_L$ and restrict the expansion of $\Phi$ to $R\le L/8$. Use the same polynomial clipping as above. The difference from $f$ is $O((1+N)^C L^{-A})$ for as large a fixed $A$ as required by choosing $s'$ large and $a_*-\alpha$ small. The bound follows from the same large-radius estimate and kinetic comparison, with a polynomial in $N$ by Markov's inequality. For the clipped approximation use a fixed default when the confined minimization fails. For $0<\eta\le1$ the estimates are uniform since a grid trial within distance two suffices. Telescope over dyadic $L$. After smoothing, the first two coordinate derivatives of each difference satisfy the same bound times $C_\delta$ by differentiating the noise density in at most two coordinates. There are $O_\eta(L^4)$ ordered pairs of coordinates. Directional differentiations along constant or polynomial-growth grid directions are justified by summing these bounds. This proves the first equality of (31) also by differentiating an additive shift. Differentiating (30) at site zero gives the second, and differentiating that at site $k$ gives the third. For these translated sums, to bound a derivative at a remote site one needs only terms at radii comparable to or larger than the distance to that site. On balls of those radii about a translated center, the original growth bound costs $C(1+N)L^{a_*}$. The basic tail estimate still has the same power $-s'+m'(a_*-\alpha)$ there. More explicitly, differences at radii $L,2L$ use only grid points within $O(L)$ of the translated center. At centers within $O(L)$ of zero the output bound for the true experiment is $C_*(1+L+R)^{a_*}$. Thus the approximation errors at both radii have the same polynomial-in-$N$ bounds. This avoids paying a new factor $(1+|i|)^{C}$ with an uncontrolled exponent.

For $a_i=H_0(\eta i)$ or its multiples of magnitude at most one, the estimates hold in every fixed moment. Local action of any coordinate $\ell$ of $P$ costs at most an additional $C L^d(1+\log L)^C$ by (10), and height factors of degree two cost $O(L^{2\alpha})$ in moments. All series below thus converge absolutely after pairing, by choosing the fixed $A$ sufficiently large. For identities involving a sum over translations the signed pairing of a pointwise zero sum deserves care. In (31) after recentering, a partial sum of local approximations at scale $L$ has all terms supported on $B_{C L}$, since a derivative at the specified site is zero outside that range. The error in $L^2(\mu)$ to the zero sum is bounded by the summed tails just estimated. Pair the partial sum with the density on $B_{CL}$ and let $L$ tend to infinity. This also justifies insertion of the height factors. The same argument applies to the first equality and its derivatives.

Let $h_i=H_0(\eta i)$ and choose a coordinate $\ell$ killing the constant, the $U_i$ and $\sum_i N_i E$. Such a coordinate is translation invariant by (5). Set $g(u)=\ell[f^\delta(u h)]$, $0\le u\le1$. Then $g(0)=g'(0)=0$ by (12). Twice differentiating and using the first identity in (31) gives
$$
 g''(u)=-\tfrac12\sum_{j,k}
       \ell[(h_j-h_k)^2\partial_{j,k} f^\delta(u h)] .
$$
By translation invariance of $\ell$ and invariance of the derivatives under addition of a constant, the terms with $k-j=l$ sum to
$$
          \ell\left[h_l^2\sum_j\partial_{j,j+l}
                                    f^\delta(\theta_{-j}u h)\right]=0
$$
by the last identity of (31). Thus $g(1)=0$. This computation uses no sign assumption on the second derivative of an eigenfunction.

Finally remove the price smoothing, then let the mesh tend to zero. On each fixed compact range of the experiment, continuous minimization and the continuity of the positive-time representative give convergence. One may use the unrestricted output first at a fixed input, then the uniform tail estimates to pass through the local densities. More precisely approximate all experiments by the same radius cutoff with $L^2$ error $O(L^{-A})$ uniformly in the mesh and bounded smoothing. The signed tail after telescoping is $O(L^{-A+d+1})$. At fixed $L$ pair the approximation with $Z_{CL}$. Its difference from the unrestricted experiment in that pairing is at most $O(L^{-A+d+1})$. For the unrestricted experiment use ordinary $L^2$ convergence by dense grid approximation and the stationary growth bounds. Now let $L$ tend to infinity. This yields $\ell M_t\Phi=0$, since the cell shrinks to zero. Indeed $M_t\Phi\in X$. Restrict an atomic expansion of this function to radii at most $CL$. The discarded $L^2$ norm is $O(L^{-s})$, so the error against the local density is $O(L^{d-s}(1+\log L)^C)=o(1)$. The restriction pairs exactly by §4 and its projection converges in $E$. This identifies the limit with the original pairing. By (3), $\ell\Phi=0$. Every coordinate annihilating the constant, the linear responses and the displayed derivative space was allowed. Since $\Phi$ is centered, this proves the required inclusion. No diagonalization was used in this proof.

For the converse apply (12a) at time one. The innovation of $U_i$ is the spatial derivative, in the distributional sense, of the centered field obtained by subtracting the conditional mean given $H_0$ from
$$
      H(t,x)-H(0,x)+b_1(\tau_x H_t).
$$
Here $H(t,x)$ uses the stationary space-time height with its temporal constants retained. Indeed before centering, adding back $H(0,x)$ gives the expected height one further unit of time ahead. Its spatial derivative is $U_i(\tau_x H_t)$ in $L^2$ by (12a) and stationarity. Distributional differentiation commutes with conditional expectation. The centered scalar field has integrable covariance by the same confined approximation as in §9.1, using localization over a duration $t+1$ and integrating out the last unit. Thus the variance of its pairing with $\partial_i\varphi_R$ is $O(\|\partial_i\varphi_R\|_2^2)=O(R^{-4})$ for a smooth compact averaging density $\varphi_R(x)=R^{-2}\varphi(x/R)$. The large-area variance formula, equivalently (34) below, yields $q_t(U_i)=0$. For the derivative summand, take $w=N_i v$ with $v$ in a generalized block of real dimension $\delta\le d-1$. By (5a), its innovation is the derivative of the innovation of $v$ in $L^2$, since $M_t$ commutes with translations and is a contraction. That undifferentiated innovation has integrable covariance by §9.1. The very same smooth averaging argument gives $q_t(w)=0$. This proves (26a). The assertion on the affine quotient follows from $J_1 PF=0$ on affine-invariant tests and $J_1 U_i=e_i$. $\square$

## 10. Milestone 1 reduces to a sublogarithmic static variance bound

Take a smooth compactly supported real density $\varphi$ of mass one on the plane, $\varphi_R(x)=R^{-2}\varphi(x/R)$, and
$$
     A_R F=\int \varphi_R(x)F(\tau_x H_0)\,dx .
$$
There is **no time evolution in this statistic**.

**Theorem 11.** For the centered tests of (36a), precisely one of the following holds.

* Strict (TI) past one holds and $\sup_{R\ge2,j} R^2\mathbb E|A_R F_j|^2<\infty$.
* For every sufficiently large $R$,
$$
            R^2\sum_j 2^{-j}\mathbb E|A_R F_j|^2\ge c\log R .    \tag{32}
$$

Thus it suffices to show
$$
        \liminf_{R\to\infty}\frac{R^2}{\log R}
                  \sum_j 2^{-j}\mathbb E|A_R F_j|^2=0 .          \tag{33}
$$
In particular an ordinary area-order variance bound for these static averages would already break the prediction threshold at one. This criterion does not require the static averages themselves to be hyperuniform.

**Proof.** In the good case the dyadic prediction differences used for (17), now on a single time slice, have pointwise norm $O(B^{-1-\epsilon})$ at spatial scale $B$. Two such differences at distance $v B$ have covariance bounded by $C_N(1+v)^{-N}$ by confining each experiment to a radius smaller than half their separation and using conditional centering. This bound is uniform for $B\ge1$ by rescaling stationary localization. Interpolate with the pointwise squared norm to get an integrable covariance bound $C B^{-2-\epsilon'}(1+v)^{-3}$ with $\epsilon'>0$. Hence the norm of the spatial average of each difference is at most $C R^{-1} B^{-\epsilon'/2}$. Sum all scales. The last prediction tends to zero by the assumed bound. All constants are uniform on the bounded unit-ball class.

In the bad case the span of $P_1 F_j$ is invariant under $L_c$ for $c\ge1$ because the scaled tests are supported on the unit ball and the determining algebra spans its projected quotient by bounded convergence. Here $P_1$ denotes the projection through one. Thus some finite linear combination $F$ of the centered $F_j$ has $P_1F=\Phi$ a nonzero common eigenvector, $0<\delta=\Re\Delta\le1$. By Theorem 10 the innovation of $\Phi$ over duration $t=b^z-1$ has $q_t(\Phi)>0$.

Condition the terminal average successively at lags $t_n=b^{nz}-1$, $n\ge0$. These conditional differences are orthogonal. In the units $B=b^n$ the $n$th difference has the law of the spatial average at radius $R/B$ of the innovation of $K_B F$ over time $t$. Indeed the first conditional prediction at lag $t_n$ is $K_B F$ on the input scaled to those units, and $(t_{n+1}-t_n)/B^z=t$. The prediction one step farther into the past is its conditional expectation. From (2) at one, the difference between this average and $B^{-\Delta}$ times the corresponding innovation average of $\Phi$ costs $O(B^{-1-\epsilon})$ in $L^2$, even without any spatial gain. By (26) and dominated convergence,
$$
 \lim_{L\to\infty} L^2\,\mathbb E\left|
        \int\varphi_L(x) I_t(x)\,dx\right|^2
       =q_t(\Phi)\int|\varphi|^2>0 .                             \tag{34}
$$
Choose $1/(1+\epsilon)<a_1<a_2<1$. For $R^{a_1}\le B\le R^{a_2}$ the main norm is at least $c B^{1-\delta}/R\ge c/R$ and the error is $o(1/R)$ uniformly. Summing the squares over this interval gives $c R^{-2}\log R$. Finite weighted Cauchy–Schwarz transfers it from $F$ to (32). This argument also handles complex dimensions and Jordan blocks since a pure eigenvector was selected in the invariant span. $\square$

There is also a test-by-test version. If $P_1 F_j\ne0$, the normalized vectors $L_B P_1F_j/\|L_B P_1F_j\|$ lie on a compact unit sphere in the centered projected quotient span. There $q_t$ has a positive minimum by Theorem 10. The convergence in (34) is uniform on that sphere by polarization on a finite basis. Also $\|L_B P_1F_j\|\ge c_j B^{-1}$ by Jordan form. The same intermediate scales prove $R^2\mathbb E|A_R F_j|^2\ge c'_j\log R$ for this individual test. Thus in (33) one may instead ask for vanishing lower limits separately for each $j$, even on different sequences.

The logarithm distinguishes the two milestones. For a dimension above one, the scaled squared contribution at $B\ll R$ is of order $B^{-2(\Re\Delta-1)}$. This is summable. At the endpoint $\beta$ the exponent of that summable tail is $4/9$. A finite static variance density therefore cannot by this argument exclude the second interval. The corresponding spacetime average in §6 avoids this particular loss.

One can also read (34) using the stationary spatial field of a pure eigenvector. The eigen-equation gives exactly
$$
 \mathbb E|A_R\Phi|^2
   = \mathbb E\left|\int\varphi_R I_t\right|^2
        + b^{-2\Re\Delta}\mathbb E|A_{R/b}\Phi|^2 .              \tag{35}
$$
Here $M_t\Phi=b^{-\Delta}S_{1/b}\Phi$ follows from $K_b=S_b M_t$. This is the martingale variance identity with a nonnegative fresh contribution. For an obstructing eigenvector at dimension one, iteration and (34) give $R^2\mathbb E|A_R\Phi|^2/\log R\to q_t(\Phi)\|\varphi\|_2^2/\log b$. This is consistent with ergodicity. Positivity of the transition rules out a nonnegative centered eigenvector by (33), but the functions and their signed densities here change sign. Association of underlying costs does not make an affine-invariant test of increments monotone. In particular positivity does not by itself give (33) of this report.

## 11. An exact zero-frequency test at both cutoffs

There is a second consequence of Theorem 10. We can replace the Gaussian band in (36a) by the **single frequency zero**, provided we first difference two adjacent prediction scales in the same stationary history. Fix $b\ge2$ and let $\mathcal F_{-u}$ be the past through $-u$. Define
$$
 \begin{split}
 D_W^F(x)&=\mathbb E[F(\tau_x H_0)\mid\mathcal F_{-(W^z-1)}]
       -\mathbb E[F(\tau_x H_0)\mid\mathcal F_{-((bW)^z-1)}],\\
 \mathcal E(W)&=\sum_j2^{-j}\int\mathbb E
                  [D_W^{F_j}(x)\overline{D_W^{F_j}(0)}]\,dx .
 \end{split}                                                     \tag{36}
$$
Each integral converges absolutely and is nonnegative. It is the variance per unit area of the integrated prediction difference in the infinite-area limit. This definition only takes that limit at fixed $W$.

**Corollary 12.** At $d=1,\beta$ the following are equivalent.
1. Strict (TI) past $d$.
2. $\liminf_{W\to\infty}W^{2d-2}\mathcal E(W)=0$.
3. $\mathcal E(W)=O(W^{2-2d-\epsilon})$ for some $\epsilon>0$.

Thus at one it suffices to get arbitrarily small area-normalized variance **on just one scale at a time**. At the second threshold the exact extra price on this variance is $W^{4/9}$. The sign of a spatial covariance away from zero is unrestricted.

**Proof.** By changing units,
$$
               \mathcal E(W)=W^2\sum_j 2^{-j} q_{b^z-1}(K_W F_j).        \tag{37}
$$
In this formula the square root of $q_t$ is a bounded seminorm on $X$ for $s>1$. For a unit atom at $R$ covariance is bounded uniformly out to distance $C_t R$ by stationary moments, and by $C_N v^{-N}$ at distance $vR$ for sufficiently large $v$. Confine to disjoint tubes, using the centered approximations of §9.1. In detail the escape probability is smaller than any power of $vR$ by the trial from the center, the kinetic penalty and the stationary growth bound. Clipping at a large power of $vR$ costs arbitrarily little by the moment bounds. For two atoms the same argument gives integrated absolute covariance at most $C\max(R,R')^2$. To sum on $X$ when $1<s\le2$, it is enough to use the variance-per-area formula separately on each atom, which bounds the square root by $C R$ uniformly in the square size. Minkowski and the weighted sum give the seminorm bound for the limiting square-root variance, by approximation uniformly in the square size. For the actual integrals in (37) take $s>2$, possible throughout by (11), so the absolute cross-covariance estimates also sum. This proves (37) and the upper implication by (2).

If exclusion fails at one, use the pure eigenvector combination from Theorem 11. Its contribution to the right of (37) before the factor $W^2$ is bounded below, up to a constant by finite weighted Cauchy–Schwarz, by
$$
          \big(W^{-\Re\Delta}\sqrt{q_{b^z-1}(\Phi)}
                              -C W^{-1-\epsilon}\big)^2
$$
for large $W$, by the seminorm bound and Theorem 10. This precludes 2 at either cutoff. If exclusion holds at one but fails at $\beta$, (5) gives full translation invariance through $\beta$. Repeat the combination argument using $P_\beta$ and error $O(W^{-\beta-\epsilon})$. This proves the equivalence. $\square$

After the first threshold has been crossed, the same test can use the zero-frequency variance density of the **prediction itself**. The square-root variance per area of the prediction at scale $W$ tends to zero as $W\to\infty$ uniformly in the averaging-square size, in the sense of the bound $C W^{1-s_0}$ for some $s_0>1$. The proof uses the orthogonal prediction **differences** at $W,bW,\ldots$. The norm bound $O(W^{-s_0})$ for $K_W F$ alone does not estimate an integral of static covariances. For each fixed averaging square telescope in $L^2$, with the final prediction tending to zero by contraction and the prediction bound. The uniform variance-per-area estimate for each difference is $C(b^k W)^{2-2s_0}$ by the proof of (37), summable in $k$. Thus the limit for the prediction exists and equals $\sum_{k\ge0}\mathcal E(b^k W)$ after summing the test weights. Its lower-limit test at $\beta$ is equivalent as well. This use of positivity concerns whole prediction differences, with no division by a small spectral density.

## 12. What transfers to one transverse coordinate

At $\kappa=1/3$ take $\alpha=\gamma=1/2$, $z=3/2$. Track 138, Theorem 3.1 supplies the low-frequency improvement strictly past $1/2$ for the smooth quotient tests under its own stated hypotheses, including the disjoint-trip inequality. Equivalently its proof (15) already gives a power improvement for the macroscopic smoothed prediction. For a Gaussian one can use (8) there with a positive widening and the bounded total mass outside that window. This uses neither a Brownian input formula nor a Burke property.

If the one-coordinate counterparts of Track 159 (2), (30) and (33) are available, the same finite-dimensional argument upgrades that conclusion to strict whole-interval prediction past $1/2$. One must distinguish those array and compactness inputs from the disjoint-trip hypothesis in Track 138. Under those additional hypotheses the remaining interval is $(1/2,1]$. Theorem 8 has the same proof with a single coordinate. Its endpoint asks for $o(r^{1/2})$ in (19). There is a direct quantitative comparison of that requirement with the marked renewal of Track 138.

For a fixed finite list on the line and an exposed rightmost site, use (19) with the full terminal duration one. At an intermediate time the split into left and right starts is a cut by Monge. More explicitly, choose the leftmost minimizer at every terminal point. Its initial position is a nondecreasing left-continuous function and the two colors occupy complementary half-lines, since the finite extreme starts win at the corresponding ends by the kinetic bound. Under a further slab the leftmost map composes, so after this first step the ordinary marked-cut process applies. Fixed prices in a compact interval suffice. At time $1/2$ the profile grows quadratically at infinity, so one should not simply assume the sublinear norm of Track 138, Lemma 3.3 there. For the following rate comparison it is enough to use the original continuous inputs of Track 138 §§3–4, for which that issue does not arise.

In the notation of Track 138 (14), spatial width $L\asymp W$ and remaining width $W'=W^u$, $0<u<1$, give the two errors
$$
          C(1+N_0)^C \big(W^{-uc}+W^{u-1}\big)                 \tag{38}
$$
after removing the factor $L^{-1}$. The first is loss of memory of the centered signed cut observable, the second is the cost of freezing the smooth spatial weight. The best common exponent from these two bounds is $c/(1+c)$, by taking $u=1/(1+c)$. The middle variation costs $W^\alpha$ in physical height units, so this gives the exponent $1/2+c/(1+c)$ before arbitrarily small losses. The scale and tail summations are those of Track 138 (12)–(15), choosing the near-region loss after $u$. This calculation concerns the **stated estimates**. They only supply some $c>0$ and do not give $c>1$ or endpoint little-oh at $c=1$. The one-coordinate improvement has no guaranteed exponent as large as $1$ from these estimates alone.

**An improvement by telescoping the weight.** Under exactly the marked estimates of Track 138, Lemma 3.3, the gain $c/(1+c)$ in (38) can be replaced by $\min(c,1)$ up to a logarithm at $c=1$. For the continuous middle inputs in its proof, condition on them throughout. Record cuts $Y_j$ at decreasing dyadic remaining widths $R_j$ starting at $W$ and ending in $[1,2]$, and write $Y$ for the final cut. After the usual $O(L^{-2})$ error for replacing the test weight within the terminal stencil, expand
$$
 \phi_L(Y)=\phi_L(Y_0)+\sum_j(\phi_L(Y_{j+1})-\phi_L(Y_j))
                        +(\phi_L(Y)-\phi_L(Y_{\rm last})).
$$
Multiply by the final signed cut functional $Q$. The first term costs $C L^{-1}W^{-c}(1+N_0)^C$ in expectation by that lemma. For a difference in the sum condition at $Y_{j+1}$, meaning at its deterministic recording time with the whole marked state known. The conditional expectation of $Q$ is bounded by $C(1+N_{j+1})^C R_{j+1}^{-c}$. The displacement $Y_{j+1}-Y_j$ has second moment norm $O(R_j(1+N_0)^C)$ by the one-step displacement estimate of Track 138 §4.1 and its marked moment bounds. Thus Cauchy–Schwarz bounds the term by $C L^{-2}R_j^{1-c}(1+N_0)^C$. Boundedness of $Q$ and the final displacement bound give $C L^{-2}(1+N_0)^C$ for the last term. Sum to obtain
$$
 |\mathbb E_2 D_\lambda(a_0)|\le C(1+N_0)^C L^{-1}
 \left(W^{-c}+\frac{1+\sum_j R_j^{1-c}}{L}\right).              \tag{39}
$$
In the integration against the middle variation, apply the annular tail argument of Track 138 §3.3 to the original unsplit expression outside $W^{1+\eta}$. Inside, (39) applies with an arbitrarily small power loss by choosing $\eta$ small. With $L\asymp W$ this gives every smoothed prediction exponent below $1/2+\min(c,1)$. For the narrow or widened low-frequency test the same estimate permits $L=W^{1-\epsilon}$ with arbitrarily small additional loss. A marked power $c>1/2$ would therefore suffice at the one-coordinate endpoint, subject to the spectral upgrade for whole-interval TV. The renewal in Track 138 only supplies $c>0$. No Brownian or Burke input enters this improvement.

In one coordinate the time-averaging comparison of §6 has cap $(1+3/2)/2=5/4$ if one averages over space and time, and the static cap is $1/2$. In two coordinates the exact obstruction left by (25) is different. Even a hypothetical single-cut bound before summing patches would need a way to control their signed aggregate. None of these arguments uses independence of unbounded spatial faces. Theorem 6 of the dilation note concerns growing tests on those faces and supplies no negative conclusion for (15), (19) or the fixed-ball quotient.

## 13. Status of the two milestones

* **Through one.** Ordinary-time stationarity, absence of dipoles, polynomial tilt evaluation, the signed virial identity, positive innovation density for an obstructing eigenvector, and the alternative (32)–(33) are consequences of the stated inputs. I do not have a bound $o(\log R)$ along a sequence for the area-normalized static statistic in (33), nor a proof that $\liminf\mathcal E(W)=0$. Thus the first milestone remains open.
* **From one to $11/9$.** If the first milestone holds, the entire subspace through one is the span of $1,U_1,U_2$. Indeed continue the last paragraph of the proof of Theorem 2 for a smooth bounded test with vanishing first mean tilt derivatives. The second step of Track 159 §6.2 applies with quotient exponent $1+\zeta$, giving every exponent strictly below $\min(1+\zeta,2\gamma)$ after the small Hölder and smoothing losses. This exceeds one. Subtract fixed centered tests dual to the two derivatives and use the determining class and (12). This excludes extra copies and Jordan partners through one under that hypothesis. Equation (5) now leaves only translation-invariant left coefficients through $\beta$, possibly in nontrivial rotation representations. Translation invariance alone does not force a rotation scalar. I cannot exclude these new coefficients. The exact unresolved variance bound in §11 is $\liminf W^{4/9}\mathcal E(W)=0$, or equivalently the signed switch bound (20) at the larger exponent.
* **Consequences if the second bound holds.** By Track 159, Theorem 6.1 and Corollaries 7.2–7.3, the whole-ball signed expansion has just the constant, two first responses and three second responses through $\beta$, with a strict power remainder, including the stated flat and point evaluations. The neighborhood conclusion of Theorem 7.4 there then applies with its uniform family assumptions. In particular (12) identifies $C$ with $-\tfrac12\mathrm{tr}\,Q_1$ in that case. No such conclusion is inferred from (14) alone.

The tests (16), (20), (33) and (36)–(37) have different practical inputs. The first uses one stationary spacetime sample. The second uses a deterministic list and one terminal cost array. The third uses only the equal-time stationary profile and addresses the first milestone. The fourth uses a temporally differenced prediction and a spatial variance per area. Each equivalence uses the slow spectral projection, so none of these restatements is a numerical estimate of the missing power.
