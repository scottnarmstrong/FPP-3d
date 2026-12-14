# Fresh and actual strip changes

The code uses depth cutoffs \(A\ge B\ge E\) for the observation at a
plane \(t\). The coarse cutoff is \(A=t+10\). The increment for ages
from \(b_0\) to \(b_1\) uses \(B=t-b_0\) and \(E=t-b_1\). This makes
the choice of an open endpoint in depth agree with the closed lower
endpoint in age.

At fixed record and mean configuration \(\nu\), let
\(r_B(i)=\sqrt p\,\mathbf 1_{\{\mathrm{depth}_i\le B\}}\).
The price profile from [PriceProfile](PriceProfile.md) gives
\[
  H_B(x)=H_{r_B}\big(\nu+(r_A-r_B)x\big),\qquad
  M(x)=\frac{H_E(x)-H_B(x)}{\sqrt{pr}} .
\]
These are `referencePrice` and `referenceChange`. In the fresh law
\(x\) is a vector of independent standard normals. Under the actual law
the vector is the complementary output of the Gaussian observation
applied to the field and the auxiliary Gaussian. The identities
`cutChange_reference` and `redrawChange_reference` identify both
actual changes pointwise. In the latter the fresh draw simply replaces
the coordinates of \(x\) in the chosen subset of \((E,B]\).

## Conditioning on the already revealed coordinates

Keep the entries of \(x\) above \(B\) fixed. Write \(y\) for a
fresh replacement of the remaining entries and \(M_y\) for the resulting
change. The identity
\[
  \mathbb E_y\exp(-d M_y)=1,\qquad d=\sqrt{pr}/Q ,
\]
is `referenceChange_conditional_exponential`. A splice of two independent
normal vectors is standard normal. This and Fubini give the exact tower
identity for the underlying positive weight at any two cutoffs.

Assume \(W\le4r\) and \(t-4r\le E\). Put \(L=\)`stripEnergy f a b c D 4`.
The squared Lipschitz bound in \(y\) is \(L\), and the one in all the
terminal innovations together is \(4L\). The conditional mean satisfies
\[
  0\le \mathbb E_y M_y\le (\pi/2)^2 Ld/2.
\]
For \(d\le1\), `normalized_reference_moments` supplies a uniform
square-exponential moment for both laws. It follows by integrating the
centered Gaussian comparison bound from [GaussianBounds](GaussianBounds.md)
against one scalar Gaussian.

## Joining strips

Take the next cutoff \(G\le E\) still satisfying \(t-4r\le G\).
Let \(X,Y\) be the consecutive changes using \(\sqrt{pr}\), and \(Z\)
the full change using \(\sqrt{2pr}\). At a common record and mean,
`normalized_reference_double` gives
\[
 \tfrac12\mathbb E(X^2+Y^2)-C(L)d\le\mathbb E Z^2.
\]
Here \(C(L)\) is the explicit polynomial `adjacentCost`. The first
change is fixed by the observations above \(E\). The cross term is
bounded below by the conditional mean estimate on the second change
and a uniform bound on the first absolute moment of the first change.

These fresh estimates leave the entropy cost of the actual record,
the signed comparison regret and the cosine comparison to be controlled.
