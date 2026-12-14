# A saving at one plane

The following is a finite estimate toward Prism's first-level saving.
Fix an earlier depth \(d\) and a later depth \(e\) separated by at least
the alignment window. Take any subset \(S\) of the grid with center
depths greater than \(d\). Resample it from its Gaussian observation with
remaining variance \(p\). For original coordinates \(X\), auxiliary
coordinates \(Z\), and fresh coordinates \(Y\), the displacement on the
strip is
\[
 v=-pX+\sqrt{1-p}\sqrt p\,Z+\sqrt p\,Y .
\]
The two records stay those of the original path throughout. The auxiliary
vector is the same one as in the two predictions.

On the fixed original prefix to \(e\), let \(g\) be its cost gradient.
If \(\sum_{i\in S}g_i^2\ge\kappa\), the two projections of \(Z\) and \(Y\)
on \(g_S\) both fall below \(-\sqrt\kappa\) with probability at least
\(q_*^2\), where \(q_*=\mathbb P\{N(0,1)\le-1\}>0\).
The fresh Gaussian contribution to the linear cost change is then at
most \(-\sqrt{p\kappa}\). The original path is fixed before sampling
these two independent vectors. No independence of the fraction of
exceptional weight or of the cut error is used.

On the simultaneous coordinate bound \(L\), the drift and curvature
charges have total at most
\[
 \big[D(3\sqrt p\,L\,H\!\int f)^2+D p L\,H\!\int f\big]\,
   5\,\mathrm{coneSlope}(c)(e-d).
\]
Here \(H\) bounds the heights of the disjoint smooth tests, and \(D\)
bounds the first two derivatives of the response. The sum of responses
at any point is at most \(H\int f\), and the region affected by the
strip occupies at most the last factor in the display. This argument
does not require a separate bound on the number of cells visited.

Let \(t=\sqrt{p\kappa}>0\). Suppose the display above is at most \(t/2\)
and \(t/2\le Q/4\). Write \(V\) for the event that the later prediction
with this strip redrawn is at least \(t/4\) below the earlier prediction.
With \(E\) the low-energy exception, \(A\) the bad draw, \(G\) the
alignment event, \(a\) the exceptional fraction at the earlier plane
and \(C\) the common additive charge, `saving_probability` proves
\[
 (1-\mathbb P(E))q_*^2 \le
 \mathbb P(V)+\mathbb P(A)+\mathbb P(G^c)
    +64\,\mathbb E a^2+\frac{\mathbb E C}{t/8}.
\]
All these charges use the original product law. In particular, they
are never evaluated under a law conditioned on the projection event.
The definitions of the prediction errors are in [Contact](Contact.md).
To obtain the saving averaged over planes one must still insert bounds
for these errors, including the averaged exceptional fraction.
