# The linear innovation estimate for Gaussian observations

Write $m$ for the selection density in the observation, $V$ for
its scaled logarithmic derivative, and $\alpha$ for the factor in
the observed differentiation. The observation can have more randomness
than the finite Gaussian coordinates used in the proof. A
measure-preserving resampling of these coordinates suffices.

Let $F=Y-Z$ be the difference of the two prices. Suppose observed
translations of the later price $Y$ move the corresponding fresh
coordinates, and that $Z$ is independent of the strip. Let $A$ be
the first Gaussian projection of $F$ on the strip and $N=F-A$.
Assume $|g|^2\le K$ for its first coefficient vector $g$.

`gaussian_linear` proves
$$
\left|\mathbb E[m R_T'(A)N]\right|
\le \frac{2}{T^2}\left[
4CK^3\alpha^2\mathbb E m
+6CK^3\mathbb E[m |V|^2]
+(14CK^2+2)\mathbb E[m N^2]\right].
$$
The squared norm of $V$ here uses only the strip coordinates.

Indeed, the [Stein potential](SteinPotential.md) estimate bounds
the derivative in frequency. The [weighted divergence](WeightedDivergence.md)
estimate and the second Gaussian coefficients eliminate the two
observed derivatives of the slope. The mean value theorem on
$[0,1/T]$ then bounds the terminal pairing. Orthogonality to $A$
makes the identification with $R_T'$ exact.

The next steps are the white-noise change of coordinates, the
identification of the three costs in the record experiment, and
the sum over the actual columns.
