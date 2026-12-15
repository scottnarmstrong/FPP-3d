# Summing the drift against one path mark per physical scale

For $r=r_{jk}$ and $h=\beta r$, $1\le\beta\le4$, partition the newly revealed cells $[-10,h)$ by age. Use $[r,h)$ first, then $[r/2,r)$, $[r/4,r/2)$ and so on. The last interval continues down to $-10$. Its index is $m_*=\lfloor K/16\rfloor$. Theorem `profileRate_partition` gives the exact sum of the [signed price derivative](ProfileCorrelation.md) over these intervals.

Put $R=r/2^m$. On an interval $V$ take the actual prefix gradient divided by $\sqrt R$, with value zero outside the good event of that plane. Denote by $W_i$ its conditional mark at the observed state and selected record. Let $g_i$ be the [fine price coefficient](FineGradient.md) divided by $\sqrt{Rs}$. The drift $V_{s,i}$ has conditional mass $m_s$.

For $0<\tau<1$ and every $\eta>0$, `priceDriftBlock_le` gives the interval contribution to $-4\tau^3 C'(1-\tau^4)$ bounded by

$$
4\sqrt{R/r}\left(P+\frac{D}{\eta}+\eta\tau^2 E\right),
$$

where

$$
\begin{aligned}
 P&=\sum_d\sum_{i\in V}\sqrt s\,|\mathbb E[m_s V_{s,i}W_i]|,\\
 D&=s\sum_d\sum_{i\in V}\mathbb E[m_s V_{s,i}^2],\\
 E&=\sum_d\sum_{i\in V}\mathbb E[m_s(g_i-W_i)^2].
\end{aligned}
$$

The estimate follows by subtracting $W_i$ and applying Young's inequality to the error. The pairing with $W_i$ retains its sign inside each expectation.

## Why observation scales can be summed

For each fixed $m$, group $(j,k)$ by $v=k-h_0+j$, with $h_0$ the first depth index. Thus $r=2^v$ and $R=2^{v-m}$ on all these pairs. The path mark and interval only depend on $v$. The auxiliary definition `physicalPrefix` replaces $R$ by $\max(W,R)$ with $W$ the backtracking allowance, which permits the use of every physical scale in a finite rectangle. The replacement is an equality on the original array.

Theorem `physical_overlap` bounds the overlap among these intervals by $32(m+1)$, including the final extended interval. The image of each fixed $k$ lies in a rectangle with at most $2(K+1)$ physical indices. Apply the [Hardy inequality](Hardy.md) there to sum the proxy. At each plane write $I$ for its full record information, $E_0$ for the unit strip energy and $\rho\in(0,1]$ for the common variance multiplier in $s=\rho 2^{-k}$.

Theorems `prefixProxy_sum`, `prefixEnergy_sum` and `prefixInformation_sum` give

$$
\sum_{k,j}P\le8\sqrt{32(m+1)I\cdot 2(K+1)\cdot4E_0},
\qquad \sum_{k,j}D\le128(m+1)I.
$$

The [weighted information](DisplacementGap.md) used for the error $E$ has sum at most $2240000(m+1)^2I$. The remaining terms of the fine gradient estimate include the signed regret and the contact and saturation charges.
