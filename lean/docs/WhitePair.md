# Disjoint occurrence and positive association for Gaussian noise

Theorem `FPP3.white_pair` compares a countable list of pairs of decreasing events on the white-noise configuration. Each event is ordered by a countable set of nonnegative smooth tests, with one common sign for all the noise evaluations. Within each prescribed pair, every left test has positivity set disjoint from every right test. The tests for different pairs may overlap.

The common smooth expansions of `CountablePatchApprox` preserve this disjointness of coefficient indices. The bump evaluations are mutually independent since their supports are disjoint. The white-noise isometry turns summability of the deterministic squared errors into summability of the expected squared errors. Tonelli's theorem then gives almost sure convergence on the entire countable family. These are the hypotheses of `FPP3.countable_pair` from the finite coordinate argument. The proof is in the modules from `SummableError` through `WhitePair`.

For two events with overlapping tests, apply the comparison to a list of two pairs. Pair each event with the sure event in the other coordinate, with the corresponding unused tests set to zero. This compares the probability of the union with its probability under independent copies. Subtracting from the sum of the marginal probabilities proves `FPP3.white_harris` in `WhiteHarris`.
