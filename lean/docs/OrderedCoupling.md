# Ordered coupling from lower-event inequalities

Theorem `FPP3.ordered_coupling` takes a Polish space and a countable list of continuous real observations. If every Borel lower event has greater probability under the second law, it constructs a coupling for which every observation of the second sample is at most the corresponding observation of the first. Theorem `FPP3.condition_order_coupling` specializes this to conditioning a positively associated law on a lower event of positive probability.

For finitely many rational thresholds, label a sample by the thresholds it meets. Stochastic order supplies the Hall inequalities for admissible pairs of labels, where the second label must contain the first. To obtain an allocation for real weights, multiply by increasing integers and round the row masses down and the column capacities up. Hall's theorem on the individual copies gives a matrix of integer counts. Compactness gives a limiting real allocation with the exact marginals. Mixing products of the two conditional laws on each matched pair of labels lifts this allocation to a coupling of the original spaces.

The family of couplings with fixed marginals is tight. A converging subsequence of couplings for increasing finite lists recovers the full countable order, since a strict violation across a rational threshold is open.
