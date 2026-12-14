module

public import FPP3.Prism.MatchedTurns
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Choosing the angular scale from a deviation threshold
-/

@[expose] public section

open Real

namespace FPP3

noncomputable def turnFactor (a b c : ℝ) : ℝ :=
  max 1 (max (2 / c) (max (16 * b / a) (3 / a)))

noncomputable def turnSlope (a b : ℝ) : ℝ := min (1 / 2) (a / (64 * b))

variable {a b c s n D G : ℝ}

theorem turnFactor_one (a b c : ℝ) : 1 ≤ turnFactor a b c := le_max_left _ _

theorem turnFactor_bounds (ha : 0 < a) (hc : 0 < c) (hD : 1 ≤ D)
    (hG : turnFactor a b c * D ≤ G) :
    D ≤ G ∧ 2 ≤ c * G ∧ 16 * b ≤ a * G ∧ 3 * D ≤ a * G := by
  have hp := turnFactor_one a b c
  have hd := zero_le_one.trans hD
  have hK := (le_mul_of_one_le_right (zero_le_one.trans hp) hD).trans hG
  have hh := (max_le_iff.mp hK).2
  have hh' := max_le_iff.mp (max_le_iff.mp hh).2
  refine ⟨(le_mul_of_one_le_left hd hp).trans hG,
    (div_le_iff₀' hc).mp (max_le_iff.mp hh).1, (div_le_iff₀' ha).mp hh'.1, ?_⟩
  have h₃ : 3 / a ≤ turnFactor a b c :=
    le_trans (le_max_right _ _) ((le_max_right _ _).trans (le_max_right _ _))
  have hl := (mul_le_mul_of_nonneg_right h₃ hd).trans hG
  rw [div_mul_eq_mul_div] at hl
  exact (div_le_iff₀' ha).mp hl

theorem turnSlope_pos (ha : 0 < a) (hb : 0 < b) : 0 < turnSlope a b := by
  unfold turnSlope
  positivity

theorem turnSlope_bound (hb : 0 < b) (hs : s ≤ turnSlope a b) :
    s ≤ 1 / 2 ∧ b * (a / (8 * b) + 2 * (4 * s)) ≤ a / 4 := by
  obtain ⟨hu, hv⟩ := le_min_iff.mp hs
  have he : b * (a / (8 * b)) = a / 8 := by field_simp
  rw [le_div_iff₀ (by positivity)] at hv
  exact ⟨hu, by linarith only [hv, he]⟩

theorem turn_sine (ha : 0 < a) (hb : 0 < b) (hn : 0 < n) (hD : 0 < D)
    (hd : D ≤ turnSlope a b ^ 2 * n) :
    ∃ s : ℝ, 0 < s ∧ s ≤ turnSlope a b ∧ n * s ^ 2 = D ∧ s * √(n * D) = D := by
  let s := √(D / n)
  have hs : 0 < s := by unfold s; positivity
  have he : n * s ^ 2 = D := by
    unfold s
    rw [sq_sqrt (by positivity), mul_div_cancel₀ _ hn.ne']
  refine ⟨s, hs, sqrt_le_iff.mpr ⟨(turnSlope_pos ha hb).le, (div_le_iff₀ hn).mpr hd⟩, he, ?_⟩
  refine (sq_eq_sq₀ (by positivity) hD.le).mp ?_
  rw [mul_pow, sq_sqrt (by positivity : 0 ≤ n * D)]
  linear_combination D * he

theorem turn_shift_scale {z q : ℝ} (hs : 0 ≤ s)
    (hD : s * √(n * D) = D)
    (hq : 4 * turnFactor a b c * √(n * D) ≤ z * q) :
    turnFactor a b c * D ≤ s * z * q / 4 := by
  have hh := mul_le_mul_of_nonneg_left hq hs
  linarith only [hh, congrArg (fun x => turnFactor a b c * x) hD]

end FPP3
