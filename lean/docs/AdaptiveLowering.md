# Adaptive lowering at two strengths

Theorem `adaptive_lowering` proves the probabilistic comparison used to
adjust two crossing costs in Braids. At each smaller record it permits a
finite list of local changes with a choice between two strengths. The
choice can use the field produced so far, subject to the condition that
its test is visible before the next change. Boxes can be separated in
time or in space. The estimate holds after conditioning on the exterior
of a larger cylinder.

## How the choices enter the estimate

Fix an exterior and write $Q$ for the renewed law. Let $p>0$ be a
common lower bound on the two crossing probabilities and $q$ a bound on
the probability of a failed price test divided by its crossing
probability. Let $F$ be any set of starting fields such that every
successful sequence of $N$ changes from $F$ ends in a set $G$. Then

$$
Q(F)\le Nq+(2/p)^N Q(G).
$$

Both probabilities can be outer probabilities. `kernel_outer_transition`
gives the one-step estimate on arbitrary sets using a measurable hull.
The history observed before a change is part of the proof. If its
event is $D$ and the crossing is $A$, then
$Q(D\cap A)=Q(D)Q(A)$. The same factorization holds with the price
failure intersected with $A$. These identities follow from independence
of the interior from the enlarged exterior, including after renewal.

`AdaptiveSequence.induction` works backwards from the last change.
On each branch the crossing probability cancels from the term that
accounts for failed tests. The two branch events partition the history,
so their failure costs add to $qQ(D)$. The factor $2/p$ applies to the
terminal cost. This avoids constructing an array of hypothetical
outputs for all possible histories.

## Choosing the strengths

`BoxThresholds` combines the lower bound on a negative crossing in a
unit ball with the interpolation tail in a larger ball. For a prescribed
ordinary price allowance $P\ge1$, the weaker level is at least $100P$.
The stronger one is twenty times the lower price allowance for the
weaker change. `uniform_strengths` shows that the two allowances are
polynomial in the logarithmic parameter whenever the ordinary price,
the spatial dyadic rank and the negative logarithm of $q$ have that
property.

`BoxStrategy` is the resulting comparison for an explicit list of
boxes, with the strengths and the positive lower bound on output mass
chosen before the record. Given a set of unacceptable original fields
of conditional probability at most one tenth, any target forced by all
successful changes of acceptable inputs has conditional probability at
least the stated mass. The guarantee holds almost surely for each fixed
schedule and family of decision tests. `BoxOutcome` includes the
crossing, the lower price bound inside the wider ball, the monotone
change of all actions and the unchanged exterior.

This proves the probabilistic part of the adjustment. The geometric
construction of the tubes, the cost tracking and the comparison of
paths that visit several boxes still require separate arguments. The
strict upper fluctuation bound remains open in Lean.
