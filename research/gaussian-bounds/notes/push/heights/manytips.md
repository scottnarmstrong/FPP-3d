# A positive density of common points near a chosen terminal

This strengthens [Selected endpoints](tips.md). The main extra ingredient is
the translation of the Gaussian input in [Cost shifts](../../../costshifts.tex).
It lets us reward the route that was **actually taken** while keeping the
winning terminal exactly fixed. We can then change many scales at once
and count how many of the changes are recoverable from the output.

Use the inputs and notation of [Selected endpoints](tips.md), together
with [Midpoints with errors](../../../accessible.tex), Theorem 1,
and §§2–4 of *Cost shifts*. Use the independent time layers, compact
family in all changes of units, uniform corrections, and the no-twins
estimate, no remeeting theorem and finite central restriction count
of *Midpoints*. All results are conditional on these inputs.

## 1. Statement

Let \(M\ge1\). On the interval \([-1,0]\) take any nonempty compact
set of allowed pairs \((a,x)\) of initial and final sites in the
radius-\(M\) disk, with a proper lower semicontinuous price there,
independent of this layer. Write \(x_*\) for the winning terminal
for this price plus the action. In case of ties, select the
lexicographically least minimizing terminal, then the least
minimizing initial point at that terminal. Use \(s_j=2^{-j}\),
\(W_j=W(s_j)\). Call a level \(j\) successful if

* all geodesics from **every** initial site of norm at most \(M\)
  to **every** terminal site in \(B(x_*,W_j)\) pass a common
  point at time \(-3s_j/4\).

**Theorem.** There are \(c,C>0\), uniform over the laws and the
choices above for fixed \(M\), such that
\[
  \mathbb P\big(\#\{j\in[n,2n]:j\text{ successful}\}<c n\big)
                              \le C e^{-c n}.                       \tag{1}
\]
The bound holds conditionally on the given data. In particular at a
power rate as \(r\downarrow0\) the cost sheet separates as a sum of
an initial term and a terminal term on the product of the starting disk
and \(B(x_*,r)\). Here the assertion with a rate means failure
probability \(O(r^c)\). Take \(2n\) a small fixed multiple of
\(\log(1/r)\), using the lower power bound for \(W_j\).

The tie convention only uses that if the selected old pair survives
and no new minimizing pair appears, it is still the selected pair.
For ordinary separated prices with the fixed-price uniqueness input
the convention has no effect.

## 2. A local change of the Gaussian input

We first explain an extension of *Cost shifts*. Work in unit duration
in that paper's notation with displacement \(r_0=1\), writing
\(G=B(F,W)\). For a bounded measurable function \(g(t,x)\) supported
in a fixed compact time subinterval of \((0,1)\), and a fixed disk
\(B_R\), we can change \(W\) to \(W+V\) with the following properties.

1. The law of \((F,W+V)\) has entropy relative to the original law
   at most \(C\), depending only on \(R\), the time margin and
   \(\|g\|_\infty\), uniformly in the field law.
2. Almost surely all finite-action paths retain finite action and
   conversely, and their actions change by integration of a potential
   \(g(t,x)\lambda(t,x)\), with \(0\le\lambda\le1\). On **every**
   old geodesic between sites in \(B_R\), \(\lambda=1\) for almost
   every time in the support interval, simultaneously.

Here and below the potential and the paths have time in the original
increasing time direction, even when indexed by depth. The assertions
concern measurable functions and actions up to time-null sets.

To prove this, use the same graph labels, Gaussian coordinates,
countable rational translations \(\mathcal Q\), and norm
\(|a|_*^2=\int\sup_i |a_i(t)|^2\,dt\) as in *Cost shifts*.
Let \(R_i(t,W)\) be the infimum of \(|a|_*\) over \(a\in\mathcal Q\)
for which **some** geodesic in the translated field between sites
in \(B_R\) has label \(i\) at \(t\). This is measurable by compact
exhaustion of the geodesic family, or by completed projection. The
distance to a finite value still changes by at most \(|a_0|_*\)
under translation by \(a_0\in\mathcal Q\), and infinity is preserved.

For \(b\ge1\) fixed, the number of labels with \(R_i<2b\) has
uniformly bounded expectation at almost every \(t\) in the support
interval. Indeed any such path has excess at most \(4b\sqrt l\)
on every subinterval of length \(l\), using the ordinary optimizer
there as a trial and *Bundle*, Theorem 5. All these paths are in
a disk with a common random radius of uniform stretched exponential
tail by the whole-trip bound, cutting at an exit and using the
ordinary correction estimates. Apply *Midpoints with errors*,
Theorem 1, on a fixed positive interval centered at \(t\) inside
\([0,1]\), in that interval's units. Sum over pairs of unit squares
at its two ends by Cauchy–Schwarz with the radius tail. The constants
depend only on the indicated bounds and \(b\).

We also need all original geodesics in this assertion to lie in the
countable graph union for almost every time. To see the simultaneous
version, take the countable list of geodesics at rational pairs in
space-time. On each rational subinterval strictly interior to a given
geodesic, the restriction is unique between its actual ends, by
no remeeting in *Midpoints*. Approximate those ends by rational
ones. The corresponding geodesics converge uniformly by compactness
and uniqueness, and their restrictions to the middle third eventually
coincide with the given one by the finite central restriction count.
Countably many such intervals cover the interior. Now use *Bundle*,
Theorem 3, for the countable list, passing from the graph of \(G\)
to that of \(F\).

Take \(b\ge \max(1,2\|g\|_\infty)\) and on the graph of \(F\) set
\[
 V_i(t,W)=g(t,x_i(t))\chi(R_i(t,W)/b),\qquad
               \chi(s)=\min(1,(2-s)_+).
\]
Set unused coordinates to zero. This has the contraction bound
\(|V(W+a)-V(W)|_*\le |a|_*/2\), and its mean squared Hilbert norm
and mean squared Hilbert–Schmidt derivative norm are bounded by
\[
       C(1+b^{-2})\|g\|_\infty^2
        \int_{\text{support interval}}\mathbb E\#\{i:R_i<2b\}\,dt .
\]
The Sobolev argument is exactly the finite-coordinate slicing in
*Cost shifts*, §3. Only this upper bound is needed, so no estimate
on the probability of a second label is used. Its entropy lemma
gives assertion 1.

For clarity, the pathwise potential identity of assertion 2 extends
to the random shift as follows. In *Cost shifts*, §4, the Lipschitz
bound between typical Gaussian inputs at Hilbert distance finite
can be localized to any time interval \(I\):
\[
     |G_I(W_1;x,y)-G_I(W_2;x,y)|
          \le |I|^{1/2}\|\mathbf1_I(W_1-W_2)\|_{\mathcal H}.          \tag{2}
\]
For dyadic-endpoint intervals and rational sites, use the bound
for rational translations from *Bundle*, then the conditional
expectations onto step coordinates as there. For all sufficiently
large projections \(\Pi_m\), multiplication by \(\mathbf1_I\)
commutes with \(\Pi_m\). The Lipschitz versions on those coordinates
thus have the same localized bound. Take the martingale limits
on a single full-measure set and use continuity for all intervals
and sites. Apply (2) to all members of a partition and Cauchy–Schwarz
to the sum. This bounds action differences simultaneously by the
right hand side of (2) on the whole time range. We can use the
common set at \(W+V\) by assertion 1 and at all \(W+a\) for
\(a\in\mathcal Q\). Approximate \(V\) by elements of \(\mathcal Q\)
in Hilbert norm. For each approximant *Bundle*, Theorem 5, gives
the simultaneous action identity, and both its sides converge by
the same norm bound. This proves assertion 2 with
\(\lambda=\chi(R_i/b)\) on the graph and zero off it. On each old
geodesic between the prescribed disks its label has distance zero
wherever the label exists.

One useful consequence is a deterministic density cutoff. Write
\(T\) for this map on the enlarged sample space, \(\mu\) for its
original measure and \(z=dT_*\mu/d\mu\). For any \(\eta>0\) there is
a fixed \(K<\infty\) such that
\[
   \mu\{z(T\omega)>K\}<\eta,\qquad
 T_*(\mathbf1_{\{z(T\omega)\le K\}}\mu)\le K\mu .                    \tag{3}
\]
Indeed \(\int z\log_+z\,d\mu\le C+1\). No inverse is needed.

## 3. Which properties of one shell suffice?

Use shells \(i=0,1,\ldots\) at depths \([s_i/2,s_i]\). For each
possible terminal \(x\) let \(z_i=z_i(x)\) be the nearest center on
the \(W_i\)-grid, as in *Selected endpoints*. In the \(i\)-coordinates
centered at \(z_i\), let \(B_i(z_i)\ge1\) be the least coefficient for
the ordinary bound
\[
  |D-K_{\rm kin}|\le B_i(z_i)\log^A(2+|p|+|q|)
\]
on all subintervals of this shell and all endpoints \(p,q\).
Increase the fixed power \(A\) if necessary. At deterministic centers
the coefficients have uniform stretched exponential tails. Altering
every action on a shell by at most \(2B\) in its units increases this
coefficient by at most \(C_A B\).

Fix \(0<\epsilon<\min(\sigma/10,(1-\rho)/10)\). For a large fixed
constant \(C_0\), call \(j\) eligible at \(x\) if
\[
 B_i(z_i(x))\le C_0 2^{(\epsilon/2)|j-i|}\quad\text{for all }i\ne j .
                                                                    \tag{4}
\]
At a tested level we will also usually have \(B_j(z_j)\le C_0\),
but this is deliberately omitted from eligibility.

Use the \(j\)-coordinates with center \(z_j(x)\), and write \(T=2^j\).
If \(j\) is eligible, replacing the whole \(j\)-shell by the
deterministic kinetic field gives a comparison field \(D^0\) satisfying
\[
 |D^0-K_{\rm kin}|\le C b^{\rho+2\epsilon}
                   (1+|p|+|q|)^\epsilon
       \quad(0\le u<v\le b,\ 1\le b\le T).                          \tag{5}
\]
Here \(D^0\) is formed by composition with the unaltered other
shells. The same holds for the actual field if \(B_j\le C_0\).
This is the deterministic gluing argument of *Selected endpoints*,
§2. The different centers in (4) cause at most an extra factor
polynomial in \(1+|i-j|\) in the logarithmic weights since
\(|z_i-z_j|\le W_i+W_j\). As there, for endpoints at the original
bounded starting sites and terminals within two of the current
center in \(j\)-coordinates, any path with excess \(E\) in \(D^0\)
satisfies
\[
             \sup_{0\le u\le1}|X_u|\le C(1+\sqrt E).                 \tag{6}
\]
The original region may be enlarged by a fixed constant for small
\(j\). Choose \(R_1\) large enough for \(E=0\) in either field.

We now define a *local test* of the \(j\)-shell, using only the field
on that shell and \(z_j\). Its constants \(C_1,C_2,R_2\) can be fixed
independently of the large reward \(B\) below. Use \(L(p,q)\) for
the shell cost on its full interval \([1/2,1]\). The requirements are

1. \(L(p,q)\ge K_{\rm kin}(p,q)-2B-C_1(1+|p|+|q|)^\epsilon\)
   for all endpoints.
2. \(L(p,q)\le -2B+C_2\) for \(|p|,|q|\le R_1\).
3. All geodesics across the shell with \(|p|,|q|\le R_2\) share
   a common point at depth \(3/4\).

The test is measurable by compactness, as in *Selected endpoints*.
For an eligible level satisfying these requirements the level is
successful at \(x\), meaning the condition of §1 with \(x\) replacing
\(x_*\). Indeed on a \(D^0\)-optimizer the shell endpoints are bounded
by \(R_1\), so the true cost is at most the comparison cost minus
\(2B-C_2\). For any true optimizer replace its shell segment by the
chord with the same ends \(p,q\). The resulting excess in \(D^0\)
is at most \(C_2+C_1(1+|p|+|q|)^\epsilon\). By (6), both endpoints
are bounded by some fixed \(R_2\) chosen from this inequality.
This proves the claim without any dependence of \(R_2\) on \(B\).

## 4. Forcing the local test and preserving the terminal

We describe changes applied only on a level with \(B_j\le C_0\).
For this paragraph let \(X\) be any old geodesic on the shell
with endpoints in the disk of radius \(R_1\). Write \(u=5/8\),
\(v=7/8\). The old geodesic stays in a fixed disk with a uniform
square-root modulus by the correction bound and cuts at one and
two points. We give it rewards exactly \(B\) apiece on two short
packets \([u-2d,u-d]\), \([v+d,v+2d]\) with \(d<1/64\). All paths
receive between zero and \(B\) on each, and a positive reward requires
a visit to a prescribed small disk about \(X_u\), respectively \(X_v\).

The first local requirement of §3 follows immediately with \(C_1\)
depending only on the old bound. For the second, connect the chosen
ends to \(X\) by depth \(v+2d\) and from depth \(u-2d\), keeping
the middle of \(X\). These connectors have lengths bounded below,
and the kept ordinary geodesic has endpoints bounded and duration
bounded below. This gives \(C_2\) independent of \(d,B\). Fix
\(R_2\) now as in §3 and repeat for ends in this larger disk with
constant \(C_3\) in place of \(C_2\). Thus every new optimizer for
these ends has bounded old action, independently of \(B,d\).
In particular it has a uniform position bound and square-root
modulus by the same cuts. Taking \(B\) sufficiently large, every
such optimizer must receive a positive reward on **each** packet,
since its old action is bounded below. Fix this \(B\).

Here is the only probabilistic geometric requirement used in this
step. Given any \(\eta>0\), for some \(\delta>0\) except with
probability \(\eta\) the following holds simultaneously for the
old geodesics \(X\) just described. Every old geodesic on \([u,v]\)
whose two endpoints are within \(\delta\) of those of \(X|_{[u,v]}\)
agrees with it at depth \(3/4\). To see uniformity, if this fails
along \(\delta\downarrow0\), take a converging subsequence of the
laws and couple for local uniform convergence of the fields. Restrict
the correction coefficients to a fixed large bound, losing arbitrarily
little probability. Any sequence of offending paths then has compact
subsequences by the position and modulus estimates. The limits are
geodesics by the finite-partition equalities. The limiting second path
must coincide with the restriction of the first by no remeeting,
since \([u,v]\) is strictly interior. Consequently the uniform path
distance between the two restrictions tends to zero on such
violations, in probability. But if they differ at \(3/4\), they must
be disjoint on a fixed closed interval in \((u,3/4)\) or on one in
\((3/4,v)\), since meetings on both sides force equality in between.
The uniform no-twins estimate of *Midpoints* on these intervals
excludes this with probability tending to one as the distance tends
to zero. This proves the requirement.

Choose \(d\) sufficiently small for the two square-root moduli above
to move paths by at most \(\delta/8\) over \(2d\). Use a finite mesh
in the fixed position disk to choose centers within \(\delta/8\)
of \(X_u,X_v\). On each packet take a reward of rate \(B/d\) in
the corresponding disk of radius \(\delta/3\), zero elsewhere,
with the multiplier \(\lambda\) furnished by §2. Use **one** Gaussian
representation for the whole shell, in its own duration units,
changing these rates by the fixed time and uniformly bounded cost
conversion. The disk of endpoints in §2 is chosen to include the
radius-\(R_1\) disk in the present coordinates. The old \(X\)
receives the full rewards. The new optimizers with ends within
\(R_2\) are within \(\delta\) of \(X\) at \(u,v\) by the visit
and modulus bounds. Their intervening segments are old geodesics
since the change there is zero. This proves the third local
requirement.

For every deterministic grid center \(z_j\) this gives a list of
at most \(P<\infty\) possible maps on the Gaussian input, independent
of the choice of path. The maps correspond only to the two mesh
centers for the reward disks. All choices of \(z_j\) at a level use
the same original Gaussian representation. Apply (3) with failure
\(\eta/P\) to each map and take a common \(K\). For fixed \(j,z_j\)
call the geometric requirement and these density cutoffs the shell
checks. They fail with probability at most \(2\eta\). Use independent
representations on different shells. For a fixed deterministic
sequence of centers the shell checks are independent.

Suppose \(j\) is eligible at \(x_*\), \(B_j\le C_0\) and its shell
checks pass. The chosen minimizing path has its shell endpoints
within \(R_1\) by (5)–(6) for the original field. Take it as \(X\)
in the construction. At any finite number of such levels we may
make these changes simultaneously using the **old** path. Its
total reward is the sum of all the maxima \(2B q(s_j)\), and no
other path can earn more. Thus the original pair and path still
minimize, no new minimizing pairs appear, and the selected terminal
remains precisely \(x_*\).

## 5. Counting the changes

Fix \(C_0\) sufficiently large and \(\eta\) sufficiently small that
outside an event of probability \(C e^{-c n}\), every possible
\(x\) in the original disk has at least \(n/2\) indices in \([n,2n]\)
which are eligible, have \(B_j(z_j(x))\le C_0\), and pass the shell
checks. These constants can be chosen in that order. Indeed for
a fixed deterministic sequence of centers the \(B_i\) are independent.
Each \(i\le4n\) can spoil (4) or the bound at \(j=i\) for at most
\[
  \mathbf1_{\{B_i>C_0\}}(2+4\epsilon^{-1}\log_2(B_i/C_0))
\]
indices. The exponential moment at any fixed argument tends uniformly
to one with \(C_0\). The number of center sequences through \(4n\)
is only \(\exp(O_M(n))\) by the grid-bisector count of *Selected
endpoints*, §4. For \(i>4n\) take the union over all
\(\exp(O_M(i))\) individual centers, using the stretched exponential
tails at threshold \(C_0 2^{\epsilon(i-2n)/2}\). The independent shell
check errors are handled by the same sequence count and the binomial
bound. This proves the assertion.

Choose a fixed spacing \(L\) so large that
\[
                 C_0+C_A B\le C_0 2^{\epsilon L/2}.
\]
Within a single residue class modulo \(L\), changing any subset of
the good shells just described leaves **all eligibility indicators**
unchanged in that class. Indeed \(x_*\) and all its centers are
unchanged. The test (4) omits its own shell, and each modified shell
passes the threshold for all the other indices in the class both
before and after the change. The local tests of §3 are unchanged
at all unmodified indices in the class.

For that class let \(\mathcal P\) denote the indices in the block
which are eligible at the selected terminal and pass the local test.
They are all successful by §3. Put \(a=1/(2L)\). Except for the
exponential error, some residue class has at least \(a n\) good
indices. Fix a class and let \(E\) be the event that it has that
many and \(\#\mathcal P\le k\), for \(k=\lfloor\delta_0 n\rfloor\)
and \(\delta_0>0\) sufficiently small. On \(E\) there are at least
\(\binom{\lfloor an\rfloor-k}{k}\) subsets \(S\) of \(k\) good
indices outside \(\mathcal P\). For every such choice the resulting
output has precisely \(\mathcal P\cup S\) as its new test set in
this class.

For a fixed \(S\), split the corresponding part of \(E\) by the
grid centers and the map indices chosen at those \(k\) shells, with
measurable tie rules. By independence and (3), its image measure
for each fixed choice is bounded by \(K^k\) times the original
measure, supported where the new test set contains \(S\) and has
cardinality at most \(2k\). For each output the grid centers of
the changed levels are already determined by its selected terminal,
so summing over them costs nothing. The map choices cost at most
\(P^k\). On summing over \(S\), each output is counted for at most
\(\binom{2k}{k}\) subsets. We obtain
\[
    \binom{\lfloor an\rfloor-k}{k}\,\mathbb P(E)
                           \le (KP)^k\binom{2k}{k}.
\]
Choosing \(\delta_0\) small after all the other constants gives
\(\mathbb P(E)\le C e^{-c n}\). Sum over the fixed residue classes.
This proves (1).
