module

public import FPP3.Indices.Increments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Squeezing the original fluctuation exponent from the two indices
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A : ℝ → ℝ} {M c α β : ℝ}

theorem AxisPowers.exponent (h : AxisPowers A M c α β) (hM : 1 ≤ M) (hc : 0 < c)
    (hl : lowerIndex A = κ) (hu : upperIndex A = κ) :
    Tendsto (fun t => log (A t) / log t) atTop (𝓝 κ) := by
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  obtain ⟨T,C,_,hb⟩ := h.increments hM hc hl hu (half_pos hε)
  let D := C + logProfile A T - κ*T - (ε/2)*T
  let E := C - logProfile A T + κ*T - (ε/2)*T
  filter_upwards [eventually_gt_atTop (0:ℝ),
    tendsto_log_atTop.eventually (eventually_gt_atTop (0:ℝ)),
    tendsto_log_atTop.eventually (eventually_ge_atTop T),
    tendsto_log_atTop.eventually (eventually_gt_atTop (D/(ε/2))),
    tendsto_log_atTop.eventually (eventually_gt_atTop (E/(ε/2)))] with t ht ht₀ ht' hD hE
  have hh := hb T (log t) le_rfl ht'
  rw [abs_of_nonneg (sub_nonneg.mpr ht'),
    show logProfile A (log t) = log (A t) by rw [logProfile,exp_log ht]] at hh
  have hd := (div_lt_iff₀ (half_pos hε)).mp hD
  have he := (div_lt_iff₀ (half_pos hε)).mp hE
  unfold D at hd
  unfold E at he
  rw [Real.dist_eq,abs_lt,lt_sub_iff_add_lt,sub_lt_iff_lt_add,
    lt_div_iff₀ ht₀,div_lt_iff₀ ht₀]
  exact ⟨by linarith only [(abs_le.mp hh).1,he],
    by linarith only [(abs_le.mp hh).2,hd]⟩

end FPP3
