module

public import FPP3.Track.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear error cannot pay the quadratic cost of a long excursion
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_coercive (hB : 0 < B) (hR : B ≤ R) (hK : 0 < K) (hA : 0 < A)
    (hc : 9*A*K < B^2) (he : v^2/K ≤ A*(7 + 2*(v/R))) : v ≤ B := by
  by_contra! h
  have hv := hB.trans h
  have h₁ := div_le_div_of_nonneg_left hv.le hB hR
  have h₂ : 1 ≤ v/B := (one_le_div hB).mpr h.le
  have h₃ : v/B ≤ (v/B)^2 := le_self_pow₀ h₂ (by decide)
  have he' : v^2 ≤ 9*A*K*(v/B)^2 := by
    refine ((div_le_iff₀ hK).mp he).trans ?_
    rw [show 9*A*K*(v/B)^2 = A*(9*(v/B)^2)*K by ring]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (by linarith only [h₁,h₂,h₃]) hA.le) hK.le
  have hh := he'.trans_lt (mul_lt_mul_of_pos_right hc
    (by positivity : 0 < (v/B)^2))
  rw [div_pow,mul_div_cancel₀ _ (by positivity)] at hh
  exact lt_irrefl _ hh

theorem TrackScale.coercive (hs : TrackScale W M D r H) :
    9 * (r^2 * D) * (4*(W:ℝ)*(M:ℝ)) < ((W:ℝ)^2*√((M:ℝ)*D))^2 := by
  have hw := hs.pos
  have hm : 0 < (M:ℝ) := by linarith [hs.blocks_real]
  have hd : 0 < D := by linarith [hs.budget]
  have he : 36 * r^2 < (W:ℝ)^3 := by
    have hh : 36 < (W:ℝ)^2 :=
      lt_of_lt_of_le (by linarith [hs.wide]) (le_self_pow₀ (by linarith [hs.wide]) (by decide))
    rw [pow_succ]
    exact (mul_le_mul_of_nonneg_left hs.amplitude (by norm_num : (0:ℝ) ≤ 36)).trans_lt
      (mul_lt_mul_of_pos_right hh hw)
  rw [mul_pow,Real.sq_sqrt (by positivity)]
  have hh := mul_lt_mul_of_pos_right he (by positivity : 0 < (W:ℝ)*M*D)
  linarith only [hh]

end FPP3
