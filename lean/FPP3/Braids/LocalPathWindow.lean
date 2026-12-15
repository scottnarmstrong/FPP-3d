module

public import FPP3.Braids.LocalActionBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform action bounds and a common square-root modulus on compact windows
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


noncomputable def localActionRadius (L K D R : ℝ) :=
  localActionBound L K D R + 2 * (L*D^((58:ℝ)/100)*(1+2*R))

noncomputable def localModulus (L K D R : ℝ) :=
  actionModulus (2*D) (L*D^((58:ℝ)/100)) R (localActionBound L K D R)

def LocalPathWindow (X : RationalField) (a b : ℚ) (L K D R : ℝ) (w : RationalTrajectory) :=
  TracksIn a b R w ∧ TrackHolder a b (localModulus L K D R) w ∧
  ∀ s t : ℚ, a ≤ s → s ≤ t → t ≤ b →
    ActionLe X w (Icc s t) s t (localActionRadius L K D R) ∧
    ∀ C : ℝ, ActionLe X w (Icc s t) s t C → -localErrorBound L D R ≤ C

theorem ChordSlack.window_control (h : ChordSlack X a b K w) (hc : LocalCorrection X r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hh : LocalHorizon r a b D) (hab : a ≤ b)
    (hR : 1 ≤ R) (hw : TracksIn a b R w)
    (he : 1 ≤ (b:ℝ)-a ∨ NearArc X a b 1 K w) :
    LocalPathWindow X a b L K D R w := by
  have ha := h.window hc hL hK hh hab hR hw he
  have hl := hc.linear hL hh
  have hd := zero_le_one.trans hh.1
  have hp : 0 ≤ L*D^((58:ℝ)/100) := by positivity
  refine ⟨hw,action_holder hl hab hp (hh.width le_rfl) hw ha,?_⟩
  intro s t hs hst ht
  refine ⟨action_subinterval_bound hl hp hw ha hs hst ht,fun C hC => ?_⟩
  rcases hst.eq_or_lt with rfl | hst
  · exact (neg_nonpos.mpr (localErrorBound_nonneg hL hd (zero_le_one.trans hR))).trans
      (action_self_nonneg hC)
  have he' := hc.price_lower hL (hh.sub hs ht) hst hR (hw s ⟨hs,hst.le.trans ht⟩)
    (hw t ⟨hs.trans hst.le,ht⟩)
  rw [← arcCost_ordered _ hst.le] at he'
  exact he'.trans (action_arcCost hst.le hC)

end FPP3
