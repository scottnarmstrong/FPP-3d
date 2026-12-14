# Fresh variance of a displacement test

Fix a physical block at level $m$ and put $u=2^{-m}r$. Divide the price by $\sqrt{us}$, and write $F$ for the resulting function of the standard terminal innovations. The displacements below are also in standard coordinates.

The proposition `DisplacementProfile` records the deterministic bounds needed for a single price. They are proved for the actual cone price in `windowPrice_profile`. Write $E$ for the strip energy at length one. The global squared Lipschitz bound is $4E2^m$. Holding the older cells fixed gives the smaller bound $4E$ and midpoint coefficient $K$ on the tested block. Indeed $s\le1\le u$ and $\sqrt{us}\le Q$, so the normalized coefficient is at most the path curvature plus $4E$.

Let $V_\ell$ be the fresh variance left after the observations through age level $m+\ell$, with remaining variance fraction $2^{-m-\ell-1}$. Every translate of $F$ satisfies $V_\ell\le6(\pi/2)^2 E\,2^{-\ell}$. Put $\lambda=15/16$ and $\tau=\lambda^{2\ell}$. Thus $\sqrt{V_\ell}\le C\tau^2$.

For a displacement $v$ of norm $d$, consider the mean absolute deviation of $\Delta_v F$ from its fresh projection. If $d\ge\tau$, the value bound immediately gives $C\tau^2\le C d\tau$. If $0<d<\tau$, write $v=\alpha w$ with $|w|=\tau$. Use the [finite-slope comparison](FiniteSlope.md) to replace $\Delta_v F$ by $\alpha\Delta_w F$. The replacement costs $C\alpha\tau^2$ in mean absolute value, including after projection. The new test costs at most $C\alpha\tau^2$ by the value estimate. Both cases give $Cd\tau$. The displacement and its projection are bounded by $C d$, so the variance is at most $C d^2 \lambda^{2\ell}$.

The zero displacement is included. This proves the fresh decay estimate in `windowPrice_dyadic_decay`, with geometric ratio $(15/16)^2$ in place of the particular ratio $2^{-1/4}$ in *Prism*. Either choice leaves the required summable weights.

In `displacement_chain`, the Gibbs test parameter is $\theta/\lambda^\ell$ for a fixed sufficiently small $\theta>0$. The variance costs sum to at most $32\theta C d^2$ times the mass of the record atom. This is a finite-stage result with an explicit last projection error.
