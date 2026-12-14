module

public import FPP3.Prism.ConditionalDisplacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a randomly chosen displacement
-/

public section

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

theorem integrated_product_domination {Ω : Type*} [MeasurableSpace Ω]
    {M : Measure Ω} [IsProbabilityMeasure M]
    {f : Ω × Γ → ℝ} {D : Ω → ℝ} {g : Ω × Γ → ℝ} {r : ℝ}
    (hi : Measurable f) (hD : Integrable D M) (hg : Integrable g (M.prod P))
    (h : ∀ z, |f z| ≤ D z.1 / θ + r*g z) :
    Integrable f (M.prod P) ∧
    (∫ z, |f z| ∂M.prod P) ≤ (∫ w, D w ∂M)/θ + r*(∫ z, g z ∂M.prod P) := by
  have ha := (hD.comp_fst P).div_const θ
  have hb := hg.const_mul r
  have hc := ha.add hb
  have hf : Integrable f (M.prod P) :=
    hc.mono' hi.aestronglyMeasurable (ae_of_all _ fun z => by
      rw [Real.norm_eq_abs]
      exact h z)
  refine ⟨hf,(integral_mono hf.abs hc h).trans_eq ?_⟩
  simp only [Pi.add_apply]
  rw [integral_add ha hb, integral_const_mul, integral_div]
  simp only [integral_fun_fst (μ := M) (ν := P) D, probReal_univ, one_smul]

theorem integrated_displacement [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q)
    (t n : ℝ) (j k m : ℕ)
    (hf : ∀ z, DisplacementProfile E K m S (windowSchedule C t n j k m) (F z))
    (hF : Measurable (Function.uncurry F)) (hv : Measurable v)
    (h0 : ∀ z i, i ∈ S → v z i = 0)
    (hv' : ∀ z, (∑ i, v z i^2) ≤ 1)
    (hθ : 0 < θ) (hm : θ*√(4*E) ≤ 1) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) :
    Integrable (conditionalDisplacement U C A (α*exposureVariance k) q F v) (μ.prod P) ∧
    (∫ z, |conditionalDisplacement U C A (α*exposureVariance k) q F v z| ∂μ.prod P) ≤
      (∫ w, weightedExposure (windowInformation U C A α q t n j k m w) ∂μ) / θ +
      displacementCoefficient E K θ * (∫ z, displacementEnergy U C A (α*exposureVariance k) q v z ∂μ.prod P) := by
  have hg := measurable_conditionalDisplacement U C A (α*exposureVariance k) hq hF hv
  have hi := weighted_window_integrable (μ := μ) U C A α hq t n j k m
  have he := likelihood_integrable (P := μ.prod P)
    (displacementEnergy_unit U C A (α*exposureVariance k) hq hv hv')
  exact integrated_product_domination hg hi he
    (conditionalDisplacement_le hU C A hα hα' hq t n j k m hf h0 hv' hθ hm hs)

end FPP3
