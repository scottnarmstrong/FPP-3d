# A common point at a selected endpoint

Here is a way to use the cone estimate at a terminal position chosen
by the optimization itself. Cutting off a large number of potential
positions by a direct union bound would lose the estimate. Instead
we lower the cost on two small portions of the final slab, paying
bounded Gaussian energy, and control the number of possible locations
of the **new** minimizer.

Use the compact family of ordinary directed limits, in standard
deviation units. We assume the inputs and results of *Midpoints*
and *Rays*, Content (`content.tex`),
Overlap (`overlaps.tex`) and [Bundle](../modes/bundle.md),
including its Theorem 5 on exact potential shifts. In particular
\[
 q(1)=1,\quad W(s)^2=s q(s),\qquad
 c(t/s)^\sigma\le q(t)/q(s)\le C(t/s)^\rho
       \quad(0<s\le t),\qquad 0<\sigma\le\rho<1/3 .
\]
All assertions are conditional on these inputs.

## 1. Statement

Fix a compact set of allowed pairs \((a,x)\) of starting and
terminal positions on \([-1,0]\) and a proper lower semicontinuous
price on this set, possibly joint in the two positions. They can be
random independently of this layer. Select measurably a minimizing
pair for the price plus \(D_{-1,0}(a,x)\) by a rule using only this
layer and the given data. Write \(x_*\) for the winning terminal
position.

**Theorem 1.** Almost surely for each \(M<\infty\), arbitrarily
close to time zero, there is a point through which **all** geodesics
from \((-1,a)\), \(|a|\le M\), to \((0,x)\), with \(x\) in some
open neighborhood of \(x_*\), pass. The neighborhood can shrink
with the point. In particular near \(x_*\)
\[
                     D_{-1,0}(a,x)=U(a)+V(x)
                                   \qquad(|a|\le M).                 \tag{1}
\]
There is a symmetric assertion at the starting position.

**Corollary 2.** On the same field let a countable list of compact
initial price experiments be given, independently of \([-1,0]\).
All their output profiles at zero have the same set of local minima,
and in a neighborhood of each such point their differences are
constant. This remains true after adding the **same** continuous
function \(g\) to each output before looking for local minima, if
\(g\) is independent of the layer jointly with the initial data.
One can restrict the terminal plane to any fixed closed set.
One can also include the stationary height and all fixed Busemann
slopes in a prescribed countable set.

Indeed take compact terminal tests given by balls from a countable
base intersected with the closed set. For continuous outputs with
the indicated additive price the minimum site in each such compact
test is unique almost surely. This uses the fixed priced uniqueness
input, or the separated thin layer argument in
Response (`response.tex`), §2. For lower semicontinuous
initial prices one can first evolve through half of the duration,
then exhaust compact initial disks on the remaining half, since
the propagated price is continuous. The same exhaustion works
with a stationary price by independence and kinetic confinement.
Thus each local minimum is selected in one of countably many
experiments. Apply (1) at each such selection and use the minimum
over \(a\). This proves the corollary. In using stationary prices,
on every compact terminal disk a sufficiently large initial disk
preserves the actual values simultaneously, by sublinear growth
after removal of the slope.

In particular restriction to arbitrarily short terminal slabs
preserves the *unordered* local minimum positions and their
individual profile germs modulo constants. For this statement use
composition with the evolved prices at the earlier end of each
such slab, taking a countable sequence of durations decreasing to
zero and comparing with a point source in the slab. This does not
give a labeling of the minima measurable in the intersection of
the slab sigma fields. The minimizer on a specified disk generally
uses the constants discarded in (1).

## 2. Many scales with ordinary controls

Condition on the prices and take all their supports, and the
starting disk in the conclusion, within radius \(M\ge1\). Use
depth \(t\) for time \(-t\). Put \(s_j=2^{-j}\), \(W_j=W(s_j)\).
Use the grid \(W_j\mathbb Z^2\) of possible centers, including
points out to radius \(M+2\), and let \(z_j(x)\) be a nearest
center for \(|x|\le M\) with ties resolved in a fixed order.
Discard any fixed number of initial indices as necessary. The
coordinate system at \((j,z)\) has center \(z\) and units
\(s_j,W_j,q(s_j)\). Write \(T=2^j\) in these units.

We first establish the following simultaneous control. Fix
\(0<\epsilon<\min(\sigma/10,(1-\rho)/10)\). With a sufficiently
large deterministic constant \(C_0\), almost surely for all large
\(n\), at every \(|x|\le M\) all but at most \(n/4\) indices
\(1\le j\le n\) satisfy, in the coordinates at \((j,z_j(x))\),
\[
  |D(u,v;p,q)-K(u,v;p,q)|
       \le C_0 b^{\rho+2\epsilon}(1+|p|+|q|)^\epsilon
       \quad(0\le u<v\le b,\ 1\le b\le T),                         \tag{2}
\]
where \(D(u,v;p,q)=D_{-v,-u}(q,p)\) in the indicated units and
\(K=|q-p|^2/(2(v-u))\).

Here are details on uniformity over centers. For each fixed \(y\)
use the ordinary correction bound of *Rays*, §2, on the shells
\([s_i/2,s_i]\), centered at \(y\) in the units of \(s_i\),
\(i=0,1,\ldots\). Take coefficients \(B_i(y)\ge1\) measurable
in the respective shells, independent in \(i\), of uniform
stretched exponential tail, controlling all subintervals and
all positions with weight
\((1+|p|+|q|)^\epsilon\) in those coordinates. We may instead
take the logarithmic weight of *Rays*, which we do before changing
centers.

For any large fixed \(C_1\) let an index \(j\) pass at \(y\)
when \(B_i(y)\le C_1\,2^{(\epsilon/2)|j-i|}\) for all \(i\).
The chance of more than \(n/4\) failures at a fixed \(y\) is
at most \(\exp(-A n)\) for any specified \(A\), increasing
\(C_1\). Indeed for \(i\le2n\) the number spoiled by \(i\)
is at most
\[
 \mathbf1_{\{B_i>C_1\}}
       \big(2+4\epsilon^{-1}\log_2(B_i/C_1)\big) .
\]
Its exponential moment at any fixed argument tends uniformly
to one. For \(i>2n\) the stretched exponential tails give a
summable bound smaller than \(\exp(-2A n)\) for a failure at
any \(j\le n\), for large \(n\). Use a net of mesh \(W_n\) on
the disk and a union bound, then Borel–Cantelli. The net has
only exponentially many points by the power bounds.

Given \(x\), use a nearest net point \(y\). For all \(j\le n\)
the distance of \(z_j(x)\) from \(y\) is \(O(W_j)\). Changing
from \(y\) to these centers and expressing the positions at
scale \(j\) adds at most a polynomial in \(1+|i-j|\) to the
logarithmic weights, up to multiplication by
\(C(1+|p|+|q|)^\epsilon\). Absorb this polynomial into
\(C2^{(\epsilon/2)|i-j|}\). In the \(j\) coordinates each
shell piece therefore has correction bounded by
\[
 C\,2^{\epsilon |i-j|+\rho(j-i)_+-\sigma(i-j)_+}
                  (1+|p|+|q|)^\epsilon .
\]
For an interval ending by depth \(b\ge1\) the coefficient sum
is at most \(C b^{\rho+\epsilon}\). To glue, split the chord
and then a minimizing path at shell boundaries. With
\(R=\max(|p|,|q|)\) and \(X\) the largest position norm at a
split or an additional cut, the kinetic excess gives
\[
       (X-R)_+^2/(2b)\le C b^{\rho+\epsilon}(1+X)^\epsilon .
\]
This proves \(X\le C(1+R+b)\). Substituting it gives (2).
One may first use intervals strictly away from depth zero and
then continuity in the time endpoints. All constants in (2)
are fixed before the subsequent tests.

### Consequences at a good center

Take a path of excess at most \(E\ge0\) relative to its own
endpoints on \([0,T]\), with terminal position \(p\) at depth
zero and initial position \(a\) at depth \(T\), both coming
from the original bounded region, enlarged by a fixed unit if
needed. Then \(|p-a|/T\le C_M\) by the power bounds. If \(X_u\)
is its position at depth \(u\), put \(V_b=(X_b-p)/b\).
On the dyadic chain \(b=T,T/2,\dots,2\), the velocity
comparison for (2) gives
\[
    b\,|V_b-V_{b/2}|^2/2
       \le E+C b^{\rho+3\epsilon}
        (1+|p|+\max_i |V_{2^i}|)^\epsilon .
\]
Sum the square root bounds downwards. Since \(\rho+3\epsilon<1\),
absorption yields
\[
                  |V_1|\le C(1+\sqrt E+|p|^{\epsilon/2}).
\]
Cutting also within \([0,1]\) gives
\[
      \sup_{0\le u\le1}|X_u-p|
                          \le C(1+\sqrt E+|p|^{\epsilon/2}) .        \tag{3}
\]
Indeed the excess above interpolation squared is bounded by
\(C E+C(1+|p|+|V_1|+\sup|X_u-p|)^\epsilon\). In particular
a path of bounded excess visiting the unit disk within this
last slab ends in a fixed bounded disk. If \(|p|\) and \(E\)
are bounded, all such paths have a uniform square-root modulus
on \([0,1]\), by cutting at two arbitrary depths and bounding
the kinetic contribution there by (2). The bound on their
excess on a subinterval by \(E\) follows by replacing that piece.

## 3. Two changes in a terminal slab

The following constants are chosen in the order described,
independently of \(j\). Put \(u=5/8,\ v=7/8\) in the coordinates
of a candidate scale, and use short dyadic packets
\[
                          [u-d,u],\qquad [v,v+d]
\]
of length \(d<1/16\). They lie in a single shell, disjoint
from the packets at every other scale. We will give a reward
of at most \(B\) on each packet. The reward is confined to the
unit disk. We require that the old geodesic between the two
zero positions on each packet can receive a reward of at least
\(B-1/2\) on it. Changed costs are computed by minimizing old
action minus the two rewards on each path.

First consider deterministic consequences of such a change.
Assume (2), and suppose the old selected terminal point is
within one in the current coordinates. At the old pair keep
the geodesic until depth one, then use both zero-to-zero
trials and ordinary optimal connectors to them and to the
old endpoint. The old excess of this trial is at most \(C_2\)
by (2), (3) and the positive lower bound on the three connector
lengths. This constant is independent of \(B,d\). Thus every
new optimizer, even allowing the endpoints to change, has old
excess at most \(C_2+1\) in the original priced experiment.
It receives at least \(2B-C_2-1\), so visits both packets in
the unit disk if \(B>C_2+1\). By (3) its terminal position
therefore has norm at most a deterministic \(R\), independent
of \(B,d\).

For **every** fixed pair with prescribed original start in the
disk of radius \(M\) and terminal position of norm \(\le R+1\)
in these coordinates, repeat the comparison with the old
geodesic to those ends. Take \(j\) sufficiently large that the
new terminals fit the fixed enlargement in (3). There is again
a bound \(C_3+1\) for the old excess of any changed geodesic,
uniformly in these pairs and in \(B,d\). Fix
\(B>\max(C_2,C_3)+2\). Every such geodesic receives a positive
reward on both packets. If the rewards are confined to a disk
of radius \(\delta/2\), and \(d\) is sufficiently small depending
on \(\delta\), (3) and the square-root modulus put the positions
at \(u,v\) in the disk of radius \(\delta\). Between \(u\)
and \(v\) the changed geodesic is an ordinary old geodesic.

Now fix any desired small failure probability \(\eta>0\).
Choose \(\delta\in(0,1)\) small enough that, except with
probability \(\eta\), all the old geodesics between the two
radius-\(\delta\) disks at \(u,v\) pass a common interior
point. This follows uniformly from the cone proposition of
*Rays*, §3. In detail change to a fixed small time unit
\((v-u)/(8R_1)\) in the current coordinates, with \(R_1\)
large enough for the failure probability. The deeper disk is
at depth \(8R_1\) in these units. The power bounds give a
uniform positive allowable radius in the original coordinates
for this fixed \(R_1\). The test for the common point can be
made using only \([u,v]\), by asking for its stated conclusion.
Next take \(d\) sufficiently small for the modulus just used
and also so the old geodesic on each packet between its center
positions stays in the disk of radius \(\delta/2\), except with
probability at most \(\eta\), by the ordinary motion bound.

### Implementing the reward

Use the Gaussian representation of Bundle independently on each
packet, in the packet's own units of time, space and cost.
Write \(F\) for the base field, \(W\) for its conditional
standard Gaussian input and \(G=B_b(F,\sqrt{2b}\,W)\) for the
ordinary field on the packet. Use these \(G\)'s for the
original field. For the other intervals use ordinary independent
layers, composing across the packets. One can equivalently
attach these variables to the original field by independent
conditional sampling on its packet restrictions. This is
available simultaneously at all the indicated scales.

The two zero-to-zero optimizers in \(F,G\) at any fixed packet
center agree for a fraction at least \(1-1/(2B)\) of the
packet, except with probability at most \(\eta\), on choosing
the mass time \(b>0\) small. This is uniform in the law by
Overlap, Theorem 1, and Content, Theorem 1. Indeed the expected
deficit in the unit trip is
\[
          \int \mathfrak m(1-e^{-b\mathfrak m})\,d\nu_{Z,Z}
                  \le C b^\tau
\]
for a small \(\tau>0\), by the uniform \(1+\tau\) mass moment.
Here \(Z\) is the cost of the unit trip. Use spatial translation
invariance for any center.

For each fixed scale and center shift the Gaussian inputs on
its two packets. In packet coordinates on each choose the
direction
\[
   h(t,y)=-{B q(s_j)\over \sqrt{2b}\,q(ds_j)}
       \mathbf1_{\{y=\gamma_F(t)\}}
       \mathbf1_{\{y\text{ is in the reward disk}\}},
\]
where \(\gamma_F\) is the base geodesic between the center
positions and the reward disk has the radius \(\delta/2\)
in the \(j\) coordinates. This is a fixed direction given
\(F\). The graph vector is available for any prescribed
position by translation, or by the overlap approximation of
prescribed trips by the countable graph list. Its Hilbert
norm is bounded by a fixed constant since \(d\) is fixed.
By Bundle, Theorem 5, the translated field has exactly the
same finite-action class and every action changes by the
integral of this potential, simultaneously. On scaling back,
the reward is at most \(B\) per packet and the indicated
old trials receive at least \(B-1/2\) on the success events.
This construction does not use a shift on a whole spatial disk,
whose graph norm need not be finite.

Include in the tests that the sum of the two \(W(h)\)'s has
absolute value at most a fixed \(C_4\), with failure probability
at most \(\eta\), possible by the deterministic norm bound.
Writing \(\mathcal T_{j,z}\) for the shift on this enlarged
space, translation of the conditional Gaussian measure shows
that for **any** event \(A\) contained in these tests,
\[
             \mathbb P(\mathcal T_{j,z} A\mid\mathcal F_{-s_j})
                  \ge c_4\mathbb P(A\mid\mathcal F_{-s_j}),          \tag{4}
\]
where \(\mathcal F_{-s_j}\) contains the original field up to
time \(-s_j\) and the given prices. The constant \(c_4>0\)
does not depend on the center or scale. Indeed the ratio of
Gaussian densities for the translation is
\(\exp(-\sum W(h)-\sum\|h\|^2/2)\) on the old variables.
The map on inputs is invertible given the base fields.
All the operations are made independently of the earlier
slabs. Equality or inequality of conditional probabilities
can also be read after multiplying by an arbitrary bounded
nonnegative function of \(\mathcal F_{-s_j}\).

## 4. Paying for the choice of cell

For any fixed scale and center the packet and common-point
tests of §3 have failure probability at most \(6\eta\), and
for any deterministic sequence of centers these tests are
independent in \(j\). This uses the disjoint shells, including
the independent Gaussian inputs. Almost surely for every large
\(n\), at every possible terminal \(x\) in the original disk,
at most \(n/4\) indices \(j\le n\) fail these tests at
\(z_j(x)\), provided \(\eta\) was chosen sufficiently small.
Indeed there are at most exponentially many sequences of
nearest centers up to \(n\). The vertical and horizontal grid
bisectors at the \(n\) scales partition the disk into rectangles
and their faces and vertices, with
\(O((1+\sum_{j\le n} W_j^{-1})^2)\) pieces, using fixed
coordinate tie rules. Take a union bound with
\(2^n(6\eta)^{n/4}\) per sequence and apply Borel–Cantelli.
Together with §2, at the actually selected \(x_*\) at least
\(n/2-O(1)\) indices satisfy both sets of requirements. Call
the resulting event at a single index \(A_j\), and split it
into disjoint events \(A_{j,z}\) by the selected center.

For each \(j,z\), the image of \(A_{j,z}\) under the shift of
§3 is contained in an event \(B_{j,z}\) on the ordinary field
in which the selected terminal position is within \(R W_j\)
of \(z\) and all the geodesics from the prescribed starting
disk to the disk of radius \((R+1)W_j\) at \(z\) pass a common
point at depths in \((u s_j,v s_j)\). These statements are
about the shifted optimizer, chosen by the same measurable rule.
All changed optimizers satisfy the estimates of §3. Events for
the exact potential shift need hold only for a countable family
of fixed center choices. For measurability of the common-point
test one can use compactness of the geodesic family and test
for zero diameter of all their positions at some time on one
of countably many compact subintervals of the open depth range.

The multiplicity of the events \(B_{j,z}\) is bounded by a
constant depending on \(R\) by the location of their selected
terminal point. Let \(B^{(m)}\) be the assertion in Theorem 1
with a common point of depth less than \(2^{-m}\). For
\(j\ge m\) sufficiently large, \(B_{j,z}\subset B^{(m)}\).
Thus (4) and summation over the grid give
\[
       \mathbb P(B^{(m)}\mid\mathcal F_{-s_j})
                   \ge c\,\mathbb P(A_j\mid\mathcal F_{-s_j}).       \tag{5}
\]
The bound on the multiplicity concerns outputs. The number of
possible original locations may grow exponentially in \(j\).

Finally \(B^{(m)}\) belongs to the field generated by the
increasing union of the \(\mathcal F_{-s_j}\), since costs up to
the terminal plane are recovered by continuity. If \(E\) is its
complement, then
\(\mathbb P(E\mid\mathcal F_{-s_j})\to\mathbf1_E\) in first mean.
Multiplying (5) by this conditional probability and integrating
gives \(\mathbb P(A_j\cap E)\to0\). The positive lower frequency
of the \(A_j\)'s proved above forces \(\mathbb P(E)=0\) by
Cesàro averaging and Fatou's lemma. Intersect over integer
\(m,M\). This proves the theorem.
