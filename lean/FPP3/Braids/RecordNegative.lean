module

public import FPP3.Braids.LimitNegative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform negative tail at near records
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {F G : RationalField → ℝ}

theorem ScaleLimit.origin_failure (h : ScaleLimit ρ μₙ μ) {θ : ℕ → ℝ}
    (ht : Tendsto θ atTop (𝓝 0))
    (hf : ∀ n : ℕ, (μₙ n : Measure RationalField).real (belowOrigin i (-(θ n))) < θ n)
    (hv : 0 < v) : (μ : Measure RationalField) (belowOrigin i (-v)) = 0 := by
  apply le_antisymm _ bot_le
  refine le_of_forall_gt_imp_ge_of_dense fun ε hε => ?_
  have he : Tendsto (fun n => ENNReal.ofReal (θ n)) atTop (𝓝 0) := by
    simpa only [ENNReal.ofReal_zero] using ENNReal.tendsto_ofReal ht
  apply h.open_bound (belowOrigin_open i _)
  filter_upwards [ht.eventually (ge_mem_nhds hv),he.eventually (ge_mem_nhds hε)] with n hv' hε'
  have hu := ENNReal.ofReal_le_ofReal (hf n).le
  rw [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hu
  exact (measure_mono (fun _ hx => lt_of_lt_of_le hx (neg_le_neg hv'))).trans (hu.trans hε')

theorem record_negative (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ c p : ℝ, 0 < c ∧ 0 < p ∧ ∀ ν : ProbabilityMeasure RationalField,
      RecordModel ν ρ → p ≤ (ν : Measure RationalField).real (belowOrigin unitStep (-c)) := by
  by_contra hn
  push Not at hn
  let θ (n : ℕ) := 1/((n:ℝ)+1)
  have he (n : ℕ) : 0 < θ n := by unfold θ; positivity
  choose μₙ hm hh using fun n => hn (θ n) (θ n) (he n) (he n)
  obtain ⟨φ,μ,hφ,hμ⟩ := scaled_subsequence hρ hr (μₙ := μₙ) (fun n => (hm n).1)
  have hg : ScaleLimit ρ (μₙ ∘ φ) μ :=
    ⟨hρ,hr,fun n => (hm (φ n)).1,hμ⟩
  obtain ⟨c,hc,hc'⟩ := hg.negative (fun n => (hm (φ n)).2)
  have ht : Tendsto θ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  exact hc'.ne' (hg.origin_failure (ht.comp hφ.tendsto_atTop) (fun n => hh (φ n)) hc)

end FPP3
