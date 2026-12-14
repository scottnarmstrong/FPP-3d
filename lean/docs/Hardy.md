# Summing the drift against a physical mark

The dyadic experiment in [DiscreteDrift.md](DiscreteDrift.md) gives a short way to control the signed pairing in *Prism*. Work at one record atom, coordinate and physical age scale. Take any bounded terminal observable $F$, with conditional mean $W$, and put $p_k=\alpha 2^{-k}$ for $0<\alpha\le1$. Write

$$
a_k=E m_{p_k} V_{p_k}^2,\qquad
b_k=E m_{p_k} W_{p_k}^2,\qquad
c_k=E m_{p_k} V_{p_k}W_{p_k}.
$$

The quadratic form $a_k u^2+2c_k uv+b_k v^2$ is nonnegative and increases with $k$ because both conditional means have the weighted martingale property. Apply this to the difference of consecutive forms with $u=\sqrt{p_{k+1}}$ and $v=\pm t$. Discard the term $-p_{k+1}a_k$ and use $\sqrt{p_{k+1}}\le(3/4)\sqrt{p_k}$. For $t\ge0$ this gives

$$
x_{k+1}\le \tfrac34 x_k+p_{k+1}a_{k+1}+t^2(b_{k+1}-b_k),
\qquad x_k=2t\sqrt{p_k}|c_k|.
$$

The initial form gives $x_0\le p_0a_0+t^2 b_0$. Summation costs at most $4\sum_k p_k a_k+4t^2 E q F^2$. The absolute value comes after expectation, which allows arbitrary subsets of times for each coordinate.

The theorem `physical_hardy` handles a finite family of physical blocks $J_v$ with overlap at most $D$, marks depending on the record and block with $\sum_{i\in J_v} F_i^2\le M_v$, and an arbitrary subset of times for each pair $(v,i)$. The preceding inequality, the drift energy estimate and optimization in $t$ give

$$
\sum_{v,z,i,k}\sqrt{p_k}\,|c_{v,z,i,k}|
\le 8\sqrt{D\,I\sum_v M_v}.
$$

Here $z$ runs over record symbols and $I$ is the measured information of the full record. Every mark is fixed while $k$ varies. This is the reason for grouping by physical age.

There is also a variance bound for replacing a mark by its updated conditional mean. The theorem `markIncrement_eq` identifies the mean square increment across $k$ to $k+d$ as $b_{k+d}-b_k$, with the finer mass in the expectation. Summing over $k$, the cost is at most $d E q F^2$. The vector version `sampled_record_variation` sums this over all labels and coordinates.

These estimates concern discrete Gaussian observations. The replacement of the actual price increment by the paired linear mark, and the control of its error, remain separate steps.
