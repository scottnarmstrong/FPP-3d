module

public import FPP3.Braids.RefreshTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A second-moment bound for each resampling increment
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}
open IsotropicVariance.Infra.EfronStein
variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    {P : Measure Ω} {Q₀ : Measure Ξ} {U : Ω → ℝ}

theorem tail_second_moment [IsProbabilityMeasure P] (hK : 0 < K) (hC : 1 ≤ C)
    (hm : Measurable U)
    (h : ∀ v : ℝ, 0 ≤ v → P.real {ω | K * (1+v) < |U ω|} ≤ C*exp (-v)) :
    IntegralBound P (fun ω => (U ω)^2) ((4*K)^2 * tailMoment C) := by
  have hm' : Measurable (fun ω => |U ω|) := continuous_abs.measurable.comp hm
  have hh := tail_moment hK hC hm' h
  refine (hh.mul_left (sq_nonneg (4*K))).mono (hm.pow_const 2) (fun _ => sq_nonneg _)
    (ae_of_all _ fun ω => ?_)
  have hu : |U ω|/(4*K) ≤ exp (|U ω|/(4*K)) :=
    (le_add_of_nonneg_right zero_le_one).trans (add_one_le_exp _)
  have he := (div_le_iff₀ (by positivity)).mp hu
  have hg := pow_le_pow_left₀ (abs_nonneg _) he 2
  rw [sq_abs,mul_pow,← Real.exp_nat_mul] at hg
  push_cast at hg
  rw [show 2 * (|U ω|/(4*K)) = |U ω|/(2*K) by field_simp; ring] at hg
  exact hg.trans_eq (mul_comm _ _)

noncomputable def refreshCoefficient (A : ℝ) : ℝ := (4*rowAmplitude A)^2 * tailMoment 10000

theorem refreshCoefficient_pos (hA : 0 ≤ A) : 0 < refreshCoefficient A := by
  have hh := rowAmplitude_pos hA
  unfold refreshCoefficient tailMoment
  positivity

theorem refresh_energy (h : ScaledModel ν ρ) (ht : UniformRowTail ρ A)
    (hτ : UnitSteps τ N) (hA : 0 ≤ A) (i : Fin N) :
    (∫ F, ∫ X, (rowPrice τ F - rowPrice τ (Function.update F i X))^2 ∂slabLaw ν τ N i
      ∂Measure.pi (slabLaw ν τ N)) ≤ refreshCoefficient A * (log N+32)^2 := by
  have hN := Nat.zero_lt_of_lt i.isLt
  have hn := log_nonneg (by exact_mod_cast hN : (1:ℝ) ≤ N)
  have he := rowAmplitude_pos hA
  have hh := tail_second_moment (show 0 < rowAmplitude A*(log N+32) by positivity)
    (by norm_num : (1:ℝ) ≤ 10000) (refreshGap_measurable τ i)
    (fun _ hv => refresh_tail h ht hτ hA hv i)
  refine (integral_prod _ hh.1).symm.trans_le (hh.2.trans_eq ?_)
  unfold refreshCoefficient
  ring

end FPP3
