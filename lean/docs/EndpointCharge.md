# The two endpoints on one sequence

The theorem `continuum_subpower_endpoints` starts from the original
model on an arbitrary probability space, including either sign of
the strictly monotone response. Failure of the uniform positive
lower power would give a sequence of measurable near minimizers
and cell families for which both statements hold.

* The [terminal reference square](TerminalRow.md) tends to zero.
* With \(Y\) the first reference square and \(R\) the first mean
  absolute regret at age \(2r\), divided by \(\sqrt{pr}\),
  \[
    2\sqrt Y+R\ge p_0\sqrt A/8
  \]
  eventually. Here \(p_0\) is the uniform probability in the
  [redraw saving](TripSaving.md) and \(A>0\) is the lower bound
  coefficient for the strip energy.

The second result still includes the regret. A positive first
reference square would follow once the regret is shown to vanish.

## Why the first charge uses the later plane

The saving event is indexed by the earlier plane \(i\). At the
later plane \(i+2r\), \(X\) and \(X'\) are the original and redrawn
changes from age \(r\) to age \(2r\). The age-\(r\) price is
unchanged. On the saving event,
\[
   \sqrt A/4\le |X|+|X'|+
   |H_i(0)-H_{i+2r}(2r)|/\sqrt{pr}.
\]
The right side therefore dominates the gain times the probability
of the event after averaging over the observations and the redraw.

To shift the averaging interval back, first cap the right side at
\(\sqrt A/4\) after taking expectations. The left side is already
at most this cap. Consequently the endpoint loss uses only \(2r\)
copies of the cap and needs no estimate at planes outside the
working interval. The [row comparison](ChangeRow.md) now transfers
both absolute first moments to the same reference moment. The
information charge and the boundary loss vanish along the sequence.
