# Nondegeneracy of the unit cost

Theorem `unit_variance_pos` proves that the normalized rational-time
field has strictly positive variance at the origin over time $[0,1]$.
This is the first assertion of the size lemma in *Braids*.

The pressure inequality gives a short proof. Suppose the origin cost
on a fixed step of duration $s$ were almost surely at least $c>0$.
Affine invariance gives this lower bound for the correction at each
spatial pair. A countable dense set and continuity give it almost surely
at every pair simultaneously. Take cubes of side $\sqrt{s}$. For
$R\ge1$ the kinetic penalty gives

$$
\mathbb E\exp(-R Y_k)
\le \exp(2-cR)\exp(-|k|^2/4).
$$

The sum tends to zero, contradicting [the pressure bound](LimitPressure.md).
Thus no origin cost has a strictly positive almost sure lower bound.
A deterministic unit cost would be nonnegative by the mean estimate.
It cannot be zero since its absolute exponential moment is two.
Integrability of that exponential moment gives the second moment.

The uniform negative-tail estimate over all record scales needs
a further argument. The estimate above alone allows a law supported
on the nonnegative half-line with zero in its support.
