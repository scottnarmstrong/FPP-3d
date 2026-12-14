# Entropy cost of a measured displacement

Under the fresh law at hidden variance $s=\alpha 2^{-k}$, fix a record atom, the observed state and any independent auxiliary data. Let $q$ be its terminal likelihood, $D_\ell$ its entropy after the observation at stage $\ell$, and $F$ the price divided by $\sqrt{us}$ as in [Displacement decay](DisplacementDecay.md). Write $\Delta_v F(x)=F(x+v)-F(x)$.

The theorem `displacement_gap` proves

$$
\left|\mathbb E(q\Delta_v F)-\mathbb E q\,\mathbb E\Delta_v F\right|
\le \frac{D_0+\sum_{\ell\ge0}(15/16)^\ell D_{\ell+1}}{\theta}
   + C\theta\,|v|^2\mathbb E q.
$$

Here $|v|\le1$, the displacement is supported in the tested region, and $\theta>0$ is any sufficiently small fixed tilt. The first stage uses a bounded test. The later stages use the variance estimate for projection increments. The final unobserved error tends to zero by the same variance estimate.

In `windowPrice_displacement_gap` the theorem applies to actual cone prices. The observed data and auxiliary variables can select both the whole profile and the displacement measurably. The theorem `integrated_displacement` integrates the absolute value of each conditional discrepancy in this setting, including the zero likelihood case.

The series of entropy terms is `weightedExposure`. For each stage the age rectangle bounds the sum over records and array entries by $16(m+\ell+1)^2$ times the record information. The weighted series is integrable, the weights sum against these quadratics, and `weighted_rectangle` bounds its total cost by $2240000(m+1)^2$ times the record information. The numerical factor was chosen for convenience. For the actual record experiment, `weighted_trip_rectangle` also sums over planes, replacing the information per plane by $12+1600\log B$ on average.

The remaining comparison with the path gradient needs the measured displacement built from the two conditional slopes, and the contact inequality at the corresponding observed state.
