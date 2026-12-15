module

public import FPP3.Braids.OriginExtension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost of one or two deterministic chords
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}

theorem fixed_origin (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (hi : stepSize i ≤ 1) (H : ℝ) :
    (ν : Measure RationalField).real (originAtMost i (-H)) ≤ 2 * unitTail ν (H-4) := by
  let a := i.val.2-i.val.1
  have ha : 0 < a := sub_pos.mpr i.property
  have ha' : a ≤ 1 := by exact_mod_cast ((stepSize_rat i).trans_le hi)
  let j := rationalStep 0 a ha
  have ht : translateStep i.val.1 j = i := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (sub_add_cancel _ _)
  have he := originAtMost_translate hν.2.1 j i.val.1 (-H)
  rw [ht] at he
  rw [he]
  rcases ha'.eq_or_lt with h | h
  · have hu : j = unitStep := Subtype.ext (Prod.ext rfl h)
    rw [hu]
    change unitTail ν H ≤ _
    exact (unitTail_antitone ν (show H-4 ≤ H by linarith)).trans
      (le_mul_of_one_le_left measureReal_nonneg (by norm_num : (1:ℝ) ≤ 2))
  exact origin_extension hν hρ ha h H

theorem fixed_chord (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (hi : stepSize i ≤ 1) (p : BraidPair) (H : ℝ) :
    (ν : Measure RationalField).real {X | rationalCorrection i X p ≤ -H} ≤
      2 * unitTail ν (H-4) := by
  have hh := correctionRV_law hν.2.1 hν.2.2.1 i p
  have he := hh.measure_mem_eq (measurableSet_Iic (a := -H))
  exact (congrArg ENNReal.toReal he).trans_le (fixed_origin hν hρ hi H)

theorem fixed_adjacent (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (hab : a < b) (hbc : b < c) (ht : (c:ℝ)-a ≤ 1) (p q : BraidPair) (H : ℝ) :
    (ν : Measure RationalField).real {X |
      rationalCorrection (rationalStep _ _ hab) X p +
      rationalCorrection (rationalStep _ _ hbc) X q ≤ -H} ≤
      2 * unitTail ν (H-4) := by
  let i := rationalStep _ _ hab
  let j := rationalStep _ _ hbc
  let k := rationalStep _ _ (hab.trans hbc)
  rw [correction_sum_law hν (show stepEnd i ≤ stepStart j from le_rfl)]
  refine le_trans ?_ (fixed_origin hν hρ (i := k) ht H)
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact fun h => ((hX.1 a b c hab hbc 0 0).1 0).trans h

end FPP3
