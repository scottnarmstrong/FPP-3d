module

public import FPP3.Orbit.FourGrid
public import FPP3.Orbit.AdjustedRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two finite expectations and their error in a ratio test
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

/-- Let X and Y be the total savings at two and four slabs, and
U and W their truncated grid measurements. These two inequalities use
only additions and multiplications. In particular no division by a
possibly small empirical estimate is needed. -/
def GridBracket (U W e l u : ℝ) : Prop :=
  (2+l)*(U+e) ≤ W ∧ W+e ≤ (2+u)*U

theorem grid_enclosure {X Y U W l u : ℝ} (hx : 0 < X) (hl : 0 ≤ l) (hu : 0 ≤ u)
    (hi : X-U ∈ Icc 0 ε) (hj : Y-W ∈ Icc 0 ε) (hg : GridBracket U W ε l u) :
    l ≤ (Y-2*X)/X ∧ (Y-2*X)/X ≤ u := by
  have hh := mul_le_mul_of_nonneg_left (show X ≤ U+ε by linarith only [hi.2])
    (show 0 ≤ 2+l by positivity)
  have he := mul_le_mul_of_nonneg_left (show U ≤ X by linarith only [hi.1])
    (show 0 ≤ 2+u by positivity)
  rw [le_div_iff₀ hx,div_le_iff₀ hx]
  exact ⟨by linarith only [hh,hg.1,hj.1],by linarith only [he,hg.2,hj.2]⟩

/-- Here the grid sizes depend only on the model and absolute tolerance,
and work simultaneously for all real nonnegative trial bounds. -/
theorem SpaceTimeLimits.grid_bracket (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) (he : 0 < ε) :
    ∃ i j : ℕ, ∀ Q, IsScalingLimit V Q → ∀ l u : ℝ, 0 ≤ l → 0 ≤ u →
      GridBracket (bestExpected (twoTest 1) i Q) (bestExpected fourTest j Q) ε l u →
      l ≤ fourSheetRatio (sheetState Q) ∧ fourSheetRatio (sheetState Q) ≤ u := by
  obtain ⟨i,_,hi⟩ := h.two_grid hK hc₀ hc₁ hβ zero_lt_one he
  obtain ⟨j,_,hj⟩ := h.four_grid hK hc₀ hc₁ hβ he
  refine ⟨i,j,?_⟩
  intro Q hQ l u hl hu hg
  have hx : 0 < savingUnit Q 1 := by
    obtain ⟨L,hL,hν⟩ := hQ
    exact (h.saving_limit hK hc₀ hc₁ hβ hL hν zero_lt_one).1
  have hv := grid_enclosure hx hl hu (hi Q hQ) (hj Q hQ) hg
  rw [((h.directed hK hQ).sheet_step (h.profile hQ) hx).2.1,savingRatio]
  simpa only [totalFour,savingUnit,add_sub_cancel_left] using hv

end FPP3
