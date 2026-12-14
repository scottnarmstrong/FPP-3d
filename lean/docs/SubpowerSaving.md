# Saving on the contradiction sequence

The dyadic quantities in the Lean code are
\[
 K=\lfloor\log_2 n\rfloor,\quad h=\lceil\log_2(K^{10})\rceil,
 \quad 3K/20\le k\le K/4,\quad p=2^{-k},\quad r=2^{k-h}.
\]
Thus \(j_0=-h\). When \(\log n\ge 2048\) and
\(\log n\le B\le n^{1/11000}\), we have \(h\le k\),
\(B^{1000}\le r\le n/4\) and
\[
 (\log n)^{-11}\le pr=2^{-h}\le(\log n)^{-10}.
\]
The natural-number subtraction in the radius is therefore exact.
There are at least \(K/20\) allowed exposure levels for \(K\ge20\).

The theorem `continuum_subpower_saving` starts from the negation
of the positive lower exponent on the original probability space.
It places the paths and records on the canonical law and gives one
sequence of real trip lengths tending to infinity. Along this sequence

* the mean information per dyadic scale tends to zero, and
* eventually every allowed exposure level has the first-row saving
  with fixed probability and a fixed positive multiple of
  \(\sqrt{pr}\).

Both conclusions concern the same selected near-minimizing paths.
The family of smooth test functions for each grid extent is chosen
once. The saving is averaged by the earlier plane, as in
[TripSaving](TripSaving.md). The bounds use the choices from
[FirstScales](FirstScales.md).

The contradiction requires further estimates on the full array of
prediction changes. In particular a saving from the earlier prediction
does not by itself control the change in the prediction at the later
plane. The comparison regret and the transfer from the actual to the
reference law enter at this step.
