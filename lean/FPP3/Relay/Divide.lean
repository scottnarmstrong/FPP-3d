module

public import FPP3.Relay.Pass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The two-interval division rule
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_split_length {l u a b : ℝ} (h : l < u) (ha : 0 < a) (hb : 0 < b)
    (hab : a + b = 1) :
    ∃ d : ℝ, l < d ∧ d < u ∧ d - l = (u - l) * a ∧ u - d = (u - l) * b := by
  let d := l + (u - l) * a
  have he : u - d = (u - l) * b := by
    have he' := congrArg (fun x => (u - l) * x) hab
    dsimp [d] at *
    linarith only [he']
  exact ⟨d, lt_add_of_pos_right _ (mul_pos (sub_pos.mpr h) ha),
    sub_pos.mp (he.symm ▸ mul_pos (sub_pos.mpr h) hb), add_sub_cancel_left _ _, he⟩

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {N k h : ℕ} {a b c H p₀ m A R C α θ p : ℝ} {f : Ω → ℝ} {V : Set Ω}
  {r : RelayRecords μ N H} (D : RelayChanges r p₀)

theorem RelayRecords.sqrt_budget_add (hH : 0 < H) (hab : a ≤ b) (hbc : b ≤ c)
    (hf : RelayBound μ f 1) :
    √(H * r.budget a b f) ^ 2 + √(H * r.budget b c f) ^ 2 =
      √(H * r.budget a c f) ^ 2 := by
  simp only [sq_sqrt (mul_nonneg hH.le (r.budget_nonneg _ _ hf))]
  rw [← mul_add, r.budget_add hab hbc]

/-- Divide the block into fractions `a` and `b`, applying the right estimate first. -/
theorem RelayChanges.estimate_divide (hH : 0 < H) (ha : 0 < a) (hb : 0 < b) (hab : a + b = 1)
    (hk : 0 < k) (hh : 0 < h) (hθ : 0 < θ) (hA : 0 ≤ A) (hR : 0 ≤ R)
    (ea : D.estimate (m * a) k α A) (er : D.estimate (m * b) h θ R) (hp : α * θ ≤ p)
    (hcost : ∀ x z w : ℝ, 0 ≤ x → 0 ≤ z → 0 ≤ w → x ^ 2 + z ^ 2 = w ^ 2 →
      A * x / a + R * z / b ≤ C * w) :
    D.estimate m (k + h) p C := by
  intro l u f V w hl hf hV hr hs
  obtain ⟨d, hld, hdu, he₁, he₂⟩ := relay_split_length w.lt ha hb hab
  have hl₁ := he₁.trans_le (mul_le_mul_of_nonneg_right hl ha.le)
  have hl₂ := he₂.trans_le (mul_le_mul_of_nonneg_right hl hb.le)
  obtain ⟨F, hF, hrF, hsF, hcond, hfF⟩ :=
    D.pass hH hk hθ hR (.inr ⟨hh, er⟩) w hld hdu hl₂ hf hV hr hs
  have wa := w.sub le_rfl hld hdu.le
  have he := D.apply_scaled ea hH hθ.le hA wa hl₁ hF hV hrF hsF
    (r.budget_cond_mono wa hf hF hθ.le hcond)
  have hc := div_le_div_of_nonneg_right
    (hcost _ _ _ (sqrt_nonneg _) (sqrt_nonneg _) (sqrt_nonneg _)
      (RelayRecords.sqrt_budget_add (r := r) hH hld.le hdu.le hf)) (sub_nonneg.mpr w.lt.le)
  rw [add_div, ← div_mul_eq_div_div_swap, ← div_mul_eq_div_div_swap, ← he₁, ← he₂] at hc
  linarith only [hfF, he, hc, mul_le_mul_of_nonneg_right hp (measureReal_nonneg (μ := μ) (s := V))]

end FPP3
