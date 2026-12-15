module

public import FPP3.Prism.CosineComparisonVariation
public import FPP3.Prism.NestedGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An entropy-test charge controlled by the slope discrepancy
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}
variable {V : (ι → ℝ) → ι → ℝ} {Ω : Type*} [MeasurableSpace Ω]
    {U' : Ω → ι → ℝ} {V' : Ω → (ι → ℝ) → ι → ℝ}


theorem centeredComparison_energy (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K)
    (hu' : ∀ l i, i ∉ J l → u i = 0) (hv' : ∀ y l i, i ∉ J l → V y i = 0) :
    testEnergy J (centeredComparison τ t u V) ≤ 17*((16*(π/2)^2*(τ^2+K))*t*markDifference u V) := by
  refine weightedExposure_le fun l => ⟨testProfile_nonneg _ _ _,?_⟩
  cases l with
  | zero =>
    exact centeredComparison_second hτ ht ht' hV hu hv (hu' 0) (fun y => hv' y 0)
  | succ l =>
    have hp := remainingSchedule_bounds 0 l
    have hh := centeredComparison_variation hτ ht ht' hV hu hv (hu' l) (fun y => hv' y l) hp.1.le hp.2.le
    have hk : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hu
    have he := markDifference_nonneg u V
    have hs : remainingSchedule 0 l ≤ ((15/16:ℝ)^l)^2 := by
      unfold remainingSchedule
      rw [zero_add]
      exact (exposureVariance_antitone (Nat.le_succ l)).trans ((dyadic_le_eighth l).trans
        (pow_le_pow_of_le_one (by positivity) (pow_le_one₀ (by norm_num) (by norm_num)) (by norm_num)))
    rw [testProfile]
    exact (div_le_iff₀ (by positivity)).mpr (hh.trans (mul_le_mul_of_nonneg_left hs (by positivity)))

theorem integrable_markDifference_family (P : Measure Ω) [IsProbabilityMeasure P]
    (hu : Measurable U') (hv : Measurable (Function.uncurry V'))
    (hU : ∀ w, (∑ i, U' w i^2) ≤ K) (hV : ∀ w y, (∑ i, V' w y i^2) ≤ K) :
    Integrable (fun w => markDifference (U' w) (V' w)) P := by
  refine bounded_integrable_real (measurable_markDifference hu hv) (M := 4*K) fun w => ?_
  rw [abs_of_nonneg (markDifference_nonneg _ _)]
  exact markDifference_le (hv.comp measurable_prodMk_left) (hU w) (hV w)

theorem centeredComparison_meanEnergy (P : Measure Ω) [IsProbabilityMeasure P]
    (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hu : Measurable U') (hv : Measurable (Function.uncurry V'))
    (hU : ∀ w, (∑ i, U' w i^2) ≤ K) (hV : ∀ w y, (∑ i, V' w y i^2) ≤ K)
    (hU' : ∀ w l i, i ∉ J l → U' w i = 0)
    (hV' : ∀ w y l i, i ∉ J l → V' w y i = 0) :
    (∫ w, testEnergy J (centeredComparison τ t (U' w) (V' w)) ∂P) ≤
      17*((16*(π/2)^2*(τ^2+K))*t*(∫ w, markDifference (U' w) (V' w) ∂P)) := by
  have hi := integrable_markDifference_family P hu hv hU hV
  rw [← integral_const_mul,← integral_const_mul]
  exact integral_mono_of_nonneg (ae_of_all _ fun _ =>
    weightedExposure_nonneg (testProfile_nonneg _ _))
    ((hi.const_mul _).const_mul _) (ae_of_all _ fun w => centeredComparison_energy hτ ht ht'
      (hv.comp measurable_prodMk_left) (hU w) (hV w) (hU' w) (hV' w))

end FPP3
