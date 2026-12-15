module

public import FPP3.Prism.HeatTransfer
public import FPP3.Prism.WindowSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information monotonicity for each retained time and block
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

theorem normalAverage_information (h : ∀ i, a i^2 + b i^2 = 1) (hq : UnitLikelihood q) :
    atomInformation (normalVector ι) (normalAverage a b q) ≤
      atomInformation (normalVector ι) q := by
  let Y := Function.uncurry (normalMix a b)
  have hy : MeasurePreserving Y ((normalVector ι).prod (normalVector ι)) (normalVector ι) :=
    normalMix_preserving h
  have hh := likelihood_preserving hy.measurable hq
  rw [← atomInformation_preserving hy hq, atomInformation_chain hh]
  exact le_add_of_nonneg_right (integral_nonneg fun x =>
    atomInformation_nonneg (likelihood_preserving (q := q ∘ Y) (measurable_prodMk_left (x := x)) hh))

theorem normalAverage_information_mono {p s : ℝ} (hST : S ⊆ T)
    (hp : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) (hq : UnitLikelihood q) :
    atomInformation (normalVector ι)
      (normalAverage (projectionLeft S p) (projectionRight S p) q) ≤
    atomInformation (normalVector ι)
      (normalAverage (projectionLeft T s) (projectionRight T s) q) := by
  obtain ⟨hl,hr,hu,he⟩ := projection_step_product hST hp hs h hs'
  rw [← normalAverage_comp_unit hl hr hu he hq]
  exact normalAverage_information hr (normalAverage_unit _ _ hq)

theorem weightedExposure_projected_mono {p : ℝ}
    (hρ : ∀ l, 0 ≤ ρ l ∧ ρ l < 1) (hp : p ≤ 1) (hle : ∀ l, ρ l ≤ p)
    (hp' : 0 ≤ p) (hq : UnitLikelihood q) (J : ℕ → Set ι) :
    weightedExposure (projectedEntropy J (fun _ => 0)
      (normalAverage (fun _ => √(1-p)) (fun _ => √p) q)) ≤
    weightedExposure (projectedEntropy J ρ q) := by
  let r := normalAverage (fun _ => √(1-p)) (fun _ => √p) q
  have hl (l : ℕ) :
      projectedEntropy J (fun _ => 0) r l ≤ projectedEntropy J ρ q l := by
    unfold r projectedEntropy
    rw [normalAverage_splice,← normalAverage_projected_unit _ hp' hp hq]
    exact normalAverage_information_mono (Subset.refl _) hp (hρ l).1 (hle l) (hρ l).2 hq
  refine add_le_add (hl 0) ?_
  exact (projectedEntropy_summable (normalAverage_unit _ _ hq) J (fun _ => 0)).tsum_le_tsum
    (fun l => mul_le_mul_of_nonneg_left (hl (l+1)) (by positivity))
    (projectedEntropy_summable hq J ρ)

end FPP3
