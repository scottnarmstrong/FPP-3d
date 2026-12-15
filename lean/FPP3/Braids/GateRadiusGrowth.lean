module

public import FPP3.Braids.GatedEstimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform growth of restricted optimizer radii across the mesh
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem gateBudget_growth (hN : 1 ≤ (N:ℝ)) (_hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N)
    (hR : 0 ≤ R) (hr : R ≤ N) (hp : ‖p‖ ≤ N) (hK : 0 ≤ K) :
    gateBudget ℓ p R K + ‖p‖ ≤ (N:ℝ)^2 * gateBudget 2 0 2 K := by
  have hn := zero_le_one.trans hN
  have hh := mul_le_mul hl (add_le_add hr hp) (add_nonneg hR (norm_nonneg p)) hn
  have hz : (N:ℝ) ≤ (N:ℝ)^2 := by nlinarith only [hN]
  have he := mul_le_mul_of_nonneg_right (hN.trans hz) hK
  simp only [gateBudget,norm_zero]
  linarith only [hh,hz,he,hN,hp,hr]

theorem gateRadius_growth (hN : 1 ≤ (N:ℝ)) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N)
    (hR : 0 ≤ R) (hr : R ≤ N) (hp : ‖p‖ ≤ N) (hK : 0 ≤ K) :
    gateRadius ℓ p R K ≤ (N:ℝ)^2 * gateRadius 2 0 2 K := by
  have hn : (1:ℝ) ≤ (N:ℝ)^2 := by nlinarith only [hN]
  have hh := gateBudget_growth hN hℓ hl hR hr hp hK
  have hu := gateBudget_nonneg hK hℓ p hR
  have hv := gateBudget_nonneg hK (show (0:ℝ) ≤ 2 by norm_num) 0 (show (0:ℝ) ≤ 2 by norm_num)
  have he := mul_le_mul_of_nonneg_right hn hK
  have hs : gateBudget ℓ p R K + K + ‖p‖ + 2 ≤
      (N:ℝ)^2*(gateBudget 2 0 2 K + K + ‖(0:BraidSpace)‖ + 2) := by
    rw [norm_zero]
    linarith only [hh,he,hn]
  have ht := mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ (4*K+1)*8)
  have hx := mul_le_mul_of_nonneg_right hn (sq_nonneg (3*K+1))
  simp only [gateRadius,pricedRadius,confinementRadius,abs_of_nonneg hu,abs_of_nonneg hv]
  linarith only [ht,hx,he,hh,norm_nonneg p]

end FPP3
