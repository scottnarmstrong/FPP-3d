module

public import FPP3.Slots.Obstruction
public import FPP3.Track.PortalTail
public import FPP3.Braids.PriceSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The regularity loss at a polynomial block width
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

theorem SlowLaw.portal_polynomial
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hθ : 0 < θ) (B K : ℕ) :
    ∀ᶠ H : ℝ in atTop, ∀ (ν : ProbabilityMeasure RationalField), SlowBase ν ρ →
    ∀ W : ℚ, 1 ≤ W → (W:ℝ) ≤ H^B → FutureMoment ν (2+2*(W:ℝ)) → ∀ z,
      ν.toMeasure.real {u | ¬PortalRegular u W z H θ} ≤ (H^K)⁻¹ := by
  obtain ⟨C,hC,h⟩ := SlowLaw.portal_tail hρ hr hθ
  have hc := zero_lt_one.trans_le hC
  have hf : PowerBound (fun H => C * (1+H^B)^C * H^K) :=
    ((powerBound_const hc.le).mul
      ((powerBound_one.add (powerBound_id.pow B)).rpow hc.le)).mul (powerBound_id.pow K)
  filter_upwards [eventually_ge_atTop (1:ℝ),hf.exp_small (inv_pos.mpr hc) zero_lt_one]
    with H hH hh
  intro ν hν W hw hW hF z
  have hw' : 1 ≤ (W:ℝ) := by exact_mod_cast hw
  refine (h ν hν W z H hw hH hF).trans ?_
  have h₀ : 0 < H := zero_lt_one.trans_le hH
  rw [← one_div,le_div_iff₀ (by positivity),mul_right_comm _ (Real.exp _)]
  rw [show -C⁻¹*H = -H/C by ring] at hh
  refine le_trans ?_ hh
  gcongr

theorem slot_price_bound {Q D : ℝ} (hQ : 0 < Q) (hp : 0 < unitTail ν H)
    (hd : -Real.log (unitTail ν H) ≤ D) (hq : 16 * Real.exp D ≤ Q) :
    16 / Q ≤ unitTail ν H := by
  have he := Real.exp_le_exp.mpr hd
  rw [Real.exp_neg,Real.exp_log hp] at he
  have hi := (mul_le_mul_of_nonneg_left he (by norm_num : (0:ℝ) ≤ 16)).trans hq
  rw [← div_eq_mul_inv,div_le_iff₀ hp] at hi
  rw [div_le_iff₀ hQ,mul_comm]
  exact hi

theorem slot_loss_bound {B w : ℕ} (h : 128 ≤ w) (hb : (w:ℝ) ≤ H^B) :
    (H^(B*60))⁻¹ ≤ 1 / (w:ℝ)^60 := by
  rw [pow_mul,one_div]
  have hw : (0:ℝ) < w := by exact_mod_cast (show 0 < w by omega)
  exact le_of_eq_of_le (one_div _).symm ((one_div_le_one_div_of_le (by positivity : 0 < (w:ℝ)^60)
    (pow_le_pow_left₀ hw.le hb 60)).trans_eq (one_div _))

end FPP3
