# Comparison along the selected path

Consider two crossings at depths \(d<e\), separated by at least the
alignment window \(W\). The earlier prediction redraws through \(d+10\).
The later prediction redraws through \(d\). Use one original configuration,
one auxiliary Gaussian vector and a common fresh vector at both crossings.

Write \(H_0,H_1\) for the corresponding predictions at the two original
records. Let \(g\) be the actual prefix gradient at \(e\), set to zero
outside the simultaneous alignment event. For \(v\) supported on centers
strictly above \(d\) at depth at least \(e-R\), with \(\sum_i v_i^2\le p\),
the proved comparison is
\[
 H_1(X+v)\le H_0(X)+E+g\cdot v+C\sum_i v_i^2+
       2a\sqrt{C'R}\sqrt{\sum_i v_i^2}.
\]
`strip_contact` assumes \(R\ge W\) and
\(\sqrt{C'R}\sqrt p\le Q/4\). The coefficients are
`pathCurvature` and `stripEnergy`, with the latter equal to \(C'R\).
The predictions keep the original records even if the displaced configuration
would select different ones. The statement `prediction_regret` gives
\(H_0-H_1\ge-E\) at zero displacement.

For \(a\), the actual fraction of exceptional weight, see
[FreshMean](FreshMean.md). The additive error `contactError` uses the
same events at every plane and for every admissible displacement.
`trip_contact_events` bounds its mean by the deterministic cut and rounding
charge plus
\[
 \frac{24Q}{\delta}\,m\exp(-L^2/2)
  +2\exp(-B^2)Q(\log 4-\log\delta),
\]
where \(m\) counts the Gaussian coordinates and \(L\) is the simultaneous
coordinate cutoff. These finite estimates retain all scale conditions.
Turning them into rates in \(K\) requires a choice of parameters.

Two related bounds will be useful.

* If the cutoff is common and lies more than \(W+2\) behind \(d\), the
  average positive part of \(H_1-H_0\) is bounded by the rounding and
  near-minimization errors plus the price range times the probability
  of failed alignment. This is `shared_cut_expectation`.
* Under a displacement small in each coordinate, a saving \(g_0\) on
  the chosen fixed prefix transfers to a prediction saving of at least
  \(g_0/2\) when the exceptional fraction is at most \(1/8\) and the
  additive charges are at most \(g_0/4\). This is `regular_gain`.
  It needs no Euclidean displacement bound. Producing the saving
  with positive probability is a further probabilistic step.
