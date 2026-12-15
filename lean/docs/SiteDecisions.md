# Conditional matching at the occupied sites

The argument now passes from a single exchange of profiles to a family of trials for each signed site observable. The fixed sites are those used in `meshSigned_sum`. All scales, normalizations and kernels in the construction come from the limiting field.

For a signed observable $f$ with mass $g$ and an error $e$, `WeightedTrial` gives two integral comparisons for the conditional swap and copy weights $P,Q$. If $0\le w\le c$ is measurable and unchanged whenever the specified earlier weights agree, then

$$
\left|\int fwP\right|\le ce,
\qquad
\int gwQ\le \int gwP+ce.
$$

The first estimate uses sign reversal for the swap. The second uses preservation of the mass in a direct match. The profile windows can fail on the original exceptional set. Only the failure of the optimizer and endpoint bounds on the second field costs the full uniform ceiling times a probability. `DecisionPlan.occupied` keeps these two charges separate.

For the supply of trials, a shell estimate controls the failure probability of the own-shell test under all candidate renewals. A conditional alarm with a high failure probability is itself a shell observation up to null sets. The union over the finitely many candidate bands is taken before the shell frequency estimate. Increasing the original shell threshold keeps the first set of frequency bounds valid.

The comparison time is a deterministic dyadic cut just before the site. Its distance from the site is small enough in both the matching and the original shell estimates. `DecisionSpacing.trial` shows that any function of sufficiently earlier trial weights can serve as $w$. The number of rows to omit depends only on the fixed parameters. The rows with insufficient time before the site are discarded deterministically. Every stable matching row survives this restriction.

On the remaining active mass, `DecisionPlan.dense` gives at least $Kn/2$ rows with a copy weight at least $(p_0/2)^2$ for some band in that row. Here $K$ is the coarse row density. `DecisionPlan.mesh` sums the error bounds and gives `MeshTrials` for the whole mesh, with the original occupied loss plus six units of the small error budget. The remaining step is to iterate the weighted comparisons and convert this density into cancellation.
