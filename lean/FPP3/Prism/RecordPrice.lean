module

public import FPP3.Prism.RecordSize
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Size of the likely joint list

The larger cutoff for prices pays for the union over positions.
-/

public section

open Real

namespace FPP3

variable {a b c B n u ε : ℝ}

theorem record_slack (hB : 100 ≤ B) (hK : turnFactor a b c ≤ B)
    (hb : 0 < b) (hb' : b ≤ B) (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (he : ε ≤ 1) :
    0 ≤ priceSlack b (B ^ 4) c u ε ∧ priceSlack b (B ^ 4) c u ε ≤ B ^ 6 := by
  have hp : 1 ≤ B := by linarith
  have h₀ := zero_lt_one.trans_le hp
  have h₁ : B ≤ B ^ 4 := le_self_pow₀ hp (by decide)
  have hc : 2 / c ≤ B ^ 4 := ((max_le_iff.mp (max_le_iff.mp hK).2).1).trans h₁
  rw [priceSlack, max_eq_left hc]
  refine ⟨by positivity, ?_⟩
  have h₂ : ε ≤ B ^ 5 := he.trans (one_le_pow₀ hp)
  have h₃ : B ^ 4 + u ≤ 2 * B ^ 4 := by linarith only [hu', hp.trans h₁]
  have h₄ := mul_le_mul hb' h₃ (by positivity) h₀.le
  linarith only [hε, h₂, h₄, mul_le_mul_of_nonneg_right hB (show 0 ≤ B ^ 5 by positivity)]

theorem record_price_count (hB : 100 ≤ B) (hK : turnFactor a b c ≤ B)
    (hb : 0 < b) (hb' : b ≤ B) (hu : 0 < u) (hu' : u ≤ 1) (hm : 1 / B ^ 100 ≤ u)
    (hε : 0 ≤ ε) (he : ε ≤ 1) :
    (priceCount b (B ^ 4) c u ε (B ^ 400) : ℝ) ≤ B ^ 510 := by
  have hp : 1 ≤ B := by linarith
  have h₀ := zero_lt_one.trans_le hp
  obtain ⟨hl, hh⟩ := record_slack hB hK hb hb' hu hu' hε he
  have hi : 1 ≤ B ^ 100 * u := (div_le_iff₀' (by positivity)).mp hm
  let L := priceSlack b (B ^ 4) c u ε
  have hL : L ≤ B ^ 400 := hh.trans (pow_le_pow_right₀ hp (by decide))
  have hsum : 2 * B ^ 400 + L + 1 ≤ 4 * B ^ 400 := by
    linarith only [hL, one_le_pow₀ hp (n := 400)]
  have hu₁ : (2 * B ^ 400 + L + 1) / u ≤ 4 * B ^ 500 := by
    rw [div_le_iff₀ hu]
    refine hsum.trans ((le_mul_of_one_le_right (by positivity) hi).trans_eq ?_)
    ring
  unfold priceCount
  push_cast
  have hn : 0 ≤ (2 * B ^ 400 + L + 1) / u := by unfold L; positivity
  have hceil := (Nat.ceil_lt_add_one hn).le
  refine le_trans ?_ (pow_le_pow_right₀ hp (show 501 ≤ 510 by decide))
  linarith only [hceil, hu₁, one_le_pow₀ hp (n := 500),
    mul_le_mul_of_nonneg_right hB (show 0 ≤ B ^ 500 by positivity)]

theorem typical_record_card {m k : ℕ} (hB : 1 ≤ B) (hn : 0 ≤ n)
    (hm : (m : ℝ) ≤ n * B ^ 250) (hk : (k : ℝ) ≤ B ^ 510) :
    ((m * k : ℕ) : ℝ) ≤ n * B ^ 800 := by
  rw [Nat.cast_mul]
  refine (mul_le_mul hm hk (by positivity) (by positivity)).trans ?_
  rw [mul_assoc, ← pow_add]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hB (by decide)) hn

end FPP3
