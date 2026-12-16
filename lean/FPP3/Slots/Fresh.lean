module

public import FPP3.Relay.Weight
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fresh continuation after a cut
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

/-- The first argument supplies the past. The second supplies an independent future.
The absorption law says that replacing the future twice erases the first copy. -/
structure FreshCut (P : Measure Ω) where
  splice : Ω → Ω → Ω
  law : MeasurePreserving (Function.uncurry splice) (P.prod P) P
  erase : ∀ x y z, splice (splice x y) z = splice x z

variable (q : FreshCut P)

def FreshCut.keeps (x y : Ω) : Prop := ∀ z, q.splice x z = q.splice y z

theorem FreshCut.meas (x : Ω) : Measurable (q.splice x) :=
  q.law.measurable.comp (measurable_const.prodMk measurable_id)

noncomputable def FreshCut.avg (f : Ω → ℝ) (x : Ω) : ℝ :=
  ∫ y, f (q.splice x y) ∂P

theorem FreshCut.avg_keeps {x y : Ω} (h : q.keeps x y) (f : Ω → ℝ) :
    q.avg f x = q.avg f y :=
  integral_congr_ae (Eventually.of_forall fun z => congrArg f (h z))

theorem FreshCut.avg_erase (f : Ω → ℝ) (x y : Ω) :
    q.avg f (q.splice x y) = q.avg f x :=
  q.avg_keeps (q.erase x y) f

variable [IsProbabilityMeasure P]

theorem FreshCut.avg_meas (hf : Measurable f) : Measurable (q.avg f) :=
  (show StronglyMeasurable (Function.uncurry (fun x y => f (q.splice x y))) from
    (hf.comp q.law.measurable).stronglyMeasurable).integral_prod_right.measurable

theorem FreshCut.avg_ae {p : Ω → Prop} (hp : ∀ᵐ x ∂P, p x) :
    ∀ᵐ x ∂P, ∀ᵐ y ∂P, p (q.splice x y) :=
  Measure.ae_ae_of_ae_prod (q.law.quasiMeasurePreserving.ae hp)

theorem FreshCut.integral (hf : Integrable f P) : ∫ x, q.avg f x ∂P = ∫ x, f x ∂P := by
  have hh := (q.law.integrable_comp hf.aestronglyMeasurable).mpr hf
  have hm := integral_map q.law.measurable.aemeasurable
    (show AEStronglyMeasurable f ((P.prod P).map (Function.uncurry q.splice)) from
      q.law.map_eq.symm ▸ hf.aestronglyMeasurable)
  rw [q.law.map_eq] at hm
  exact (integral_prod _ hh).symm.trans hm.symm

theorem FreshCut.avg_bound (hf : RelayBound P f 1) : RelayBound P (q.avg f) 1 := by
  refine ⟨q.avg_meas hf.meas,?_⟩
  filter_upwards [q.avg_ae hf.bounds] with x hx
  have h : RelayBound P (fun y => f (q.splice x y)) 1 := ⟨hf.meas.comp (q.meas x),hx⟩
  exact ⟨h.integral_nonneg,h.integral_le_support.trans measureReal_le_one⟩

omit [IsProbabilityMeasure P] in
theorem FreshCut.avg_event (hS : MeasurableSet S) (x : Ω) :
    q.avg (S.indicator (fun _ => 1)) x = P.real (q.splice x ⁻¹' S) := by
  rw [← integral_indicator_one (q.meas x hS)]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  dsimp only
  by_cases h : q.splice x y ∈ S
  · rw [indicator_of_mem h, indicator_of_mem (show y ∈ q.splice x ⁻¹' S from h)]
    rfl
  · rw [indicator_of_notMem h, indicator_of_notMem (show y ∉ q.splice x ⁻¹' S from h)]

omit [IsProbabilityMeasure P] in
theorem FreshCut.avg_indicator (hS : MeasurableSet S) (x : Ω) (f : Ω → ℝ) :
    q.avg (S.indicator f) x = ∫ y in q.splice x ⁻¹' S, f (q.splice x y) ∂P := by
  rw [← integral_indicator (q.meas x hS)]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  dsimp only
  by_cases h : q.splice x y ∈ S
  · rw [indicator_of_mem h, indicator_of_mem (show y ∈ q.splice x ⁻¹' S from h)]
  · rw [indicator_of_notMem h, indicator_of_notMem (show y ∉ q.splice x ⁻¹' S from h)]

omit [IsProbabilityMeasure P] in
theorem FreshCut.pull_out (hg : ∀ x y, g (q.splice x y) = g x) (f : Ω → ℝ) :
    q.avg (fun x => g x * f x) = fun x => g x * q.avg f x := by
  ext x
  simp only [FreshCut.avg, hg, integral_const_mul]

end FPP3
