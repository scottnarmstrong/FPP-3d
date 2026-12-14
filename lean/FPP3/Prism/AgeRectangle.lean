module

public import FPP3.Prism.InformationRectangle
public import FPP3.Prism.AgeColor
public import FPP3.Prism.RowAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial and temporal entropy costs at the manuscript scales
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

theorem recordBlockInformation_mono {β : Type*} [Fintype β]
    [IsProbabilityMeasure μ] (S : Set (Pt 2)) (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ)
    {R T : Set ι} (h : R ⊆ T) :
    recordBlockInformation μ S Y U C A p s R ≤
      recordBlockInformation μ S Y U C A p s T := by
  refine Finset.sum_le_sum fun z _ => ?_
  have hq := recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) z
  exact integral_mono (integrable_blockInformation U C A p s hq R)
    (integrable_blockInformation U C A p s hq T)
    (fun w => spliceInformation_mono
      (terminalLikelihood_unit U C A _ (bridgeLikelihood_unit U C A s hq) w) h)

theorem age_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {n : ℝ} (t : ℝ) (m : ℕ) {J : ℕ} (hJ : J ≤ scaleCount n)
    (hK : 20 ≤ scaleCount n) {d : ℕ} (ht : 0 < d) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      recordBlockInformation μ S Y U C A (p*exposureVariance k) (p*exposureVariance (k+d)) (ageWindow C t n m j k)) ≤
      (16 * ((m:ℝ)+1)) * (d * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (exposureLevels_range hK)
    (fun _ _ _ => Finset.sum_nonneg fun _ _ =>
      recordBlockInformation_nonneg _ _ _ _ _ _ _ _ _)) ?_
  have hh := record_rectangle hμ hU C A hp hp' S hd (scaleCount n) ht
    (fun _ => Finset.range (J+1)) (fun k j => ageWindow C t n m j k)
    (D := 16*(m+1)) (fun _ => ageColor n m)
    (fun _ _ j hj => ageColor_bound n m ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans hJ))
    (fun k _ _ _ _ _ => ageWindow_disjoint C t k)
  push_cast at hh
  exact hh

theorem restricted_age_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {n : ℝ} (t : ℝ) (m : ℕ) {J : ℕ} (hJ : J ≤ scaleCount n)
    (hK : 20 ≤ scaleCount n) {d : ℕ} (ht : 0 < d)
    {R : ℕ → ℕ → Set ι}
    (hR : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), R j k ⊆ ageWindow C t n m j k) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      recordBlockInformation μ S Y U C A (p*exposureVariance k) (p*exposureVariance (k+d)) (R j k)) ≤
      (16 * ((m:ℝ)+1)) * (d * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine le_trans ?_ (age_rectangle hμ hU C A hp hp' S hd t m hJ hK ht)
  exact Finset.sum_le_sum fun k hk => Finset.sum_le_sum fun j hj =>
    recordBlockInformation_mono S Y U C A _ _ (hR k hk j hj)

end FPP3
