# Localizing the restricted comparison

Packets 621–647 quantify the replacement of the true interior by conditionally independent interiors in the signed derivative argument of *Braids*.

The gate coupling allows the two spatial regions to depend on the complete exterior. A compact entrance set can be covered by finitely many balls of radius $d/16$ from a fixed countable catalogue. The concentric closed balls of radius $d/4$ contain its $d/8$ neighborhood. When the two entrance sets have separation $d$, suitable covers have enlarged unions separated by more than $3d/10$. Containment in a chosen open cover is a measurable exterior test. We select the first suitable pair, using a fixed fallback on the null exceptional set. The matched observation law is preserved by this selection because the observation contains its exterior label.

Theorem `gated_hat_coupling` uses that law to couple a single field with the shared-exterior pair. On `DepartureControl`, every optimal free continuation from an entrance in the ball stays within $d/8$ of that entrance during the hat interval. The local action comparison transfers every optimizer in both directions. The signed winner then agrees exactly in the coupling whenever all three fields obey the motion bound. At the initial hat, disjoint starting balls and uniqueness of the free optimizers give an analogous statement for the mixed moment.

For either comparison the probability of a mismatch is at most three times the motion failure probability. `TransferOn.estimate` uses a quadratic majorant on that event, with a free threshold. Uniformly for steepness and cutoff radius at most $N$, the second moment costs at most a constant times $N^6$. A failure probability at most $N^{-(2m+6)}$ therefore gives an error of order $N^{-m}$ by taking threshold $N^{m+6}$. Theorems `initial_cancellation` and `gated_cancellation` state these conclusions with explicit constants. The latter holds for almost every lag and any deterministic cap allowance.

This step reduces the single-field cancellation to motion estimates. In particular `gated_cancellation` still takes the bound for `DepartureControl` as a hypothesis.
