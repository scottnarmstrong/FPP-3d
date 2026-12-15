# Observations from disjoint parts of the noise

For a fixed rational site, `tubeObservation` replaces its translated
passage cost by the [regional price](RegionalProxy.md), with exactly
the same centering and scaling. For each tube these observations
form a single measurable random element indexed by all rational sites.

Theorem `tube_observation_tail` bounds the probability that a fixed
observation differs from the original one by $2\exp(-H^2/C)$.
Here $H$ is the scaled radius and $C$ may depend on the site.
The estimate is uniform over the spatial translation by the
[translated tube estimate](ShiftedTube.md). It requires no union
bound over the uncountable set of spatial endpoints.
