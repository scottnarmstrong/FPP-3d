# Record selection and row comparison

Theorems `actual_change_row` and `redrawn_change_row` in `FPP3.Prism.ChangeRow`
give the finite row estimate for the actual cone prices. They allow an
arbitrary finite record measurable on the whole white noise space.

Fix a plane at depth \(t\), and let \(m\) denote the information in the
medium through depth \(t+12\). For each record \(i\) use the version
\[
 q_i=\min\{1,\max\{0,\mathbb P(D=i\mid m)\}\}.
\]
Clipping leaves both the integrals and the entropy unchanged. While
\(D\) may depend on the future, the experiment for each fixed record
is measurable in \(m\) and its auxiliary Gaussian samples. Thus
multiplying the test by the indicator of \(D=i\) and integrating is
equivalent to weighting by \(q_i\). The orthogonal Gaussian involution
then identifies the discrepancy with the likelihood gap in
[the finite transport argument](InformationTransport.md).

At remaining variance \(p=2^{-k}\), use cuts
\[
  t-4r_k\le E_k\le B_k\le A\le t+10,\qquad W\le4r_k.
\]
Let \(X_k\) be the price with cut \(E_k\) minus the price with cut
\(B_k\), divided by \(\sqrt{p r_k}\). The reference \(X_k^*\)
keeps the selected record and the coarse state at \(A\), but completes
the innovation independently. For a one-Lipschitz \(\psi\) vanishing
at zero, a set \(J\subseteq\{0,\dots,K-1\}\) and \(\tau>0\), we have
\[
 \sum_{k\in J}\left|\mathbb E\psi(X_k)-\mathbb E\psi(X_k^*)\right|
 \le 8I(D;m)/\tau+ K(\pi/2)^2 L\tau .
\]
Here \(L\) is four times the strip energy bound at unit scale
with width parameter four. It has no dependence on the number of cells
or the size of the record alphabet. In the proof the mass-weighted
term sums to one and the entropy term sums to \(I(D;m)\).

The same bound holds after redrawing an arbitrary subset of the
coordinates in \((E_k,B_k]\). In the innovation representation this
is a splice with a fresh Gaussian vector. Averaging the transformed
test over the new coordinates preserves its squared Lipschitz bound.
It also preserves its reference mean exactly. The redrawn variable on
the actual side uses precisely the strip sample of [the saving
estimate](TripSaving.md).

The row comparison controls values. The separate estimate for the
sum of the contact regrets over different rows remains open in Lean.
