# Collision estimates, record entropy and the two ends of the array

These are checked components of [Prism](../../papers/prism-v1/prism.tex)
and [Forecasts](../../papers/forecasts-v1/forecasts.tex). They can be used
before a geodesic and the array have been constructed. The proofs below
do not establish the positive exponent on their own.

## Local tests and collision probabilities

[Orthogonal](../FPP3/Prism/Orthogonal.lean) gives a finite version of
the variance budget in Forecasts, lines 254–277. Let \(T\) be in
\(L^2\), and let \(V_i\) be centered local tests, each conditionally
centered given the past at \(i\) and known by the past at \(i+w\).
With \(A_i\) the collision probabilities, suppose
\[
  \mathbb E V_i^2\le B A_i,\qquad
  -\mathbb E[T V_i]\ge a A_i-e_i.
\]
The proved inequality is
\[
  a^2\sum_i A_i\le w B\operatorname{Var}T+2a\sum_i e_i.
\]
The proof completes a square on each residue class directly. This
avoids constructing the entire conditional mean process of \(T\).

[Collision](../FPP3/Prism/Collision.lean) proves that restricting the
event, using finer positions, or conditioning on less information can only
decrease the sum of squared conditional masses. The weight of the realized
good symbol has expectation equal to this sum. Imposing a cap \(\alpha\)
on that weight loses at most the sum divided by \(\alpha\).

## Information

[Record](../FPP3/Prism/Record.lean),
[ConditionalRecord](../FPP3/Prism/ConditionalRecord.lean) and
[RecordBudget](../FPP3/Prism/RecordBudget.lean) prove the information
implication of Prism, lines 233–252. If the good event has a typical set
of size at most \(n B^C\), its conditional probability at the observed
position is at most \(B^C/n\), and the alphabet has at most \(n^d\)
symbols, then the average information is at most
\(3+2C\log B+d\). Here \(B\ge\max(1,\log n)\) and the exceptional
probability need be at most \(1/B\) only on average.

[Gibbs](../FPP3/Prism/Gibbs.lean) gives exponential transport bounds
using the extended-real relative entropy from Mathlib. For a finite record,
[RecordTest](../FPP3/Prism/RecordTest.lean) instead works directly with
conditional probabilities, allowing null symbols. If each fixed-record
test has exponential moment at most one before selection, the expectation
after selection is at most the record information. [Exposure](../FPP3/Prism/Exposure.lean)
chains such tests using conditional expectations along ordered exposures.

## End rows

[Saving](../FPP3/Prism/Saving.lean) proves the initial second moment
bound from a saving of positive size and probability, the comparison
error and two transfers of first absolute moments. [ExpMoment](../FPP3/Prism/ExpMoment.lean)
proves a global one-sided Taylor estimate and controls all polynomial
moments by the reference square exponential moment. [Terminal](../FPP3/Prism/Terminal.lean)
then deduces the vanishing terminal second moment from the unit exponential
identity, the uniform square exponential moment and the mean estimate of
Prism, lines 650–656.

## Open inputs

The local tests, the geometric events guaranteeing their savings, the
typical set count and the strip observations still have to be constructed
for the actual Gaussian metric. The entropy cost of the full family of
rectangles, the drift and derivative estimates, and the cosine comparison
also remain to be established.
