module

public import FPP3.Braids.ShellRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniformly few failed original or renewed shell tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}
variable {Q : ℕ → ℕ → E → ℝ} {Z : ℝ}


theorem shell_rate_choice (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ α : ℝ, 0 ≤ α ∧ M ≤ (α*δ-4)*K := by
  refine ⟨(M/K+4)/δ,by positivity,?_⟩
  rw [div_mul_cancel₀ _ hδ.ne',add_sub_cancel_right,div_mul_cancel₀ _ hK.ne']

theorem frequent_shell_tests (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) (hC : 0 < C) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ (P : Measure Ω) [IsProbabilityMeasure P] (Y : ℕ → Ω → E),
      (∀ j, Measurable (Y j)) → (∀ N, iIndepFun (fun i : Fin N => Y i.val) P) →
      ∀ (A : ℕ → ℕ → Set E) (Q : ℕ → ℕ → E → ℝ),
      (∀ j k, MeasurableSet (A j k)) → (∀ j k, Measurable (Q j k)) →
      (∀ j k y, 0 ≤ Q j k y) →
      (∀ j k, P.real (Y j ⁻¹' A j k) ≤ C*exp (-Z*shellInflation (shellDistance j k))) →
      (∀ j k, IntegralBound P (fun ω => Q j k (Y j ω))
        (C*exp (-Z*shellInflation (shellDistance j k)))) →
      ∀ (S : Finset ℕ) (n : ℕ), K*(n:ℝ) ≤ S.card →
        P.real {ω | δ*(S.card:ℝ) ≤ ((spoiled (shellFailureTest A Q) Y S ω).card:ℝ)} ≤
          exp (-M*(n:ℝ)) := by
  obtain ⟨α,hα,hr⟩ := shell_rate_choice hδ hK hM
  obtain ⟨Z,hZ,hh⟩ := shell_inflation_budget α (by positivity : 0 < 81*C)
  refine ⟨Z,hZ,?_⟩
  intro P hP Y hY hi A Q ha hq hn ht hu S n hS
  have he : ShellTail P Y (shellFailureTest A Q) α := by
    intro j k
    have hc := renewal_failure (by positivity) (hn j k) (hu j k) (ht j k)
    refine (mul_le_mul_of_nonneg_right hc (shellWeight_pos α j k).le).trans ?_
    exact le_trans (le_of_eq (by ring)) (hh j k)
  exact he.linear_range hα hY (measurable_shellFailureTest ha hq) hi hS hK hM hr

end FPP3
