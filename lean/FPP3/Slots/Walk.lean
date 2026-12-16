module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separating reachable outputs from forbidden continuations
-/

@[expose] public section

open MeasureTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

/-- Paths of a specified length in the relation of single changes. -/
def changeWalk (R : Ω → Ω → Prop) : ℕ → Ω → Ω → Prop
  | 0, x, y => x = y
  | h+1, x, y => ∃ z, changeWalk R h x z ∧ R z y

variable {R T : Ω → Ω → Prop} {x y z : Ω} {h k : ℕ}

section
omit mΩ

theorem changeWalk.single (hr : R x y) : changeWalk R 1 x y :=
  ⟨x,rfl,hr⟩

theorem changeWalk.append (hx : changeWalk R h x y) (hy : changeWalk R k y z) :
    changeWalk R (h+k) x z := by
  induction k generalizing z with
  | zero =>
    change y = z at hy
    exact hy ▸ hx
  | succ k ih =>
    obtain ⟨w,hw,hz⟩ := hy
    exact ⟨w,ih hw,hz⟩

theorem changeWalk.mono (hw : changeWalk R h x y) (he : ∀ x y, R x y → T x y) :
    changeWalk T h x y := by
  induction h generalizing y with
  | zero => exact hw
  | succ h ih =>
    obtain ⟨z,hz,hy⟩ := hw
    exact ⟨z,ih hz,he _ _ hy⟩

theorem changeWalk.flip (hw : changeWalk R h x y) :
    changeWalk (fun t u => R u t) h y x := by
  induction h generalizing y with
  | zero => exact Eq.symm hw
  | succ h ih =>
    obtain ⟨z,hz,hy⟩ := hw
    rw [Nat.add_comm]
    exact (changeWalk.single (R := fun t u => R u t) hy).append (ih hz)

theorem changeWalk.propagate (hw : changeWalk R h x y) {p : Ω → Prop}
    (hx : p x) (he : ∀ x y, p x → R x y → p y) : p y := by
  induction h generalizing y with
  | zero => exact (show x = y from hw) ▸ hx
  | succ h ih =>
    obtain ⟨z,hz,hy⟩ := hw
    exact he _ _ (ih hz) hy

theorem changeWalk.price (hw : changeWalk R h x y)
    (he : ∀ x y, R x y → f y + 1 ≤ f x) : f y + h ≤ f x := by
  induction h generalizing y with
  | zero => simp [show x = y from hw]
  | succ h ih =>
    obtain ⟨z,hz,hy⟩ := hw
    rw [Nat.cast_succ]
    linarith only [ih hz,he _ _ hy]

end

theorem slot_full {p : Ω → Prop} (hp : ∀ᵐ x ∂P, p x) :
    ∃ D, MeasurableSet D ∧ (∀ᵐ x ∂P, x ∈ D) ∧ ∀ x ∈ D, p x := by
  obtain ⟨S,hs,hm,hz⟩ := exists_measurable_superset_of_null (ae_iff.mp hp)
  refine ⟨Sᶜ,hm.compl,?_,fun x hx => of_not_not fun h => hx (hs h)⟩
  rw [ae_iff]
  simpa only [mem_compl_iff,not_not,ofPred_mem_eq] using hz

omit [MeasurableSpace Ω] in
theorem slot_analytic_inter [TopologicalSpace Ω] [T2Space Ω]
    (hU : AnalyticSet U) (hV : AnalyticSet V) : AnalyticSet (U ∩ V) := by
  let A (b : Bool) := if b then U else V
  have he : U ∩ V = ⋂ b, A b := by ext x; simp [A,and_comm]
  rw [he]
  exact AnalyticSet.iInter fun b => by cases b <;> simp [A,hU,hV]

variable [TopologicalSpace Ω] [PolishSpace Ω] [BorelSpace Ω]

theorem changeWalk.reachable (hm : MeasurableSet {p : Ω × Ω | R p.1 p.2})
    (hU : MeasurableSet U) (h : ℕ) :
    AnalyticSet {y | ∃ x ∈ U, changeWalk R h x y} := by
  induction h with
  | zero => simpa [changeWalk] using hU.analyticSet
  | succ h ih =>
    let B := {z | ∃ x ∈ U, changeWalk R h x z}
    let A := {p : Ω × Ω | R p.1 p.2}
    have he : {y | ∃ x ∈ U, changeWalk R (h+1) x y} = Prod.snd '' (Prod.fst ⁻¹' B ∩ A) := by
      ext y
      constructor
      · rintro ⟨x,hx,z,hz,hy⟩
        exact ⟨(z,y),⟨⟨x,hx,hz⟩,hy⟩,rfl⟩
      rintro ⟨⟨z,y⟩,⟨⟨x,hx,hz⟩,hy⟩,rfl⟩
      exact ⟨x,hx,z,hz,hy⟩
    rw [he]
    exact (slot_analytic_inter (ih.preimage continuous_fst) hm.analyticSet).image_of_continuous
      continuous_snd

end FPP3
