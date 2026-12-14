module

public import FPP3.Prism.MarkIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing conditional variances over overlapping dyadic intervals
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

theorem exposure_band_sum (H : ℕ → ℝ) {M : ℝ} (h : ∀ k, 0 ≤ H k ∧ H k ≤ M)
    (K d : ℕ) :
    (∑ k ∈ Finset.range K, (H (k+d) - H k)) ≤ d*M := by
  have he (k : ℕ) : H (k+d) - H k =
      ∑ i ∈ Finset.range d, (H (k+i+1) - H (k+i)) := by
    simpa only [← Nat.add_assoc,Nat.add_zero] using
      (Finset.sum_range_sub (fun i => H (k+i)) d).symm
  simp_rw [he]
  rw [Finset.sum_comm]
  have hi (i : ℕ) (_ : i ∈ Finset.range d) :
      (∑ k ∈ Finset.range K, (H (k+i+1) - H (k+i))) ≤ M := by
    have hh := Finset.sum_range_sub (fun k => H (k+i)) K
    simp only [Nat.add_right_comm _ 1 i] at hh
    rw [hh]
    exact sub_le_self _ (h _).1 |>.trans (h _).2
  simpa only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] using Finset.sum_le_sum hi

theorem scaledVariance_band (hp : 0 < p) (hp' : p ≤ 1) (k : ℕ) {d : ℕ} (hd : 0 < d) :
    0 < p*exposureVariance k ∧ p*exposureVariance k ≤ 1 ∧
    p*exposureVariance (k+d) ≤ p*exposureVariance k ∧
    0 < p*exposureVariance (k+d) ∧ p*exposureVariance (k+d) < 1 := by
  have hk := (scaledVariance_bounds hp.le hp' k).2
  have hs : exposureVariance (k+d) < exposureVariance k := by
    unfold exposureVariance
    exact one_div_lt_one_div_of_lt (by positivity)
      (pow_lt_pow_right₀ (by norm_num) (Nat.lt_add_of_pos_right hd))
  have hh := mul_lt_mul_of_pos_left hs hp
  exact ⟨by unfold exposureVariance; positivity,hk,hh.le,
    by unfold exposureVariance; positivity,hh.trans_le hk⟩

theorem sampled_mark_variation (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (K : ℕ) {d : ℕ} (hd : 0 < d) :
    (∑ k ∈ Finset.range K, markIncrement μ U C A
      (p*exposureVariance k) (p*exposureVariance (k+d)) q F) ≤
      d * (∫ w, q w * F w^2 ∂μ) := by
  let H := fun k => meanMarkEnergy μ U C A (p*exposureVariance k) q F
  have hh (k : ℕ) : 0 ≤ H k ∧ H k ≤ (∫ w, q w * F w^2 ∂μ) := by
    have hk := (scaledVariance_bounds hp.le hp' k).2
    have hk' : 0 < p*exposureVariance k := by unfold exposureVariance; positivity
    refine ⟨?_,meanMarkEnergy_le hμ hU C A hk' hk hq hf hL hb⟩
    exact integral_nonneg fun w =>
      mul_nonneg ((bridgeLikelihood_unit U C A _ hq).2 w).1 (sq_nonneg _)
  refine le_trans (le_of_eq ?_) (exposure_band_sum H hh K d)
  refine Finset.sum_congr rfl fun k _ => ?_
  obtain ⟨h0,h1,h2,h3,h4⟩ := scaledVariance_band hp hp' k hd
  exact markIncrement_eq hμ hU C A h0 h1 h2 h3 h4 hq hf hL hb

end FPP3
