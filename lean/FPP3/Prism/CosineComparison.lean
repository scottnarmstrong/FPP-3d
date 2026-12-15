module

public import FPP3.Prism.SmoothedPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional comparison with a slope at the next coarser scale
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}
variable {V : (ι → ℝ) → ι → ℝ} {Ω : Type*} [MeasurableSpace Ω]
    {U' : Ω → ι → ℝ} {V' : Ω → (ι → ℝ) → ι → ℝ}


noncomputable def markDifference (u : ι → ℝ) (V : (ι → ℝ) → ι → ℝ) : ℝ :=
  ∫ y, ∑ i, (u i - V y i)^2 ∂normalVector ι

noncomputable def cosineComparison (τ t : ℝ) (u : ι → ℝ) (V : (ι → ℝ) → ι → ℝ) (x : ι → ℝ) : ℝ :=
  smoothedCosine τ t u x - ∫ y, smoothedCosine τ t (V y) x ∂normalVector ι

noncomputable def centeredComparison (τ t : ℝ) (u : ι → ℝ) (V : (ι → ℝ) → ι → ℝ) (x : ι → ℝ) : ℝ :=
  cosineComparison τ t u V x - ∫ z, cosineComparison τ t u V z ∂normalVector ι

theorem measurable_markDifference (hu : Measurable U') (hv : Measurable (Function.uncurry V')) :
    Measurable (fun w => markDifference (U' w) (V' w)) := by
  have he : Measurable (fun z : Ω × (ι → ℝ) => ∑ i, (U' z.1 i - V' z.1 z.2 i)^2) :=
    Finset.measurable_sum _ fun i _ =>
      ((((measurable_pi_apply i).comp hu).comp measurable_fst).sub
        ((measurable_pi_apply i).comp hv)).pow_const _
  exact he.stronglyMeasurable.integral_prod_right'.measurable

theorem markDifference_nonneg (u : ι → ℝ) (V : (ι → ℝ) → ι → ℝ) :
    0 ≤ markDifference u V :=
  integral_nonneg (fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _)

theorem measurable_pair_evaluation {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace Z] {f : X → Y → Z} {g : Ω → X} {h : Ω → Y}
    (hf : Measurable (Function.uncurry f)) (hg : Measurable g) (hh : Measurable h) :
    Measurable (fun x => f (g x) (h x)) := hf.comp (hg.prodMk hh)

theorem measurable_cosineComparison (hu : Measurable U') (hv : Measurable (Function.uncurry V')) (τ t : ℝ) :
    Measurable (Function.uncurry (fun w => cosineComparison τ t (U' w) (V' w))) := by
  have hm := measurable_smoothedCosine (ι := ι) τ t
  have he : Measurable (fun z : (Ω × (ι → ℝ)) × (ι → ℝ) =>
      smoothedCosine τ t (V' z.1.1 z.2) z.1.2) :=
    measurable_pair_evaluation hm
      (measurable_pair_evaluation hv measurable_fst.fst measurable_snd) measurable_fst.snd
  have h1 : Measurable (fun z : Ω × (ι → ℝ) => smoothedCosine τ t (U' z.1) z.2) :=
    measurable_pair_evaluation hm (hu.comp measurable_fst) measurable_snd
  have h2 : Measurable (fun z : Ω × (ι → ℝ) =>
      ∫ y, smoothedCosine τ t (V' z.1 y) z.2 ∂normalVector ι) :=
    (he.stronglyMeasurable.integral_prod_right' (ν := normalVector ι)).measurable
  exact h1.sub h2

theorem measurable_centeredComparison (hu : Measurable U') (hv : Measurable (Function.uncurry V')) (τ t : ℝ) :
    Measurable (Function.uncurry (fun w => centeredComparison τ t (U' w) (V' w))) := by
  have he := measurable_cosineComparison hu hv τ t
  exact he.sub ((he.stronglyMeasurable.integral_prod_right' (ν := normalVector ι)).measurable.comp
    measurable_fst)

theorem cosineComparison_eq (hV : Measurable V) (τ t : ℝ) (u : ι → ℝ) :
    cosineComparison τ t u V =
      fun x => ∫ y, smoothedCosine τ t u x - smoothedCosine τ t (V y) x ∂normalVector ι := by
  funext x
  have he : Measurable (fun y => smoothedCosine τ t (V y) x) :=
    measurable_pair_evaluation (measurable_smoothedCosine τ t) hV (measurable_const (a := x))
  rw [integral_sub (integrable_const _) (bounded_integrable_real he (fun y =>
    smoothedCosine_bound τ t (V y) x)), integral_const,probReal_univ,one_smul]
  rfl

theorem cosineComparison_bound (hV : Measurable V) (τ t : ℝ) (u x : ι → ℝ) :
    |cosineComparison τ t u V x| ≤ 8*τ^2 := by
  have he : Measurable (fun y => smoothedCosine τ t (V y) x) :=
    measurable_pair_evaluation (measurable_smoothedCosine τ t) hV (measurable_const (a := x))
  refine (abs_sub _ _).trans ((add_le_add (smoothedCosine_bound τ t u x)
    (auxiliary_mean_bound (normalVector ι) he (fun _ => smoothedCosine_bound _ _ _ _))).trans_eq ?_)
  ring

theorem measurable_cosineComparison_fixed (hV : Measurable V) (τ t : ℝ) (u : ι → ℝ) :
    Measurable (cosineComparison τ t u V) := by
  rw [cosineComparison_eq hV]
  exact ((measurable_smoothedCosine τ t).comp (measurable_const.prodMk measurable_fst) |>.sub
    ((measurable_smoothedCosine τ t).comp ((hV.comp measurable_snd).prodMk measurable_fst))).stronglyMeasurable.integral_prod_right'.measurable

theorem centeredComparison_bound (hV : Measurable V) (τ t : ℝ) (u x : ι → ℝ) :
    |centeredComparison τ t u V x| ≤ 16*τ^2 := by
  have hh := auxiliary_mean_bound (normalVector ι) (measurable_cosineComparison_fixed hV τ t u)
    (cosineComparison_bound hV τ t u)
  exact (abs_sub _ _).trans ((add_le_add (cosineComparison_bound hV τ t u x) hh).trans_eq (by ring))

end FPP3
