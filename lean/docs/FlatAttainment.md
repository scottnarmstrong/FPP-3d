# Free-endpoint profiles

The function `flatPrice i X x` is the infimum of $X_i(x,y)$ over
$y\in\mathbb R^2$. A countable dense set suffices in this infimum,
so the resulting function of the field and the starting point is
jointly measurable.

On the [coercivity event](CoerciveField.md), all these infima
are attained. In fact, on a bounded ball of starting points one can
first bound the costs of going to zero, then restrict the terminal
points of all cheaper trips to a common compact set. Minimization
over this compact set proves continuity in the starting point.

Theorems `flatPrice_measurable`, `flat_compact_attainment` and
`flatPrice_continuous` hold for every rational step. They require
no choice of a particular optimizer as a function of the field.
