module

public import FPP3.Slots.PortalProbability
public import FPP3.Track.SlotGrid
public import FPP3.Scale.Parameters
public import FPP3.Slow.SlowFastPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reconciling the parameters of the grid and the count
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

theorem slot_wide {w : ℕ} (h : 128 ≤ H) (hw : H^4 ≤ (w:ℝ)) : 128 ≤ w := by
  have hh : (128:ℝ) ≤ w := h.trans ((le_self_pow₀ (by linarith) (by decide : 4 ≠ 0)).trans hw)
  exact_mod_cast hh

theorem slot_choice_limits {c : ℝ} {w n r : ℕ}
    (hc : 1 ≤ c) (hH : 128 ≤ H) (hw : 128 ≤ w)
    (hh : c * (H + n) * (w:ℝ)^2 ≤ (2:ℝ)^r) :
    w ≤ (2:ℕ)^r ∧ c * (H + n) * ((w:ℚ):ℝ) * 2^n ≤ ((2^r:ℕ):ℝ)*2^n ∧
    c * (H+n) * ((w:ℚ):ℝ)^2 ≤ ((2^r:ℕ):ℝ) := by
  have h₁ : (1:ℝ) ≤ w := by exact_mod_cast (show 1 ≤ w by omega)
  have h₂ : (1:ℝ) ≤ H+n := by linarith only [hH,Nat.cast_nonneg (α := ℝ) n]
  have h₃ := one_le_mul_of_one_le_of_one_le hc h₂
  have h₄ := (mul_le_mul_of_nonneg_left (le_self_pow₀ h₁ (by decide : 2 ≠ 0))
    (zero_le_one.trans h₃)).trans hh
  have h₅ := (le_mul_of_one_le_left (Nat.cast_nonneg w) h₃).trans h₄
  refine ⟨by exact_mod_cast h₅,?_,?_⟩
  · push_cast
    exact mul_le_mul_of_nonneg_right h₄ (by positivity)
  push_cast
  exact hh

theorem slot_portal_parameters (hε : 0 < ε) (he : ε ≤ 1) (hΛ : 0 < Λ)
    (ha : Λ ≤ ε/10^15) (hζ : 0 < ζ) (hb : ζ ≤ Λ/4)
    (hH : 128 ≤ H) (hh : 4/Λ ≤ H) (hw : H^4 ≤ (W:ℝ)) :
    PortalScale W H ε ζ Λ Λ ∧ 2 ≤ Real.sqrt (Λ*H) := by
  have hu : 4 ≤ Λ * H := by rw [mul_comm]; exact (div_le_iff₀ hΛ).mp hh
  exact ⟨⟨hε,he,hΛ,ha,hζ,hb,hΛ,le_rfl,by linarith,hH,hw⟩,
    (Real.le_sqrt (by norm_num) (by positivity)).mpr (by norm_num; exact hu)⟩

end FPP3
