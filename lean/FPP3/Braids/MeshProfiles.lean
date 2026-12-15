module

public import FPP3.Braids.MotionPriceAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous profile motion and oscillation on all short time windows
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


def MeshProfiles (X : RationalField) (n : ℕ) (ℓ d₀ B : ℝ) : Prop :=
  ∀ a b : ℚ, a ∈ Icc (0:ℚ) 1 → b ∈ Icc (0:ℚ) 1 →
    |(b:ℝ)-a| ≤ 2*dyadicSize n →
    DepartureControl X a b ((2:ℝ)^n) d₀ ∧
    ∀ x y : BraidSpace, ‖x‖ ≤ 2*(2:ℝ)^n → ‖y‖ ≤ 2*(2:ℝ)^n → dist x y ≤ 3*d₀ →
      |departurePrice X a x - departurePrice X b y| ≤ B/100 ∧
      ∀ p : BraidSpace, ‖p‖ ≤ 2*(2:ℝ)^n →
        |arrivalPrice X ℓ p a x - arrivalPrice X ℓ p b y| ≤ B/100

theorem mesh_profile_test (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hn : 2 ≤ n) (hℓ : 1 ≤ ℓ)
    (hR : 2*(2:ℝ)^n ≤ R)
    (hc : ∀ p : BraidSpace, ‖p‖ ≤ 2*(2:ℝ)^n → gateRadius ℓ p (2*(2:ℝ)^n) K ≤ R)
    (hb : MotionBudget X n R v) (hv : ℓ ≤ v)
    (hd : arcMotion (n-2) v ≤ d₀/8) (hp : profileAllowance (n-2) v (3*d₀) ≤ B/100) :
    MeshProfiles X n ℓ d₀ B := by
  intro a b ha hb' hs
  have hh : |(b:ℝ)-a| ≤ dyadicSize (n-2)/2 := by
    rw [dyadicSize_four hn]
    linarith only [hs]
  have hz : ‖(0:BraidSpace)‖ ≤ 2*(2:ℝ)^n := by rw [norm_zero]; positivity
  have hk := Nat.sub_le n 2
  constructor
  · intro x hx w hw t ht
    have hu : ‖x‖ ≤ 2*(2:ℝ)^n := by linarith only [hx,norm_nonneg x]
    have hm := hw.motion hr h hK hℓ ha hu (hc _ hz) hb hv hk t ⟨ht.1,ht.2.trans hb'.2⟩
    have he : (t:ℝ) ≤ b := by exact_mod_cast ht.2
    exact (hm (by linarith only [he,(abs_le.mp hh).2,dyadicSize_pos (n-2)])).trans hd
  intro x y hx hy hxy
  have hm (p : BraidSpace) (hz : ‖p‖ ≤ 2*(2:ℝ)^n) :=
    profile_comparison hr h hK hℓ ha hx (hc p hz) hb hv hk hR hb' hy hxy hh
  exact ⟨(hm _ hz).2.trans hp,fun p he => (hm p he).1.trans hp⟩

end FPP3
