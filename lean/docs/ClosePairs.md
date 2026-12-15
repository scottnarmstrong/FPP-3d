# Affine coincidences in record units

Theorem `affine_match_tail` proves the affine approximation estimate
in the stability section of *Braids*, on each fixed interval with
rational endpoints. Fix a positive record exponent at most $1/3$
and bounds on the positions and actions. For every $M\ge 0$, uniformly
over the corresponding record laws, each of the following events
has outer probability at most $\delta^M$ for sufficiently small
$\delta>0$.

* Two independent fields admit a path apiece whose difference is
  within $\delta$ of an affine function.
* One field admits two such paths with disjoint closed graphs.

Here distance to affine functions is an infimum in the uniform
norm. The definition `AffineClose` allows a witness at every strictly
larger tolerance. It requires no choice of minimizer. The paths in
these events are indexed by rational times. Their closed graphs
represent continuous paths whenever the actions are finite on a
regular field.

### Smaller units

For a smaller time unit $u$, write $t=u^{-1/3}$. The cost and space
units $Q,W$ satisfy $Q\ge c t^{-2}$ and $W\ge\sqrt c\,t^{-3}$.
For an interval of length $s$, the uniform grid has $N$ blocks with

$$
\frac{s t^3}{4}\le N\le s t^3,
\qquad NQ\ge\frac{sc}{4}t.
$$

The estimate `uniform_pair_comparison` can therefore absorb a fixed
initial budget. The price discount in the original units grows at
least linearly in $t$, and exponential cell moments control this
error. The number of initial cubes and the resolution required for
the price modulus grow at most polynomially. All three terms are
absorbed by `pairError_decay`. The time unit need not be prescribed.
For every $x\ge1$, `indexed_record` supplies one with $x\le t\le D x^{3\gamma}$.
This gives a deterministic polynomial resolution in $x$ and yields
`closePair_tail`.

### Removing a fixed affine function

The kinetic change along a translated path with added velocity $q$
is the increment of

$$
\langle w_i,q\rangle + i\lVert q\rVert^2/2.
$$

The proof `affine_action` adds this potential to a budget at every
rational time. Invariance of the second field then bounds a fixed
affine match by a close pair with enlarged deterministic bounds.
For disjoint graphs, `RecordLaw.matched` applies the disjoint
occurrence comparison before translating the second field.

Finally, two finite nets cover the endpoints of the affine function.
Interpolation controls the whole interval. The bound at exponent
$M+9$ absorbs the net of size $O(\delta^{-8})$ and the fixed dilation
of the tolerance. The corollary `affine_windows` gives a simultaneous
exclusion for every interval in a prescribed finite list. Stability
under endpoint prices still needs the triangular perturbation argument.
