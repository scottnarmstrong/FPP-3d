module

public import FPP3.Braids.LocalEnvelope
public import FPP3.Braids.ChordSlack
public import FPP3.Braids.ActionControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An action bound for a bounded piece including a short boundary piece
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


noncomputable def localActionBound (L K D R : ℝ) :=
  2*R^2 + 2*R + localErrorBound L D R + 2*K

theorem localActionBound_nonneg (hL : 0 ≤ L) (hK : 0 ≤ K) (hD : 0 ≤ D) (hR : 0 ≤ R) :
    0 ≤ localActionBound L K D R := by
  have he := localErrorBound_nonneg hL hD hR
  unfold localActionBound
  positivity

theorem NearArc.price (h : NearArc X a b v K w) (hc : LocalCorrection X r L)
    (hL : 0 ≤ L) (hh : LocalHorizon r a b D) (hab : a < b) (hv : v ≤ 1) (hR : 1 ≤ R)
    (hw : TracksIn a b R w) :
    rationalCost X a b (w a) (w b) ≤ localErrorBound L D R + 2*R + K := by
  obtain ⟨s,hs,hh'⟩ := h.2 a (left_mem_Icc.mpr hab.le)
  rw [arcCost_self,zero_add,arcCost_ordered _ hab.le,arcCost_ordered _ hab.le] at hh'
  have he := (abs_le.mp (hc.uniform hL hh hab hR (hw s hs) (hw s hs))).2
  rw [rationalError,show kinetic ((b:ℝ)-a) (w s) (w s) = 0 by simp [kinetic],sub_zero] at he
  have ht := (dist_le_norm_add_norm (w a) (w b)).trans (add_le_add (hw a (left_mem_Icc.mpr hab.le))
    (hw b (right_mem_Icc.mpr hab.le)))
  linarith only [he,ht,hh',mul_le_mul_of_nonneg_right hv
    (show 0 ≤ dist (w a) (w b) from dist_nonneg)]

theorem ChordSlack.window (h : ChordSlack X a b K w) (hc : LocalCorrection X r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hh : LocalHorizon r a b D) (hab : a ≤ b)
    (hR : 1 ≤ R) (hw : TracksIn a b R w)
    (he : 1 ≤ (b:ℝ)-a ∨ NearArc X a b 1 K w) :
    ActionLe X w (Icc a b) a b (localActionBound L K D R) := by
  have hr := zero_le_one.trans hR
  rcases hab.eq_or_lt with rfl | hab
  · exact (action_self_zero X a w).raise
      (localActionBound_nonneg hL hK (zero_le_one.trans hh.1) hr)
  refine (h _ _ le_rfl hab le_rfl).raise ?_
  unfold localActionBound
  rcases he with he | he
  · have hh' := hc.price_upper hL hh zero_lt_one he hR
      (hw a (left_mem_Icc.mpr hab.le)) (hw b (right_mem_Icc.mpr hab.le))
    rw [div_one] at hh'
    linarith only [hr,hh',hK]
  linarith only [he.price hc hL hh hab le_rfl hR hw,sq_nonneg R]

end FPP3
