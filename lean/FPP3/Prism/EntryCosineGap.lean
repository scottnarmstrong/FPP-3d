module

public import FPP3.Prism.SelectedCosineSplit
public import FPP3.Prism.SubpowerLeadingCosine
public import FPP3.Prism.SubpowerCosineDifference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splitting the cosine of the entire price increment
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

noncomputable def entryCosineGap (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β τ : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  recordGap μ U l f σ u n Γ sel
    (fun x d w y => cosineTest τ (entryIncrement U l f σ Q δ W c u n ψ β x d w y)) x

theorem measurable_entryIncrement (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) :
    Measurable (Function.uncurry (entryIncrement U l f σ Q δ W c u n ψ β x d')) :=
  measurable_product_extension (crossingInfo_le 1 (entryPlane n x) 12)
    (regional_profileIncrement hf hσ ha hb (cellFamily_support_one hU hl) _ _ _ _ _ _ _ _ _ _ d')

theorem measurable_entryLinear (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) :
    Measurable (Function.uncurry (entryLinear U l f σ Q δ W c u n ψ β x d')) :=
  measurable_product_extension (crossingInfo_le 1 (entryPlane n x) 12)
    (regional_profileLinear hf hσ ha hb (cellFamily_support_one hU hl) _ _ _ _ _ _ _ _ _ _ d')

theorem entryCosineGap_split (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    recordGap μ U l f σ u n Γ sel (entryCosineDifference U l f σ Q δ W c u n ψ β τ) x =
      entryCosineGap μ U l f σ Q δ W c u n Γ sel ψ β τ x -
      entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x := by
  have hd : ∀ i, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = i} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have he := selected_cosine_split (F := entryIncrement U l f σ Q δ W c u n ψ β x)
    (G := entryLinear U l f σ Q δ W c u n ψ β x) hμ (cellFamily_orthogonal hU)
    hd (boxPoint l) (entryPlane n x+10) (exposureVariance_bounds x.2.1).1.le
    (exposureVariance_bounds x.2.1).2
    (measurable_entryIncrement hU hl hf hσ ha hb) (measurable_entryLinear hU hl hf hσ ha hb) τ
  have hh : entryCosineDifference U l f σ Q δ W c u n ψ β τ =
      fun x d w y => cosineTest τ (entryIncrement U l f σ Q δ W c u n ψ β x d w y) -
        cosineTest τ (entryLinear U l f σ Q δ W c u n ψ β x d w y) :=
    funext fun _ => funext fun d => funext fun w => funext fun y => entryCosineDifference_eq d w y
  rw [hh]
  unfold entrySlopeGap
  simp only [smoothedCosine_one]
  exact he

end FPP3
