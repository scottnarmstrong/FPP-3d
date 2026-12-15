# A recordwise heat estimate

The theorem `profileRemainder_atom` controls the heat moment of the
nonlinear part of a reference price increment. It holds separately
for every crossing symbol, including one of probability zero, and
any bounded measurable vector of terminal marks.

Fix a row of radius $r$, a block of radius $R=2^{-m}r$, a coarse
variance $p=2^{-k}$ and a finer variance $s=2^{-k-l}$, with $l>0$.
Write $M$ for the price increment from age $v$ to age $h$ divided
by $\sqrt{pr}$, where $r\le v\le h\le4r$. Subtract its orthogonal
linear projection on the coordinates of the newly revealed strip.
Call the resulting function of the innovations $N$. The left hand
side is the expected block heat energy of $N$ at correlation
$1-s/p$, weighted by the coarse likelihood.

The estimate uses the following three operations.

1. Apply `profileRemainder_weighted` to replace the coarse weight by
   the smoothed terminal likelihood. This costs $2R/(r\theta)$ times
   the weighted exposure for window $m+l$.
2. Exchange the observed state and the common Gaussian in the heat
   formula using the involution `stageSwitch`. The weight becomes
   the likelihood at variance $s$. On coordinates in the revealed
   part of the block, the heat slopes of the two prices are exactly
   $\sqrt{R/r}$ times the first moments of the corresponding unit
   fine prices. The initial slope at correlation zero admits the
   same expression at $s=p$.
3. Insert the conditional marks at the two variances. On the newly
   revealed strip the subtracted first moment leaves the difference
   of two marks. On the younger strip the two marks at the fine
   variance cancel. After integration, the cost is at most $6R/r$
   times the sum of the two fine slope errors, the coarse slope
   error at age $h$, and the mark variation over the block.

The estimate has no motion of the observation on the event space.
All changes of variables are finite Gaussian rotations. The
remaining tasks include summing over the selected symbol, physical
blocks and rows and using the resulting heat bounds in the signed
cosine comparison.
