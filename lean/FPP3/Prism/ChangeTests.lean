module

public import FPP3.Prism.ReferenceRow
public import FPP3.Prism.RedrawInnovation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning to the original prices

Averaging a transformed change after a redraw leaves its fresh
mean unchanged. The value at the actual innovation uses the actual
strip sample from the first-row saving.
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

noncomputable def actualChange (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  (cutPrediction U C p E f σ Q δ W c u t d z -
    cutPrediction U C p B f σ Q δ W c u t d z) / v

noncomputable def redrawnChange (S : Finset ι) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : Drawing ι) : ℝ :=
  (redrawPrediction U C S p E f σ Q δ W c u t d z -
    cutPrediction U C p B f σ Q δ W c u t d z.1) / v

noncomputable def freshChange (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : (ι → ℝ) → ℝ :=
  referenceChange U C p A B E v f σ Q δ W c u t d (cutCenter U C p A z)

theorem referenceTest_fresh (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    (S : Set ι) (C : ι → Pt 2) (A B E : ℝ) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    (∫ y, referenceTest S ψ U C p A B E v f σ Q δ W c u t d
      (bridgeNoise U C A p z.1 z.2) y ∂normalVector ι) =
      ∫ y, ψ (freshChange U C p A B E v f σ Q δ W c u t d z y) ∂normalVector ι := by
  let G := ψ ∘ freshChange U C p A B E v f σ Q δ W c u t d z
  have hm : Measurable G := hψ.continuous.measurable.comp
    (measurable_fresh_slice (measurable_referenceChange hf hσ ha hb U C p A B E v Q δ W c u t d)
      (cutCenter U C p A z))
  have hi : Integrable G (normalVector ι) := by
    refine Integrable.of_bound hm.aestronglyMeasurable (priceRange Q δ / v) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs]
    exact (contraction_abs_le hψ hψ₀ _).trans
      (referenceChange_abs_le hf hσ ha hb U C p A B E hv hQ hδ hδ' W c u t d _ x)
  have he : observedCenter U C p A (bridgeNoise U C A p z.1 z.2) = cutCenter U C p A z :=
    (cutCenter_observed hU C hp hp' A z).symm
  unfold referenceTest
  rw [he]
  exact gaussianSplice_average S hm hi

theorem referenceTest_actual (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (h : E ≤ B)
    (h' : B ≤ A) (ψ : ℝ → ℝ) (v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    referenceTest univ ψ U C p A B E v f σ Q δ W c u t d
      (bridgeNoise U C A p z.1 z.2) (cutInnovation U C p A z) =
      ψ (actualChange U C p B E v f σ Q δ W c u t d z) := by
  have he : observedCenter U C p A (bridgeNoise U C A p z.1 z.2) = cutCenter U C p A z :=
    (cutCenter_observed hU C hp hp' A z).symm
  have hh (x y : ι → ℝ) : gaussianSplice univ x y = x := by
    funext i
    exact gaussianSplice_left (mem_univ i) x y
  rw [actualChange,cutChange_reference hU C hp hp' h h',referenceTest,he,spliceAverage]
  simp only [hh,Function.comp_apply,integral_const,probReal_univ,one_smul]

theorem referenceTest_redraw (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (h : E ≤ B)
    (h' : B ≤ A) {S : Finset ι}
    (hs : ∀ i ∈ S, E < Pt.lon (C i) ∧ Pt.lon (C i) ≤ B) (ψ : ℝ → ℝ) (v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    referenceTest (S : Set ι)ᶜ ψ U C p A B E v f σ Q δ W c u t d
      (bridgeNoise U C A p z.1 z.2) (cutInnovation U C p A z) =
      ∫ y, ψ (redrawnChange S U C p B E v f σ Q δ W c u t d (z,y)) ∂normalVector ι := by
  have he : observedCenter U C p A (bridgeNoise U C A p z.1 z.2) = cutCenter U C p A z :=
    (cutCenter_observed hU C hp hp' A z).symm
  rw [referenceTest,he,spliceAverage]
  refine integral_congr_ae (ae_of_all _ fun y => ?_)
  simp only [redrawnChange]
  rw [redrawChange_reference hU hp hp' h h' hs]
  rfl

end FPP3
