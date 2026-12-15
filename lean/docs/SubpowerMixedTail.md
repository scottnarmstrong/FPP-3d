# Uniform integrability in the linear direction

Theorem `subpower_mixed_tail` proves (NUI) of Prism for the selected
price remainders with orthogonal linear term $A$. For every
$\varepsilon>0$, for all sufficiently large $T$ and subsequently
all sufficiently large terms of the sequence, it gives
$$
   \sum \mathbf E\langle N^2\min(1,A^2/T^2)\rangle
       \le \varepsilon P
$$
for all integer age pairs between one and four. Here $P$ denotes the
number of crossing planes times the number of exposure levels. There
is one threshold for $T$ for all these pairs.

The proof first derives a Gaussian integration by parts formula
from the exact squared error in linearizing the Gaussian likelihood.
For a fixed direction $v$ and a Lipschitz function $G$ with a bounded
measurable directional derivative it gives
$$
 \int (v\cdot z)^2 G(z)^2\,d\gamma(z)
 \le 2 |v|^2\int G^2\,d\gamma + 4\int (\partial_vG)^2\,d\gamma .
$$
The theorem `normalLinear_weighted_square` justifies differentiation
under the integral using an integrable envelope for the derivative
of $(v\cdot z)G(z)^2$ under small translations.

Apply the formula to the heat average of $N$ at remaining variance
fraction $2^{-d}$. In the fresh realization, the original Gaussian
vector is a linear combination of the observed Gaussian vector
and an independent Gaussian vector. The first term uses the
directional estimate. The second uses independence. The loss from
smoothing is controlled by the heat tail bound already proved in
`subpower_column_heat`. After division by $P$, the total cost is
bounded by
$$
 C(8/11)^d + C T^{-2}(1+(16/11)^d).
$$
Choose $d$ first and then $T$. Together with
`subpower_column_moments`, this establishes the three remainder
estimates in the continuum model. The subsequent comparison of
the actual and fresh laws of the cosine remains open in Lean.
