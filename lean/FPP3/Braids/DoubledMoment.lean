module

public import FPP3.Braids.CellProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the midpoint penalty in the moment recursion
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U V : Ω → ℝ}

theorem IntegralBound.pullback {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    {T : Ω' → Ω} (h : IntegralBound P U K) (ht : MeasurePreserving T P' P)
    (hu : Measurable U) : IntegralBound P' (U ∘ T) K := by
  refine ⟨ht.integrable_comp_of_integrable h.1,?_⟩
  have hh := integral_map (μ := P') ht.measurable.aemeasurable hu.aestronglyMeasurable
  rw [ht.map_eq] at hh
  exact hh.symm.trans_le h.2

theorem affine_cell_bound (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (hr : 0 ≤ r) (hR : 0 ≤ R)
    (h : IntegralBound (ν : Measure RationalField) (expCell i 0 0 r R) K) :
    CellBound ν i r R K := by
  intro p q
  obtain ⟨v,w,hh⟩ := affine_cell i p q hr
  have he := h.pullback (affineRational_preserves ht hs v w)
    (expCell_continuous i 0 0 r R).measurable
  exact he.mono (expCell_continuous _ _ _ _ _).measurable (expCell_nonneg _ _ _ _ _)
    (ae_of_all _ fun X => exp_le_exp.mpr (mul_le_mul_of_nonneg_left (hh X) hR))

noncomputable def midpointWeight (r s t R : ℝ) (k : BraidLabel) : ℝ :=
  exp (R * midpointAllowance r s t) * exp (-(R*midpointPenalty r t) * zNorm k^2)

noncomputable def doubleMoment (r s t R K : ℝ) : ℝ :=
  ∑' k : BraidLabel, midpointWeight r s t R k * K^2

theorem double_cell_bound (h : ScaledModel ν ρ)
    (hs : 0 < s) (hr : 0 < r) (hR : 0 < R)
    (hh : s ≤ stepSize i) (ht : stepSize i ≤ t)
    (hl : CellBound ν i r R K) (hj : CellBound ν (nextStep i) r R K) :
    CellBound ν (doubleStep i) r R (doubleMoment r s t R K) := by
  have ht' := (hs.trans_le hh).trans_le ht
  have hg : 0 < R*midpointPenalty r t := by unfold midpointPenalty; positivity
  have hw (k : BraidLabel) : 0 ≤ midpointWeight r s t R k := by unfold midpointWeight; positivity
  have hm (k : BraidLabel) :=
    (splitCell_bound h.2.2.2.1 hl hj k).mul_left (hw k)
  have he : Summable (fun k : BraidLabel => midpointWeight r s t R k * K^2) :=
    ((label_gaussian_summable hg).mul_left (exp (R * midpointAllowance r s t))).mul_right _
  refine affine_cell_bound h.2.1 h.2.2.1 hr.le hR.le
    (IntegralBound.tsum (fun k _ => mul_nonneg (hw k) (exp_pos _).le) hm he
      (expCell_continuous _ _ _ _ _).measurable (expCell_nonneg _ _ _ _ _) ?_)
  filter_upwards [h.1] with X hX
  obtain ⟨k,hk⟩ := double_cell hX.1 hs hr hh ht
  refine ⟨k,?_⟩
  rw [expCell,midpointWeight,← exp_add,← exp_add,exp_le_exp]
  exact (mul_le_mul_of_nonneg_left hk hR.le).trans_eq (by ring)

end FPP3
