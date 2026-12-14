# Comparing conditional slopes

The model-dependent constants $E,K$ are the strip energy at unit length and the normalized midpoint coefficient. Fix $s=\alpha 2^{-k}$ and a coordinate block $B$ of the recent cells. On each record atom condition on the observed state and the independent auxiliary data. Let $F$ be the normalized price profile, $g_i=\mathbb E_x F(x)x_i$ under a fresh standard normal innovation, and $W$ the [observed mark](RegionalMarks.md) of a terminal vector $U$. Suppose $\sum_{i\in B}U_i^2\le4E$. Write $m$ for the mass of the atom given the state.

The displacement $v=\varepsilon 1_B(g-W)$ has norm at most one for sufficiently small fixed $\varepsilon$. In `slope_test` we use the fresh linear approximation and the [displacement entropy estimate](DisplacementGap.md). Together they give

$$
\frac{\varepsilon}{2}m\sum_{i\in B}(g_i-W_i)^2
 + m W\cdot v
\le \mathbb E_x q(x)\big(\Delta_v F(x)-K|v|^2\big)
   + D/\theta,
$$

where $q$ is the atom likelihood at the terminal input and $D$ is the weighted entropy series. The term $K|v|^2$ is included for the later one-sided contact bound. The common choices of $\varepsilon$ and $\theta$ depend only on $E,K$.

Theorem `slope_comparison` averages over states, auxiliary data and records. Since the displacement is measurable from observed data and the record, the term $mW\cdot v$ integrates to the actual terminal mark paired with the displacement. Thus the remaining charge, in addition to the entropy, is the actual expectation

$$
\mathbb E\big[\Delta_v F(x)-U\cdot v-K|v|^2\big].
$$

This comparison holds with measurable families of profiles satisfying the deterministic bounds in `DisplacementProfile`. To use it for the cone, one must identify the translated price with a cut prediction in the original coordinates and bound the displayed charge by contact.
