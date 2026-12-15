module

public import FPP3.Braids.AverageTrial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending row averages by zero at unused scales
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}


noncomputable def paddedWeight {Ω : Type*} (I : Finset ℕ) (P : ℕ → Fin N → Ω → ℝ)
    (k : ℕ) (x : Ω) := if k ∈ I then trialAverage (P k) x else 0

def PastWeights {Ω : Type*} (P Q : ℕ → Ω → ℝ) (k : ℕ) (x y : Ω) :=
  ∀ j < k, P j x = P j y ∧ Q j x = Q j y

omit [MeasurableSpace Ω] in
theorem EarlierWeights.padded (h : EarlierWeights P' Q' I d k x y) :
    PastWeights (paddedWeight I P') (paddedWeight I Q') (k-d) x y := by
  intro j hj
  unfold paddedWeight
  by_cases hh : j ∈ I
  · have he := h j hh (by omega)
    simp only [hh,ite_true,trialAverage]
    constructor
    · exact congrArg ((N:ℝ)⁻¹ * ·) (Finset.sum_congr rfl fun i _ => (he i).1)
    exact congrArg ((N:ℝ)⁻¹ * ·) (Finset.sum_congr rfl fun i _ => (he i).2)
  simp [hh]

theorem padded_trial (hN : 0 < N) (hf : Integrable f μ) (hg : Integrable g μ)
    (he : 0 ≤ e)
    (ht : ∀ k ∈ I, ∀ i, WeightedTrial μ f g e (EarlierWeights P' Q' I d k) (P' k i) (Q' k i))
    (k : ℕ) :
    WeightedTrial μ f g e
      (PastWeights (paddedWeight I P') (paddedWeight I Q') (k-d))
      (paddedWeight I P' k) (paddedWeight I Q' k) := by
  by_cases hk : k ∈ I
  · have h := (average_trial hN hf hg (ht k hk)).mono le_rfl (fun _ _ h => h.padded)
    have hp : paddedWeight I P' k = trialAverage (P' k) := by
      funext x
      simp [paddedWeight,hk]
    have hq : paddedWeight I Q' k = trialAverage (Q' k) := by
      funext x
      simp [paddedWeight,hk]
    exact hp.symm ▸ hq.symm ▸ h
  have hp : paddedWeight I P' k = fun _ => 0 := by
    funext x
    simp [paddedWeight,hk]
  have hq : paddedWeight I Q' k = fun _ => 0 := by
    funext x
    simp [paddedWeight,hk]
  rw [hp,hq]
  exact zero_weightedTrial μ f g he _

end FPP3
