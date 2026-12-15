# Compact sublevel sets from the pressure sum

The upper finiteness of the [pressure sum](LimitPressure.md) already
gives spatial coercivity. By Tonelli's theorem the sum of the random
jump rewards is finite almost surely. For any cost threshold $c$, only
finitely many cells have reward at least $\exp(-c)$ when the parameter
is one. Their union is compact and contains every endpoint reachable
at cost at most $c$ from the starting cell.

Theorem `rational_coercive` intersects these full-measure events over
rational steps and positive integer widths. The resulting statement is
simultaneous over every real threshold and every bounded set of starting
points. It avoids uncountable intersections of full-measure events.
