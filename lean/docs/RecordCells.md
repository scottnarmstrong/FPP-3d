# One-third scale for the short-step corrections

`cell_correction` proves the following bound along critical records.
There is one $C>0$ valid for every fixed $0<s\le1$ and every fixed
bounded spatial window. For all sufficiently late records, take any
times at separation between $s$ and $2s$ and any two centers in the window.
The absolute kinetic correction is bounded simultaneously over the two
balls of radius $s^{2/3}$ by a nonnegative random variable on exponential
scale $Cs^{1/3}$.
The threshold for the record index may depend on $s$ and the window.

The critical indices approach one-third from below. Their width factors
are at least $s^{2/3}$, and for fixed $s$ their cost factors at $3s$ are
eventually at most $2(3s)^{1/3}$. Embedding the two balls into transverse
rectangles and using the extended profile out to six record lengths gives
`record_cells` for the centered metric error. The uniform kinetic
approximation supplies the deterministic error absorbed in
`cell_correction`.

These estimates apply to the rescaled critical sequence obtained under
failure of a strict subcritical upper estimate. The strict exponent still
requires a contradiction from that sequence.
