module

public import FPP3.Prism.Overlap
public import FPP3.Prism.BudgetAlignment
public import FPP3.Prism.PlaneRange
public import FPP3.Prism.PlaneCap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Collision energy on the full integer range
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem budget_tolerance {n B c : ℝ} (hc : 0 < c) (hB : 1 ≤ B)
    (hC : 1 / c ≤ B) (hn : B ^ 800 ≤ n) :
    1 / n ≤ c / √(B ^ 4) ∧ 1 / n ≤ c := by
  have hp := zero_lt_one.trans_le hB
  have hn' := (pow_pos hp _).trans_le hn
  have hh : √(B ^ 4) = B ^ 2 := by rw [show 4 = 2 * 2 by decide, pow_mul, sqrt_sq (sq_pos_of_pos hp).le]
  rw [hh, div_le_div_iff₀ hn' (sq_pos_of_pos hp), one_mul, div_le_iff₀ hn']
  have hu : B ^ 2 ≤ c * n := by
    refine (div_le_iff₀' hc).mp ?_
    rw [← mul_one_div]
    refine (mul_le_mul_of_nonneg_left hC (sq_nonneg _)).trans ?_
    rw [← pow_succ]
    exact (pow_le_pow_right₀ hB (by decide)).trans hn
  exact ⟨hu, (one_le_pow₀ hB).trans hu⟩

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem budget_overlap (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, ∀ {n B ε u : ℝ} {M : ℕ} (Γ : ℕ → RectifiableCurve (Pt 2))
      (s : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 100 ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      0 ≤ ε → ε ≤ 1 / n → 0 < u → u ≤ 1 → (b * n + ε) / a ≤ u * M →
      Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
      (∑ i ∈ planeIndices n, positionEnergy μ
        (fun ν => crossingCode M u (planeStart n + i) (Γ (s ν))) (planeStart n + i) 12) ≤
        2 * B * (B ^ 4) ^ 2 *
          (1 + variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ) := by
  obtain ⟨c, C, R, hc, _, _, h⟩ := crossing_overlap hμ hp hrad hs hI hσ ha hb hd
  refine ⟨max (max (1 / c) C) R, ?_⟩
  intro n B ε u M Γ s h₀ hB hlog hn hε he hu hu' hM hm hxy hnear
  obtain ⟨h₁, hR⟩ := max_le_iff.mp h₀
  obtain ⟨hc', hC⟩ := max_le_iff.mp h₁
  obtain ⟨hn', _, hA, hk⟩ := plane_margin hB hn
  have hn₁ : 1 ≤ n := by linarith
  have hB₁ : 1 ≤ B := by linarith
  have hr := log_radius hR (zero_le_one.trans hB₁)
    (add_nonneg zero_le_one (log_nonneg (by linarith : 1 ≤ 2 + n))) hlog
  have ht := he.trans (budget_tolerance hc hB₁ hc' hn).1
  have hv : 12 ≤ 2 * B ^ 4 := by linarith [le_self_pow₀ hB₁ (by decide : 4 ≠ 0)]
  have hs₀ : planeIndices n ⊆ Finset.range (planeCount n) := Finset.Subset.refl _
  have hu₀ := hu'.trans (one_le_pow₀ hB₁ (n := 4))
  have hh := fun (τ : ℝ) (hτ : |τ| = 1) =>
    h Γ s hn₁ hr hτ hε ht hu hu₀ hM hs₀ hA hk hv hm hxy hnear
  unfold positionEnergy
  rw [Finset.sum_add_distrib, mul_assoc (2 : ℝ), mul_assoc (2 : ℝ), two_mul (B * _ * _)]
  have hmul := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hC (sq_nonneg (B ^ 4)))
    (add_nonneg zero_le_one (variance_nonneg
      (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ))
  exact add_le_add ((hh 1 (by simp)).trans hmul) ((hh (-1) (by simp)).trans hmul)

end FPP3
