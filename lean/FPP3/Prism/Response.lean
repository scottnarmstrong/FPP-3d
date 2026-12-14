module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.Linarith

/-!
# Uniform response to a shift of the Gaussian field

A fixed sign works for every crossing group. Truncating the displacement
before using the mean value theorem keeps the derivative on a compact set.
-/

public section

open Set

namespace FPP3

/-- A downward shift of a strictly increasing response. -/
theorem increasing_response_gain {σ : ℝ → ℝ} (hc : ContDiff ℝ 2 σ)
    (hd : ∀ z, 0 < deriv σ z) {R : ℝ} (hR : 0 ≤ R) :
    ∃ c : ℝ, 0 < c ∧ ∀ x t δ : ℝ, |x| ≤ R → 0 < δ → δ ≤ 1 → δ ≤ t →
      c * δ + σ (x - t) ≤ σ x := by
  obtain ⟨s, _, hmin⟩ := isCompact_Icc.exists_isMinOn
    (s := Icc (-R - 1) R) (nonempty_Icc.mpr (by linarith)) (hc.continuous_deriv (by decide)).continuousOn
  refine ⟨deriv σ s, hd s, fun x t δ hx hδ hδ' ht => ?_⟩
  obtain ⟨z, hz, he⟩ := exists_deriv_eq_slope σ (sub_lt_self x hδ)
    hc.continuous.continuousOn (hc.differentiable (by decide)).differentiableOn
  rw [sub_sub_cancel, eq_div_iff hδ.ne'] at he
  have hz' : z ∈ Icc (-R - 1) R :=
    ⟨(sub_le_sub (abs_le.mp hx).1 hδ').trans hz.1.le, hz.2.le.trans (abs_le.mp hx).2⟩
  have hl := mul_le_mul_of_nonneg_right (hmin hz') hδ.le
  exact (add_le_add (hl.trans_eq he)
    ((strictMono_of_deriv_pos hd).monotone (sub_le_sub_left ht x))).trans_eq (sub_add_cancel _ _)

/-- The direction and the slope lower bound are independent of the test bump. -/
theorem response_gain {σ : ℝ → ℝ} (hc : ContDiff ℝ 2 σ)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) {R : ℝ} (hR : 0 ≤ R) :
    ∃ d c : ℝ, d ^ 2 = 1 ∧ 0 < c ∧ (∀ x t : ℝ, 0 ≤ t → σ (x - d * t) ≤ σ x) ∧
      ∀ x t δ : ℝ, |x| ≤ R → 0 < δ → δ ≤ 1 → δ ≤ t → c * δ + σ (x - d * t) ≤ σ x := by
  rcases hd with hd|hd
  · obtain ⟨c, hc', hg⟩ := increasing_response_gain hc hd hR
    refine ⟨1, c, one_pow _, hc', ?_, by simpa only [one_mul] using hg⟩
    exact fun x t ht => (strictMono_of_deriv_pos hd).monotone (sub_le_self _ (by simpa using ht))
  · let τ := fun x => σ (-x)
    have hτ : ContDiff ℝ 2 τ := hc.comp contDiff_neg
    have hτ' (x : ℝ) : 0 < deriv τ x := by
      have hh := ((hc.differentiable (by decide) (-x)).hasDerivAt.comp x
        (hasDerivAt_id' x).neg).deriv
      change deriv τ x = deriv σ (-x) * -1 at hh
      rw [hh, mul_neg_one]
      exact neg_pos.mpr (hd _)
    obtain ⟨c, hc', hg⟩ := increasing_response_gain hτ hτ' hR
    refine ⟨-1, c, by norm_num, hc', ?_, ?_⟩
    · intro x t ht
      rw [neg_one_mul, sub_neg_eq_add]
      exact (strictAnti_of_deriv_neg hd).antitone (le_add_of_nonneg_right ht)
    intro x t δ hx hδ hδ' ht
    simpa only [τ, neg_sub, sub_neg_eq_add, add_comm t, neg_neg, neg_one_mul] using
      hg (-x) t δ (by rwa [abs_neg]) hδ hδ' ht

end FPP3
