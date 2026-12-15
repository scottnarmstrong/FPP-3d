# Reducing the lower bound to the fresh experiment

The absolute transfer errors for the [linear cosine](SubpowerLeadingCosine.md)
and [difference of cosines](SubpowerCosineDifference.md) can be added.
The exposure integrals at a selected record agree exactly with
the actual and fresh expectations. In particular,
`subpower_cosine_transfer` proves that, for every fixed $T>0$,
the sum over planes, exposure scales and rows of

$$
\left|\mathbb E\psi_T(M_{\rm actual})
      -\mathbb E\psi_T(M_{\rm fresh})\right|
$$

is $o(V)$ on the subpower sequence, with $V$ the number of plane-scale
pairs. The bound holds for each of the three starting ages.

Write $D_b$ for the sum strictly before the terminal row of the fresh
second moment minus the fresh cosine expectation at starting age $b$.
`continuum_subpower_fresh_cosine` shows that failure of a positive
lower power would force a sequence and $c>0$ such that, for every
fixed $T>0$, eventually

$$
c V \le D_1-\frac{D_2+D_3}{2}.
$$

The sign of this combination comes from the earlier telescope of the
actual prices. The conclusion now involves only the fresh experiment.
`freshLoss_column` gives the exact expression in terms of the
normalized price increment evaluated on a new Gaussian vector.

The remaining tasks are to control the Gaussian corrections under
dyadic doubling and to show that the nonlinear terms left after the
correction have vanishing normalized signed sum.
