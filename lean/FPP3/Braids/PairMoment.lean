module

public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Function.ContinuousMapDense
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Product moments for couplings of a fixed marginal law
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped ENNReal Topology BoundedContinuousFunction RealInnerProductSpace

namespace FPP3

variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {Q : Measure E} {p q : Ω → E} {F G : Lp ℝ 2 Q}

noncomputable def pairMoment (hp : MeasurePreserving p P Q) (hq : MeasurePreserving q P Q) (F : Lp ℝ 2 Q) : ℝ :=
  ⟪Lp.compMeasurePreserving p hp F,Lp.compMeasurePreserving q hq F⟫

theorem pairMoment_eq (hp : MeasurePreserving p P Q) (hq : MeasurePreserving q P Q)
    {f : E → ℝ} (he : F =ᵐ[Q] f) :
    pairMoment hp hq F = ∫ ω, f (p ω) * f (q ω) ∂P := by
  rw [pairMoment,L2.inner_def]
  apply integral_congr_ae
  filter_upwards [Lp.coeFn_compMeasurePreserving F hp,Lp.coeFn_compMeasurePreserving F hq,
    hp.quasiMeasurePreserving.ae he,hq.quasiMeasurePreserving.ae he] with ω h₁ h₂ h₃ h₄
  rw [Real.inner_apply,h₁,h₂,Function.comp_apply,Function.comp_apply,h₃,h₄]

end FPP3
