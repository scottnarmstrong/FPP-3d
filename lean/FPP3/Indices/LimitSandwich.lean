module

public import FPP3.Indices.LogProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Any exponent of a limit profile is between the two indices
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A B : ℝ → ℝ} {M c α β : ℝ} {L : ℕ → ℝ}

theorem log_power_limit (hC : 0 < C) (b : ℝ) :
    Tendsto (fun t : ℝ => log (C * t^b) / log t) atTop (𝓝 b) := by
  have hh := ((tendsto_const_nhds (x := log C)).div_atTop tendsto_log_atTop).add
    (tendsto_const_nhds (x := b))
  rw [zero_add] at hh
  refine hh.congr' ?_
  filter_upwards [eventually_gt_atTop (1:ℝ)] with t ht
  have hp := zero_lt_one.trans ht
  rw [log_mul hC.ne' (by positivity),log_rpow hp,add_div,
    mul_div_cancel_right₀ _ (log_pos ht).ne']

theorem limit_sandwich (ha : α ∈ lowerPowers A) (hb : β ∈ upperPowers A)
    (hL : Tendsto L atTop atTop)
    (hlim : ∀ t : ℝ, 0 < t → Tendsto (fun j => A (t * L j) / A (L j)) atTop (𝓝 (B t)))
    (hexp : Tendsto (fun t => log (B t) / log t) atTop (𝓝 κ)) :
    α ≤ κ ∧ κ ≤ β := by
  obtain ⟨S,c,_,hc,hlo⟩ := ha
  obtain ⟨T,C,_,hC,hhi⟩ := hb
  have hh (t : ℝ) (ht : 1 < t) : c*t^α ≤ B t ∧ B t ≤ C*t^β := by
    have hu := hlim t (zero_lt_one.trans ht)
    have hcomp : ∀ᶠ j in atTop,
        c*t^α ≤ A (t * L j) / A (L j) ∧ A (t * L j) / A (L j) ≤ C*t^β := by
      filter_upwards [hL.eventually (eventually_ge_atTop S),
        hL.eventually (eventually_ge_atTop T),hL.eventually (eventually_gt_atTop 0)]
        with j hs ht' hj
      have hmn := le_mul_of_one_le_left hj.le ht.le
      simpa only [mul_div_cancel_right₀ _ hj.ne'] using
        And.intro (hlo _ _ hs hmn) (hhi _ _ ht' hmn)
    exact ⟨ge_of_tendsto hu (hcomp.mono fun _ h => h.1),
      le_of_tendsto hu (hcomp.mono fun _ h => h.2)⟩
  constructor
  · apply le_of_tendsto_of_tendsto (log_power_limit hc α) hexp
    filter_upwards [eventually_gt_atTop (1:ℝ)] with t ht
    have hp := zero_lt_one.trans ht
    exact div_le_div_of_nonneg_right (log_le_log (by positivity) (hh t ht).1) (log_pos ht).le
  apply le_of_tendsto_of_tendsto hexp (log_power_limit hC β)
  filter_upwards [eventually_gt_atTop (1:ℝ)] with t ht
  have hp := zero_lt_one.trans ht
  have hpos : 0 < B t := lt_of_lt_of_le (by positivity) (hh t ht).1
  exact div_le_div_of_nonneg_right (log_le_log hpos (hh t ht).2) (log_pos ht).le

end FPP3
