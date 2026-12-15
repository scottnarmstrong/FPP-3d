# Locating records and controlling the lists of cubes

Three estimates prepare the exchange argument of *Braids*.

### Where to put the blocks

`simultaneous_records` gives deterministic choices at linearly many dyadic
annuli in both prescribed ranges, along one sequence of scales. We use near
maxima of the gauge, with a factor of two. This avoids any assumption that
the supremum over rational durations is attained.

Write $F(j)$ for the negative logarithm of the normalized gauge envelope
at $2^{-j}$. Its increments are nonnegative and bounded from above. Each
strict increase gives a usable annulus. At an index $n$ where $F(j)-sj$
sets a new record, the inequality $F(n)-F(m)\ge s(n-m)$ holds simultaneously
for all $m\le n$. Taking $s$ below the linear lower growth rate gives
arbitrarily large such indices. This single observation, in
`LinearActivity.trend_record`, handles the narrow range of fine scales.
For a sufficiently wide coarse range the two power bounds alone suffice.

### Testing an entire list

The labels of the cubes visited at block boundaries determine a sequence
of increments. Its energy $E$ is the sum of their squared norms. The map
to increments is injective for a fixed starting cube. The Gaussian sum of
weights $\exp(-sE)$ therefore costs at most one fixed factor per block.

`list_scores` bounds the sum of scores on every list by $CN+sE$, except
on a set of probability at most $\exp(-N)$. Each score depends on the
given list and the corresponding independent slab. The exponential
moment of each score must be uniformly bounded. For `list_tests` one
takes the score to be a large multiple of a failure indicator. This
uses the same sum over lists and needs no enumeration of exceptional
subsets of blocks.

### Passing to arbitrary paths

`block_action_sum` controls the energy and the absolute block prices
when the total budget is at most $N$ and the block durations are between
one and four. The kinetic costs absorb the energy term in the estimate
for the cell errors. Then `path_tests` transfers any sufficiently rare
per-slab failure to every such path, with a small fraction of exceptions.

`uniform_good_starts` applies this result to a linear bound on the
correction in coordinates centered at the starting cube of each block.
The path remains in a fixed ball around that cube on most blocks.
The probability bound includes the explicit number of starting labels
for a prescribed initial ball.

These estimates concern the rescaled fields. The comparison of two
paths under slab exchanges remains a separate step.
