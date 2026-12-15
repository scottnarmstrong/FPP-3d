module

public import FPP3.Prism.TripRemainder
public import FPP3.Prism.IntervalSize
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalizations for the fine and initial heat slopes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}

theorem heatScale_eq (hk : firstDepthIndex n ≤ k) (m j d : ℕ) :
    √(blockRadius n m j k * exposureVariance (k+d)) = √(exposureVariance m * exposureVariance d) * rowSize n j := by
  rw [← rowSize_eq hk,← sqrt_mul (mul_nonneg (exposureVariance_bounds m).1.le
    (exposureVariance_bounds d).1.le), exposureVariance_add]
  congr 1
  unfold blockRadius exposureVariance
  ring

theorem heatScale_bounds (m d : ℕ) :
    0 < √(exposureVariance m * exposureVariance d) ∧ √(exposureVariance m * exposureVariance d) ≤ 1 := by
  obtain ⟨hm,hm'⟩ := exposureVariance_bounds m
  obtain ⟨hd,hd'⟩ := exposureVariance_bounds d
  exact ⟨by positivity, sqrt_le_one.mpr ((mul_le_of_le_one_left hd.le hm').trans hd')⟩

theorem heatRatio_mul (m d : ℕ) :
    √(exposureVariance m / exposureVariance d) * √(exposureVariance m * exposureVariance d) = exposureVariance m := by
  obtain ⟨hm,hm'⟩ := exposureVariance_bounds m
  obtain ⟨hd,hd'⟩ := exposureVariance_bounds d
  rw [← sqrt_mul (by positivity : 0 ≤ exposureVariance m / exposureVariance d),
    show (exposureVariance m/exposureVariance d)*(exposureVariance m*exposureVariance d)
      = (exposureVariance m)^2 by field_simp, sqrt_sq hm.le]

theorem heatRatio_le (m d : ℕ) :
    exposureVariance m ≤ √(exposureVariance m / exposureVariance d) :=
  (heatRatio_mul m d).symm.le.trans (mul_le_of_le_one_right (sqrt_nonneg _) (heatScale_bounds m d).2)

theorem heatScale_le (hk : firstDepthIndex n ≤ k) (m j d : ℕ) :
    √(blockRadius n m j k * exposureVariance (k+d)) ≤ rowSize n j :=
  (heatScale_eq hk m j d).le.trans
    (mul_le_of_le_one_left (rowSize_pos n j).le (heatScale_bounds m d).2)

theorem heatScale_charge {X Y Z : ℝ} (hk : firstDepthIndex n ≤ k)
    (h : X ≤ Y / √(blockRadius n m j k * exposureVariance (k+d)) + Z) (hz : 0 ≤ Z) :
    √(exposureVariance m * exposureVariance d) * X ≤ Y / rowSize n j + Z := by
  obtain ⟨hw,hw'⟩ := heatScale_bounds m d
  rw [heatScale_eq hk] at h
  refine (mul_le_mul_of_nonneg_left h hw.le).trans ?_
  rw [mul_add,mul_div_assoc',mul_div_mul_left _ _ hw.ne']
  exact add_le_add_right (mul_le_of_le_one_left hz hw') _

end FPP3
