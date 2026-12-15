# Completing a rational path

Theorem `rational_budget_path` turns any feasible pair of nodes
into a path on the entire rational interval. More generally
`budget_completion` extends any feasible finite mesh containing
the two endpoints, with exact agreement at its specified nodes.

Enumerate the rational times of the interval. Use [one-point
insertion](BudgetPath.md) successively to obtain compatible finite
extensions. The data at each prescribed time stabilize, and every
pair belongs to some common finite mesh. The stabilized data
therefore satisfy all budget constraints simultaneously.

The construction applies to one realization with attained composition.
It proves existence without asserting measurable selection.
