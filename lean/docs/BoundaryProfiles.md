# Boundary prices and separated entrances

Packets 571–595 cover the entrance constraints in the signed derivative argument of *Braids*, lines 642–668.

For a rational cut $a$ in $[0,1]$, `arrivalPrice` minimizes the starting penalty plus passage cost to a prescribed point at $a$. The price at zero is the penalty itself. The free `departurePrice` from that point ends at time one, where it is zero. Both functions are Borel and continuous in space on fields with a global envelope. Their sum `throughPrice` is exactly the least total cost of a path with the given position at $a$. Each minimum has a trajectory witness. Every minimizing path uses minimizing prefixes and suffixes.

The difference of the two arrival prices is `entranceDelay`. Along an optimal prefix for the first family, it never exceeds its terminal value. Along one for the second family the reverse inequality holds. The theorem `strict_prefixes` proves disjointness of the closed graphs when the first terminal delay is smaller. This includes possible contacts at irrational times.

The compact set `familyGate` keeps points inside the prescribed closed ball whose open neighborhoods of radius $d/2$ contain no strictly cheaper opposite entrance. A dense sequence gives equivalent Borel tests and a closed relation in the trajectory variable. The time exterior determines the set. A generic lag avoids all delays on this sequence, so an open overlap of two neighborhoods would be impossible. Consequently opposite feasible sets are separated by at least $d$.

The measurable value `gateMinimum` is the infimum of all feasible regular trajectory budgets. The regularity requirement can be achieved by resetting a witness outside the unit interval. The infimum is attained on every nonempty compact entrance set, where it coincides with the least through price. The real-valued encoding uses zero for an empty set and records feasibility separately. The theorem `generic_gates` rules out a finite tie for almost every lag and almost every field. The first feasible set expands with the lag, the second contracts, and the lag is added to the second value. Theorem `familyMinimum_memLp` gives square integrability.

These results construct the restricted prices and their measurable optimum statistics. The restricted slope identity and the spatial cancellation estimates are further steps.
