# Gaussian divergence in the selected law

Let $Z$ be the standard Gaussian observation vector. Use the scaled
derivatives $D_i=\alpha\partial_i$ and put
$\delta g=\sum_{i\in S}(\alpha Z_i g_i-D_i g_i)$.
Suppose the nonnegative weight $m$ satisfies $D_i m=mV_i$.
No strict positivity of $m$ is needed.

An integration by parts in $i$ and a second one in $j$ cancel
the mixed derivative $D_i D_j g_j$. The resulting exact identity is

$$
\mathbb E[m(\delta g)^2]
=\mathbb E\Big[
(Dm\cdot g)\delta g+\alpha^2m|g|^2+
\sum_{i,j\in S}(D_jm\, g_i +mD_jg_i) D_ig_j\Big].
$$

For $|g|^2\le K$, `weighted_divergence` bounds the left side by
$$
2\alpha^2 K\mathbb E m
+3\mathbb E[m\|Dg\|_{\rm HS}^2]
+2K\mathbb E[m|V|^2].
$$
The proof checks integrability also for the terms with two
unbounded observation coordinates.

`weighted_parts` proves the first-order identity
$\mathbb E[m\,g\cdot DH]=\mathbb E[m(\delta g - V\cdot g)H]$.
For the slope defined by a Gaussian projection, the translated-test
identities of [the preceding step](PairRemainder.md) supply the
commuting derivatives and the bound on the Jacobian term.

Applying these identities to the oscillatory test for the linear
innovation term remains to be done.
