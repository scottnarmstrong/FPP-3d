module

public import FPP3.Braids.SitePriceControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform oscillation at every sufficiently small power-separated radius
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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


theorem radius_small_power (hβ : 0 < β) (hα : 0 < α) (hH : 0 ≤ H) (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ u : ℝ, 0 < u → u ≤ (dyadicSize n)^β → u^α * H ≤ ε := by
  have hh := (powerBound_const hH).mesh_small (mul_pos hβ hα) hε
  filter_upwards [dyadicSize_small.eventually hh] with n hn
  intro u hu hu'
  have he := Real.rpow_le_rpow hu.le hu' hα.le
  rw [← Real.rpow_mul (dyadicSize_pos n).le] at he
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_left he hH).trans hn

theorem mesh_oscillation (hν : MomentLimit ν) (hα : 0 ≤ α) (hβ : 0 < β)
    (hL : 0 ≤ L) (hB : 1 ≤ B) (hH : 1 ≤ H) :
    ∀ᶠ n in atTop, ∀ (r : ℚ) (hr : 0 < r), (r:ℝ) ≤ (dyadicSize n)^β →
    ∀ t ∈ Icc (0:ℚ) 1, ∀ (z : BraidSpace) (X : RationalField), RegularField X →
      GlobalEnvelope (localField ν hr t z X) → LocalCorrection (localField ν hr t z X) r L →
    ∀ (p : BraidSpace) (σ : Bool), ∀ s ∈ Icc (localTime r t 0) (localTime r t 1),
    ∀ o ∈ Icc (localTime r t 0) (localTime r t 1), |(s:ℝ)| ≤ B → |(o:ℝ)| ≤ B →
    ∀ x y : BraidSpace, ‖x‖ ≤ H → ‖y‖ ≤ H →
      let f := sitePrice ν r t z X (meshSteepness α (dyadicSize n)) p σ
      |f s x - f o y| ≤ oscillationFactor L B (mobilityFactor L 0) * H^((4:ℝ)/5) := by
  filter_upwards [mesh_local_slope hν hα hβ,radius_small_power hβ
    (by norm_num : (0:ℝ) < 21/100) (zero_le_one.trans hH) zero_lt_one] with n hs he
  intro r hr hr' t ht z X h₀ hX hc p σ s hs' o ho h₁ h₂ x y hx hy
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hh := hr'.trans (Real.rpow_le_one (dyadicSize_pos n).le (dyadicSize_le n) hβ.le)
  have hl := zero_le_one.trans (meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n))
  exact sitePrice_oscillation h₀ hν hr hh ht hX hc hL hl (hs _ hp hr') p σ hs' ho hB h₁ h₂
    hH hx hy (he _ hp hr')

end FPP3
