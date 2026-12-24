# Stability of local minima and the spatial exponent

Let \(H=H_D\) be the stationary height, and \(m(r)=\mathbb E|H(re)|\)
for a unit vector \(e\). Assume the inputs of Signs (`signs.md`)
and the uniform smooth score bounds of Frequencies (`frequencies.tex`),
§2, with Scores (`scores.tex`), Theorem 1. We need the
all-finite-moment form of the score estimate at fixed smooth compact
bumps in the changed units. This is the small-test estimate in the
proof of Scores, with the uniform powers as detailed in Frequencies.
In particular no exact scaling is assumed.

Put
\[
     \theta^-=\liminf_{r\downarrow0}\frac{\log m(r)}{\log r},
     \qquad
     \theta^+=\limsup_{r\downarrow0}\frac{\log m(r)}{\log r}.
\]
For a fixed nonempty compact set \(K\) in the plane, \(0<\beta\le1\),
and \(M>0\), write
\[
   E_{\beta,M}=\{x\in K:\ H(y)\ge H(x)-M|x-y|^\beta
                                            \text{ for all }y\in K\}.
\]
This is exactly the set of possible global minimizing sites on adding
**any** function with Hölder seminorm of order \(\beta\) at most \(M\).
In one direction compare a minimizer to \(y\). Conversely use the
function \(M|y-x|^\beta\).

**Theorem 1.**

1. If \(\beta>\theta^+\), the set \(E_{\beta,M}\) has finite
   expected cardinality for each \(M\). Almost surely every
   \(x\in\bigcup_M E_{\beta,M}\) satisfies
   \[
       \liminf_{\substack{y\to x\\ y\in K,\ y\ne x}}
           \frac{H(y)-H(x)}{|y-x|^\beta}=+\infty .                   \tag{1}
   \]
   In particular the set of local minima on \(K\) is unchanged
   simultaneously by all additions of Hölder regularity \(\beta\),
   including additions depending on the sample.
2. If \(\beta<\theta^-\), almost surely \(E_{\beta,M}=K\) for all
   sufficiently large \(M\). For any fixed \(M>0\) the same holds
   on all sufficiently small compact subsets of \(K\), computing
   the sets relative to the subset.

The high-regularity conclusion is simultaneous on an exhaustion
of the plane by compact disks. The low-regularity conclusion uses
the usual increment modulus. At a power law with spatial exponent
\(\theta\), this gives a transition from all to finitely many
possible sites at \(\beta=\theta\), without a claim about equality.

## 1. Directional comparison

Take separated closed disks \(U,V\) of radius \(\le r/20\)
whose centers are at distance at least \(r/3\), both meeting \(K\).
Let \(h_U,h_V\) be the minima on their intersections with \(K\).
Put \(A_U=\{E_{\beta,M}\cap U\ne\varnothing\}\).
For any \(p>1,\ \delta>0\),
\[
  \mathbb P(A_U,\ |h_V-h_U|\le\delta)
       \le C_p\,{\delta\over m(r)}
                         \mathbb P(A_U)^{1-1/p}.                  \tag{2}
\]
Use a smooth bump \(f\) equal to \(-1\) on \(U\), zero outside a
concentric disk of radius \(r/4\), and taking values in \([-1,0]\).
It is a translate and rescaling of one fixed bump. Its score \(S\)
satisfies
\[
        \|S\|_p\le C_p/m(r),\qquad \mathbb E D_f G=\mathbb E[G S]
\]
for smooth cylinders by the input in units \(W(s)=r\),
since \(q(s)\asymp m(r)\). Anchoring is implicit in this formula.

The translated laws \(\mu_t\) of \(H+t f\) modulo constants have
derivative \(S\mu_0\) in total variation at zero. In fact denote
the translations on anchored functions by \(T_t\). Integration
of the formula against translated smooth cylinders gives the
measure identity
\[
              \mu_t-\mu_0=\int_0^t(T_s)_*(S\mu_0)\,ds .
\]
First it gives continuity in variation of \(\mu_t\), then the
same for \((T_t)_*(S\mu_0)\) by approximating \(S\) in first norm
by bounded smooth cylinders. This justifies the derivative for
arbitrary bounded measurable tests.

Under \(T_t\), for \(t\ge0\), \(A_U\) is preserved once true,
since a candidate in \(U\) is lowered as much as any other
site. The difference \(h_V-h_U\) increases by exactly \(t\).
Take a smooth nonnegative increasing function \(\phi\) bounded
by \(4\delta\), with derivative one on \([-\delta,\delta]\).
The forward differences of
\(\mathbf1_{A_U}\phi(h_V-h_U)\) are nonnegative. By Fatou and
the derivative in variation,
\[
      \mathbb P(A_U,\ |h_V-h_U|\le\delta)
        \le \mathbb E[\mathbf1_{A_U}\phi(h_V-h_U)S].
\]
Apply Hölder's inequality to prove (2).

## 2. Counting possible minimizers

Let \(N_r\) be the maximal cardinality of an \(r\)-separated
subset of \(E_{\beta,M}\), using distance at least \(r\).
It is measurable by compactness, and \(N_r\ge1\). Given a
maximal such packing, every candidate lies within \(r\) of
some member. In an \(r/2\)-packing, at most \(N_r\) members
are within distance strictly less than \(r/4\) of the former
packing. Each remaining member therefore has another candidate
at distance in \([r/4,r]\).

For these latter pairs use a grid of mesh \(r/100\) covering a
fixed disk about \(K\). Put disks of radius \(r/80\) at the
grid points. Their two covering centers have separation at
least \(r/5\) and at most \(2r\). Apply (2) with scale \(r/2\)
and use \(m(r/2)\asymp m(r)\). Each disk covers at most one
member of the \(r/2\)-packing, and there are constantly many
second disks per first disk. For each pair covering candidates
the corresponding minima differ by at most \(M(3r)^\beta\),
by testing either candidate against all points of the other
disk. Also
\[
                \sum_U\mathbb P(A_U)\le C\mathbb E N_r
\]
by covering with the original packing and bounded grid multiplicity.
Summing (2) and applying Hölder over \(O_K(r^{-2})\) disks gives
\[
   \mathbb E N_{r/2}
     \le \mathbb E N_r+
       C_{K,p} M\,{r^\beta\over m(r)} r^{-2/p}
                                    (\mathbb E N_r)^{1-1/p}.        \tag{3}
\]
If \(\beta>\theta^+\), choose \(p\) large so the coefficient
is summable on the dyadic sequence. Use \(\mathbb E N_r\ge1\)
and iterate to bound the limiting expectation. The same proof
works whenever the coefficient in (3) is summable.

For (1), exhaust integer \(M\). If \(x\in E_{\beta,M}\) and
\(L>M\) is an integer, the minimum of
\(H(z)+L|z-y|^\beta\) on \(K\) at \(y=x\) is uniquely attained
at \(z=x\). For every \(y\) all its minimizers are in the
same finite set \(E_{\beta,L}\), so for \(y\) sufficiently
near \(x\) the minimizer is still \(x\). Test \(z=y\) and let
\(L\) grow. A local minimizer after adding any Hölder function
belongs to some \(E_{\beta,M}\) by compactness and boundedness
away from its local neighborhood. Thus all the local minimizing
sets agree.

For \(\beta<\theta^-\), choose \(\beta'>\beta\) below
\(\theta^-\). The moment bounds of *Rays* imply
\(\|H(x)-H(y)\|_p\le C_p m(|x-y|)\le C'_p |x-y|^{\beta'}\)
on compact sets. Kolmogorov continuity with sufficiently large
\(p\) gives a Hölder exponent strictly above \(\beta\). This
proves part 2.

## 3. Comparing two profiles with unequal orders

Let \(H_1,H_2\) be two stationary profiles, in any coupling,
with \(\theta_1^+<\theta_2^-\). Almost surely on the whole
plane, or on a prescribed line,
\[
       \operatorname{LocMin}(H_1+aH_2)
                  =\operatorname{LocMin}(H_1)\qquad(a\in\mathbb R).
                                                                    \tag{4}
\]
Use any intervening \(\beta\) and the two parts of Theorem 1.
The same holds after adding a common smoother price. In particular
if the uniform indices differ, the two extremal laws in *Pulses*
in increasing order obey (4) under **every** coupling, subject
to their stated small-time extremal orders.

For independent profiles on the plane the two individual local
minimum sets are almost surely disjoint. They are countable by
Theorem 1, and neither contains a fixed point with positive
probability, by Fubini and stationary increments. The same
holds on a line. Consequently the following would suffice for
existence. For the two independent extremal profiles, with
positive probability the minimum of \(H_1+H_2\) on a fixed
closed disk is attained in its interior at a point which is
not a local minimum of \(H_1\). Here index 1 refers to the
lower temporal exponent. This is an open comparison.

The conclusions in [Selected endpoints](tips.md) are compatible
with (4). In particular no argument from the mere density or
countability of local minima suffices to establish that open
comparison.
