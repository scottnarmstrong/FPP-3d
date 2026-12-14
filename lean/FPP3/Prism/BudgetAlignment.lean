module

public import FPP3.Prism.Shape
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common direction event at the record scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem log_radius {w B C : ℝ} (hC : C ≤ B) (hB : 0 ≤ B)
    (hw : 0 ≤ w) (hw' : w ≤ B) : C * w ^ 3 ≤ B ^ 4 := by
  rw [show B ^ 4 = B * B ^ 3 by ring]
  exact mul_le_mul hC (pow_le_pow_left₀ hw hw' _) (by positivity) hB

theorem budget_alignment (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) :
    ∃ C ε₀ : ℝ, 0 < C ∧ 0 < ε₀ ∧ ε₀ ≤ 1 ∧
    ∀ {n B ε : ℝ} (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
      1 ≤ n → C ≤ B → 1 + log (2 + n) ≤ B → 0 ≤ ε → ε ≤ ε₀ →
      (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
      ∃ F : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet F ∧ μ.real Fᶜ ≤ 2 / n ∧
        ∀ ν ∈ F, Aligned (Γ (s ν)) (B ^ 4) (a / (4 * b)) (a / (8 * b)) := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  obtain ⟨C, ε₀, hC, h₀, h₁, hal⟩ :=
    convolution_alignment hμ hrad hs hσ ha hb (show 0 < a / (8 * b) by positivity)
  refine ⟨C, ε₀, hC, h₀, h₁, ?_⟩
  intro n B ε Γ s hn hCB hB hε he hxy hnear
  have hp := zero_lt_one.trans_le hn
  have hl : 0 < log (2 + n) := log_pos (by linarith)
  obtain ⟨E, hE, hprob, h⟩ := hal hn (sqrt_pos_of_pos hl)
  refine ⟨Eᶜ, hE.compl, ?_, ?_⟩
  · rw [compl_compl]
    rw [sq_sqrt hl.le, exp_neg, exp_log (by positivity), ← div_eq_mul_inv] at hprob
    exact hprob.trans (div_le_div_of_nonneg_left (by positivity) hp (by linarith))
  intro ν hν
  refine aligned_mono (h ν hν hε he _ (hxy (s ν)).1 (hxy _).2 (hnear ν)) ?_
  rw [mul_pow, sq_sqrt hl.le, ← pow_succ]
  exact log_radius hCB (hC.le.trans hCB) hl.le (by linarith)

end FPP3
