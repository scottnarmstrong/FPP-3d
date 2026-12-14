module

public import FPP3.Prism.RecordHardy
public import FPP3.Prism.ExposureBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variation across all coordinates and record labels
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

theorem sampled_vector_variation (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {F : ι → WhiteNoiseConfig (Pt 2) → ℝ} {M : ℝ}
    (hf : ∀ i, Measurable (F i)) (hL : 0 ≤ L) (hb : ∀ i w, |F i w| ≤ L)
    (J : Finset ι) (hM : ∀ w, (∑ i ∈ J, F i w^2) ≤ M)
    (K : ℕ) {d : ℕ} (hd : 0 < d) :
    (∑ i ∈ J, ∑ k ∈ Finset.range K, markIncrement μ U C A
        (p*exposureVariance k) (p*exposureVariance (k+d)) q (F i)) ≤
      d * (M * ∫ w, q w ∂μ) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine le_trans (Finset.sum_le_sum fun i _ =>
    sampled_mark_variation hμ hU C A hp hp' hq (hf i) hL (hb i) K hd) ?_
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (weighted_mark_sum hq hf hb J hM) (by positivity)

theorem sampled_record_variation {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hY : ∀ i, MeasurableSet {w | Y w = i})
    {F : β → ι → WhiteNoiseConfig (Pt 2) → ℝ} {M : ℝ}
    (hf : ∀ z i, Measurable (F z i)) (hL : 0 ≤ L) (hb : ∀ z i w, |F z i w| ≤ L)
    (J : Finset ι) (hM : ∀ z w, (∑ i ∈ J, F z i w^2) ≤ M)
    (K : ℕ) {d : ℕ} (hd : 0 < d) :
    (∑ z, ∑ i ∈ J, ∑ k ∈ Finset.range K, markIncrement μ U C A
        (p*exposureVariance k) (p*exposureVariance (k+d))
        (recordLikelihood μ (regionInfo S) Y z) (F z i)) ≤ d * M := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := regionInfo_le S
  refine le_trans (Finset.sum_le_sum (s := Finset.univ) fun z _ =>
    sampled_vector_variation hμ hU C A hp hp'
      (recordLikelihood_unit (P := μ) (D := Y) hm z) (hf z) hL (hb z) J (hM z) K hd) ?_
  rw [← Finset.mul_sum,← Finset.mul_sum,recordLikelihood_total hm hY,mul_one]

end FPP3
