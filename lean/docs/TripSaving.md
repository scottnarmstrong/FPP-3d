# Averaged first-level saving

The theorem `trip_saving` combines the lower bound on the actual prefix
gradient, the one-sided comparison, the exceptional fraction bound, and
the two-vector redraw. The kernel \(f\), response \(\sigma\), and original
white-noise law \(\mu\) satisfy the isotropic assumptions. The positive
grid spacing \(s\) and constants in the gradient estimate depend only
on the model. The required smooth unit-energy test families are proved
to exist for every grid extent.

Index planes by the earlier depth \(d\) in the middle interval.
The later depth is \(e=d+2r\). The strip consists of cells whose ages
at \(e\) belong to \([5r/4,7r/4)\). With \(\kappa=A r\) from the
gradient lower bound and \(t=\sqrt{p\kappa}\), the theorem gives
\[
  \sum_{d\in I}\mathbb P\{\widehat H_e(2r)\le H_d(0)-t/4\}
   \ \ge\ |I|\,\mathbb P\{N(0,1)\le-1\}^2/4.
\]
Every event in this sum is measurable. The product law samples the
original field and two independent standard Gaussian vectors, and the
records always use the original field.

The estimate is finite. Its numerical hypotheses specify how large the
trip and the grid are, the mesh and approximation accuracy, the sizes
of the prediction cutoff and floor, and bounds on the following errors.

* The occupation tail must be at most \(1/2\).
* The drift and quadratic cost along the prefix must sum to at most
  \(t/2\), with \(t/2\le Q/4\).
* The two draw and alignment tails, eight times the mean comparison
  charge divided by \(t\), and \(64/B^{40}\) must sum to at most the
  probability on the right, per plane.

The variance hypothesis is \(\operatorname{Var}T\le B^2\), as in the
contradiction argument. This estimate treats the earlier-plane indexing
exactly. Specialization to asymptotic scales, a later-plane index shift,
and conversion to the energy of the reference prediction changes are
distinct steps. See [RedrawSaving](RedrawSaving.md) for the calculation
at a single crossing.
