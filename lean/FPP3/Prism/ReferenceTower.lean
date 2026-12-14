module

public import FPP3.Prism.ReferencePrice

/-!
# Exact exponential identity for the prediction

For every fixed record and mean, averaging the weight at the lower
cutoff over the newly revealed coordinates gives the weight at the
upper cutoff. The normalized price change therefore has one exactly
specified exponential moment.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

theorem profileResidual_splice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : B ≤ A) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x y : ι → ℝ) :
    profileResidual U (cutRight C p B) f σ W c u t d (revealNoise U C p A B ν x) y =
      profileResidual U (cutRight C p A) f σ W c u t d ν
        (gaussianSplice {i | B < Pt.lon (C i)} x y) := by
  rw [profileResidual,profileResidual,revealNoise,noiseShift_add,cutIncrement_splice h]

theorem freshMean_tower (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : B ≤ A) (Q : ℝ)
    (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (∫ x, freshMean (normalVector ι) Q δ
      (profileResidual U (cutRight C p B) f σ W c u t d (revealNoise U C p A B ν x))
        ∂normalVector ι) =
      freshMean (normalVector ι) Q δ (profileResidual U (cutRight C p A) f σ W c u t d ν) := by
  have hm := measurable_fresh_slice (measurable_profileResidual hf hσ ha hb U
    (cutRight C p A) W c u t d) ν
  unfold freshMean
  simp_rw [profileResidual_splice U C p h]
  exact gaussianSplice_average {i | B < Pt.lon (C i)}
    ((continuous_predictionWeight Q δ).measurable.comp hm)
    (weight_integrable _ hm Q hδ hδ')

theorem referenceChange_exponential (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : B ≤ A) {S : ℝ} (hS : 0 < S)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (∫ x, exp (-(S/Q) * referenceChange U C p A A B S f σ Q δ W c u t d ν x)
      ∂normalVector ι) = 1 := by
  have hh (L : ℝ) (w : WhiteNoiseConfig (Pt 2)) : 0 <
      freshMean (normalVector ι) Q δ (profileResidual U (cutRight C p L) f σ W c u t d w) :=
    hδ.trans_le (freshMean_bounds _ (measurable_fresh_slice
      (measurable_profileResidual hf hσ ha hb U (cutRight C p L) W c u t d) w) Q hδ.le hδ').1
  unfold referenceChange
  simp_rw [referencePrice_self]
  exact reference_exponential hQ hS (hh A ν) (ae_of_all _ fun _ => hh B _)
    (freshMean_tower hf hσ ha hb U C p h Q hδ.le hδ' W c u t d ν)

theorem referenceChange_conditional_exponential (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : E ≤ B) (h' : B ≤ A) {S : ℝ} (hS : 0 < S)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    (∫ y, exp (-(S/Q) * referenceChange U C p A B E S f σ Q δ W c u t d ν
      (gaussianSplice {i | B < Pt.lon (C i)} x y)) ∂normalVector ι) = 1 := by
  simp_rw [referenceChange_splice U C p S h h']
  exact referenceChange_exponential hf hσ ha hb U C p h hS hQ hδ hδ' W c u t d _

end FPP3
