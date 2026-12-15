# Compact spatial windows for short steps

`record_short_failure` proves that short-step kinetic corrections vanish
in probability, uniformly over both spatial endpoints in a fixed bounded
window. Take a duration between $k^{-3}$ and $2k^{-3}$.
For any positive tolerance and error probability the estimate holds for
all sufficiently large $k$, then all sufficiently late records.
It is uniform in the deterministic pair of times.

For a ball of integer radius $R$, a net of mesh $1/(2k^2)$
places each endpoint in a cell of radius $k^{-2}$.
The number of cell pairs is at most $(4R+1)^4 k^8$.
The two-cell bound gives a tail of at most
$2\exp(-\epsilon k/C)$ per pair for tolerance $\epsilon$.
A union bound over the mesh proves the claim.
