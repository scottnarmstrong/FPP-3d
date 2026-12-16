module

public import FPP3.Indices.Extremes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The sharp slopes are unchanged by bounded errors
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {G : ℝ → ℝ} {A m : ℝ → ℝ}

theorem HasUpperSlope.transfer (h : HasUpperSlope F b)
    (hD : 0 ≤ D) (herr : ∀ᶠ x in atTop, |G x - F x| ≤ D) : HasUpperSlope G b := by
  obtain ⟨S,hS⟩ := eventually_atTop.mp herr
  obtain ⟨T,C,hC,h⟩ := h
  refine ⟨max S T,C+2*D,by positivity,?_⟩
  intro x y hx hxy
  have hs := (le_max_left _ _).trans hx
  linarith only [h _ _ ((le_max_right _ _).trans hx) hxy,
    (abs_le.mp (hS _ hs)).1,(abs_le.mp (hS _ (hs.trans hxy))).2]

theorem SharpSlope.transfer (h : SharpSlope F κ)
    (hD : 0 ≤ D) (herr : ∀ᶠ x in atTop, |G x - F x| ≤ D) : SharpSlope G κ := by
  refine ⟨fun b hb => (h.1 b hb).transfer hD herr,?_⟩
  exact fun b hb hg => h.2 _ hb (hg.transfer hD
    (herr.mono fun _ h => by rwa [abs_sub_comm]))

theorem log_profile_difference
    (hA : ∀ᶠ t in atTop, 0 < A t) (ha : 0 < a)
    (hh : ∀ᶠ t in atTop, m t / A t ∈ Ioo a b) :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ᶠ x in atTop, |logProfile m x - logProfile A x| ≤ D := by
  refine ⟨|log a| + |log b|,by positivity,?_⟩
  filter_upwards [tendsto_exp_atTop.eventually hA,tendsto_exp_atTop.eventually hh] with x hx h
  have he := ha.trans h.1
  have hm : 0 < m (exp x) := by simpa only [zero_mul] using (lt_div_iff₀ hx).mp he
  rw [logProfile,logProfile,← log_div hm.ne' hx.ne']
  exact abs_le.mpr
    ⟨by linarith only [log_le_log ha h.1.le,neg_le_abs (log a),abs_nonneg (log b)],
      by linarith only [log_le_log he h.2.le,le_abs_self (log b),abs_nonneg (log a)]⟩

end FPP3
