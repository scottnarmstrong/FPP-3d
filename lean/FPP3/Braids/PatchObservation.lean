module

public import FPP3.Braids.WhitePatches
public import FPP3.Braids.PositiveExpansion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Monotone observations from patch samples
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J Ω : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace Ω] {P : Measure Ω} {W : Ω → WhiteNoiseConfig E}
    {n : ℕ} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)}
variable {ι : Type*} {x : Fin n → E} {F G : ι → 𝓓((⊤ : Opens E), ℝ)}


noncomputable def patchObservation (x : Fin n → E) (F : ι → 𝓓((⊤ : Opens E), ℝ))
    (V : Fin n → ℝ) (i : ι) : ℝ :=
  ∑ r, F i (x r) * V r

theorem patchObservation_measurable (x : Fin n → E) (F : ι → 𝓓((⊤ : Opens E), ℝ)) :
    Measurable (patchObservation x F) := by
  apply Measurable.of_eval
  intro i
  exact Finset.measurable_fun_sum _ (fun r _ => measurable_const.mul (measurable_pi_apply r))

theorem patchObservation_monotone (x : Fin n → E) (h : ∀ i z, 0 ≤ F i z) :
    Monotone (patchObservation x F) :=
  fun _ _ h' i => Finset.sum_le_sum fun r _ =>
    mul_le_mul_of_nonneg_left (h' r) (h i (x r))

theorem patchObservation_ignores {r : Fin n} (h : ∀ i, F i (x r) = 0) :
    IgnoresInput (patchObservation x F) r := by
  intro V W he
  funext i
  refine Finset.sum_congr rfl ?_
  intro k _
  by_cases hk : k = r
  · subst k
    simp [h]
  · rw [he k hk]

theorem patchObservation_separate (x : Fin n → E)
    (h : ∀ i j z, F i z ≠ 0 → G j z = 0) :
    SeparateInputs (patchObservation x F) (patchObservation x G) := by
  intro r
  by_cases h' : ∀ i, F i (x r) = 0
  · exact Or.inl (patchObservation_ignores h')
  · push Not at h'
    obtain ⟨i,hi⟩ := h'
    exact Or.inr (patchObservation_ignores fun j => h i j _ hi)

theorem patchObservation_eval (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ))
    (F : ι → 𝓓((⊤ : Opens E), ℝ)) (a : ℝ) (ω : WhiteNoiseConfig E) (i : ι) :
    patchObservation x F (fun r => a * ω (ψ r)) i = a * ω (patchTest x ψ (F i)) := by
  rw [patchObservation,patchTest,map_sum,Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro r _
  rw [map_smul,smul_eq_mul]
  ring

end FPP3
