module

public import FPP3.Prism.ColumnProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The selected linear coefficient is measurable and bounded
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

theorem measurable_columnIncrement (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    Measurable (Function.uncurry (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x)) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact measurable_selectedProfile (S := planePast 1 (1*entryPlane n x+12)) hy
    (regional_profileIncrement hf hσ ha hb (cellFamily_support_one hU hl)
      (exposureVariance x.2.1) (ψ*entryRadius n x) (β*entryRadius n x) (entryRadius n x)
      Q δ W c u (entryPlane n x)) U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1)

theorem measurable_columnCoefficient (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    Measurable (columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x) :=
  measurable_blockCoefficient (measurable_columnIncrement (Q := Q) (δ := δ) (W := W) (c := c) (u := u) (n := n) (Γ := Γ)
    (ψ := ψ) (β := β) (x := x) hU hl hf hσ ha hb hsel) _

theorem measurable_columnLinear (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    Measurable (Function.uncurry (columnLinear U l f σ Q δ W c u n Γ sel ψ β x)) :=
  measurable_blockLinear (measurable_columnIncrement (Q := Q) (δ := δ) (W := W) (c := c) (u := u) (n := n) (Γ := Γ)
    (ψ := ψ) (β := β) (x := x) hU hl hf hσ ha hb hsel) _

theorem measurable_columnEnergy (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    Measurable (columnEnergy U l f σ Q δ W c u n Γ sel ψ β x) :=
  measurable_blockEnergy (measurable_columnIncrement (Q := Q) (δ := δ) (W := W) (c := c) (u := u) (n := n) (Γ := Γ)
    (ψ := ψ) (β := β) (x := x) hU hl hf hσ ha hb hsel) _

theorem columnIncrement_lip (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    EuclideanLipSq (16*stripEnergy f a b c D 1) (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x z) := by
  obtain ⟨_,hk',hj⟩ := mem_arrayEntries.mp hx
  have hr := (entryRadius_pos n x).le
  exact profileIncrement_lip (t := entryPlane n x) hf hσ ha hb
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) (fun z => (hD z).1)
    hc hW hQ hδ hδ' (exposureVariance_bounds x.2.1).1
    ((hsmall _ hk' _ hj).trans (blockRadius_le n (youngLevel n) _ _))
    (mul_nonneg (zero_le_one.trans hψ) hr)
    (mul_le_mul_of_nonneg_right hβ hr) (mul_le_mul_of_nonneg_right hβ' hr) u _ _

theorem columnEnergy_bound (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    columnEnergy U l f σ Q δ W c u n Γ sel ψ β x z ≤ ((π/2)^2*(16*stripEnergy f a b c D 1)) := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact blockEnergy_le (by positivity) (columnIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx z) _

theorem columnLinear_orthogonal (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    (∫ y, columnLinear U l f σ Q δ W c u n Γ sel ψ β x z y * columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z y ∂normalVector (BoxGrid M)) = 0 := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact blockRemainder_orthogonal
    (euclideanLipSq_memLp (by positivity) (columnIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx z)) _

end FPP3
