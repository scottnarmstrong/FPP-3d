# Continuity of the spatial covariance

The free-endpoint field is stationary, almost surely continuous and
square integrable. Theorem `unitFlat_L2_continuous` proves that
$x\mapsto V(x)$ is continuous in $L^2$. The common marginal law
gives uniform integrability of the squares. Along any converging
deterministic sequence of spatial points, sample continuity and
Vitali's theorem then give mean-square convergence.

In `flatCovariance_continuous` the real covariance is the $L^2$
inner product minus the product of the means. Thus

$$
x\longmapsto\operatorname{Cov}(V(0),V(x))
$$

is continuous everywhere. Its value at the origin is strictly positive
by [nondegeneracy of the actual profile](FlatPositive.md).
