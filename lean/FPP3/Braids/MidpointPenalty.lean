module

public import FPP3.Braids.ScaledCellMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quadratic cost of a midpoint in a distant cell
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

theorem cellMaximum_attained (i : RationalStep) (p q : BraidSpace) (hr : 0 ≤ r)
    (X : RationalField) : ∃ x y, dist x p ≤ r ∧ dist y q ≤ r ∧
      cellMaximum i p q r X = |rationalCorrection i X (x,y)| := by
  have hc : Continuous (fun v => |rationalCorrection i X v|) :=
    ((rationalCorrection_continuous i).comp (continuous_const.prodMk continuous_id)).abs
  obtain ⟨⟨x,y⟩,⟨hx,hy⟩,he,_⟩ := (spatialCells_compact p q r).exists_sSup_image_eq_and_ge
    (spatialCells_nonempty p q hr) hc.continuousOn
  exact ⟨x,y,hx,hy,he⟩

noncomputable def midpointAllowance (r s t : ℝ) : ℝ := r^2/s + 2*r^2/t

noncomputable def midpointPenalty (r t : ℝ) : ℝ := r^2/(4*t)

theorem midpoint_penalty (hr : 0 ≤ r) (ht : 0 < H) (hh : H ≤ t)
    (hx : dist x 0 ≤ r) (hz : dist z (labelPosition r k') ≤ r) :
    midpointPenalty r t * zNorm k'^2 - 2*r^2/t ≤ kinetic H x z := by
  have ht' := ht.trans_le hh
  have he := dist_triangle4 0 x z (labelPosition r k')
  rw [dist_zero_left,labelPosition_norm hr] at he
  rw [dist_comm x 0] at hx
  have hj := pow_le_pow_left₀ (mul_nonneg hr (by unfold zNorm; positivity : 0 ≤ zNorm k'))
    (show r * zNorm k' ≤ dist x z + 2*r by linarith only [hx,hz,he]) 2
  refine le_trans (b := kinetic t x z) ?_ ?_
  · unfold midpointPenalty kinetic
    field_simp
    linarith only [hj,sq_nonneg (dist x z - 2*r)]
  exact div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (by linarith)

theorem center_kinetic (hs : 0 < s) (hh : s ≤ H)
    (hx : dist x 0 ≤ r) (hy : dist y 0 ≤ r) :
    kinetic (H+H) x y ≤ r^2/s := by
  have he : 0 < H := hs.trans_le hh
  have hd : dist x y ≤ 2*r := by
    rw [dist_comm y 0] at hy
    linarith only [dist_triangle x 0 y,hx,hy]
  rw [kinetic]
  refine (div_le_div_of_nonneg_right (pow_le_pow_left₀ dist_nonneg hd 2)
    (by positivity : 0 ≤ 2*(H+H))).trans ?_
  exact le_trans (b := r^2/H) (by field_simp; linarith)
    (div_le_div_of_nonneg_left (sq_nonneg _) hs hh)

theorem center_split_kinetic (hs : 0 < s) (hh : s ≤ H)
    (hx : dist x 0 ≤ r) (hy : dist y 0 ≤ r) :
    kinetic H x 0 + kinetic H 0 y ≤ r^2/s := by
  have he := hs.trans_le hh
  rw [kinetic,kinetic,dist_comm (0:BraidSpace) y,← add_div]
  refine le_trans (b := r^2/H) ?_ (div_le_div_of_nonneg_left (sq_nonneg _) hs hh)
  field_simp
  linarith only [pow_le_pow_left₀ dist_nonneg hx 2,pow_le_pow_left₀ dist_nonneg hy 2]

end FPP3
