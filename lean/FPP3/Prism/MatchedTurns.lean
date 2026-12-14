module

public import FPP3.Prism.TurnBound
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Opposite rotations chosen before seeing the crossing

For a plane in the middle third to half of the trip, the two sines
differ by a factor between one half and one. They give opposite
longitudinal displacements at any sufficiently distant visit.
-/

public section

open IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs Real Set

namespace FPP3

variable {c d w v s t n : ℝ}

theorem matching_sines (hn : 0 < n) (ht : n / 3 ≤ t) (ht' : t ≤ n / 2) (w : ℝ) :
    ∃ v : ℝ, |v| ≤ |w| ∧ w * t = v * (t - n) ∧
      ∀ q : ℝ, 0 ≤ w * q → v * q ≤ -(w * q) / 2 := by
  have hp : 0 < n - t := by linarith
  let r := t / (n - t)
  have hl : 1 / 2 ≤ r := (le_div_iff₀ hp).mpr (by linarith)
  have hr : r ≤ 1 := (div_le_iff₀ hp).mpr (by linarith)
  refine ⟨-r * w, ?_, ?_, ?_⟩
  · rw [abs_mul, abs_neg, abs_of_nonneg (show 0 ≤ r by linarith)]
    exact mul_le_of_le_one_left (abs_nonneg _) hr
  · unfold r
    field_simp
    ring
  intro q hq
  linarith only [mul_le_mul_of_nonneg_right hl hq]

theorem turn_depth_interval (i : Fin 2) (h : c ^ 2 + w ^ 2 = 1)
    (h' : d ^ 2 + v ^ 2 = 1) (hc : 3 / 4 ≤ c) (hd : 3 / 4 ≤ d)
    (hn : 0 < n) (ht : n / 3 ≤ t) (ht' : t ≤ n / 2)
    (hl : 2 ≤ t) :
    t - 2 ∈ Icc (Pt.lon (axialTurn i 0 h 0)) (Pt.lon (axialTurn i 0 h (n • e₁))) ∧
    t + 2 ∈ Icc (Pt.lon (axialTurn i n h' 0)) (Pt.lon (axialTurn i n h' (n • e₁))) := by
  have hz : axialTurn i 0 h 0 = 0 := by simpa using axialTurn_center i 0 h
  rw [hz, axialTurn_center, axialTurn_lon, axialTurn_lon]
  simp only [Pt.lon_zero, Pt.tr_zero, Pt.lon_smul, Pt.lon_e₁, Localization.Pt.tr_smul_e₁,
    PiLp.zero_apply, mul_zero, mul_one, sub_zero, add_zero, zero_add, mem_Icc]
  constructor <;> constructor <;> linarith [mul_le_mul_of_nonneg_right hc hn.le,
    mul_le_mul_of_nonneg_right hd hn.le]

theorem matched_turns (i : Fin 2) (hn : 0 < n) (ht : n / 3 ≤ t) (ht' : t ≤ n / 2)
    (hl : 2 ≤ t) (hw : |w| = s) (hs : s ≤ 1 / 2) :
    ∃ g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2, g 0 = 0 ∧ h (n • e₁) = n • e₁ ∧
      TransverseMotion g (4 * s) ∧ TransverseMotion h (4 * s) ∧
      t - 2 ∈ Icc (Pt.lon (g 0)) (Pt.lon (g (n • e₁))) ∧
      t + 2 ∈ Icc (Pt.lon (h 0)) (Pt.lon (h (n • e₁))) ∧
      ∀ x : Pt 2, Pt.lon x = t → n * s ^ 2 ≤ w * Pt.tr x i / 4 →
        let G := w * Pt.tr x i / 4
        t + G ≤ Pt.lon (g x) ∧ Pt.lon (h x) ≤ t - G ∧
        dist (Pt.tr (g x)) (Pt.tr (h x)) ≤ 4 * s * G := by
  obtain ⟨v, hv, hmatch, hneg⟩ := matching_sines hn ht ht' w
  have hv' := hv.trans_eq hw
  obtain ⟨c, h, hc, hc'⟩ := small_sine_cosine hw.le hs
  obtain ⟨d, h', hd, hd'⟩ := small_sine_cosine hv' hs
  have hs' : s ^ 2 ≤ 1 / 4 := by nlinarith only [hs, (abs_nonneg w).trans_eq hw]
  have hI := turn_depth_interval i h h' (by linarith) (by linarith) hn ht ht' hl
  refine ⟨axialTurn i 0 h, axialTurn i n h', ?_, axialTurn_center i n h',
    axialTurn_transverse i 0 h hc hc' hw.le hs, axialTurn_transverse i n h' hd hd' hv' hs,
    hI.1, hI.2, ?_⟩
  · simpa using axialTurn_center i 0 h
  intro x hx hq G
  have hp : 0 ≤ w * Pt.tr x i := by
    linarith only [hq, mul_nonneg hn.le (sq_nonneg s)]
  refine ⟨?_, ?_, matched_transverse i h h' hc hc' hd hd' hw hmatch hx hp⟩
  · rw [axialTurn_lon, hx]
    unfold G
    linarith only [hq, hp, mul_le_mul_of_nonneg_right hc (show 0 ≤ t by linarith),
      mul_le_mul_of_nonneg_right (show t ≤ n by linarith) (sq_nonneg s)]
  rw [axialTurn_lon, hx]
  unfold G
  linarith only [hq, hneg _ hp, mul_le_mul_of_nonneg_right hd (show 0 ≤ n - t by linarith),
    mul_nonneg (show 0 ≤ t by linarith) (sq_nonneg s)]

end FPP3
