module

public import FPP3.Braids.ShellTimeBound
public import FPP3.Braids.HolderBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sum bound in a local time window of radius D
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


def LocalHorizon (r a b : ℚ) (D : ℝ) : Prop :=
  1 ≤ D ∧ -(1/r) ≤ a ∧ b ≤ 1/r ∧ -D ≤ (a:ℝ) ∧ (b:ℝ) ≤ D

theorem LocalHorizon.sub (h : LocalHorizon r a b D) (hs : a ≤ s) (ht : t ≤ b) :
    LocalHorizon r s t D :=
  ⟨h.1,h.2.1.trans hs,ht.trans h.2.2.1,
    h.2.2.2.1.trans (by exact_mod_cast hs),(show (t:ℝ) ≤ b by exact_mod_cast ht).trans h.2.2.2.2⟩

theorem LocalHorizon.start (h : LocalHorizon r a b D) (hr : 0 < r) :
    ∃ j : ℕ, -shellRadius r j ≤ a ∧ b ≤ shellRadius r j ∧ (shellRadius r j:ℝ) ≤ 2*D := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hd := zero_lt_one.trans_le h.1
  obtain ⟨j,hj,hj'⟩ := dyadic_gap (lt_min zero_lt_one (mul_pos hd hp)) (min_le_left 1 (D*r))
  refine ⟨j,?_,?_,?_⟩
  · have ha : -(1/(r:ℝ)) ≤ (a:ℝ) := by exact_mod_cast h.2.1
    have hc : -(shellRadius r j:ℝ) ≤ (a:ℝ) := by
      rw [shellRadius_cast,neg_le,le_div_iff₀ hp]
      exact (le_min ((le_div_iff₀ hp).mp (neg_le.mp ha))
        (mul_le_mul_of_nonneg_right (neg_le.mp h.2.2.2.1) hp.le)).trans hj
    exact_mod_cast hc
  · have hb : (b:ℝ) ≤ 1/(r:ℝ) := by exact_mod_cast h.2.2.1
    have hc : (b:ℝ) ≤ (shellRadius r j:ℝ) := by
      rw [shellRadius_cast,le_div_iff₀ hp]
      exact (le_min ((le_div_iff₀ hp).mp hb)
        (mul_le_mul_of_nonneg_right h.2.2.2.2 hp.le)).trans hj
    exact_mod_cast hc
  rw [shellRadius_cast,div_le_iff₀ hp,mul_assoc]
  exact hj'.trans (mul_le_mul_of_nonneg_left (min_le_right _ _) (by norm_num))

theorem ShellSubadditive.horizon (h : ShellSubadditive F a b r L) (hr : 0 < r)
    (hL : 0 ≤ L) (hh : LocalHorizon r a b D) (hab : a < b) :
    F a b ≤ L * (shellSeries * (4 * D^((57:ℝ)/100))) := by
  obtain ⟨j,ha,hb,hj⟩ := hh.start hr
  exact (h.bound hr hL j _ _ le_rfl hab le_rfl ha hb).trans
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (shellSeries_bound (shellRadius_cast_pos hr j).le hh.1 hj) shellSeries_pos.le) hL)

end FPP3
