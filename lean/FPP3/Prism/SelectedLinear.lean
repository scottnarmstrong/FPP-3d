module

public import FPP3.Prism.SelectedBlockLoss
public import FPP3.Prism.RecordDrift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The weighted innovation estimate after summing all record atoms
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


theorem linearCharge_sum {γ : Type*} (I : Finset γ) (M R E : γ → ℝ) (K : ℝ) :
    (∑ i ∈ I, linearCharge K (M i) (R i) (E i)) =
      linearCharge K (∑ i ∈ I, M i) (∑ i ∈ I, R i) (∑ i ∈ I, E i) := by
  simp only [linearCharge,Finset.sum_add_distrib,← Finset.mul_sum]

theorem selected_linear (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, @BoundedTest _ ((regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ)))
      (Function.uncurry (F d)))
    (he : ∀ d, UnitLikelihood (recordLikelihood μ (regionInfo S) Y d) →
      |(∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w * blockLossPair J τ (F d) w ∂μ)| ≤
        2/τ^2 * linearCharge K (bridgeScale p^2 * (∫ w, recordLikelihood μ (regionInfo S) Y d w ∂μ))
          (p * meanDriftEnergy μ U C A p (recordLikelihood μ (regionInfo S) Y d) J)
          (∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w * blockSecondMoment J (F d) w ∂μ)) :
    |(∫ z, blockLossPair J τ (selectedProfile U C A p Y F) z ∂μ.prod (normalVector ι))| ≤
      2/τ^2 * linearCharge K (bridgeScale p^2) (p * recordDriftEnergy μ S Y U C A p J)
        (∫ z, blockSecondMoment J (selectedProfile U C A p Y F) z ∂μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  rw [selected_blockLossPair hμ hU hp hp' hC hy hF,
    selected_blockSecondMoment hμ hU hp hp' hC hy hF]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum
    (fun d _ => he d (recordLikelihood_unit (regionInfo_le S) _))).trans_eq ?_)
  rw [← Finset.mul_sum,linearCharge_sum,← Finset.mul_sum,← Finset.mul_sum,
    recordLikelihood_total (regionInfo_le S) hy,mul_one]
  rfl

end FPP3
