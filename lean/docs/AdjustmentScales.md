# Adjustment at nested records

Theorem `uniform_adjustment` supplies both ordinary price tests in the
conditional construction. The smaller record, number of steps,
strengths and error allowances are chosen uniformly over the parent
record, the band location and its center.

## Choice of units

Take a parent record for the exponent $1/5$ and a smaller one for
$1/10$. For a large parameter $T$, the ratio $z$ of durations belongs
to $[\exp(-6T),\exp(-T)]$. The two scale inequalities
$Q \leq \exp(-T/5)Q_0$ and $z Q_0 \leq \exp(-T/5)Q$
for the inner and parent prices have complementary roles. They make
the single-step tracking error small and the total saving large.
The number of trial changes is at most $\lceil\exp(8T)\rceil$.
The normalized spatial rank and both required strengths are bounded
by powers of $T$.

## Ordinary samples

`FreshBand` bounds all ordinary errors on the doubled spatial ball,
including the Hölder gain on short intervals. The price per step is
controlled separately. Enclose each subinterval by a block between
two anchors and use the gauge ratio with exponent one. A union bound
over anchor pairs costs at most $\lceil\exp(8T)\rceil^2$ times the
failure probability $5000\exp(-20T)$ for each block. This yields
`ordinary_budget` with a polynomial allowance.

`band_alarm` transfers the ordinary failure bound to the probability
conditional on the cylinder exterior. The alarm has a version
measurable in the time band alone. The fixed Hölder coefficient is
chosen before specifying the target accuracy and the requested
saving.

## Simultaneous endpoints

`UniformAdjustment.simultaneous` lets the user choose any admissible
curves and offsets after observing the field, off a single null
exception and the same alarm. Start with a countable dense subset of
admissible curves. Under the realized conditional probability measure,
continuity of the passage costs gives a vanishing probability that
moving the two endpoints changes an upper crossing price by more than
the fixed tolerance. The path lower bound transfers directly by the
triangle inequality. This costs a factor of two in the probability
bound and allows exact endpoints without a separate grid in the
matching argument.

The remaining steps are matching, exchanging the bands and deriving
the contradiction with the signed site sum. The strict upper bound
remains open in the formalization.
