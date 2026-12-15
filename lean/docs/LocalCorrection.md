# Summing the correction through accumulating shell boundaries

For a rational scale $r$ in the $k$th dyadic bin, the field `localField` uses time $r$, spatial unit $\sqrt{r R(r)}$, and price $R(r)$, with $\rho=1/5$. At any scale certified by `LocalControl`, for endpoints of norm at most $H\ge 1$ and local times in $[-D,D]\cap[-1/r,1/r]$, $D\ge1$, the formal bound reads

$$
 |S_{a,b}(x,y)|\le L D^{0.58}\min(1,b-a)^{0.1}H^{0.01}.
$$

This uses a small power of space in place of the logarithmic factor in the first part of the local bounds lemma in §7 of *Braids*. The manuscript also weakens the spatial factor to a small power for the path estimates. The constants above suffice for that application.

The proof has three steps.

1. `ShellRegular.local` converts each shell's interpolation estimate to the units at $r$. The sum of the powers $0.06$ and $0.57$ of the relative shell radius bounds the total loss.
2. `ShellSubadditive.bound` adds the two wings of each dyadic generation to a central interval. The error on the central interval tends to zero by the regular field property. Applied along a line this bounds the correction from above. Applied to the negative correction along a geodesic it bounds the other direction.
3. `LocalShellControl.geodesic` bounds the excursion of that geodesic. Splitting once, at an arbitrary time, controls the spatial norm by the excess kinetic cost and the endpoint radii. A maximal inequality absorbs the hundredth power of the supremum, with no choice of an attaining time.

Finally, `mesh_local_frequency` gives these bounds simultaneously at every site and all but a small fraction of selected bins. Each certified bin also has conditional probability at least $9/10$ of the same bounds after a `ShellLocal` renewal. The proof uses all positive rational scales in the bin, a countable family. Construction of the specific renewals and the strict upper exponent remain outstanding.
