module

public import FPP3.Relay.Budget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Size-independent bounds and interpolation
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_square_bound {d : ℝ} (hd : 0 < d) (H u x : ℝ) :
    2 * H * u * x ≤ H ^ 2 * (d * x ^ 2) + u ^ 2 * d⁻¹ := by
  apply (mul_le_mul_iff_left₀ hd).mp
  rw [add_mul, mul_assoc (u ^ 2), inv_mul_cancel₀ hd.ne', mul_one]
  nlinarith only [sq_nonneg (H * d * x - u)]

theorem relay_small_real {s u X C : ℝ} (hs : 0 < s) (hs' : s ≤ 2) (hC : 2 ≤ C)
    (h : s * u ^ 2 ≤ X) : u ≤ C * √X / s := by
  have hx : 0 ≤ X := (mul_nonneg hs.le (sq_nonneg _)).trans h
  have hC' : 0 ≤ C := by linarith
  apply (le_div_iff₀ hs).mpr
  apply le_of_sq_le_sq _ (mul_nonneg hC' (sqrt_nonneg _))
  calc
    _ = s * (s * u ^ 2) := by ring
    _ ≤ C ^ 2 * X := mul_le_mul (by nlinarith) h (mul_nonneg hs.le (sq_nonneg _)) (sq_nonneg _)
    _ = _ := by rw [mul_pow, sq_sqrt hx]

theorem relay_sqrt_scale {X Y H t : ℝ} (hH : 0 ≤ H) (ht : 0 ≤ t) (h : t ^ 2 * X ≤ Y) :
    t * √(H * X) ≤ √(H * Y) := by
  have ha := sqrt_le_sqrt (mul_le_mul_of_nonneg_left h hH)
  rwa [mul_left_comm H, Real.sqrt_mul (sq_nonneg _), sqrt_sq ht] at ha

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {N h : ℕ} {a b H K p₀ p p' m C C' t : ℝ} {f F : Ω → ℝ} {V : Set Ω}

theorem RelayRecords.lower_weight (r : RelayRecords μ N H) (hH : 0 < H)
    (hf : RelayBound μ f K) (j : Fin N) :
    (∫ ω, f ω ∂μ) ^ 2 ≤ H * ∫ ω, f ω * r.weight j f ω ∂μ := by
  rw [r.integral_weight j hf]
  let u := ∫ ω, f ω ∂μ
  have hi := ((r.density_bound j).mul (hf.cond (r.le j)).sq).integrable
  have h := integral_mono_ae (integrable_condExp.const_mul (2 * H * u))
    ((hi.const_mul (H ^ 2)).add ((r.integrable j).const_mul (u ^ 2)))
    (show ∀ᵐ ω ∂μ, 2 * H * u * μ[f | r.past j] ω ≤
        H ^ 2 * (r.density j ω * μ[f | r.past j] ω ^ 2) + u ^ 2 * (r.density j ω)⁻¹
      from (r.pos j).mono fun _ hd => relay_square_bound hd H u _)
  simp only [Pi.add_apply] at h
  rw [integral_add (hi.const_mul _) ((r.integrable j).const_mul _),
    integral_const_mul, integral_condExp (r.le j), integral_const_mul, integral_const_mul] at h
  apply (mul_le_mul_iff_right₀ hH).mp
  unfold u at h
  nlinarith only [h, mul_le_mul_of_nonneg_left (r.mass j) (sq_nonneg (∫ ω, f ω ∂μ))]

theorem RelayRecords.lower_budget (r : RelayRecords μ N H) (hH : 0 < H)
    (w : RelayWindow N a b) (hf : RelayBound μ f K) :
    (b - a) * (∫ ω, f ω ∂μ) ^ 2 ≤ H * r.budget a b f := by
  rw [← sum_relayLength w, Finset.sum_mul, RelayRecords.budget, Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  rw [mul_left_comm H]
  exact mul_le_mul_of_nonneg_left (r.lower_weight hH hf j) (relayLength_nonneg _ _ _)

variable {r : RelayRecords μ N H} (D : RelayChanges r p₀)

theorem RelayChanges.estimate_small (hH : 0 < H) (hm : m ≤ 2) (hp : 0 ≤ p) (hC : 2 ≤ C) :
    D.estimate m h p C := by
  intro a b f V w hl hf _ _ _
  exact (relay_small_real (sub_pos.mpr w.lt) (hl.trans hm) hC (r.lower_budget hH w hf)).trans
    (le_add_of_nonneg_left (mul_nonneg hp measureReal_nonneg))

theorem RelayChanges.estimate_unit (hH : 0 < H) (hp : 0 ≤ p) (hp' : p₀ ≤ p) (hC : 2 ≤ C) :
    D.estimate m 1 p C := by
  intro a b f V w _ hf hV hr hs
  rcases le_total (b - a) 2 with hl | hl
  · exact D.estimate_small hH le_rfl hp hC w hl hf hV hr hs
  have hu := D.unit w (w.hasCell hl) hf.positiveSet hV hr hs
  refine (hf.integral_le_support.trans hu).trans ?_
  exact (mul_le_mul_of_nonneg_right hp' measureReal_nonneg).trans
    (le_add_of_nonneg_right (div_nonneg (mul_nonneg (by linarith) (sqrt_nonneg _))
      (sub_nonneg.mpr w.lt.le)))

omit [IsFiniteMeasure μ]

theorem RelayChanges.estimate_mono (e : D.estimate m h p C) (hp : p ≤ p') (hC : C ≤ C') :
    D.estimate m h p' C' := by
  intro a b f V w hl hf hV hr hs
  exact (e w hl hf hV hr hs).trans (add_le_add (mul_le_mul_of_nonneg_right hp measureReal_nonneg)
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hC (sqrt_nonneg _))
      (sub_nonneg.mpr w.lt.le)))

theorem RelayChanges.estimate_mix (e : D.estimate m h p C) (e' : D.estimate m h p' C')
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    D.estimate m h ((1 - t) * p + t * p') ((1 - t) * C + t * C') := by
  intro a b f V w hl hf hV hr hs
  have h₁ := mul_le_mul_of_nonneg_left (e w hl hf hV hr hs) (sub_nonneg.mpr ht')
  have h₂ := mul_le_mul_of_nonneg_left (e' w hl hf hV hr hs) ht
  simp only [div_eq_mul_inv] at h₁ h₂ ⊢
  linarith only [h₁, h₂]

/-- Apply an estimate to a scaled input, with error measured at the original input. -/
theorem RelayChanges.apply_scaled (e : D.estimate m h p C) (hH : 0 < H)
    (ht : 0 ≤ t) (hC : 0 ≤ C) (w : RelayWindow N a b) (hl : b - a ≤ m)
    (hF : RelayBound μ F 1) (hV : MeasurableSet V) (hr : ∀ᵐ ω ∂μ, 0 < F ω → ω ∈ D.ready a b)
    (hs : D.sends a b h {ω | 0 < F ω} V)
    (hB : t ^ 2 * r.budget a b F ≤ r.budget a b f) :
    t * (∫ ω, F ω ∂μ) ≤ t * p * μ.real V + C * √(H * r.budget a b f) / (b - a) := by
  have h := mul_le_mul_of_nonneg_left (e w hl hF hV hr hs) ht
  rw [mul_add, ← mul_assoc, ← mul_div_assoc, mul_left_comm t C] at h
  exact h.trans (add_le_add le_rfl (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (relay_sqrt_scale hH.le ht hB) hC) (sub_nonneg.mpr w.lt.le)))

end FPP3
