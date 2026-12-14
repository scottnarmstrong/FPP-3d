module

public import FPP3.Prism.OverlapDegree
public import FPP3.Prism.RecordVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Hardy bound for an overlapping family of physical blocks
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

theorem physical_hardy_charge {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D) (hD : 0 ≤ D)
    {F : χ → β → ι → WhiteNoiseConfig (Pt 2) → ℝ} {M : χ → ℝ} {t : ℝ}
    (hf : ∀ v z i, Measurable (F v z i)) (hL : 0 ≤ L) (hb : ∀ v z i w, |F v z i w| ≤ L)
    (ht : 0 ≤ t) (hM : ∀ v z w, (∑ i ∈ J v, F v z i w^2) ≤ M v)
    (K : ℕ) {I : χ → ι → Finset ℕ}
    (hI : ∀ v i, i ∈ J v → I v i ⊆ Finset.range K) :
    (∑ v ∈ V, ∑ z, ∑ i ∈ J v, ∑ k ∈ I v i, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) (recordLikelihood μ (regionInfo S) Y z)
        (F v z i) i|) ≤
      16 * D * recordInformation μ (symbolMass μ (regionInfo S) Y univ) + 4*(t^2*∑ v ∈ V, M v) := by
  refine le_trans (Finset.sum_le_sum (s := V) fun v _ =>
    recordDriftPair_vector hμ hU C A hp hp' S hd (hf v) hL (hb v) ht (J v) (hM v) K (hI v)) ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,← Finset.mul_sum]
  apply add_le_add_left
  linarith only [sampled_record_family hμ hU C A hp hp' S hd V J hJ hD K]

theorem hardy_balance {x a m : ℝ} (hm : 0 ≤ m)
    (h : ∀ t : ℝ, 0 ≤ t → 2*t*x ≤ 16*a+4*(t^2*m)) :
    x ≤ 8*√(a*m) := by
  by_cases hx : x ≤ 0
  · exact hx.trans (by positivity)
  have hx' := lt_of_not_ge hx
  have ha : 0 ≤ a := by linarith only [h 0 le_rfl]
  rcases hm.eq_or_lt with he|hm'
  · subst m
    have hh := h ((16*a+1)/(2*x)) (by positivity)
    field_simp at hh
    linarith only [hh,sq_pos_of_pos hx']
  have hh := h (x/(4*m)) (by positivity)
  field_simp at hh
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,sq_sqrt (mul_nonneg ha hm)]
  linarith only [hh]

theorem physical_hardy {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    {χ : Type*} (V : Finset χ) (J : χ → Finset ι) {D : ℝ}
    (hJ : ∀ i, overlapDegree V J i ≤ D) (hD : 0 ≤ D)
    {F : χ → β → ι → WhiteNoiseConfig (Pt 2) → ℝ} {M : χ → ℝ}
    (hf : ∀ v z i, Measurable (F v z i)) (hL : 0 ≤ L) (hb : ∀ v z i w, |F v z i w| ≤ L)
    (hM : ∀ v z w, (∑ i ∈ J v, F v z i w^2) ≤ M v)
    (K : ℕ) {I : χ → ι → Finset ℕ}
    (hI : ∀ v i, i ∈ J v → I v i ⊆ Finset.range K)
    (hM' : 0 ≤ ∑ v ∈ V, M v) :
    (∑ v ∈ V, ∑ z, ∑ i ∈ J v, ∑ k ∈ I v i, √(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) (recordLikelihood μ (regionInfo S) Y z)
        (F v z i) i|) ≤
      8 * √(D * recordInformation μ (symbolMass μ (regionInfo S) Y univ) * ∑ v ∈ V, M v) := by
  refine hardy_balance hM' fun t ht => ?_
  have hh := physical_hardy_charge hμ hU C A hp hp' S hd V J hJ hD hf hL hb ht hM K hI
  simpa only [Finset.mul_sum,mul_assoc] using hh

end FPP3
