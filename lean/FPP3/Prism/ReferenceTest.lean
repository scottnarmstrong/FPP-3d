module

public import FPP3.Prism.TestSplice
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tests used at the first and last rows

The contraction may be the identity or the absolute value.
The set S indexes the innovations retained when redrawing.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

noncomputable def referenceTest (S : Set ι) (ψ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) : (ι → ℝ) → ℝ :=
  spliceAverage S (ψ ∘ referenceChange U C p A B E v f σ Q δ W c u t d
    (observedCenter U C p A w))

theorem referencePrice_bounds (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    -Q * log 4 ≤ referencePrice U C p A B f σ Q δ W c u t d ν x ∧
      referencePrice U C p A B f σ Q δ W c u t d ν x ≤ -Q * log δ :=
  meanPrice_bounds _
    (measurable_fresh_slice (measurable_profileResidual hf hσ ha hb U
      (cutRight C p B) W c u t d) (revealNoise U C p A B ν x)) hQ hδ hδ'

theorem referenceChange_abs_le (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E : ℝ) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    |referenceChange U C p A B E v f σ Q δ W c u t d ν x| ≤ priceRange Q δ / v := by
  obtain ⟨hl,hu⟩ := referencePrice_bounds hf hσ ha hb U C p A B hQ hδ hδ' W c u t d ν x
  obtain ⟨hl',hu'⟩ := referencePrice_bounds hf hσ ha hb U C p A E hQ hδ hδ' W c u t d ν x
  rw [referenceChange,abs_div,abs_of_pos hv,priceRange]
  exact div_le_div_of_nonneg_right
    (abs_le.mpr ⟨by linarith only [hl',hu],by linarith only [hu',hl]⟩) hv.le

theorem regional_referenceTest (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hψ : LipschitzWith 1 ψ) (S : Set ι) (p B E v Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (referenceTest S ψ U C p A B E v f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact measurable_transform_splice
    (regional_referenceChange hf hσ ha hb U C p A B E v Q δ W c u t d)
    (regional_observedCenter hu hA p) hψ.continuous.measurable S

theorem referenceTest_abs_le (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    (S : Set ι) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E : ℝ) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    |referenceTest S ψ U C p A B E v f σ Q δ W c u t d ν x| ≤ priceRange Q δ / v := by
  have hm := measurable_fresh_slice (measurable_referenceChange hf hσ ha hb U C
    p A B E v Q δ W c u t d) (observedCenter U C p A ν)
  exact spliceAverage_abs_le (S := S) (hψ.continuous.measurable.comp hm)
    (fun y => (contraction_abs_le hψ hψ₀ _).trans
      (referenceChange_abs_le hf hσ ha hb U C p A B E hv hQ hδ hδ' W c u t d _ y)) x

theorem integrable_referenceTest [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0) (S : Set ι) (p B E : ℝ) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u : ℝ) (d : CrossingRecord N J) :
    Integrable (Function.uncurry (referenceTest S ψ U C p A B E v f σ Q δ W c u t d))
      (μ.prod (normalVector ι)) := by
  have hm := measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_referenceTest hf hσ ha hb hu hA hψ S p B E v Q δ W c u d)
  refine Integrable.of_bound hm.aestronglyMeasurable (priceRange Q δ / v) (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs]
  exact referenceTest_abs_le hf hσ ha hb hψ hψ₀ S U C p A B E hv hQ hδ hδ' W c u t d z.1 z.2

theorem referenceTest_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hE : t - 4*r ≤ E) (hψ : LipschitzWith 1 ψ) (S : Set ι)
    (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (4 * stripEnergy f a b c D 4)
      (referenceTest S ψ U C p A B E (√(p*r)) f σ Q δ W c u t d ν) := by
  have hl := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  exact euclideanLipSq_spliceAverage (by positivity)
    (euclideanLipSq_contraction hψ (normalized_reference_lipschitz hf hσ ha hb hU hu hD hc hW
      hQ hδ hδ' hp h h' hr hE u d _)) S

end FPP3
