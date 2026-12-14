module

public import FPP3.Prism.RecordDrift
public import FPP3.Prism.VectorHardy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hardy estimate after averaging over selected records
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
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

theorem sampled_record_hardy {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {F : β → ι → WhiteNoiseConfig (Pt 2) → ℝ} {M t : ℝ}
    (hf : ∀ z i, Measurable (F z i)) (hL : 0 ≤ L) (hb : ∀ z i w, |F z i w| ≤ L)
    (ht : 0 ≤ t) (J : Finset ι) (hM : ∀ z w, (∑ i ∈ J, F z i w^2) ≤ M)
    (K : ℕ) {I : ι → Finset ℕ}
    (hI : ∀ i ∈ J, I i ⊆ Finset.range K) :
    (∑ z, ∑ i ∈ J, ∑ k ∈ I i, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) (recordLikelihood μ (regionInfo S) Y z)
        (F z i) i|) ≤
      16 * recordInformation μ (symbolMass μ (regionInfo S) Y univ) + 4*(t^2*M) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := regionInfo_le S
  refine le_trans (Finset.sum_le_sum (s := Finset.univ) fun z _ =>
    driftPair_bound hμ hU C A hp hp' (recordLikelihood_unit (P := μ) (D := Y) hm z)
      (hf z) hL (hb z) ht J (hM z) K hI) ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum,
    recordLikelihood_total hm hd,recordLikelihood_information hm hd,mul_one]

theorem recordDriftPair_vector {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {F : β → ι → WhiteNoiseConfig (Pt 2) → ℝ} {M t : ℝ}
    (hf : ∀ z i, Measurable (F z i)) (hL : 0 ≤ L) (hb : ∀ z i w, |F z i w| ≤ L)
    (ht : 0 ≤ t) (J : Finset ι) (hM : ∀ z w, (∑ i ∈ J, F z i w^2) ≤ M)
    (K : ℕ) {I : ι → Finset ℕ}
    (hI : ∀ i ∈ J, I i ⊆ Finset.range K) :
    (∑ z, ∑ i ∈ J, ∑ k ∈ I i, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) (recordLikelihood μ (regionInfo S) Y z)
        (F z i) i|) ≤
      4 * (∑ k ∈ Finset.range K, (p*exposureVariance k) *
        recordDriftEnergy μ S Y U C A (p*exposureVariance k) J) + 4*(t^2*M) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := regionInfo_le S
  refine le_trans (Finset.sum_le_sum (s := Finset.univ) fun z _ =>
    driftPair_vector hμ hU C A hp hp' (recordLikelihood_unit (P := μ) (D := Y) hm z)
      (hf z) hL (hb z) ht J (hM z) K hI) ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum,
    recordLikelihood_total hm hd,mul_one,Finset.sum_comm]
  simp only [recordDriftEnergy,Finset.mul_sum,le_refl]

end FPP3
