module

public import FPP3.Prism.RecordTestSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Entropy transfer with a decaying amplitude
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
variable {X : Finset (ℕ × ℕ × ℕ)} {F : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ}


theorem recordGap_sum_decay (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hF : ∀ x ∈ X, ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (F x d)))
    (hL : 0 ≤ L) (hLip : ∀ x ∈ X, ∀ d w, NestedLip (ρ^2*L) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x) (F x d w))
    (hB : ∀ x ∈ X, ∀ d w y, |F x d w y| ≤ B)
    (hE : (∑ x ∈ X, freshPower (μ.prod (normalVector (BoxGrid M))) (recordProfile U l f σ u n Γ sel F x) 2) ≤ arrayVolume n * (ρ^2*E))
    (hv : ∀ m, (∑ x ∈ X, meanProjectionTail (μ.prod (normalVector (BoxGrid M)))
      (recordProfile U l f σ u n Γ sel F x) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m)
      (exposureVariance (m+1))) ≤ arrayVolume n * (ρ^2*E) * ((15/16:ℝ)^m)^2)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * (44800000*Z))
    (hρ : 0 < ρ) (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*L)) ≤ 1 / 12) :
    (∑ x ∈ X, |recordGap μ U l f σ u n Γ sel F x|) ≤
      arrayVolume n * ((44800000+34*E)*√Z) * ρ := by
  have ht : 0 < √Z / ρ := by positivity
  have ht' : (π/2)^2 * ((√Z/ρ)^2 * (24*(ρ^2*L))) ≤ 1 / 12 := by
    rw [div_pow (√Z),sq_sqrt hZ.le]
    refine le_trans (le_of_eq ?_) hs
    field_simp
  have hh := recordGap_sum hμ hU hl hf hσ ha hb hsel hF (by positivity) hLip hB hE hv hi ht ht'
  refine hh.trans_eq ?_
  have hz : 0 < √Z := by positivity
  have hu : Z/√Z = √Z := by
    rw [div_eq_iff hz.ne',mul_self_sqrt hZ.le]
  rw [div_div_eq_mul_div,show arrayVolume n * (44800000*Z) * ρ / √Z =
    arrayVolume n * (44800000*(Z/√Z)) * ρ by ring,hu]
  field_simp

theorem recordGap_column_decay (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hF : ∀ x ∈ arrayEntries n J, ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (F x d)))
    (hL : 0 ≤ L) (hLip : ∀ x ∈ arrayEntries n J, ∀ d w, NestedLip L (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x) (F x d w))
    (hB : ∀ x ∈ arrayEntries n J, ∀ d w y, |F x d w y| ≤ B)
    (hE : (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (recordProfile U l f σ u n Γ sel F x) 2) ≤ arrayVolume n * E)
    (hv : ∀ m, (∑ x ∈ arrayEntries n J, meanProjectionTail (μ.prod (normalVector (BoxGrid M)))
      (recordProfile U l f σ u n Γ sel F x) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m)
      (exposureVariance (m+1))) ≤ arrayVolume n * E * ((15/16:ℝ)^m)^2)
(hJ : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z))
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*L)) ≤ 1 / 12) :
    (∑ x ∈ arrayEntries n J, |recordGap μ U l f σ u n Γ sel F x|) ≤
      arrayVolume n * ((44800000+34*E)*√Z) := by
  have hi := prefix_information_rate hμ hU hf hσ ha hb hsel hJ hK hZ.le hinfo
  have hh := recordGap_sum_decay (E := E) hμ hU hl hf hσ ha hb hsel hF hL
    (ρ := 1) (by simpa only [one_pow,one_mul] using hLip) hB
    (by simpa only [one_pow,one_mul] using hE) (by simpa only [one_pow,one_mul] using hv)
    hi zero_lt_one hZ hs
  rwa [mul_one] at hh

end FPP3
