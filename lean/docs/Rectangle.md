# The information rectangle

Fix a lattice of observation times in the finite Gaussian experiment. At remaining variance $p$, the new noise used to reach $s<p$ is a standard Gaussian vector $x$. At a fixed initial state $w$ the likelihood on this vector is the updated mass $m_s(w')$. To observe only coordinates in $S$, integrate that likelihood over an independent copy of the other coordinates. The entropy of this average relative to its own mass is `blockInformation`. Its integral and sum over symbols is `recordBlockInformation`.

## Spatial sum

For two disjoint sets the sum of the marginal entropies is at most the entropy of their union. The proof uses the bounded test

$$
g_\delta(q)=\log(q+\delta)-\log(Eq+\delta).
$$

It satisfies $E e^{g_\delta}=1$ and $E q g_\delta\ge I(q)-\delta$, including zero mass. Use each test on its own projected likelihood. Since the exponential moments multiply, their sum is admissible on the union. Letting $\delta$ decrease proves the inequality. A partition into $D$ disjoint families therefore costs at most $D$ times the full spatial entropy.

## Time sum

At $p_k=\alpha 2^{-k}$ the mean information on the whole input through $p_{k+d}$ is $I_{p_{k+d}}-I_{p_k}$. The finite sum of these differences is bounded by $d I(q)$, by summing $d$ one-step telescopes. Together these arguments give `record_rectangle` for arbitrary choices of blocks and colors depending on the starting time.

## Selected crossings

For the array at level $m$ and radius $r$, the age window is $[2^{-m}r,4r)$ up to the final level. Rows $j$ of a common residue modulo $m+2$ have disjoint windows because their radii differ by a factor at least $2^{m+2}$. At $m\ge\lfloor K/16\rfloor$ the window extends to age $-10$. Use one color per row. The terminal row is at most $K$, so both cases need at most $16(m+1)$ colors.

The theorem `large_trip_rectangle` uses the actual selected records and arbitrary subwindows. It sums over all retained exposure times, all rows up to the terminal row, and all crossing planes. The upper bound is

$$
16(m+1)d\,|\mathcal I|\,(12+1600\log B).
$$

The observation is the finite standardized innovation across the indicated interval. This is the information needed for tests of its coordinates. This theorem concerns information cost and does not by itself estimate the physical price increments.
