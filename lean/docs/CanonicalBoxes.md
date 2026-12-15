# Two rectangles near a common line

Use a [first crossing](CriticalRecords.md) at $L$ for $Q(t)=At^\chi$
with $A\ge1$ and $3/10\le\chi\le1$.
The estimate controls rectangular boxes whose longitudinal sizes
can be much larger than their transverse widths. For centers $x,y$
at distance $s$, take $256\le s$ and $2s\le L$. Suppose each box
has diameter at most $s/128$, and every point in either box is within
$w$ of the line of centers, where $w^2\le\Lambda s Q(s)$.

[`canonical_boxes`](../FPP3/Braids/CanonicalBoxes.lean)
constructs one nonnegative random variable $U$ satisfying
$$
|T(u,v)-|u-v||\le U,\qquad
\mathbb E\exp(U/(CQ(s)))\le 2
$$
simultaneously for all endpoint pairs, with $C$ depending on
$\Lambda$ and the upper bound on the density.
`canonical_small_boxes` needs only a radius bound $w\le s/256$
around the centers.

The proof follows the extension and shortening argument in
[Braids, Section 2](../../papers/braids-v1/braids.tex)
using [four short connections](CriticalTree.md).
`projected_box` retains their error separately for any shorter
connection length. The remaining two random variables are the
absolute errors for point pairs. Projection onto the line differs
from distance by at most $4w^2/s$ even when the boxes extend
farther in the longitudinal direction. The proof uses
`exists_profile_points`, `profile_excess` and the orthogonal
projection lemmas from the Armstrong–Bou-Rabee profile estimates.
