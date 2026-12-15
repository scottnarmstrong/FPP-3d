module

public import FPP3.Braids.LocalEnvelope
public import FPP3.Braids.RationalModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform compactness and small errors for local minimizing chords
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


theorem local_compact_minima (hL : 0 ≤ L) (hD : 1 ≤ D) (hα : 0 < α) (B : ℝ) :
    ∃ H, B ≤ H ∧ ∀ (X : RationalField) (r a b : ℚ), RationalComposes X →
      LocalHorizon r a b D → LocalCorrection X r L → CompactMinima X a b α B H := by
  let K := L*D^((58:ℝ)/100)
  let C := 2*B^2/α + K*(1+2*B)
  let H := confinementRadius (2*D) K B C
  have hp := zero_le_one.trans hD
  have hK : 0 ≤ K := by unfold K;positivity
  refine ⟨max B H,le_max_left _ _,?_⟩
  intro X r a b hX hh hc i j hi hij hj ht x y hx hy
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX hij x y _).mp le_rfl
  refine ⟨w,hw,hw',?_,ha⟩
  have hl := hc.linear hL hh
  have he : X (rationalStep i j hij) (x,y) ≤ C := hl.upper_cost hK hα hi hij hj ht hx hy
  intro s hs
  refine le_trans ?_ (le_max_right _ _)
  exact action_confinement (hl.restrict hi hj) hK (by positivity)
    ((hh.sub hi hj).width le_rfl) hs (by rwa [hw]) (ha.raise he)

theorem local_short_correction (hL : 0 ≤ L) (hD : 1 ≤ D) (hH : 1 ≤ H) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (X : RationalField) (r a b : ℚ), LocalHorizon r a b D →
      LocalCorrection X r L → ShortCorrection X a b H δ ε := by
  have he : Tendsto (fun u : ℝ => localErrorBound L D H * shellTime u) (𝓝[>] 0) (𝓝 0) := by
    have hu : Tendsto (fun u : ℝ => u) (𝓝[>] 0) (𝓝 0) := nhdsWithin_le_nhds
    have ht := ((tendsto_const_nhds (x:=(1:ℝ))).min hu).rpow_const
      (Or.inr (by norm_num : (0:ℝ) ≤ 1/10))
    simpa only [shellTime,min_eq_right zero_le_one,Real.zero_rpow (by norm_num : (1:ℝ)/10 ≠ 0),
      mul_zero] using ht.const_mul (localErrorBound L D H)
  obtain ⟨δ,hδ,hh⟩ := ((show ∀ᶠ u : ℝ in 𝓝[>] 0, 0 < u from self_mem_nhdsWithin).and
    (he.eventually (gt_mem_nhds hε))).exists
  refine ⟨δ,hδ,?_⟩
  intro X r a b hw hc i j hi hij hj ht x y hx hy
  have hu := shellTime_mono (sub_pos.mpr (show (i:ℝ) < j by exact_mod_cast hij)).le ht
  have hr := localErrorBound_nonneg hL (zero_le_one.trans hD) (zero_le_one.trans hH)
  refine (hc i j D (hw.sub hi hj) hij H hH x y hx hy).trans ?_
  refine le_trans ?_ ((mul_le_mul_of_nonneg_left hu hr).trans (le_of_lt hh))
  unfold localErrorBound
  exact le_of_eq (by ring)

end FPP3
