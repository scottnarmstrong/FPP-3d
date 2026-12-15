module

public import FPP3.Braids.ShellMultiplicity
public import FPP3.Braids.DyadicBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summability of penalties indexed by the distance to a shell
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


theorem shellDistance_sum {f : ℕ → ℝ} (ht : ∀ J : Finset ℕ, ∑ i ∈ J, f i ≤ T) (k : ℕ) (S : Finset ℕ) :
    ∑ j ∈ S, f (shellDistance j k) ≤ 2*T := by
  let g (j : ℕ) := shellDistance j k
  let L := S.filter fun j => j ≤ k
  let R := S.filter fun j => ¬ j ≤ k
  have hl : Set.InjOn g L := by
    intro i hi j hj he
    have hu := (Finset.mem_filter.mp hi).2
    have hv := (Finset.mem_filter.mp hj).2
    unfold g shellDistance at he
    omega
  have hr : Set.InjOn g R := by
    intro i hi j hj he
    have hu := (Finset.mem_filter.mp hi).2
    have hv := (Finset.mem_filter.mp hj).2
    unfold g shellDistance at he
    omega
  have hu := ht (L.image g)
  have hv := ht (R.image g)
  rw [Finset.sum_image hl] at hu
  rw [Finset.sum_image hr] at hv
  rw [two_mul,← Finset.sum_filter_add_sum_filter_not S (fun j => j ≤ k)]
  exact add_le_add hu hv

theorem dyadicSize_sum (S : Finset ℕ) : ∑ i ∈ S, dyadicSize i ≤ 2 := by
  have hh : Summable (fun n : ℕ => ((2:ℝ)⁻¹)^n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have he := hh.sum_le_tsum S (fun i _ => by positivity)
  rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at he
  rw [show (1-(2:ℝ)⁻¹)⁻¹ = 2 by norm_num] at he
  simpa only [dyadicSize,inv_pow] using he

theorem shellDistance_dyadic (k : ℕ) (S : Finset ℕ) :
    ∑ j ∈ S, dyadicSize (shellDistance j k) ≤ 4 :=
  (shellDistance_sum dyadicSize_sum k S).trans_eq (by norm_num)

end FPP3
