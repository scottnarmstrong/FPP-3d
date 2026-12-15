# Positive fluctuation exponent

[`FPP3.continuum_fluctuation_lower`](../FPP3/Prism/ContinuumLower.lean)
proves the lower half of the frozen target. In three dimensions
take the smooth, radial, nonnegative compactly supported kernel and
the bounded, strictly monotone positive response with the derivative
and ellipticity bounds of that target. For every probability space
carrying the specified white noise, there are $\varepsilon>0$ and
$N\ge 1$ such that
$$
n^{\varepsilon}\le
\sqrt{\operatorname{Var} T(0,ne)}
$$
for **every real** $n\ge N$ and **every unit** $e$. The proof uses
the passage time from the pinned FPP-variance definitions.

## Closing the argument

Failure of this estimate would give a sequence of radii tending to
infinity and a family of selected records. Their information per
scale tends to zero. The [Taylor reduction](ColumnTaylor.md) gives
a fixed $c>0$ such that the signed sum of the linear innovation terms
is at least $c$ times the number of plane and exposure pairs. This
holds for all sufficiently large $T$ in the cosine test and then all
sufficiently large indices on the sequence.

The [one-entry estimate](ProfileLinearTerm.md) gives the opposite
bound. Divide by the number of pairs. For each of the three columns

- the summed exposure cost is at most 14, by the exponential spacing
  of the observations and the bound on the number of rows,
- the summed prefix energy is at most 2560 once the information per
  scale is at most one, by [physical drift](PhysicalDrift.md), and
- the summed fresh square is bounded by the
  [second moment estimate](SubpowerMoments.md).

Thus the normalized sum of absolute values is bounded by $C/T^2$
eventually in the same order of limits. Choosing the bound $c/4$ in
each column makes the signed sum at most $c/2$ after normalization.
The positive volume of the array gives a contradiction.

## Combined bound

[`FPP3.continuum_subdiffusive_interval`](../FPP3/SubdiffusiveInterval.lean)
combines the lower estimate with the earlier Armstrong–Bou-Rabee
upper estimate. With a common positive exponent and threshold it
gives
$$
n^{\varepsilon}\le\sqrt{\operatorname{Var} T(0,ne)}
\le n^{1/2-\varepsilon}.
$$
The strict upper exponent below one third remains a separate proof
obligation. The frozen theorem is still unproved.
