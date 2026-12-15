# Paths with a cumulative cost budget

A node at a rational time carries a spatial point $x$ and a real
budget $p$. Two nodes $(x,p)$ and $(y,q)$ at times $s<t$ satisfy
the step constraint if $D_{s,t}(x,y)\le q-p$. A path fits its budget
if every ordered pair of its nodes satisfies this constraint.
Summing along a partition then bounds the corresponding action sum
by the endpoint budget difference.

Composition gives two basic rules. Consecutive feasible steps can be
joined, and a feasible step can be split at any intermediate rational
time by inserting a minimizing position. Theorem `extend_budget`
shows that one may insert an additional time into any feasible finite
mesh without altering prescribed nodes. It uses only the nearest
neighbors of the inserted time.

This gives a countable formulation of the path constraints in *Braids*.
At this stage there is no assertion of a continuous-time extension.
