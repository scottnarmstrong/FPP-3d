module

public import FPP3.Prism.NoiseObservation

/-!
# Locality of Gaussian observations

Only directions changed by an observation have to be supported inside
the observation region. Coordinates outside the region may occur in
the common finite vector, with no displacement in those coordinates.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {Ω : Type*} [mΩ : MeasurableSpace Ω] {S : Set E} {W : Ω → WhiteNoiseConfig E}

theorem regional_of_evaluations
    (h : ∀ φ : 𝓓((⊤ : Opens E), ℝ), tsupport ⇑φ ⊆ S → Measurable (fun ω => W ω φ)) :
    Measurable[mΩ, regionInfo S] W := by
  rw [measurable_iff_comap_le]
  simp only [regionInfo, info, MeasurableSpace.comap_iSup, MeasurableSpace.comap_comp,
    Function.comp_def, id]
  exact iSup_le fun φ => (h φ.val φ.property).comap_le

variable [MeasureSpace E] [BorelSpace E] [Fintype ι]
  {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ} {x : Ω → ι → ℝ}

/-- Outside the region the observation leaves every coordinate unchanged. -/
def ObservedIn (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ) (S : Set E) : Prop :=
  ∀ i, tsupport ⇑(U i) ⊆ S ∨ (a i = 1 ∧ b i = 0)

theorem regional_noiseObservation (hU : ObservedIn U a b S)
    (hW : Measurable[mΩ, regionInfo S] W) (hx : Measurable x) :
    Measurable[mΩ, regionInfo S] fun ω => (noiseObservation U a b (W ω, x ω)).1 := by
  apply regional_of_evaluations
  intro φ hφ
  simp_rw [noiseObservation_shift, noiseShift_apply]
  refine ((regionInfo_eval hφ).comp hW).add (Finset.measurable_sum _ fun i _ => ?_)
  simp only [Pi.sub_apply, Pi.add_apply, Pi.mul_apply, noiseVector]
  rcases hU i with h | ⟨ha,hb⟩
  · have hm : Measurable (fun ω => W ω (U i)) := (regionInfo_eval h).comp hW
    exact (((hm.const_mul _).add (((measurable_pi_apply i).comp hx).const_mul _)).sub hm).mul_const _
  simp only [ha, hb, one_mul, zero_mul, add_zero, sub_self]
  exact measurable_const

end FPP3
