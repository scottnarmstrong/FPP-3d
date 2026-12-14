module

public import FPP3.Prism.Shape
public import FPP3.Prism.Typical
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Alignment on a larger window

One simultaneous event suffices for every crossing and selected path.
Its complement has probability smaller than any prescribed fixed power
of the reciprocal of B once B exceeds that power plus two.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem alignment_tail_power {B : ℝ} {m : ℕ} (hm : (m : ℝ) + 2 ≤ B) :
    2 * exp (-(B ^ 2)) ≤ 1 / B ^ m := by
  have hp : 0 < B := by linarith [Nat.cast_nonneg (α := ℝ) m]
  rw [le_div_iff₀ (pow_pos hp _)]
  rw [← log_le_log_iff (by positivity) zero_lt_one, log_mul (by positivity) (pow_pos hp _).ne',
    log_mul (by norm_num) (exp_pos _).ne', log_exp, log_pow, log_one]
  have hl := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos hp) (Nat.cast_nonneg m)
  have hh := mul_le_mul_of_nonneg_right hm hp.le
  linarith only [hl,hh,hm,Nat.cast_nonneg (α := ℝ) m, log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)]

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem aligned_trip_event (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε W : ℝ}, B₀ ≤ B → 1 + log (2 + n) ≤ B →
      B ^ 800 ≤ n → 0 ≤ ε → ε ≤ 1 / n → B ^ 5 ≤ W →
      ∃ G : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet G ∧ μ.real Gᶜ ≤ 2 * exp (-(B ^ 2)) ∧
        ∀ ν ∈ G, ∀ γ : RectifiableCurve (Pt 2), γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ →
          NearCurve (convolutionDensity f σ ν) ε γ →
          Aligned γ W (a / (4 * b)) (a / (8 * b)) := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  obtain ⟨C,ε₀,hC,hε₀,_,h⟩ :=
    convolution_alignment hμ hrad hs hσ ha hb (show 0 < a / (8 * b) by positivity)
  refine ⟨max 100 (max C (1/ε₀)), le_max_left _ _, ?_⟩
  intro n B ε W hB hlog hn hε he hW
  obtain ⟨hB₀,hCB,hεB⟩ := (show 100 ≤ B ∧ C ≤ B ∧ 1/ε₀ ≤ B by simpa using hB)
  have hB₁ : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB₁
  have hBn := (le_self_pow₀ hB₁ (show 800 ≠ 0 by decide)).trans hn
  have hn' := hB₁.trans hBn
  have he' : ε ≤ ε₀ := he.trans ((div_le_iff₀ (zero_lt_one.trans_le hn')).mpr (by
    rw [mul_comm]
    exact (div_le_iff₀ hε₀).mp (hεB.trans hBn)))
  obtain ⟨E,hE,hpE,hg⟩ := h hn' hp
  refine ⟨Eᶜ,hE.compl,by rw [compl_compl]; exact hpE, ?_⟩
  intro ν hν γ h0 h1 hγ
  refine aligned_mono (hg ν hν hε he' γ h0 h1 hγ) (le_trans ?_ hW)
  have hl : 0 ≤ log (2+n) := log_nonneg (by linarith)
  refine (mul_le_mul hCB (pow_le_pow_left₀ (mul_nonneg hl hp.le)
    (mul_le_mul_of_nonneg_right (show log (2+n) ≤ B by linarith) hp.le) 2)
    (sq_nonneg _) hp.le).trans_eq ?_
  ring

end FPP3
