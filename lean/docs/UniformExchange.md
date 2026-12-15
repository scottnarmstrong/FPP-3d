# The finite exchange lemma on a common subdivision

The result is `uniform_exchange` together with
`ExchangeTest.node_failure`. For any ball and any positive failure
tolerance, the number of equal subintervals of the middle unit can
be chosen uniformly bounded over all record laws. One takes all
subsets of that subdivision. On a successful sample, a single subset
gives a unit improvement over every node list staying in the ball,
for every pair of endpoints there. The total block length can be
any rational number between three and four.

### Returning to the original units

The smaller record has time and price ratios $u$ and $Q$, with
$Q\ge c u^{2/3}$ and $Q\le 1$. We take $N$ equal steps, where
$N$ is the integer part of $1/u$. Their durations in the smaller
units are between one and two. The estimate `exchange_schedule`
makes $NQ$ as large as required, while the distance unit is small
and $N$ stays bounded uniformly over the laws. In
`remote_exchange` the distant ball radius is fixed before the
required improvement. This order of choices lets us place the
ball, estimate the connectors and then demand a large enough gain.

### Why the subdivision already controls exits

The middle steps can be made arbitrarily short. For a chord with
endpoints $x,y$ and intermediate position $z$ at times separated
by $s,t$, write $\Delta$ for the excess in kinetic cost. Then

$$
  2st(s+t)\Delta = \|t(z-x)+s(z-y)\|^2.
$$

If the endpoints lie in the radius $B$ ball and $z$ lies outside
the radius $B+1$ ball, the right side is at least
$(s+t)^2(\|z\|-B)^2$. A linear bound on the correction contradicts
this inequality for any minimizing chord once
$2(s+t)K(5+6B)<1$. This argument works simultaneously in both
fields. Left and right connectors never change, so they can be
charged directly. There is no need to subdivide them.

### Repeating the test

`readyBlock_gain` is the deterministic comparison.
`readyBlock_failure` accounts for the two envelopes, the distant
crossing and the local lower bound. The test only uses the two fields
during its block, as proved in `readyBlock_restrict`.
`pairRows_independent` and `exchangeFailure_probability` prepare
the test at each starting cube for repeated use along long paths.
The estimate for two close paths under random exchanges requires
additional arguments.
