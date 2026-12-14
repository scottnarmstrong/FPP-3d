module

public import FPP3.Prism.NormalRegression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First Gaussian moments under a Gaussian bridge

The score here includes the likelihood of the observation.
The unnormalized formula holds pointwise at null observations.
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

noncomputable def bridgeScore (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) : ℝ :=
  normalFirst (terminalLikelihood U C A p q w) i / √p

noncomputable def bridgeDrift (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) : ℝ :=
  bridgeScore U C A p q w i / bridgeLikelihood U C A p q w

theorem measurable_bridgeScore (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (i : ι) :
    Measurable (fun w => bridgeScore U C A p q w i) := by
  have hm := (hq.1.comp (measurable_bridgeNoise U C A p)).mul
    ((measurable_pi_apply i).comp measurable_snd)
  exact hm.stronglyMeasurable.integral_prod_right.measurable.div_const _

theorem measurable_bridgeDrift (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) :
    Measurable (bridgeDrift U C A p q) :=
  Measurable.of_eval fun i => (measurable_bridgeScore U C A p hq i).div
    (bridgeLikelihood_unit U C A p hq).1

theorem bridgeDrift_weight (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    bridgeLikelihood U C A p q w * bridgeDrift U C A p q w i =
      bridgeScore U C A p q w i := by
  rw [bridgeDrift]
  by_cases h : bridgeLikelihood U C A p q w = 0
  · have hh := terminalLikelihood_unit U C A p hq w
    have hz := (integral_eq_zero_iff_of_nonneg (fun x => (hh.2 x).1)
      (likelihood_integrable (P := normalVector ι) hh)).mp h
    rw [h,zero_mul,bridgeScore,normalFirst]
    rw [integral_eq_zero_of_ae ?_,zero_div]
    filter_upwards [hz] with y hy
    simp [hy]
  exact mul_div_cancel₀ _ h

theorem bridgeScore_tower (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    (∫ x, bridgeScore U C A s q (bridgeNoise U C A (bridgeStep p s) w x) i ∂normalVector ι) =
      bridgeScore U C A p q w i := by
  let a := √(p-s) / √p
  let b := √s / √p
  have ha : √p * a = √(p-s) := mul_div_cancel₀ _ (by positivity)
  have hb : √p * b = √s := mul_div_cancel₀ _ (by positivity)
  have he := innovation_factors hp h hs.le ha hb
  have ht := terminalLikelihood_unit U C A p hq w
  have hm := likelihood_preserving (mixNormals_preserving ι he).measurable ht
  have hi := likelihood_mul_integrable hm
    ((normal_coordinate_integrable i).comp_snd (normalVector ι))
  have hh := mixNormals_second ht i he
  simp only [Function.comp_def,Function.uncurry] at hi
  rw [normalPairLaw,integral_prod _ hi] at hh
  unfold bridgeScore normalFirst terminalLikelihood
  simp_rw [bridgeNoise_comp hU C A hs' ha hb]
  rw [integral_div]
  unfold normalFirst terminalLikelihood at hh
  rw [hh]
  unfold b
  field_simp

theorem bridgeScore_revealed (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    normalFirst (terminalLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q) w) i =
      √(p-s) * bridgeScore U C A p q w i := by
  let a := √(p-s) / √p
  let b := √s / √p
  have ha : √p * a = √(p-s) := mul_div_cancel₀ _ (by positivity)
  have hb : √p * b = √s := mul_div_cancel₀ _ (by positivity)
  have he := innovation_factors hp h hs.le ha hb
  have ht := terminalLikelihood_unit U C A p hq w
  have hm := likelihood_preserving (mixNormals_preserving ι he).measurable ht
  have hi := likelihood_mul_integrable hm
    ((normal_coordinate_integrable i).comp_fst (normalVector ι))
  have hh := mixNormals_first ht i he
  simp only [Function.comp_def,Function.uncurry] at hi
  rw [normalPairLaw,integral_prod _ hi] at hh
  unfold bridgeScore normalFirst terminalLikelihood bridgeLikelihood
  simp_rw [terminalLikelihood,bridgeNoise_comp hU C A hs' ha hb,← integral_mul_const]
  unfold normalFirst terminalLikelihood at hh
  rw [hh]
  unfold a
  ring

end FPP3
