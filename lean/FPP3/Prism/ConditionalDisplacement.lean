module

public import FPP3.Prism.WindowDisplacementGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Displacements depending on the state and independent auxiliary data
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {Γ : Type*} [MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
  {F : (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ} {v : (WhiteNoiseConfig (Pt 2) × Γ) → ι → ℝ} {E K α θ : ℝ} {S : Set ι}

noncomputable def conditionalDisplacement (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ) (v : (WhiteNoiseConfig (Pt 2) × Γ) → ι → ℝ) (z : (WhiteNoiseConfig (Pt 2) × Γ)) : ℝ :=
  innovationGap U C A p q z.1 (forwardDifference (F z) (v z))

noncomputable def displacementEnergy (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (v : (WhiteNoiseConfig (Pt 2) × Γ) → ι → ℝ) (z : (WhiteNoiseConfig (Pt 2) × Γ)) : ℝ :=
  (∑ i, v z i^2) * bridgeLikelihood U C A p q z.1

omit [Fintype ι] in
theorem measurable_parametric_forward {Ω : Type*} [MeasurableSpace Ω]
    {F : Ω → (ι → ℝ) → ℝ} {v : Ω → ι → ℝ}
    (hF : Measurable (Function.uncurry F)) (hv : Measurable v) :
    Measurable (fun z : Ω × (ι → ℝ) => forwardDifference (F z.1) (v z.1) z.2) := by
  have hh : Measurable (fun z : Ω × (ι → ℝ) => (z.1,z.2+v z.1)) :=
    measurable_fst.prodMk (measurable_snd.add (hv.comp measurable_fst))
  exact (hF.comp hh).sub hF

theorem measurable_parametric_gap {Ω Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Y]
    (Q : Measure Y) [IsProbabilityMeasure Q] {q F : Ω × Y → ℝ}
    (hq : Measurable q) (hf : Measurable F) :
    Measurable (fun w => likelihoodGap Q (fun y => q (w,y)) (fun y => F (w,y))) := by
  have hi := hq.stronglyMeasurable.integral_prod_right' (ν := Q)
  have hj := hf.stronglyMeasurable.integral_prod_right' (ν := Q)
  have hk := (hq.mul hf).stronglyMeasurable.integral_prod_right' (ν := Q)
  exact hk.measurable.sub (hi.measurable.mul hj.measurable)

theorem measurable_parametric_ignoringAux {Ω Y : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Y] {h : Ω → Y → ℝ} (hh : Measurable (Function.uncurry h)) :
    Measurable (fun z : (Ω × Γ) × Y => h z.1.1 z.2) := by
  have he : Measurable (fun z : (Ω × Γ) × Y => (z.1.1,z.2)) :=
    measurable_fst.fst.prodMk measurable_snd
  exact hh.comp he

theorem measurable_terminalAux (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) :
    Measurable (fun z : (WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ) =>
      terminalLikelihood U C A p q z.1.1 z.2) := by
  have hh : Measurable (Function.uncurry (terminalLikelihood U C A p q)) :=
    hq.1.comp (measurable_bridgeNoise U C A p)
  exact measurable_parametric_ignoringAux hh

theorem measurable_conditionalDisplacement (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (hF : Measurable (Function.uncurry F)) (hv : Measurable v) :
    Measurable (conditionalDisplacement U C A p q F v) := by
  have hg := measurable_parametric_forward hF hv
  have he := measurable_terminalAux (Γ := Γ) U C A p hq
  have hh := measurable_parametric_gap (normalVector ι) he hg
  unfold conditionalDisplacement innovationGap
  exact hh

theorem displacementEnergy_unit (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (hv : Measurable v) (hv' : ∀ z, (∑ i, v z i^2) ≤ 1) :
    UnitLikelihood (displacementEnergy U C A p q v) := by
  have hs : Measurable (fun z => (∑ i, v z i^2)) :=
    Finset.measurable_sum _ fun i _ => ((measurable_pi_apply i).comp hv).pow_const _
  have hh := bridgeLikelihood_unit U C A p hq
  refine ⟨hs.mul (hh.1.comp measurable_fst),fun z => ?_⟩
  have hn : 0 ≤ (∑ i, v z i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  exact ⟨mul_nonneg hn (hh.2 _).1,
    (mul_le_of_le_one_right hn (hh.2 _).2).trans (hv' z)⟩

omit [MeasurableSpace Γ] in
theorem conditionalDisplacement_le (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    {α : ℝ} (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q)
    (t n : ℝ) (j k m : ℕ)
    (hf : ∀ z, DisplacementProfile E K m S (windowSchedule C t n j k m) (F z))
    (hv : ∀ z i, i ∈ S → v z i = 0)
    (hv' : ∀ z, (∑ i, v z i^2) ≤ 1)
    (hθ : 0 < θ) (hm : θ*√(4*E) ≤ 1) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) (z : (WhiteNoiseConfig (Pt 2) × Γ)) :
    |conditionalDisplacement U C A (α*exposureVariance k) q F v z| ≤
      weightedExposure (windowInformation U C A α q t n j k m z.1) / θ +
      displacementCoefficient E K θ * displacementEnergy U C A (α*exposureVariance k) q v z := by
  have hh := innovation_displacement_gap hU C A hα hα' hq z.1 t n j k m
    (hf z) (hv z) (hv' z) hθ hm hs
  rw [mul_assoc (displacementCoefficient _ _ _)] at hh
  exact hh

end FPP3
