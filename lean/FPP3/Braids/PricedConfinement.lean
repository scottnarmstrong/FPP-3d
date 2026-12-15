module

public import FPP3.Braids.GateBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement at a prescribed upper bound on the priced action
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def pricedRadius (p : BraidSpace) (B K : ℝ) : ℝ :=
  confinementRadius 1 K (8*(B+K+‖p‖+2)) B

theorem pricedRadius_nonneg (p : BraidSpace) (hB : 0 ≤ B) (hK : 0 ≤ K) :
    0 ≤ pricedRadius p B K :=
  confinementRadius_nonneg zero_le_one hK (by positivity) B

theorem priced_start (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ)
    (hw : ActionLe X w (Icc 0 1) 0 1 (B-initialPrice ℓ p w)) :
    ‖w 0‖ + ‖w 1‖ + initialPrice ℓ p w ≤ 8*(B+K+‖p‖+2) := by
  have he : X unitStep (w 0,w 1) ≤ B-initialPrice ℓ p w :=
    actionLe_link hw (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) zero_lt_one
  have hl := freeEndpoint_lower h hℓ (le_refl ‖p‖) (w 0) (w 1)
  simp only [freeEndpoint,initialPrice] at he hl ⊢
  linarith only [he,hl]

theorem priced_confinement (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ)
    (hw : ActionLe X w (Icc 0 1) 0 1 (B-initialPrice ℓ p w)) :
    TracksIn 0 1 (pricedRadius p B K) w := by
  have hp : 0 ≤ initialPrice ℓ p w := startPenalty_nonneg (zero_le_one.trans hℓ) _ _
  have hx : ‖w 0‖ ≤ 8*(B+K+‖p‖+2) := by
    linarith only [hp,priced_start h hℓ hw,norm_nonneg (w 1)]
  intro t ht
  exact action_confinement (h.linear hK) (zero_le_one.trans hK) zero_le_one (by norm_num)
    ht hx (hw.raise (sub_le_self _ hp))

noncomputable def gateRadius (ℓ : ℝ) (p : BraidSpace) (R K : ℝ) : ℝ :=
  pricedRadius p (gateBudget ℓ p R K) K

theorem gateRadius_nonneg (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (hR : 0 ≤ R) :
    0 ≤ gateRadius ℓ p R K :=
  pricedRadius_nonneg p (gateBudget_nonneg hK hℓ p hR) hK

theorem GateOptimum.radius (hw : GateOptimum X ℓ p a S w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (hs : IsCompact S) (hb : ∀ x ∈ S, ‖x‖ ≤ R) :
    TracksIn 0 1 (gateRadius ℓ p R K) w := by
  have hu := (abs_le.mp (gateMinimum_abs hc hX h (zero_le_one.trans hK)
    hℓ ht p hR hs hb)).2
  exact priced_confinement h hK hℓ (hw.2.2.raise (sub_le_sub hu le_rfl))

end FPP3
