# Euclidean correction in the directed coordinates

`braidPoint` sends $(t,x)$ to $(tL,Wx)$ in $\mathbb R^3$.
`recordField` is the passage time with axial displacement subtracted,
divided by $Q$, on the canonical white-noise configuration.
`recordMetricError` subtracts the full Euclidean distance before dividing
by $Q$. `fieldCorrection` subtracts the kinetic cost from the directed field.

Write $E=(\operatorname{dist}-sL)/Q$ for the scaled distance excess,
$s=u-t>0$, and $K=\|x-y\|^2/(2s)$.
The identity $W^2=LQ$ gives the exact equation

$$
K-E=\frac{Q}{L}\frac{E^2}{2s}.
$$

Thus $0\le E\le K$. If $\|x\|,\|y\|\le B$ and $s\ge\delta>0$,
the error is at most $(Q/L)(2B^2/\delta)^2/(2\delta)$.
`critical_euclidean` and [`critical_correction`](../FPP3/Braids/CriticalEuclidean.lean) give uniform convergence
on every such window, with the latter estimate simultaneous for all
configurations.
