module

public import FPP3.Prism.WeightedArray
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial exposure cost across the entire observation array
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

theorem weighted_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {n : ℝ} (t : ℝ) (m : ℕ) {J : ℕ} (hJ : J ≤ scaleCount n)
    (hK : 20 ≤ scaleCount n) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), ∑ z,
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
    have hu := age_rectangle hμ hU C A hp hp' S hd t (m+l) hJ hK
      (show 0 < m+l+1 by omega)
    refine hu.trans_eq ?_
    push_cast
    ring
  exact le_of_eq (by ring)

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b u B : ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}

theorem weighted_trip_rectangle (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (hp : 0 < p) (hp' : p ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (m : ℕ) {J : ℕ} (hj : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), ∑ z,
      ∫ w, weightedExposure (windowInformation U C (planeStart n+i+10) p
        (recordLikelihood μ (crossingInfo 1 (planeStart n+i) 12)
          (tripCode f σ n u Γ sel i) z)
        (planeStart n+i) n j k m w) ∂μ) ≤
      2240000 * ((m:ℝ)+1)^2 * ((planeIndices n).card * (12 + 1600 * log B)) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hJ (by positivity))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  exact weighted_rectangle hμ hU C (planeStart n+i+10) hp hp'
    (planePast 1 (1 * (planeStart n+i) + 12))
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _) (planeStart n+i) m hj hK

end FPP3
