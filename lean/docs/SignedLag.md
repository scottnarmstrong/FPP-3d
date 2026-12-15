# Conditional centering and the lag integral

Packets 546–570 prove the conditional mean-zero identity and the signed integral representation in Section 6 of Braids for the unrestricted minimizing paths.

A hat shift acts by separate affine changes of velocity on two adjacent slabs and fixes the two exterior slabs. `four_slab_law` constructs a coupling for each displacement by disintegration of the common observation law. This avoids imposing any regularity of a parameterized process of fields. `HatRelation.action` handles rational actions, including the boundary hats.

For a value $V$ and slope $D$, the tangent inequality under displacement $s$ gives an upper bound $sD+Ks^2/2$ on the increment of $V$. Integrating under the coupling and taking both signs yields $\mathbb E D=0$. There is a direct proof of centering given the value. Capping $V$ at $c$ preserves the tangent bound with slope $D\mathbf{1}_{V\leq c}$. Multiplying by the indicator of an exterior event preserves it as well. A monotone class argument yields `TangentBound.conditional_zero`. This proof also gives almost sure equality of all integrable slope selections by using the smaller slope as a third selection.

`Optimum.conditional_zero` instantiates this result for the unrestricted optimizer. `hatExterior_shiftInfo` checks that all information in the two exterior slabs is included. Applying the same argument to the cheaper of the two lagged values, then integrating the lag, gives `strict_hat_integral`. Ties receive value zero. `generic_lag` and Fubini justify that convention.

`MeshGap.signed_integral` gives a positive lower bound on the total signed integral under the existing obstruction. The restricted entrance sets, localization and cancellation still require proof, and the strict upper theorem remains open in the formalization.
