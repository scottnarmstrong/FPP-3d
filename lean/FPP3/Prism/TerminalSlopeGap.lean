module

public import FPP3.Prism.EntrySlopeCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stopping the coarsening telescope with the zero slope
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
variable {K : ℝ} {X : Finset (ℕ × ℕ × ℕ)}
    {g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}
    {g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ}
variable {g₃ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}


theorem smoothedCosine_zero {ι : Type*} [Fintype ι] (τ t : ℝ) :
    smoothedCosine τ t (0 : ι → ℝ) = 0 := by
  funext x
  simp [smoothedCosine,heatAverage,normalAverage,linearCosine,cosineTest,normalLinear]

theorem entrySlopeGap_zero (τ t : ℝ) :
    entrySlopeGap μ U l f σ u n Γ sel τ t 0 x = 0 := by
  simp [entrySlopeGap,recordGap,exposureTest,smoothedCosine_zero]

theorem entryMarkChange_zero_le (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hK : ∀ d w, (∑ i, g₁ x d w i^2) ≤ K) :
    entryMarkChange μ U l f σ u n Γ sel g₁ (heldSlope (n := n) 0) x ≤ K := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let e := entryPlane n x
  let Y := recordAt f σ n u Γ sel e
  let S := planePast 1 (1*e+12)
  have hy : ∀ d, MeasurableSet {w | Y w = d} := recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hp := exposureVariance_bounds x.2.1
  have hc := cut_observed (cellFamily_support_one hU hl) (le_refl (e+10)) (exposureVariance x.2.1)
  have he := selected_observed_integral (G := fun _ _ => K)
    hμ (cellFamily_orthogonal hU) hp.1.le hp.2 hc hy (fun _ => measurable_const)
    (fun _ => integrable_const K)
  rw [integral_const,probReal_univ,one_smul] at he
  refine le_trans ?_ (le_of_eq he.symm)
  refine Finset.sum_le_sum fun d _ => ?_
  have hq : UnitLikelihood (recordLikelihood μ (regionInfo S) Y d) :=
    recordLikelihood_unit (regionInfo_le S) d
  have hm := bridgeLikelihood_unit U (boxPoint l) (e+10) (exposureVariance x.2.1) hq
  refine integral_mono_of_nonneg (ae_of_all _ fun w =>
    mul_nonneg (hm.2 w).1 (markDifference_nonneg _ _))
    (likelihood_mul_integrable hm (integrable_const K)) (ae_of_all _ fun w => ?_)
  refine mul_le_mul_of_nonneg_left ?_ (hm.2 w).1
  simpa only [markDifference,heldSlope,Pi.zero_apply,sub_zero,integral_const,
    probReal_univ,one_smul] using hK d w

theorem entrySlopeGap_terminal (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hτ : 0 < τ) (ht : 0 < t) (ht' : t ≤ 1)
    (h₁ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (hk : 0 ≤ K) (hK₁ : ∀ x ∈ X, ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hJ₁ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * Z)
    (hcard : ((X.card : ℝ)*K) ≤ arrayVolume n * E) :
    (∑ x ∈ X, |entrySlopeGap μ U l f σ u n Γ sel τ t g₁ x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z) * √t := by
  have he := Finset.sum_le_sum (s := X) fun x hx =>
    entryMarkChange_zero_le (Γ := Γ) (u := u) (x := x) (g₁ := g₁)
      hμ hU hl hf hσ ha hb hsel (hK₁ x hx)
  rw [Finset.sum_const,nsmul_eq_mul] at he
  have hh := entrySlopeGap_held_sum (g₃ := 0)
    hμ hU hl hf hσ ha hb hsel hτ ht ht' h₁ (fun _ _ _ => measurable_const) hk hK₁
    (fun _ _ _ _ => by simpa only [Pi.zero_apply,zero_pow (by decide : 2 ≠ 0),Finset.sum_const_zero] using hk)
    hJ₁ (fun _ _ _ _ _ _ _ => rfl) hZ hs hi (he.trans hcard)
  simpa only [entrySlopeGap_zero,sub_zero] using hh

end FPP3
