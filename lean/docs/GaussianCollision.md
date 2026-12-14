# Collision estimates by shifting a whole group

This is a variant of the argument for the display labelled `overlap` in
[Forecasts](../../papers/forecasts-v1/forecasts.tex), lines 254–277. It uses
one smooth Cameron–Martin translation per group of candidate positions.
The result below is a geometric implication in the actual white-noise
model. The [occupation estimate](Occupation.md) reduces its hypotheses to a visit
by a near-minimizing path. Locating the visit relative to the observation
window is still needed for the records in the paper.

## The checked statement

[Grouped passage collision](../FPP3/Prism/GroupCollision.lean) treats the
three-dimensional convolution model on the canonical configuration space.
The kernel is nonnegative, has positive integral and is supported in the
unit ball. The bounded nonnegative response is twice continuously
differentiable with derivative of one strict sign. Fix a field cutoff
$R \ge 0$ and a fraction $b>0$. There exist $c,C>0$ uniform in the
endpoints, finite alphabets, index set, width $w$ and radius $r\ge 1$.

At each integer index $i$ let $S_i$ be the observed region and $T_i$ the
window. Their interiors are disjoint, and $S_i\cup T_i\subseteq S_j$
if $i+w\le j$. Each group $k$ has center $z_{ik}$ whose closed ball of
radius $3r$ lies in $T_i$. Centers of distinct groups of the same color
are more than $6r$ apart. Let $D_i$ be the measurable group label and
$G_i$ a measurable event. On $G_i$ suppose some path has cost at most
$T+c/\sqrt r$, where $T$ is the passage time, and spends arclength
at least $br$ in the ball of radius $r$ at $z_{iD_i}$ while the
absolute Gaussian field is at most $R$. This is an existence condition
on a path. It requires no measurable selection. Then

$$
\sum_i\sum_k \mathbb E\left[
 \mathbb P(G_i, D_i=k\mid\mathcal F(S_i))^2\right]
\le \#\text{colors}\ C w r\,\operatorname{Var} T .
$$

In particular a bounded number of colors and $w=O(r)$ give the
quadratic scale in the radius. The inequality includes the event $G_i$
inside the conditional probability. Removing that restriction requires
an additional estimate on its complement.

## Proof in Lean

1. [CameronMartin](../FPP3/Prism/CameronMartin.lean) and
   [Likelihood](../FPP3/Prism/Likelihood.lean) prove the translation formula
   from the defining Gaussian evaluation laws. They give the exact second
   and mixed moments of the likelihoods.
2. [Regional](../FPP3/Prism/Regional.lean),
   [LocalTest](../FPP3/Prism/LocalTest.lean) and
   [LocalGain](../FPP3/Prism/LocalGain.lean) multiply a centered likelihood
   by the observed conditional mass. Translation preserves all past
   observations. The gain against $T$ therefore controls the square of
   that mass.
3. [GaussianCollision](../FPP3/Prism/GaussianCollision.lean) sums those
   tests within each color using local orthogonality and then across
   planes using the window estimate in
   [Orthogonal](../FPP3/Prism/Orthogonal.lean).
4. [Response](../FPP3/Prism/Response.lean),
   [Occupation](../FPP3/Prism/Occupation.lean) and
   [Shift](../FPP3/Prism/Shift.lean) prove a quantitative decrease for
   the actual metric by integrating over any qualifying competitor.
   [PassageCollision](../FPP3/Prism/PassageCollision.lean) gives the
   resulting estimate for general nonnegative test bumps.
5. [Bump](../FPP3/Prism/Bump.lean) gives a smooth bump of height
   $1/(I r\sqrt r)$, with $I$ the kernel integral. Its squared norm
   is at most $27\,\mathrm{vol}(B_1)/I^2$. The field changes by
   $1/(r\sqrt r)$ in the inner ball. Multiplying by the length $br$
   gives an improvement of order $1/\sqrt r$ before absorbing the
   path tolerance. [GroupCollision](../FPP3/Prism/GroupCollision.lean)
   combines the estimates.
