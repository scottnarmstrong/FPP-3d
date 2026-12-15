module

public import FPP3.Prism.HeatTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price of omitting spatial observations after smoothing
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}

theorem projectedVariation_mono (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hp : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) (hST : S ⊆ T) :
    normalVariation (projectionLeft T s) (projectionRight T s) F ≤ normalVariation (projectionLeft S p) (projectionRight S p) F := by
  obtain ⟨hl,hr,hu,he⟩ := projection_step_product hST hp hs h hs'
  exact sub_nonneg.mp ((normalVariation_step hl hr hu he hL hf) ▸
    normalVariation_nonneg _ _ (normalAverage _ _ F))

theorem heatTail_omit (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hs : 0 < s) (hs' : s < 1) (hJ : ∀ i ∉ J, i ∈ S) :
    normalVariation (projectionLeft S s) (projectionRight S s) F ≤
      heatTail s F + (π/2)^2 * (∫ z, heatEnergy J (1-s) F z ∂normalVector ι) := by
  obtain ⟨hl,hr,hu,he⟩ := projection_step_product (Set.subset_univ S) hs'.le hs.le le_rfl hs'
  have hv := normalVariation_step hl hr hu he hL hf
  have hh : bridgeStep s s = 0 := by simp [bridgeStep]
  simp only [projectionLeft_univ,projectionRight_univ,hh] at hv hr
  have ht := sub_nonneg.mpr hs'.le
  have ht' : 1-s < 1 := sub_lt_self _ hs
  have hb (i : ι) (_ : i ∈ J) : (1-s) * (projectionRight S 0 i)^2 ≤ 1 := by
    have hu' : projectionRight S 0 i^2 ≤ 1 := by linarith only [hr i,sq_nonneg (projectionLeft S 0 i)]
    exact (mul_le_of_le_one_left (sq_nonneg _) (sub_le_self 1 hs.le)).trans hu'
  have hx (i : ι) (hi : i ∉ J) : projectionRight S 0 i = 0 := by simp [projectionRight,hJ i hi]
  have hk := heatAverage_poincare_block hr hL hf ht ht' hx hb
  unfold heatAverage at hk
  rw [sub_sub_cancel,hv,mul_one] at hk
  exact sub_le_iff_le_add'.mp hk

theorem heatTail_spatial (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hp : 0 ≤ p) (hs : 0 < s) (h : p ≤ s) (hs' : s < 1) (hJ : ∀ i ∉ J, i ∈ S) :
    normalVariation (projectionLeft S p) (projectionRight S p) F ≤
      heatTail s F + (π/2)^2 * (∫ z, heatEnergy J (1-s) F z ∂normalVector ι) :=
  (projectedVariation_mono hL hf hs'.le hp h (h.trans_lt hs') (Subset.refl S)).trans
    (heatTail_omit hL hf hs hs' hJ)

end FPP3
