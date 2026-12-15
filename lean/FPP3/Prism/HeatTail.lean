module

public import FPP3.Prism.HeatPoincare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance left after a uniform Gaussian observation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}

noncomputable def heatTail (s : ℝ) (F : (ι → ℝ) → ℝ) : ℝ :=
  normalVariation (fun _ => √(1-s)) (fun _ => √s) F

theorem heatTail_nonneg (s : ℝ) (F : (ι → ℝ) → ℝ) :
    0 ≤ heatTail s F :=
  normalVariation_nonneg _ _ _

omit [Fintype ι] in
theorem projectionLeft_univ (s : ℝ) :
    projectionLeft (Set.univ : Set ι) s = (fun _ => √(1-s)) := by
  funext i; simp [projectionLeft]

omit [Fintype ι] in
theorem projectionRight_univ (s : ℝ) :
    projectionRight (Set.univ : Set ι) s = (fun _ => √s) := by
  funext i; simp [projectionRight]

theorem heatTail_le (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hs : 0 ≤ s) :
    heatTail s F ≤ (π/2)^2 * (L*s) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  exact normalVariation_le (by positivity) hm
    (normalMix_right_lip hL hf _ (fun i => (sq_sqrt hs).le))

theorem heatTail_one (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    heatTail 1 F = variance F (normalVector ι) := by
  have hx : ∀ i : ι, (√(1-1))^2 + (√1)^2 = 1 := fun _ => by norm_num
  rw [heatTail,normalVariation_eq (a := fun _ => √(1-1)) (b := fun _ => √1) hx hL hf,
    variance_eq_sub (euclideanLipSq_memLp hL hf)]
  have he (x : ι → ℝ) :
      normalAverage (fun _ => √(1-1)) (fun _ => √1) F x = ∫ y, F y ∂normalVector ι := by
    have hz (y : ι → ℝ) : normalMix (fun _ => √(1-1)) (fun _ => √1) x y = y := by
      funext i; simp [normalMix]
    simp only [normalAverage,hz]
  simp only [he,integral_const,probReal_univ,one_smul,Pi.pow_apply]

theorem heatTail_step (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hp : p ≤ 1) (hs : 0 < s) (h : s ≤ p) (hs' : s < 1) :
    heatTail p F - heatTail s F ≤ (π/2)^2 * (p-s) * (∫ z, heatEnergy Finset.univ (1-s) F z ∂normalVector ι) := by
  obtain ⟨hl,hr,hu,he⟩ :=
    projection_step_product (Subset.refl (Set.univ : Set ι)) hp hs.le h hs'
  have hv := normalVariation_step hl hr hu he hL hf
  simp only [projectionLeft_univ,projectionRight_univ] at hv hr
  have ht := sub_nonneg.mpr hs'.le
  have ht' : 1-s < 1 := sub_lt_self _ hs
  have hb (i : ι) (_ : i ∈ Finset.univ) : (1-s) * (√(bridgeStep p s))^2 ≤ p-s := by
    rw [sq_sqrt (bridgeStep_bounds h hp hs').1,bridgeStep,
      mul_div_cancel₀ _ (sub_pos.mpr hs').ne']
  have hh := heatAverage_poincare_block hr hL hf ht ht'
    (fun i hi => (hi (Finset.mem_univ _)).elim) hb
  unfold heatAverage at hh
  rw [sub_sub_cancel,hv] at hh
  exact hh

end FPP3
