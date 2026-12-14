module

public import FPP3.Prism.RecordSlopeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating a record-dependent test against the actual marks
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

theorem recordSlopeTest_integrable [Fintype β] [IsProbabilityMeasure μ]
    (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) :
    Integrable (fun z => recordSlopeTest μ S Y U C A p B F H ε K (Y z.1) (liftedState U C A p z,liftedInnovation U C A p z)) (μ.prod ((normalVector ι).prod P)) := by
  have he (d : β) : MeasurableSet {z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ)) | Y z.1 = d} :=
    (hy d).preimage measurable_fst
  refine integrable_selected (D := fun z => Y z.1)
    (F := fun d z => recordSlopeTest μ S Y U C A p B F H ε K d (liftedState U C A p z,liftedInnovation U C A p z)) he
    (fun d => ?_)
  have hm := regional_recordSlopeTest (μ := μ) (Y := Y) (F := F) (B := B) (ε := ε) (K := K) hC hh d
  exact Integrable.of_bound (measurable_liftedTest hm U C A p).aestronglyMeasurable
    (√(4*E)+K) (ae_of_all _ fun z => by
      rw [Real.norm_eq_abs]
      exact recordSlopeTest_bound hH hB hW hc d _)

theorem recordSlopeProbe_integrable [Fintype β] [IsProbabilityMeasure μ]
    (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι) :
    Integrable (fun z => F z.1 i * recordSlopeProbe μ S Y U C A p B F H ε (Y z.1) (liftedState U C A p z) i) (μ.prod ((normalVector ι).prod P)) := by
  obtain ⟨L,hL⟩ := hF i
  have he (d : β) : MeasurableSet {z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ)) | Y z.1 = d} :=
    (hy d).preimage measurable_fst
  refine marked_product_integrable ((measurable_pi_apply i).comp hf) hL
    (integrable_selected (D := fun z => Y z.1)
      (F := fun d z => recordSlopeProbe μ S Y U C A p B F H ε d (liftedState U C A p z) i) he
      (fun d => ?_))
  have hm := (measurable_pi_apply i).comp (regional_recordSlopeProbe (μ := μ) (Y := Y) (F := F) (B := B) (ε := ε) hC hh d)
  have hg := (measurable_product_extension (regionInfo_le S) hm).comp (measurable_liftedState U C A p)
  exact Integrable.of_bound hg.aestronglyMeasurable 1 (ae_of_all _ fun z => by
    rw [Real.norm_eq_abs]
    exact recordSlopeProbe_component hH hB hW hc d _ i)

theorem recordSlopeAction_integrable [Fintype β] [IsProbabilityMeasure μ]
    (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) :
    Integrable (recordSlopeAction μ S Y U C A p B F H ε K) (μ.prod ((normalVector ι).prod P)) :=
  (recordSlopeTest_integrable hC hh hy hH hB hW hc).sub
    (integrable_finsetSum _ fun i _ => recordSlopeProbe_integrable hC hh hy hH hB hW hc hf hF i)

end FPP3
