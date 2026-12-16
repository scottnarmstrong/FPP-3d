module

public import FPP3.Scaling.ExponentialControl
public import FPP3.Braids.QuadraticAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Convergence of the mean and variance of a continuous observation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {E : Type*} [TopologicalSpace E] [MeasurableSpace E] [BorelSpace E] [PseudoMetrizableSpace E]
    {ν : ProbabilityMeasure E} {Y : ℕ → Ω → E} {F G : E → ℝ} {K r : ℝ}

theorem signed_parts {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {F G : Ω → ℝ}
    (hF : Measurable F) (hG : Integrable G P)
    (h₁ : ∀ x, (max (F x) 0)^2 ≤ G x) (h₂ : ∀ x, (max (-F x) 0)^2 ≤ G x) :
    (∫ x, max (F x) 0 ∂P) - (∫ x, max (-F x) 0 ∂P) = ∫ x, F x ∂P := by
  have hi : Integrable (fun x => max (-F x) 0) P :=
    integrable_quadratic (hF.neg.max measurable_const) hG h₂
  rw [← integral_sub (integrable_quadratic (hF.max measurable_const) hG h₁) hi]
  simp only [max_zero_sub_max_neg_zero_eq_self]

theorem weak_two_moments (hY : ∀ j, Measurable (Y j))
    (hν : Tendsto (fun j => probabilityLaw P (Y j) (hY j)) atTop (𝓝 ν))
    (hF : Continuous F) (hr : 0 < r)
    (h : ∀ᶠ j in atTop, ExpControl P (F ∘ Y j) r) :
    Tendsto (fun j => ∫ ω, F (Y j ω) ∂P) atTop (𝓝 (∫ x, F x ∂(ν : Measure E))) ∧
    Tendsto (fun j => variance (F ∘ Y j) P) atTop (𝓝 (variance F (ν : Measure E))) := by
  let C := ((2:ℕ).factorial:ℝ) * r^2 + ((4:ℕ).factorial:ℝ) * r^4
  let G (x) := C * exp (|F x|/r)
  have hc : 0 ≤ C := by unfold C; positivity
  have hs (x) : (F x)^2 ≤ G x := by
    rw [← sq_abs]
    exact (abs_pow_le_exp_scaled hr 2 _).trans (mul_le_mul_of_nonneg_right
      (le_add_of_nonneg_right (by positivity)) (exp_pos _).le)
  have hq (x) : (F x ^ 2)^2 ≤ G x := by
    rw [← sq_abs (F x),← pow_mul]
    exact (abs_pow_le_exp_scaled hr 4 _).trans (mul_le_mul_of_nonneg_right
      (le_add_of_nonneg_left (by positivity)) (exp_pos _).le)
  have hp (x) : (max (F x) 0)^2 ≤ G x :=
    (sq_le_sq.mpr (by
      rw [abs_of_nonneg (le_max_right _ _)]
      exact max_le (le_abs_self _) (abs_nonneg _))).trans (hs x)
  have hn (x) : (max (-F x) 0)^2 ≤ G x :=
    (sq_le_sq.mpr (by
      rw [abs_of_nonneg (le_max_right _ _)]
      exact max_le (neg_le_abs _) (abs_nonneg _))).trans (hs x)
  obtain ⟨hi,hb⟩ := expControl_integrable hF.measurable (expControl_limit hY hν hF h)
  have hG : Integrable G (ν : Measure E) := hi.const_mul C
  have hG' : (∫ x, G x ∂(ν : Measure E)) ≤ C*2 := by
    unfold G
    rw [integral_const_mul]
    exact mul_le_mul_of_nonneg_left hb hc
  have hV : ∀ᶠ j in atTop, Integrable (fun ω => G (Y j ω)) P ∧
      (∫ ω, G (Y j ω) ∂P) ≤ C*2 := by
    filter_upwards [h] with j hj
    obtain ⟨hi,hb⟩ := expControl_integrable (hF.measurable.comp (hY j)) hj
    refine ⟨hi.const_mul C,?_⟩
    unfold G
    rw [integral_const_mul]
    exact mul_le_mul_of_nonneg_left hb hc
  have hv : TendstoInDistribution Y atTop id (fun _ => P) (ν : Measure E) := by
    refine ⟨fun j => (hY j).aemeasurable,measurable_id.aemeasurable,?_⟩
    have he : (⟨(ν : Measure E).map id,inferInstance⟩ : ProbabilityMeasure E) =
        ν := Subtype.ext Measure.map_id
    rw [he]
    exact hν
  have hpos := nonnegative_convergence hY hv (hF.max continuous_const) (fun _ => le_max_right _ _)
    hp hV hG hG'
  have hneg := nonnegative_convergence hY hv (hF.neg.max continuous_const) (fun _ => le_max_right _ _)
    hn hV hG hG'
  have hmean : Tendsto (fun j => ∫ ω, F (Y j ω) ∂P) atTop (𝓝 (∫ x, F x ∂(ν : Measure E))) := by
    rw [← signed_parts hF.measurable hG hp hn]
    refine (hpos.sub hneg).congr' ?_
    filter_upwards [hV] with j hj
    exact signed_parts (hF.measurable.comp (hY j)) hj.1 (fun _ => hp _) (fun _ => hn _)
  have hsecond := nonnegative_convergence hY hv (hF.pow 2) (fun _ => sq_nonneg _) hq hV hG hG'
  refine ⟨hmean,?_⟩
  have hf := integrable_quadratic (hF.measurable.pow_const 2) hG hq
  rw [variance_eq_sub ((memLp_two_iff_integrable_sq hF.measurable.aestronglyMeasurable).mpr hf)]
  refine (hsecond.sub (hmean.pow 2)).congr' ?_
  filter_upwards [hV] with j hj
  have hy : Measurable (F ∘ Y j) := hF.measurable.comp (hY j)
  exact (variance_eq_sub ((memLp_two_iff_integrable_sq hy.aestronglyMeasurable).mpr
    (integrable_quadratic (hy.pow_const 2) hj.1 (fun _ => hq _)))).symm

end FPP3
