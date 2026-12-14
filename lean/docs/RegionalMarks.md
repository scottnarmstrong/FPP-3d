# Regional marks of the actual prefix

The whole path and its record can depend on the noise beyond the observed region. The conditional likelihood of the record only sees the region. Keeping this distinction is needed for the information estimates.

Let $F_i$ be bounded measured terminal marks, $Y$ the record and $\mathcal R$ the observed region. For atom $d$ set

$$
q_d=\mathbb E[1_{Y=d}\mid\mathcal R],\qquad
f_{d,i}=\mathbb E[1_{Y=d}F_i\mid\mathcal R]/q_d.
$$

The zero likelihood convention gives zero. For any finite block $J$ with $\sum_{i\in J}F_i^2\le R$, apply conditional Jensen to the Euclidean vector $1_{Y=d}(F_i)_{i\in J}$. The numerator vector has norm at most $q_d\sqrt R$ almost surely. The same estimate justifies multiplying by the likelihood back on the zero set. The definition `recordMark` uses one common exceptional set over all coordinate subsets and resets the whole vector there. Thus the same regional version preserves every block bound at every input.

The observed path mark is `recordBridgeMark`. It averages $f_d$ against the likelihood in fresh innovations at state $w$. Theorem `prefixMark_block` bounds its squared norm on every tested block by the strip energy. This uses the deterministic prefix estimate and applies without choosing a measurable field of exact minimizers.

Write $X$ for the original noise, $w$ for its Gaussian observation, $x$ for the complementary innovation, and $y$ for independent auxiliary data. The transformation from $(X,\text{auxiliary Gaussian},y)$ to $((w,y),x)$ preserves the product law, before selecting a record. On applying the inverse transformation write $X=T(w,x)$. For measured regional tests, `selected_lifted_integral` gives

$$
\mathbb E\,H_Y(w,y,x)=\sum_d \mathbb E\,[q_d(T(w,x))H_d(w,y,x)].
$$

For a test independent of the complementary innovation, `selected_bridge_pairing` proves

$$
\mathbb E\,[F_i(X)G_Y(w,y)]
=\sum_d \mathbb E\,[m_d(w) W_{d,i}(w)G_d(w,y)],
$$

where $m_d(w)=\mathbb E_x q_d(T(w,x))$ and $W_d$ is the observed mark. The auxiliary coordinate can carry an earlier observation. The bridge pairing uses the original path throughout, including when a displacement has been chosen from both observation levels.
