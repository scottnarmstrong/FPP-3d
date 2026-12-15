# A full chord from independent slabs

Fix an exponent $\rho\le\chi\le1$ with $\rho>0$. Write
$Q_s=As^\chi$ and $W_s=\sqrt{sQ_s}$. At a step length $s$
below a third of the record, assume $s\ge256$, $W_s/s$ is
small and the logarithmic comparison errors below are at most
$Q_s$.

[`critical_row_transfer`](../FPP3/Braids/RowTransfer.lean) proves
that for a chord built from $N$ steps, the positive part of
$$
|T(0,Ns e_1)-Ns|-C_1 NQ_s
$$
has exponential norm at most $C_2Q_s$. The constants depend only on
dimension, the density upper bound and $\rho$. The comparison
errors required are $C\log^2(2+s)$ and $CN\log^2(2+Ns)$.

The [two-box estimate](CanonicalBoxes.md) bounds all admissible
transverse cube pairs for the unrestricted passage time. The
[Armstrong–Bou-Rabee slab comparison](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Paper/Contracts/Slab.lean)
and its proof `Closing.slabStatement_holds` transfer that estimate
to independent slabs. We then apply their
[`rowEnergy_bound`](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Paper/Proofs/Profiles/RowEnergy.lean)
at this scale. It sums over all lists with a quadratic penalty.
The full chord costs an additional $CN\log^2(2+Ns)$ in the
exponential norm. The intermediate `critical_row` retains the
nonnegative cost of the moves between labels.

This approach uses the independent slab fields already formalized
in FPP-variance in place of splitting free step costs into residue
classes.
