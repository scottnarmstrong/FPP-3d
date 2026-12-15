# Selecting and normalizing the heat estimate

The record can depend on the entire white noise. For each fixed
symbol, the test only uses the observed part of the medium.
`selected_observed_integral` first pairs with the regional likelihood
and then reverses the Gaussian rotation. It identifies the selected
expectation with a sum of expectations weighted by the likelihood of
the observed state. `selectedProfile_heatMoment` applies this identity
to the energy of the smoothed profile.

At a fixed crossing and a near-optimal path, `tripRemainder_heat`
uses this selection identity to sum `profileRemainder_atom` over the
actual symbols. Its terminal marks are the regional conditional
averages of the scaled prefix gradient. The resulting bound consists
of three slope errors, the mark variation, and the window information.
It allows the mark to vanish on the exceptional paths that fail the
alignment hypothesis.

Two features are needed to sum these bounds.

* `prefixVariation_sum` groups intervals by physical radius. At fixed
  radius both the terminal mark and the set of its active coordinates
  are fixed. Varying the observation depth, the mark increments
  telescope with a loss of only the smoothing depth $d$. This
  costs at most $8(K+1)dE$ after summing all radii, with $E$ the
  unit strip energy.
* `prefixSlope_weighted` bounds $\eta 2^{-(m+d)/2}/2$ times the
  selected slope error by the normalized absolute regret, contact
  and earlier crossing fraction, and the window information divided
  by its tilt. This works at the initial time $d=0$ as well.
  The factor is exactly the ratio of the physical block price
  normalization to the full row normalization.

The remaining sum over crossings and rows requires estimates for
these charges in common units. The signed transfer of the cosine
also requires further arguments.
