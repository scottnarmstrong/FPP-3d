module

public import FPP3.Braids.SpoiledRecords
public import FPP3.Braids.ShellDistances
public import FPP3.Braids.IndependentCosts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The charge of an arbitrary finite collection of shells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


def ShellTail (P : Measure Ω) (Y : ℕ → Ω → E) (A : ℕ → ℕ → Set E) (α : ℝ) : Prop :=
  ∀ j k, P.real (Y j ⁻¹' A j k) * shellWeight α j k ≤ dyadicSize (shellDistance j k)

noncomputable def shellCharge (P : Measure Ω) (Y : ℕ → Ω → E) (A : ℕ → ℕ → Set E)
    (α : ℝ) (S : Finset ℕ) (j : ℕ) : ℝ :=
  ∑ k ∈ S, P.real (Y j ⁻¹' A j k) * shellWeight α j k

omit [MeasurableSpace E] [IsProbabilityMeasure P] in
theorem ShellTail.cost (h : ShellTail P Y A α) (S J : Finset ℕ) :
    ∑ j ∈ J, shellCharge P Y A α S j ≤ 4*(S.card:ℝ) := by
  unfold shellCharge
  rw [Finset.sum_comm]
  refine (Finset.sum_le_sum (g:=fun _ => (4:ℝ)) ?_).trans_eq ?_
  · intro k _
    exact (Finset.sum_le_sum (fun j _ => h j k)).trans (shellDistance_dyadic k J)
  simp [mul_comm]

theorem ShellTail.finite (h : ShellTail P Y A α) (hα : 0 ≤ α)
    (hY : ∀ j, Measurable (Y j)) (ha : ∀ j k, MeasurableSet (A j k))
    (hi : iIndepFun (fun i : Fin N => Y i.val) P)
    (S : Finset ℕ) (δ : ℝ) :
    P.real {ω | δ*(S.card:ℝ) ≤ ((shellFailures A Y S N ω).card:ℝ)} ≤
      exp ((4-α*δ)*(S.card:ℝ)) := by
  let F (j : ℕ) (y : E) := α * shellScore A S j y
  have hf (j : ℕ) : Measurable (F j) :=
    measurable_const.mul (shellScore_measurable ha S j)
  have hc (j : ℕ) : IntegralBound P (fun ω => exp (F j (Y j ω)))
      (1+shellCharge P Y A α S j) := shellScore_moment hα ha hY S j
  have hh := independent_costs hY hi hf hc (α * (δ*(S.card:ℝ)))
  refine (measureReal_mono ?_).trans (hh.trans (Real.exp_le_exp.mpr ?_))
  · intro ω hω
    have hu := mul_le_mul_of_nonneg_left (le_trans hω (shellFailures_count A Y S N ω)) hα
    rw [Finset.mul_sum] at hu
    exact hu
  linarith only [h.cost S (Finset.range N)]

end FPP3
