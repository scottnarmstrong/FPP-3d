# A linear projection of the nonlinear price increment

The quantity `profileIncrement` is the difference of the two prices divided by $\sqrt{pr}$ at one fixed coarse observation and crossing record. Theorem `profileIncrement_reference` identifies this observable $M(x)$ with the reference experiment used in the endpoint estimates.

For ages $a\le b$ let $S$ be the strip $[a,b)$. This implementation uses the orthogonal projection

$$
g_i=\mathbf1_{i\in S}\mathbb E_x\,x_iM(x),\qquad A(x)=g\cdot x,\qquad N=M-A .
$$

Thus $\mathbb E AN=0$ exactly. The lower price is independent of the coordinates in $S$, so those coordinates in $g$ come from the upper price alone. This is a different convention from the derivative of the logarithmic prediction in *Prism*. Additivity of the correction across adjacent strips needs a separate estimate under the projection convention.

`profileRemainder_local` and `profileRemainder_age` are deterministic bounds on the sensitivity of $N$. Put $E_0$ equal to the strip energy at unit length. The squared Lipschitz bound in the most recent $4\cdot2^{-m}r$ units, and outside the age window through level $m$, is bounded by

$$
2^{-m}\,32(1+(\pi/2)^2) E_0 .
$$

The result `profileRemainder_transfer` applies the [squared heat-gradient estimate](WindowHeatTransfer.md) at the intermediate residual variance $p2^{-\ell}$. On block $J_m$ the additional entropy charge is bounded by $C 2^{-m}$ times the weighted window information starting at age level $m+\ell$.

On the newly revealed strip the heat gradient of $N$ is the fine gradient of the upper price minus $g$. On the preceding strips it is the difference between the two fine gradients. Theorem `heatEnergy_proxy` compares the squared norm of this vector with three squared slope errors and the increment of a mark. Identifying the comparison vectors with conditional prefix gradients and summing the resulting charges are separate steps.
