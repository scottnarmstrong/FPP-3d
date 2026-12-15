module

public import FPP3.Braids.MovingCut
public import FPP3.Braids.TerminalComparison
public import FPP3.Braids.InitialComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous comparison when both space-time endpoints move
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

def HasEndpointModulus (D : BraidCost) (t u t' u' B η ε : ℝ) : Prop :=
  ∀ x y p q, ‖x‖ ≤ B → ‖y‖ ≤ B → ‖p‖ ≤ B → ‖q‖ ≤ B →
    dist x p ≤ η → dist y q ≤ η → |D t u x y - D t' u' p q| ≤ ε

theorem moving_comparison (hD : CostComposes D) (hr : 0 < r)
    (hts : t < s) (hvu : v < u') (ha : r ≤ u-s) (hb : r ≤ u'-s)
    (ha' : r ≤ v-t) (hb' : r ≤ v-t')
    (ht : |t-t'| ≤ η) (hu : |u-u'| ≤ η) (hH : B ≤ H)
    (hC : HasCrossingBound D t u B H) (hC' : HasCrossingBound D t u' B H)
    (hC'' : HasCrossingBound D t' u' B H)
    (h₁ : HasWindowBound D s u H δ) (h₂ : HasWindowBound D s u' H δ)
    (h₃ : HasWindowBound D t v H δ) (h₄ : HasWindowBound D t' v H δ)
    (hε : 2*(kineticSlope H r * η + 2*δ) ≤ ε) :
    HasEndpointModulus D t u t' u' B η ε := by
  intro x y p q hx hy hp hq hxp hyq
  have hh := terminal_comparison hD hr hts ha hb hH hx hy hq hu hyq h₁ h₂ hC hC'
  have hk := initial_comparison hD hr hvu ha' hb' hH hq hx hp ht hxp h₃ h₄ hC' hC''
  refine (abs_sub_le (D t u x y) (D t u' x q) (D t' u' p q)).trans ?_
  rw [two_mul] at hε
  exact (add_le_add hh hk).trans hε

theorem moving_tolerance (hH : 0 ≤ H) (hr : 0 < r) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ η ≤ r ∧ 2*(kineticSlope H r * η + 2*(ε/8)) ≤ ε := by
  have hh := kineticSlope_nonneg hH hr
  have hp : 0 < 4*(kineticSlope H r+1) := by positivity
  let η := min r (ε/(4*(kineticSlope H r+1)))
  have he : 0 < η := lt_min hr (div_pos hε hp)
  have hk : η * (4*(kineticSlope H r+1)) ≤ ε :=
    (le_div_iff₀ hp).mp (min_le_right _ _)
  exact ⟨η,he,min_le_left _ _,by linarith only [hk,he]⟩

end FPP3
