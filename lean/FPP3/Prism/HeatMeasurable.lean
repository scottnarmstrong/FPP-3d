module

public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability of heat energies with auxiliary data
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ} {a' b' : ι → ℝ}

theorem measurable_normalAverage_family (hm : Measurable (Function.uncurry H)) (a' b' : ι → ℝ) :
    Measurable (Function.uncurry (fun w => normalAverage a' b' (H w))) := by
  have hh : Measurable (fun z : (Ω × (ι → ℝ)) × (ι → ℝ) =>
      H z.1.1 (normalMix a' b' z.1.2 z.2)) :=
    hm.comp (measurable_fst.fst.prodMk ((measurable_normalMix a' b').comp
      (measurable_fst.snd.prodMk measurable_snd)))
  exact hh.stronglyMeasurable.integral_prod_right'.measurable

theorem measurable_normalVariation (hm : Measurable (Function.uncurry H)) (a' b' : ι → ℝ) :
    Measurable (fun w => normalVariation a' b' (H w)) := by
  have h1 : Measurable (fun z : Ω × ((ι → ℝ) × (ι → ℝ)) =>
      H z.1 (normalMix a' b' z.2.1 z.2.2)) :=
    hm.comp (measurable_fst.prodMk ((measurable_normalMix a' b').comp measurable_snd))
  have h2 : Measurable (fun z : Ω × ((ι → ℝ) × (ι → ℝ)) =>
      normalAverage a' b' (H z.1) z.2.1) :=
    (measurable_normalAverage_family hm a' b').comp (measurable_fst.prodMk measurable_snd.fst)
  exact ((h1.sub h2).pow_const 2).stronglyMeasurable.integral_prod_right'.measurable

theorem measurable_heatTail (hm : Measurable (Function.uncurry H)) (s : ℝ) :
    Measurable (fun w => heatTail s (H w)) :=
  measurable_normalVariation hm _ _

theorem measurable_heatSlope_family (hm : Measurable (Function.uncurry H)) (t : ℝ) :
    Measurable (Function.uncurry (fun w => heatSlope t (H w))) := by
  refine Measurable.of_eval fun i => ?_
  have h1 : Measurable (fun z : (Ω × (ι → ℝ)) × (ι → ℝ) => normalSlice t (H z.1.1) z.1.2 z.2) :=
    hm.comp (measurable_fst.fst.prodMk ((measurable_normalMix (fun _ => √t)
      (fun _ => √(1-t))).comp (measurable_fst.snd.prodMk measurable_snd)))
  have h2 := h1.mul ((measurable_pi_apply i).comp measurable_snd)
  exact h2.stronglyMeasurable.integral_prod_right'.measurable.div_const _

theorem measurable_heatEnergy_family (hm : Measurable (Function.uncurry H)) (J : Finset ι) (t : ℝ) :
    Measurable (Function.uncurry (fun w => heatEnergy J t (H w))) :=
  Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i |>.comp (measurable_heatSlope_family hm t)).pow_const 2)

theorem measurable_heatMoment (hm : Measurable (Function.uncurry H)) (J : Finset ι) (h : ℕ) :
    Measurable (fun w => heatMoment J h (H w)) :=
  (measurable_heatEnergy_family hm J (1-exposureVariance h)).stronglyMeasurable.integral_prod_right'.measurable

theorem heatMoment_integrable [IsFiniteMeasure P] (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (J : Finset ι) (h : ℕ) :
    Integrable (fun w => heatMoment J h (H w)) P := by
  refine Integrable.of_bound (measurable_heatMoment hm J h).aestronglyMeasurable
    ((π/2)^2*L) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (heatMoment_nonneg _ _ _)]
  exact heatMoment_le hL (hf w) _ _

theorem heatTail_integrable [IsFiniteMeasure P] (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hs : 0 ≤ s) :
    Integrable (fun w => heatTail s (H w)) P := by
  refine Integrable.of_bound (measurable_heatTail hm s).aestronglyMeasurable
    ((π/2)^2*(L*s)) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (heatTail_nonneg _ _)]
  exact heatTail_le hL (hf w) hs

end FPP3
