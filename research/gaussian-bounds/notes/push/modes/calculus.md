# Differentiating the mass semigroup along the geodesic graph

Assume [A Gaussian representation of a pair of directed fields](bundle.md) (Bundle), including its overlap input. Write \(P_b=e^{-bM}\), \(b>0\), for the mass semigroup on \(L^2(F)\). Here \(F\) denotes both an arbitrary continuum law in the family and a field of that law. The semigroup acts on the entire field, using the consistent interval operators. The form domain on a finite interval is consequently the usual one when applied to tests supported in that interval.

Let \(\mathcal H_F\) be the graph Hilbert space of Bundle with measure \(dt\) times counting measure on the distinct graph positions at \(t\). Recall that the indicators \(p_i^F\) of the trips with dyadic time endpoints and rational positions have dense span. Write
\[
             \mathcal K_n=L^2(F,\mathcal H_F^{\odot n})
\]
for the space of square integrable symmetric tensor sections (order zero means scalar functions). Use the usual Hilbert tensor norm, with symmetrization the orthogonal projection. All these spaces can be realized using a measurable orthonormal basis obtained from the trip list. In particular no measurable projection onto the graph union **from an unrelated field** will be needed.

## 1. Conditional Gaussian projections

For \(b>0\), condition on \(F\) and draw a standard Gaussian process \(W\) over \(\mathcal H_F\). Write \(r_b=\sqrt{2b}\) and \(G=B_b(F,r_bW)\) as in Bundle. Define
\[
       T_{b,n}f=r_b^{-n}\mathbf E[f(G)\,{:W^{\otimes n}:}\mid F].
\]
The Wick notation means Gaussian Hermite coefficients, paired against tensors in any orthonormal frame. Equivalently, on \(u^{\otimes n}\) use the \(n\)-th derivative at zero of
\(\exp(zW(u)-z^2\|u\|^2/2)\). The coefficient tensor belongs to \(\mathcal K_n\) by Bessel's inequality.

**Proposition 1.** There is a closed operator \(D^n:L^2(F)\to\mathcal K_n\), with domain exactly the domain of \(M^{n/2}\), such that
\[
      T_{b,n} f=D^nP_b f,\qquad
      \langle D^nf,D^ng\rangle
                =\langle M^{n/2}f,M^{n/2}g\rangle .                      \tag{1}
\]
In particular \(D^0\) is the identity.

To prove this couple two inputs \(W,V\) with coordinate correlation \(x\) conditionally on \(F\), for \(-1<x<1\). Their fields \(B_b(F,r_bW)\), \(B_c(F,r_cV)\) have conditional operator \(P_{b+c-2\sqrt{bc}x}\) relative to each other by Bundle, Theorem 2. Thus evaluating the mixed expectation of \(f,g\) in two ways gives
\[
 \sum_{n\ge0}\frac{(2\sqrt{bc}x)^n}{n!}
                  \langle T_{b,n}f,T_{c,n}g\rangle
                       =\int e^{-(b+c-2\sqrt{bc}x)M}\,d\nu_{f,g}.
\]
Here \(\nu_{f,g}\) denotes the mixed spectral measure for \(M\). On the left this follows by the Gaussian polynomial expansion, first in finite frames and degrees, then by \(L^2\) approximation. Both expansions converge absolutely at \(|x|<1\), by Cauchy–Schwarz on the left. Comparing coefficients gives
\[
            \langle T_{b,n}f,T_{c,n}g\rangle
                          =\int M^n e^{-(b+c)M}\,d\nu_{f,g}.              \tag{2}
\]
In particular \(T_{b,n}f\) has a norm limit as \(b\downarrow0\) exactly on the stated domain. Use this limit for \(D^nf\). Formula (2) gives both identities in (1), the first by computing the squared norm of the difference. Closedness follows from completeness for the graph norm of \(M^{n/2}\).

## 2. Semigroups on graph tensors

For the given pair \(F,G\) the graph unions agree up to time-null sets on each graph, by Bundle, Theorem 3. Identify the two spaces by the identity on the common graph positions. Define
\[
                \mathsf P_b^{(n)} U(F)=\mathbf E[U(G)\mid F]
                             \qquad(U\in\mathcal K_n).                   \tag{3}
\]
Measurability of the identification follows from the cross inner products given by the overlap integrals. These operators are self-adjoint contractions by symmetry and conditional Jensen. The semigroup property follows by making two successive conditional draws and observing that the identifications compose to that of the initial and final fields. They are strongly continuous. It suffices to check this on symmetrized products of finitely many graph indicators times bounded scalar functions. The coefficient change tends to zero in \(L^2\) by strong continuity of \(P_b\), and each indicator change tends to zero in mean square by
\[
           \mathbf E\langle p_i^F,p_i^G\rangle=\int M e^{-bM}\,d\nu_{Z_i}
                                      \longrightarrow |I_i|
\]
from Overlap. Use boundedness of the indicator norms and density.

**Proposition 2.** For \(f\in\operatorname{dom} M^{n/2}\),
\[
                  \mathsf P_b^{(n)}D^nf=D^nP_b f .                       \tag{4}
\]
In particular \(DP_bZ_i=\mathbf E[p_i^G\mid F]\), \(DZ_i=p_i^F\), and
\[
             Df=\sum_i \partial_i f\,p_i^F
\]
on smooth bounded cylinders of the costs with bounded first derivatives.

Indeed, besides \(F,W,G\), draw \(V\) an independent standard Gaussian process conditionally on \(F\). Use Euclidean parameters \(0,r_b e_1,r_b e_1+r_c e_2\) as in Bundle. The last field is simultaneously
\[
               H=B_{b+c}(F,r_bW+r_cV)=B_c(G,r_cV),                       \tag{5}
\]
using orthogonal transport, Bundle §§5–6. In the second representation \(V\) is the same process, now evaluated on the common graph at \(G\). Given \(F,G\), its law is standard there, and \(W\) is known. Thus
\[
    r_c^{-n}\mathbf E[f(H)\,{:V^{\otimes n}:}\mid F]
                  =\mathsf P_b^{(n)} T_{c,n} f
                  =T_{b+c,n}f .
\]
The last equality follows by projecting \(V\) onto the Gaussian process \((r_bW+r_cV)/r_{b+c}\), with correlation \(r_c/r_{b+c}\), in the first representation. Take \(c\downarrow0\) for (4).

The cost and cylinder formulas follow by Gaussian integration by parts in Bundle, Proposition 4, since \(T_{b,1}f\) is exactly \(\mathsf P_b^{(1)}\) acting on the proposed derivative. Take \(b\downarrow0\) using (2) and strong continuity in (3). \(\square\)

## 3. Differentiating a field conditional on another field

Let \(\nabla_W\) denote ordinary Gaussian Sobolev differentiation in the conditional coordinates, with the frame fixed at \(F\). We use the Hilbert tensor norm on all derivatives, and take their \(L^2\) norms also in the base \(F\).

**Proposition 3.** For \(f\in L^2(F)\) and \(b>0\), \(f(G)\) is conditionally Gaussian Sobolev of order \(n\) with square integrable derivatives if and only if \(f\in\operatorname{dom} M^{n/2}\). Then
\[
             \nabla_W^n f(G)=r_b^n (D^nf)(G).                             \tag{6}
\]
As in (5), the right hand side uses the identity of graph spaces.

For \(f=P_c g\), \(c>0\), the two formulas for \(H\) in (5) give
\[
 f(G)=\mathbf E\big[g(B_{b+c}(F,r_bW+r_cV))\mid F,W\big].
\]
Differentiate in any finite orthonormal list of the conditional \(W\) coordinates, by translating \(V\) in those coordinates by \(r_b/r_c\) times the shift of \(W\). The derivative of order \(n\) is
\[
           (r_b/r_c)^n\mathbf E[g(H)\,{:V^{\otimes n}:}\mid F,W]
                             =r_b^n(T_{c,n}g)(G).
\]
Here one can first take bounded \(g\) for which finite coordinate differentiation is direct. Approximation in \(L^2\) extends the result to all \(g\), since (2) bounds the full derivative in \(L^2\) at each order. The last equality again uses the second formula for \(H\) in (5). This proves (6) for smoothed functions by (1).

For general \(f\), the squared \(L^2\) mass of the \(k\)-th conditional Hermite degree equals
\[
           \frac{(2b)^k}{k!}\int M^k e^{-2bM}\,d\nu_f
\]
by (2). The squared derivative norm of order \(n\) is the sum of these masses weighted by \(k(k-1)\cdots(k-n+1)\), by differentiation of Hermite polynomials. This sum is \((2b)^n\int M^n\,d\nu_f\), possibly infinite. Thus the domains agree. Approximate by \(P_c f\) with \(c\downarrow0\) to conclude (6).

In particular, conditional on \(F\), gradients of smoothed functions in the field \(G\) can be differentiated as ordinary vector-valued Gaussian functions. Their frame has no extra derivative term because of the identification in (6). The result also gives a product formula, for instance \(D(fg)=gDf+fDg\) for bounded functions in the first domain by the Gaussian product rule and the converse domain inclusion. The same holds for vector contractions whenever all derivatives and products are square integrable.

Here is a useful identity for two fields along the conditional Gaussian motion. Given \(F\), let \(W,V\) be independent and set \(G=B_b(F,r_bW)\), \(G'=B_b(F,r_b(xW+\sqrt{1-x^2}V))\), \(0<x<1\). Their conditional operator relative to one another is \(P_{2b(1-x)}\). Thus for a scalar \(f\) in the \(n\)-th domain and integer \(n\ge1\),
\[
 \mathbf E\,\langle \nabla_W^n f(G),(\nabla^n f)_{\rm cond}(G')\rangle
                   =(2b)^n\int M^n e^{-2b(1-x)M}\,d\nu_f ,
\]
where the second derivative tensor uses the rotated input as its own coordinates. This follows from (4) and (6).


## 4. Curvature of a point cost and uncertainty of its path

Fix a cost \(Z\) of duration \(T\), write \(p\) for its graph indicator, and put
\[
 A_b=-D^2P_b Z,\qquad
 C_b=\mathbf E[p_G\otimes p_G\mid F]-(DP_b Z)\otimes(DP_b Z).
\]
The Hessian \(A_b\) is viewed as a symmetric Hilbert–Schmidt operator and \(C_b\) is a positive trace class operator with trace \(T-\|DP_b Z\|^2\). These are random operators on \(\mathcal H_F\). For any graph vectors, positivity and order refer to their quadratic forms at each \(F\).

**Theorem 4.** For every \(b>0\), \(A_b\) is positive semidefinite and almost surely
\[
              2b A_b^2\ \preceq\ C_b\
                     \preceq 2\sqrt{2/\pi}\,\sqrt{2bT}\,A_b .             \tag{7}
\]
In particular the kernels of the curvature and covariance operators agree. Let
\(\rho(b)=\mathbf E\langle p_F,p_G\rangle=\int M e^{-bM}\,d\nu_Z\).
Then
\[
 \begin{split}
 \mathbf E\operatorname{tr} C_b&=T-\rho(2b),\\
 \frac{\pi}{8T}\mathbf E\operatorname{tr}(C_b^2)
      &\le -2b\rho'(2b)=2b\mathbf E\|A_b\|_{\rm HS}^2\le T-\rho(2b).
 \end{split}                                                             \tag{8}
\]

Work conditionally on \(F\). Write \(r=\sqrt{2b}\), \(f(W)=Z(G)\). Then
\(\nabla f=r p_G\) by (6), and its mean second Hermite coefficient
\(\mathbf E[f(W)\,{:W^{\otimes 2}:}]=-r^2 A_b\) by (1). For a conditional unit vector \(u\) put \(g=\partial_u f\). The first Gaussian projection of \(g\) has coefficient \(-r^2 A_b u\) by integration by parts. Its squared norm is bounded by the variance \(r^2 C_b[u,u]\), proving the first comparison.

For the other direction it suffices to work on a finite orthonormal list including \(u\), replacing \(f\) by its conditional expectation on those coordinates. These functions are concave by Bundle, Theorem 5, and \(r\sqrt T\)-Lipschitz. Indeed on a finite coordinate slice, a version of that form is obtained by taking a typical point of the slice as origin and using the path formula for Lebesgue almost every shift, by Fubini. Then average the remaining coordinates. The resulting derivatives \(g\) are the projections of the original derivative and converge in \(L^2\) on increasing lists. The quadratic form \(A_b[u,u]\) is unchanged.

Use finite-dimensional Gaussian averaging \(Q_s\) with correlation \(e^{-s}\), and put \(L_s=-\nabla^2 Q_s f\). These matrices are positive by concavity, with
\[
      \|L_s\|_{\rm op}\le
            \sqrt{2/\pi}\,r\sqrt{T}\,\frac{e^{-2s}}{\sqrt{1-e^{-2s}}},
       \qquad
      \mathbf E L_s[u,u]=e^{-2s}r^2 A_b[u,u].
\]
The bound follows by taking one derivative on \(f\) and moving the other to the averaging Gaussian density. The mean is the second Hermite coefficient identity, in particular \(A_b[u,u]\ge0\). Since \(\nabla Q_s g=-e^s L_s u\),
\[
 \begin{split}
 r^2 C_b[u,u]\quad\text{in the finite projection}
  &=2\int_0^\infty \mathbf E\|\nabla Q_sg\|^2\,ds\\
  &\le 2\sqrt{2/\pi}\,r\sqrt T\,r^2 A_b[u,u]
                  \int_0^\infty\frac{e^{-2s}}{\sqrt{1-e^{-2s}}}\,ds .
 \end{split}
\]
The variance identity follows from Hermite expansion, and the final integral is one. Passing to the full space and using a countable dense list of \(u\)'s proves (7). For (8) use (1), the trace formula above and the order comparisons, taking the Hilbert–Schmidt norm in the upper comparison by eigenvalue monotonicity. \(\square\)

The proof of (7) only needs Gaussian concavity and a bound on the gradient norm. In particular one may condition also on the Gaussian coordinates outside a time interval \(J\). On the remaining coordinates use \(T=|J\cap I_Z|\) in (7), the covariance of \(p_G\mathbf1_J\) given the additional conditioning and the analogous conditional second Hermite coefficient. This local form uses the actual time in which the Gaussian coordinates can act.
