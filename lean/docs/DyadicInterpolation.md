# Interpolating the rational limit from consecutive dyadic steps

A union bound over dyadic time steps and spatial nets gives a simultaneous bound on corrections over all positions within radius two to the power m. At generation n the correction bound has a factor linear in m, n and the tail parameter, times the generation length raised to the given exponent. The exceptional probability is bounded by 5000 times the negative exponential of the tail parameter.

For a short dyadic interval inside the unit window, `DyadicSubadditivity` removes at most two outer steps at each generation. Applying this bound along the straight chord controls the upper correction. For a lower bound, use a minimizing trajectory. Along it the kinetic cost minus the field cost is subadditive. First apply the bound using a spatial window large enough to contain the minimizing trajectory at all nodes on the finite dyadic grid.

If that window required r further doublings, then some intermediate position realizes the need for the final doubling. The kinetic triangle comparison at this position bounds a quadratic function of r by the error budget in the enlarged window. Since the budget is linear in r, this cost can be absorbed while preserving linear dependence on the original radius index and the tail parameter. Theorem `FPP3.dyadic_interpolation_tail` gives the resulting uniform bound.
