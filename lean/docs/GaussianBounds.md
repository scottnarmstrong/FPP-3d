# Gaussian comparison and a short proof of (bern)

Let \(X,Y\) be independent standard Gaussian vectors in a finite
coordinate space. Write \(\kappa=\pi/2\). The definition
`EuclideanLipSq L F` means
\[
 |F(x)-F(y)|^2\le L\sum_i |x_i-y_i|^2.
\]
Thus \(L\) denotes the **square** of a Lipschitz bound.

## Rotation

For the Gaussian comparison by rotation, in the form associated
with Pisier, take
\[
 X_s=\cos(\kappa s)X+\sin(\kappa s)Y,\qquad
 Y_s=\sin(\kappa s)X-\cos(\kappa s)Y.
\]
The two are independent standard vectors at each fixed \(s\).
For a locally Lipschitz function \(F\) differentiable almost
everywhere under the Gaussian law, Fubini gives, almost surely,
\[
 F(X)-F(Y)=\int_0^1\kappa\,DF(X_s)Y_s\,ds.
\]
The composition along the compact arc is absolutely continuous.
Jensen on the arc followed by Jensen over the independent endpoint
proves
\[
 \mathbb E\phi(t(F(X)-\mathbb E F(X)))
   \le \mathbb E\phi(t\kappa DF(X)Y)
\]
for continuous nonnegative convex \(\phi\), assuming \(F\) and
the right-hand side are integrable. In Lean this is
`gaussian_comparison`. The right-hand side for the square
is \(\kappa^2t^2\mathbb E|\nabla F(X)|^2\). For the exponential
it is bounded by \(\exp(\kappa^2t^2 L/2)\). These give
`normalVector_poincare` and `normalVector_concentration`.
The sup norm on raw tuples enters only to establish differentiability
via Rademacher. The gradient bound follows by taking a directional
difference quotient along the coordinate gradient itself.

## A variance-sensitive estimate

For \(Y=t(F(X)-\mathbb E F(X))\) and
\(\kappa^2t^2 L\le 1/12\), the theorem
`normalVector_bernstein` gives
\[
 \mathbb E\exp(Y)\le 1+2t^2\operatorname{Var}F(X).
\]
Here is a short proof. Set \(Z=\exp(Y)-1\), \(R=Z-Y\).
The exponential estimate above ensures the required square
integrability. We have \(0\le R\le YZ\), hence
\[
 \mathbb E Z=\mathbb E R\le\mathbb E Y^2+\tfrac14\mathbb E Z^2,
 \qquad
 (\mathbb E R)^2\le\mathbb E Y^2\,\mathbb E Z^2
     \le\tfrac16\mathbb E Z^2 .
\]
The last step uses Poincaré on \(Y\). The formal proof of this
second bound uses Young's inequality with the scalar \(\mathbb E R\).
Since \(\nabla R=Z\nabla Y\), Poincaré on the remainder gives
\[
 \operatorname{Var}R\le\kappa^2t^2 L\,\mathbb E Z^2
     \le\tfrac1{12}\mathbb E Z^2.
\]
It follows that \(\mathbb E R^2\le\tfrac14\mathbb E Z^2\).
Use \(Z^2\le2R^2+2Y^2\) and absorb to get
\(\mathbb E Z^2\le 4\mathbb E Y^2\). The first displayed bound
on \(\mathbb E Z\) now proves the claim.
