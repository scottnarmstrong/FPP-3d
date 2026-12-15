module

public import FPP3.Braids.RestoreChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Kinetic cancellation in the cost of restoring a path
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}

def LocalErrorGap (X Y : RationalField) (a b : ℚ) (U : Set BraidSpace) (C : ℝ) : Prop :=
  ∀ d e : ℚ, a ≤ d → d < e → e ≤ b → ∀ x ∈ U, ∀ y ∈ U,
    |rationalError X d e x y| + |rationalError Y d e x y| ≤ C

theorem LocalErrorGap.symm (h : LocalErrorGap X Y a b U C) :
    LocalErrorGap Y X a b U C := by
  intro d e hd hde he x hx y hy
  rw [add_comm]
  exact h _ _ hd hde he _ hx _ hy

theorem LocalErrorGap.cost (h : LocalErrorGap X Y a b U C)
    (hd : a ≤ d) (hde : d < e) (he : e ≤ b) (hx : x ∈ U) (hy : y ∈ U) :
    Y (rationalStep d e hde) (x,y) ≤ X (rationalStep d e hde) (x,y) + C := by
  have hh := h d e hd hde he _ hx _ hy
  have ht := (add_le_add (neg_le_abs (rationalError X d e x y))
    (le_abs_self (rationalError Y d e x y))).trans hh
  rw [rationalError,rationalError,rationalCost_apply _ hde,rationalCost_apply _ hde] at ht
  linarith only [ht]

theorem restore_cost (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hab : a < b) (hw : ActionLe X w (Icc a b) a b D)
    (hε : 0 < ε) (hU : ∀ x ∈ E, closedBall x ε ⊆ E') (hC : 0 ≤ C)
    (hg : LocalErrorGap X Y a b E' C) :
    Y (rationalStep a b hab) (w a,w b) ≤ D+C := by
  rw [← confinedCrossing_univ hY hc hab]
  refine restore_path hX hY hc hs hab hw hε hU (fun _ _ => mem_univ _) hC ?_
  intro d e hd hde he x hx y hy c hh
  rw [confinedCrossing_univ hY hc hde]
  exact (hg.cost hd hde he hx hy).trans (add_le_add_left hh _)

theorem restore_minimum (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hc' : RationalComposes X) (hab : a < b)
    (hε : 0 < ε) (hU : ∀ x ∈ E, closedBall x ε ⊆ E')
    (hC : 0 ≤ C) (hg : LocalErrorGap X Y a b E' C) (x y : BraidSpace) :
    Y (rationalStep a b hab) (x,y) ≤ X (rationalStep a b hab) (x,y) + C := by
  obtain ⟨w,hl,hr,hw⟩ := (rational_action_min hc' hab x y _).mp le_rfl
  have hh := restore_cost hX hY hc hs hab hw hε hU hC hg
  rwa [hl,hr] at hh

theorem restore_difference (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hc' : RationalComposes X) (hab : a < b)
    (hε : 0 < ε) (hU : ∀ x ∈ E, closedBall x ε ⊆ E')
    (hC : 0 ≤ C) (hg : LocalErrorGap X Y a b E' C) (x y : BraidSpace) :
    |Y (rationalStep a b hab) (x,y) - X (rationalStep a b hab) (x,y)| ≤ C := by
  have h₁ := restore_minimum hX hY hc hs hc' hab hε hU hC hg x y
  have h₂ := restore_minimum hY hX hc' hs.symm hc hab hε hU hC hg.symm x y
  rw [abs_le]
  constructor <;> linarith only [h₁,h₂]

end FPP3
