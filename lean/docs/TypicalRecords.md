# Typical crossing records and their information cost

[Typical](../FPP3/Prism/Typical.lean),
[TripInformation](../FPP3/Prism/TripInformation.lean) and
[SubpowerRecords](../FPP3/Prism/SubpowerRecords.lean) combine
[overlap](Overlap.md), [rotation](Rotation.md) and
[arrival prices](Arrival.md) in the three-dimensional isotropic
convolution model. The source is the typical-record lemma of
[Prism](../../papers/prism-v1/prism.tex), lines 233–275.

## Finite-scale result

Let $T$ denote passage time from the origin to $ne_1$.
For a model-dependent $B_0$, take

$$
B\ge\max\{B_0,1+\log(2+n),\sqrt{\operatorname{Var}T}\},
\qquad B^{800}\le n.
$$

Select a path measurably from a countable family, to within
$0\le\varepsilon\le1/n$ of optimality. Use the first crossing of
each integer depth $i\in[n/3,n/2]$. Record its two transverse
coordinates and its arrival price rounded down to any mesh
$B^{-100}\le u\le1$. [RecordAlphabet](../FPP3/Prism/RecordAlphabet.lean)
proves that the box of indices of half-width $\lceil n^2\rceil$
does not clip actual records at sufficiently large $B$, and the
ambient alphabet has at most $n^9$ symbols.

There are measurable events $E_i$ with average failure probability
at most $B^{-60}$. On $E_i$ the record belongs to a prescribed list
of at most $nB^{800}$ symbols and the path satisfies the direction
estimate starting at length $B^4$. For each label, the conditional
probability of that position together with $E_i$ is at most
$B^{80}/n$ almost surely. This holds for both half-space
observations through twelve units past the plane.

The average information in the past observation about the entire
record is at most $12+1600\log B$. It includes the arrival price.

## Two cutoffs

[RecordPlanes](../FPP3/Prism/RecordPlanes.lean) keeps separate
deviations $U=B^{40}$ for rotation and $D=B^{400}$ for the price
interval. The first determines how many positions have to be
considered. The second pays for the union over these positions.
The resulting position and price lists have at most $nB^{250}$
and $B^{510}$ entries respectively.
[RecordError](../FPP3/Prism/RecordError.lean) combines the resulting
losses with the averaged conditional collision energies and the
failure probability of the direction estimate. The powers are
chosen for convenience.

## The contradiction sequence

[continuum_subpower_records](../FPP3/Prism/SubpowerRecords.lean)
starts from the negation of the claimed uniform positive lower
exponent on an arbitrary white-noise probability space. It passes
to canonical configurations and produces lengths tending to
infinity with

$$
K=\lfloor\log_2 n\rfloor,\quad
B=(2+\sqrt{\operatorname{Var}T})\log n,\quad
\frac{\log B}{K}\longrightarrow0.
$$

With the paper's mesh $(\log n)^{-100}$ and measurable paths
within $1/n$ of optimality, the average record information divided
by $K$ tends to zero. This supplies the information estimate for
the next steps of Prism. Obtaining the lower exponent requires the
remaining argument excluding this sequence. The upper exponent
is a separate obligation.
