module

public import FPP3.Prism.RecordPlanes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An ambient alphabet with no clipping on the selected paths
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs Set Real

namespace FPP3

noncomputable def recordExtent (n : ℝ) : ℕ := ⌈n ^ 2⌉₊

abbrev TripRecord (n : ℝ) := CrossingRecord (recordExtent n) (recordExtent n)

variable {a b B n u t ε : ℝ}

theorem tripRecord_card (hn : 5 ≤ n) : (Fintype.card (TripRecord n) : ℝ) ≤ n ^ 9 := by
  have hp : 1 ≤ n := by linarith
  have hn' := zero_lt_one.trans_le hp
  have hm : (recordExtent n : ℝ) < n ^ 2 + 1 := Nat.ceil_lt_add_one (sq_nonneg _)
  have hh : 2 * (recordExtent n : ℝ) + 1 ≤ n ^ 3 := by
    linarith only [hm, one_le_pow₀ hp (n := 2),
      mul_le_mul_of_nonneg_right hn (sq_nonneg n)]
  unfold TripRecord
  rw [crossingRecord_card]
  push_cast
  rw [← pow_succ]
  exact (pow_le_pow_left₀ (by positivity) hh 3).trans_eq (by ring)

theorem record_extent_bound (ha : 0 < a) (hb : 0 < b) (hB : 1 ≤ B)
    (hb' : b ≤ B) (ha' : (b + 1) / a ≤ B) (hn : B ^ 800 ≤ n)
    (hm : 1 / B ^ 100 ≤ u) (he : ε ≤ 1) :
    (b * n + ε) / a ≤ u * recordExtent n ∧ b * ((b * n + ε) / a) ≤ u * recordExtent n := by
  have hp := zero_lt_one.trans_le hB
  have hn' := (one_le_pow₀ hB).trans hn
  have hn₀ := zero_lt_one.trans_le hn'
  have hu : 0 < u := lt_of_lt_of_le (by positivity) hm
  have hL : (b * n + ε) / a ≤ B * n := by
    rw [div_le_iff₀ ha]
    have hh := mul_le_mul_of_nonneg_right ((div_le_iff₀ ha).mp ha') hn₀.le
    linarith only [he, hn', hh]
  have hM : B * (B * n) ≤ u * recordExtent n := by
    refine le_trans ?_ (mul_le_mul hm (Nat.le_ceil (n ^ 2)) (sq_nonneg _) hu.le)
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    calc
      _ = B ^ 102 * n := by ring
      _ ≤ n * n := mul_le_mul_of_nonneg_right
        ((pow_le_pow_right₀ hB (by decide : 102 ≤ 800)).trans hn) hn₀.le
      _ = _ := by ring
  exact ⟨hL.trans ((le_mul_of_one_le_left (by positivity) hB).trans hM),
    ((mul_le_mul_of_nonneg_left hL hb.le).trans (mul_le_mul_of_nonneg_right hb' (by positivity))).trans hM⟩

theorem tripRecord_floor {ρ : Pt 2 → ℝ} {γ : RectifiableCurve (Pt 2)}
    (hm : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hn : 0 ≤ n) (hu : 0 < u) (hε : 0 ≤ ε)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = n • e₁) (hγ : NearCurve ρ ε γ)
    (ht : t ∈ Icc 0 n) (hL : (b * n + ε) / a ≤ u * recordExtent n)
    (hR : b * ((b * n + ε) / a) ≤ u * recordExtent n) :
    let d := recordCode (recordExtent n) (recordExtent n) u t ρ γ
    (∀ i, tickValue (d.1 i) = ⌊Pt.tr (crossingPoint Pt.lon γ t) i / u⌋) ∧
      tickValue d.2 = ⌊arrival ρ γ t / u⌋ := by
  have hl := near_path_length hm ha hb hε hγ
  rw [h0, h1, dist_zero_left, norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_nonneg hn, mul_one] at hl
  have ht' : t ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by simpa [Pt.lon_smul] using ht
  have hpos := crossing_point_bound h0 h1 ht' (hl.trans hL)
  have hb' : 0 ≤ b := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hp := arrival_bound (fun z => (hb z).2) hb' h0 h1 ht' hl
  exact ⟨fun i => meshTick_floor hu ((Profiles.abs_tr_apply_le_norm _ i).trans hpos),
    meshTick_floor hu ((abs_of_nonneg hp.1).le.trans (hp.2.trans hR))⟩

end FPP3
