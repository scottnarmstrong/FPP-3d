# Separation, connection and ordinary prices on the incoming shell

The transverse plane enters the construction in `turning_vector`.
Rotate the first endpoint difference through a quarter turn and
choose the sign to give a nonnegative inner product with the second
difference. Place the two intermediate points symmetrically about
the site along this vector. Linear interpolation on the two halves
keeps the separation at least half the smaller endpoint separation.
This gives `guides_between` for either pairing.

## Two fixed intervals

The scale ratio $d$ lies in $[1,2)$. Inside the incoming shell
$[-d,-d/2]$ use $[-1,-3/4]$ when $d<3/2$ and $[-3/2,-5/4]$
otherwise. This reduces the separation estimate to two applications
of the fixed-interval clash theorem. A compact exhaustion of path
pairs gives a measurable test using only this shell.

The Hölder estimate on $[-2,0]$ converts separation at a single time
into separation at both endpoints of one of a fixed number of equal
subintervals. Each subinterval admits both pairings. Their conditional
tests, together with the clash test, have a common alarm of any
prescribed small probability. Theorem `UniformEligibility.frequent`
bounds the probability that more than one percent of these tests fail
at any mesh site. Together with the two stability tests in
`SiteInput`, this leaves more than 98 percent of the coarse records.

## Price estimates

`BandChange.restore` bounds the price of restoring the ordinary
resampled path to the original field. If its possible overlap with the
band has length at most $\delta$ in parent units, the price error is
at most $C\delta^{1/10}$ in the same units. The constant depends only
on the two ordinary error coefficients and the cylinder radius.
`PairedChange.minimum` and `PairedChange.through` prove the upper
offers with the compensating price difference. Theorem
`WitnessPair.wrong` proves the lower gap at a wrong entrance by
attaching an optimal suffix and invoking the first stability test.

The return of adjusted paths, profile matching on the window and the
conditional cancellation are still needed for the strict upper bound.
