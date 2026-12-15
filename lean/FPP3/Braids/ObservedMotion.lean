module

public import FPP3.Braids.MeshSpeed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Deriving the deterministic motion hypotheses simultaneously over all dyadic scales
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem motionWidth_all (h : GaugeRatioControl ν ρ 1 K) (hK : 1 ≤ K)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hm : K*R ≤ (2:ℝ)^m * dyadicSize n) :
    ∀ k ≤ n, R ≤ (2:ℝ)^m * motionWidth ν ρ k := by
  intro k hk
  have hh := motionWidth_floor h hK hν hr hk
  refine le_of_mul_le_mul_left ?_ (zero_lt_one.trans_le hK)
  exact hm.trans ((mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ (2:ℝ)^m)).trans_eq (by ring))

theorem MotionObservations.budget (h : MotionObservations ν ρ C v n X)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hg : GaugeRatioControl ν ρ 1 K)
    (hK : 1 ≤ K) (hm : K*R ≤ (2:ℝ)^m * dyadicSize n)
    (hd : 2*K*enlargedBudget ρ C v m 0 ≤ D^2) :
    MotionBudget X n R (D * motionSpeed ν ρ n) := by
  intro k hk a b ha hab hb hs x y hx hy
  have hl := h.chord hν hr hk ha hab hb hs (motionWidth_all hg hK hν hr hm) hx hy
  have he := motionGauge_ratio hg (zero_le_one.trans hK) hν hr hk
  rw [← motionSpeed_sq hν hr] at he
  have ht : 0 ≤ enlargedBudget ρ C v m 0 :=
    nonneg_of_mul_nonneg_left ((abs_nonneg _).trans hl) (motionGauge_pos hν hr _)
  have hc := mul_le_mul_of_nonneg_right hd (mul_nonneg (dyadicSize_pos k).le
    (sq_nonneg (motionSpeed ν ρ n)))
  exact hl.trans ((mul_le_mul_of_nonneg_left he ht).trans (by linarith only [hc]))

end FPP3
