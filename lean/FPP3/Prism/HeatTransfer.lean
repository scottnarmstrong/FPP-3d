module

public import FPP3.Prism.HeatLipschitz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing the law in the heat energy using spatial blocks
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

noncomputable def heatEnergy (J : Finset ι) (t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) : ℝ :=
  ∑ i ∈ J, heatSlope t F z i^2

theorem heatEnergy_nonneg (J : Finset ι) (t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) :
    0 ≤ heatEnergy J t F z :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem measurable_heatEnergy (hf : Measurable F) (J : Finset ι) (t : ℝ) :
    Measurable (heatEnergy J t F) :=
  Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i |>.comp (measurable_heatSlope hf t)).pow_const 2)

theorem heatEnergy_integrable (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (J : Finset ι) :
    Integrable (heatEnergy J t F) (normalVector ι) := by
  have hm := measurable_heatEnergy (euclideanLipSq_lipschitz hL hf).continuous.measurable J t
  refine Integrable.of_bound hm.aestronglyMeasurable ((π/2)^2*L) (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (heatEnergy_nonneg _ _ _ _)]
  exact heatSlope_sq_block hL hf ht ht' hL (S := ∅) (fun x y _ => hf x y)
    (fun _ _ h => h) z

theorem heatEnergy_transfer {W : ℕ → Set ι} (hw : ∀ l, W l ⊆ W (l+1)) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R S F) (hJ : ∀ i ∈ J, i ∉ S)
    (he : 0 ≤ E) (hb : (π/2)^2 * R ≤ E)
    (hy : ∀ l, UnobservedLipSq ((1-t)*(E*exposureVariance l)) (W l) F)
    (hs : SquareTilt E θ) :
    (∫ x, q x ∂normalVector ι) * (∫ x, heatEnergy J t F x ∂normalVector ι) ≤
      2 * (∫ x, q x * heatEnergy J t F x ∂normalVector ι) +
      2 * (weightedExposure (projectedEntropy W (fun _ => 0) q) / θ) := by
  have ht'' := sub_pos.mpr ht'
  exact blockNorm_transfer hw hq (by positivity) (heatSlope_lip hL hf ht ht' J)
    he (fun z => (heatSlope_sq_block hL hf ht ht' hR hu hJ z).trans hb)
    (fun l _ _ h => heatSlope_distance_scale hL hf ht ht'
      (by unfold exposureVariance; positivity) (hy l) J h) hs

end FPP3
