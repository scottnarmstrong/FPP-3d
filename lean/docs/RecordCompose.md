# Exact composition before taking the limit

[`passage_level_split`](../FPP3/Braids/PassageSplit.lean) applies to a bounded measurable density bounded
away from zero in any of the Euclidean dimensions in the setting.
For a continuous scalar depth function, every value between the endpoint
depths has a point where the two passage times sum exactly to the original
passage time.

An $\epsilon$-optimal curve crosses the level by continuity, and splitting
its cost gives the comparison up to $\epsilon$. For $\epsilon\le1$,
ellipticity places all these crossings in a fixed closed ball.
The sum of passage times attains its minimum on the intersection with the
level set by compactness and continuity. Letting $\epsilon$ decrease gives
the desired identity.

`CostComposes` requires both the inequality against every possible crossing
and equality at an actual crossing. [`record_compose`](../FPP3/Braids/RecordCompose.lean) proves this for each
configuration of the rescaled white-noise field. `record_exact_iff`
identifies the same minimizers before and after rescaling.
`recordField_measurable` gives measurability of every evaluation, and
`recordField_continuous` gives joint continuity in times and spatial data.
