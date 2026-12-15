module

public import FPP3.Braids.MidpointPenalty
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single midpoint estimate for both signs of the correction
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

open IsotropicVariance.Paper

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

noncomputable def splitCell (i : RationalStep) (r : ℝ) (k : BraidLabel) (X : RationalField) : ℝ :=
  cellMaximum i 0 (labelPosition r k) r X +
    cellMaximum (nextStep i) (labelPosition r k) 0 r X

theorem upper_double_cell (hc : RationalComposes X) (hs : 0 < s) (hh : s ≤ stepSize i)
    (hx : dist x 0 ≤ r) (hy : dist y 0 ≤ r) :
    rationalCorrection (doubleStep i) X (x,y) ≤ r^2/s + splitCell i r 0 X := by
  have hr := dist_nonneg.trans hx
  have hk := center_split_kinetic hs hh hx hy
  have ha := (hc i.val.1 i.val.2 (nextStep i).val.2 i.property (nextStep i).property x y).1 0
  change X (doubleStep i) (x,y) ≤ X i (x,0) + X (nextStep i) (0,y) at ha
  have h₀ : dist (0:BraidSpace) 0 ≤ r := (dist_self _).le.trans hr
  have hl := (abs_le.mp (le_cellMaximum i X hx h₀)).2
  have hd := (abs_le.mp (le_cellMaximum (nextStep i) X h₀ hy)).2
  have hn : 0 ≤ kinetic (stepSize (doubleStep i)) x y := by
    have hu := stepSize_pos (doubleStep i)
    unfold kinetic
    positivity
  simp only [splitCell,labelPosition_zero,rationalCorrection,nextStep_size] at hl hd ⊢
  linarith only [hk,ha,hl,hd,hn]

theorem lower_double_cell (hc : RationalComposes X) (hs : 0 < s)
    (hh : s ≤ stepSize i) (ht : stepSize i ≤ t)
    (hx : dist x 0 ≤ r) (hy : dist y 0 ≤ r) (hr : 0 < r) :
    ∃ k : BraidLabel, -rationalCorrection (doubleStep i) X (x,y) ≤
      midpointAllowance r s t - midpointPenalty r t * zNorm k^2 + splitCell i r k X := by
  obtain ⟨z,hz⟩ := doubleStep_minimum hc i x y
  obtain ⟨k,hk⟩ := labelCube_cover hr z
  have he := labelCube_radius hr.le hk
  have h₁ := midpoint_penalty hr.le (stepSize_pos i) ht hx he
  have h₂ : 0 ≤ kinetic (stepSize i) z y := by
    have he := stepSize_pos i
    unfold kinetic
    positivity
  have hu := center_kinetic hs hh hx hy
  have hl := (abs_le.mp (le_cellMaximum i X hx he)).1
  have hd := (abs_le.mp (le_cellMaximum (nextStep i) X he hy)).1
  refine ⟨k,?_⟩
  simp only [splitCell,rationalCorrection,doubleStep_size,nextStep_size,midpointAllowance] at hl hd ⊢
  linarith only [hz,h₁,h₂,hu,hl,hd]

theorem double_cell (hc : RationalComposes X) (hs : 0 < s) (hr : 0 < r)
    (hh : s ≤ stepSize i) (ht : stepSize i ≤ t) :
    ∃ k : BraidLabel, cellMaximum (doubleStep i) 0 0 r X ≤
      midpointAllowance r s t - midpointPenalty r t * zNorm k^2 + splitCell i r k X := by
  obtain ⟨x,y,hx,hy,he⟩ := cellMaximum_attained (doubleStep i) 0 0 hr.le X
  rw [he]
  rcases le_total 0 (rationalCorrection (doubleStep i) X (x,y)) with hp | hn
  · rw [abs_of_nonneg hp]
    have h₀ : zNorm (0:BraidLabel) = 0 := by simp [zNorm]
    have ht' := (hs.trans_le hh).trans_le ht
    refine ⟨0,(upper_double_cell hc hs hh hx hy).trans ?_⟩
    rw [h₀,zero_pow (by decide : 2 ≠ 0),mul_zero,sub_zero,midpointAllowance]
    exact add_le_add_left (le_add_of_nonneg_right (by positivity)) _
  rw [abs_of_nonpos hn]
  exact lower_double_cell hc hs hh ht hx hy hr

end FPP3
