module

public import FPP3.Indices.Extremes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# What equality of the two indices implies for the original metric
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A : ℝ → ℝ} {M c α β : ℝ}

theorem AxisPowers.increments (h : AxisPowers A M c α β) (hM : 1 ≤ M) (hc : 0 < c)
    (hl : lowerIndex A = κ) (hu : upperIndex A = κ) (hε : 0 < ε) :
    ∃ T C : ℝ, 0 ≤ C ∧ ∀ x y, T ≤ x → T ≤ y →
      |logProfile A y - logProfile A x - κ * (y-x)| ≤ ε * |y-x| + C := by
  have ha : α ∈ lowerPowers A :=
    ⟨M,c,hM,hc,fun m n hm hmn => (h m hm n hmn).2.1⟩
  have hb : β ∈ upperPowers A :=
    ⟨M,c⁻¹,hM,inv_pos.mpr hc,fun m n hm hmn => (h m hm n hmn).2.2⟩
  have hA (t : ℝ) (ht : M ≤ t) := h.positive ht
  have hlow : κ - ε < sSup (lowerPowers A) := by
    change κ - ε < lowerIndex A
    rw [hl]
    linarith
  have hhigh : sInf (upperPowers A) < κ + ε := by
    change upperIndex A < κ + ε
    rw [hu]
    linarith
  obtain ⟨a,ha,ha'⟩ := exists_lt_of_lt_csSup ⟨α,ha⟩ hlow
  obtain ⟨b,hb,hb'⟩ := exists_lt_of_csInf_lt ⟨β,hb⟩ hhigh
  obtain ⟨S,C,hC,h₁⟩ := ((lower_slope_iff hM hA).mp ha).mono (neg_le_neg ha'.le)
  obtain ⟨T,D,hD,h₂⟩ := ((upper_slope_iff hM hA).mp hb).mono hb'.le
  have hh (x y) (hx : max S T ≤ x) (hxy : x ≤ y) :
      |logProfile A y - logProfile A x - κ*(y-x)| ≤ ε*|y-x| + (C+D) := by
    rw [abs_of_nonneg (sub_nonneg.mpr hxy)]
    apply abs_le.mpr
    exact ⟨by linarith only [h₁ x y ((le_max_left _ _).trans hx) hxy,hD],
      by linarith only [h₂ x y ((le_max_right _ _).trans hx) hxy,hC]⟩
  refine ⟨max S T,C+D,add_nonneg hC hD,?_⟩
  intro x y hx hy
  rcases le_total x y with hxy | hyx
  · exact hh _ _ hx hxy
  rw [← abs_neg,show -(logProfile A y - logProfile A x - κ*(y-x)) =
    logProfile A x - logProfile A y - κ*(x-y) by ring,abs_sub_comm y x]
  exact hh _ _ hy hyx

theorem AxisPowers.every_center (h : AxisPowers A M c α β) (hM : 1 ≤ M) (hc : 0 < c)
    (hl : lowerIndex A = κ) (hu : upperIndex A = κ)
    {p : ℕ → ℝ} (hp : Tendsto p atTop atTop) : SlopeCenters (logProfile A) κ p := by
  refine ⟨hp,?_⟩
  intro ε hε
  obtain ⟨T,C,hC,hb⟩ := h.increments hM hc hl hu hε
  refine ⟨C,hC,fun t => ?_⟩
  filter_upwards [hp.eventually (eventually_ge_atTop T),
    hp.eventually (eventually_ge_atTop (T-t))] with n hn hn'
  simpa only [add_sub_cancel_left] using hb (p n) (p n+t) hn (by linarith only [hn'])

end FPP3
