# Renewing a cylinder from its exterior

Theorem `mesh_mark_frequency` specializes the shell frequency estimate of §7 of *Braids* to the actual resampling law at the deterministic centers of §8. The kernel `renewal` samples the whole field conditionally on the specified exterior. `mark_renewal` proves that almost every resampled pair agrees on every outside time slice and every exterior path action simultaneously.

The main issue is locality in time. Conditioning on the full exterior involves tests which can cross both faces of an observed time slab. We prove that the conditional law of the restriction to any one slab depends only on the current restriction to that slab.

1. `actionHit_cut` expresses a compact path test as an intersection of unions of two adjacent tests with a shared path and rational budgets. A vanishing slack is removed by compactness. The slice analogue uses the infimum over a countable dense set of intermediate positions.
2. `exteriorInfo_split_ae` uses these identities at both faces. Up to null sets, each exterior event belongs to the join of the exterior information in the slab and all the field information in the two outside time intervals. `band_independent` gives independence of the slab from those two intervals jointly by exhausting finite windows.
3. `renewal_reduce` removes the independent information by testing conditional expectations on intersections. The idempotence of the restriction and a countable generating family then give `exterior_renewal_band` as an equality of probability measures.

This establishes the conditional input to the frequency estimate for arbitrary deterministic choices of the cylinder parameters. A further local lowering and the deterministic marking comparison are separate steps.
