module

public import FPP3.Braids.ArcHalving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Optimal profiles move by at most the velocity budget times a single logarithm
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


theorem PricedArc.halve_right (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hu : u ∈ Icc a b) (hs : (b:ℝ)-u ≤ dyadicSize (k+1))
    (hi : ∀ t ∈ Icc a b, (b:ℝ)-t ≤ dyadicSize k → dist (w b) (w t) ≤ arcMotion k v) :
    dist (w b) (w u) ≤ arcMotion (k+1) v := by
  rw [dyadicSize_half] at hs
  by_cases h₀ : (b:ℝ)-a ≤ dyadicSize k
  · exact (h.pieces hb hv ha hc hw hk hu h₀).2.trans (arcMotion_succ_lower _ hv)
  rcases hu.2.eq_or_lt with he|hl
  · rw [he,dist_self]
    exact (by have := dyadicSize_pos k; positivity : 0 ≤ 4*dyadicSize k*v).trans
      (arcMotion_succ_lower _ hv)
  let t := u+u-b
  have ht : t < u := by unfold t; linarith only [hl]
  have hh : (t:ℝ) = (u:ℝ)+(u:ℝ)-b := by unfold t; push_cast; rfl
  have h₁ : (b:ℝ)-t ≤ dyadicSize k := by linarith only [hs,hh]
  have h₂ : a ≤ t := by
    exact_mod_cast (show (a:ℝ) ≤ t by linarith only [h₁,h₀])
  have hm := (h.midpoint hb hv ha hc hw hk h₂ ht hl le_rfl (by linarith only [hh]) h₁).2
  rw [arcMotion_recurrence]
  exact hm.trans (add_le_add (div_le_div_of_nonneg_right
    (hi t ⟨h₂,ht.le.trans hl.le⟩ h₁) (by norm_num)) le_rfl)

theorem PricedArc.motion (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n) :
    (∀ t ∈ Icc a b, (t:ℝ)-a ≤ dyadicSize k → dist (w a) (w t) ≤ arcMotion k v) ∧
    (∀ t ∈ Icc a b, (b:ℝ)-t ≤ dyadicSize k → dist (w b) (w t) ≤ arcMotion k v) := by
  induction k with
  | zero =>
    have h₁ : (0:ℝ) ≤ a := by exact_mod_cast ha
    have h₂ : (b:ℝ) ≤ 1 := by exact_mod_cast hc
    have hs : (b:ℝ)-a ≤ dyadicSize 0 := by
      simp only [dyadicSize,pow_zero,inv_one]
      linarith only [h₁,h₂]
    have he : arcMotion 0 v = 4*dyadicSize 0*v := by simp [arcMotion]
    rw [he]
    exact ⟨fun _ ht _ => (h.pieces hb hv ha hc hw hk ht hs).1,
      fun _ ht _ => (h.pieces hb hv ha hc hw hk ht hs).2⟩
  | succ k ih =>
    have hl := (Nat.le_succ k).trans hk
    exact ⟨fun _ ht hs => h.halve_left hb hv ha hc hw hl ht hs (ih hl).1,
      fun _ ht hs => h.halve_right hb hv ha hc hw hl ht hs (ih hl).2⟩

end FPP3
