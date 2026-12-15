# Making a cheaper route by exchanging slabs

The argument of the exchange lemma in *Braids* first compares two
pictures. In a distant ball we seek a cheaper route. Near the original
path we need a lower bound that survives the choice of exchanges.

### What the test sees

`rowRoute` asks for a route inside a compact set with a strict total
budget and a closed condition on the two endpoints. Each slab carries
its own restricted action. To detect a route we allow rational prices
for the individual pieces, with the sum still below the budget.
Integer compact windows exhaust the allowed pieces.

The endpoints of adjacent pieces must agree. The finite-cover argument
in `compactTests_iff` and `actionTests_measurable` makes this a joint
measurable condition, using only the individual spatial action tests.
If no matching tuple of paths works, the compact family can be covered
by finitely many open cylinders certifying failures. One can choose
these cylinders from a countable basis.

### Protecting the local price

`exchange_distribution` gives the original product law of restricted
slabs after any fixed set of exchanges. The two spatial collections
of route tests are independent for the pair of fields. This survives
the change of units to any record by `record_spatial`.

`independent_selection` partitions the union of successful distant
tests by the first success. If each fixed exchange has probability
at most $\varepsilon$ of violating the local price bound, the
failure probability after choosing a distant success increases by at
most $\varepsilon$. The result for routes is `bestExchange_failure`.

### A gain in record units

On blocks of duration between one and two, `record_improvement`
gives a uniformly positive probability of saving a unit of price
between any two fixed endpoints of a cheap block. The price bound
uses the lower tail at time one, independently extended to the
desired duration, and shear invariance. A uniform confinement
estimate keeps the replacement inside the distant ball.

For each fixed first field, choose a witnessing path inside the ball.
At least half of its blocks are eligible except on the list error
event. An exponential moment of the negative number of successes
bounds the failure probability for the independent second field.
The event of some successful exchange was already proved measurable.
Integrating the section estimate therefore needs no measurable choice
of path, as shown in `prod_failure_sections` and `someExchange_bound`.

`uniform_record_exchange` gives a price decrease proportional to
the number $N$ of blocks in these units. Its error is the probability
of missing the original crossing plus $\exp(-pN/8)+18\exp(-N)$.
The return to the original units and the comparison with the
connectors are separate steps.
