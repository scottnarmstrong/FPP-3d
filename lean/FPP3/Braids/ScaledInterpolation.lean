module

public import FPP3.Braids.UniformStepTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform space-time control for the rescaled laws
-/

public section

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

theorem RegularField.tendsto (hX : RegularField X) (hab : a < b)
    (hτ : Tendsto (fun n => (τ n:ℝ)) atTop (𝓝 (a:ℝ)))
    (hυ : Tendsto (fun n => (υ n:ℝ)) atTop (𝓝 (b:ℝ))) (x y : BraidSpace) :
    Tendsto (fun n => rationalCost X (τ n) (υ n) x y) atTop (𝓝 (rationalCost X a b x y)) := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  obtain ⟨η,hη,hh⟩ := rational_modulus hX.2.1 hX.1 (hX.2.2 (a-1) (b+1))
    (max ‖x‖ ‖y‖) (half_pos ht) (half_pos hε)
  have h₁ : ((a-1:ℚ):ℝ) < (a:ℝ) := by exact_mod_cast sub_one_lt a
  have h₂ : (b:ℝ) < ((b+1:ℚ):ℝ) := by exact_mod_cast lt_add_one b
  filter_upwards [hτ.eventually (lt_mem_nhds h₁),hυ.eventually (gt_mem_nhds h₂),
    (hυ.sub hτ).eventually (lt_mem_nhds (half_lt_self ht)),
    Metric.tendsto_nhds.mp hτ η hη,Metric.tendsto_nhds.mp hυ η hη] with n hl hr hs hp hq
  have hl' : a-1 ≤ τ n := by exact_mod_cast le_of_lt hl
  have hr' : υ n ≤ b+1 := by exact_mod_cast le_of_lt hr
  have hx := le_max_left ‖x‖ ‖y‖
  have hy := le_max_right ‖x‖ ‖y‖
  rw [Real.dist_eq]
  refine lt_of_le_of_lt (hh a b (τ n) (υ n) (sub_one_lt _).le
    (lt_add_one _).le (half_lt_self ht).le hl' hr' (le_of_lt hs)
    x y x y hx hy hx hy ?_ ?_ ?_ ?_) (half_lt_self hε)
  · rw [← Real.dist_eq,dist_comm]; exact hp.le
  · rw [← Real.dist_eq,dist_comm]; exact hq.le
  · exact (dist_self _).le.trans hη.le
  · exact (dist_self _).le.trans hη.le

theorem ScaledModel.time_continuous (h : ScaledModel ν ρ) : RationalTimeContinuous ν := by
  intro a b hab τ υ hτ hυ x y
  refine tendstoInMeasure_of_tendsto_ae ?_ (h.1.mono fun _ hX => hX.tendsto hab hτ hυ x y)
  intro n
  by_cases hn : τ n < υ n
  · exact (rationalCost_continuous hn x y).measurable.aestronglyMeasurable
  simp only [rationalCost,dite_eq_right hn]
  exact aestronglyMeasurable_const

theorem uniform_interpolation (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ o : ℚ, ∀ v : ℝ, 0 ≤ v →
        (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ρ C v} ≤
          5000*exp (-v) := by
  obtain ⟨C,hC,hh⟩ := uniform_step_tail hρ hr
  refine ⟨C,hC,fun _ hν o _ hv => rational_interpolation_tail (hh _ hν) hν.time_continuous
    (hν.1.mono fun _ hX => hX.1) hρ (by linarith) hC.le o hv⟩

end FPP3
