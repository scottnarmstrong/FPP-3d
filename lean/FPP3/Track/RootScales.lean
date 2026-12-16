module

public import FPP3.Track.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Verifying the deterministic scales at dyadic times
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

theorem track_blocks_root (hm : M = 2^(1099*n/50)) :
    (M:ℝ)^50 ≤ ((2:ℝ)^n)^1099 := by
  rw [hm,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_mul]
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem track_scales_of_root (hv : 10000 ≤ v) (hw : (W:ℝ) = v^8)
    (hm : M = 2^(1099*n/50)) (hn : (n:ℝ) ≤ v) (hH : 1 ≤ H) (hh : H ≤ v) :
    TrackScale W M ((2:ℝ)^n) (v^2) H ∧ 80*((1099*n/50:ℕ):ℝ) ≤ v^2 := by
  have hp : 0 < v := by linarith
  have hv' : 10000*v ≤ v^2 := by rw [sq]; exact mul_le_mul_of_nonneg_right hv hp.le
  have hd : 1 ≤ (2:ℝ)^n := one_le_pow₀ (by norm_num)
  have he : v ≤ v^2 := le_self_pow₀ (by linarith) (by decide)
  refine ⟨⟨?_,?_,by linarith,hH,?_,hd,?_⟩,?_⟩
  · rw [hm]
    exact one_le_pow₀ (by decide)
  · rw [hw,← pow_mul]
  · exact hh.trans (he.trans (le_self_pow₀ (by linarith) (by decide)))
  · rw [hm,Nat.cast_pow,Nat.cast_ofNat]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hi : ((1099*n/50:ℕ):ℝ) ≤ 22*(n:ℝ) := by
    exact_mod_cast (show 1099*n/50 ≤ 22*n by omega)
  linarith

theorem TrackScale.target_budget (hs : TrackScale W M D r H)
    (hc : 2 ≤ C) (hS : C*(H+(n:ℝ))*(W:ℝ)*D ≤ S) :
    r^2 * D + H ≤ S := by
  have hw := hs.pos
  have hd : 0 < D := by linarith [hs.budget]
  have h₀ : H ≤ r^2 * D :=
    hs.margin.trans (le_mul_of_one_le_right (sq_nonneg _) hs.budget)
  have h₁ := mul_le_mul_of_nonneg_right hs.amplitude hd.le
  have h₂ : 2 ≤ C*(H+(n:ℝ)) :=
    hc.trans (le_mul_of_one_le_right (by linarith) (by linarith [hs.height,Nat.cast_nonneg (α := ℝ) n]))
  have h₃ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h₂ hw.le) hd.le
  linarith only [h₀,h₁,h₃,hS]

theorem TrackScale.target_radius (hs : TrackScale W M D r H)
    (hc : 1 ≤ C) (hR : C*(H+(n:ℝ))*(W:ℝ)^2*√((M:ℝ)*D) ≤ R) :
    (W:ℝ)^2*√((M:ℝ)*D) ≤ R := by
  refine le_trans ?_ hR
  exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_left (sq_nonneg _)
    (one_le_mul_of_one_le_of_one_le hc
      (by linarith [hs.height,Nat.cast_nonneg (α := ℝ) n]))) (by positivity)

end FPP3
