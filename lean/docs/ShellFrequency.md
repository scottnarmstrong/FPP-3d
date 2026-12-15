# Regularity at many scales under renewal

Theorem `mesh_shell_frequency` proves the frequency estimate in the first lemma of §7 of *Braids*, with the renewal law specified by `ShellLocal`. At each mesh site, consider at least $K n$ distinct deterministic log-scales. With failure probability at most $h^M$ for the **entire** catalogue of sites, fewer than a fraction $\delta$ of these scales lack a certificate. A certificate means that the field is regular at the chosen scale and that its conditional probability of being regular after renewal is at least $9/10$. The bound for regularity is uniform over the allowed kernels.

The proof tests each dyadic shell for both original and renewed failures. It charges an exponential weight to the most distant failed scale of each shell. Independence of the time restrictions controls the exponential moment of the total charge, even with arbitrarily many shells. The deterministic estimate `meshSite_card` bounds the catalogue size by $h^{-6}$ for all sufficiently fine meshes.

The condition on a kernel is stationarity together with the following locality. For each dyadic shell, the conditional law of the renewed restriction given the whole field must be a kernel applied to the original restriction to that shell. This holds for the identity and independent replacement by `shellLocal_id` and `shellLocal_independent`.

The [conditional cylinder law](ExteriorRenewal.md) verifies locality for the renewals used in the proof.
