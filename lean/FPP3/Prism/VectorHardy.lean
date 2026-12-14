module

public import FPP3.Prism.PairHardy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing drift pairings over physical coordinates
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

omit [Fintype ι] in
theorem weighted_mark_sum {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q : Ω → ℝ} (hq : UnitLikelihood q)
    {F : ι → Ω → ℝ} {M : ℝ}
    (hf : ∀ i, Measurable (F i)) (hb : ∀ i w, |F i w| ≤ L)
    (J : Finset ι) (hM : ∀ w, (∑ i ∈ J, F i w^2) ≤ M) :
    (∑ i ∈ J, ∫ w, q w * F i w^2 ∂P) ≤ M * ∫ w, q w ∂P := by
  have hi (i) (_ : i ∈ J) : Integrable (fun w => q w * F i w^2) P :=
    likelihood_mul_integrable hq (bounded_square_integrable (hf i) (hb i))
  rw [← integral_finsetSum J hi,← integral_const_mul]
  refine integral_mono (integrable_finsetSum J hi)
    ((likelihood_integrable hq).const_mul _) fun w => ?_
  rw [← Finset.mul_sum,mul_comm M]
  exact mul_le_mul_of_nonneg_left (hM w) (hq.2 w).1

theorem driftPair_vector (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {F : ι → WhiteNoiseConfig (Pt 2) → ℝ} {M t : ℝ}
    (hf : ∀ i, Measurable (F i)) (hL : 0 ≤ L) (hb : ∀ i w, |F i w| ≤ L)
    (ht : 0 ≤ t) (J : Finset ι) (hM : ∀ w, (∑ i ∈ J, F i w^2) ≤ M)
    (K : ℕ) {I : ι → Finset ℕ}
    (hI : ∀ i ∈ J, I i ⊆ Finset.range K) :
    (∑ i ∈ J, ∑ k ∈ I i, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) q (F i) i|) ≤
      4 * (∑ k ∈ Finset.range K, (p*exposureVariance k) *
      meanDriftEnergy μ U C A (p*exposureVariance k) q J) + 4*(t^2*(M * ∫ w, q w ∂μ)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh (i : ι) (hi : i ∈ J) :
      (∑ k ∈ I i, 2*t*√(p*exposureVariance k) *
        |driftPair μ U C A (p*exposureVariance k) q (F i) i|) ≤
      4 * (∑ k ∈ Finset.range K, (p*exposureVariance k) *
        meanDriftEnergy μ U C A (p*exposureVariance k) q {i}) + 4*(t^2*(∫ w, q w * F i w^2 ∂μ)) := by
    refine le_trans ?_ (driftPair_hardy hμ hU C A hp hp' hq (hf i) hL (hb i) i ht K)
    exact Finset.sum_le_sum_of_subset_of_nonneg (hI i hi) (fun _ _ _ => by positivity)
  refine le_trans (Finset.sum_le_sum hh) ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum,Finset.sum_comm]
  apply add_le_add
  · apply mul_le_mul_of_nonneg_left _ (by norm_num)
    refine Finset.sum_le_sum fun k _ => ?_
    have hk : 0 < p*exposureVariance k := by unfold exposureVariance; positivity
    rw [← Finset.mul_sum,scalar_drift_sum hU C A hk (scaledVariance_bounds hp.le hp' k).2 hq]
  exact mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (weighted_mark_sum hq hf hb J hM) (sq_nonneg _)) (by norm_num)

theorem driftPair_bound (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {F : ι → WhiteNoiseConfig (Pt 2) → ℝ} {M t : ℝ}
    (hf : ∀ i, Measurable (F i)) (hL : 0 ≤ L) (hb : ∀ i w, |F i w| ≤ L)
    (ht : 0 ≤ t) (J : Finset ι) (hM : ∀ w, (∑ i ∈ J, F i w^2) ≤ M)
    (K : ℕ) {I : ι → Finset ℕ}
    (hI : ∀ i ∈ J, I i ⊆ Finset.range K) :
    (∑ i ∈ J, ∑ k ∈ I i, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) q (F i) i|) ≤
      16 * atomInformation μ q + 4*(t^2*(M * ∫ w, q w ∂μ)) := by
  refine le_trans (driftPair_vector hμ hU C A hp hp' hq hf hL hb ht J hM K hI) ?_
  apply add_le_add_left
  linarith only [sampled_drift_energy hμ hU C A hp hp' hq K (fun _ => J)]

end FPP3
