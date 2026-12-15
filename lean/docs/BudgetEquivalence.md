# Equivalence between partition bounds and cumulative budgets

Theorems `actionLe_iff_budget` and `actionLe_interval_iff`
give the converse to telescoping. For any rational time set inside
$[s,t]$ containing the endpoints, all partition costs along a fixed
trajectory are bounded by $c$ if and only if a feasible cumulative
budget increases by at most $c$ between the endpoints.

For the converse take at each time $u$ the supremum of partition
costs from $s$ to $u$. This set is nonempty and bounded above since
one can append any fixed partition from $u$ to $t$. Appending the step
from $u$ to $v$ gives the required budget increment. The constructed
budget starts at zero and pays the least possible total.

This argument needs no composition property of the cost field. The
auxiliary real supremum `prefixPrice` is used only after proving the
required bounds.
