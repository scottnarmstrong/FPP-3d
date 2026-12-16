module

public import FPP3.Slots.Fresh
public import IsotropicVariance.Infra.EfronStein.Coordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Resampling whole time blocks
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

open IsotropicVariance.Infra.EfronStein

variable {τ : Type*} [MeasurableSpace τ] (ν : Measure τ) [IsProbabilityMeasure ν]
    {M : ℕ} {l : Fin M} {x y : Fin M → τ}

noncomputable def blockCut (i : Fin M) :
    FreshCut (Measure.pi (fun _ : Fin M => ν)) where
  splice x y l := if l ≤ i then x l else y l
  law := by
    have hh := measurePreserving_resample (X := fun _ : Fin M => τ)
      (fun _ => ν) (Iic i)
    rw [Measure.infinitePi_eq_pi] at hh
    convert hh using 1
    ext z l
    by_cases h : l ≤ i <;> simp [h,resample,Function.uncurry]
  erase x y z := by
    ext l
    by_cases h : l ≤ i <;> simp [h]

theorem block_update (i : Fin M) :
    MeasurePreserving (fun x : (Fin M → τ) × τ => Function.update x.1 i x.2)
      ((Measure.pi fun _ : Fin M => ν).prod ν) (Measure.pi fun _ : Fin M => ν) := by
  have hh := measurePreserving_update_infinitePi (X := fun _ : Fin M => τ) (fun _ => ν) i
  rwa [Measure.infinitePi_eq_pi] at hh

theorem block_splice (i : Fin M) (x y : Fin M → τ) (l : Fin M) :
    (blockCut ν i).splice x y l = if l ≤ i then x l else y l := rfl

theorem block_keeps (i : Fin M) :
    (blockCut ν i).keeps x y ↔ ∀ l ≤ i, x l = y l := by
  constructor
  · intro h l hl
    have hh := congrFun (h y) l
    simpa only [block_splice,ite_eq_left hl] using hh
  intro h z
  ext l
  by_cases hl : l ≤ i
  · simp only [block_splice,ite_eq_left hl,h l hl]
  simp only [block_splice,ite_eq_right hl]

end FPP3
