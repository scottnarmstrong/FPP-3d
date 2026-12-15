# Perturbing a path with arbitrary endpoint prices

Theorem `residual_mesh` proves that on any prescribed finite mesh the
displacements of near minimizers from their own endpoint chords agree
up to a prescribed tolerance, with arbitrarily high probability. The
slack is deterministic and uniform over all continuous joint endpoint
prices, record laws, and rational intervals of bounded length. The
near minimizers must have a fixed margin inside the constraint ball.
No action cutoff is needed at this step.

### Finite averaging

The argument uses a deterministic grid of perturbations. At a given
realization the parameters with slope spread at least $\kappa$ form
a descending chain of slope intervals. If the spacing is at least
$4\tau/\kappa$, each occupied parameter consumes at least
$\kappa/2$ of the total slope range. Theorem `slope_count` proves
this by induction on the ordered set of occupied parameters.

Integrating the sum of the finitely many indicators gives
`perturbation_bound`. For slopes bounded in absolute value by $R$
and available perturbation length $d$, the probability of a spread is
at most $32R\tau/(d\kappa^2)$ when $8\tau\le d\kappa$.
Only the bad events must be measurable. Neither a maximizing pair nor
a jointly measurable choice in the perturbation parameter is used.

### The two slabs

A shift with one change of velocity acts by independent affine
transformations on the two slabs. Theorem `cutAction_shift` computes
the exact change of the joint action budget. The perturbation argument
allows a common quadratic upper tangent for the shifted objective.
The measurable event `cutSpread` uses rational thresholds for both
the objective and the observed slope. Candidate paths lie in a
countable union of compact windows. The comparison with the original
one-field event costs a factor two in slack.

### Normalized triangular translations

For a mesh point $u\in[a,b]$ and a unit vector $e$, choose the two
velocities

$$
\frac{b-u}{b-a}e,\qquad \frac{a-u}{b-a}e.
$$

The resulting tent vanishes at both endpoints. Its slope observable
is exactly the projection of the chord displacement onto $e$. Both
velocities are bounded by one even when the mesh point is close to an
endpoint. Thus the same slack works on any mesh of a given cardinality.
The remaining stability argument extends the estimate off the mesh and
uses the exclusion of affine coincidences on disjoint windows.
