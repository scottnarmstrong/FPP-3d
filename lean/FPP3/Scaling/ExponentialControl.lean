module

public import FPP3.Braids.NonnegativeConvergence
public import FPP3.Braids.ProbabilitySubsequence
public import FPP3.Moments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exponential control through weak limits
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

/-- An exponential bound at scale r. The use of a nonnegative integral
keeps the integrability assertion in the bound. -/
def ExpControl (P : Measure Ω) (X : Ω → ℝ) (r : ℝ) : Prop :=
  (∫⁻ ω, ENNReal.ofReal (exp (|X ω| / r)) ∂P) ≤ 2

theorem expControl_limit (hY : ∀ j, Measurable (Y j))
    (hν : Tendsto (fun j => probabilityLaw P (Y j) (hY j)) atTop (𝓝 ν))
    (hF : Continuous F)
    (h : ∀ᶠ j in atTop, ExpControl P (F ∘ Y j) r) :
    ExpControl (ν : Measure E) F r := by
  let V := fun j => probabilityLaw P (Y j) (hY j)
  have hc : Continuous (fun x => exp (|F x| / r)) :=
    continuous_exp.comp (hF.abs.div_const _)
  have hop (A : Set E) (ho : IsOpen A) :
      (ν : Measure E) A ≤ atTop.liminf (fun j => (V j : Measure E) A) :=
    ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν ho
  have hh := lintegral_le_liminf_lintegral_of_forall_isOpen_measure_le_liminf_measure
    hc (show 0 ≤ (fun x => exp (|F x| / r)) from fun _ => (exp_pos _).le) hop
  refine hh.trans (liminf_le_of_frequently_le (Eventually.frequently ?_))
  filter_upwards [h] with j hj
  change (∫⁻ x, ENNReal.ofReal (exp (|F x| / r)) ∂(P.map (Y j))) ≤ 2
  rw [lintegral_map hc.measurable.ennreal_ofReal (hY j)]
  exact hj

omit [IsProbabilityMeasure P] in
theorem expControl_integrable {X : Ω → ℝ} (hX : Measurable X) (h : ExpControl P X r) :
    Integrable (fun ω => exp (|X ω| / r)) P ∧ (∫ ω, exp (|X ω| / r) ∂P) ≤ 2 := by
  have he : 0 ≤ᵐ[P] (fun ω => exp (|X ω| / r)) := ae_of_all _ fun _ => (exp_pos _).le
  have hm := ((continuous_abs.measurable.comp hX).div_const r).exp.aestronglyMeasurable (μ := P)
  have hs : (∫⁻ ω, ENNReal.ofReal (exp (|X ω| / r)) ∂P) ≤ ENNReal.ofReal 2 := by
    simpa only [ExpControl,ENNReal.ofReal_ofNat] using h
  exact ⟨⟨hm,(hasFiniteIntegral_iff_ofReal he).mpr (hs.trans_lt ENNReal.ofReal_lt_top)⟩,
    (integral_eq_lintegral_of_nonneg_ae he hm).trans_le
      (ENNReal.toReal_le_of_le_ofReal (by norm_num) hs)⟩

theorem abs_pow_le_exp_scaled (hr : 0 < r) (n : ℕ) (x : ℝ) :
    |x|^n ≤ ((n.factorial:ℝ) * r^n) * exp (|x|/r) := by
  have hh := Real.pow_div_factorial_le_exp (|x|/r) (by positivity) n
  have hf : 0 < (n.factorial:ℝ) := by exact_mod_cast n.factorial_pos
  rw [div_pow] at hh
  field_simp at hh
  simpa only [mul_assoc,mul_left_comm,mul_comm] using hh

end FPP3
