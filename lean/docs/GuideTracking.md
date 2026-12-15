# Tracking prices on two moving tubes

Theorems `BoxTrace.prices` and `BoxStrategy.guide` handle the running
targets from the adjustment argument in Braids. The two changes in
each step have disjoint time intervals. This allows one curve to be
handled at a time, while the separation assumption keeps the other
curve's tube prices unchanged. A strength decision reads only a
measurable event from the part of the tube preceding that step.

## Controlling all prefixes

Write $r,W,Q$ for the small time, space and price units. The ordinary
error allowance for a chord of duration $d$ is $(1+d/r)PQ$. No
sublinear gain in the number of skipped steps is required here.
A connection between an anchor and a point of its box costs at most
$24PQ$. Each successful change produces an anchored crossing of price
at most $(-H+48P)Q$, where $H\ge100P$.

The proof avoids choosing an attained tube minimum. Its main invariant
is `TubeProjection`. After updating the price at time $c$, any tube
path from the initial anchor to any later point at time $s$, of cost
at most $C$, yields a path to the anchor at $c$ of cost at most

$$
C + \left(40+\frac{s-c}{r}\right)PQ.
$$

If the path is unchanged by the latest lowering, the saving on the
newly anchored crossing pays for advancing the invariant. Otherwise
split at the changed segment and complete the path from its last
endpoint to the new anchor. The ordinary lower bound on the remaining
tail pays for this operation. The same split in reverse bounds the
drop of the anchored price by $(B+61P)Q$, where $B$ is the safety
allowance of the chosen strength.

## What the choices achieve

The weaker strength is used when a path to the preceding anchor
achieves its target. The two one-step inequalities keep the price
within $2B_{\mathrm{strong}}Q$ of the target at every anchor,
including after all later changes. `GuidePrices.run` gives the
corresponding lower bound for a tube path between visits to two boxes.
The proof also retains a replacement for an arbitrary path segment
between visits in one box. A minimizing chord between its endpoints
cannot leave the enlarged ball, since an excursion outside the smaller
support would have excessive ordinary kinetic cost.

The results apply to schedules satisfying `GuideLayout` and ordinary
fields satisfying `BandPrice`. The construction of schedules and
ordinary price estimates, and the analysis of paths changing tubes,
remain separate parts of the proof.
