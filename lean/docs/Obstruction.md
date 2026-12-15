# A necessary obstruction to the lower power

Theorem `continuum_subpower_obstruction` starts from the original
continuum input on any probability space. If the uniform positive
lower power fails, the theorem constructs a sequence, crossing records
and Gaussian coordinate families for which there is a number \(c>0\)
such that, for every fixed \(T>0\), eventually
\[
  c \le (4T+1)\mathcal R+\mathcal F_T .
\]
The lower bound \(c\) is independent of \(T\). The threshold along
the sequence can depend on \(T\).

## The two terms in this reduction

On each row the averages below use the selected near minimizer,
the actual observed state and the uniform plane and exposure indices.
Write \(S_j=\sqrt{pr}\) on row \(j\). Let \(J\) be the last row,
and define the nonnegative quantity
\[
  \mathcal R=\sum_{j=0}^J\sum_{\beta=1}^4
      \mathbb E |H_{i-\beta r}(0)-H_i(\beta r)|/S_j .
\]
Here \(H_i(0)\) is the coarse price with the ten-unit buffer.

Write \(Y_{\beta j}\) for the reference second moment and
\(\Psi_{\beta j}\) for the actual cosine test on the strip
\([\beta r,(\beta+1)r]\). Let \(D_{\beta j}=Y_{\beta j}-\Psi_{\beta j}\).
The second term retains its sign throughout the sum,
\[
   \mathcal F_T=\sum_{j<J}
     \left(D_{1j}-\tfrac12(D_{2j}+D_{3j})\right).
\]
There is no Gaussian correction in this definition. If a correction
is introduced to estimate the signed sum, its contribution can be
handled separately by convexity and telescoping.

## What has been eliminated

The [endpoint estimates](EndpointCharge.md) give a positive lower
bound on \(Y_{1,0}+\mathcal R\) and a vanishing terminal square.
Moving the physical strip while changing the plane costs only the four
regrets by the Lipschitz bound for the cosine. For the index shifts,
cap the shifted charge by the range \(4T^2\) of the test before summing.
This keeps the boundary term independent of the price range.

The signed telescope in `array_transport` then gives
\[
  Y_{1,0}\le Y_{1,J} + 3C\eta + 4T\mathcal R
     +8T^2 J/(\log n)^{100}+\mathcal F_T.
\]
Both finite error terms vanish on the subpower sequence. This proves
the obstruction above without assuming either remaining estimate.

A contradiction would follow from \(\mathcal R\to0\) and
\(\limsup_{T\to\infty}\limsup_n \mathcal F_T\le0\) on this sequence.
The [absolute regret estimate](SubpowerRegret.md) now gives the first limit.

See [the lower proof guide](ContinuumLower.md) for the second estimate.
