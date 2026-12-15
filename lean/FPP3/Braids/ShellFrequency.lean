module

public import FPP3.Braids.ShellCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Concentration over the infinitely many nested shells
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


theorem ShellTail.frequency (h : ShellTail P Y A α) (hα : 0 ≤ α)
    (hY : ∀ j, Measurable (Y j)) (ha : ∀ j k, MeasurableSet (A j k))
    (hi : ∀ N, iIndepFun (fun i : Fin N => Y i.val) P)
    (S : Finset ℕ) (δ : ℝ) :
    P.real {ω | δ*(S.card:ℝ) ≤ ((spoiled A Y S ω).card:ℝ)} ≤
      exp ((4-α*δ)*(S.card:ℝ)) := by
  let G (N : ℕ) := {ω | δ*(S.card:ℝ) ≤ ((shellFailures A Y S N ω).card:ℝ)}
  have hm : Monotone G := by
    intro m n hmn ω hω
    change δ*(S.card:ℝ) ≤ ((shellFailures A Y S m ω).card:ℝ) at hω
    change δ*(S.card:ℝ) ≤ ((shellFailures A Y S n ω).card:ℝ)
    exact hω.trans (by exact_mod_cast Finset.card_le_card (shellFailures_mono A Y S ω hmn))
  have he : {ω | δ*(S.card:ℝ) ≤ ((spoiled A Y S ω).card:ℝ)} ⊆ ⋃ N, G N := by
    intro ω hω
    obtain ⟨N,hN⟩ := shellFailures_exhaust A Y S ω
    change δ*(S.card:ℝ) ≤ ((spoiled A Y S ω).card:ℝ) at hω
    refine mem_iUnion.mpr ⟨N,?_⟩
    change δ*(S.card:ℝ) ≤ ((shellFailures A Y S N ω).card:ℝ)
    exact hω.trans (by exact_mod_cast Finset.card_le_card hN)
  refine (measureReal_mono he).trans (ENNReal.toReal_le_of_le_ofReal (exp_pos _).le ?_)
  rw [hm.measure_iUnion]
  refine iSup_le (fun N => ?_)
  have hu := ENNReal.ofReal_le_ofReal (h.finite hα hY ha (hi N) S δ)
  rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hu

theorem ShellTail.linear_range (h : ShellTail P Y A α) (hα : 0 ≤ α)
    (hY : ∀ j, Measurable (Y j)) (ha : ∀ j k, MeasurableSet (A j k))
    (hi : ∀ N, iIndepFun (fun i : Fin N => Y i.val) P)
    (hS : K*(n:ℝ) ≤ S.card) (hK : 0 < K) (hM : 0 ≤ M)
    (ht : M ≤ (α*δ-4)*K) :
    P.real {ω | δ*(S.card:ℝ) ≤ ((spoiled A Y S ω).card:ℝ)} ≤ exp (-M*(n:ℝ)) := by
  refine (h.frequency hα hY ha hi S δ).trans (Real.exp_le_exp.mpr ?_)
  have hu := nonneg_of_mul_nonneg_left (hM.trans ht) hK
  linarith only [mul_le_mul_of_nonneg_right ht (Nat.cast_nonneg n),
    mul_le_mul_of_nonneg_left hS hu]

end FPP3
