module

public import FPP3.Braids.ProfileScale
public import FPP3.Slow.SlowRecords

/-!
# The exponential profile of a power envelope
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b : ℝ} {M : SlowParameters} {L : ℕ → ℝ}

theorem SlowEnvelope.profile [StandardBorelSpace (WhiteNoiseConfig (Pt 2))]
    [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (j : ℕ) :
    ProfileScale (Bridge.whiteSetting μ hμ _
      (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb))
        (slowAmplitude M j) (slowIndex M) (L j) := by
  intro t ht
  have hA := slowAmplitude_pos h.1 j
  have hm := measurable_axialError hf hσ ha hb t
  have hp := zero_lt_one.trans_le ht.1
  refine ⟨(continuous_abs.measurable.comp hm).aemeasurable,?_⟩
  change (∫⁻ ν, ENNReal.ofReal
    (exp ((max |axialError f σ t ν| 0 / (slowScale M j t)) ^ (1:ℝ))) ∂μ) ≤ 2
  have hmax (v : ℝ) : max |v| 0 = |v| := max_eq_left (abs_nonneg v)
  simp only [hmax,Real.rpow_one]
  exact (braidMoment_le_iff hm.aemeasurable (axialError_bound f ha hb hp.le)
    (mul_pos hA (rpow_pos_of_pos hp (slowIndex M)))).mp ((h.2 j).1.2 _ ht)

end FPP3
