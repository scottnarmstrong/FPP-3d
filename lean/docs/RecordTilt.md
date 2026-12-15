# Small rotations at a critical record

Fix one transverse coordinate, a desired shear speed `w`, and the aspect ratio
`r = W/L`. Choose a physical rotation with cosine `c = 1 / √(1 + (wr)²)`
and signed sine `-cwr`. This parametrization gives exact algebraic identities
at every record. In scaled coordinates the longitudinal coordinate is
`c(t - w r² xᵢ)`, and the selected transverse coordinate is `c(xᵢ + wt)`.
The remaining coordinate is unchanged. The aspect ratio tends to zero, so
these coordinates converge to the desired time and shifted position.

`recordMetricError_tilt` proves pointwise equality of the errors over Euclidean
distance for the rotated environment and the original one at the corresponding
endpoints. `moving_excess` proves convergence of deterministic Euclidean excess
to the kinetic cost along any moving pair with positive limiting duration.
The comparison of the random errors still requires convergence in probability
of the endpoint costs.
