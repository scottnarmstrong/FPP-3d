# Rational partition sums and the least action

For a fixed spatial trajectory, `ActionLe` asks that every finite
ordered partition sum between two prescribed times be at most a
given threshold. A partition is represented by its ordered list
of times after the initial time, ending at the terminal time.
The definition therefore also applies when the supremum of the
partition sums is infinite.

Every feasible [budget](BudgetPath.md) gives this bound by
telescoping. Theorem `rational_action_min` proves that a
point-to-point field value is at most a threshold if and only if
some trajectory between the prescribed endpoints has action at most
that threshold. One direction uses the one-step partition. The other
uses [simultaneous exactness on rational subintervals](RationalGeodesics.md).
