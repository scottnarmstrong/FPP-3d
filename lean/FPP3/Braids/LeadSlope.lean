module

public import FPP3.Braids.SharedCentering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The capped winner with two distinct feasibility tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable {A B : Set Ω} {C₀ : Ω → ℝ}


open scoped Classical

noncomputable def leadWeight (a b : Prop) (u v c : ℝ) : ℝ :=
  if a ∧ u ≤ c ∧ (¬b ∨ u < v) then 1 else 0

theorem leadWeight_measurable (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hu : Measurable U) (hv : Measurable V) (hc : Measurable C₀) :
    Measurable (fun x => leadWeight (x ∈ A) (x ∈ B) (U x) (V x) (C₀ x)) :=
  Measurable.ite (ha.inter ((measurableSet_le hu hc).inter (hb.compl.union
    (measurableSet_lt hu hv)))) measurable_const measurable_const

theorem leadWeight_mul_abs (a b : Prop) (u v c d : ℝ) :
    |leadWeight a b u v c * d| ≤ |d| := by
  unfold leadWeight
  split <;> simp

noncomputable def leadSlope (A B : Set Ω) (U V C₀ D₀ : Ω → ℝ) (z : Ω × Ω) : ℝ :=
  leadWeight (z.1 ∈ A) (z.2 ∈ B) (U z.1) (V z.2) (C₀ z.1) * D₀ z.1

theorem leadWeight_pair {m : MeasurableSpace Ω}
    (ha : MeasurableSet[m] A) (hb : MeasurableSet[mΩ] B)
    (hu : Measurable[m] U) (hv : Measurable[mΩ] V) (hc : Measurable[m] C₀) :
    Measurable[m.prod mΩ] (fun z : Ω × Ω =>
      leadWeight (z.1 ∈ A) (z.2 ∈ B) (U z.1) (V z.2) (C₀ z.1)) := by
  have hf : Measurable[m.prod mΩ,m] (@Prod.fst Ω Ω) := @measurable_fst _ _ m mΩ
  have hs : Measurable[m.prod mΩ,mΩ] (@Prod.snd Ω Ω) := @measurable_snd _ _ m mΩ
  exact @leadWeight_measurable (Ω × Ω) (m.prod mΩ) _ _ _ _ _
    (hf ha) (hs hb) (hu.comp hf) (hv.comp hs) (hc.comp hf)

theorem leadSlope_measurable (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hu : Measurable U) (hv : Measurable V) (hc : Measurable C₀) (hd : Measurable D₀) :
    Measurable (leadSlope A B U V C₀ D₀) :=
  (leadWeight_pair ha hb hu hv hc).mul (hd.comp measurable_fst)

omit mΩ in
theorem leadSlope_abs (A B : Set Ω) (U V C₀ D₀ : Ω → ℝ) (z : Ω × Ω) :
    |leadSlope A B U V C₀ D₀ z| ≤ |D₀ z.1| := leadWeight_mul_abs _ _ _ _ _ _

end FPP3
