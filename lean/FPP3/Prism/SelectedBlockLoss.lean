module

public import FPP3.Prism.ProfileLinearTerm
public import FPP3.Prism.SelectedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning the linear loss and second moment to the observed record law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}

variable {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ} {L : ℝ}
variable {K τ : ℝ} {J : Finset ι}


theorem boundedTest_mono {Ω : Type*} {m M : MeasurableSpace Ω}
    {f : Ω → ℝ} (hf : @BoundedTest Ω m f) (hm : m ≤ M) : @BoundedTest Ω M f :=
  ⟨hf.1.mono hm le_rfl,hf.2⟩

theorem selected_blockLossPair (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, @BoundedTest _ ((regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ)))
      (Function.uncurry (F d)))
    (J : Finset ι) (τ : ℝ) :
    (∫ z, blockLossPair J τ (selectedProfile U C A p Y F) z ∂μ.prod (normalVector ι)) =
      ∑ d, ∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w * blockLossPair J τ (F d) w ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hh (d) : @BoundedTest _ (regionInfo S) (blockLossPair J τ (F d)) :=
    @boundedTest_blockLossPair _ (regionInfo S) ι _ _ (hF d) J τ
  exact selected_observed_integral (G := fun d => blockLossPair J τ (F d))
    hμ hU hp hp' hC hy (fun d => (hh d).1)
    (fun d => ((boundedTest_mono (hh d) (regionInfo_le S)).moments _).integrable)

theorem selected_blockSecondMoment (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, @BoundedTest _ ((regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ)))
      (Function.uncurry (F d)))
    (J : Finset ι) :
    (∫ z, blockSecondMoment J (selectedProfile U C A p Y F) z ∂μ.prod (normalVector ι)) =
      ∑ d, ∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w * blockSecondMoment J (F d) w ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hh (d) : @BoundedTest _ (regionInfo S) (blockSecondMoment J (F d)) :=
    @boundedTest_blockSecondMoment _ (regionInfo S) ι _ _ (hF d) J
  exact selected_observed_integral (G := fun d => blockSecondMoment J (F d))
    hμ hU hp hp' hC hy (fun d => (hh d).1)
    (fun d => ((boundedTest_mono (hh d) (regionInfo_le S)).moments _).integrable)

end FPP3
