module

public import FPP3.Braids.SmallPowerRank
public import FPP3.Braids.ShellRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform control of normalized chords in a single shell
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


theorem ShellControl.holder (h : ShellControl X σ ((1:ℝ)/5) C v)
    (hC : 0 ≤ C) (hv : 1 ≤ v) (ha : shellLeft σ ≤ a) (hab : a < b)
    (hb : b ≤ shellRight σ) (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |rationalError X a b x y| ≤
      shellCoefficient C * v * R^((1:ℝ)/100) * ((b:ℝ)-a)^((1:ℝ)/10) := by
  obtain ⟨m,hm,hm'⟩ := power_radius_rank hR
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have he : shellRight σ ≤ shellLeft σ + 1 := by cases σ <;> norm_num [shellRight,shellLeft]
  have ht' : (b:ℝ)-a ≤ 1 := by exact_mod_cast (show b-a ≤ 1 by linarith)
  obtain ⟨n,hn,hn'⟩ := dyadic_gap ht ht'
  have hu := zero_le_one.trans (Real.one_le_rpow hR (by norm_num : (0:ℝ) ≤ 1/100))
  refine (h m n a b ha hab hb hn x y (hx.trans hm) (hy.trans hm)).trans ?_
  refine le_trans ?_ (shell_holder_factor hC hv hR ht.le)
  exact holder_budget (by norm_num) hC (by positivity) (zero_le_one.trans hv)
    (by linarith only [hm',hu]) hn'

theorem ShellRegular.holder (h : ShellRegular ν ((1:ℝ)/5) C Z t z k X)
    (hC : 0 ≤ C) (hZ : 1 ≤ Z) (j : ℕ) (ha : shellLeft σ ≤ a) (hab : a < b)
    (hb : b ≤ shellRight σ) (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |rationalError (centeredShell ν ((1:ℝ)/5) t z j X) a b x y| ≤
      shellCoefficient C * (Z*shellInflation (shellDistance j k)) *
        R^((1:ℝ)/100) * ((b:ℝ)-a)^((1:ℝ)/10) := by
  have hh : ShellControl (centeredShell ν ((1:ℝ)/5) t z j X) σ ((1:ℝ)/5) C
      (Z*shellInflation (shellDistance j k)) := not_not.mp (h σ j)
  exact hh.holder hC (one_le_mul_of_one_le_of_one_le hZ (shellInflation_one _))
    ha hab hb hR hx hy

end FPP3
