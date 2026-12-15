module

public import FPP3.Prism.AveragedResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian residual variance is convex under averaging
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {H : Ω → (ι → ℝ) → ℝ} {M : ℝ}


theorem averaged_normalVariation (P : Measure Ω) [IsProbabilityMeasure P] (hm : Measurable (Function.uncurry H))
    (hb : ∀ w x, |H w x| ≤ M)
    (a b : ι → ℝ) :
    normalVariation a b (fun x => ∫ w, H w x ∂P) ≤ ∫ w, normalVariation a b (H w) ∂P := by
  let Z := (ι → ℝ) × (ι → ℝ)
  let R := fun w z => normalResidual a b (H w) z
  have he : Measurable (Function.uncurry R) := by
    have hu : Measurable (fun z : Ω × Z => H z.1 (normalMix a b z.2.1 z.2.2)) :=
      hm.comp (measurable_fst.prodMk ((measurable_normalMix a b).comp measurable_snd))
    have hv : Measurable (fun z : Ω × Z => normalAverage a b (H z.1) z.2.1) :=
      (measurable_normalAverage_family hm a b).comp (measurable_fst.prodMk measurable_snd.fst)
    exact hu.sub hv
  have hh (w z) : |R w z| ≤ M+M := by
    have hc : Measurable (H w) := hm.comp (measurable_const.prodMk measurable_id)
    exact (abs_sub _ _).trans (add_le_add (hb w _) (normalAverage_abs_le _ _ hc (hb w) _))
  have hi : Integrable (fun z : Ω × Z => R z.1 z.2 ^ 2) (P.prod (normalPairLaw ι)) := by
    refine bounded_integrable_real (he.pow_const 2) (M := (M+M)^2) fun z => ?_
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq.mpr ((hh _ _).trans (le_abs_self _))
  unfold normalVariation
  rw [integral_integral_swap (f := fun w z => R w z ^ 2) hi]
  refine integral_mono_of_nonneg (ae_of_all _ fun _ => sq_nonneg _) hi.integral_prod_right
    (ae_of_all _ fun z => ?_)
  dsimp only
  rw [averaged_normalResidual P hm hb]
  have hu : MemLp (fun w => R w z) 2 P := MemLp.of_bound
    (he.comp (measurable_id.prodMk (measurable_const (a := z)))).aestronglyMeasurable
    (M+M) (ae_of_all _ fun w => by rw [Real.norm_eq_abs]; exact hh _ _)
  have hv := variance_nonneg (fun w => R w z) P
  rw [variance_eq_sub hu] at hv
  exact sub_nonneg.mp hv

theorem normalVariation_sub_const (a b : ι → ℝ) (hm : Measurable F) (hb : ∀ x, |F x| ≤ M) (c : ℝ) :
    normalVariation a b (fun x => F x - c) = normalVariation a b F := by
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  have hu : Measurable (fun y => F (normalMix a b z.1 y)) :=
    hm.comp ((measurable_normalMix a b).comp (measurable_const.prodMk measurable_id))
  dsimp only [normalResidual,normalAverage]
  rw [integral_sub (bounded_integrable_real hu (fun _ => hb _)) (integrable_const c),
    integral_const,probReal_univ,one_smul,sub_sub_sub_cancel_right]

end FPP3
