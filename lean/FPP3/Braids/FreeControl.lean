module

public import FPP3.Braids.FreeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform confinement and modulus of near-minimizers
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


noncomputable def freeRadius (K R : ℝ) :=
  confinementRadius 1 K (8*(2*K+2*R+5)) (K+R+3)

noncomputable def freeControl (K R : ℝ) :=
  1 + 8*(2*K+2*R+5) + freeRadius K R + actionModulus 1 K (freeRadius K R) (K+R+3)

theorem freeRadius_nonneg (hK : 0 ≤ K) (hR : 0 ≤ R) : 0 ≤ freeRadius K R :=
  confinementRadius_nonneg zero_le_one hK (by positivity) _

theorem freeControl_bounds (hK : 0 ≤ K) (hR : 0 ≤ R) :
    1 ≤ freeControl K R ∧ 8*(2*K+2*R+5) ≤ freeControl K R ∧
    freeRadius K R ≤ freeControl K R ∧
    actionModulus 1 K (freeRadius K R) (K+R+3) ≤ freeControl K R := by
  have hr := freeRadius_nonneg hK hR
  have hm : 0 ≤ actionModulus 1 K (freeRadius K R) (K+R+3) := sqrt_nonneg _
  unfold freeControl
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [hK,hR,hr,hm]

theorem FreeNear.radius (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) :
    TracksIn 0 1 (freeRadius K R) w := by
  have he : 0 ≤ initialPrice ℓ p w := startPenalty_nonneg (zero_le_one.trans hℓ) _ _
  have hx : ‖w 0‖ ≤ 8*(2*K+2*R+5) := by
    linarith only [hw.start hX h hℓ hp hτ,he,norm_nonneg (w 1)]
  intro t ht
  exact action_confinement (h.linear hK) (zero_le_one.trans hK) zero_le_one
    (by norm_num) ht hx (hw.action hX h hℓ hp hτ)

theorem FreeNear.control (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) :
    initialPrice ℓ p w ≤ freeControl K R ∧ TracksIn 0 1 (freeControl K R) w ∧
      TrackHolder 0 1 (freeControl K R) w := by
  have hr := hw.radius hX h hK hℓ hp hτ
  obtain ⟨_,hs,hr',hm⟩ := freeControl_bounds (zero_le_one.trans hK) ((norm_nonneg _).trans hp)
  have he := action_holder (h.linear hK) zero_le_one (zero_le_one.trans hK)
    (by norm_num : ((1:ℚ):ℝ)-((0:ℚ):ℝ) ≤ 1) hr (hw.action hX h hℓ hp hτ)
  refine ⟨?_,fun i hi => (hr i hi).trans hr',fun i hi j hj =>
    (he i hi j hj).trans (mul_le_mul_of_nonneg_right hm (sqrt_nonneg _))⟩
  linarith only [hw.start hX h hℓ hp hτ,hs,norm_nonneg (w 0),norm_nonneg (w 1)]

end FPP3
