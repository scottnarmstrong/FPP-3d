# Conditional forcing at a selected radius

This stage proves the probabilistic part of the mark argument in Braids. It leaves the deterministic claim about paths in the changed field for a separate proof.

For an exterior observation let $Q_X$ be the law obtained by renewing the field with that observation fixed. Let $A$ require a cheap crossing and let $B$ be the union of the two confined failures. In record units the crossing goes from zero to zero in $[-5,-4]$ with price at most $-H$ inside radius $H/8$. The failures test a single path whose correction is too negative and two fast paths with disjoint graphs, both inside radius $3H$.

* `fastCheap_interior` and `fastSplit_interior` express these failures as observations of the interior field. Compact path windows give countably many tests. The thresholds depend continuously on the endpoints. Every pair of disjoint compact graphs has a positive rational gap.
* `localField_interior` pulls such observations back to the original coordinates. The conditional exterior is outside radius $H^3$, with its time window clipped to $[0,1]$. At a valid center the entire crossing interval lies in that window. Both events are independent of this exterior.
* `LoweringLevel` gives $P(B)\le P(A)/10$ and $4P(A)/5\ge c>0$. The constant is uniform over the selected radii. Its derivation uses the upper estimate on the rate function at a single bounded level. The choices in `lowering_levels` are deterministic.
* `LocalLowering.resample` couples a fresh field of law $Q_X$ and a final field of law $Q_X(\cdot\mid A)$ for almost every input. An identity on exterior rectangles gives the second marginal on a countable generating class. Equality of measures then applies to every target, even one chosen after seeing the input.
* In the fresh field the local correction bound fails with probability at most $1/10$ at a certified radius. In the final field $B$ fails to be avoided with probability at most $1/10$. The union bound and the density of the final field give $Q_X(D)\ge c$ whenever all successful pairs yield membership of the final field in the Borel set $D$.

`ready_rows` applies these estimates simultaneously on deterministic rows of positive density. It bounds the probability of missing the certification frequency by any prescribed mesh power. The deterministic implication for the meeting mark and for a joint mark with a larger scale still needs to be established.
