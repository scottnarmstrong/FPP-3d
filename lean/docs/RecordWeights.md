# Identifying the record weights

The term `recordJumpWeight` is the expectation of the free jump reward on the
record field, cut off when the physical center separation exceeds half the
slab width. It is nonnegative. At any fixed record, nonnegative passage
times bound the exponential deterministically, so the expectation is
well-defined.

For a physical pair of grid cubes, use the inverse grid translation on
the environment. The exact image formulas and covariance of passage time
identify each tested endpoint reward with the reward of a centered pair
in the translated medium. Taking its free minimum therefore dominates
every physical endpoint pair. Translation preserves the noise law, so
the expectation equals the centered jump weight. The theorem
`canonical_pressure_of_summable` applies the finite pressure inequality
under the remaining summability condition.
