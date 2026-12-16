module

public import FPP3.Track.PortalCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential tail of the block regularity event
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_portal_factor (hw : 1 ≤ W) (hC : 1 ≤ C)
    (hD : 4*C ≤ D) (hd : 66 ≤ D) :
    ((⌊2*W⌋₊:ℝ)+1)^2 * (C*((W:ℝ)^2)^32) ≤ D*(1+(W:ℝ))^D := by
  have hw' : 1 ≤ (W:ℝ) := by exact_mod_cast hw
  have hp : 0 < (W:ℝ) := by linarith
  have hcp : 0 < C := by linarith
  have hi : (⌊2*W⌋₊:ℝ) ≤ 2*(W:ℝ) := by
    exact_mod_cast Nat.floor_le (show 0 ≤ 2*W by linarith)
  have he : (⌊2*W⌋₊:ℝ)+1 ≤ 2*(1+(W:ℝ)) := by linarith
  have hb : (W:ℝ) ≤ 1+(W:ℝ) := by linarith
  refine (mul_le_mul (pow_le_pow_left₀ (by positivity) he 2)
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (sq_nonneg _)
      (pow_le_pow_left₀ hp.le hb 2) 32) hcp.le) (by positivity) (by positivity)).trans ?_
  have hpow (y : ℝ) : (2*y)^2 * (C*(y^2)^32) = 4*C*y^66 := by ring
  rw [hpow]
  refine mul_le_mul hD ?_ (by positivity) (by linarith)
  rw [← Real.rpow_natCast]
  exact Real.rpow_le_rpow_of_exponent_le (by linarith) (by exact_mod_cast hd)

theorem SlowLaw.portal_tail
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hθ : 0 < θ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (W : ℚ) (z : BraidSpace) (H : ℝ), 1 ≤ W → 1 ≤ H →
      FutureMoment ν (2+2*(W:ℝ)) →
      (ν : Measure RationalField).real {X | ¬PortalRegular X W z H θ} ≤
        C*(1+(W:ℝ))^C * exp (-H/C) := by
  obtain ⟨C,hC,hh⟩ := SlowLaw.portal_window_bound hρ hr hθ
  let D := max 66 (max (4*C) (2*C/θ))
  have hd : 66 ≤ D := le_max_left _ _
  have hD : 4*C ≤ D := (le_max_left _ _).trans (le_max_right _ _)
  have hD' : 2*C/θ ≤ D := (le_max_right _ _).trans (le_max_right _ _)
  refine ⟨D,by linarith only [hd],?_⟩
  intro ν hν W z H hw hH hf
  have hcp : 0 < C := by linarith
  have hdp : 0 < D := by linarith
  have hh₀ : 0 < H := by linarith
  refine (hh ν hν W z H hw hH hf).trans ?_
  rw [← mul_assoc,neg_div]
  refine mul_le_mul (track_portal_factor hw hC hD hd)
    (Real.exp_le_exp.mpr (neg_le_neg ?_)) (by positivity)
    (by have hw' : 1 ≤ (W:ℝ) := by exact_mod_cast hw
        exact mul_nonneg hdp.le (Real.rpow_nonneg (by linarith) _))
  refine (div_le_div_of_nonneg_left hh₀.le (by positivity : 0 < 2*C/θ) hD').trans_eq ?_
  field_simp

end FPP3
