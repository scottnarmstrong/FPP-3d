module

public import FPP3.Prism.ComparisonCharge
public import FPP3.Prism.ColumnTestEntry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging an actual crossing test to the change of slope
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
variable {K : ℝ} {X : Finset (ℕ × ℕ × ℕ)}
    {g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}
    {g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ}


noncomputable def entryMarkChange (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ)
    (g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  ∑ d, ∫ w, bridgeLikelihood U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1)
    (recordLikelihood μ (crossingInfo 1 (entryPlane n x) 12)
      (recordAt f σ n u Γ sel (entryPlane n x)) d) w * markDifference (g₁ x d w) (g₂ x d w) ∂μ

noncomputable def comparisonTest (τ t : ℝ)
    (g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ)
    (g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ) (x : ℕ × ℕ × ℕ)
    (d : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :=
  centeredComparison τ t (g₁ x d w) (g₂ x d w)

theorem measurable_product_extension_any {Ω Γ Y : Type*} {m : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΓ : MeasurableSpace Γ] [MeasurableSpace Y]
    (hm : m ≤ mΩ) {G : Ω × Γ → Y} (hg : Measurable[m.prod mΓ] G) : Measurable G := by
  refine hg.mono ?_ le_rfl
  exact sup_le_sup (MeasurableSpace.comap_mono hm) le_rfl

theorem entryComparison_gap (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (h₁ : ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₂ : ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (g₂ x d)))
    (hk : 0 ≤ K) (hK₁ : ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hK₂ : ∀ d w y, (∑ i, g₂ x d w y i^2) ≤ K)
    (hJ₁ : ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hJ₂ : ∀ d w y m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₂ x d w y i = 0)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*(t*(16*τ^2*K)))) ≤ 1 / 12) :
    |recordGap μ U l f σ u n Γ sel (comparisonTest τ t g₁ g₂) x| ≤
      prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1 / θ +
      34*θ*((16*(π/2)^2*(τ^2+K))*t)*entryMarkChange μ U l f σ u n Γ sel g₁ g₂ x := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let e := entryPlane n x
  let Y := recordAt f σ n u Γ sel e
  let S := planePast 1 (1*e+12)
  let F := comparisonTest τ t g₁ g₂ x
  have hp := exposureVariance_bounds x.2.1
  have hy : ∀ d, MeasurableSet {w | Y w = d} := recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hm (d) : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (BoxGrid M → ℝ))]
      (Function.uncurry (F d)) :=
    @measurable_centeredComparison (BoxGrid M) _ _ (regionInfo S) _ _ (h₁ d) (h₂ d) τ t
  have he (d w) : Measurable (g₂ x d w) :=
    (measurable_product_extension_any (regionInfo_le S) (h₂ d)).comp measurable_prodMk_left
  have hi (d) : Integrable (Function.uncurry (F d)) (μ.prod (normalVector (BoxGrid M))) :=
    bounded_integrable_real (M := 16*τ^2) (measurable_product_extension (regionInfo_le S) (hm d))
      (fun z => centeredComparison_bound (he d z.1) τ t _ _)
  have hc := cut_observed (cellFamily_support_one hU hl) (le_refl (e+10)) (exposureVariance x.2.1)
  refine (selected_exposure_bound hμ (cellFamily_orthogonal hU) hy hp.1.le hp.2 hc hm hi).trans ?_
  unfold prefixInformation entryMarkChange
  rw [Finset.sum_div,Finset.mul_sum,← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun d _ => comparison_gap (cellFamily_orthogonal hU)
    (boxPoint l) (e+10) (recordLikelihood_unit (regionInfo_le S) d) e n x.2.2 x.2.1
    hτ ht ht' hk (measurable_product_extension_any (regionInfo_le S) (h₂ d))
    ((h₁ d).mono (regionInfo_le S) le_rfl) (hK₁ d) (hK₂ d) (hJ₁ d) (hJ₂ d) hθ hs

end FPP3
