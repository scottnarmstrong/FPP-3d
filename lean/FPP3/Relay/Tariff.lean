module

public import FPP3.Relay.Three
public import FPP3.Relay.Divide
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Closure of the interval estimates under the scalar rules
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_split_three {l u a j r : ℝ} (h : l < u) (ha : 0 < a) (hj : 0 < j) (hr : 0 < r)
    (hs : a + j + r = 1) :
    ∃ b c : ℝ, l < b ∧ b < c ∧ c < u ∧ b - l = (u - l) * a ∧ c - b = (u - l) * j ∧
      u - c = (u - l) * r := by
  let b := l + (u - l) * a
  let c := b + (u - l) * j
  have he : u - c = (u - l) * r := by
    have he' := congrArg (fun x => (u - l) * x) hs
    dsimp [c, b] at *
    linarith only [he']
  exact ⟨b, c, lt_add_of_pos_right _ (mul_pos (sub_pos.mpr h) ha),
    lt_add_of_pos_right _ (mul_pos (sub_pos.mpr h) hj), sub_pos.mp (he.symm ▸ mul_pos (sub_pos.mpr h) hr),
    add_sub_cancel_left _ _, add_sub_cancel_left _ _, he⟩

theorem relay_three_cost {u v s q p p' A J R a j r T x y z C w : ℝ}
    (hs : 0 < s) (hq : 0 < q) (hv : 0 ≤ v) (hp : p' ≤ (1 + q) * p)
    (he : (1 + q) * u ≤ p' * v + A * x / (s * a) + J * y / (s * j) / T + R * z / (s * r))
    (hc : A * x / a + J * y / j / T + R * z / r ≤ (1 + q) * C * w) :
    u ≤ p * v + C * w / s := by
  have hvp := mul_le_mul_of_nonneg_right hp hv
  have hdiv := div_le_div_of_nonneg_right hc hs.le
  rw [div_mul_eq_div_div_swap, div_mul_eq_div_div_swap, div_right_comm (J * y / j),
    div_mul_eq_div_div_swap] at he
  rw [add_div, add_div] at hdiv
  apply (mul_le_mul_iff_right₀ (add_pos zero_lt_one hq)).mp
  simp only [div_eq_mul_inv] at he hdiv ⊢
  linarith only [he, hdiv, hvp]

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {N h k : ℕ} {a j r H m p₀ θ β q γ R₀ R J T p C : ℝ} {A : Fin 8 → ℝ}
  {ρ : RelayRecords μ N H} (D : RelayChanges ρ p₀)

theorem RelayChanges.estimate_three (hH : 0 < H) (ha : 0 < a) (hj : 0 < j) (hr : 0 < r)
    (hs : a + j + r = 1) (hk : 0 < k) (hθ : 0 < θ) (hq : 0 < q)
    (hT : 0 < T) (hA : ∀ i, 0 ≤ A i) (hJ : 0 ≤ J) (hR₀ : 0 ≤ R₀) (hR : 0 ≤ R)
    (er₀ : (h = 0 ∧ θ = 1 ∧ R₀ = 0) ∨ (0 < h ∧ D.estimate (m * r) h θ R₀))
    (ea : ∀ i, D.estimate (m * a) k (tariffAlpha θ q β T i) (A i))
    (ej : D.estimate (m * j) k γ J) (er : D.estimate (m * r) (k + h) β R)
    (hp : θ * γ + q * β ≤ (1 + q) * p)
    (hcost : ∀ x y z w : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ w → x ^ 2 + y ^ 2 + z ^ 2 = w ^ 2 →
      (∑ i, tariffWeight i * A i) * x / a + J * y / j / T + (R₀ + q * R) * z / r ≤
        (1 + q) * C * w) :
    D.estimate m (k + h) p C := by
  intro l u f V w hl hf hV hready hsend
  obtain ⟨b, c, hlb, hbc, hcu, h₁, h₂, h₃⟩ := relay_split_three w.lt ha hj hr hs
  have he := D.three hH hk hθ hq hT hA hJ hR₀ hR er₀ ea ej er w hlb hbc hcu
    (h₁.trans_le (mul_le_mul_of_nonneg_right hl ha.le))
    (h₂.trans_le (mul_le_mul_of_nonneg_right hl hj.le))
    (h₃.trans_le (mul_le_mul_of_nonneg_right hl hr.le)) hf hV hready hsend
  rw [h₁, h₂, h₃] at he
  refine relay_three_cost (sub_pos.mpr w.lt) hq measureReal_nonneg hp he
    (hcost _ _ _ _ (sqrt_nonneg _) (sqrt_nonneg _) (sqrt_nonneg _) (sqrt_nonneg _) ?_)
  rw [RelayRecords.sqrt_budget_add hH hlb.le hbc.le hf,
    RelayRecords.sqrt_budget_add hH (hlb.trans hbc).le hcu.le hf]

theorem RelayChanges.tariffRules (hH : 0 < H) : TariffRules D.estimate p₀ where
  small := fun _ hm _ hp hC => D.estimate_small hH hm hp.le hC
  unit := fun _ hp hp' hC => D.estimate_unit hH hp.le hp' hC
  mono := fun e hp hC => D.estimate_mono e hp hC
  mix := fun e e' ht ht' => D.estimate_mix e e' ht ht'
  divide := fun _ ha hr hs hk hh _ hθ hA hR _ =>
    D.estimate_divide hH ha hr hs hk hh hθ hA hR
  three := fun _ ha hj hr hs hk hθ hq _ _ hT _ hA hJ hR₀ hR _ =>
    D.estimate_three hH ha hj hr hs hk hθ hq hT hA hJ hR₀ hR

end FPP3
