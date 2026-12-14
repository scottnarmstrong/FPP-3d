module

public import FPP3.Prism.RegionalTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing actual and independently completed tests

Take the difference at a common observed state and a fixed record.
The Gaussian involution expresses its mean weighted by the true
record likelihood as the integral of the innovation discrepancy.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {l r : ι → ℝ} {F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

noncomputable def exposureTest (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  F (bridgeNoise U C A p z.1 z.2) (cutInnovation U C p A z) -
    ∫ y, F (bridgeNoise U C A p z.1 z.2) y ∂normalVector ι

theorem measurable_exposureTest (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (hf : Measurable (Function.uncurry F)) : Measurable (exposureTest U C A p F) := by
  have hh := measurable_noiseObservation U (cutLeft C p A) (cutRight C p A)
  exact (hf.comp hh).sub (hf.stronglyMeasurable.integral_prod_right.measurable.comp hh.fst)

theorem integrable_exposureTest (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hi : Integrable (Function.uncurry F) (μ.prod (normalVector ι))) :
    Integrable (exposureTest U C A p F) (μ.prod (normalVector ι)) := by
  have hh := noiseObservation_preserving hμ hU (cut_unit C hp hp' A)
  have he := hi.sub (hi.integral_prod_left.comp_fst (normalVector ι))
  exact (hh.integrable_comp he.aestronglyMeasurable).mpr he

theorem exposureTest_reconstruct (hU : OrthoTests U) (C : ι → Pt 2)
    (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    exposureTest U C A p F (noiseObservation U (cutLeft C p A) (cutRight C p A) z) =
      F z.1 z.2 - ∫ y, F z.1 y ∂normalVector ι := by
  let G := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => F z.1 z.2 - ∫ y, F z.1 y ∂normalVector ι
  exact congrArg G (noiseObservation_involution hU (cut_unit C hp hp' A) z)

theorem likelihood_gap_sub {Γ : Type*} [MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
    {q f : Γ → ℝ} (hq : UnitLikelihood q) (hi : Integrable f P) :
    (∫ y, q y * (f y - ∫ z, f z ∂P) ∂P) = likelihoodGap P q f := by
  simp_rw [mul_sub]
  rw [integral_sub (likelihood_mul_integrable hq hi) ((likelihood_integrable hq).mul_const _),
    integral_mul_const,likelihoodGap]

variable {q : WhiteNoiseConfig (Pt 2) → ℝ}

theorem exposureTest_pairing (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hm : Measurable (Function.uncurry F))
    (hi : Integrable (Function.uncurry F) (μ.prod (normalVector ι))) :
    (∫ z, q z.1 * exposureTest U C A p F z ∂μ.prod (normalVector ι)) =
      ∫ w, innovationGap U C A p q w (F w) ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let H := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => q z.1 * exposureTest U C A p F z
  have hh := noiseObservation_preserving hμ hU (cut_unit C hp hp' A)
  have hH : Measurable H :=
    (hq.1.comp measurable_fst).mul (measurable_exposureTest U C A p hm)
  have hq' := likelihood_preserving (f := @Prod.fst _ (ι → ℝ)) measurable_fst hq
  have hj : Integrable H (μ.prod (normalVector ι)) :=
    likelihood_mul_integrable hq' (integrable_exposureTest hμ hU C A hp hp' hi)
  have hk := (hh.integrable_comp hj.aestronglyMeasurable).mpr hj
  change (∫ z, H z ∂μ.prod (normalVector ι)) = _
  simp only [Function.comp_def] at hk
  rw [← preserving_integral_real hh hH,integral_prod _ hk]
  refine integral_congr_ae ?_
  filter_upwards [hi.prod_right_ae] with w hw
  unfold H
  simp_rw [exposureTest_reconstruct hU C A hp hp']
  exact likelihood_gap_sub (terminalLikelihood_unit U C A p hq w) hw

end FPP3
