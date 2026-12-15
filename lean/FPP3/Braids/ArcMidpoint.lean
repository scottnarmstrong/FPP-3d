module

public import FPP3.Braids.ArcPieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Scale-by-scale contraction of the distance to a geodesic midpoint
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


theorem PricedArc.midpoint (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hd : a ≤ d) (hu : d < u) (hu' : u < e) (he : e ≤ b)
    (ht : (e:ℝ)-u = (u:ℝ)-d) (hs : (e:ℝ)-d ≤ dyadicSize k) :
    dist (w d) (w u) ≤ dist (w d) (w e)/2 + 2*dyadicSize k*v ∧
    dist (w e) (w u) ≤ dist (w e) (w d)/2 + 2*dyadicSize k*v := by
  have h₀ := hu.trans hu'
  have h₁ : 0 < (u:ℝ)-d := sub_pos.mpr (by exact_mod_cast hu)
  have h₂ : (e:ℝ)-d = 2*((u:ℝ)-d) := by linarith only [ht]
  have h₃ : (u:ℝ)-d ≤ dyadicSize k := by linarith only [h₁,h₂,hs]
  have ha' := ha.trans hd
  have hc' := he.trans hc
  have hl := hw d ⟨hd,h₀.le.trans he⟩
  have hm := hw u ⟨hd.trans hu.le,hu'.le.trans he⟩
  have hr := hw e ⟨hd.trans h₀.le,he⟩
  have hh := hb.kinetic_upper hk ha' hu (hu'.le.trans hc') h₃ hl hm
  have hh' := hb.kinetic_upper hk (ha'.trans hu.le) hu' hc' (ht.trans_le h₃) hm hr
  have hv' := (abs_le.mp (hb k hk d e ha' h₀ hc' hs _ _ hl hr)).2
  rw [ht] at hh'
  rw [rationalError,h₂] at hv'
  have hp : kinetic ((u:ℝ)-d) (w d) (w u) + kinetic ((u:ℝ)-d) (w u) (w e) ≤
      kinetic (2*((u:ℝ)-d)) (w d) (w e) + 3*dyadicSize k*v^2 := by
    linarith only [hh,hh',hv',h.1 d u e hd hu hu' he]
  exact ⟨kinetic_midpoint_distance h₁ (h₂.symm.trans_le hs) hv hp,
    kinetic_midpoint_reverse h₁ (h₂.symm.trans_le hs) hv hp⟩

end FPP3
