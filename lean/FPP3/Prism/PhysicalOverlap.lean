module

public import FPP3.Prism.PhysicalStrip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The number of physical age intervals charging a cell
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Finset
variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t a b c r h n β : ℝ} {m j k v : ℕ}
variable {u : ℕ}

theorem physical_color_lt (hj : j ≤ scaleCount n) (hv : v ∈ physicalIndices n j) (m : ℕ) :
    ageColor n m v < 32*(m+1) := by
  rw [physicalIndices,Finset.mem_range] at hv
  unfold ageColor youngLevel
  split
  · have hh := Nat.mod_lt v (show 0 < m+2 by omega)
    omega
  omega

theorem physical_color_gap (h : u < v) (he : ageColor n m u = ageColor n m v) :
    4*(2:ℝ)^u ≤ ageBottom n m ((2:ℝ)^v) := by
  obtain ⟨hm,hh⟩ := ageColor_separation h he
  rw [ageBottom,ite_eq_left hm,le_div_iff₀ (by positivity)]
  have hp := pow_le_pow_right₀ (show (1:ℝ) ≤ 2 by norm_num) hh
  rw [pow_add,pow_add] at hp
  linarith only [hp]

theorem physical_top_le (hβ : β ≤ 4) (m u : ℕ) :
    driftTop (β*(2:ℝ)^u) ((2:ℝ)^u) m ≤ 4*(2:ℝ)^u := by
  have hh : 0 ≤ (2:ℝ)^u := by positivity
  exact (driftTop_bound hh (mul_le_mul_of_nonneg_right hβ hh) m).trans
    (mul_le_mul_of_nonneg_left (div_le_self hh (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))) (by norm_num))

theorem physical_color_unique (hβ : β ≤ 4) {i : ι}
    (hu : i ∈ physicalStrip C t n β m u) (hv : i ∈ physicalStrip C t n β m v)
    (he : ageColor n m u = ageColor n m v) : u = v := by
  have hi := mem_ageStrip.mp hu
  have hj := mem_ageStrip.mp hv
  rcases lt_trichotomy u v with h|h|h
  · exact False.elim ((hi.2.trans_le (physical_top_le hβ m u)).not_ge
      ((physical_color_gap h he).trans hj.1))
  · exact h
  exact False.elim ((hj.2.trans_le (physical_top_le hβ m v)).not_ge
    ((physical_color_gap h he.symm).trans hi.1))

theorem physical_overlap (C : ι → Pt 2) (t : ℝ) (hj : j ≤ scaleCount n)
    (hβ : β ≤ 4) (m : ℕ) (i : ι) :
    overlapDegree (physicalIndices n j) (physicalStrip C t n β m) i ≤ 32*((m:ℝ)+1) := by
  classical
  have hh : ((physicalIndices n j).filter fun v => i ∈ physicalStrip C t n β m v).card ≤
      (range (32*(m+1))).card := by
    refine card_le_card_of_injOn (ageColor n m) (fun v hv => ?_) (fun u hu v hv he => ?_)
    · exact Finset.mem_range.mpr (physical_color_lt hj (mem_filter.mp hv).1 m)
    exact physical_color_unique hβ (mem_filter.mp hu).2 (mem_filter.mp hv).2 he
  rw [card_range] at hh
  unfold overlapDegree
  exact_mod_cast hh

end FPP3
