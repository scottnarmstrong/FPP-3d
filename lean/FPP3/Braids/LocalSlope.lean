module

public import FPP3.Braids.LocalArc
public import FPP3.Braids.GaugeSize
public import FPP3.Braids.LogSteepness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Small boundary slopes at all polynomially separated scales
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
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem localSlope_sq (hν : MomentLimit ν) (hu : 0 < u) (hu' : u ≤ 1) (v : ℝ) :
    (localSlope ν u v)^2 = v^2*u/localGauge ν u := by
  have hp := localGauge_pos hν hu hu'
  rw [localSlope,div_pow,mul_pow,localWidth_sq hν hu hu']
  field_simp

theorem localSlope_small (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C)
    (hC : 1 ≤ C) (hu : 0 < u) (hu' : u ≤ 1) (hv : v^2*C*u^((3:ℝ)/100) ≤ 1) :
    localSlope ν u v ≤ u^((21:ℝ)/100) := by
  have hh := hg.lower hν (by norm_num) hC hu hu'
  have hc := zero_lt_one.trans_le hC
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [localSlope_sq hν hu hu']
  refine (div_le_div_of_nonneg_left (by positivity) (by positivity) hh).trans ?_
  rw [div_le_iff₀ (by positivity),← Real.rpow_mul_natCast hu.le,← mul_div_assoc,
    ← Real.rpow_add hu,le_div_iff₀ hc]
  have he := mul_le_mul_of_nonneg_right hv
    (by positivity : 0 ≤ u^((21:ℝ)/100*((2:ℕ):ℝ)+11/20))
  rw [mul_assoc (v^2*C),← Real.rpow_add hu,
    show (3:ℝ)/100+(21/100*((2:ℕ):ℝ)+11/20) = 1 by norm_num,Real.rpow_one,one_mul] at he
  linarith only [he]

theorem mesh_local_slope (hν : MomentLimit ν) (hα : 0 ≤ α) (hβ : 0 < β) :
    ∀ᶠ n in atTop, ∀ u : ℝ, 0 < u → u ≤ (dyadicSize n)^β →
      localSlope ν u (meshSteepness α (dyadicSize n)) ≤ u^((21:ℝ)/100) := by
  obtain ⟨C,hC,hg⟩ := gauge_ratio (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  have hc := zero_le_one.trans hC
  have hs := (((powerBound_id.rpow hα).pow 2).mul (powerBound_const hc)).mesh_small
    (by positivity : 0 < β*((3:ℝ)/100)) zero_lt_one
  filter_upwards [dyadicSize_small.eventually hs] with n hn
  intro u hu hu'
  have ht := dyadicSize_pos n
  have hh := Real.rpow_le_one ht.le (dyadicSize_le n) hβ.le
  refine localSlope_small hν (hg ν hν) hC hu (hu'.trans hh) ?_
  have he := Real.rpow_le_rpow hu.le hu' (by norm_num : (0:ℝ) ≤ 3/100)
  rw [← Real.rpow_mul ht.le] at he
  exact (mul_le_mul_of_nonneg_left he (by positivity)).trans hn

end FPP3
