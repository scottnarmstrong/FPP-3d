module

public import FPP3.Braids.OptimizerMeasurable
public import FPP3.Braids.ActionControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price and endpoint bounds independent of steepness
-/

public section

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


theorem freeMinimum_abs (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) :
    |freeMinimum X ℓ p| ≤ K+R+2 := by
  have ha := freeMinimum_attained h hℓ p
  apply abs_le.mpr
  constructor
  · obtain ⟨⟨x,y⟩,he⟩ := ha.1
    rw [← he]
    linarith only [freeEndpoint_lower h hℓ hp x y,norm_nonneg x,norm_nonneg y,
      startPenalty_nonneg (zero_le_one.trans hℓ) p x]
  · have hh := (ha.2 (mem_range_self (p,p))).trans (freeEndpoint_at_center h ℓ hp)
    linarith only [hh,hp,norm_nonneg p]

theorem FreeNear.upper (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) :
    ActionLe X w (Icc 0 1) 0 1 (K+R+3 - initialPrice ℓ p w) := by
  refine ((freeNear_iff_action hX h hℓ).mp hw).raise (sub_le_sub ?_ le_rfl)
  linarith only [(abs_le.mp (freeMinimum_abs h hℓ hp)).2,hτ]

theorem FreeNear.action (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) :
    ActionLe X w (Icc 0 1) 0 1 (K+R+3) :=
  (hw.upper hX h hℓ hp hτ).raise (sub_le_self _
    (startPenalty_nonneg (zero_le_one.trans hℓ) _ _))

theorem FreeNear.start (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) :
    ‖w 0‖ + ‖w 1‖ + initialPrice ℓ p w ≤ 8*(2*K+2*R+5) := by
  have he : X unitStep (w 0,w 1) ≤ K+R+3-initialPrice ℓ p w :=
    actionLe_link (hw.upper hX h hℓ hp hτ) (left_mem_Icc.mpr zero_le_one)
      (right_mem_Icc.mpr zero_le_one) zero_lt_one
  have hl := freeEndpoint_lower h hℓ hp (w 0) (w 1)
  simp only [freeEndpoint,initialPrice] at he hl ⊢
  linarith only [he,hl]

end FPP3
