module

public import FPP3.Prism.DriftStrip
public import FPP3.Prism.PriceDriftComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the strip partition down to the last observed scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Finset
variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t a b c r h n β : ℝ} {m j k v : ℕ}

theorem driftStrip_sum_to (C : ι → Pt 2) (t : ℝ)
    (hr : 0 ≤ r) (hrh : r ≤ h) (hm : m ≤ youngLevel n) (F : ι → ℝ) :
    (∑ l ∈ range (m+1), ∑ i ∈ driftStrip C t n h r l, F i) =
      ∑ i ∈ ageStrip C t (ageBottom n m r) h, F i := by
  induction m with
  | zero => simp [driftStrip,driftTop]
  | succ m ih =>
    have hm' : m < youngLevel n := hm
    rw [sum_range_succ,ih hm'.le]
    have hb : ageBottom n m r = r/(2:ℝ)^m := ite_eq_left hm'
    have htop : driftTop h r (m+1) = ageBottom n m r := by
      simp only [driftTop,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel,hb]
    have hl : ageBottom n (m+1) r ≤ ageBottom n m r := by
      rw [hb,ageBottom]
      split
      · exact div_le_div_of_nonneg_left hr (by positivity)
          (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (Nat.le_succ m))
      exact le_trans (by norm_num : (-10:ℝ) ≤ 0) (by positivity)
    have hu : ageBottom n m r ≤ h := by
      rw [hb]
      exact (div_le_self hr (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))).trans hrh
    rw [driftStrip,htop]
    exact ageStrip_sum C t hl hu F

theorem driftStrip_partition (C : ι → Pt 2) (t n : ℝ)
    (hr : 0 ≤ r) (hrh : r ≤ h) (F : ι → ℝ) :
    (∑ m ∈ range (youngLevel n+1), ∑ i ∈ driftStrip C t n h r m, F i) =
      ∑ i ∈ ageStrip C t (-10) h, F i := by
  rw [driftStrip_sum_to C t hr hrh le_rfl]
  simp [ageBottom]

end FPP3
