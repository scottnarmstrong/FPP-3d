# Choosing the number of slab steps

For physical step width `s > 2`, take `N = ⌈s⌉`. The classical mean
estimate for a chord of length `Ns` is bounded by a constant times
`N log²(2+s)`. The Armstrong–Bou-Rabee column comparison contributes
at most a further constant times the same quantity to the expected cost
of the constrained slab chain.

After setting the physical step to a fixed multiple of the record length,
`chain_allowance` shows that the scaled negative excess of the slab chain
has mean at least `-Nδ` for any prescribed positive `δ` at sufficiently
late records. The proof uses the mean estimate and the logarithmic
comparison scale already proved negligible. Choosing this finite number
of steps avoids a limit over the number of slabs at fixed record length.
