# Connecting one point to a box at the record scale

For $16\le t\le L$ let $B$ be a rectangular box centered at
$x+te$, with diameter at most $t/8$ and within $w$ of the line
through $x$ in the unit direction $e$. Write $Q(t)=At^\chi$ and
suppose $w^2\le\Lambda t Q(t)$.

[`canonical_tree`](../FPP3/Braids/CanonicalTree.lean) gives one
nonnegative random variable $U$ such that
$$
T(x,z)-\langle z-x,e\rangle\le U\quad(z\in B),
\qquad
\mathbb E\exp(U/(CQ(t)))\le 2.
$$
This holds on the original configuration law whenever $L$ is a
[first crossing](CriticalRecords.md), $A\ge1$ and
$\chi\ge 3/10$. The domination holds for every configuration.
The cost $C$ depends only on the density upper bound and $\Lambda$.

The proof uses the attached points and the chaining inequality of
[Armstrong–Bou-Rabee](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Paper/Proofs/Profiles)
through the imported lemmas `attached_step`, `dyadicTree_chain` and
`isOs_generation`. The bound for each generation has scale
$C(j+1)2^{-j\rho}Q(t)$ for any fixed $0<\rho\le\chi$. The
new summation takes $\rho=3/10$ for the records. The one-variable
bound at arbitrary chords follows by isotropy.
