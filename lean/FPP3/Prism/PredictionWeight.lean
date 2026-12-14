module

public import FPP3.Prism.SmoothCutoff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Truncated exponential weight for the observation

The positive floor is kept as a parameter. Later it is one over the
hundredth power of the trip length.
-/

@[expose] public section

open Real

namespace FPP3

noncomputable def cutWeight (Q t : ℝ) : ℝ := exp (-cutValue (t / Q))

noncomputable def predictionWeight (Q δ t : ℝ) : ℝ := cutWeight Q t + δ

variable {Q δ t x y : ℝ}

theorem continuous_predictionWeight (Q δ : ℝ) : Continuous (predictionWeight Q δ) :=
  (continuous_exp.comp (continuous_cutValue.comp (continuous_id.div_const Q)).neg).add continuous_const

theorem predictionWeight_bounds (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) (Q t : ℝ) :
    0 ≤ predictionWeight Q δ t ∧ predictionWeight Q δ t ≤ 4 := by
  have he := (abs_le.mp (abs_exp_sub_one_le (x := 1) (abs_one.le))).2
  rw [abs_one] at he
  have hh : exp (-cutValue (t / Q)) ≤ exp 1 :=
    exp_le_exp.mpr (by linarith only [cutValue_ge (t / Q)])
  unfold predictionWeight cutWeight
  exact ⟨add_nonneg (exp_pos _).le hδ, by linarith⟩

theorem predictionWeight_lower (hδ : 0 ≤ δ) (hQ : 2 ≤ Q) (ht : t ≤ 1) :
    1 / 2 ≤ predictionWeight Q δ t := by
  have hp : 0 < Q := by linarith
  have hh : cutValue (t / Q) ≤ 1 / 2 := by
    refine le_trans (cutValue_mono (show t / Q ≤ 1 / 2 from
      (div_le_iff₀ hp).mpr (by linarith))) ?_
    rw [cutValue_upper (by norm_num)]
  unfold predictionWeight cutWeight
  linarith only [add_one_le_exp (-cutValue (t / Q)), hδ, hh]

theorem cutWeight_of_linear (hQ : 0 < Q) (ht : -Q / 2 ≤ t) :
    cutWeight Q t = exp (-(t / Q)) := by
  rw [cutWeight, cutValue_upper ((le_div_iff₀ hQ).mpr (by linarith))]

theorem cutWeight_step (hQ : 0 < Q) (x y : ℝ) :
    exp (-(max 0 (y - x) / Q)) * cutWeight Q x ≤ cutWeight Q y := by
  rw [cutWeight, cutWeight, ← exp_add, exp_le_exp]
  have hh := cutValue_step (x / Q) (y / Q)
  rw [← sub_div] at hh
  rw [← max_div_div_right hQ.le, zero_div]
  linarith

theorem predictionWeight_step (hQ : 0 < Q) (hδ : 0 ≤ δ) (x y : ℝ) :
    exp (-(max 0 (y - x) / Q)) * predictionWeight Q δ x ≤ predictionWeight Q δ y := by
  have he : exp (-(max 0 (y - x) / Q)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (neg_nonpos.mpr (div_nonneg (le_max_left _ _) hQ.le))
  rw [predictionWeight, predictionWeight, mul_add]
  exact add_le_add (cutWeight_step hQ _ _) (mul_le_of_le_one_left hδ he)

theorem predictionWeight_anti (hQ : 0 < Q) (δ : ℝ) : Antitone (predictionWeight Q δ) := by
  intro x y h
  have hh := cutValue_mono (div_le_div_of_nonneg_right h hQ.le)
  exact add_le_add_left (exp_le_exp.mpr (neg_le_neg hh)) _

end FPP3
