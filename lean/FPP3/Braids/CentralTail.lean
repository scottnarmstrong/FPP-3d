module

public import FPP3.Braids.CentralComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The short-time cell estimate at the origin
-/

@[expose] public section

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

noncomputable def centerPrice (s ρ v : ℝ) : ℝ :=
  2*s^ρ*v + 2*connectionPrice s ρ v + 2*s^ρ

theorem central_window_tail (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1) (hv : 0 ≤ v)
    (hab : a < b) (ht : (b:ℝ)-a ≤ 1/2) :
    (ν : Measure RationalField).real
      {X | ¬ WindowCorrection X (rationalStep a b hab)
        (scaleRadius ((b:ℝ)-a) ρ) (centerPrice ((b:ℝ)-a) ρ v)} ≤
      20004*exp (-v) := by
  let D := (b-a)/8
  let s := (b:ℝ)-a
  have hs : 0 < s := sub_pos.mpr (by exact_mod_cast hab)
  have he : (D:ℝ) = s/8 := by simp [D,s]
  have h₁ : a-D < a := sub_lt_self _ (by unfold D; linarith)
  have h₂ : a < a+D := lt_add_of_pos_right _ (by unfold D; linarith)
  have h₃ : a+D < b-D := by unfold D; linarith
  have h₄ : b-D < b := sub_lt_self _ (by unfold D; linarith)
  have h₅ : b < b+D := lt_add_of_pos_right _ (by unfold D; linarith)
  have hw (a b : ℚ) := short_connection_tail (a := a) (b := b) h hρ hr hv hs (ht.trans (by norm_num : (1:ℝ)/2 ≤ 1))
  have hg := failure_pair
    (failure_pair
      (failure_pair
        (hw (a := a-D) (b := a) (by rw [Rat.cast_sub,sub_sub_cancel,he]))
        (hw (a := a) (b := a+D) (by rw [Rat.cast_add,add_sub_cancel_left,he])))
      (failure_pair
        (hw (a := b-D) (b := b) (by rw [Rat.cast_sub,sub_sub_cancel,he]))
        (hw (a := b) (b := b+D) (by rw [Rat.cast_add,add_sub_cancel_left,he]))))
    (failure_pair
      (central_tail h hρ hr hv (h₁.trans (hab.trans h₅)) hs
        (by rw [Rat.cast_add,Rat.cast_sub,he]; unfold s; linarith) ht)
      (central_tail h hρ hr hv h₃ hs
        (by rw [Rat.cast_add,Rat.cast_sub,he]; unfold s; linarith) ht))
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    (hg.trans_eq (by ring))
  filter_upwards [h.1] with X hX
  intro hn
  rintro ⟨⟨⟨hx,hy⟩,⟨hz,hw'⟩⟩,⟨hd,hb⟩⟩
  exact hn (central_comparison hX.1 h₁ h₂ h₃ h₄ h₅ hx hy hz hw' hd hb)

theorem centerPrice_bound (hρ : 0 < ρ) (hs : 0 < s) (hv : 0 ≤ v) :
    centerPrice s ρ v ≤ (600*dyadicSeries ρ)*s^ρ*(1+v) := by
  have hh := dyadicSeries_one hρ
  have hu := mul_le_mul_of_nonneg_right hh (show 0 ≤ s^ρ*(1+v) by positivity)
  have he := mul_nonneg (zero_le_one.trans hh) (show 0 ≤ s^ρ by positivity)
  have he' := mul_nonneg (zero_le_one.trans hh) (show 0 ≤ s^ρ*v by positivity)
  unfold centerPrice
  linarith only [hu,he,he',connectionPrice_bound hρ hv hs]

theorem center_cell_tail (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1) (hv : 0 ≤ v)
    (hi : stepSize i ≤ 1/2) :
    (ν : Measure RationalField).real {X | 600*dyadicSeries ρ*(stepSize i)^ρ*(1+v) <
      cellMaximum i 0 0 (scaleRadius (stepSize i) ρ) X} ≤ 20004*exp (-v) := by
  refine (measureReal_mono ?_).trans (central_window_tail h hρ hr hv i.2 hi)
  intro X hX hn
  change 600*dyadicSeries ρ*(stepSize i)^ρ*(1+v) <
      cellMaximum i 0 0 (scaleRadius (stepSize i) ρ) X at hX
  apply not_le_of_gt hX
  refine (cellMaximum_le (scaleRadius_pos (stepSize_pos i) ρ).le ?_).trans
    (centerPrice_bound hρ (stepSize_pos i) hv)
  intro x y hx hy
  rw [dist_zero_right] at hx hy
  exact hn x y hx hy

end FPP3
