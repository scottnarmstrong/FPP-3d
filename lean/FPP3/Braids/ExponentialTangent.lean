module

public import FPP3.Braids.IncrementSum
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential lower bound from a one-sided expectation estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}

theorem exponential_tangent {A : Ω → ℝ} (hA : Integrable A P)
    (hc : c ≤ ∫ ω, A ω ∂P) :
    ENNReal.ofReal (exp c) ≤ ∫⁻ ω, ENNReal.ofReal (exp (A ω)) ∂P := by
  let G := fun ω => (A ω - c + 1) * exp c
  have hg : Integrable G P := ((hA.sub (integrable_const c)).add (integrable_const 1)).mul_const _
  have hsub : Integrable (fun ω => A ω-c) P := hA.sub (integrable_const c)
  have hh : exp c ≤ ∫ ω, G ω ∂P := by
    unfold G
    rw [integral_mul_const,integral_add hsub (integrable_const _),
      integral_sub hA (integrable_const _),integral_const,integral_const,
      probReal_univ,one_smul,one_smul]
    exact le_mul_of_one_le_left (exp_pos _).le (by linarith only [hc])
  have hi : Integrable (fun ω => max (G ω) 0) P := hg.pos_part
  have he := hh.trans (integral_mono hg hi (fun _ => le_max_left _ _))
  refine (ENNReal.ofReal_le_ofReal he).trans ?_
  rw [ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => le_max_right _ _)]
  refine lintegral_mono (fun ω => ENNReal.ofReal_le_ofReal (max_le ?_ (exp_pos _).le))
  refine (mul_le_mul_of_nonneg_right (Real.add_one_le_exp (A ω-c)) (exp_pos c).le).trans_eq ?_
  rw [← Real.exp_add,sub_add_cancel]

end FPP3
