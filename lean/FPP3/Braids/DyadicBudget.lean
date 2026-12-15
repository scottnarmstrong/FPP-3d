module

public import FPP3.Braids.DyadicCorrection
public import FPP3.Braids.DyadicSubadditivity
public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The logarithmic correction loss on a dyadic chain
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}

noncomputable def dyadicRatio (α : ℝ) : ℝ := ((1:ℝ) / 2)^α

noncomputable def dyadicSeries (α : ℝ) : ℝ :=
  ∑' j : ℕ, ((j:ℝ)+1) * (dyadicRatio α)^j

noncomputable def dyadicWeight (α C v : ℝ) (m n : ℕ) : ℝ :=
  C * (dyadicSize n)^α * (v + 16 * ((m:ℝ)+(n:ℝ)))

noncomputable def dyadicBudget (α C v : ℝ) (m n : ℕ) : ℝ :=
  2 * dyadicSeries α * dyadicWeight α C (v+16) m n

theorem dyadicRatio_pos (α : ℝ) : 0 < dyadicRatio α := by
  unfold dyadicRatio
  positivity

theorem dyadicRatio_lt (hα : 0 < α) : dyadicRatio α < 1 :=
  Real.rpow_lt_one (by norm_num) (by norm_num) hα

theorem dyadicSize_factor (α : ℝ) (n : ℕ) :
    (dyadicSize n)^α = (dyadicRatio α)^n := by
  unfold dyadicSize dyadicRatio
  rw [← Real.rpow_mul_natCast (by positivity),mul_comm α,Real.rpow_natCast_mul (by positivity)]
  rw [one_div,inv_pow]

theorem dyadic_summable (hα : 0 < α) :
    Summable fun j : ℕ => ((j:ℝ)+1) * (dyadicRatio α)^j := by
  have hh : ‖dyadicRatio α‖ < 1 :=
    (Real.norm_of_nonneg (dyadicRatio_pos α).le).trans_lt (dyadicRatio_lt hα)
  simpa only [add_mul,one_mul,pow_one] using
    (summable_pow_mul_geometric_of_norm_lt_one 1 hh).add (summable_geometric_of_norm_lt_one hh)

theorem dyadicSeries_one (hα : 0 < α) : 1 ≤ dyadicSeries α := by
  have hr := dyadicRatio_pos α
  simpa [dyadicSeries] using (dyadic_summable hα).le_tsum 0 (fun _ _ => by positivity)

theorem dyadicWeight_nonneg (hC : 0 ≤ C) (hv : 0 ≤ v) (α : ℝ) (m n : ℕ) :
    0 ≤ dyadicWeight α C v m n := by
  have he := dyadicSize_pos n
  unfold dyadicWeight
  positivity

theorem dyadicBudget_nonneg (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v) (m n : ℕ) :
    0 ≤ dyadicBudget α C v m n :=
  mul_nonneg (mul_nonneg (by norm_num) (zero_le_one.trans (dyadicSeries_one hα)))
    (dyadicWeight_nonneg hC (by positivity) α m n)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {F : ℚ → ℚ → ℝ}

theorem dyadicWeight_shift (hC : 0 ≤ C) (hv : 0 ≤ v) (α : ℝ) (m n j : ℕ) :
    dyadicWeight α C v m (n+j) ≤
      (((j:ℝ)+1) * (dyadicRatio α)^j) * dyadicWeight α C (v+16) m n := by
  have hr := dyadicRatio_pos α
  have ht : v + 16 * ((m:ℝ) + ((n:ℝ)+j)) ≤
      ((j:ℝ)+1) * (v + 16 + 16 * ((m:ℝ)+(n:ℝ))) := by
    have hh : 0 ≤ (j:ℝ) * (v + 16 * ((m:ℝ)+(n:ℝ))) := by positivity
    linarith only [hh]
  unfold dyadicWeight
  rw [dyadicSize_factor,dyadicSize_factor,pow_add,Nat.cast_add]
  refine (mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ C *
    ((dyadicRatio α)^n * (dyadicRatio α)^j))).trans_eq ?_
  ring

theorem dyadicWeight_sum (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v) (m n k : ℕ) :
    2 * ∑ j ∈ Finset.range k, dyadicWeight α C v m (n+j) ≤ dyadicBudget α C v m n := by
  have hr := dyadicRatio_pos α
  have h₁ := Finset.sum_le_sum (s := Finset.range k)
    (fun j _ => dyadicWeight_shift hC hv α m n j)
  rw [← Finset.sum_mul] at h₁
  have h₂ := (dyadic_summable hα).sum_le_tsum (Finset.range k) (fun _ _ => by positivity)
  rw [dyadicBudget,mul_assoc]
  exact mul_le_mul_of_nonneg_left (h₁.trans (mul_le_mul_of_nonneg_right h₂
    (dyadicWeight_nonneg hC (by positivity) _ _ _))) (by norm_num)

theorem dyadic_interval_bound (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v) {m₀ : ℕ}
    (hF : TimeSubadditive F a b) (hs : ∀ m ∈ Icc n N, StepBound F (dyadicWeight α C v m₀) a b o m) (hn : n ≤ N)
    (hj : j ≤ k) (hk : k ≤ 2^N)
    (ha : a ≤ dyadicTime o N j) (hb : dyadicTime o N k ≤ b)
    (hδ : (dyadicTime o N k:ℝ) - (dyadicTime o N j:ℝ) ≤ dyadicSize n) :
    F (dyadicTime o N j) (dyadicTime o N k) ≤ dyadicBudget α C v m₀ n :=
  (dyadic_subadditive hF (dyadicWeight_nonneg hC hv _ _) hs hn hj hk ha hb hδ).trans
    (dyadicWeight_sum hα hC hv _ _ _)

end FPP3
