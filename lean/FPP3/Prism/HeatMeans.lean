module

public import FPP3.Prism.HeatMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Expected remaining variance and expected heat energies
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ} {a' b' : ι → ℝ}

noncomputable def meanHeatTail (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (h : ℕ) : ℝ :=
  ∫ w, heatTail (exposureVariance h) (H w) ∂P

noncomputable def meanHeatMoment (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ)
    (J : Finset ι) (h : ℕ) : ℝ :=
  ∫ w, heatMoment J h (H w) ∂P

noncomputable def meanProjectionTail (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ)
    (S : Set ι) (s : ℝ) : ℝ :=
  ∫ w, normalVariation (projectionLeft S s) (projectionRight S s) (H w) ∂P

theorem meanHeatTail_nonneg (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (h : ℕ) :
    0 ≤ meanHeatTail P H h :=
  integral_nonneg fun _ => heatTail_nonneg _ _

theorem meanHeatMoment_nonneg (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (J : Finset ι) (h : ℕ) :
    0 ≤ meanHeatMoment P H J h :=
  integral_nonneg fun _ => heatMoment_nonneg _ _ _

theorem meanHeatTail_zero (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (P : Measure Ω) :
    meanHeatTail P H 0 = ∫ w, variance (H w) (normalVector ι) ∂P := by
  apply integral_congr_ae
  refine ae_of_all _ fun w => ?_
  rw [show exposureVariance 0 = 1 by simp [exposureVariance]]
  exact heatTail_one hL (hf w)

variable [IsFiniteMeasure P]

theorem meanHeatTail_bound (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (h : ℕ) :
    meanHeatTail P H h ≤ P.real Set.univ * (π/2)^2 * L * exposureVariance h := by
  have hh := integral_mono (heatTail_integrable (P := P) hm hL hf (exposureVariance_bounds h).1.le)
    (integrable_const _) (fun w => heatTail_le hL (hf w) (exposureVariance_bounds h).1.le)
  rw [integral_const,smul_eq_mul] at hh
  exact hh.trans_eq (by ring)

theorem meanHeatTail_step (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (h : ℕ) :
    meanHeatTail P H h - meanHeatTail P H (h+1) ≤
      (π/2)^2 * exposureVariance (h+1) * meanHeatMoment P H Finset.univ (h+1) := by
  have hi (k : ℕ) := heatTail_integrable (P := P) hm hL hf (exposureVariance_bounds k).1.le
  rw [meanHeatTail,meanHeatTail,meanHeatMoment,← integral_sub (hi h) (hi (h+1)),
    ← integral_const_mul]
  exact integral_mono ((hi h).sub (hi (h+1))) ((heatMoment_integrable hm hL hf _ _).const_mul _)
    fun w => heatTail_dyadic hL (hf w) h

theorem meanHeatTail_spatial (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) {h l : ℕ}
    (hh : 0 < h) (hl : h ≤ l) (hJ : ∀ i ∉ J, i ∈ S) :
    meanProjectionTail P H S (exposureVariance l) ≤
      meanHeatTail P H h + (π/2)^2 * meanHeatMoment P H J h := by
  have hi := heatTail_integrable (P := P) hm hL hf (exposureVariance_bounds h).1.le
  have hj := (heatMoment_integrable (P := P) hm hL hf J h).const_mul ((π/2)^2)
  rw [meanHeatTail,meanHeatMoment,← integral_const_mul,← integral_add hi hj]
  exact integral_mono_of_nonneg (ae_of_all _ fun _ => normalVariation_nonneg _ _ _)
    (hi.add hj) (ae_of_all _ fun w => heatTail_window hL (hf w) hh hl hJ)

end FPP3
