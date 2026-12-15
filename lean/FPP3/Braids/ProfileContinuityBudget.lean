module

public import FPP3.Braids.DirectedVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A vanishing modulus at cubically small changes of the endpoints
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
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


noncomputable def profileModulus (L B R u : ℝ) :=
  (4+2*R+2*R^2)*u + 2*(localErrorBound L (B+3) R * shellTime (3*u))

theorem shellTime_tendsto : Tendsto (fun u : ℝ => shellTime (3*u)) (𝓝[>] 0) (𝓝 0) := by
  have ht : Tendsto (fun u : ℝ => min 1 (3*u)) (𝓝[>] 0) (𝓝 0) := by
    have hu : Continuous (fun u : ℝ => min 1 (3*u)) := by fun_prop
    simpa using hu.continuousWithinAt (x:=0) (s:=Ioi 0) |>.tendsto
  have he := ht.rpow_const (Or.inr (by norm_num : (0:ℝ) ≤ 1/10))
  rw [Real.zero_rpow (by norm_num : (1:ℝ)/10 ≠ 0)] at he
  exact he

theorem profileModulus_tendsto (L B R : ℝ) :
    Tendsto (profileModulus L B R) (𝓝[>] 0) (𝓝 0) := by
  have ht : Tendsto (fun u : ℝ => u) (𝓝[>] 0) (𝓝 0) := tendsto_nhdsWithin_of_tendsto_nhds
    (by exact tendsto_id)
  have he := (ht.const_mul (4+2*R+2*R^2)).add
    ((shellTime_tendsto.const_mul (localErrorBound L (B+3) R)).const_mul 2)
  simp only [mul_zero,add_zero] at he
  exact he

theorem profile_price_small (hB : 1 ≤ B) (hV : 0 ≤ V) (hV' : V ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hR : 0 ≤ R) (hL : 0 ≤ L) :
    profileVariation L V B R u (u^3) ≤ profileModulus L B R u := by
  have hu₃ : u^3 ≤ u := pow_le_of_le_one hu.le hu' (by decide)
  have h₁ : V*u^3 + 3*u*V^2 ≤ (4+2*R+2*R^2)*u := by
    have hh := mul_le_of_le_one_left (by positivity : 0 ≤ u^3) hV'
    have he := mul_le_of_le_one_right (by positivity : 0 ≤ 3*u)
      (pow_le_one₀ hV hV' (n:=2))
    linarith only [hh,he,hu₃,mul_nonneg hR hu.le,mul_nonneg (sq_nonneg R) hu.le]
  have h₂ : kineticSlope R u * u^3 ≤ (4+2*R+2*R^2)*u := by
    have he : kineticSlope R u * u^3 = 2*R*u^2 + 2*R^2*u := by
      unfold kineticSlope
      field_simp
    have hh := mul_le_mul_of_nonneg_left (pow_le_of_le_one hu.le hu' (by decide : 2 ≠ 0)) hR
    linarith only [he,hh,hu]
  refine add_le_add (max_le h₁ ((min_le_right _ _).trans h₂)) ?_
  have hb : 0 ≤ B+3*u := by linarith only [hB,hu]
  have hh := Real.rpow_le_rpow hb (by linarith only [hu'] : B+3*u ≤ B+3)
    (by norm_num : (0:ℝ) ≤ 58/100)
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hh hL) (by positivity))
    (shellTime_nonneg (by positivity))) (by norm_num)

end FPP3
