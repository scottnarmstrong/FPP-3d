# Competitors at a fixed time

Section 1 of *Changing the price of a path at two cuts*, excerpted for Lemma 1.

We use *Centered* for price states, correction estimates, action independence and count drift. We also use the bend and relative discount estimates of *Midpoints* in the formulation of *Comparison*, Section 1. Let \(D\) be exactly scaling with units \(q(r)=r^k\), \(w(r)=r^\xi\), \(\xi=(1+k)/2\). The first lemma only needs the two power bounds.

## 1. Competitors at a fixed time

In a unit state \(P\) with covering count \(M\), ignore the alternative for now. Write \(e\) for the kinetic minimum, \(Z\) for the actual minimum and \(\Gamma\) for its minimizing path. Include the two prices in every action. Use the independent copies of the state, one per trip.

**Lemma 1.** For \(0<u\le1\), the probability of a path of action at most \(Z+u\) which uses a different copy from \(\Gamma\), or differs from it at time \(1/2\) by at least one, is bounded by
\[
                  C u\,(1+\log(2+M/u))^C.                              \tag{1}
\]
The same bound holds for \(\mathbb P(v\le Z\le v+u)\) at every deterministic \(v\).

**Proof.** Set \(H=C_N(1+\log(2+M/u))^{C_N}\), for a sufficiently large fixed \(N\). Outside an event of probability \((u/M)^N\), every path of action at most \(Z+1\) has an end pair \((x,y)\) with kinetic score \(S(x,y)\le e+H\). Write \(z=(x+y)/2\), \(b=y-x\) and \(X(t)=z+(t-1/2)b+R(t)\) for such a path. On the same event
\[
              |R(t)|\le\sqrt H,\qquad
              |R(t)-R(s)|\le \sqrt{H |t-s|}.                           \tag{2}
\]
Indeed the proof of (overall) of *Centered*, with one cut at maximal deviation and no unfilled interval, gives the first two bounds. It applies to arbitrary paths by replacing each piece by the ordinary minimum. Take a further partition with cuts at \(s,t\). In the frame of the covering ball, the endpoints of every piece are confined to an aperture polynomial in the preliminary bound. The simultaneous correction bounds on all subintervals there cost a logarithmic power by the same union over first covering levels. The kinetic excess bounds \(|R(t)-R(s)|^2/(2|t-s|)\). Increase the final power and constant in \(H\).

For any two pairs in one copy with kinetic scores at most \(e+H\), crossing the endpoints and using \(e\) as a lower bound gives
\[
  (x-x')\cdot(y-y')\ge-2H,\qquad
                |b-b'|^2/4\le |z-z'|^2+2H.                          \tag{3}
\]
In each copy take a maximal one-separated set of such chord midpoints and fix a corresponding pair for each. The total number is at most \(C M H^{b_0+C}\), by projecting a dyadic cover with level between \(H\) and \(2H\), where \(b_0\) is the count exponent.

Use a short slot \([1/2,1/2+a]\), with \(a=c H^{-2}\) and \(c>0\) sufficiently small. In the moving frame of each selected chord, take the following deterministic tubes. Their centers have offsets on the \(10^{-3}\) grid throughout the disk of radius \(4\sqrt H\), and their radii are \(1/10\). Call the tube of twice that radius the enlarged tube. On (2), a tube from this list contains the winner throughout the slot, within \(1/20\) of its center. In fact one can take a selected midpoint within one of the winning chord midpoint, and a grid offset within \(1/500\) of the actual offset at the middle. Use (2) and (3) for the subsequent motion. Any competitor in (1) avoids the interior of this enlarged tube throughout the slot. Indeed if the competitor in the same copy is at distance \(D_0\ge1\) from the winner at the middle, its chord midpoint differs by at most \(D_0+2\sqrt H\). Its relative motion from the winner is then at most \(C a(D_0+\sqrt H)+2\sqrt{aH}<D_0/4\). Other copies are separate throughout.

For a fixed tube let \(X\) be the minimum cost of a path using this tube for the whole slot in the specified copy, and \(Y\) the minimum for all paths staying out of the open enlarged tube for the whole slot, including other copies. These are conditionally independent given the slot exterior. The two exterior prices at the slot faces are continuous by positive exposure. Condition also on the data for \(Y\). Change to units giving the slot duration two. The moving ball has radius bounded by a fixed power of \(H\) in these units. The bend failure estimate of *Midpoints*, with grid size a sufficiently large power of \(H\), guarantees the required bend for every unconstrained geodesic on the indicated interior subinterval with endpoints in the ball. We may exclude failures simultaneously on the list at cost \((u/M)^N\), increasing the grid power. The given winner is an optimizer for \(X\) with the required margin and bend, since it is an unconstrained geodesic on this subinterval. Write \(G\) for existence of such an optimizer.

At the selected tube for a pair of competing paths, \(X=Z\) and \(Y-u\le X\le Y\). The relative discount estimate gives for each tube, after averaging the conditional inequality,
\[
      \mathbb P(Y-u\le X\le Y,G)
                    \le C H^C u\, \mathbb P(X<Y).                     \tag{4}
\]
Infinite \(Y\) gives no event on the left. The factor \(q(a/2)^{-1}\) is absorbed in \(H^C\). If the smallness condition on \(u/q(a/2)\) fails, the target bound is trivial by increasing its power. For the scalar interval use \(v\le X\le v+u\) together with \(X=Z\), whence \(Y\ge v\). Retain this latter event and use \(\{X<v,Y\ge v\}\subset\{X<Y\}\).

It remains to sum \(\mathbb P(X<Y)\) over the list. On \(X<Y\), every global winner must use this copy and intersect the open enlarged tube at some slot time. On (2) its chord midpoint differs from the selected one by at most \(C\sqrt H\). Indeed if the difference is \(D_1\), the intersection and (3) give \(D_1\le C\sqrt H+C a D_1\). By packing and the count of grid offsets, the number of such tubes on any realization satisfying (2) is polynomial in \(H\). On failure use the full list size, at most \(CM H^{b_0+C}\). This gives (1) and the scalar bound. \(\square\)
