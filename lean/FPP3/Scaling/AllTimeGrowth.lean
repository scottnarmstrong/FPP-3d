module

public import FPP3.Scaling.LimitRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The fluctuation and mean profiles of every scaling limit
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

/-- The denominator is positive at all times. Before the unit time this uses
the upper growth bound, and after the unit time it uses the lower bound. -/
theorem all_time_growth (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν))
    (hc₁ : 0 < c₁)
    (hcomp : ∀ t, T ≤ t →
      let Q := axisRadius μ f σ t
      let F := axisFluctuation μ id f σ t
      let m := axisBias μ f σ t
      F ≤ √2 * Q ∧ c₁ * Q ≤ m ∧ m ≤ 2 * Q) :
    variance (realOrigin zero_lt_one) (ν : Measure RealField) = 1 ∧
    ∀ t : ℝ, ∀ ht : 0 < t,
      let A := fieldFluctuation ν ht
      let m := fieldBias ν ht
      let q := fieldRadius ν ht
      0 < A ∧ c₀ * q ≤ A ∧ A ≤ √2 * q ∧ c₁ * A ≤ √2 * m ∧ c₀ * m ≤ 2 * A ∧
      ∀ s : ℝ, ∀ hs : 0 < s, t ≤ s →
        c * (s/t)^α ≤ fieldFluctuation ν hs / A ∧
        fieldFluctuation ν hs / A ≤ c⁻¹ * (s/t)^β := by
  have hunit := real_unit_variance hμ hf hσ ha hb hT hc hc₀ h hQ hL hν
  have h₁ : fieldFluctuation ν zero_lt_one = 1 := by rw [fieldFluctuation,hunit,Real.sqrt_one]
  refine ⟨hunit,?_⟩
  intro t ht A m q
  have hp : 0 < A := by
    rcases le_total 1 t with hle | hle
    · have hlow := (real_axis_products hμ hf hσ ha hb hT hc hc₀ h hQ hL hν zero_lt_one ht hle).1
      rw [h₁] at hlow
      exact lt_of_lt_of_le (by positivity) hlow
    have hu := (real_axis_products hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht zero_lt_one hle).2
    rw [h₁] at hu
    exact pos_of_mul_pos_right (zero_lt_one.trans_le hu) (by positivity)
  have he := real_axis_radius hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht
  have hm := real_axis_bias hμ hf hσ ha hb hT hc hc₀ h hQ hL hν hc₁ hcomp ht
  refine ⟨hp,he.1,he.2,hm.1,hm.2,?_⟩
  intro s hs hts
  have hpair := real_axis_products hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht hs hts
  exact ⟨(le_div_iff₀ hp).mpr hpair.1,(div_le_iff₀ hp).mpr hpair.2⟩

end FPP3
