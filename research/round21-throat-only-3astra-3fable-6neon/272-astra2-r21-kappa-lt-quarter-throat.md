# Three competing sources on a two-dimensional FPP cut

**Status.** Neither upper bound is proved. I obtain a necessary lower bound, with leading constant one, on how much information about orientation survives a single independent time layer. The missing upper bound concerns three deterministic entrance profiles. No collision estimate is assumed in the reduction.

## The remaining estimate

Use the normalized directed limits $D\in\mathcal R$ of the given smooth isotropic model. Write
\[
 q(t)=\mathrm{sd}(D_{0,t}(0,0)),\quad w(t)=\sqrt{tq(t)},\quad
 a=q(\delta),\quad s=w(\delta),\quad
 R=\exp\sqrt{\log(1/\delta)} .
\]
Here $q(1)=1$ and $0<\delta<1/4$. The function $a(n)$ denotes the microscopic standard deviation in the question. The letter $a$ without an argument denotes only the cost unit in this layer.

On the closed disk $B_K$ centered at zero take triples $h=(h_0,h_1,h_2)$ of continuous functions vanishing at zero. Put
\[
 P_K(h)=\max_{0\le i\le2}\max_{x\in B_K}\big(|h_i(x)|-|x|^2/8\big)
\]
and call the triple **active** if for some constants $c_i$ each of the three functions $h_i+c_i$ is strictly cheapest somewhere on the disk. This is an open condition.

Take deterministic $h$ on $B_R$ with $P_R(h)\le 2R$. Use just the layer $[-1,-\delta]$ to form
\[
 b_i(y)=\min_{x\in B_R}\{h_i(x)+D_{-1,-\delta}(x,sy)\},\qquad
 g_i(y)=\frac{b_i(y)-b_i(0)}a,\qquad y\in B_R.                 \tag{1}
\]
Use continuous real tests $f$ on triples with $P_R\le R$ satisfying the following conditions.

* $|f|\le1$, and $f$ vanishes on inactive triples.
* $f$ is alternating in its three arguments and $f(g\circ O)=\det(O)f(g)$ for $O\in O(2)$, with the same $O$ on all arguments.
* For four profiles in the domain, the alternating sum over the four omitted arguments is zero,
\[
 \sum_{j=0}^3(-1)^j f(v_0,\ldots,\widehat v_j,\ldots,v_3)=0.      \tag{2}
\]

Define
\[
 A(\delta)=\sup_{D,h,f}
 \left|\mathbb E_D\left[{\bf1}_{\{P_R(g)\le R\}} f(g)\right]\right|, \tag{3}
\]
with the integrand set to zero outside the indicated event.

**Theorem.** For $\kappa_+=\limsup_{n\to\infty}\log a(n)/\log n$ and each fixed $p>0$,
\[
                 \delta^{1-\kappa_+}\le A(\delta)+C_p\delta^p
                 \qquad(\delta\downarrow0).                    \tag{4}
\]
The same assertion holds with the upper growth index in *Pulses*.

**Single open estimate for $2/7$.** It suffices to show
\[
              \boxed{\displaystyle
                  \liminf_{\delta\downarrow0}
                      \delta^{-5/7} A(\delta)<1 .}               \tag{5}
\]
For $1/4$ the power $5/7$ becomes $3/4$. Indeed, if $\kappa_+\ge 2/7$, the left side in (4) is at least $\delta^{5/7}$. A fixed fractional saving along any sequence suffices in (5).

The sign in (3) allows cancellation even when three paths survive. If $J$ is a reflection, the expectation equals half the difference of the expectations on $g$ and $g\circ J$, with the same cutoff. Also, by (2) every test is a sum around a triangle,
\[
 f(u,v,w)=b(v,w)-b(u,w)+b(u,v),\qquad b(v,w)=f(0,v,w).
\]
Thus only pair marginals enter after restricting the joint law to $P_R\le R$. Bounding the unsigned probability of activity would discard both cancellations.

Activity in (1) requires three mutually disjoint minimizing paths across the layer. Add the winning prices to the input, compensating for the centering and division in (1). Choose one path to each strict winning site. If two paths met, either the more expensive prefix could be replaced or equal prefixes would give a tie. Both contradict strict winning. The same argument at the entrance shows that activity of the output implies activity of the input, including when either disk is restricted.

## 1. An exact signed area

For a real $3\times3$ matrix $M$, let $I_{ij}(c)$ indicate that $M_{ij}+c_i$ is strictly smallest in column $j$, with $c_0=0$. Define
\[
 F(M)=\int_{\mathbb R^2}
 \det [I_{ij}(c)]_{i,j=0}^2\,dc_1\,dc_2 .
\]
Ties lie on finitely many lines. Adding row or column constants preserves $F$. If the determinant is nonzero then each row wins, so $|c_i|\le2\max |M_{ij}|$. This proves continuity by dominated convergence and gives a quadratic bound. Regard the columns as points $u_j=(M_{1j}-M_{0j},M_{2j}-M_{0j})$ and write $F(u_0,u_1,u_2)$ as well.

**Lemma 1.** $F$ is alternating and satisfies (2) in either the rows or the columns. For $u,v\in\mathbb R^2$,
\[
 F(0,u,u+v)+F(0,u+v,v)=\det(u,v).                              \tag{6}
\]

**Proof.** In the columns, (2) follows pointwise off ties since four unit coordinate vectors lie in the affine plane with coordinate sum one. Column permutations change the determinant by their sign. The same holds for row permutations by permuting the prices and subtracting the new zeroth price. This change on price differences has an integer matrix and integer inverse, hence absolute determinant one. To obtain (2) for the rows it remains to prove $F(M)=F(M^\top)$. A strict winning permutation is a unique minimum cost assignment, by summing the strict comparisons. Hence if there is more than one minimum assignment both integrals vanish. Otherwise permute columns to make this assignment diagonal, incurring the same sign on the transposed side. The diagonal wins exactly when $c_i-c_j<M_{ji}-M_{ii}$ for $i\ne j$. The substitution $c'_i=-c_i-M_{ii}+M_{00}$ sends these inequalities to the diagonal inequalities for $M^\top$ and preserves area.

Set $L(u,v)=F(0,u,u+v)$. Translation invariance and (2) give
\[
 L(u,v)+L(u+v,z)=L(v,z)+L(u,v+z).
\]
The left side of (6) is $B(u,v)=L(u,v)-L(v,u)$. Substituting the identity for $(u,v,z),(z,u,v),(u,z,v)$ gives $B(u+v,z)=B(u,z)+B(v,z)$. Continuity and antisymmetry give an alternating bilinear form. Split the square spanned by $-e_1,-e_2$ along the other diagonal using (2). Its value is $F(0,-e_1,-e_2)+F(0,e_1,e_2)$. In the first triangle a winner other than zero at the origin must also win at one of the other vertices. When zero wins there, all three winners are distinct exactly on $(0,1)^2$ up to ties, with determinant $+1$. In the second triangle the winner at zero remains the winner at one of the other vertices, giving zero. This proves (6). $\square$

For a triple of functions $h$ put $h(y)=(h_i(y))_{i=0}^2$, treated as a column. Write
\[
 S_h(u,v)=F([h(0),h(u),h(u+v)])+F([h(0),h(u+v),h(v)]) .
\]
Define
\[
             \Phi(h)=\int_{O(2)}\det(O)\, S_h(Oe_1,Oe_2)\,dO     \tag{7}
\]
using Haar probability. On every disk of radius at least two this obeys all the test identities, vanishes on inactive triples, and is bounded by $C(1+P_K(h))^2$.

**Lemma 2.** Suppose $(h_1-h_0,h_2-h_0)(y)=Ay+Z(y)$ for a deterministic matrix $A$ and a jointly stationary continuous field $Z$ with finite second moments. Then
\[
                 \mathbb E S_h(u,v)=\det(Au,Av).
\]
The assertion also holds after adding arbitrary random constants to the rows.

**Proof.** At a vertex $i$ write $V_i=Ay_i$ and $U_i=V_i+Z(y_i)$. The difference of $F$ on an oriented triangle of $U$'s and of $V$'s is the sum over its three oriented edges $ij$ of
\[
             F(V_i,U_i,U_j)+F(V_i,U_j,V_j).
\]
Indeed (2) expresses $F(a,b,c)$ as the cyclic sum of $F(0,a,b)$, and all internal edges cancel. The shared diagonal cancels in the square. Each remaining edge term has expectation depending only on the directed displacement, by stationarity and translation invariance. Reversing the edge negates the sum by the same identity. Opposite sides cancel in expectation, leaving (6). The quadratic bound justifies expectation. Row constants have no effect. $\square$

## 2. A nonzero observable through every scale

I use the base results of *Pulses*, Theorems A–C, and the uniform field bounds stated in *Midpoints*, Section 2, and *Pairs*, Section 2.1. In particular, changing units by time $t$, cost $q(t)$ and space $w(t)$ stays in $\mathcal R$, and for $0<l\le t$
\[
 c(l/t)^\beta\le q(l)/q(t)\le C(l/t)^\alpha,\qquad
 0<\alpha<\beta<1/3 .
\]
On bounded time intervals the correction $E_{b,c}(x,y)=D_{b,c}(x,y)-|x-y|^2/(2(c-b))$ satisfies simultaneously
\[
 |E_{b,c}(x,y)|\le U q(c-b)
  \big(1+|\log(c-b)|+\log(2+|x|+|y|)\big)^C ,                 \tag{8}
\]
where $\mathbb P(U>z)\le C\exp(-c z^\nu)$ for some $\nu>0$. Below $Z$ denotes a positive random bound with this type of tail, allowing changes of constants and exponent. For a single layer one can take the least admissible coefficient in (8) restricted to that layer, enlarged to at least one.

Take sources $x_0=0,x_1=e_1,x_2=e_2$ at time $-2$. At time $-t$, $0<t\le1$, put
\[
 H_i^t(y)=\frac{D_{-2,-t}(x_i,w(t)y)-D_{-2,-t}(x_i,0)}{q(t)} .
\]
By affine shear invariance, the three endpoint corrections before subtracting their values at zero are jointly stationary in $y$. The linear part of the two differences is $-w(t)I/((2-t)q(t))$. Lemma 2 gives the exact identity
\[
                \mathbb E\Phi(H^t)=\frac{t}{(2-t)^2 q(t)}.       \tag{9}
\]
This is where two transverse dimensions enter. The determinant measures two independent directions of change of the source costs.

By composition, $H^{\delta t}$ is obtained from $H^t$ by (1) on the full plane with an independent layer in the units of $t$. Indeed the layer cost unit is $q(\delta t)/q(t)$ and the spatial ratio is $w(\delta t)/w(t)$. To iterate (3) one must control the full plane and unbounded profiles **multiplicatively**. An additive error per iteration would eventually exceed (9).

## 3. Restriction to disks

For disks of radii $K,M\ge R/2$ denote by $T_{K,M}h$ the output (1) from $B_K$ observed on $B_M$, in the current units. The following two estimates hold simultaneously, with constants uniform in the layer law and with $L_K=\log((2+K)/\delta)$,
\[
 P_M(T_{K,M}h)\le C(\delta/a)K^2+Z L_K^C,                    \tag{10}
\]
\[
 T_{K,M}h=T_{K/2,M}(h|_{B_{K/2}})
 \quad\text{if } M\le K,\quad P_K(h)\le c_0K^2,\quad
                       Z L_K^C\le c_0 K^2 .                    \tag{11}
\]
Here $c_0>0$ is fixed small, and $\delta$ is sufficiently small.

**Proof.** Write $d=1-\delta$, $z=sy$, and take a last interval of length $l=32\delta<d/2$. For a geodesic from $x$ to $z$ let $v$ be its position just before that interval. Then
\[
 |v-z-l(x-z)/d|\le Zs\big(L_K+\log(2+|y|)\big)^C
 \quad (|x|\le K).                                             \tag{12}
\]
Here are details. On a chord of duration $b$ with endpoints in a disk of radius $N$, cutting the geodesic there and comparing with the unsplit cost bounds the deviation $u$ from interpolation at any intermediate time by
\[
 u^2/b\le CU q(b)(1+|\log b|+\log(2+N+u))^C.
\]
Indeed the kinetic excess is at least $2u^2/b$ and the three errors obey (8), using the upper power for shorter gaps to absorb their logarithms. For the full chord this bounds all positions by $Z(2+K+|y|)^C$, using $(\log(2+u))^C\le C'(1+u)$ and the quadratic inequality. Substitute that position bound in the error terms for all subchords with $b\ge l$. The deviation is at most $Z w(b)(L_K+\log(2+|y|))^C$. Double the final interval from $l$ up to $d$, with the last enlargement by a factor at most two. At each step the difference in average velocities is at most this last bound divided by the shorter length. The sum is bounded by the first scale times a constant since $w(b)/b$ decays at least geometrically under repeated doubling by the power bounds. Multiplication by $l$ gives (12).

Use the same comparison with endpoint zero. Testing each penultimate position for the other endpoint bounds the absolute difference of the two costs, divided by $a$, by
\[
 (1/64+C\delta)|y|^2+
 C\sqrt{\delta/a}\,K|y|+
 Z(1+|y|)(L_K+\log(2+|y|))^C .
\]
In fact the last kinetic difference is $(|z|^2-2v\cdot z)/(2l)$, with $v$ taken from one of the two paths. Inserting (12) gives the displayed bound, including $s^2/(2la)=1/64$. The two corrections on the last interval obey (8) with $q(l)\le Ca$. Absorb the mixed terms into the unused part of $|y|^2/8$, using $\log^C(2+u)\le C'(1+u^{1/2})$ and Young's inequality. Taking minima over the same entrance set gives (10).

For (11), when $|x|\ge K/2$ and $|y|\le M\le K$, the difference of the kinetic costs from $x$ and zero to $sy$ is at least $(1/2-2s)|x|^2$. The loss from the entrance price is at most $|x|^2/8+c_0K^2$ and the correction loss is at most $Z L_K^C$ by (8), enlarging $Z$. Such $x$ cannot minimize for small $c_0,\delta$. This applies also at $y=0$. $\square$

## 4. A multiplicative estimate with leading constant one

Let $\mathcal K=\{2^j R:j=0,1,\ldots\}$. Choose $\gamma>0$ sufficiently small that all the random coefficients in (8)–(11) have a uniformly bounded moment $\mathbb E\exp(Z^{4\gamma})$, increasing constants in the bounds if needed. Take $\gamma<1/4$. Define
\[
 W_K(h)=\exp\{(P_K(h)-R)_+^\gamma\},\qquad
 d_K=\exp\{\epsilon(K^{2\gamma}-R^{2\gamma})\}.
\]
Here $\epsilon>0$ will be fixed sufficiently small. For a random full-plane triple $H$ set
\[
 N(H)=\sup_{K\in\mathcal K} d_K^{-1}
       \sup_f |\mathbb E f(H|_{B_K})| .                         \tag{13}
\]
In (13) use continuous tests on **all** triples on $B_K$, with the same identities and vanishing condition as in (3), now bounded by $W_K$. Set $t_0=1/4$. For each fixed $0<t\le t_0$, the quadratic coefficient in the centered kinetic term of $H^t$ is $t/(2(2-t))\le1/14$. By (8) its linear term and corrections are bounded in absolute value by $C_t(1+U)(1+|y|)$, with $U$ as in (8) on $[-2,0]$. Absorbing the linear bound into the remaining quadratic yields $\sup_K P_K(H^t)\le C'_t(1+U)^2$. Choose $\gamma$ so small that $8\gamma<\nu$ in (8). Then $N(H^t)$ is finite and $\sup_K P_K(H^t)$ has a finite exponential moment of order $4\gamma$ for each such $t$. This argument also gives full-plane coercivity for the layer following $H^t$.

**Lemma 3.** For $0<t\le t_0$ and every fixed $p>0$,
\[
          N(H^{\delta t})\le (A(\delta)+C_p\delta^p)N(H^t).      \tag{14}
\]

**Proof.** Fix an output radius $M\in\mathcal K$ and an allowed test $f$ in (13). On input radius $K$ form
\[
 Q_K^f(h)=\mathbb E_{\rm layer} f(T_{K,M}h),\qquad
 G_K^f(h)=
 \begin{cases}
 Q_R^f(h),&K=R,\\
 Q_K^f(h)-Q_{K/2}^f(h|_{B_{K/2}}),&K>R .
 \end{cases}
\]
Each $G_K^f$ has all test identities. Indeed the three outputs are computed by the same map applied separately, so (2) passes through exactly. Isotropy gives the orthogonal transformation rule after expectation. Inactivity passes through restriction and minimization. Continuity follows from continuity of the minima in the uniform norm and (10) for domination.

Write $c_{KM}=\sup_h |G_K^f(h)|/W_K(h)$. We show
\[
        \sup_{M\in\mathcal K}\sum_{K\in\mathcal K}
                    (d_K/d_M)c_{KM}\le A(\delta)+C_p\delta^p . \tag{15}
\]
For use throughout, (10) gives, for every $h$, uniformly in $M,K\ge R$,
\[
 \left(\mathbb E W_M(T_{K,M}h)^2\right)^{1/2}
                  \le \exp\{o(1)K^{2\gamma}\}.                \tag{16}
\]
The $o(1)$ is uniform as $\delta\downarrow0$. In fact $\delta/a\le C\delta^{1-\beta}$ and $2 Z^\gamma L_K^{C\gamma}\le Z^{4\gamma}+C' L_K^{C'}$. Every fixed power of $L_K$ is $o(K^\gamma)$ uniformly for $K\ge R$ by the choice of $R$.

For $K=M=R$, (10) gives $\mathbb P(P_R(T_{R,R}h)>R)\le C\exp(-cR^{3\gamma})$ for small $\delta$, since $(\delta/a)R^2=o(R)$ and $L_R^C=R^{o(1)}$. Thus the excluded part of the expectation is negligible to every power of $\delta$ by (16) and Cauchy–Schwarz. On the retained part $W_R=1$. If $P_R(h)\le2R$, the restricted test is allowed in (3), and otherwise $W_R(h)\ge\exp(R^\gamma)$. This gives $c_{RR}\le A(\delta)+C_p\delta^p$.

For $K<M$ we have $K\le M/2$. By (16) and $W_K\ge1$,
\[
          (d_K/d_M)c_{KM}\le C\exp(-c_\epsilon M^{2\gamma})
\]
for small $\delta$. For $K\ge M$, $K>R$, if $P_K(h)>c_0K^2$ the denominator is at least $\exp((c_0/2)^\gamma K^{2\gamma})$. Otherwise (11) makes the difference zero except when $Z L_K^C>c_0K^2$, an event of probability at most $C\exp(-cK^{6\gamma})$. Use Cauchy–Schwarz and (16) for both terms of the difference. Consequently, taking $\epsilon<(c_0/2)^\gamma/4$ gives
\[
          (d_K/d_M)c_{KM}\le C\exp(-c K^{2\gamma})
\]
in this range. The first sum has at most $1+\log_2(M/R)$ terms and the second is a dyadic tail. Both are bounded by $C_p\delta^p$ uniformly in $M$, proving (15).

The finite sum of $G_K^f$ telescopes to the expectation with the largest input disk. As that disk grows this converges after averaging over $H^t$ to $\mathbb E f(H^{\delta t}|_{B_M})$. For clarity, write $P=\sup_K P_K(H^t)$, finite with a stretched exponential tail as above. For $K\ge M$ the successive outputs agree by (11) unless $P>c_0K^2$ or $Z L_K^C>c_0K^2$. With $\gamma$ chosen small enough these probabilities for fixed $t$ are summable even after taking square roots and multiplying by (16). Thus the tests converge in $L^1$, and coercivity identifies the limit. Independence of the layer now bounds each averaged term by $c_{KM}d_K N(H^t)$ by (13). Divide by $d_M$ and use (15). This proves (14). $\square$

## 5. Deduction of (4)

Let $\bar\kappa$ be the uniform upper growth index of *Pulses*, defined by taking the infimum of $b$ with $a(N)/a(n)\le C_b(N/n)^b$ for all sufficiently large $N\ge n$. Fixing $n$ gives $\kappa_+\le\bar\kappa$. Use the selected limit of *Pulses* with $q(t)=t^{\bar\kappa+o(1)}$ as $t\downarrow0$.

At $K=R$ the test (7) divided by $C_\gamma(1+R)^2$ is admissible in (13), by the quadratic bound and $\sup_{u\ge0}(1+u)^2 e^{-u^\gamma}<\infty$. Since $d_R=1$, for $t_n=t_0\delta^n$ equations (9) and (14) imply
\[
 \frac{t_n}{(2-t_n)^2 q(t_n)}
 \le C_\gamma(1+R)^2 N(H^{t_0})
                      (A(\delta)+C_p\delta^p)^n .
\]
Hold $\delta$ fixed, take $n$th roots and let $n\to\infty$. This gives $\delta^{1-\bar\kappa}\le A(\delta)+C_p\delta^p$, hence (4). $\square$

The unresolved step is (5). The argument preserves the signed difference between the two orientations throughout the iteration. Its bounds on large excursions give no upper bound below $\delta^{5/7}$ on that difference inside the disk.
