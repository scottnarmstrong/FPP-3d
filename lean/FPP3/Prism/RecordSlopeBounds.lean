module

public import FPP3.Prism.RecordSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform bounds for record-dependent slope tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
variable {B : Finset ι} {O : Set ι} {E K θ ε α : ℝ}
    {H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ}

omit mΓ in
theorem recordSlopeProbe_sq (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (d : β) (z : (WhiteNoiseConfig (Pt 2) × Γ)) :
    (∑ i, recordSlopeProbe μ S Y U C A p B F H ε d z i^2) ≤ 1 := by
  have he := (hH d z).1
  have hu : (∑ i ∈ B, recordBridgeMark μ S Y d U C A p F z.1 i^2) ≤ 4*E :=
    recordBridgeMark_block (by positivity) hW z.1
  exact slopeProbe_unit (hH d z) hB hu hc.2.2.2.2.1

omit mΓ in
theorem recordSlopeProbe_zero {i : ι} (hi : i ∉ B)
    (d : β) (z : (WhiteNoiseConfig (Pt 2) × Γ)) :
    recordSlopeProbe μ S Y U C A p B F H ε d z i = 0 := slopeProbe_zero hi

omit mΓ in
theorem recordSlopeProbe_component (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (d : β) (z : (WhiteNoiseConfig (Pt 2) × Γ)) (i : ι) :
    |recordSlopeProbe μ S Y U C A p B F H ε d z i| ≤ 1 := by
  have hh := coordinate_le_sqrt (recordSlopeProbe_sq (μ := μ) (S := S) (Y := Y)
    (U := U) (C := C) (A := A) (p := p) hH hB hW hc d z) i
  rwa [sqrt_one] at hh

omit mΓ in
theorem recordSlopeTest_bound (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (d : β) (z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ))) :
    |recordSlopeTest μ S Y U C A p B F H ε K d z| ≤ √(4*E) + K := by
  have he := (hH d z.1).1
  have hu : (∑ i ∈ B, recordBridgeMark μ S Y d U C A p F z.1.1 i^2) ≤ 4*E :=
    recordBridgeMark_block (by positivity) hW z.1.1
  exact penalizedDisplacement_bound (hH d z.1) hB hu hc z.2

omit [IsProbabilityMeasure P] in
theorem recordSlopeError_nonneg [Fintype β] :
    0 ≤ recordSlopeError μ P S Y U C A p B F H := by
  refine Finset.sum_nonneg fun d _ => integral_nonneg fun z =>
    mul_nonneg ?_ (slopeError_nonneg _ _ _)
  exact ((bridgeLikelihood_unit U C A p (recordLikelihood_unit (regionInfo_le S) d)).2 _).1

end FPP3
