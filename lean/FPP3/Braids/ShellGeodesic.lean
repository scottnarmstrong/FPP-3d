module

public import FPP3.Braids.LocalChord
public import FPP3.Braids.ShellAbsorption
public import FPP3.Braids.KineticPotential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The excess cost of a geodesic split at one point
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


theorem RationalGeodesic.split_error (hg : RationalGeodesic X g a b)
    (has : a < s) (hsb : s < b) :
    kinetic ((s:ℝ)-a) (g a).1 (g s).1 + kinetic ((b:ℝ)-s) (g s).1 (g b).1 -
      kinetic ((b:ℝ)-a) (g a).1 (g b).1 =
      rationalError X a b (g a).1 (g b).1 - rationalError X a s (g a).1 (g s).1 -
      rationalError X s b (g s).1 (g b).1 := by
  have ha := left_mem_Icc.mpr (has.trans hsb).le
  have hb := right_mem_Icc.mpr (has.trans hsb).le
  have hs : s ∈ Icc a b := ⟨has.le,hsb.le⟩
  have h₁ := hg a ha s hs has
  have h₂ := hg s hs b hb hsb
  have h₃ := hg a ha b hb (has.trans hsb)
  unfold ExactStep at h₁ h₂ h₃
  rw [rationalError,rationalError,rationalError,rationalCost_apply _ (has.trans hsb),
    rationalCost_apply _ has,rationalCost_apply _ hsb,h₁,h₂,h₃]
  ring

theorem LocalShellControl.excess (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) (hh : LocalHorizon r a b D)
    (hd : D ≤ H) (hM : H ≤ M) (hg : RationalGeodesic X g a b)
    (hw : ∀ t ∈ Icc a b, ‖(g t).1‖ ≤ M) (has : a < s) (hsb : s < b) :
    kinetic ((s:ℝ)-a) (g a).1 (g s).1 + kinetic ((b:ℝ)-s) (g s).1 (g b).1 -
      kinetic ((b:ℝ)-a) (g a).1 (g b).1 ≤
      3 * (shellAmplitude L * (H * √(M/H))) := by
  rw [hg.split_error has hsb]
  have hm := hh.1.trans (hd.trans hM)
  have hab := has.trans hsb
  have ht {u v : ℚ} (hu : u < v) :=
    shellBudget_coarse hL hh.1 hd hM (sub_nonneg.mpr (show (u:ℝ) ≤ v by exact_mod_cast hu.le))
  have he := (h.upper hL hr hX hh hab hm (hw a (left_mem_Icc.mpr hab.le))
    (hw b (right_mem_Icc.mpr hab.le))).trans (ht hab)
  have hl := (h.reverse hL hr hX (hh.sub le_rfl hsb.le) has hm (hg.sub le_rfl hsb.le)
    (fun t ht => hw t (Icc_subset_Icc le_rfl hsb.le ht))).trans (ht has)
  have hu := (h.reverse hL hr hX (hh.sub has.le le_rfl) hsb hm (hg.sub has.le le_rfl)
    (fun t ht => hw t (Icc_subset_Icc has.le le_rfl ht))).trans (ht hsb)
  linarith only [he,hl,hu]

end FPP3
