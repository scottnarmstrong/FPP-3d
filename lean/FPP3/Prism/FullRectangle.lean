module

public import FPP3.Prism.WeightedArray
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information in a complete dyadic rectangle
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
variable {t n : ℝ} {m j k : ℕ}

theorem full_age_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {n : ℝ} (t : ℝ) (m : ℕ) {J : ℕ} (hJ : J ≤ scaleCount n)
    {d : ℕ} (ht : 0 < d) :
    (∑ k ∈ Finset.range (scaleCount n), ∑ j ∈ Finset.range (J+1),
      recordBlockInformation μ S Y U C A (p*exposureVariance k) (p*exposureVariance (k+d)) (ageWindow C t n m j k)) ≤
      (16 * ((m:ℝ)+1)) * (d * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  have hh := record_rectangle hμ hU C A hp hp' S hd (scaleCount n) ht
    (fun _ => Finset.range (J+1)) (fun k j => ageWindow C t n m j k)
    (D := 16*(m+1)) (fun _ => ageColor n m)
    (fun _ _ j hj => ageColor_bound n m ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans hJ))
    (fun k _ _ _ _ _ => ageWindow_disjoint C t k)
  push_cast at hh
  exact hh

theorem full_weighted_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {n : ℝ} (t : ℝ) (m : ℕ) {J : ℕ} (hJ : J ≤ scaleCount n) :
    (∑ k ∈ Finset.range (scaleCount n), ∑ j ∈ Finset.range (J+1), ∑ z,
      ∫ w, weightedExposure (windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w) ∂μ) ≤
      2240000 * ((m:ℝ)+1)^2 * recordInformation μ (symbolMass μ (regionInfo S) Y univ) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let D := fun k j => recordWindowInformation μ S Y U C A p t n j k m
  have hh (k j l) : 0 ≤ D k j l ∧ D k j l ≤ (Fintype.card β : ℝ) :=
    recordWindowInformation_bounds S Y U C A p t n j k m l
  have he (k j : ℕ) :
      (∑ z, ∫ w, weightedExposure (windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w) ∂μ) = weightedExposure (D k j) :=
    recordWindowInformation_integral S Y U C A p t n j k m
  have hi : 0 ≤ recordInformation μ (symbolMass μ (regionInfo S) Y univ) := by
    rw [← recordLikelihood_information (regionInfo_le S) hd]
    exact Finset.sum_nonneg fun z _ =>
      atomInformation_nonneg (recordLikelihood_unit (regionInfo_le S) z)
  simp_rw [he]
  rw [weightedExposure_double_sum _ _ (fun k _ j _ => hh k j)]
  refine le_trans (weightedExposure_polynomial (m := m)
    (M := 16 * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) (by positivity)
    (fun l => Finset.sum_nonneg fun k _ => Finset.sum_nonneg fun j _ => (hh k j l).1) ?_) ?_
  · intro l
    have hu := full_age_rectangle hμ hU C A hp hp' S hd t (m+l) hJ
      (show 0 < m+l+1 by omega)
    refine hu.trans_eq ?_
    push_cast
    ring
  exact le_of_eq (by ring)

end FPP3
