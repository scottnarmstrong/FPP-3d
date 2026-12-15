# Localization of the signed derivative

The noninitial hats admit a finite decomposition into space-time sites. All the quantities below are in `FPP3/Braids/` in namespace `FPP3`. This step starts from the derivative gap and [the uniform motion estimates](ProfileMotion.md).

## The decomposition

Fix $N=2^n$, $h=1/N$, $d=d_h$, $B=B_h$, and $w=w(h)$. For one hat, subtract the gated integral from the true two-family integral. The result is `residualSlope`. The bound on the initial hat and the integrated gated means each consume a vanishing part of the positive signed sum.

Use one integral over $0\le v\le B$ for each possible order of the two families. In each integral the first family wins at lag $c=F-G+v$ when $v>0$. Reverse the order of the families to recover the negative half of the centered lag axis. This splits the calculation at the zero-measure tie set. It also makes the sign in an exchange explicit.

* `WinnerWindow.defect_rival` proves that a nonzero response has $|c|\le \ell\,\mathrm{dist}(p,q)$ and $0<v\le B/50$. A winner available inside its gate keeps exactly the same slope. Otherwise a nearby point has strictly opposite preference. The two prefixes then have disjoint closed space-time graphs.
* `WinnerWindow.defect_abs` bounds each response by $3Nd$. Clipping at this value preserves the response on the good event. `residual_decomposition` proves the pathwise integral identity there.
* `siteLabel` rounds to the nearest point of $w\mathbb Z^2$, choosing the smaller coordinate in each tie. The label is constant throughout each of the two one-sided integrals. Thus each hat occupies at most two labels. The difference of their assigned signed responses defines `siteIntegral`, and the sum of their assigned absolute responses defines `siteMass`.

## Bounds

For every field the absolute signed contribution is at most the site mass. Even the sum of masses over all labels at a fixed hat is at most $6NdB$, by `siteMass_sum_le`. The bad-event estimate uses this total bound directly. A fifth-power budget with an integrable square for the coefficient and an exceptional probability at most $N^{-16}$ give an error at most $C/N^3$ per hat.

For any $\beta>0$, `ProfilePowers.localized` shows that outside an event smaller than any prescribed power of $h$, every positive-mass site occurs after $h^\beta$. At each such site both families have paths of slack $4B$ within distance $2d$ of the site center and with disjoint prefixes. This holds for every choice of measurable optimizers, with a common probability bound.

`MomentLimit.positive_sites` proves that for any unit direction there are a fixed interval of displacements and a fixed positive lower bound for the signed sum of expectations. For every $0<\rho\le 1/3$ and steepness exponent $\alpha>2$, some logarithmic power $\gamma$ gives this conclusion at all sufficiently fine dyadic meshes. The displacement may depend on the mesh. The remaining argument must rule out such a positive sum by cancellation across scales.
