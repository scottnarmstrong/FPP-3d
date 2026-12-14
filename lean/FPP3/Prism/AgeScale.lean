module

public import FPP3.Prism.AgeColor
public import FPP3.Prism.ProjectionTelescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sizes of the youngest windows in the dyadic array
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {n t : ℝ} {C : ι → Pt 2} {m i j k : ℕ}
variable {B : ℝ}

noncomputable def blockRadius (n : ℝ) (m j k : ℕ) : ℝ :=
  (rowRadius n j k : ℝ) / (2:ℝ)^m

theorem blockRadius_pos (n : ℝ) (m j k : ℕ) : 0 < blockRadius n m j k := by
  unfold blockRadius rowRadius firstRadius
  positivity

theorem blockRadius_anti (n : ℝ) (j k : ℕ) : Antitone (fun m => blockRadius n m j k) := by
  intro i m hi
  exact div_le_div_of_nonneg_left (Nat.cast_nonneg _) (by positivity)
    (pow_le_pow_right₀ (by norm_num) hi)

theorem blockRadius_lower (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B^11000 ≤ n) (hk : k ∈ exposureLevels n)
    (hm : m ≤ youngLevel n) (j : ℕ) :
    B^500 ≤ blockRadius n m j k := by
  have hl : 1 ≤ log n := by linarith
  have hb := hl.trans hB
  have hb' := zero_lt_one.trans_le hb
  have h₁ := (first_level_range hn hL hB hBn hk).1
  have h₂ := (first_level_depth hn hL hB hBn hk).1
  have he := (mem_exposureLevels.mp hk).1
  unfold youngLevel at hm
  have hu : B^550 ≤ (2:ℝ)^(k-m) := by
    rw [← pow_le_pow_iff_left₀ (by positivity) (by positivity) (show 2 ≠ 0 by decide),
      ← pow_mul,← pow_mul]
    exact h₁.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  have hh := (firstDepthIndex_log hn hL).2.trans
    (pow_le_pow_left₀ (zero_le_one.trans hl) hB 11)
  have hy : B^500 * (2:ℝ)^firstDepthIndex n ≤ 2^(k-m) := by
    refine (mul_le_mul_of_nonneg_left hh (by positivity)).trans ?_
    rw [← pow_add]
    exact (pow_le_pow_right₀ hb (by decide : 500+11 ≤ 550)).trans hu
  rw [pow_sub₀ _ (by norm_num) (by omega : m ≤ k),← div_eq_mul_inv,le_div_iff₀ (by positivity)] at hy
  unfold blockRadius rowRadius firstRadius
  push_cast
  rw [le_div_iff₀ (by positivity)]
  refine le_trans ?_ (le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by norm_num)))
  rw [pow_sub₀ _ (by norm_num) h₂,← div_eq_mul_inv,le_div_iff₀ (by positivity)]
  rwa [mul_right_comm]

theorem ageBottom_anti (n : ℝ) {r : ℝ} (hr : 0 ≤ r) : Antitone (fun m => ageBottom n m r) := by
  intro i j h
  simp only [ageBottom]
  split
  · rw [ite_eq_left (by omega : i < youngLevel n)]
    exact div_le_div_of_nonneg_left hr (by positivity) (pow_le_pow_right₀ (by norm_num) h)
  split
  · exact (by linarith : (-10:ℝ) ≤ 0).trans (by positivity)
  exact le_rfl

theorem ageWindow_mono (C : ι → Pt 2) (t n : ℝ) (j k : ℕ) :
    Monotone (fun m => ageWindow C t n m j k) := by
  intro m l h i hi
  have hh := mem_ageStrip.mp hi
  exact mem_ageStrip.mpr ⟨(ageBottom_anti n (Nat.cast_nonneg _) h).trans hh.1,hh.2⟩

end FPP3
