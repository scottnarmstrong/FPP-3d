module

public import FPP3.Braids.ShellCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Upper and lower bounds before controlling geodesic excursions
-/

public section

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


theorem LocalShellControl.upper (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) (hh : LocalHorizon r a b D)
    (hab : a < b) (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    rationalError X a b x y ≤ shellBudget L D ((b:ℝ)-a) R := by
  obtain ⟨z,he,hz⟩ := bounded_chord hab hx hy
  have ht := h.path hL hr (hX.2.2 _ _) (straight_subadditive hX.1 x z a b)
    hR hz (by
      intro s t hst
      rw [linkCost_strict _ _ hst,kineticLink,rationalError,rationalCost_apply _ hst]
      exact le_abs_self _) hh hab
  rw [linkCost_strict _ _ hab,kineticLink,linePath_left,he] at ht
  rw [rationalError,rationalCost_apply _ hab]
  exact ht

theorem LocalShellControl.reverse (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) (hh : LocalHorizon r a b D)
    (hab : a < b) (hR : 1 ≤ R) (hg : RationalGeodesic X g a b)
    (hw : ∀ t ∈ Icc a b, ‖(g t).1‖ ≤ R) :
    -rationalError X a b (g a).1 (g b).1 ≤ shellBudget L D ((b:ℝ)-a) R := by
  have ht := h.path hL hr (hX.2.2 _ _) (geodesic_subadditive hg)
    hR hw (by
      intro s t hst
      rw [linkCost_strict _ _ hst,kineticLink,rationalError,rationalCost_apply _ hst,abs_sub_comm]
      exact le_abs_self _) hh hab
  rw [linkCost_strict _ _ hab,kineticLink] at ht
  rw [rationalError,rationalCost_apply _ hab,neg_sub]
  exact ht

theorem RationalGeodesic.sub (h : RationalGeodesic X g a b)
    (hs : a ≤ s) (ht : t ≤ b) : RationalGeodesic X g s t := by
  have hh : Icc s t ⊆ Icc a b := Icc_subset_Icc hs ht
  exact fun l hl m hm => h l (hh hl) m (hh hm)

end FPP3
