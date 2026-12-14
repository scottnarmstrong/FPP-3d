module

public import FPP3.Prism.RecordHardy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging a family of physical blocks with bounded overlap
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
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

noncomputable def overlapDegree {χ : Type*} (V : Finset χ) (J : χ → Finset ι) (i : ι) : ℝ := by
  classical
  exact ((V.filter (fun v => i ∈ J v)).card : ℝ)

theorem overlapDegree_sum {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D)
    {g : ι → ℝ} (hg : ∀ i, 0 ≤ g i) :
    (∑ v ∈ V, ∑ i ∈ J v, g i) ≤ D * ∑ i, g i := by
  classical
  have he (v) : (∑ i ∈ J v, g i) = ∑ i, if i ∈ J v then g i else 0 := by
    rw [← Finset.sum_filter]
    simp
  simp_rw [he]
  rw [Finset.sum_comm,Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (hJ i) (hg i)

theorem driftEnergy_family (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D) :
    (∑ v ∈ V, meanDriftEnergy μ U C A p q (J v)) ≤
      D * meanDriftEnergy μ U C A p q Finset.univ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh := overlapDegree_sum V J hJ (fun i => meanDriftEnergy_nonneg μ U C A p hq {i})
  simp_rw [scalar_drift_sum hU C A hp hp' hq] at hh
  exact hh

theorem recordDriftEnergy_family {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D) :
    (∑ v ∈ V, recordDriftEnergy μ S Y U C A p (J v)) ≤
      D * recordDriftEnergy μ S Y U C A p Finset.univ := by
  unfold recordDriftEnergy
  rw [Finset.sum_comm,Finset.mul_sum]
  exact Finset.sum_le_sum fun z _ => driftEnergy_family hμ hU C A hp hp'
    (recordLikelihood_unit (regionInfo_le S) z) V J hJ

theorem sampled_record_family {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D) (hD : 0 ≤ D) (K : ℕ) :
    (∑ v ∈ V, ∑ k ∈ Finset.range K, (p*exposureVariance k) *
      recordDriftEnergy μ S Y U C A (p*exposureVariance k) (J v)) ≤
      D * (4 * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (sampled_record_drift hμ hU C A hp hp' S hd K (fun _ => Finset.univ)) hD)
  rw [Finset.sum_comm,Finset.mul_sum]
  refine Finset.sum_le_sum fun k _ => ?_
  have hk : 0 < p*exposureVariance k := by unfold exposureVariance; positivity
  rw [← Finset.mul_sum,mul_left_comm D]
  exact mul_le_mul_of_nonneg_left
    (recordDriftEnergy_family hμ hU C A hk (scaledVariance_bounds hp.le hp' k).2 S Y V J hJ) hk.le

end FPP3
