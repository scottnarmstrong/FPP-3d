module

public import FPP3.Prism.HeatSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sensitivity of the heat gradient to incomplete spatial observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

theorem heatSlope_distance (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R S F) (J : Finset ι) (he : EqOn x y S) :
    (∑ i ∈ J, (heatSlope t F x i - heatSlope t F y i)^2) ≤
      (R/(1-t))*(∑ i, (x i - y i)^2) := by
  have ht'' := sub_pos.mpr ht'
  have hi (z) := euclideanLipSq_memLp hL (normalSlice_lip hL hf ht ht' z)
  have hh := normalFirst_uniform (hi x) (hi y) J
    (fun z => unobservedSlice_left hu ht z x y he)
  simp only [heatSlope,← sub_div,div_pow _ (√(1-t)),sq_sqrt ht''.le,← Finset.sum_div]
  rw [div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right (hh.trans
    (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hR ht'.le)
      (Finset.sum_nonneg fun _ _ => sq_nonneg _))) ht''.le

theorem heatSlope_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (J : Finset ι) (x y : ι → ℝ) :
    (∑ i ∈ J, (heatSlope t F x i - heatSlope t F y i)^2) ≤
      (L/(1-t))*(∑ i, (x i - y i)^2) :=
  heatSlope_distance hL hf ht ht' hL (S := ∅) (fun u v _ => hf u v) J
    (fun _ hi => hi.elim)

theorem heatSlope_distance_scale (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (he : 0 ≤ E) (hu : UnobservedLipSq ((1-t)*E) S F)
    (J : Finset ι) (h : EqOn x y S) :
    (∑ i ∈ J, (heatSlope t F x i - heatSlope t F y i)^2) ≤
      E*(∑ i, (x i - y i)^2) := by
  have ht'' := sub_pos.mpr ht'
  have hh := heatSlope_distance hL hf ht ht' (by positivity) hu J h
  rwa [mul_div_cancel_left₀ _ ht''.ne'] at hh

end FPP3
