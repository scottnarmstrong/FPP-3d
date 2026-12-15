module

public import FPP3.Braids.PriceDirection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quantitative diameter estimate for the initial positions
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


theorem initialGradient_spread (hν : PerturbationLaw ν) (hℓ : 0 ≤ ℓ)
    (p : BraidSpace) (B : ℝ) (hκ : 0 < κ) (hτ : 0 < τ₀) (hsmall : 16*τ₀ ≤ κ) :
    (ν : Measure RationalField).real
      (vectorSpread 0 1 (initialPrice ℓ p) (initialGradient ℓ p) B (B+1) τ₀ (2*κ)) ≤
      256*ℓ*τ₀/κ^2 := by
  refine (vectorSpread_tail hκ.le (ε := 128*ℓ*τ₀/κ^2) ?_).trans_eq (by ring)
  intro e₀ he
  have hh (w : RationalTrajectory) (_ : TracksIn 0 1 B w) :
      |⟪initialGradient ℓ p w,e₀⟫| ≤ ℓ := by
    refine (abs_real_inner_le_norm _ _).trans ?_
    rw [he,mul_one]
    exact penaltyGradient_norm hℓ _ _
  have hw : TracksIn 0 1 1 (fun _ => e₀) := fun _ _ => he.le
  refine (price_perturbation hν le_rfl zero_le_one
    (constant_track_affine 0 0 e₀) (constant_track_affine 0 1 e₀)
    (constant_track_regular e₀ 0 1) hw (d₀ := 1) (by linarith)
    (initialPrice_local ℓ p) (initialGradient_local ℓ p e₀)
    (initialPrice_continuous ℓ p) ((initialGradient_continuous ℓ p).inner continuous_const)
    (initialPrice_tangent hℓ he p) hh zero_lt_one hκ hℓ hτ (by linarith)).trans_eq ?_
  rw [abs_of_nonneg hℓ]
  ring

theorem initialPosition_spread (hν : PerturbationLaw ν) (hℓ : 1 ≤ ℓ)
    (hp : ‖p‖ ≤ R) (hB : 0 ≤ B) (hκ : 0 < κ) (hτ : 0 < τ₀) (hsmall : 16*τ₀ ≤ κ) :
    (ν : Measure RationalField).real
      (vectorSpread 0 1 (initialPrice ℓ p) (fun w => w 0) B (B+1) τ₀
        (4*(1+(B+R))^3*κ)) ≤ 256*ℓ*τ₀/κ^2 := by
  refine (measureReal_mono ?_).trans (initialGradient_spread hν
    (zero_le_one.trans hℓ) p B hκ hτ hsmall)
  rintro X ⟨w,z,hw,hz,h⟩
  have he := left_mem_Icc.mpr (show (0:ℚ) ≤ 1 by norm_num)
  have hc := penaltyGradient_inverse hℓ hp (hw.1 _ he) (hz.1 _ he)
  have hR := (norm_nonneg _).trans hp
  refine ⟨w,z,hw,hz,?_⟩
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 2*(1+(B+R))^3 by positivity)
  exact lt_of_eq_of_lt (by ring) (h.trans_le hc)

end FPP3
