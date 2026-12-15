# Deterministic control of paths with bounded actions

The dyadic estimate first yields a coarse linear envelope on each unit interval. The joining argument extends it to all rational subintervals of any fixed time window. For a lower bound at a split, test the two kinetic costs at slopes differing by twice the envelope coefficient. This absorbs the linear error at the intermediate point. A straight chord gives the matching upper estimate.

The same dual inequality bounds every position of a path from its starting radius and action budget. Applying the budget to three consecutive pieces gives a square-root modulus on the entire path. This allows a countable exhaustion by compact path windows, even when the path is defined on a subset of rational times.

The modules from `WindowLowering` to `PathSplice` use the exhaustion to construct measurable confined crossings, transfer witnesses under exterior agreement, and concatenate actions by shifting the two budget functions to agree at their common endpoint. In `confinedCrossing_lowering` the local coupling, the Markov kernel and the conditional density inequality all refer to the same event.
