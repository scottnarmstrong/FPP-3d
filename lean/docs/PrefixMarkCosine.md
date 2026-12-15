# The leading cosine for prefix gradients

For each plane, restrict the prefix gradient to the path event used
in the regret bound and normalize it by the square root of the physical
radius. Take the conditional mark at the given record and observation,
then restrict the coordinates to the active strip. The result is
`entryPrefixMark`. Its squared norm is at most $4E$, where $E$ denotes
the strip energy at unit radius.

The [dyadic telescope](EntrySlopeTelescope.md) requires two estimates
uniformly over the shifted arrays. Both follow from positivity and
extension of the summation ranges.

* For information, the shifted pairs fit inside a rectangle with $k$
  running through the entire range of exposure scales. The spatial
  coloring and temporal entropy estimates hold on this whole rectangle.
  Thus if the mean information of the records is at most $NZ$ for
  scale count $N$, each shifted sum is at most $44800000 VZ$, where
  $V$ is the number of plane-scale pairs in the original array.
* For variation, one must first match the two directions of conditioning.
  The cosine comparison samples a coarser observation from the finer
  one. The mark increment bound samples a finer observation from the
  coarser one. The observation involution gives exact equality after
  weighting by the likelihood of the finer observation. Projecting
  onto a strip removes nonnegative summands. At each physical radius,
  the sum of the remaining squared changes is bounded by the terminal
  mark energy. There are at most twice the scale count plus two radii.
  This bounds each shifted sum of changes by $320 VE$.

The radius and active strip agree between adjacent shifted arrays.
`earlier_scales` verifies the required index margins from
$B^{11000}\le n$ and the usual row estimates.

Consequently, `prefixMark_cosine` bounds the sum of absolute gaps
for the cosine of the observed prefix gradient by $C V\sqrt Z$
under the stated path, scale and smallness assumptions. The comparison
between this gradient and the first Gaussian coefficient of the
price increment remains a separate step.
