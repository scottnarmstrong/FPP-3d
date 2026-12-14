module

public import FPP3.PassageLaw
public import Mathlib.Probability.Moments.Variance
import Mathlib.Tactic.Linarith

/-!
# A common cutoff for the two passage-time tails
-/

public section

open MeasureTheory ProbabilityTheory Set

namespace FPP3

theorem variance_window {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : Ω → ℝ} (hX : MemLp X 2 P)
    {D p : ℝ} (hD : 0 < D) (hv : variance X P ≤ p ^ 2 * D ^ 2) :
    P.real {ω | X ω ≤ P[X] + D - 2 * D} ≤ p ^ 2 ∧
      P.real {ω | X ω ≤ P[X] + D}ᶜ ≤ p ^ 2 := by
  let E := {ω | D ≤ |X ω - P[X]|}
  have hh : P.real E ≤ p ^ 2 := by
    have hu := ENNReal.toReal_mono ENNReal.ofReal_ne_top (meas_ge_le_variance_div_sq hX hD)
    rw [ENNReal.toReal_ofReal (div_nonneg (variance_nonneg _ _) (sq_nonneg _))] at hu
    exact hu.trans ((div_le_iff₀ (sq_pos_of_pos hD)).mpr hv)
  constructor
  · refine (measureReal_mono ?_).trans hh
    intro ω hω
    exact le_trans (show D ≤ -(X ω - P[X]) by
      change X ω ≤ P[X] + D - 2 * D at hω
      linarith) (neg_le_abs _)
  refine (measureReal_mono ?_).trans hh
  intro ω hω
  have ht : P[X] + D < X ω := lt_of_not_ge hω
  exact le_trans (show D ≤ X ω - P[X] by linarith) (le_abs_self _)

end FPP3
