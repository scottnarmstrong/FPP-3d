module

public import FPP3.Braids.SiteReadiness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single high-probability event for all entrance comparisons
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


theorem ProfilePowers.site_ready (h : ProfilePowers ν ρ α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hβ : 0 < β) (hs : 0 < s) (ht : 0 ≤ t)
    (M : ℝ) (hM : 0 ≤ M) :
    ∀ᶠ n in atTop, (ν : Measure RationalField).real
      {X | ¬SiteReady X n (meshSteepness α (dyadicSize n))
        (meshEntrance ν ρ γ n) (meshPrice ν ρ (2*γ+1) n) t s ((dyadicSize n)^β)} ≤
        (dyadicSize n)^M := by
  obtain ⟨K,hK,hh⟩ := hν.1.mesh_budget
  have hd : 0 < s/8 := by positivity
  have hm : 0 ≤ M+1 := by positivity
  have he := dyadicSize_small.eventually (priceBarrier_eventually hK ht hα hd)
  have hu := dyadicSize_tendsto.eventually (gt_mem_nhds (show (0:ℝ) < 1/2 by norm_num))
  filter_upwards [dyadicSize_small.eventually (hh _ hm),h _ hm,hu,freeControl_dyadic hK ht,
    freeControl_early hK ht hβ hd,he] with n hn hn' hu' ha h₁ h₂
  have hh' : (dyadicSize n)^(M+1) + (dyadicSize n)^(M+1) ≤ (dyadicSize n)^M := by
    rw [Real.rpow_add_one (dyadicSize_pos n).ne']
    linarith only [mul_le_mul_of_nonneg_left (le_of_lt hu') (Real.rpow_nonneg (dyadicSize_pos n).le M)]
  refine le_trans ?_ ((failure_pair hn hn').trans hh')
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1.regular] with X hX
  intro hi hb
  exact hi (siteReady_of_envelope hX hb.1 (one_le_meshBudget hK _)
    (meshSteepness_one (by linarith only [hα]) (dyadicSize_pos n) (dyadicSize_le n))
    hs hb.2 ha h₂ h₁)

end FPP3
