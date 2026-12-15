module

public import FPP3.Braids.BoxThresholds
public import FPP3.Braids.PowerBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial growth of safety prices in the logarithmic scale parameter
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}


theorem PowerBound.enlarged (hf : PowerBound f) (hm : PowerBound (fun t => (M' t:ℝ)))
    (hρ : 0 < ρ) (hC : 0 ≤ C) :
    PowerBound (fun t => enlargedBudget ρ C (f t) (M' t) 0) := by
  have he := zero_le_one.trans (dyadicSeries_one hρ)
  have hc := powerBound_const
    (show 0 ≤ 1 + 16000*(1+2*dyadicSeries ρ*C) by positivity)
  have hd := powerBound_const (show 0 ≤ 2*dyadicSeries ρ by positivity)
  have hs := powerBound_const (show (0:ℝ) ≤ 16 by norm_num)
  simpa only [enlargedBudget,dyadicBudget,dyadicWeight,dyadicSize,pow_zero,inv_one,
    Real.one_rpow,mul_one,Nat.cast_zero,add_zero] using
    hc.mul (hd.mul ((powerBound_const hC).mul ((hf.add hs).add (hs.mul hm))))

theorem PowerBound.safetyPrice (hf : PowerBound f) (hg : PowerBound g)
    (hm : PowerBound (fun t => (M' t:ℝ))) (hρ : 0 < ρ) (hC : 0 ≤ C)
    (hK : 0 ≤ K) (ha : 0 ≤ α) :
    PowerBound (fun t => FPP3.safetyPrice ρ C K α (M' t) (g t) (f t)) := by
  have ht := (((powerBound_const hK).mul (hf.rpow ha)).add hg).add
    (powerBound_const (show (0:ℝ) ≤ 5000 by norm_num))
  exact (hf.add (powerBound_const zero_le_one)).add (ht.enlarged hm hρ hC).abs

end FPP3
