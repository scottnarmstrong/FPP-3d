module

public import FPP3.Scaling.AllTimeGrowth
public import FPP3.Scaling.AllScalesTight
public import FPP3.Scaling.LimitRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Subsequential field limits and their mean and variance profiles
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

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ρ : ℝ}

def ProfileBounds (ν : ProbabilityMeasure RealField) (c c₀ c₁ α β : ℝ) : Prop :=
  variance (realOrigin zero_lt_one) (ν : Measure RealField) = 1 ∧
  ∀ t : ℝ, ∀ ht : 0 < t,
    let A := fieldFluctuation ν ht
    let m := fieldBias ν ht
    let q := fieldRadius ν ht
    0 < A ∧ c₀ * q ≤ A ∧ A ≤ √2 * q ∧ c₁ * A ≤ √2 * m ∧ c₀ * m ≤ 2 * A ∧
    ∀ s : ℝ, ∀ hs : 0 < s, t ≤ s →
      c * (s/t)^α ≤ fieldFluctuation ν hs / A ∧
      fieldFluctuation ν hs / A ≤ c⁻¹ * (s/t)^β

/-- The probability laws, random fluctuation and mean bias refer to a
single metric with time constant one. K changes the units of the rational
limit law by the same amount at every scale. -/
def SpaceTimeLimits (V : ℝ → ProbabilityMeasure RealField) (A m : ℝ → ℝ)
    (T K c c₀ c₁ α β ρ : ℝ) : Prop :=
  IsTightMeasureSet {p | ∃ n : ℝ, T ≤ n ∧ p = (V n : Measure RealField)} ∧
  (∀ L : ℕ → ℝ, Tendsto L atTop atTop →
    ∃ (τ : ℕ → ℕ) (Q : ProbabilityMeasure RealField), StrictMono τ ∧
      Tendsto (fun j => V (L (τ j))) atTop (𝓝 Q)) ∧
  ∀ (L : ℕ → ℝ) (Q : ProbabilityMeasure RealField), Tendsto L atTop atTop →
    Tendsto (fun j => V (L j)) atTop (𝓝 Q) →
    ProfileBounds Q c c₀ c₁ α β ∧
    (∀ t : ℝ, ∀ ht : 0 < t,
      Tendsto (fun j => A (t*L j) / A (L j)) atTop (𝓝 (fieldFluctuation Q ht)) ∧
      Tendsto (fun j => m (t*L j) / A (L j)) atTop (𝓝 (fieldBias Q ht))) ∧
    ∃ ν : ProbabilityMeasure RationalField, Q.map restrictTimes = varianceLaw ν K ∧
      ScaledModel ν ρ ∧ RationalSpatialIndependence ν ∧
        RationalPairComparison ν ∧ RationalAssociated ν ∧ RationalMixing ν

theorem space_time_limits (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hα : ρ < α) (hβ : β ≤ 1/2)
    (hK : 0 < K) (he : K * c * c₀ = 1)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hc₁ : 0 < c₁)
    (hcomp : ∀ t, T ≤ t →
      let Q := axisRadius μ f σ t
      let F := axisFluctuation μ id f σ t
      let m := axisBias μ f σ t
      F ≤ √2 * Q ∧ c₁ * Q ≤ m ∧ m ≤ 2 * Q) :
    SpaceTimeLimits (realFluctuationLaw hμ hf hσ ha hb)
      (axisFluctuation μ id f σ) (axisBias μ f σ) T K c c₀ c₁ α β ρ := by
  have htight :=
    all_scales_tight hμ hrad hf hσ ha hb hX hf₀ hm hT hc hc₀ hρ hr hα hβ hK he h hQ
  refine ⟨htight,fun _ hL => real_law_subsequence hμ hf hσ ha hb htight hL,?_⟩
  intro L Q hL hlim
  exact ⟨all_time_growth hμ hf hσ ha hb hT hc hc₀ h hQ hL hlim hc₁ hcomp,
    fun _ ht => real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hlim ht,
    real_limit_restriction hμ hrad hf hσ ha hb hX hf₀ hm hT hc hc₀
      hρ hr hα hβ hK he h hQ hL hlim⟩

end FPP3
