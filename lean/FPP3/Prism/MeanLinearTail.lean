module

public import FPP3.Prism.LinearTailMixed
public import FPP3.Prism.FreshPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mixed tails under a random observed state
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}
variable {V : Ω → ι → ℝ}

noncomputable def meanLinearTail (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ)
    (V : Ω → ι → ℝ) (u : ℝ) : ℝ :=
  ∫ w, ∫ x, linearTail (H w) (V w) u x ∂normalVector ι ∂P

theorem measurable_parametric_linearTail (hm : Measurable (Function.uncurry H))
    (hV : Measurable V) (u : ℝ) :
    Measurable (fun w => ∫ x, linearTail (H w) (V w) u x ∂normalVector ι) := by
  have hh : Measurable (fun z : Ω × (ι → ℝ) => normalLinear (V z.1) z.2) :=
    Finset.measurable_sum _ fun i _ =>
      ((measurable_pi_apply i |>.comp measurable_snd).mul
        ((measurable_pi_apply i |>.comp hV).comp measurable_fst))
  have hi := (hm.pow_const 2).mul ((measurable_const (a := (1:ℝ))).min ((hh.pow_const 2).div_const (u^2)))
  exact hi.stronglyMeasurable.integral_prod_right'.measurable

theorem meanLinearTail_nonneg (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (V : Ω → ι → ℝ)
    (u : ℝ) : 0 ≤ meanLinearTail P H V u :=
  integral_nonneg fun _ => integral_nonneg fun _ => (linearTail_bounds _ _ _ _).1

variable [IsProbabilityMeasure P]

theorem integrable_parametric_linearTail (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M)
    (hV : Measurable V) (u : ℝ) :
    Integrable (fun w => ∫ x, linearTail (H w) (V w) u x ∂normalVector ι) P := by
  refine (integrable_fresh_second (P := P) hm hL hf hh).mono'
    (measurable_parametric_linearTail hm hV u).aestronglyMeasurable (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => (linearTail_bounds _ _ _ _).1))]
  exact integral_mono (linearTail_integrable hL (hf w) _ _)
    (euclideanLipSq_memLp hL (hf w)).integrable_sq (fun x => (linearTail_bounds _ _ _ x).2)

theorem meanLinearTail_dyadic (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M)
    (hV : Measurable V)
    (hv : ∀ w, (∑ i, V w i^2) ≤ R) (u : ℝ) (j : ℕ) :
    meanLinearTail P H V u ≤
      2 * meanHeatTail P H j +
      (4/u^2) * (R * (3*freshPower P H 2 + 4*meanHeatMoment P H Finset.univ j)) := by
  have hi := heatTail_integrable (P := P) hm hL hf (exposureVariance_bounds j).1.le
  have hj := integrable_fresh_second (P := P) hm hL hf hh
  have hk := heatMoment_integrable (P := P) hm hL hf Finset.univ j
  have hs : Integrable (fun w => 3*(∫ x, H w x^2 ∂normalVector ι) + 4*heatMoment Finset.univ j (H w)) P :=
    (hj.const_mul 3).add (hk.const_mul 4)
  have he := integral_mono (integrable_parametric_linearTail hm hL hf hh hV u)
    ((hi.const_mul 2).add ((hs.const_mul R).const_mul (4/u^2)))
    (fun w => linearTail_dyadic hL (hf w) (hv w) u j)
  simp only [Pi.add_apply] at he
  rw [integral_add (hi.const_mul 2) ((hs.const_mul R).const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul,
    integral_add (hj.const_mul 3) (hk.const_mul 4),
    integral_const_mul,integral_const_mul] at he
  exact he

end FPP3
