module

public import FPP3.Prism.ColumnTestEntry
public import FPP3.Prism.TripHeatCharges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Total nonlinear test discrepancy and the information per scale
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


theorem recordGap_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hF : ∀ x ∈ X, ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (F x d)))
    (hL : 0 ≤ L) (hLip : ∀ x ∈ X, ∀ d w, NestedLip L (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x) (F x d w))
    (hB : ∀ x ∈ X, ∀ d w y, |F x d w y| ≤ B)
    (hE : (∑ x ∈ X, freshPower (μ.prod (normalVector (BoxGrid M))) (recordProfile U l f σ u n Γ sel F x) 2) ≤ E)
    (hv : ∀ m, (∑ x ∈ X, meanProjectionTail (μ.prod (normalVector (BoxGrid M)))
      (recordProfile U l f σ u n Γ sel F x) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m)
      (exposureVariance (m+1))) ≤ E * ((15/16:ℝ)^m)^2)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ Z)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    (∑ x ∈ X, |recordGap μ U l f σ u n Γ sel F x|) ≤ Z / θ + 34*θ*E := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hm (x) (hx : x ∈ X) :
      Measurable (Function.uncurry (recordProfile U l f σ u n Γ sel F x)) := by
    have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = d} :=
      recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
    exact measurable_selectedProfile (S := planePast 1 (1*entryPlane n x+12)) hy
      (hF x hx) U (boxPoint l) _ _
  have ht := testEnergy_sum (P := μ.prod (normalVector (BoxGrid M))) (H := recordProfile U l f σ u n Γ sel F)
    (J := entrySchedule (boxPoint l : BoxGrid M → Pt 2) n) (M := B) hm hL
    (fun x hx z => hLip x hx (recordAt f σ n u Γ sel (entryPlane n x) z.1)
      (bridgeNoise U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) z.1 z.2))
    (fun x hx z => hB x hx (recordAt f σ n u Γ sel (entryPlane n x) z.1)
      (bridgeNoise U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) z.1 z.2)) hE hv
  have hh := Finset.sum_le_sum (s := X) fun x hx =>
    recordGap_le (x := x) (F := F) (Γ := Γ) (u := u) hμ hU hl hf hσ ha hb hsel
      (hF x hx) hL (hLip x hx) (hB x hx) hθ hs
  rw [Finset.sum_add_distrib,← Finset.sum_div,← Finset.mul_sum] at hh
  exact hh.trans (add_le_add (div_le_div_of_nonneg_right hi hθ.le)
    ((mul_le_mul_of_nonneg_left ht (by positivity)).trans_eq (by ring)))

theorem prefix_information_rate (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hJ : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hZ : 0 ≤ Z)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z)) :
    (∑ x ∈ arrayEntries n J, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤
      arrayVolume n * (44800000*Z) := by
  rw [sum_arrayEntries]
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i _ =>
    prefixInformation_sum (t := (planeStart n+i)) (Γ := Γ) (u := u) hμ hU hf hσ ha hb hsel
      zero_lt_one le_rfl hJ hK 0
  rw [← Finset.mul_sum] at hh
  have he := (heatBudget_scales hK hJ).2.1
  have hi := hinfo.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he hZ)
    (Nat.cast_nonneg (α := ℝ) (planeIndices n).card))
  refine hh.trans ((mul_le_mul_of_nonneg_left hi (by positivity)).trans_eq ?_)
  unfold arrayVolume
  simp only [Nat.cast_zero]
  ring

end FPP3
