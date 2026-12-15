module

public import FPP3.Braids.KineticVariation
public import FPP3.Braids.MeshFailure
public import FPP3.Braids.RecordConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-sided estimates for changing an end of a short connection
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

theorem increment_comparison {A B K K' E : ℝ} (hA : |A-K| ≤ ε) (hB : |B-K'| ≤ ε)
    (hK : |K-K'| ≤ E) : A-B ≤ E+2*ε := by
  linarith only [(abs_le.mp hA).2,(abs_le.mp hB).1,(abs_le.mp hK).2]

theorem kinetic_comm (s : ℝ) (x y : BraidSpace) : kinetic s x y = kinetic s y x := by
  rw [kinetic,kinetic,dist_comm]

theorem short_initial (hr : 0 < r) (ha : r ≤ u-t) (hb : r ≤ u'-t')
    (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hz : ‖z‖ ≤ H)
    (hd : |(u-t)-(u'-t')| ≤ η) (hxy : dist x y ≤ η)
    (h₁ : HasWindowBound D t u H ε) (h₂ : HasWindowBound D t' u' H ε) :
    D t u x z - D t' u' y z ≤ kineticSlope H r * η + 2*ε :=
  increment_comparison (h₁ x z hx hz) (h₂ y z hy hz)
    (kinetic_variation hr ha hb hx hy hz hd hxy)

theorem short_terminal (hr : 0 < r) (ha : r ≤ u-t) (hb : r ≤ u'-t')
    (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hz : ‖z‖ ≤ H)
    (hd : |(u-t)-(u'-t')| ≤ η) (hxy : dist x y ≤ η)
    (h₁ : HasWindowBound D t u H ε) (h₂ : HasWindowBound D t' u' H ε) :
    D t u z x - D t' u' z y ≤ kineticSlope H r * η + 2*ε := by
  have hh := kinetic_variation hr ha hb hx hy hz hd hxy
  rw [kinetic_comm _ x z,kinetic_comm _ y z] at hh
  exact increment_comparison (h₁ z x hz hx) (h₂ z y hz hy) hh

end FPP3
