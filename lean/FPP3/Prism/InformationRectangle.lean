module

public import FPP3.Prism.BlockInformation
public import FPP3.Prism.RecordDrift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A time by space information bound for selected records
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

theorem likelihood_rectangle (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (K : ℕ) {d : ℕ} (ht : 0 < d)
    {χ : Type*} (V : ℕ → Finset χ) (J : ℕ → χ → Set ι)
    {D : ℕ} (g : ℕ → χ → ℕ) (hg : ∀ k ∈ Finset.range K, ∀ v ∈ V k, g k v < D)
    (hj : ∀ k ∈ Finset.range K, ∀ v ∈ V k, ∀ w ∈ V k,
      g k v = g k w → v ≠ w → Disjoint (J k v) (J k w)) :
    (∑ k ∈ Finset.range K, ∑ v ∈ V k,
      meanBlockInformation μ U C A (p*exposureVariance k) (p*exposureVariance (k+d)) q (J k v)) ≤
      D * (d * atomInformation μ q) := by
  let H := fun k => bridgeInformation μ U C A (p*exposureVariance k) q
  have hh (k : ℕ) : 0 ≤ H k ∧ H k ≤ atomInformation μ q := by
    obtain ⟨hl,hu⟩ := scaledVariance_bounds hp.le hp' k
    exact bridgeInformation_bounds hμ hU C A hl hu hq
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (exposure_band_sum H hh K d) (by positivity))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun k hk => ?_
  obtain ⟨h0,h1,h2,h3,h4⟩ := scaledVariance_band hp hp' k ht
  exact meanBlockInformation_colored hμ hU C A h0 h1 h2 h3 h4 hq (V k) (J k) (g k)
    (hg k hk) (hj k hk)

noncomputable def recordBlockInformation {β : Type*} [Fintype β]
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (T : Set ι) : ℝ :=
  ∑ z, meanBlockInformation μ U C A p s (recordLikelihood μ (regionInfo S) Y z) T

theorem recordBlockInformation_nonneg {β : Type*} [Fintype β]
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (T : Set ι) :
    0 ≤ recordBlockInformation μ S Y U C A p s T :=
  Finset.sum_nonneg fun z _ => integral_nonneg
    (blockInformation_nonneg U C A p s (recordLikelihood_unit (regionInfo_le S) z) T)

theorem record_rectangle {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    (K : ℕ) {d : ℕ} (ht : 0 < d)
    {χ : Type*} (V : ℕ → Finset χ) (J : ℕ → χ → Set ι)
    {D : ℕ} (g : ℕ → χ → ℕ) (hg : ∀ k ∈ Finset.range K, ∀ v ∈ V k, g k v < D)
    (hj : ∀ k ∈ Finset.range K, ∀ v ∈ V k, ∀ w ∈ V k,
      g k v = g k w → v ≠ w → Disjoint (J k v) (J k w)) :
    (∑ k ∈ Finset.range K, ∑ v ∈ V k,
      recordBlockInformation μ S Y U C A (p*exposureVariance k) (p*exposureVariance (k+d)) (J k v)) ≤
      D * (d * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := regionInfo_le S
  unfold recordBlockInformation
  rw [← recordLikelihood_information hm hd,Finset.mul_sum,Finset.mul_sum]
  have he (k : ℕ) :
      (∑ v ∈ V k, ∑ z, meanBlockInformation μ U C A (p*exposureVariance k) (p*exposureVariance (k+d))
        (recordLikelihood μ (regionInfo S) Y z) (J k v)) =
      ∑ z, ∑ v ∈ V k, meanBlockInformation μ U C A (p*exposureVariance k) (p*exposureVariance (k+d))
        (recordLikelihood μ (regionInfo S) Y z) (J k v) := Finset.sum_comm
  simp_rw [he]
  rw [Finset.sum_comm]
  exact Finset.sum_le_sum fun z _ => likelihood_rectangle hμ hU C A hp hp'
    (recordLikelihood_unit hm z) K ht V J g hg hj

end FPP3
