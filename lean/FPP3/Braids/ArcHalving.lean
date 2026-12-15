module

public import FPP3.Braids.ArcMidpoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Endpoint motion propagated down one dyadic level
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


noncomputable def arcMotion (k : ℕ) (v : ℝ) : ℝ :=
  4*((k:ℝ)+1)*dyadicSize k*v

theorem arcMotion_recurrence (k : ℕ) (v : ℝ) :
    arcMotion (k+1) v = arcMotion k v / 2 + 2*dyadicSize k*v := by
  rw [arcMotion,arcMotion,Nat.cast_succ,dyadicSize_half]
  ring

theorem arcMotion_succ_lower (k : ℕ) (hv : 0 ≤ v) :
    4*dyadicSize k*v ≤ arcMotion (k+1) v := by
  rw [arcMotion,Nat.cast_succ,dyadicSize_half]
  have hs := dyadicSize_pos k
  linarith only [mul_nonneg (Nat.cast_nonneg k : 0 ≤ (k:ℝ)) (mul_nonneg hs.le hv)]

theorem PricedArc.halve_left (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hu : u ∈ Icc a b) (hs : (u:ℝ)-a ≤ dyadicSize (k+1))
    (hi : ∀ t ∈ Icc a b, (t:ℝ)-a ≤ dyadicSize k → dist (w a) (w t) ≤ arcMotion k v) :
    dist (w a) (w u) ≤ arcMotion (k+1) v := by
  rw [dyadicSize_half] at hs
  by_cases h₀ : (b:ℝ)-a ≤ dyadicSize k
  · exact (h.pieces hb hv ha hc hw hk hu h₀).1.trans (arcMotion_succ_lower _ hv)
  rcases hu.1.eq_or_lt with he|hl
  · rw [← he,dist_self]
    exact (by have := dyadicSize_pos k; positivity : 0 ≤ 4*dyadicSize k*v).trans
      (arcMotion_succ_lower _ hv)
  let t := u+u-a
  have ht : u < t := by unfold t; linarith only [hl]
  have hh : (t:ℝ) = (u:ℝ)+(u:ℝ)-a := by unfold t; push_cast; rfl
  have h₁ : (t:ℝ)-a ≤ dyadicSize k := by linarith only [hs,hh]
  have h₂ : t ≤ b := by
    exact_mod_cast (show (t:ℝ) ≤ b by linarith only [h₁,h₀])
  have hm := (h.midpoint hb hv ha hc hw hk le_rfl hl ht h₂ (by linarith only [hh]) h₁).1
  rw [arcMotion_recurrence]
  exact hm.trans (add_le_add (div_le_div_of_nonneg_right
    (hi t ⟨hl.le.trans ht.le,h₂⟩ h₁) (by norm_num)) le_rfl)

end FPP3
