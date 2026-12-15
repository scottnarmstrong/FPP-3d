# Second and fourth moments of the nonlinear price increment

The theorem `subpower_column_moments` includes the heat bounds
and proves
$$
  \sum \mathbf E\langle N^2\rangle\le CP,
  \qquad \sum \mathbf E\langle N^4\rangle\le CP
$$
uniformly for the integer age pairs between one and four.
Here $P$ is the product of the number of crossing planes and the
number of exposure levels and the brackets integrate fresh Gaussian
innovations at the selected crossing. The sum includes all rows
through the terminal row. These estimates give the second moment
bound in the remainder proposition of Prism and the fourth moment
bound needed for the Taylor error.

The fresh projection onto the active strip has zero mean.
Consequently the remainder has the same small mean as the original
price change, bounded by a constant times the ratio of row size to
the price parameter. The sum of those ratios is geometric. Adding
the squared means to the variance bound proves the first estimate.

For any Lipschitz observable $F$ of a standard Gaussian vector, with
squared Lipschitz bound $L$ and squared mean at most $M$, applying
the Gaussian variance estimate first to $F$ and then to $F^2$ gives
$$
 \mathbf E F^4\le (5(\pi/2)^2L+M)\mathbf E F^2 .
$$
The theorem `normalVector_fourth` obtains this inequality without a
pointwise bound on $F$. It gives the second estimate after summing.

`columnCoefficient` and `columnLinear` denote the first moment
vector on the active strip and the corresponding linear form.
`columnLinear_orthogonal` gives exact fresh orthogonality with the
remainder. The mixed tail estimate and the change of law of the
bounded test still require further work.
