module

public import FPP3.Braids.CorrectionEquality
public import FPP3.Braids.CriticalLimit
public import FPP3.Braids.InwardError
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous correction bounds on all rational steps of a unit interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}

def RationalInterpolation (X : RationalField) (o : ℚ) (α C v : ℝ) : Prop :=
  ∀ (m n : ℕ) (a b : ℚ), o ≤ a → a < b → b ≤ o+1 →
    (b:ℝ) - (a:ℝ) ≤ dyadicSize n → ∀ x y : BraidSpace, ‖x‖ ≤ (2:ℝ)^m → ‖y‖ ≤ (2:ℝ)^m →
      |rationalError X a b x y| ≤ enlargedBudget α C v m n

theorem inward_window_bound (ht : RationalTimeContinuous ν) (ha : o ≤ a) (hab : a < b) (hb : b ≤ o+1)
    (hδ : (b:ℝ) - (a:ℝ) ≤ dyadicSize n) (m : ℕ) (α C v : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), DyadicInterpolation X o α C v →
      ∀ x y : BraidSpace, ‖x‖ ≤ (2:ℝ)^m → ‖y‖ ≤ (2:ℝ)^m →
      |rationalError X a b x y| ≤ enlargedBudget α C v m n := by
  let S := spatialCells 0 0 ((2:ℝ)^m)
  let : Nonempty S := (spatialCells_nonempty 0 0 (by positivity : 0 ≤ (2:ℝ)^m)).to_subtype
  let p := fun (X : RationalField) (z : S) => DyadicInterpolation X o α C v →
    |rationalError X a b z.val.1 z.val.2| ≤ enlargedBudget α C v m n
  have hc (X : RationalField) : IsClosed {z | p X z} := by
    refine closed_all fun _ => ?_
    exact isClosed_le (((rationalError_spatial X hab).comp continuous_subtype_val).abs)
      continuous_const
  have he (z : S) : ∀ᵐ X ∂(ν : Measure RationalField), p X z := by
    have hx : ‖z.val.1‖ ≤ (2:ℝ)^m := by
      simpa only [mem_closedBall,dist_zero_right] using z.property.1
    have hy : ‖z.val.2‖ ≤ (2:ℝ)^m := by
      simpa only [mem_closedBall,dist_zero_right] using z.property.2
    exact inward_error_bound ht ha hab hb hδ hx hy α C v
  filter_upwards [separable_ae_closed hc he] with X hX
  intro hi x y hx hy
  exact hX ⟨(x,y),by simpa only [S,spatialCells,mem_prod,mem_closedBall,dist_zero_right]
    using (And.intro hx hy)⟩ hi

theorem rational_interpolation_ae (ht : RationalTimeContinuous ν) (o : ℚ) (α C v : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), DyadicInterpolation X o α C v →
      RationalInterpolation X o α C v := by
  have he (m n : ℕ) (a b : ℚ) (ha : o ≤ a) (hab : a < b) (hb : b ≤ o+1)
      (hδ : (b:ℝ) - (a:ℝ) ≤ dyadicSize n) := inward_window_bound ht ha hab hb hδ m α C v
  have hh := ae_all_iff.mpr fun m => ae_all_iff.mpr fun n => ae_all_iff.mpr fun a =>
    ae_all_iff.mpr fun b => ae_all_iff.mpr fun ha => ae_all_iff.mpr fun hab =>
      ae_all_iff.mpr fun hb => ae_all_iff.mpr (he m n a b ha hab hb)
  exact hh.mono fun _ hX hi m n a b ha hab hb hδ => hX m n a b ha hab hb hδ hi

theorem rational_interpolation_tail (h : StepTail ν α γ C)
    (ht : RationalTimeContinuous ν) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hα : 0 < α) (hγ : γ ≤ 1) (hC : 0 ≤ C) (o : ℚ) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o α C v} ≤ 5000 * exp (-v) := by
  have he : {X | ¬ RationalInterpolation X o α C v} ≤ᵐ[(ν : Measure RationalField)]
      {X | ¬ DyadicInterpolation X o α C v} :=
    (rational_interpolation_ae ht o α C v).mono fun _ h => mt h
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae he)).trans
    (dyadic_interpolation_tail h hcomp hα hγ hC o hv)

theorem critical_interpolation (h : CriticalLimit ν) (ht : RationalTimeContinuous ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ o : ℚ, ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ((1:ℝ)/3) C v} ≤ 5000 * exp (-v) := by
  obtain ⟨C,hC,hh⟩ := critical_step_tail h.2.1
  exact ⟨C,hC,fun o _ hv => rational_interpolation_tail hh ht h.1
    (by norm_num) (by norm_num) hC.le o hv⟩

end FPP3
