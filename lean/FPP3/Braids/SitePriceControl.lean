module

public import FPP3.Braids.SiteProfiles
public import FPP3.Braids.DirectedContinuity
public import FPP3.Braids.ProfileOscillation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint profile estimates independent of the slope center and the chosen scale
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
variable {ε₀ : ℝ}


theorem sitePrice_oscillation (h₀ : RegularField X)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hℓ : 0 ≤ ℓ) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (p : BraidSpace) (σ : Bool)
    (hs : s ∈ Icc (localTime r t 0) (localTime r t 1))
    (ho : o ∈ Icc (localTime r t 0) (localTime r t 1))
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ho' : |(o:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hV : (r:ℝ)^((21:ℝ)/100)*H ≤ 1) :
    |sitePrice ν r t z X ℓ p σ s x - sitePrice ν r t z X ℓ p σ o y| ≤
      oscillationFactor L B (mobilityFactor L 0) * H^((4:ℝ)/5) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨ha,hb⟩ := localTime_bounds hr ht le_rfl le_rfl
  exact (sitePrice_directed h₀ hν hr hr' ht hX hc hL hℓ hv p σ).oscillation hc hL
    (mobilityFactor_one _ _) ha hb hs ho hB hs' ho' hH hx hy (by positivity) hV

theorem sitePrice_modulus (hL : 0 ≤ L) (hB : 1 ≤ B) (hH : 1 ≤ H) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
    ∀ (r : ℚ) (hr : 0 < r), (r:ℝ) ≤ 1 → ∀ t ∈ Icc (0:ℚ) 1, ∀ (z : BraidSpace) (X : RationalField),
      RegularField X → GlobalEnvelope (localField ν hr t z X) →
      LocalCorrection (localField ν hr t z X) r L →
    ∀ ℓ : ℝ, 0 ≤ ℓ → localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) →
    ∀ (p : BraidSpace) (σ : Bool), ∀ s ∈ Icc (localTime r t 0) (localTime r t 1),
    ∀ o ∈ Icc (localTime r t 0) (localTime r t 1), |(s:ℝ)| ≤ B → |(o:ℝ)| ≤ B →
    ∀ x y : BraidSpace, ‖x‖ ≤ H → ‖y‖ ≤ H → arcDuration s o ≤ δ → dist x y ≤ δ →
      |sitePrice ν r t z X ℓ p σ s x - sitePrice ν r t z X ℓ p σ o y| ≤ ε := by
  obtain ⟨δ,hδ,hh⟩ := directed_continuity hL (mobilityFactor_one L 0) hB hH hε
  refine ⟨δ,hδ,?_⟩
  intro ν hν r hr hr' t ht z X h₀ hX hc ℓ hℓ hv p σ
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨ha,hb⟩ := localTime_bounds hr ht le_rfl le_rfl
  exact hh _ _ hc _ _ ha hb σ _ _ (by positivity) (Real.rpow_le_one hp.le hr' (by norm_num))
    (sitePrice_directed h₀ hν hr hr' ht hX hc hL hℓ hv p σ)

end FPP3
