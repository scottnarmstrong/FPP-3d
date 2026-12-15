# A common exchange choice for the close-pair estimate

A simplification in the proof of the affine exclusion estimate is to use
the same subset on every block. The number of choices is bounded
independently of the number of blocks. This allows one finite union
bound at the end of the argument.

### The deterministic implication

`uniform_opportunities` supplies the exchange test simultaneously for
all paths with bounded initial position and action at most the number
$N$ of blocks. At least half the blocks are eligible. With $m$ middle
steps per block, some one pattern improves the first path on at least
$N/(2\cdot 2^m)$ blocks by the pigeonhole principle. This is
`AllOpportunities.pattern`.

Exchange this same pattern on every block, even where no improvement
was guaranteed. The sum of the prices along the original two node
lists then changes by at most $2Nm\varepsilon$ if both fields have
the corresponding endpoint modulus. A unit is saved on each
improved block by replacing the first node list there. For small
enough tolerance and sufficiently small total initial action,
`closePair_detour` forces one of the fields to admit a discounted
detour.

### The probability estimate

`commonRows_law` identifies the product law of all time restrictions,
including both connectors in each block. For a fixed pattern the event
of some discounted detour with a strict price threshold is open in
these restricted data. Each candidate uses finitely many continuous
evaluations. Composition bounds the probability of the event by a
single low endpoint price. We can now sum over the finite list of
patterns, without any random selection of paths.

`uniform_pair_comparison` isolates the three remaining errors from
the cube lists, the endpoint modulus and the low price. A polynomial
resolution for the modulus is proved in `power_modulus`. The scale
choice and the affine approximation require further steps.
