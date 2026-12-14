# Row moments of the selected prices

The array now uses the actual crossing records of the selected near
minimizer. Each entry is indexed by a plane \(i\) and a dyadic
exposure level \(k\). The function `rowAverage` averages over both
finite sets, and `freshRow` also averages the transformed price change
under its reference law. At the reference step only the innovation is
resampled. The crossing record, even when it depends on future noise,
and the observed Gaussian state retain their joint law.

## The cost of the record

Insert the information bound from [the typical-record
estimate](TypicalRecords.md) into [the selected row
comparison](ChangeRow.md). If
\(K=\lfloor\log_2 n\rfloor\) and \(B\) is the record budget, the tilt
\(\sqrt{\log B/K}\) gives a discrepancy at most
\(C\sqrt{\log B/K}\) for the normalized average. The estimates
`trip_actual_transfer` and `trip_redrawn_transfer` hold for
every one-Lipschitz test vanishing at zero. The first takes any age in
\([0,3r_k]\) and the second uses the middle strip of \([r_k,2r_k]\).

## Second moments

Write \(F_j(\psi)\) for the reference average of the test on the
strip of ages \([jr_k,(j+1)r_k]\). The selected averages satisfy
\[
  F_1(|\cdot|)^2\le F_1(x^2).
\]
For \(S=\sqrt{2^{-k}r_k}\) independent of \(k\), with \(S\le Q\),
the bound `freshRow_double` gives
\[
  \frac{F_2(x^2)+F_3(x^2)}2
     \le F_1^{\mathrm{next}}(x^2)+C S/Q .
\]
Here the next row uses the doubled radii and its own normalization.

If \(0<\eta\le1\) and \(\eta/2\le\sqrt{2^{-k}r_k}/Q\le\eta\)
for every \(k\), then `terminal_row_bound` gives
\[
  \frac{\eta}{4}F_1(x^2)\le
    \mathbb E_{\rm actual} X_1
      +C\sqrt{\log B/K}+C'\eta^2.
\]
Only the signed first moment on the right uses the actual innovations.
At each fixed record and coarse observation the proof uses the
reference exponential identity and the uniform third moment bound
from [the reference experiment](ReferenceExperiment.md). Integrability
under the selected law follows separately from the price range.

The signed actual mean still needs the horizontal comparison. The
first endpoint requires the redraw saving and the estimate on the
sum of the regrets.
