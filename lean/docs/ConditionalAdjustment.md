# Charging competing paths in the two-tube construction

Theorem `conditional_adjustment` proves a record-uniform lower
probability for a tuned crossing under explicit scale conditions.
`AdjustmentLaw` specifies those conditions. The conclusion
`BandProgram` applies to every fixed pair of separated Lipschitz guides.
The deterministic saving and probability bound are chosen before the
guides. The probability comparison is simultaneous for all allowed
real offsets, by approximating them from inside with rational offsets.

## Competing paths

`RepairedTrace.split` considers the boxes in chronological order.
A path either keeps its ordinary action or has an ordinary prefix and
suffix and a priced segment between visits. Each visit admits a
replacement inside the corresponding tube. For a gap between visits,
there are three cases.

* A sufficiently short gap in one tube can be filled by an ordinary
  minimizing chord in that tube. The cost cannot increase.
* A short gap changing tubes has a large kinetic cost by separation.
* For a long gap, the missed saving on the skipped steps is large.

The cutoff is fixed before making the small record sufficiently short.
The proof of the first case reuses the short-excursion estimate. In
particular, the original path need not have stayed inside the tube
through the gap.

The predicate `PaidRun` stores the last run and the cost of reaching
its first visit. At a break, the lower bound on the preceding run
together with the price of the gap pays the required charge. Only the
last run needs to be stored, even for arbitrarily many changes of
tube. If the total price is competitive, the charge rules out every
break and bounds the durations missed at the two ends of the band.
The lower bound then keeps the offset for the actual assignment.
`AdjustedGuide.tuned` gives the resulting pathwise statement.

## Scope of the probability comparison

The ordinary sample must satisfy `BandPrice` and `BandUniform`.
`BandForcing` controls the conditional probability of an arbitrary
target forced on the successful outcomes, given an exceptional set
for these tests of conditional probability at most one tenth.
Instantiating the scale conditions and proving this last probability
estimate for the ordinary sample are the remaining tasks of the
adjustment step. The strict upper bound has not been sealed.
