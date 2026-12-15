module

public import FPP3.Prism.ArrayEntries
public import FPP3.Prism.HeatWindowDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Four consequences of the heat moment estimate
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

def ColumnHeat {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    (P : Measure Ω) (C : ι → Pt 2) (n : ℝ) (J : ℕ) (R : ℝ)
    (Y : ℕ × ℕ × ℕ → Ω → (ι → ℝ) → ℝ) : Prop :=
  (∀ d : ℕ, 0 < d → (∑ x ∈ arrayEntries n J, meanHeatMoment P (Y x) Finset.univ d) ≤
      (1073741824 * (arrayVolume n * R)) * (16/11:ℝ)^d) ∧
  (∀ d : ℕ, (∑ x ∈ arrayEntries n J, meanHeatTail P (Y x) d) ≤
      3*((π/2)^2*(1073741824 * (arrayVolume n * R)))*(8/11:ℝ)^d) ∧
  ((∑ x ∈ arrayEntries n J, ∫ w, variance (Y x w) (normalVector ι) ∂P) ≤
      3*((π/2)^2*(1073741824 * (arrayVolume n * R)))) ∧
  (∀ d : ℕ, (∑ x ∈ arrayEntries n J, meanProjectionTail P (Y x)
        (ageWindow C (entryPlane n x) n d x.2.2 x.2.1) (exposureVariance (d+1))) ≤
      5*((π/2)^2*(1073741824 * (arrayVolume n * R)))*((15/16:ℝ)^d)^2)

theorem columnRemainder_heat (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hsel : Measurable sel) (hR : 0 ≤ R)
    (hu : ∀ d, 0 < d → ∀ m ≤ youngLevel n,
      (∑ x ∈ arrayEntries n J, meanHeatMoment (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x)
        (driftStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) n (β*entryRadius n x) (entryRadius n x) m) d) ≤ arrayVolume n * R * (((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d))) :
    ColumnHeat (μ.prod (normalVector (BoxGrid M))) (boxPoint l) n J R (columnRemainder U l f σ Q δ W c u n Γ sel ψ β) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Y := columnRemainder U l f σ Q δ W c u n Γ sel ψ β
  have hm (x) (_ : x ∈ arrayEntries n J) : Measurable (Function.uncurry (Y x)) :=
    measurable_tripRemainder hU hl hf hσ.continuous ha hb hsel
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hL := remainderCost_nonneg he
  have hx (x) (hx : x ∈ arrayEntries n J) (w) : EuclideanLipSq (remainderCost (stripEnergy f a b c D 1)) (Y x w) :=
    columnRemainder_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx w
  have hd (x) (_ : x ∈ arrayEntries n J) (w) : DependsOn (Y x w)
      (↑(ageStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) (-10) (β*entryRadius n x)) : Set (BoxGrid M)) :=
    tripRemainder_depends hψ hβ w
  have hr (x) (_ : x ∈ arrayEntries n J) := (entryRadius_pos n x).le
  have hy (x) (h : x ∈ arrayEntries n J) := le_mul_of_one_le_left (hr x h) (hψ.trans hβ)
  have hy' (x) (h : x ∈ arrayEntries n J) := mul_le_mul_of_nonneg_right hβ' (hr x h)
  have hM := mul_nonneg (arrayVolume_nonneg n) hR
  refine ⟨heatMoment_total hm hL hx hd hr hy hM hu,heatWindow_uniform hm hL hx hd hr hy hM hu,
    heatWindow_variance hm hL hx hd hr hy hM hu,fun d => ?_⟩
  exact heatWindow_spatial (B := fun x => (ageWindow (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) n d x.2.2 x.2.1)) hm hL hx hd hr hy hM hu hy' d
    (fun _ _ _ h => h)

end FPP3
