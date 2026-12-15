# Regional versions of passage times

A point $z$ is relevant to a pair of endpoints $u,v$ if
$T(u,z)+T(z,v)\le T(u,v)+1$. Suppose the closed unit ball centered
at every such point lies in a fixed noise region $S$.

Theorem `regional_passage_proxy` constructs a random variable
measurable from the white noise in $S$ which then agrees exactly
with $T(u,v)$. The proof pools countably many near-minimizing paths
at accuracies $1/(k+1)$. Retain only the paths whose unit neighborhoods
lie in $S$ and take the infimum of their costs. Each retained cost
depends only on the indicated noise. On the stated event, cutting a
near minimizer at any visited point shows that it survives the
restriction. Arbitrarily accurate comparison proves equality.

The construction needs no measurability of the clearance event.
