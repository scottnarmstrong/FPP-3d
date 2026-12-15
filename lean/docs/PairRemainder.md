# Quadratic coefficients on an innovation strip

The linear obstruction needs derivatives of the first Gaussian
coefficients as the observed state varies. A shift in one observation
direction can be transferred to a translation of the fresh Gaussian
vector. Differentiating the first coefficient in direction $i$ gives
$$
D_i g_j
=\mathbb E[(\zeta_i\zeta_j-\delta_{ij})H(\zeta)].
$$

Here the direction has been scaled so that the fresh coordinate
moves at unit speed. Differentiation of this second coefficient
gives a symmetric third coefficient. The argument differentiates
the translated Gaussian integrals. It requires no smoothness of the
price as a function of its endpoint.

The first variation of a quadratic monomial gives the Wick pairing
formula. Squaring the difference between a test and its quadratic
projection then gives the dimension-free estimate
$$
\sum_{i,j}\left|\mathbb E[(\zeta_i\zeta_j-\delta_{ij})F]\right|^2
\le 2\mathbb E F^2.
$$

The earlier price is independent of every fresh coordinate on the
strip. It contributes zero to these coefficients, as does every
linear form. With $N$ the remainder after subtracting the earlier
price and the linear projection, `normalSecond_remainder_energy`
therefore gives
$$
\sum_{i,j\in S}|D_i g_j|^2\le 2\mathbb E N^2.
$$

The weighted divergence estimate and the integration by parts in
the observed state remain to be proved.
