module

public import FPP3.Braids.ShellHorizon
public import FPP3.Braids.LocalShell
public import FPP3.Braids.DyadicUpper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From separate shell tests to a bound along a prescribed path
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


noncomputable def shellTime (u : ℝ) := (min 1 u)^((1:ℝ)/10)

theorem shellTime_nonneg (hu : 0 ≤ u) : 0 ≤ shellTime u :=
  Real.rpow_nonneg (le_min zero_le_one hu) _

theorem shellTime_le_one (hu : 0 ≤ u) : shellTime u ≤ 1 :=
  Real.rpow_le_one (le_min zero_le_one hu) (min_le_left _ _) (by norm_num)

theorem shellTime_mono (hu : 0 ≤ u) (hu' : u ≤ v) : shellTime u ≤ shellTime v :=
  Real.rpow_le_rpow (le_min zero_le_one hu) (min_le_min_left _ hu') (by norm_num)

noncomputable def shellBudget (L D u R : ℝ) :=
  L * shellSeries * 4 * D^((57:ℝ)/100) * shellTime u * R^((1:ℝ)/100)

theorem LocalShellControl.subadditive (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : SmallCorrection X a b)
    (hf : TimeSubadditive F a b) (hR : 1 ≤ R)
    (hw : ∀ t ∈ Icc a b, ‖w t‖ ≤ R)
    (he : ∀ s t : ℚ, s < t → F s t ≤ |rationalError X s t (w s) (w t)|) :
    ShellSubadditive F a b r (L * shellTime ((b:ℝ)-a) * R^((1:ℝ)/100)) := by
  refine ⟨hf,fun ε hε => ?_,?_⟩
  · obtain ⟨δ,hδ,hh⟩ := hX R ε hε
    exact ⟨δ,hδ,fun s t ha hst hb ht => (he _ _ hst).trans
      (hh s t ha hst hb ht _ _ (hw s ⟨ha,hst.le.trans hb⟩) (hw t ⟨ha.trans hst.le,hb⟩))⟩
  intro j σ s t ha hb hs
  have hst := hs.2.1
  have ht := shellTime_mono (sub_pos.mpr (show (s:ℝ) < t by exact_mod_cast hst)).le
    (sub_le_sub (show (t:ℝ) ≤ b by exact_mod_cast hb) (show (a:ℝ) ≤ s by exact_mod_cast ha))
  have hd := shellPower_nonneg (shellRadius_cast_pos hr j).le
  have hp := zero_le_one.trans hR
  refine (he _ _ hst).trans ((h j σ s t hs R hR _ _ (hw s ⟨ha,hst.le.trans hb⟩)
    (hw t ⟨ha.trans hst.le,hb⟩)).trans ?_)
  exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ht (mul_nonneg hL hd))
    (show 0 ≤ R^((1:ℝ)/100) by positivity)).trans_eq (by ring)

theorem LocalShellControl.path (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : SmallCorrection X a b)
    (hf : TimeSubadditive F a b) (hR : 1 ≤ R)
    (hw : ∀ t ∈ Icc a b, ‖w t‖ ≤ R)
    (he : ∀ s t : ℚ, s < t → F s t ≤ |rationalError X s t (w s) (w t)|)
    (hh : LocalHorizon r a b D) (hab : a < b) :
    F a b ≤ shellBudget L D ((b:ℝ)-a) R := by
  have ht := shellTime_nonneg (sub_pos.mpr (show (a:ℝ) < b by exact_mod_cast hab)).le
  have hp := zero_le_one.trans hR
  have hs := h.subadditive hL hr hX hf hR hw he
  exact (hs.horizon hr (by positivity) hh hab).trans_eq (by unfold shellBudget; ring)

end FPP3
