module

public import FPP3.Braids.ShortComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing both final endpoints at the same intermediate plane
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

theorem terminal_upper (hD : CostComposes D) (hr : 0 < r)
    (hts : t < s) (ha : r ≤ u-s) (hb : r ≤ u'-s)
    (hH : B ≤ H) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (hq : ‖q‖ ≤ B)
    (hd : |u-u'| ≤ η) (hyq : dist y q ≤ η)
    (h₁ : HasWindowBound D s u H ε) (h₂ : HasWindowBound D s u' H ε)
    (hC : HasCrossingBound D t u' B H) :
    D t u x y - D t u' x q ≤ kineticSlope H r * η + 2*ε := by
  obtain ⟨z,hz,he⟩ := hC s ⟨hts,sub_pos.mp (hr.trans_le hb)⟩ x q hx hq
  have hh := (hD t s u hts (sub_pos.mp (hr.trans_le ha)) x y).1 z
  have hd' : |(u-s)-(u'-s)| ≤ η := by rwa [sub_sub_sub_cancel_right]
  have hk := short_terminal hr ha hb (hy.trans hH) (hq.trans hH) hz hd' hyq h₁ h₂
  linarith only [he,hh,hk]

theorem terminal_comparison (hD : CostComposes D) (hr : 0 < r)
    (hts : t < s) (ha : r ≤ u-s) (hb : r ≤ u'-s)
    (hH : B ≤ H) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (hq : ‖q‖ ≤ B)
    (hd : |u-u'| ≤ η) (hyq : dist y q ≤ η)
    (h₁ : HasWindowBound D s u H ε) (h₂ : HasWindowBound D s u' H ε)
    (hC : HasCrossingBound D t u B H) (hC' : HasCrossingBound D t u' B H) :
    |D t u x y - D t u' x q| ≤ kineticSlope H r * η + 2*ε := by
  have hh := terminal_upper hD hr hts ha hb hH hx hy hq hd hyq h₁ h₂ hC'
  have hk := terminal_upper (η := η) hD hr hts hb ha hH hx hq hy
    (by rwa [abs_sub_comm]) (by rwa [dist_comm]) h₂ h₁ hC
  exact abs_le.mpr ⟨by linarith only [hk],hh⟩

end FPP3
