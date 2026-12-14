module

public import FPP3.Prism.NormalTail
public import FPP3.Prism.AgeObservation

/-!
# Coupled redraws on the canonical sample space

One product space suffices for all cuts at a given remaining
variance. The high-probability bound is simultaneous for all cuts
and all choices of this variance.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

abbrev Drawing (ι : Type*) := (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) × (ι → ℝ)

noncomputable abbrev drawLaw (μ : Measure (WhiteNoiseConfig (Pt 2))) (ι : Type*) [Fintype ι] :=
  (μ.prod (normalVector ι)).prod (normalVector ι)

variable {ι : Type*} [Fintype ι]

noncomputable def sampledNoise (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p d : ℝ) (z : Drawing ι) : WhiteNoiseConfig (Pt 2) :=
  refreshNoise U (cutLeft C p d) (cutRight C p d) z.1 z.2

def GoodDraw (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (D : ℝ) (z : Drawing ι) : Prop :=
  (∀ i, |noiseVector U z.1.1 i| ≤ D) ∧ (∀ i, |z.1.2 i| ≤ D) ∧ (∀ i, |z.2 i| ≤ D)

variable {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {p D : ℝ}

theorem originalNoise_preserving (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (ι : Type*) [Fintype ι] :
    MeasurePreserving (fun z : Drawing ι => z.1.1) (drawLaw μ ι) μ :=
  measurePreserving_fst.comp measurePreserving_fst

omit [Fintype ι] in
theorem whiteNoise_preserving {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {W : Ω → WhiteNoiseConfig (Pt 2)} (hμ : IsWhiteNoise id μ) (h : MeasurePreserving W P μ) :
    IsWhiteNoise W P := by
  refine ⟨h.measurable, fun φ => ?_⟩
  exact (hμ.2 φ).comp (show HasLaw W μ P from ⟨h.measurable.aemeasurable, h.map_eq⟩)

theorem sampledNoise_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1) (d : ℝ) :
    MeasurePreserving (sampledNoise U C p d) (drawLaw μ ι) μ :=
  refreshNoise_preserving hμ hU (cut_unit C hp hp' d)

theorem sampledNoise_shift (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (d : ℝ) (z : Drawing ι) :
    sampledNoise U C p d z = noiseShift U z.1.1
      (cutVector C p d (noiseVector U z.1.1) z.1.2 z.2) :=
  refreshNoise_shift hU (cut_unit C hp hp' d) _ _ _

theorem good_draw_event (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hD : 0 ≤ D) :
    ∃ B : Set (Drawing ι), MeasurableSet B ∧
      (drawLaw μ ι).real B ≤ 6 * (Fintype.card ι : ℝ) * exp (-(D ^ 2) / 2) ∧
      ∀ z ∉ B, GoodDraw U D z := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hm : MeasurePreserving (noiseVector U) μ (normalVector ι) :=
    ⟨measurable_noiseVector U, noiseVector_law hμ hU⟩
  exact three_normal_tail hD (hm.comp (originalNoise_preserving μ ι))
    (measurePreserving_snd.comp measurePreserving_fst) measurePreserving_snd

end FPP3
