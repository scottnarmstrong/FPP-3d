module

public import FPP3.Braids.SiteObstruction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive signed site sum at every sufficiently fine mesh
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


theorem MomentLimit.positive_sites (hν : MomentLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧
      ∀ ρ α : ℝ, 0 < ρ → ρ ≤ 1/3 → 2 < α →
        ∃ γ : ℝ, 0 ≤ γ ∧ ProfilePowers ν ρ α γ ∧
          ∀ᶠ n in atTop, SiteObstruction ν e₀ s t ε ρ α γ n := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := dyadic_obstruction hν.1 he
  refine ⟨s,t,ε/2,hs,hst,half_pos hε,fun ρ α hρ hr hα => ?_⟩
  obtain ⟨γ,hγ,hg⟩ := profile_powers hν hρ hr (by linarith only [hα] : 0 ≤ α)
  exact ⟨γ,hγ,hg,((hg.site_gap hν hr hα hγ he hs hst hε).and
    (hh α 14 hα (by norm_num))).mono (fun _ hn => hn.1 hn.2)⟩

theorem SiteObstruction.witness (h : SiteObstruction ν e₀ s t ε ρ α γ n)
    (hν : MomentLimit ν) (hα : 0 ≤ α) :
    let ℓ := meshSteepness α (dyadicSize n)
    let d₀ := meshEntrance ν ρ γ n
    let B := meshPrice ν ρ (2*γ+1) n
    ∃ r ∈ Ioo s t, ∃ P₀ P₁, Optimum ν ℓ 0 P₀ ∧ Optimum ν ℓ (r • e₀) P₁ ∧
      ε < siteSum ν (2^n) ℓ (r • e₀) e₀ d₀ B (motionWidth ν ρ n) P₀ P₁ := by
  obtain ⟨r,hr,hh⟩ := h
  have hℓ := meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)
  obtain ⟨P₀,hm,hw⟩ := free_optimizer_measurable hν.1 hℓ 0
  obtain ⟨P₁,hm',hw'⟩ := free_optimizer_measurable hν.1 hℓ (r • e₀)
  exact ⟨r,hr,P₀,P₁,⟨hm,hw⟩,⟨hm',hw'⟩,hh _ _ ⟨hm,hw⟩ ⟨hm',hw'⟩⟩

end FPP3
