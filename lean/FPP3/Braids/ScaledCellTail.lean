module

public import FPP3.Braids.CentralTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving the short-time cell estimate to arbitrary positions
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

theorem affine_cell (i : RationalStep) (p q : BraidSpace) (hr : 0 ≤ r) :
    ∃ v w : BraidSpace, ∀ X,
      cellMaximum i p q r X ≤ cellMaximum i 0 0 r (affineRational v w X) := by
  let w := (stepSize i)⁻¹ • (q - p)
  let v := p - stepStart i • w
  refine ⟨v,w,fun X => ?_⟩
  have h₁ : v + stepStart i • w = p := sub_add_cancel _ _
  have h₂ : v + stepEnd i • w = q := by
    change p - stepStart i • w + stepEnd i • w = q
    rw [sub_add_eq_add_sub,add_sub_assoc,← sub_smul]
    change p + stepSize i • ((stepSize i)⁻¹ • (q-p)) = q
    rw [smul_inv_smul₀ (stepSize_pos i).ne',add_sub_cancel]
  apply cellMaximum_le hr
  intro x y hx hy
  have hx' : dist (x-p) 0 ≤ r := by rwa [dist_zero_right,← dist_eq_norm]
  have hy' : dist (y-q) 0 ≤ r := by rwa [dist_zero_right,← dist_eq_norm]
  have he := le_cellMaximum i (affineRational v w X) hx' hy'
  rwa [affineRational_correction,h₁,h₂,sub_add_cancel,sub_add_cancel] at he

theorem affine_cell_tail (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (i : RationalStep) (p q : BraidSpace) (hr : 0 ≤ r) (Z : ℝ) :
    (ν : Measure RationalField).real {X | Z < cellMaximum i p q r X} ≤
      (ν : Measure RationalField).real {X | Z < cellMaximum i 0 0 r X} := by
  obtain ⟨v,w,hh⟩ := affine_cell i p q hr
  have ht' := affineRational_preserves ht hs v w
  have hm : MeasurableSet {X | Z < cellMaximum i 0 0 r X} :=
    measurableSet_lt measurable_const (cellMaximum_continuous i 0 0 r).measurable
  refine (measureReal_mono ?_).trans_eq (congrArg ENNReal.toReal
    (ht'.measure_preimage hm.nullMeasurableSet))
  intro X hx
  exact lt_of_lt_of_le hx (hh X)

theorem scaled_cell_tail (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1) (hv : 0 ≤ v)
    (hi : stepSize i ≤ 1/2) (p q : BraidSpace) :
    (ν : Measure RationalField).real {X | 600*dyadicSeries ρ*(stepSize i)^ρ*(1+v) <
      cellMaximum i p q (scaleRadius (stepSize i) ρ) X} ≤ 20004*exp (-v) :=
  (affine_cell_tail h.2.1 h.2.2.1 i p q (scaleRadius_pos (stepSize_pos i) ρ).le _).trans
    (center_cell_tail h hρ hr hv hi)

end FPP3
