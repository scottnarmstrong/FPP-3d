module

public import FPP3.Prism.BlockLocal
public import FPP3.Prism.HeatPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Blockwise heat gradients of a nonlinear increment
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

theorem heatSlope_remainder (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (J : Finset ι) (z : ι → ℝ) (i : ι) :
    heatSlope t (blockRemainder J F) z i =
      heatSlope t F z i - blockCoefficient J F i := by
  have hh := heatSlope_sub hL hf ht ht' (by positivity) (blockLinear_lip hL hf J) z i
  rw [blockLinear,heatSlope_linear ht'] at hh
  exact hh

theorem heatSlope_remainder_new (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hg : EuclideanLipSq R G)
    (hd : DependsOn G S) {i : ι} (hi : i ∈ J) (hi' : i ∉ S) (z : ι → ℝ) :
    heatSlope t (blockRemainder J (fun x => F x-G x)) z i =
      heatSlope t F z i - normalFirst F i := by
  have hm := (euclideanLipSq_lipschitz hR hg).continuous.measurable
  rw [heatSlope_remainder (by positivity) (euclideanLipSq_sub hf hg) ht ht',
    heatSlope_sub hL hf ht ht' hR hg,blockCoefficient_mem hi,
    normalFirst_sub (euclideanLipSq_memLp hL hf) (euclideanLipSq_memLp hR hg),
    heatSlope_depends hm hd hi',normalFirst_depends hm hd hi',sub_zero,sub_zero]

theorem heatSlope_remainder_old (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hg : EuclideanLipSq R G)
    {i : ι} (hi : i ∉ J) (z : ι → ℝ) :
    heatSlope t (blockRemainder J (fun x => F x-G x)) z i =
      heatSlope t F z i - heatSlope t G z i := by
  rw [heatSlope_remainder (by positivity) (euclideanLipSq_sub hf hg) ht ht',
    heatSlope_sub hL hf ht ht' hR hg,blockCoefficient_out hi,sub_zero]

end FPP3
