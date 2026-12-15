module

public import FPP3.Braids.BoxInterpolation
public import FPP3.Braids.EnvelopeRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From the block estimate to the price per guide step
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


theorem BoxInterpolation.anchor {d₀ : ℚ} {hd₀ : 0 < d₀}
    (h : BoxInterpolation ν (1/10) hd₀ a z C v X)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/10) 1 K)
    (hr : 0 < r) (hd : r ≤ d₀) (hu : (d₀:ℝ) ≤ 1) (hb : b = a+d₀)
    (hR : R ≤ (2:ℝ)^m * √((r:ℝ)*gaugeEnvelope ν (1/10) r)) :
    BandUniform X a b (closedBall z R)
      (stepSpan r a b * (K * |enlargedBudget (1/10) C v m 0|) * gaugeEnvelope ν (1/10) r) := by
  have hr' : 0 < (r:ℝ) := by exact_mod_cast hr
  have hd' : (r:ℝ) ≤ (d₀:ℝ) := by exact_mod_cast hd
  have hc : (1:ℝ)/10 ≤ 1/3 := by norm_num
  have hp := gaugeEnvelope_pos hν hc hr' (hd'.trans hu)
  have he := gaugeEnvelope_pos hν hc (hr'.trans_le hd') hu
  obtain ⟨hl,hh⟩ := hg _ _ hr' hd' hu
  rw [Real.rpow_one] at hh
  have hW : R ≤ (2:ℝ)^m * √((d₀:ℝ)*gaugeEnvelope ν (1/10) d₀) := by
    have hm := Real.one_le_rpow ((one_le_div hr').mpr hd')
      (show (0:ℝ) ≤ 1/10 by norm_num)
    have hl' := (le_mul_of_one_le_left hp.le hm).trans hl
    exact hR.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt
      (mul_le_mul hd' hl' hp.le (hr'.trans_le hd').le)) (by positivity))
  subst b
  intro s t hs hst ht x hx y hy
  refine ((h.uniform hν hc hu hW) s t hs hst ht x hx y hy).trans ?_
  refine (mul_le_mul (le_abs_self _) hh he.le (abs_nonneg _)).trans_eq ?_
  rw [stepSpan,Rat.cast_add,add_sub_cancel_left]
  ring

theorem anchor_price (h : BandUniform X a b E (stepSpan r a b * K * Q))
    (hr : 0 < r) (hs : a ≤ s) (hst : s < t) (ht : t ≤ b)
    (hk : 0 ≤ K) (hQ : 0 ≤ Q)
    (he : stepSpan r a b ≤ 20*(1+stepSpan r s t))
    (hx : x ∈ E) (hy : y ∈ E) :
    |rationalError X s t x y| ≤ (1+stepSpan r s t)*(1+20*K)*Q := by
  refine (h s t hs hst ht x hx y hy).trans (mul_le_mul_of_nonneg_right ?_ hQ)
  linarith only [mul_le_mul_of_nonneg_right he hk,stepSpan_nonneg hr hst.le]

end FPP3
