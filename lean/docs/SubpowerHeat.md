# Heat estimates in the full selected experiment

The theorem `subpower_column_heat` proves four uniform bounds along
every sequence on which $\log B/K$ tends to zero, with the original
records, near-minimizers, noisy observations and terminal depth.
There is one finite constant for all the integer age pairs
$1\le v\le r\le4$. The price increment runs from $v$ times the
radius to $r$ times the radius. Its nonlinear part $N$ subtracts the
orthogonal linear projection on the newly revealed strip.

Let $P$ denote the number of crossing planes times the number of
exposure levels. Sum over those planes and levels and over all rows
through the terminal row, with the expectation at the observed
state included. Each fresh moment keeps that state and its selected
record fixed. With this convention the four bounds in `ColumnHeat`
are as follows.

* The summed heat energy at remaining fraction $2^{-d}$ is at most
  $CP(16/11)^d$ for every $d\ge1$.
* The summed fresh squared error after smoothing to this fraction is
  at most $CP(8/11)^d$ for every $d\ge0$.
* The summed fresh variance is at most $CP$.
* The summed fresh squared error after observing the age window of
  depth $d$ through remaining fraction $2^{-d-1}$ is at most
  $CP(15/16)^{2d}$.

The key finite estimate `trip_heat_budget` precedes all asymptotic
arguments. Its block of mass $2^{-m}$ at smoothing depth $d$ has
summed heat energy at most
$CP(1+m+d)^2\sqrt{2^{-m}/2^{-d}}$. The bound for the slopes follows
by summing the normalized absolute regrets, contact and crossing
fractions and the window information. The variation of the prefix
marks costs at most $CPd$. In `large_column_heat` the summed
normalized regret is required to be at most one and the information
budget at most $K$. Both conditions hold eventually by the preceding
regret proof and the subpower hypothesis.

These results include the spatial estimate in the remainder
proposition of Prism. Obtaining the second moment also needs the
small fresh mean. The signed transfer and the Taylor comparison in
the final cosine argument are separate tasks.
