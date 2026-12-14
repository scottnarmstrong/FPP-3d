module

public import FPP3.Prism.ArrayMismatch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the cost of moving the cosine tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

theorem array_plane_mismatch (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n)
    {η : ℝ} (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1)
    {T : ℝ} (hT : 0 < T) :
    abs (planeMismatch (lastRow n B η) (arrayTests μ f σ a b s n B U Γ sel T)) ≤
      4*T*(totalRegret μ f σ a b s n B U Γ sel (lastRow n B η)) +
        8*T^2*((lastRow n B η : ℝ)/log n^100) := by
  obtain ⟨hn₀,hK,hB,_,hb₁,_⟩ := row_scale_bounds hn hL hlog hBn
  let J := lastRow n B η
  let R := rowRegret μ f σ a b s n B U Γ sel
  have hd (j) (hj : j ∈ Finset.range J) (k) (hk : k ∈ exposureLevels n) :
      (↑(2*rowRadius n j k) : ℝ)/(planeIndices n).card ≤ 1/log n ^ 100 := by
    obtain ⟨_,hr,_⟩ := rowRadius_bounds hn hL hB hBn hη hη' (Finset.mem_range.mp hj).le hk
    push_cast
    rw [mul_comm]
    exact plane_loss hn₀ hL hB hBn (Nat.cast_nonneg _) hr
      ((show 2 ≤ B by linarith).trans (le_self_pow₀ hb₁ (by decide)))
  have he (j) (hj : j ∈ Finset.range J) := cosine_row_mismatch μ hf hσ ha hb U s Γ hsel
    hn₀ hK hb₁ hT j (hd j hj)
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum he).trans ?_)
  rw [Finset.sum_add_distrib,← Finset.mul_sum,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  refine add_le_add (mul_le_mul_of_nonneg_left ?_ (by positivity)) (le_of_eq ?_)
  · change (∑ j ∈ Finset.range J, R j) ≤ ∑ j ∈ Finset.range (J+1), R j
    rw [Finset.sum_range_succ]
    exact le_add_of_nonneg_right (rowRegret_nonneg μ f σ a b s n B U Γ sel J)
  unfold J
  ring

end FPP3
