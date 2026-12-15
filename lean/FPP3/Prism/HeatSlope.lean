module

public import FPP3.Prism.BlockNorm
public import FPP3.Prism.NormalSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Block estimates on finite Gaussian heat gradients
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

noncomputable def heatSlope (t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) (i : ι) : ℝ :=
  normalFirst (normalSlice t F z) i / √(1-t)

theorem measurable_heatSlope (hf : Measurable F) (t : ℝ) :
    Measurable (heatSlope t F) := by
  refine Measurable.of_eval fun i => ?_
  have hi : Measurable (fun z : (ι → ℝ) × (ι → ℝ) => normalSlice t F z.1 z.2 * z.2 i) :=
    (measurable_normalSlice hf t).mul (measurable_pi_apply i |>.comp measurable_snd)
  exact hi.stronglyMeasurable.integral_prod_right'.measurable.div_const _

theorem unobservedSlice_right (hu : UnobservedLipSq R S F) (ht' : t < 1) (z : ι → ℝ) :
    UnobservedLipSq (R*(1-t)) S (normalSlice t F z) := by
  intro x y he
  have ha : EqOn (mixNormals (√t) (√(1-t)) z x) (mixNormals (√t) (√(1-t)) z y) S := by
    intro i hi
    simp [mixNormals,he hi]
  have hh := hu _ _ ha
  simp only [mixNormals,Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_sub_add_left_eq_sub,
    ← mul_sub,mul_pow,← Finset.mul_sum,sq_sqrt (sub_nonneg.mpr ht'.le)] at hh
  rw [mul_assoc]
  exact hh

theorem unobservedSlice_left (hu : UnobservedLipSq R S F) (ht : 0 ≤ t) (x : ι → ℝ) :
    UnobservedLipSq (R*t) S (fun z => normalSlice t F z x) := by
  intro z w he
  have ha : EqOn (mixNormals (√t) (√(1-t)) z x) (mixNormals (√t) (√(1-t)) w x) S := by
    intro i hi
    simp [mixNormals,he hi]
  have hh := hu _ _ ha
  simp only [mixNormals,Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_sub_add_right_eq_sub,
    ← mul_sub,mul_pow,← Finset.mul_sum,sq_sqrt ht] at hh
  rw [mul_assoc]
  exact hh

theorem heatSlope_sq_block (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R S F) (hJ : ∀ i ∈ J, i ∉ S) (z : ι → ℝ) :
    (∑ i ∈ J, heatSlope t F z i^2) ≤ (π/2)^2 * R := by
  have hl := normalSlice_lip hL hf ht ht' z
  have hm := (euclideanLipSq_lipschitz hL hl).continuous.measurable
  have hi := euclideanLipSq_memLp hL hl
  have ht'' := sub_pos.mpr ht'
  have hh := normalFirst_local_sq hm hi (by positivity)
    (unobservedSlice_right hu ht' z) J hJ
  simp only [heatSlope,div_pow _ (√(1-t)),sq_sqrt ht''.le,← Finset.sum_div]
  rw [div_le_iff₀ ht'',mul_assoc]
  exact hh

theorem heatSlope_sq (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (z : ι → ℝ) :
    (∑ i, heatSlope t F z i^2) ≤ (π/2)^2 * L :=
  heatSlope_sq_block hL hf ht ht' hL (S := ∅) (fun x y _ => hf x y)
    (fun _ _ h => h) z

end FPP3
