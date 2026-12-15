module

public import FPP3.Prism.EntryDriftEnergy
public import FPP3.Prism.MeanLossPair
public import FPP3.Prism.ColumnProjectionBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A one-entry linear innovation bound for the actual recorded path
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


theorem column_linear_term (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hK : 20 ≤ scaleCount n)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4) (hx : x ∈ arrayEntries n J) :
    |meanLossPair (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) (columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x) τ| ≤
      2/τ^2 * linearCharge ((π/2)^2*(16*stripEnergy f a b c D 1)) (2*exposureVariance x.2.1)
        (prefixEnergy μ U l f σ u n Γ sel (entryPlane n x) 1 β 0 x.2.2 x.2.1)
        (freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) 2) := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  obtain ⟨_,hk,hj⟩ := mem_arrayEntries.mp hx
  have hr := (entryRadius_pos n x).le
  have hh : W ≤ 4*entryRadius n x :=
    (hsmall _ hk _ hj).trans (blockRadius_le n (youngLevel n) _ _)
  have hv := mul_nonneg (zero_le_one.trans hψ) hr
  have hv' := mul_le_mul_of_nonneg_right hβ hr
  have hR := mul_le_mul_of_nonneg_right hβ' hr
  have hp := exposureVariance_bounds x.2.1
  have hp' := entryVariance_half hK hx
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  have ho := cellFamily_orthogonal hU
  have hu := selected_profile_linear hμ hf hσ ha hb ho (cellFamily_support_one hU hl)
    (fun z => (hD z).1) hc hW hQ hδ hδ' hp.1 hh hv hv' hR hp' hτ hy u (entryPlane n x)
  refine hu.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  exact linearCharge_mono (by positivity) (bridgeScale_sq hp.1.le hp')
    (entryDriftEnergy_le (x := x) (Γ := Γ) (sel := sel) (u := u) (f := f) (σ := σ) hμ ho hψ)
    le_rfl

end FPP3
