module

public import FPP3.Prism.ProfileEndpoint
public import FPP3.Prism.SavingChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The selected price difference dominates the correlation gap
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

theorem profileExposure_le (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : B ≤ A) (hr : W ≤ 4*r) (hB : t-4*r ≤ B) (hA : A ≤ t+10) (hp' : p ≤ 1)
    (u : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    exposureTest U C A p (profileValue U C A B p r f σ Q δ W c u t d) z ≤
      (cutPrediction U C p B f σ Q δ W c u t d z -
      cutPrediction U C p A f σ Q δ W c u t d z) / √(p*r) := by
  let X := profileValue U C A B p r f σ Q δ W c u t d (bridgeNoise U C A p z.1 z.2)
  let C₀ := priceProfile U (cutRight C p A) f σ Q δ W c u t d (cutCenter U C p A z) / √(p*r)
  have he : referenceChange U C p A A B (√(p*r)) f σ Q δ W c u t d (cutCenter U C p A z) = fun y => X y - C₀ := by
    funext y
    have hh : observedCenter U C p A (bridgeNoise U C A p z.1 z.2) = cutCenter U C p A z :=
      (cutCenter_observed hU C hp.le hp' A z).symm
    unfold X C₀
    rw [referenceChange,referencePrice_self,profileValue,hh]
    ring
  have hi : Integrable X (normalVector ι) :=
    bounded_integrable_real (measurable_product_extension (crossingInfo_le 1 t 12)
      (regional_profileValue hf hσ.continuous ha hb hu hA B p r Q δ W c u d)).of_uncurry_left
      (profileValue_bound hf hσ.continuous ha hb U C A B p r hQ hδ hδ' W c u t d _)
  have hm := (normalized_reference_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hp h (le_refl A) hr hB u d (cutCenter U C p A z)).1
  rw [he,integral_sub hi (integrable_const _),integral_const,probReal_univ,one_smul] at hm
  rw [cutChange_reference hU C hp.le hp' h (le_refl A),he]
  exact sub_le_sub_left (sub_nonneg.mp hm) _

theorem profileCorrelation_gap_le (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : B ≤ A) (hr : W ≤ 4*r) (hB : t-4*r ≤ B) (hA : A ≤ t+10) (hp' : p ≤ 1)
    (u : ℝ) (hy : ∀ d, MeasurableSet {w | Y w = d}) :
    profileCorrelation μ Y U C A B p r f σ Q δ W c u t 1 - profileCorrelation μ Y U C A B p r f σ Q δ W c u t 0 ≤
      ((∫ z, selectedCut U C p B f σ Q δ W c u t Y z ∂μ.prod (normalVector ι)) -
        ∫ z, selectedCut U C p A f σ Q δ W c u t Y z ∂μ.prod (normalVector ι)) / √(p*r) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi (L : ℝ) := integrable_selectedCut μ hf hσ.continuous ha hb U C p hQ hδ hδ' W c u t L hy
  rw [profileCorrelation_gap hμ hf hσ.continuous ha hb hu hA hU hp hp' hQ hδ hδ' B r W c u hy,
    ← integral_sub (hi B) (hi A),← integral_div]
  exact integral_mono
    (integrable_profileExposure hμ hf hσ.continuous ha hb hu hA hU hp hp' hQ hδ hδ' B r W c u hy)
    (((hi B).sub (hi A)).div_const _) (fun z =>
      profileExposure_le hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp h hr hB hA hp' u (Y z.1) z)

end FPP3
