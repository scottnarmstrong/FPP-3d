module

public import FPP3.Braids.FreeControl
public import FPP3.Braids.PriceSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial growth of uniform path controls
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem powerBound_nat (n : ℕ) : PowerBound fun _ : ℝ => (n:ℝ) :=
  powerBound_const (Nat.cast_nonneg _)

theorem PowerBound.sqrt (hf : PowerBound f) : PowerBound fun t => √(f t) := by
  simp only [Real.sqrt_eq_rpow]
  exact hf.rpow (by norm_num)

theorem PowerBound.radius (hf : PowerBound f) (hg : PowerBound g)
    {d₀ : ℝ → ℝ} (hd : PowerBound d₀) :
    PowerBound fun t => confinementRadius 1 (f t) (g t) (d₀ t) := by
  have h₁ := powerBound_const zero_le_one
  have h₂ := powerBound_const (by norm_num : (0:ℝ) ≤ 2)
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₄ := powerBound_const (by norm_num : (0:ℝ) ≤ 4)
  exact ((hd.abs.add (((h₄.mul hf).add h₁).mul hg)).add (h₂.mul hf)).add
    (h₁.mul (((h₃.mul hf).add h₁).pow 2))

theorem PowerBound.modulus (hf : PowerBound f) (hg : PowerBound g)
    {d₀ : ℝ → ℝ} (hd : PowerBound d₀) :
    PowerBound fun t => actionModulus 1 (f t) (g t) (d₀ t) := by
  have h₁ := powerBound_const zero_le_one
  have h₂ := powerBound_const (by norm_num : (0:ℝ) ≤ 2)
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  exact (h₂.mul (hd.abs.add ((h₃.mul hf).mul
    (h₁.add (h₂.mul (hf.radius hg hd)))))).sqrt

theorem PowerBound.free (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound fun t => freeControl (f t) (g t) := by
  have h₁ := powerBound_const zero_le_one
  have h₂ := powerBound_const (by norm_num : (0:ℝ) ≤ 2)
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₅ := powerBound_const (by norm_num : (0:ℝ) ≤ 5)
  have h₈ := powerBound_const (by norm_num : (0:ℝ) ≤ 8)
  have hd := (hf.add hg).add h₃
  have hs := h₈.mul (((h₂.mul hf).add (h₂.mul hg)).add h₅)
  have hr := hf.radius hs hd
  exact ((h₁.add hs).add hr).add (hf.modulus hr hd)

end FPP3
