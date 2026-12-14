# Coupling the arrivals across a cut

These modules prove the fresh-input estimates in lines 377–410 of [Prism v1](../../papers/prism-v1/prism.tex) up to the samplewise displaced comparison. Their conclusions precede taking the logarithm of the fresh integral.

## Sharing the draw

For original coordinates $X$, auxiliary coordinates $Z$ and fresh coordinates $Y$, the displacement at remaining variance $p$ is

$$
-pX+\sqrt{1-p}\sqrt p\, Z+\sqrt p\,Y.
$$

It applies to centers at or below the cutoff. The other coordinates are unchanged. The two endpoints of a comparison use the same three vectors. Each sampled configuration has the white-noise law, by `sampledNoise_preserving`. Displacements on the fully known coordinates commute with sampling.

Except on an event of probability at most $6m\exp(-L^2/2)$, where $m$ is the size of the finite grid, all three vectors have coordinates bounded by $L$. Every displacement from a redraw is then bounded coordinatewise by $3\sqrt p L$. The convolution estimate from [the path gradient analysis](PathGradient.md) turns this into a density error $3D H(\int f)\sqrt p L$, with $D$ a bound on the derivative of the scalar response and $H$ a bound on the height of a grid test.

## Saturation

For a plane at $t$, redraw through $t+10$. The density is unchanged at depths greater than $t+12$. The suffix cost estimate of [the cone argument](Cone.md) therefore applies. Under the explicit tolerance and rounding requirements of `conditional_saturation`, the mean fresh probability that the earlier residual is below $-Q/4$ is at most

$$
\mathbb P(G^c)+6m\exp(-L^2/2)+200\operatorname{Var}(T)/Q^2.
$$

Here $G$ is any measurable original event on which the selected path is near optimal and aligned. The proof couples the original and modified whole passage times, then integrates the fresh probability with the original record held fixed.

## Comparison

The earlier arrival redraws through $d+10$ and the later one through $d$. Their sampled fields agree below $d-2$ even after displacing the later fully observed coordinates. Above $d+2$ the latter field agrees with the displaced original. The two mismatches cost only the occupied length near the cut.

To use the derivative along the full later prefix, `fresh_prefix_compare` subtracts the variation on the earlier prefix. This variation also costs only the local length near the cut. The estimate `sampled_taylor` then compares the later displaced residual to the earlier residual plus the fixed-prefix gradient pairing, a uniform quadratic remainder, and the explicit cut and rounding errors. It holds for all admissible displacements on one Gaussian event.

With a shared cutoff strictly more than $W+2$ before the earlier arrival, alignment alone keeps the entire continuation in the unchanged field. The estimate `shared_cut_compare` holds for every draw and costs only the near-optimality tolerance and rounding.

The passage to logarithmic predictions and the subsequent multiscale argument remain separate obligations.
