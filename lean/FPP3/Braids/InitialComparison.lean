module

public import FPP3.Braids.ShortComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing both initial endpoints at the same intermediate plane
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

theorem initial_upper (hD : CostComposes D) (hr : 0 < r)
    (hsu : s < u) (ha : r ≤ s-t) (hb : r ≤ s-t')
    (hH : B ≤ H) (hy : ‖y‖ ≤ B) (hx : ‖x‖ ≤ B) (hp : ‖p‖ ≤ B)
    (hd : |t-t'| ≤ η) (hxp : dist x p ≤ η)
    (h₁ : HasWindowBound D t s H ε) (h₂ : HasWindowBound D t' s H ε)
    (hC : HasCrossingBound D t' u B H) :
    D t u x y - D t' u p y ≤ kineticSlope H r * η + 2*ε := by
  obtain ⟨z,hz,he⟩ := hC s ⟨sub_pos.mp (hr.trans_le hb),hsu⟩ p y hp hy
  have hh := (hD t s u (sub_pos.mp (hr.trans_le ha)) hsu x y).1 z
  have hd' : |(s-t)-(s-t')| ≤ η := by rwa [sub_sub_sub_cancel_left,abs_sub_comm]
  have hk := short_initial hr ha hb (hx.trans hH) (hp.trans hH) hz hd' hxp h₁ h₂
  linarith only [he,hh,hk]

theorem initial_comparison (hD : CostComposes D) (hr : 0 < r)
    (hsu : s < u) (ha : r ≤ s-t) (hb : r ≤ s-t')
    (hH : B ≤ H) (hy : ‖y‖ ≤ B) (hx : ‖x‖ ≤ B) (hp : ‖p‖ ≤ B)
    (hd : |t-t'| ≤ η) (hxp : dist x p ≤ η)
    (h₁ : HasWindowBound D t s H ε) (h₂ : HasWindowBound D t' s H ε)
    (hC : HasCrossingBound D t u B H) (hC' : HasCrossingBound D t' u B H) :
    |D t u x y - D t' u p y| ≤ kineticSlope H r * η + 2*ε := by
  have hh := initial_upper hD hr hsu ha hb hH hy hx hp hd hxp h₁ h₂ hC'
  have hk := initial_upper (η := η) hD hr hsu hb ha hH hy hp hx
    (by rwa [abs_sub_comm]) (by rwa [dist_comm]) h₂ h₁ hC
  exact abs_le.mpr ⟨by linarith only [hk],hh⟩

end FPP3
