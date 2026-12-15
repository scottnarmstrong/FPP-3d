module

public import FPP3.Braids.MeshCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Control of the modified continuation and both entrance prices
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


def ControlledWindow (X : RationalField) (ℓ : ℝ) (a b : ℚ) (R d₀ B : ℝ) : Prop :=
  DepartureControl X a b R d₀ ∧ ∀ x : BraidSpace, ‖x‖ ≤ R →
    |departurePrice X a x - departurePrice X b x| ≤ B/100 ∧
    ∀ y : BraidSpace, dist x y ≤ d₀ → ∀ p : BraidSpace, ‖p‖ ≤ R →
      |throughPrice X ℓ p a x - throughPrice X ℓ p a y| ≤ B/50

theorem MeshProfiles.window (h : MeshProfiles X n ℓ d₀ B) (hd : 0 ≤ d₀)
    (hd' : d₀ ≤ (2:ℝ)^n) (hj : j ≤ 2^n) :
    ControlledWindow X ℓ (hatTime (2^n) (j-1)) (hatTime (2^n) (j+1)) ((2:ℝ)^n) d₀ B := by
  let a := hatTime (2^n) (j-1)
  have ha := hatTime_mem (show 0 < 2^n by positivity) (j-1)
  have hb := hatTime_mem (show 0 < 2^n by positivity) (j+1)
  refine ⟨h.hat hj,fun x hx => ?_⟩
  have hx' : ‖x‖ ≤ 2*(2:ℝ)^n := by linarith only [hx,norm_nonneg x]
  have hu := (h _ _ ha hb (hatTime_mesh hj)).2 x x hx' hx' (by rw [dist_self]; positivity)
  refine ⟨hu.1,fun y hy p hp => ?_⟩
  have hy' : ‖y‖ ≤ 2*(2:ℝ)^n := by
    have hu' := dist_triangle y x 0
    rw [dist_zero_right,dist_zero_right,dist_comm y x] at hu'
    linarith only [hu',hy,hx,hd']
  have hh : |(a:ℝ)-a| ≤ 2*dyadicSize n := by
    rw [sub_self,abs_zero]
    exact mul_nonneg (by norm_num) (dyadicSize_pos n).le
  have hz := (h a a ha ha hh).2 x y hx' hy' (by linarith only [hy,hd])
  have hm := hz.2 p (by linarith only [hp,norm_nonneg p])
  change |throughPrice X ℓ p a x - throughPrice X ℓ p a y| ≤ _
  unfold throughPrice
  exact abs_le.mpr ⟨by linarith only [(abs_le.mp hz.1).1,(abs_le.mp hm).1],
    by linarith only [(abs_le.mp hz.1).2,(abs_le.mp hm).2]⟩

end FPP3
