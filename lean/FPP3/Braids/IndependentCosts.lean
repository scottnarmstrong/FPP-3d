module

public import FPP3.Braids.IndependentExponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nonidentical exponential budgets for independent scores
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


omit [IsProbabilityMeasure P] in
theorem IntegralBound.discount {F : Ω → ℝ}
    (h : IntegralBound P (fun ω => exp (F ω)) (1+K)) :
    IntegralBound P (fun ω => exp (F ω-K)) 1 := by
  have he : exp (-K) * (1+K) ≤ 1 := by
    refine (mul_le_mul_of_nonneg_left (show 1+K ≤ exp K by
      rw [add_comm]; exact Real.add_one_le_exp _) (exp_pos (-K)).le).trans_eq ?_
    rw [← Real.exp_add,neg_add_cancel,Real.exp_zero]
  have hh := (h.mul_left (exp_pos (-K)).le).enlarge he
  simpa only [sub_eq_neg_add,Real.exp_add] using hh

theorem independent_costs {F : ℕ → E → ℝ} {D : ℕ → ℝ}
    (hY : ∀ j, Measurable (Y j)) (hi : iIndepFun (fun i : Fin N => Y i.val) P)
    (hf : ∀ j, Measurable (F j))
    (hD : ∀ j, IntegralBound P (fun ω => exp (F j (Y j ω))) (1+D j)) (T : ℝ) :
    P.real {ω | T ≤ ∑ j ∈ Finset.range N, F j (Y j ω)} ≤
      exp ((∑ j ∈ Finset.range N, D j) - T) := by
  let G (i : Fin N) (y : E) := F i.val y - D i.val
  have hg (i : Fin N) : Measurable (G i) := (hf _).sub measurable_const
  have hh (i : Fin N) : IntegralBound P (fun ω => exp (G i (Y i.val ω))) 1 :=
    (hD i.val).discount
  have ht := collective_exponential (fun i : Fin N => hY i.val) hi hg zero_le_one hh
    (T - ∑ j ∈ Finset.range N, D j)
  rw [one_pow,one_mul,neg_sub] at ht
  refine (measureReal_mono ?_).trans ht
  intro ω h
  change _ ≤ ∑ i : Fin N, (F i.val (Y i.val ω) - D i.val)
  rw [Finset.sum_sub_distrib,Fin.sum_univ_eq_sum_range D,
    Fin.sum_univ_eq_sum_range (fun j => F j (Y j ω))]
  exact sub_le_sub h le_rfl

end FPP3
