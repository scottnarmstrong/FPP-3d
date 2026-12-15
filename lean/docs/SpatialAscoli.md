# Compact families of spatial slices

`recordSlice` represents each pair of times by a continuous real function on
$\mathbb R^2\times\mathbb R^2$, with the compact-open topology.
`recordSlice_measurable` promotes measurability of single evaluations
to measurability as a random element of this space.

For a positive sequence $\rho_n$, `sliceFamily` asks for a common bound
at the origin and for oscillation at most $1/(n+1)$ at distances at most
$\rho_n$ inside the ball of radius $n+1$.
`sliceFamily_compact` proves that its closure is compact.
Equicontinuity follows from the countable moduli, and a finite chain
along the segment from zero to any prescribed point bounds all values
there. The proof uses the compact-open form of Arzelà–Ascoli in Mathlib.
