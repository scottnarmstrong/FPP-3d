module

public import FPP3.Prism.EntryCosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Lipschitz bounds for the cosine remainder on every window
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
variable {d' : CrossingRecord (recordExtent n) (recordExtent n)} {w : WhiteNoiseConfig (Pt 2)}


theorem entryStrip_subset (hψ : 1 ≤ ψ) (hβ' : β ≤ 4) (m : ℕ) :
    (↑(entryStrip (M := M) l n ψ β x) : Set (BoxGrid M)) ⊆ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m := by
  intro i hi
  obtain ⟨hl,hu⟩ := mem_ageStrip.mp hi
  have hr := (entryRadius_pos n x).le
  have hh : ageBottom n (0+m) (entryRadius n x) ≤ entryRadius n x := by
    unfold ageBottom
    split
    · exact div_le_self hr (one_le_pow₀ (by norm_num))
    · linarith only [hr]
  exact mem_ageStrip.mpr ⟨hh.trans ((le_mul_of_one_le_left hr hψ).trans hl),
    hu.trans_le (mul_le_mul_of_nonneg_right hβ' hr)⟩

theorem entryLinear_depends (hψ : 1 ≤ ψ) (hβ' : β ≤ 4) (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (m : ℕ) :
    DependsOn (entryLinear U l f σ Q δ W c u n ψ β x d' w) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) :=
  blockLinear_depends (J := entryStrip (M := M) l n ψ β x)
    (fun _ hi => entryStrip_subset hψ hβ' m hi) _

theorem entryIncrement_lip (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (16*stripEnergy f a b c D 1) (entryIncrement U l f σ Q δ W c u n ψ β x d' w) := by
  obtain ⟨_,hk',hj⟩ := mem_arrayEntries.mp hx
  have hr := (entryRadius_pos n x).le
  exact profileIncrement_lip (t := entryPlane n x) hf hσ ha hb
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) (fun z => (hD z).1)
    hc hW hQ hδ hδ' (exposureVariance_bounds x.2.1).1
    ((hsmall _ hk' _ hj).trans (blockRadius_le n (youngLevel n) _ _))
    (mul_nonneg (zero_le_one.trans hψ) hr)
    (mul_le_mul_of_nonneg_right hβ hr) (mul_le_mul_of_nonneg_right hβ' hr) u d' w

theorem entryLinear_nested (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    NestedLip ((π/2)^2*(16*stripEnergy f a b c D 1)) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x)
      (entryLinear U l f σ Q δ W c u n ψ β x d' w) := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  refine ⟨blockLinear_lip (by positivity) (entryIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d' w)
    (entryStrip (M := M) l n ψ β x),fun m => ?_⟩
  exact unobservedLipSq_mono (unobservedLipSq_zero
    (entryLinear_depends (ψ := ψ) (β := β) (x := x) (l := l) (f := f) (σ := σ) (U := U)
      (Q := Q) (δ := δ) (W := W) (c := c) (u := u) hψ hβ' d' w m))
    (mul_nonneg (by positivity) (exposureVariance_bounds m).1.le) Set.Subset.rfl

theorem entryRemainder_nested (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    NestedLip (remainderCost (stripEnergy f a b c D 1)) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x)
      (entryRemainder U l f σ Q δ W c u n ψ β x d' w) := by
  obtain ⟨_,hk',hj⟩ := mem_arrayEntries.mp hx
  have hr := (entryRadius_pos n x).le
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  refine ⟨blockRemainder_lip (by positivity) (entryIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d' w)
    (entryStrip (M := M) l n ψ β x),fun m => ?_⟩
  unfold entrySchedule windowSchedule
  rw [zero_add]
  exact profileRemainder_age (t := entryPlane n x) hf hσ ha hb
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) (fun z => (hD z).1)
    hc hW hQ hδ hδ' (exposureVariance_bounds x.2.1).1
    (hsmall _ hk' _ hj) (mul_nonneg (zero_le_one.trans hψ) hr)
    (mul_le_mul_of_nonneg_right hβ hr) (mul_le_mul_of_nonneg_right hβ' hr) m u d' w

theorem entryCosineDifference_nested (ht : 0 < τ) (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    NestedLip (8*τ^2*(4*((π/2)^2*(16*stripEnergy f a b c D 1))+remainderCost (stripEnergy f a b c D 1)))
      (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x) (entryCosineDifference U l f σ Q δ W c u n ψ β τ x d' w) :=
  cosineDifference_nested ht (entryLinear_nested hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d' w)
    (entryRemainder_nested hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d' w)

end FPP3
