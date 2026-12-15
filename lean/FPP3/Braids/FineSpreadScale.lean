module

public import FPP3.Braids.SpreadMove
public import FPP3.Braids.SmallWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Diameter and price errors on the fine scales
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}


theorem fine_spread_motion (hK : 1 ≤ K) (hR : 0 ≤ R) :
    ∀ᶠ n in atTop, ∀ u : ℝ, u ≤ (dyadicSize n)^((3:ℝ)/4) →
      2*freeControl (meshBudget K (dyadicSize n)) R*√(24*u) ≤ (dyadicSize n)^((1:ℝ)/100) := by
  filter_upwards [freeControl_early hK hR (by norm_num : (0:ℝ) < 1/4) (half_pos zero_lt_one),
    dyadic_gap_power (by norm_num : (1:ℝ)/2 < 3/4) (by norm_num : (0:ℝ) ≤ 24)] with n hn hc
  intro u hu
  have hp := dyadicSize_pos n
  have hh := zero_le_one.trans (freeControl_bounds
    (zero_le_one.trans (one_le_meshBudget hK (dyadicSize n))) hR).1
  refine (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ((mul_le_mul_of_nonneg_left hu
    (by norm_num : (0:ℝ) ≤ 24)).trans hc)) (mul_nonneg (by norm_num) hh)).trans ?_
  have hi := mul_le_mul_of_nonneg_right hn (Real.rpow_nonneg hp.le ((1:ℝ)/8))
  rw [Real.sqrt_eq_rpow,← Real.rpow_mul hp.le,mul_assoc,← Real.rpow_add hp,
    show (1:ℝ)/4*(1/2)+1/8 = 1/2*(1/2) by norm_num,Real.rpow_mul hp.le,
    ← Real.sqrt_eq_rpow] at hi
  have he := Real.rpow_le_rpow_of_exponent_ge hp (dyadicSize_le n)
    (by norm_num : (1:ℝ)/100 ≤ 1/8)
  linarith only [hi,he]

theorem fine_spread_price (hν : MomentLimit ν) (hγ : 0 ≤ γ) (hM : 0 ≤ M) :
    ∀ᶠ n in atTop, let V := 30*meshPrice ν (1/5) γ n
    V ≤ 1 ∧ ∀ u : ℝ, 0 < u → u ≤ (dyadicSize n)^((3:ℝ)/4) →
      V+10*M*localGauge ν u ≤ (dyadicSize n)^((3:ℝ)/20) := by
  have hr : (1:ℝ)/5 ≤ 1/3 := by norm_num
  obtain ⟨C,hC,h⟩ := gaugeEnvelope_upper hν hr
  filter_upwards [meshPrice_upper hν hr hγ (by norm_num : (1:ℝ)/4 < 1/3),
    dyadic_gap_power (by norm_num : (3:ℝ)/20 < 1/4) (show 0 ≤ 30+10*M*C by positivity)]
    with n hn hc
  have hp := dyadicSize_pos n
  have he := Real.rpow_le_one hp.le (dyadicSize_le n) (by norm_num : (0:ℝ) ≤ 3/20)
  refine ⟨?_,?_⟩
  · linarith only [hn,hc,he,show 0 ≤ 10*M*C*(dyadicSize n)^((1:ℝ)/4) by positivity]
  intro u hu hi
  have hl := hi.trans (Real.rpow_le_one hp.le (dyadicSize_le n) (by norm_num))
  have hg := Real.rpow_le_rpow hu.le hi (by norm_num : (0:ℝ) ≤ 1/3)
  rw [← Real.rpow_mul hp.le,show (3:ℝ)/4*(1/3) = 1/4 by norm_num] at hg
  have hw := (h u hu hl).trans (mul_le_mul_of_nonneg_left hg hC.le)
  unfold localGauge
  linarith only [hn,hc,mul_le_mul_of_nonneg_left hw (show 0 ≤ 10*M by positivity)]

end FPP3
