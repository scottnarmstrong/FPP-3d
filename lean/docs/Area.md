# Three geodesics to one destination

Take a [subsequential directed limit](Scaling.md) of the smooth isotropic Gaussian metric in three dimensions. Write $q(h)$ for the square root of the variance of $D_{0,h}(0,0)$, so $q(1)=1$. Start three geodesics at time zero from fixed points $x_0,x_1,x_2$ in the transverse plane. They all end at zero at time one. Let $Z_i$ be their positions at time $1-h$, where $0<h<1$.

## An exact mean

Let $A$ denote twice the signed area of the starting triangle, and let $A_h$ denote twice the signed area of the triangle with vertices $Z_i$, in the same order. The [area identity](../FPP3/Area/Triangle.lean) gives

$$
\mathbb E A_h = h^2 A.
$$

A triangle can change orientation. The identity keeps the sign. Here is why the cancellations are exact.

1. The [choice of position](../FPP3/Area/Offset.lean) is Borel in the field and [unique almost surely](../FPP3/Directed/UniqueSplit.lean). Write $U_i=Z_i-hx_i$. Each coordinate of $U_i$ is square integrable. For the axial path, move the center of the quadratic penalty in the optimization over the cut. Its minimum $M(v)$ at center $v$ [has the same law](../FPP3/Area/Floor.lean) as the axial cost. Testing the old optimizer gives
   $$
   2 U_i\cdot v\le |v|^2+2h(1-h)(M(0)-M(v)).
   $$
   The [two choices of sign](../FPP3/Area/Tilt.lean) give the moment bound. A shear and a translation handle other starts.
2. A half-turn about the chord gives $\mathbb E U_i=0$. For a pair of chords, reflect the transverse plane in the line containing their positions at each time. This is a fixed linear reflection followed by a translation varying affinely in time. It preserves the law and [fixes both chords](../FPP3/Area/Action.lean). The determinant of the two offsets changes sign, so [its expectation vanishes](../FPP3/Area/Antisymmetry.lean). This cancellation still holds at two different cut times.
3. Expand the determinant of $Z_1-Z_0$ and $Z_2-Z_0$. Only the deterministic area remains.

If two paths have met by time $1-h$, their remaining segments agree by [uniqueness along a geodesic](../FPP3/Directed/UniquePath.lean). Thus $A_h\ne 0$ implies [pairwise disjointness](../FPP3/Area/Separation.lean) throughout $[0,1-h]$. For $A>0$ the [continuum theorem](../FPP3/Area/Continuum.lean) gives a Borel event of positive probability on which all three remain separate and $A_h>r$, for any fixed $0\le r<h^2 A$.

## A test for the upper index

Let $G$ be a Borel event on which the three cut positions are in one prescribed disk of radius $R$. Suppose

$$
\mathbb E[A_h\,\mathbf 1_{G^c}]\le h^2 A/4.
$$

There is then a [Borel event](../FPP3/Area/Disk.lean) $E\subset G$ of three disjoint initial paths with $A_h> h^2 A/4$ and

$$
8R^2\,\mathbb P(E)\ge h^2 A.
$$

Indeed $|A_h|\le 4R^2$ on $G$. The remaining part of $G$ can contribute at most $h^2A/4$ to the expectation. The proof discards a null set where uniqueness might fail.

Take the law that realizes the [upper growth index](Indices.md) $\kappa$ at short times, so $q(h)=h^{\kappa+o(1)}$. Consider the following [hypothesis](../FPP3/Area/Scarcity.lean) with parameters $a,j$. For every $\delta>0$ and arbitrarily small $h>0$, one can choose such a triangle, disk and event $G$ satisfying

$$
A\ge(hq(h))^a,\qquad 8R^2\le h^{1-\delta}q(h),
$$

and every qualifying Borel event of three disjoint paths in $G$ with $A_h> h^2 A/4$ has probability at most $h^{-\delta} q(h)^j$. The choices may depend on $h$.

The [index test](../FPP3/Area/Index.lean) gives $(j+1-a)\kappa\le 1+a$. In fact $h^2(hq(h))^a\le h^{1-2\delta}q(h)^{1+j}$ along those scales. Take logarithms, divide by the negative number $\log h$ and let $\delta$ decrease to zero.

| Typical choice of starting triangle | $a$ | Sufficient $j$ for $\kappa\le 1/4$ | Sufficient $j$ for $\kappa\le 7/29$ |
| --- | ---: | ---: | ---: |
| Fixed with $A=1$ | $0$ | $3$ | $22/7$ |
| Both legs of length $\sqrt{hq(h)}$ at right angles | $1$ | $8$ | $58/7$ |

The [example](../../checks/lean/UseArea.lean) checks all four implications on one and the same law. **The probability upper bounds in this table are open.** The conclusion concerns an upper index. It does not by itself give existence or a matching lower bound.
