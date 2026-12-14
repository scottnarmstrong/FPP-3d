module

public import FPP3.Prism.Regional
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Weighted local tests on the white-noise configuration space

A local translation contributes its centered likelihood ratio. The weight
is known in a disjoint region. This gives conditional centering and an
exact second moment independent of the number of coordinates in the test.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  {μ : Measure (WhiteNoiseConfig E)} {S T : Set E}
  {A B : WhiteNoiseConfig E → ℝ} {u v : 𝓓((⊤ : Opens E), ℝ)}

noncomputable def localTest (u : 𝓓((⊤ : Opens E), ℝ))
    (A : WhiteNoiseConfig E → ℝ) (ν : WhiteNoiseConfig E) : ℝ :=
  A ν * (noiseLikelihood u ν - 1)

theorem regional_likelihood (hu : tsupport ⇑u ⊆ S) :
    Measurable[regionInfo S] (noiseLikelihood u) := ((regionInfo_eval hu).sub_const _).exp

theorem regional_localTest (hu : tsupport ⇑u ⊆ S) (hA : Measurable[regionInfo S] A) :
    Measurable[regionInfo S] (localTest u A) :=
  hA.mul ((regional_likelihood hu).sub_const 1)

theorem bounded_multiplier {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {X Y : Ω → ℝ} (hm : Measurable X) (hb : ∀ᵐ ω ∂P, |X ω| ≤ 1) (hy : MemLp Y 2 P) :
    MemLp (fun ω => X ω * Y ω) 2 P := by
  refine hy.mono (hm.aestronglyMeasurable.mul hy.aestronglyMeasurable) ?_
  filter_upwards [hb] with ω hω
  rw [norm_mul, Real.norm_eq_abs]
  exact mul_le_of_le_one_left (norm_nonneg _) hω

theorem localTest_memLp (hμ : IsWhiteNoise id μ) (u : 𝓓((⊤ : Opens E), ℝ))
    (hA : Measurable[regionInfo S] A) (hb : ∀ᵐ ν ∂μ, |A ν| ≤ 1) :
    MemLp (localTest u A) 2 μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  exact bounded_multiplier (hA.mono (regionInfo_le S) le_rfl) hb
    ((noiseLikelihood_memLp hμ u).sub (memLp_const 1))

variable [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]

theorem localTest_centered (hμ : IsWhiteNoise id μ)
    (hST : Disjoint (interior S) (interior T)) (hu : tsupport ⇑u ⊆ T)
    (hA : Measurable[regionInfo S] A) (hb : ∀ᵐ ν ∂μ, |A ν| ≤ 1) :
    μ[localTest u A | regionInfo S] =ᵐ[μ] 0 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let L := fun ν => noiseLikelihood u ν - 1
  have hi : Integrable (noiseLikelihood u) μ :=
    (noiseLikelihood_memLp hμ u).integrable (by norm_num)
  have hl : Integrable L μ := hi.sub (integrable_const 1)
  have hm : Measurable[regionInfo T] L := (regional_likelihood hu).sub_const _
  have he : (∫ ν, L ν ∂μ) = 0 := by
    have hu' : (∫ ν, noiseLikelihood u ν ∂μ) = 1 := noiseLikelihood_mean hμ _
    rw [show L = fun ν => noiseLikelihood u ν - 1 from rfl, integral_sub hi (integrable_const _),
      hu', integral_const, probReal_univ, one_smul, sub_self]
  have hc := regional_condExp hμ hST hm
  rw [he] at hc
  have hx : Integrable (A * L) μ :=
    (localTest_memLp hμ u hA hb).integrable (by norm_num)
  refine (condExp_mul_of_stronglyMeasurable_left hA.stronglyMeasurable hx hl).trans ?_
  filter_upwards [hc] with ν hν
  rw [Pi.mul_apply, hν, mul_zero, Pi.zero_apply]

theorem localTest_second (hμ : IsWhiteNoise id μ)
    (hST : Disjoint (interior S) (interior T)) (hu : tsupport ⇑u ⊆ T)
    (hA : Measurable[regionInfo S] A) :
    (∫ ν, localTest u A ν ^ 2 ∂μ) =
      (∫ ν, A ν ^ 2 ∂μ) * (exp (∫ x, u x ^ 2) - 1) := by
  have hm : Measurable[regionInfo T] (fun ν => (noiseLikelihood u ν - 1) ^ 2) :=
    ((regional_likelihood hu).sub_const _).pow_const _
  have ha : Measurable[regionInfo S] (fun ν => A ν ^ 2) := hA.pow_const _
  have hp := regional_pairing hμ hST ha hm
  have hs : (∫ ν, (noiseLikelihood u ν - 1) ^ 2 ∂μ) = exp (∫ x, u x ^ 2) - 1 :=
    noiseLikelihood_centered_second hμ u
  simp_rw [localTest, mul_pow]
  rw [hp, hs]

theorem localTest_pair (hμ : IsWhiteNoise id μ)
    (hST : Disjoint (interior S) (interior T)) (hu : tsupport ⇑u ⊆ T) (hv : tsupport ⇑v ⊆ T)
    (hA : Measurable[regionInfo S] A) (hB : Measurable[regionInfo S] B) :
    (∫ ν, localTest u A ν * localTest v B ν ∂μ) =
      (∫ ν, A ν * B ν ∂μ) * (exp (∫ x, v x * u x) - 1) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hcov := covariance_eq_sub (noiseLikelihood_memLp hμ u) (noiseLikelihood_memLp hμ v)
  unfold covariance at hcov
  simp only [Pi.mul_apply, noiseLikelihood_mean hμ, noiseLikelihood_pair hμ, mul_one] at hcov
  let L := fun ν => (noiseLikelihood u ν - 1) * (noiseLikelihood v ν - 1)
  have hl : Measurable[regionInfo T] L :=
    ((regional_likelihood hu).sub_const _).mul ((regional_likelihood hv).sub_const _)
  have he : (∫ ν, L ν ∂μ) = exp (∫ x, v x * u x) - 1 := hcov
  have hr (ν) : localTest u A ν * localTest v B ν = (A ν * B ν) * L ν := by
    unfold localTest L
    ring
  simp_rw [hr]
  rw [regional_pairing hμ hST (show Measurable[regionInfo S] (fun ν => A ν * B ν)
    from hA.mul hB) hl, he]

end FPP3
