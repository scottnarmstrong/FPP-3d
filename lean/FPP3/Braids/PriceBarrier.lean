module

public import FPP3.Braids.EnvelopeMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Penalties force initial positions to the chosen center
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


noncomputable def priceBarrier (δ : ℝ) : ℝ := √(1+δ^2)-1

theorem priceBarrier_pos (hδ : 0 < δ) : 0 < priceBarrier δ := by
  apply sub_pos.mpr
  rw [Real.lt_sqrt (by norm_num)]
  linarith only [sq_pos_of_pos hδ]

theorem startPenalty_barrier (hℓ : 0 ≤ ℓ) (hd : δ ≤ dist x p) (hδ : 0 < δ) :
    ℓ*priceBarrier δ ≤ startPenalty ℓ p x := by
  rw [dist_eq_norm] at hd
  exact mul_le_mul_of_nonneg_left (sub_le_sub (Real.sqrt_le_sqrt
    (add_le_add le_rfl (pow_le_pow_left₀ hδ.le hd 2))) le_rfl) hℓ

theorem startPenalty_near (hδ : 0 < δ) (hC : 0 ≤ C) (hℓ : C / priceBarrier δ < ℓ)
    (hh : startPenalty ℓ p x ≤ C) : dist x p < δ := by
  have hp := priceBarrier_pos hδ
  have hl := (div_nonneg hC hp.le).trans hℓ.le
  exact lt_of_not_ge fun hd => ((div_lt_iff₀ hp).mp hℓ).not_ge
    ((startPenalty_barrier hl hd hδ).trans hh)

theorem minimizingEndpoint_near (h : UnitEnvelope X K) (hK : 1 ≤ K) (hp : ‖p‖ ≤ R)
    (hδ : 0 < δ) (hℓ : 1 ≤ ℓ) (he : 8*(2*K+2*R+5)/priceBarrier δ < ℓ)
    (hm : freeEndpoint X ℓ p (x,y) = freeMinimum X ℓ p) :
    dist x p < δ := by
  have hr := (norm_nonneg _).trans hp
  have hu := (freeEndpoint_lower h hℓ hp x y).trans
    (hm.le.trans (abs_le.mp (freeMinimum_abs h hℓ hp)).2)
  exact startPenalty_near hδ (by positivity) he
    (by linarith only [hu,norm_nonneg x,norm_nonneg y])

theorem FreeNear.initial_near (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1)
    (hδ : 0 < δ) (he : 8*(2*K+2*R+5)/priceBarrier δ < ℓ) :
    dist (w 0) p < δ := by
  have hr := (norm_nonneg _).trans hp
  apply startPenalty_near hδ (by positivity) he
  change initialPrice ℓ p w ≤ _
  linarith only [hw.start hX h hℓ hp hτ,norm_nonneg (w 0),norm_nonneg (w 1)]

end FPP3
