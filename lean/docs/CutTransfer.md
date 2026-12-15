# Matching through an earlier window

Suppose two fields coincide from time $u$ onward. In each field every path of slack at most $30B$ passes through the same window $S$ at $u$. If the two corresponding arrival prices on $S$ differ by a fixed additive shift, this defines a `CutMatch`. Each competing family can have its own shift.

`CutMatch.minimum` shows that the free minimum changes by that shift. For any later entrance time $a$, `CutMatch.price_match` gives the same shift of through-prices whenever either value is within $20B$ of its own free minimum. To prove either bound, take an optimizer conditioned to pass through the given entrance, cut it at $u$, and compare with the other arrival price. Applying the reverse inequality uses the new slack bound obtained from the first inequality.

## Why the low prices suffice

In a comparison at centered lag $|v|\le B$, any entrance eligible to win under the cap has through-price within $4B$ of its own minimum. At a nearby point with opposite strict preference, both prices must be low. Hence `PriceMatch.gate` transfers the gate test even though the profiles are only matched in a sublevel set. The same argument at a minimizer of the modified comparison transfers the cap.

The proof also handles nonunique gated minimizers. `PriceMatch.gate_suffix` transplants each optimal continuation. The two sets of eligible slopes therefore coincide, so their infima coincide. No extra genericity in the lag is needed. The elementary lemma `EligibleShift.response` verifies that the competing value matters only when it too is below the cap.

## Site transfer

For noninitial hats and fields satisfying the stated window controls, `CutMatch.transfer` preserves both the signed contribution and the absolute mass. Under exchange, `CutMatch.exchange` reverses the signed contribution and preserves the absolute mass. These identities hold at each spatial label and use the one-sided integrals in [Signed sites](SignedSites.md).

The construction of random cuts satisfying these deterministic hypotheses belongs to the later multiscale argument.
