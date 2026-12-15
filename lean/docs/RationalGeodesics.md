# Geodesics on the rational interval

Theorem `critical_geodesics` gives a simultaneous almost sure
statement over all rational time pairs and all spatial endpoint
pairs. For each pair there is a budget path whose cumulative cost
difference on every rational subinterval equals the corresponding
field cost. The same holds for minimizing paths with a free terminal
point.

Start with zero budget at the first point and the exact passage
cost at the last point. Apply [budget completion](RationalPaths.md).
A strict budget inequality on a subinterval would remain strict
after composing it with the other pieces, contradicting equality
between the prescribed endpoints. For a free terminal point use
[compact attainment](FlatAttainment.md) first.

These paths have rational time domains. Continuity and measurable
selection are separate questions.
