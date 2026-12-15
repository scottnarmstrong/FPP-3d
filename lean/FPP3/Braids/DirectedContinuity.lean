module

public import FPP3.Braids.ProfileContinuityBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equicontinuity of the local endpoint profiles on compact sets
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


theorem directed_continuity (hL : 0 ≤ L) (hM : 1 ≤ M) (hB : 1 ≤ B) (hH : 1 ≤ H)
    (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (X : RationalField) (r : ℚ), LocalCorrection X r L →
    ∀ a b : ℚ, -(1/r) ≤ a → b ≤ 1/r →
    ∀ (σ : Bool) (f : ℚ → BraidSpace → ℝ) (V : ℝ), 0 ≤ V → V ≤ 1 →
      DirectedProfile X σ a b f V M →
    ∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |(s:ℝ)| ≤ B → |(t:ℝ)| ≤ B →
    ∀ x y : BraidSpace, ‖x‖ ≤ H → ‖y‖ ≤ H → arcDuration s t ≤ δ → dist x y ≤ δ →
      |f s x - f t y| ≤ ε := by
  let R := M * pathScale H (max B 3)
  have hp := (zero_le_one.trans hB).trans (le_max_left B 3)
  have hR : 0 ≤ R := mul_nonneg (zero_le_one.trans hM)
    (zero_le_one.trans (pathScale_one hH hp))
  have hsmall : ∀ᶠ u : ℝ in 𝓝[>] 0, 0 < u ∧ u < 1 :=
    (show ∀ᶠ u : ℝ in 𝓝[>] 0, 0 < u from self_mem_nhdsWithin).and
      (mem_nhdsWithin_of_mem_nhds (gt_mem_nhds zero_lt_one))
  obtain ⟨u,hu,hv⟩ := (hsmall.and
    ((profileModulus_tendsto L B R).eventually (gt_mem_nhds hε))).exists
  have hu₀ : 0 < u := hu.1
  have hu₁ : u ≤ 1 := (show u < 1 from hu.2).le
  refine ⟨u^3,by positivity,?_⟩
  intro X r hc a b ha hb σ f V hV hV' h s hs t ht hs' ht' x y hx hy hd hd'
  have hr : M * pathScale H (max B (3*u)) ≤ R := by
    refine mul_le_mul_of_nonneg_left (pathScale_mono H ?_ ?_) (zero_le_one.trans hM)
    · exact (zero_le_one.trans hB).trans (le_max_left _ _)
    exact max_le_max le_rfl (by linarith only [hu₁])
  have he := hd.trans (pow_le_of_le_one hu₀.le hu₁ (by decide : (3:ℕ) ≠ 0))
  exact (h.variation hc hL hM ha hb hs ht hB hs' ht' hH hx hy hu₀ hr hV he hd hd').trans
    ((profile_price_small hB hV hV' hu₀ hu₁ hR hL).trans (le_of_lt hv))

end FPP3
