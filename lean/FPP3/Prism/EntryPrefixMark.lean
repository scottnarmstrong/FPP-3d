module

public import FPP3.Prism.EarlierVariation
public import FPP3.Prism.ProjectedVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Projecting a prefix gradient onto a price increment strip
-/

@[expose] public section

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

noncomputable def entryPrefixMark (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (ψ β : ℝ) (x : ℕ × ℕ × ℕ)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) : BoxGrid M → ℝ :=
  maskedSlope (entryStrip (M := M) l n ψ β x)
    (recordBridgeMark μ (planePast 1 (1*entryPlane n x+12)) (recordAt f σ n u Γ sel (entryPlane n x)) d'
      U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) (scaledPrefix f σ U Γ sel G (entryPlane n x) (entryRadius n x)) w)

theorem entryStrip_drift (hψ : 1 ≤ ψ) :
    (entryStrip (M := M) l n ψ β x) ⊆ driftStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) n (β*entryRadius n x) (entryRadius n x) 0 := by
  intro i hi
  obtain ⟨hl,hu⟩ := mem_ageStrip.mp hi
  have hr := (entryRadius_pos n x).le
  have hh : ageBottom n 0 (entryRadius n x) ≤ entryRadius n x := by
    unfold ageBottom
    split
    · simp
    · linarith only [hr]
  exact mem_ageStrip.mpr ⟨hh.trans ((le_mul_of_one_le_left hr hψ).trans hl),
    by simpa only [driftTop,ite_true] using hu⟩

theorem entryStrip_depth (hβ' : β ≤ 4) {i : BoxGrid M}
    (hi : i ∈ (entryStrip (M := M) l n ψ β x)) :
    entryPlane n x - 4*entryRadius n x ≤ Pt.lon (boxPoint l i) := by
  have hh := (mem_ageStrip.mp hi).2.trans_le (mul_le_mul_of_nonneg_right hβ' (entryRadius_pos n x).le)
  linarith only [hh]

theorem regional_entryPrefixMark (hU : CellFamily l H I U) (hl : l ≤ 1)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) :
    Measurable[crossingInfo 1 (entryPlane n x) 12] (entryPrefixMark μ U l f σ u n Γ sel G ψ β x d') :=
  @measurable_maskedSlope _ _ (crossingInfo 1 (entryPlane n x) 12) _ _ (regional_recordBridgeMark
    (cut_observed (cellFamily_support_one hU hl) (le_refl (entryPlane n x+10)) (exposureVariance x.2.1)))

theorem entryPrefixMark_support (hψ : 1 ≤ ψ) (hβ' : β ≤ 4)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (m : ℕ)
    (i : BoxGrid M) (hi : i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) :
    entryPrefixMark μ U l f σ u n Γ sel G ψ β x d' w i = 0 :=
  maskedSlope_out (fun he => hi (entryStrip_subset hψ hβ' m he)) _

theorem entryPrefixMark_sq (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : entryPlane n x ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hw : W ≤ entryRadius n x) (hβ' : β ≤ 4)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i, entryPrefixMark μ U l f σ u n Γ sel G ψ β x d' w i^2) ≤ 4*stripEnergy f a b c D 1 := by
  unfold entryPrefixMark
  rw [maskedSlope_sq]
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact recordBridgeMark_block (by positivity)
    (scaledPrefix_block hU hl hf hσ hD ha hb hc hW hε hε' ht hg hw
      (fun _ hi => entryStrip_depth hβ' hi)) w

end FPP3
