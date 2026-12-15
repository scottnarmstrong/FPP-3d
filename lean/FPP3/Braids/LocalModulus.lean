module

public import FPP3.Braids.LocalCompactMinima
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common chord modulus for every controlled field on a bounded time range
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


theorem local_chord_modulus (hL : 0 ≤ L) (hD : 1 ≤ D) (hB' : 1 ≤ B)
    (hα : 0 < α) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ (X : RationalField) (u : ℚ) (a b : ℚ), RationalComposes X →
      LocalHorizon u a b D → LocalCorrection X u L → RationalModulus X a b α B η ε := by
  obtain ⟨H,hB,hh⟩ := local_compact_minima hL hD hα B
  have hH := zero_le_one.trans (hB'.trans hB)
  obtain ⟨δ,hδ,he⟩ := local_short_correction hL hD (hB'.trans hB) (by positivity : 0 < ε/8)
  let r := min (α/4) (δ/3)
  have hr : 0 < r := by unfold r; positivity
  have hr' : 4*r ≤ α := by linarith only [show r ≤ α/4 from min_le_left _ _]
  have hr'' : 3*r ≤ δ := by linarith only [show r ≤ δ/3 from min_le_right _ _]
  let K := kineticSlope H r
  have hK : 0 ≤ K := kineticSlope_nonneg hH hr
  let η := min (r/2) (ε/4/(K+1))
  have hη : 0 < η := by unfold η; positivity
  have he'₀ : K*η ≤ ε/4 := by
    have hh := (le_div_iff₀ (by positivity : 0 < K+1)).mp
      (show η ≤ ε/4/(K+1) from min_le_right _ _)
    linarith only [hh,hη]
  refine ⟨η,hη,?_⟩
  intro X u a b hc hw h d e d' e' hd he' ht hd' he'' ht' x y p q hx hy hp hq h₃ h₄ hxp hyq
  have hh := rational_modulus_estimate hc (hh X u a b hc hw h) hB (he X u a b hw h)
    hr hα hr' hr'' (show η ≤ r/2 from min_le_left _ _)
    _ _ _ _ hd he' ht hd' he'' ht' _ _ _ _ hx hy hp hq h₃ h₄ hxp hyq
  exact hh.trans (by change 2*(K*η+2*(ε/8)) ≤ ε; linarith only [he'₀])

end FPP3
