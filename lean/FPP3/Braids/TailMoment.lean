module

public import FPP3.Braids.IntegralBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform exponential moment from the shifted exponential tail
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U V : Ω → ℝ}

noncomputable def tailOffset (C : ℝ) : ℝ := 2+log C

noncomputable def tailMoment (C : ℝ) : ℝ := exp (tailOffset C/2) * 2

theorem shifted_tail [IsProbabilityMeasure P] (hK : 0 < K) (hC : 1 ≤ C)
    (h : ∀ v : ℝ, 0 ≤ v → P.real {ω | K * (1+v) < U ω} ≤ C*exp (-v))
    (ht : 0 < t) :
    P {ω | t ≤ max (U ω / K - tailOffset C) 0} ≤ ENNReal.ofReal (exp (-t)) := by
  have he := log_nonneg hC
  have hv : 0 ≤ t+log C := by positivity
  have hh := h _ hv
  rw [neg_add,exp_add,exp_neg (log _),exp_log (zero_lt_one.trans_le hC),
    mul_left_comm,mul_inv_cancel₀ (zero_lt_one.trans_le hC).ne',mul_one] at hh
  have hg := ENNReal.ofReal_le_ofReal hh
  rw [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hg
  refine (measure_mono ?_).trans hg
  intro ω hω
  have hu := (le_max_iff.mp hω).resolve_right (not_le_of_gt ht)
  rw [tailOffset] at hu
  have hj : 1 + (t+log C) < U ω / K := by linarith
  exact (mul_comm _ _).trans_lt ((lt_div_iff₀ hK).mp hj)

theorem tail_moment [IsProbabilityMeasure P] (hK : 0 < K) (hC : 1 ≤ C)
    (hm : Measurable U)
    (h : ∀ v : ℝ, 0 ≤ v → P.real {ω | K * (1+v) < U ω} ≤ C*exp (-v)) :
    IntegralBound P (fun ω => exp (U ω / (2*K))) (tailMoment C) := by
  let G (ω : Ω) := max (U ω / K - tailOffset C) 0
  have hg : Measurable G :=
    ((hm.div_const K).sub measurable_const).max measurable_const
  have he := lintegral_exp_half_le_two hg.aemeasurable
    (ae_of_all _ (fun ω => le_max_right _ _)) (fun _ ht => shifted_tail hK hC h ht)
  have hi : IntegralBound P (fun ω => exp (G ω / 2)) 2 := by
    refine IntegralBound.from_lintegral (hg.div_const 2).exp (fun _ => (exp_pos _).le)
      (by norm_num) ?_
    simpa using he
  refine (hi.mul_left (exp_pos (tailOffset C / 2)).le).mono
    (hm.div_const _).exp (fun _ => (exp_pos _).le) (ae_of_all _ fun ω => ?_)
  change exp (U ω / (2*K)) ≤ exp (tailOffset C / 2) * exp (G ω / 2)
  rw [← exp_add,exp_le_exp,mul_comm 2 K,← div_div]
  linarith only [show U ω / K - tailOffset C ≤ G ω from le_max_left _ _]

end FPP3
