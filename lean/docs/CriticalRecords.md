# Critical records for the upper estimate

[`continuum_critical_records`](../FPP3/Braids/ContinuumRecords.lean)
starts from the failure of every uniform upper power strictly below
one third in the three-dimensional continuum model. Isotropy removes
the potentially varying direction. The proof transports the
observable to the white-noise configuration law and divides the
response by its positive limiting speed $u$. In the resulting
medium the directional mean is at least the radius and its ratio to
the radius tends to one.

The records are chosen along a single sequence. Write
$X(t)=T(0,te_1)-t$ after normalization. With a fixed $M>0$ the
scales are
$$
\chi_j=\frac13-\frac{1}{j+30},\qquad
Q_j(t)=2M(j+1)t^{\chi_j},\qquad
W_j(t)=\sqrt{tQ_j(t)}.
$$
The first radius $L_j$ at which
$\mathbb E\exp(|X(t)|/Q_j(t))=2$ exists by continuity of the
integral, the initial deterministic bound, and the assumed failure.
At every $1\le t\le L_j$ the moment is at most two.

The earlier exponential estimate of Armstrong–Bou-Rabee supplies
a bound at scale $M\sqrt t$. Comparing the two moments at a
record gives $Q_j(L_j)\le 2M\sqrt{L_j}$. Thus $j+1\le\sqrt{L_j}$.
Both $Q_j(L_j)$ and $L_j$ diverge, and $Q_j(L_j)/L_j$ and
$W_j(L_j)/L_j$ tend to zero. At fixed $s>0$,
$Q_j(sL_j)/Q_j(L_j)=s^{\chi_j}\to s^{1/3}$.

These reductions implement the opening of
[Braids, Section 2](../../papers/braids-v1/braids.tex).
They do not yet establish a directed limit or the upper estimate.
