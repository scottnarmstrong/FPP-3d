module

public import FPP3.Orbit.PowerWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Finite labels and the corrected growth over one doubling
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

variable {R : E → ℝ} {p q r k : ℕ}

/-- Only the labels on the admissible states have to be bounded. -/
def FiniteWindows (P : E → Prop) (Z : E → E) (R : E → ℝ) (p q r : ℕ) : Prop :=
  ∃ (k m : ℕ) (I : E → ℕ), 0 < k ∧ ∀ x, P x → I x ≤ m ∧
    PowerWindow p q r k (I x) (I (Z x)) (R x)

theorem CorrectedStep.windows (hf : CorrectedStep P Z S φ M c d)
    (hz : ∀ x, P x → P (Z x)) (hR : ∀ x, P x → 0 < R x)
    (he : ∀ x, P x → S x 1 = log (R x)/log 2)
    (hr : 0 < r) (ha : (p:ℝ)/r < c) (hb : d < (q:ℝ)/r) :
    FiniteWindows P Z R p q r := by
  obtain ⟨k,hk,h₁,h₂⟩ := grid_slack hr ha hb
  refine ⟨k,⌊((r*k:ℕ):ℝ)*(M+M)⌋₊,scaleLabel φ M (r*k),hk,fun x hx =>
    ⟨(scale_label_bounds (hf x hx).1).1,?_⟩⟩
  have hw := hf.round hz (Nat.mul_pos hr hk) h₁ h₂ hx
  rw [tick_units p k hr,tick_units q k hr,he x hx] at hw
  exact (power_window_iff _ _ _ _ _ _ (hR x hx)).mpr hw

theorem FiniteWindows.correct (hw : FiniteWindows P Z R p q r)
    (hR : ∀ x, P x → 0 < R x) (he : ∀ x, P x → S x 1 = log (R x)/log 2)
    (hr : 0 < r) :
    ∃ (φ : E → ℝ) (M a b : ℝ), (p:ℝ)/r < a ∧ b < (q:ℝ)/r ∧ CorrectedStep P Z S φ M a b := by
  obtain ⟨k,m,I,hk,hw⟩ := hw
  let n : ℝ := ((r*k:ℕ):ℝ)
  have hn : 0 < n := by unfold n; positivity
  refine ⟨fun x => I x/n,m/n,p/(r:ℝ)+1/n,q/(r:ℝ)-1/n,
    lt_add_of_pos_right _ (by positivity),sub_lt_self _ (by positivity),?_⟩
  intro x hx
  obtain ⟨hm,hx'⟩ := hw x hx
  obtain ⟨hl,hu⟩ := (power_window_iff _ _ _ _ _ _ (hR x hx)).mp hx'
  rw [he x hx,mem_Icc,abs_of_nonneg (by positivity : 0 ≤ (I x:ℝ)/n)]
  refine ⟨div_le_div_of_nonneg_right (by exact_mod_cast hm) hn.le,?_⟩
  have hp : (p:ℝ)/r*n = (p:ℝ)*k := tick_units p k hr
  have hq : (q:ℝ)/r*n = (q:ℝ)*k := tick_units q k hr
  constructor <;> apply (mul_le_mul_iff_left₀ hn).mp <;>
    simp only [add_mul,sub_mul,div_mul_cancel₀ _ hn.ne',hp,hq]
  · unfold n
    linarith only [hl]
  unfold n
  linarith only [hu]

end FPP3
