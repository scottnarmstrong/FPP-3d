module

public import FPP3.Scaling.ScaleWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Identifying the restriction of any weak limit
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

variable {ρ : ℝ} {Q : ProbabilityMeasure RealField}

/-- A fixed change of the cost and transverse space units puts the
restriction to rational times in the class of directed limit laws. -/
theorem real_limit_restriction (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hα : ρ < α) (hβ : β ≤ 1/2)
    (hK : 0 < K) (he : K * c * c₀ = 1)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hlim : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 Q)) :
    ∃ ν : ProbabilityMeasure RationalField, Q.map restrictTimes = varianceLaw ν K ∧
      ScaledModel ν ρ ∧ RationalSpatialIndependence ν ∧
        RationalPairComparison ν ∧ RationalAssociated ν ∧ RationalMixing ν := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let A := axisFluctuation μ id f σ
  obtain ⟨φ,hφ,hstart,henv⟩ :=
    variance_envelope hf hσ ha hb hT hc hc₀ hρ hr hα hβ hK he h hQ hL
  let P := varianceParameters A T c ρ K (L ∘ φ)
  have heq (j) : slowScale P j ((L ∘ φ) j) = K * A ((L ∘ φ) j) :=
    varianceParameters_scale (N := L ∘ φ) (j := j) T c ρ K A
      (zero_lt_one.trans_le (hT.trans (hstart j)))
  obtain ⟨ψ,ν,hψ,hν⟩ := slow_rational_limit hμ hrad hf hσ ha hb hX henv
  have law := slow_envelope_of_convergence hμ hrad hf hσ ha hb hX henv hψ hν hf₀ hm
  refine ⟨ν,?_,law⟩
  have hh := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ Q hlim
    restrictTimes_continuous
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ ν hν
    (stretchField_continuous zero_lt_one (√(K⁻¹)) K⁻¹)
  refine tendsto_nhds_unique (hh.comp (hφ.comp hψ).tendsto_atTop) (ht.congr fun j => ?_)
  change varianceLaw (slowLawAt hμ hf hσ ha hb (L ∘ φ) P (ψ j)) K =
    (realFluctuationLaw hμ hf hσ ha hb ((L ∘ φ) (ψ j))).map restrictTimes
  rw [← realFluctuationLaw_rescale (M := P) (L := L ∘ φ) (j := ψ j)
    hμ hf hσ ha hb hK (heq (ψ j)),fieldUnits_restrict_law,realSlow_restriction]

end FPP3
