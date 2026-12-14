# Translation of the prediction

This part of the proof concerns Prism, equations (denominator), (sat)
and (translatecost), leading to the one-sided comparison. The prediction
is a logarithm of an ordinary fresh expectation at a fixed record.

Write \(F\) for the residual, \(V(x)=\exp(-\phi(x/Q))+\delta\)
for its weight and \(Z=\mathbb E V(F)\) for the fresh mean.
We take the exceptional fraction to be
\[
 a=\frac{\mathbb E[\delta+
      \mathbf 1_{\{F<-Q/4\}}(V(F)-\delta)]}{Z}.
\]
It lies in \([0,1]\). This choice avoids a Markov step. On the part
of the weight excluded from the numerator, translation by \(v\) with
\(|v|\le Q/4\) gives the exact factor \(\exp(-v/Q)\). On the
remaining weight, including the floor, the factor is at least
\(\exp(-|v|/Q)\). Convexity of the exponential gives the following
bound for \(H(F)=-Q\log Z\).
\[
 H(F+v)\le H(F)+v+2a|v|.
\]
More generally, if \(G\le F+v+e\) off an event \(A\), with \(e\ge0\),
then
\[
 H(G)\le H(F)+v+2a|v|+e+4Q\,\mathbb P(A)/\delta .
\]
These are `meanPrice_translate` and `meanPrice_contact`.

For the record selected by the path, the square of the fraction has expectation
at most
\[
 \mathbb P(Z<\tau)+\frac{\delta+
         4\mathbb E\,\mathbb P_{\rm fresh}(F<-Q/4)}{\tau}.
\]
Here the outer law is the joint law of the original field and the
auxiliary Gaussian vector. The inner law keeps the record fixed.
`trip_denominator_uniform` makes explicit that the threshold for
\(B\) is independent of the number and choice of observed coordinates.
Taking \(\tau=B^{-960}\), the fresh saturation estimate and the
large-window alignment event give
\[
 \frac1{|I|}\sum_{i\in I}\mathbb E a_i^2\le B^{-40}.
\]
The Lean statement `trip_fraction_sq` uses the undivided sum over
the middle planes \(I\). It assumes the numerical scale inequalities,
including \(B^{1100}\le Q\), \(W\ge B^5\), \(\delta\le B^{-1100}\)
and the redraw error bounds. These are explicit arguments, as are the
variance bound by \(B^2\) and the near-minimizing path selection.
The estimate is uniform over the finite grid and all admissible
observation probabilities.

This establishes the small-fraction part of the comparison. The
first-level saving and the multiscale Gaussian estimates remain separate
steps.
