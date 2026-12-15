# Reversible matching probabilities

Packets 1171–1195 start the exchange argument of Braids. In this version the two possible assignments are integrated out at a single band. The key input is reversibility of conditional resampling. The resulting signed and unsigned estimates can later be averaged over the available bands.

### Decisions on a common exterior

Each field has a code $F$ for the two profiles. Each profile is centered at the center of the cut window and evaluated on a countable dense subset. For regular fields this code detects equality everywhere in the closed window. The exterior test requires zero conditional probability of an ordinary inner completion with a violating near minimizer. An ordinary completion has all corrections in the enlarged cylinder bounded by $T/16$. Transfer between two ordinary completions costs at most $T/8$ in either direction and preserves the cut position. Thus confinement at slack $T$ in one completion implies the exterior test, and the exterior test implies confinement at slack $T/2$ almost surely on ordinary completions.

Write $A$ for regularity of all shells at the current scale and $U$ for the conjunction of the exterior test and regularity of the current incoming shell. A successful change to a field in $U$ preserves $A$, since only its own time shell can change. If a later band fits inside the earlier inner cylinder and the later shell is regular on both sides, the earlier $A$ is preserved in both directions. The earlier conditional distribution of the code with the acceptance flag is preserved too. The proof splits the earlier exterior observations into the earlier time band and the observations also outside that band. For the band part, time independence removes the extra information. The proof extends the identity from intersections to the full generated sigma algebra.

### Integrating the two assignments

Let $K$ be the renewal kernel of the chosen band and $\pi$ the transposition of the two profiles. Set

$$
d(x)=K(x,\{y\in U:F(y)=F(x)\}),\qquad
s(x)=K(x,\{y\in U:F(y)=F(x)\circ\pi\}).
$$

The exchange and direct weights are

$$
p(x)=1_{A\cap U}(x)s(x),\qquad
q(x)=1_A(x)d(x)s(x).
$$

Both weights are measurable and lie in $[0,1]$. The two matching probabilities obtained earlier give a lower bound $(p_0/2)^2$ for $q(x)$ once the probability of failing the own-shell test is at most $p_0/2$ and the ordinary inner estimates hold.

The exchange relation is symmetric, so a signed observable changing sign on the relation integrates to zero against $p$ and any invariant preceding weight, up to the cost of exceptions. For the direct relation the original field needs no exterior test. On a direct pair $(x,y)$, one has $K(y)=K(x)$ almost surely and $F(y)=F(x)$, hence $p(y)=s(x)$. By reversibility the integral of a preserved nonnegative observable against $q$ is bounded above by its integral against $p$, up to exceptions. The charge at the starting field is weighted by its actual mass, allowing the use of the earlier estimate for occupied sites. The proof keeps the separate charge at the renewed field.

These are single-band estimates. Applying them to the site observables, choosing the scales and summing the errors are subsequent steps.
