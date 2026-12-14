# Restricted arrival and continuation

[Cone](../FPP3/Prism/Cone.lean) and
[ConePrice](../FPP3/Prism/ConePrice.lean) define the path class and
price in [Prism](../../papers/prism-v1/prism.tex), lines 289–311.
The comparison results below address the deterministic part of lines
365–400.

## Path class

For a target $y$ at depth $d$, every path point $x$ must satisfy

$$
x_1\le d+4,\qquad
\text{remaining arclength}\le L(d-x_1+2W).
$$

The buffer $W$ can be enlarged beyond the alignment threshold. With
longitudinal progress rate $c$ we take $L=5+1/c$.
[Remaining](../FPP3/Prism/Remaining.lean) tracks arclength under
restriction and concatenation. The predicate for an intermediate
arc includes the length of the piece still to be appended.

[ConeSegment](../FPP3/Prism/ConeSegment.lean) shows that the
endpoint allowances suffice on a chord.
[ConeRepair](../FPP3/Prism/ConeRepair.lean) replaces a middle arc
by its chord, preserving all constraints. Hence on a path within
one of optimality, each subarc of length $\ell$ and endpoint
distance $r$ satisfies $a\ell\le br+1$. In particular its total
length inside a ball of radius $R$ is at most $(2bR+1)/a$.
The portion above depth $d-u$ has length at most $L(u+2W)$ on
every admissible path.

## Measurability

[ConeFamily](../FPP3/Prism/ConeFamily.lean) constructs a single
countable family of admissible curves with those local length
bounds. Whenever the path class is nonempty, its price is the
infimum over that family simultaneously for all continuous
densities in $[a,b]$. The proof uses separability of restricted
densities together with their prices. No attainment assertion is
needed. [ConeObservation](../FPP3/Prism/ConeObservation.lean)
proves measurability with respect to the white noise in a finite
ball through depth $d+5$.

## Rounding and comparison

At a first visit with the alignment property,
[Decoded](../FPP3/Prism/Decoded.lean) proves that the difference
between the restricted price of the rounded position and the rounded
arrival is at most $\varepsilon+(2b+1)u$ in absolute value, for
mesh $u\le1$ and path tolerance $\varepsilon$.

[ConeContinue](../FPP3/Prism/ConeContinue.lean) and
[ConeCompare](../FPP3/Prism/ConeCompare.lean) extend any competitor
at the earlier level by the actual arc between two visits, with
two short connectors. [FreshCompare](../FPP3/Prism/FreshCompare.lean)
allows different fresh densities on the two sides. If the respective
one-sided discrepancies are at most $\delta$ in a strip of depth
$v$ at the cut and nonpositive beyond it, the later residual exceeds
the earlier one by at most the cost change on the intervening arc plus

$$
\varepsilon+(4b+2)u+\delta\big[L(v+2W)+\max\{W,v/c\}\big].
$$

[FreshResidual](../FPP3/Prism/FreshResidual.lean) attaches the actual
suffix to a fresh arrival. If the error there is at most $Q/20$,
[Saturation](../FPP3/Prism/Saturation.lean) bounds the probability
of a fresh residual below $-Q/4$ by
$200\operatorname{Var}(T)/Q^2$ plus the probability of failure of
the alignment and discrepancy assumptions. It allows arbitrary
couplings of the two white noises. Applying this bound to the
specific Gaussian observations still requires constructing that
coupling and estimating its discrepancy.
