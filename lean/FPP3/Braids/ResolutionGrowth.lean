module

public import FPP3.Braids.PowerBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The error modulus needs only polynomially fine meshes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

theorem powerBound_two : PowerBound (fun _ => 2) := powerBound_const (by norm_num)

theorem powerBound_one : PowerBound (fun _ => 1) := powerBound_const zero_le_one

theorem powerBound_shortResolution (hρ : 0 < ρ) (hC : 0 ≤ C)
    (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => shortResolution ρ C (f t) (g t)) := by
  have hc := powerBound_const (interpolationFactor_nonneg hρ hC)
  have he := powerBound_const (zero_le_one.trans (dyadicSeries_one (half_pos hρ)))
  have hb := powerBound_const (by norm_num : (0:ℝ) ≤ 32)
  exact powerBound_two.mul ((powerBound_one.add ((hc.mul
    ((hg.add hb).add (hb.mul hf))).mul he)).rpow (by positivity))

theorem powerBound_comparisonRadius {h : ℝ → ℝ}
    (hf : PowerBound f) (hg : PowerBound g) (hh : PowerBound h) :
    PowerBound (fun t => comparisonRadius (f t) (g t) (h t)) := by
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₄ := powerBound_const (by norm_num : (0:ℝ) ≤ 4)
  have hd := ((powerBound_two.mul (hg.pow 2)).mul (powerBound_two.mul hh)).add
    (hf.mul (powerBound_one.add (powerBound_two.mul hg)))
  exact hg.add (((hd.abs.add (((h₄.mul hf).add powerBound_one).mul hg)).add
    (powerBound_two.mul hf)).add (powerBound_one.mul (((h₃.mul hf).add powerBound_one).pow 2)))

theorem powerBound_spatialResolution (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => spatialResolution (f t) (g t)) :=
  (powerBound_one.add (powerBound_two.mul hg)).add (((powerBound_two.mul hf).mul hg).add
    ((powerBound_two.mul (hf.pow 2)).mul (hg.pow 2)))

theorem powerBound_chordResolution (hρ : 0 < ρ) (hC : 0 ≤ C)
    (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => chordResolution ρ C (f t) (g t)) := by
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₈ := powerBound_const (by norm_num : (0:ℝ) ≤ 8)
  have hk := (powerBound_const (interpolationFactor_nonneg hρ hC)).mul
    (hg.add (powerBound_const (by norm_num : (0:ℝ) ≤ 32)))
  have hd := powerBound_shortResolution hρ hC hf hg
  have hh := powerBound_comparisonRadius hk hf hd
  have he := powerBound_shortResolution hρ hC hh hg
  exact powerBound_spatialResolution hh ((h₈.mul hd).add (h₃.mul he))

end FPP3
