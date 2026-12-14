# Numerical scales for the first saving

Here \(\ell=\log n\). It is the simultaneous Gaussian coordinate
cutoff and differs from the paper's \(L=\log B\). Take
\[
 M=\lceil n^2\rceil,\quad Q=B^{1100},\quad W=B^5,\quad
 \delta=n^{-100},\quad \eta=\ell^{-100}.
\]
The grid and the record use the same extent \(M\).
The near-minimization tolerance is \(1/n\). Assume
\[
 1+\log(2+n)\le B,\qquad B^{1100}\le n,\qquad
 B^{1000}\le r\le n/4,\qquad \ell^{-11}\le pr\le\ell^{-10}.
\]

The theorem `large_trip_saving` supplies a threshold for \(\ell\)
depending only on the model, with the grid constants and gradient
constant from [TripSaving](TripSaving.md). Above this threshold, the
displayed conditions, the variance bound by \(B^2\), and the chosen
near-optimal path suffice for the averaged saving. The proof verifies
the quantitative conditions as follows.

* The Gaussian draw and alignment tails are at most \(n^{-200}\).
  Even after multiplication by the reciprocal floor or the price
  range, their contributions to the mean error are at most \(1/n\)
  each. The affected region of the grid lies within its extent,
  and the bad occupation probability is at most \(1/2\).
* The first-row signal \(t=\sqrt{p A r}\) lies between \(\ell^{-6}\)
  and \(1\). The drift and quadratic costs sum to at most
  \(Cpr\ell^2\), hence at most \(t/2\).
* We have \(\sqrt p\le B^{-500}\). The deterministic cut charge,
  including rounding, is at most \(2/\ell^{90}\). The full mean
  charge is at most \(4/\ell^{90}\). The sum of the probability
  errors, including the exceptional fraction, is at most
  \(1/\ell\), eventually bounded by the fixed saving probability.

All constants are independent of \(p,r\) in the indicated band.
The record budget on the contradiction sequence eventually satisfies
every fixed power bound of this kind.
