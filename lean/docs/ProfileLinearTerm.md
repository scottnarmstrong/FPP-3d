# Applying the Gaussian linear estimate to the observed profile

For an exposed coordinate, changing the observation by
$h\sqrt{p/(1-p)}$ has the same effect on the terminal noise as
changing the fresh normal by $h$. The same identity holds for
the later price on the newly revealed strip. The earlier price
does not depend on these fresh coordinates.

`profile_linear` applies the [Gaussian linear estimate](GaussianLinear.md)
to a single record atom. Its logarithmic derivative is the
bridge drift multiplied by $\sqrt p$. On summing the atoms in
`selected_profile_linear`, their masses add to one and the
remainder term becomes the mean fresh square for the selected
record.

For the actual parameters, `large_column_linear` bounds the
absolute expectation of the linear term for one entry by
$2/T^2$ times a fixed linear combination of

- twice the exposure variance $p$, since $p\le 1/2$,
- the prefix drift energy at the current radius, and
- the selected fresh square of the remainder.

The prefix contains the entire newly revealed strip. This is
why the existing estimate on the sum of prefix energies applies
even though the linear projection uses only the strip.
