module

public import FPP3.Prism.InformationChain
public import FPP3.Prism.AveragedResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a bounded test or likelihood on a product space
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
   {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
   {q F : Ω → ℝ} {M : ℝ}


theorem likelihoodGap_const_left (P : Measure Ω) [IsProbabilityMeasure P] (c : ℝ) (F : Ω → ℝ) :
    likelihoodGap P (fun _ => c) F = 0 := by
  simp [likelihoodGap,integral_const_mul,integral_const,probReal_univ]

theorem likelihoodGap_const_right (P : Measure Ω) [IsProbabilityMeasure P] (q : Ω → ℝ) (c : ℝ) :
    likelihoodGap P q (fun _ => c) = 0 := by
  simp [likelihoodGap,integral_mul_const,integral_const,probReal_univ]

theorem likelihoodGap_product_left {H : Ω × Γ → ℝ}
    (hq : UnitLikelihood q) (hi : Integrable H (P.prod Q)) :
    likelihoodGap (P.prod Q) (fun z => q z.1) H =
      likelihoodGap P q (projectInput Q H) := by
  have hu : UnitLikelihood (fun z : Ω × Γ => q z.1) := likelihood_preserving measurable_fst hq
  have he := likelihoodGap_chain hu hi
  simp only [likelihoodGap_const_left,integral_zero,add_zero] at he
  have hh : projectInput Q (fun z : Ω × Γ => q z.1) = q := by
    funext x
    simp [projectInput,integral_const,probReal_univ]
  rw [hh] at he
  exact he

theorem likelihoodGap_product_right {h : Ω × Γ → ℝ} {F : Γ → ℝ}
    (hh : UnitLikelihood h) (hi : Integrable F Q) :
    likelihoodGap (P.prod Q) h (fun z => F z.2) =
      ∫ x, likelihoodGap Q (fun y => h (x,y)) F ∂P := by
  have hu : Integrable (fun z : Ω × Γ => F z.2) (P.prod Q) :=
    ((measurePreserving_snd (μ := P) (ν := Q)).integrable_comp hi.aestronglyMeasurable).mpr hi
  rw [likelihoodGap_chain hh hu]
  exact (congrArg (fun r => r + ∫ x, likelihoodGap Q (fun y => h (x,y)) F ∂P)
    (likelihoodGap_const_right P (projectInput Q h) (∫ y, F y ∂Q))).trans (zero_add _)

theorem likelihoodGap_average {H : Γ → Ω → ℝ} (hq : UnitLikelihood q)
    (hm : Measurable (Function.uncurry H)) (hb : ∀ y x, |H y x| ≤ M) :
    likelihoodGap P q (fun x => ∫ y, H y x ∂Q) =
      ∫ y, likelihoodGap P q (H y) ∂Q := by
  have hi := bounded_integrable_real (P := Q.prod P) hm (fun z => hb z.1 z.2)
  have he : UnitLikelihood (fun z : Γ × Ω => q z.2) := likelihood_preserving measurable_snd hq
  have hh := likelihoodGap_chain he hi
  have hc : projectInput P (fun z : Γ × Ω => q z.2) = fun _ => ∫ x, q x ∂P := rfl
  rw [hc,likelihoodGap_const_left,zero_add] at hh
  have hx := likelihoodGap_preserving (Q := P.prod Q) Measure.measurePreserving_swap he hm
  have hu := bounded_integrable_real (P := P.prod Q) (hm.comp measurable_swap) (fun z => hb z.2 z.1)
  exact (likelihoodGap_product_left hq hu).symm.trans (hx.trans hh)

omit [IsProbabilityMeasure P] in
theorem likelihoodGap_sub (hq : UnitLikelihood q) {G : Ω → ℝ}
    (hi : Integrable F P) (hj : Integrable G P) :
    likelihoodGap P q (fun x => F x - G x) = likelihoodGap P q F - likelihoodGap P q G := by
  simp only [likelihoodGap,mul_sub,integral_sub hi hj,
    integral_sub (likelihood_mul_integrable hq hi) (likelihood_mul_integrable hq hj)]
  ring

theorem likelihoodGap_bound (P : Measure Ω) [IsProbabilityMeasure P]
    (hq : UnitLikelihood q) (hf : Measurable F) (hb : ∀ x, |F x| ≤ M) :
    |likelihoodGap P q F| ≤ M + M := by
  have hx (x) : |q x| ≤ 1 := by rw [abs_of_nonneg (hq.2 x).1]; exact (hq.2 x).2
  have hh (x) : |q x * F x| ≤ M := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hx x)).trans (hb x)
  have he := likelihood_integral_bounds (P := P) hq
  refine (abs_sub _ _).trans (add_le_add (auxiliary_mean_bound P (hq.1.mul hf) hh) ?_)
  rw [abs_mul,abs_of_nonneg he.1]
  exact (mul_le_of_le_one_left (abs_nonneg _) he.2).trans (auxiliary_mean_bound P hf hb)

end FPP3
