module

public import FPP3.Prism.NestedGap
public import FPP3.Prism.FreshPower
public import FPP3.Prism.NormalCorrelation
public import FPP3.Prism.HeatMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing conditional variances over a family of nonlinear tests
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E : ℝ} {Ω α : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {I : Finset α} {J : α → ℕ → Set ι} {H : α → Ω → (ι → ℝ) → ℝ}


theorem mean_testProfile_bounded {J : ℕ → Set ι}
    {H : Ω → (ι → ℝ) → ℝ} (P : Measure Ω) [IsProbabilityMeasure P]
    (hm : Measurable (Function.uncurry H)) (hL : 0 ≤ L)
    (hf : ∀ w, NestedLip L J (H w)) (hb : ∀ w x, |H w x| ≤ M) :
    ∀ l, 0 ≤ (∫ w, testProfile J (H w) l ∂P) ∧
      (∫ w, testProfile J (H w) l ∂P) ≤ M^2 + (π/2)^2*(4*L) := by
  intro l
  have hh (w) := testProfile_bounded hL (hf w) (hb w) l
  have hi := bounded_integrable_real (P := P) (measurable_testProfile hm J l)
    (M := M^2+(π/2)^2*(4*L)) (fun w => by rw [abs_of_nonneg (hh w).1]; exact (hh w).2)
  have he := integral_mono hi (integrable_const _) (fun w => (hh w).2)
  rw [integral_const,probReal_univ,one_smul] at he
  exact ⟨integral_nonneg (fun w => (hh w).1),he⟩

theorem testEnergy_sum (hm : ∀ i ∈ I, Measurable (Function.uncurry (H i))) (hL : 0 ≤ L)
    (hf : ∀ i ∈ I, ∀ w, NestedLip L (J i) (H i w))
    (hb : ∀ i ∈ I, ∀ w x, |H i w x| ≤ M)
    (hE : (∑ i ∈ I, freshPower P (H i) 2) ≤ E)
    (hv : ∀ l, (∑ i ∈ I, meanProjectionTail P (H i) (J i l) (exposureVariance (l+1))) ≤
      E * ((15/16:ℝ)^l)^2) :
    (∑ i ∈ I, ∫ w, testEnergy (J i) (H i w) ∂P) ≤ 17*E := by
  let D (i : α) (l : ℕ) := ∫ w, testProfile (J i) (H i w) l ∂P
  have he (i) (hi : i ∈ I) := integral_testEnergy (P := P) (hm i hi) hL (hf i hi) (hb i hi)
  have hu (i) (hi : i ∈ I) := mean_testProfile_bounded P (hm i hi) hL (hf i hi) (hb i hi)
  rw [Finset.sum_congr rfl he,weightedExposure_sum (D := D) I (fun i hi => ⟨_,hu i hi⟩)]
  refine weightedExposure_le fun l => ⟨Finset.sum_nonneg (fun i hi => (hu i hi l).1),?_⟩
  cases l with
  | zero => exact hE
  | succ l =>
    simp only [D,testProfile,projectedVariance,remainingSchedule,zero_add,integral_div,
      ← Finset.sum_div]
    exact (div_le_iff₀ (by positivity)).mpr (hv l)

end FPP3
