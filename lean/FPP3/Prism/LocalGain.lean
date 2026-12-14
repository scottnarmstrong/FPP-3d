module

public import FPP3.Prism.LocalTest
public import FPP3.Prism.Collision
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# From a deterministic local saving to a conditional collision probability

Weight the likelihood test by the conditional probability of a good atom.
The weight is unchanged by the shift. On the good atom a deterministic
saving of size a contributes a times its expected squared conditional
mass. There is no exceptional error if the atom already includes all good
events used in the deterministic comparison.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  {μ : Measure (WhiteNoiseConfig E)} {S T : Set E}
  {A F : WhiteNoiseConfig E → ℝ} {u : 𝓓((⊤ : Opens E), ℝ)}

theorem localTest_pairing (hμ : IsWhiteNoise id μ)
    (hST : Disjoint (interior S) (interior T)) (hu : tsupport ⇑u ⊆ T)
    (hA : Measurable[regionInfo S] A) (hb : ∀ᵐ ν ∂μ, |A ν| ≤ 1) (hf : MemLp F 2 μ) :
    (∫ ν, F ν * localTest u A ν ∂μ) =
      (∫ ν, A ν * F (ν + noiseDisplacement u) ∂μ) - ∫ ν, A ν * F ν ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have ha := bounded_multiplier (hA.mono (regionInfo_le S) le_rfl) hb hf
  have hi : Integrable (fun ν => noiseLikelihood u ν * (A ν * F ν)) μ :=
    (noiseLikelihood_memLp hμ u).integrable_mul ha
  have hmap : AEMeasurable (fun ν => A ν * F ν) (μ.map id) := by
    rw [Measure.map_id]
    exact ha.aemeasurable
  have he := whiteNoise_translation_integral hμ u hmap
  simp only [id_eq, regionInfo_invariant hA hST hu] at he
  rw [he, ← integral_sub hi (ha.integrable (by norm_num))]
  refine integral_congr_ae (Eventually.of_forall fun ν => ?_)
  unfold localTest
  ring

theorem localTest_gain {G : Set (WhiteNoiseConfig E)} {a : ℝ} (hμ : IsWhiteNoise id μ)
    (hST : Disjoint (interior S) (interior T)) (hu : tsupport ⇑u ⊆ T)
    (hG : MeasurableSet G) (hf : MemLp F 2 μ) (hpos : ∀ ν, 0 ≤ F ν)
    (hs : ∀ᵐ ν ∂μ, F (ν + noiseDisplacement u) ≤ F ν - G.indicator (fun _ => a) ν) :
    let A := eventMass μ (regionInfo S) G
    a * (∫ ν, A ν ^ 2 ∂μ) ≤ -(∫ ν, F ν * localTest u A ν ∂μ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  intro A
  have hA : Measurable[regionInfo S] A := stronglyMeasurable_condExp.measurable
  have hlo : ∀ᵐ ν ∂μ, 0 ≤ A ν := eventMass_nonneg
  have hb : ∀ᵐ ν ∂μ, |A ν| ≤ 1 := by
    filter_upwards [hlo, eventMass_le_one (P := μ) (regionInfo_le S) hG] with ν hn hu'
    rw [abs_of_nonneg hn]
    exact hu'
  have ha := bounded_multiplier (hA.mono (regionInfo_le S) le_rfl) hb hf
  have hi : Integrable (fun ν => A ν * F ν) μ := ha.integrable (by norm_num)
  have hj : Integrable (G.indicator A) μ := integrable_condExp.indicator hG
  have hupper : (∫ ν, A ν * F (ν + noiseDisplacement u) ∂μ) ≤
      ∫ ν, A ν * F ν - a * G.indicator A ν ∂μ := by
    refine integral_mono_of_nonneg (hlo.mono fun ν hν => mul_nonneg hν (hpos _))
      (hi.sub (hj.const_mul _)) ?_
    filter_upwards [hlo, hs] with ν hn hν
    have hh := mul_le_mul_of_nonneg_left hν hn
    by_cases h : ν ∈ G
    · rw [indicator_of_mem h] at hh ⊢
      linarith
    · rw [indicator_of_notMem h] at hh ⊢
      linarith
  rw [integral_sub hi (hj.const_mul _), integral_const_mul, integral_indicator hG] at hupper
  rw [localTest_pairing hμ hST hu hA hb hf]
  have he : (∫ ν, A ν ^ 2 ∂μ) = ∫ ν in G, A ν ∂μ := integral_sq_eventMass (regionInfo_le S) hG
  rw [he]
  linarith

end FPP3
