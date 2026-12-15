# Curvature bound on the critical record scale

For each fixed multiple of the record length, `extended_profile` extends the
exponential bound down to every length at least one. Its loss is independent of
the lower ratio to the record length. This uses the row estimate only above
the record length.

In the notation of [`tube_curvature`](../FPP3/Braids/TubeCurvature.lean), take $q=A n^\chi$, $W^2=nq$, $3/10\le\chi\le1$ and $0\le r\le 2n$ under the profile and width bounds there.
Use coordinates in the affine isometric frame $g$. Take outer anchors
at longitudinal positions $-2C_0n$ and $r+2C_0n$. Uniformly for all points
with longitudinal and transverse coordinates bounded in magnitude by $C_0 n$,
the cost through the point exceeds the length of the anchor chord by at least

$$
\frac{\|z_\perp\|^2}{4 \, \mathrm{boxL}(m,C_0) n}
 - U - \frac{m q}{2 \, \mathrm{boxL}(m,C_0)}.
$$

Here $U$ is nonnegative with an exponential moment on scale $Cq$.
The proof bounds the two trees at the endpoints of each dyadic box, then
combines their parent errors with weights decreasing in the transverse index.
The geometric and summation lemmas are from the pinned
`IsotropicVariance.Paper.Proofs.Localization` library.
`localAmplitude` chooses the library's amplitude to represent $q$ at
the single length $n$ in the deterministic penalty inequality.
The coefficient of its other-scale allowance is set to zero.
All probabilistic inputs at other lengths are proved from the record profile
at the actual exponent $\chi$.

This estimate supplies the lower comparison for confinement.
An upper comparison through both endpoint boxes is also required.
