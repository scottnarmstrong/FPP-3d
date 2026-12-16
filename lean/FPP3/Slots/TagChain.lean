module

public import FPP3.Slots.Chain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Turning a witnessed saving into a tag and a test
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable (C : SlotChain ν g z H ε ζ Λ θ δ) {S Q : ℝ}

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

def SlotChain.tag : SlotTag g z where
  mark := C.active
  meas := C.active_meas
  near := by
    rintro u a b ⟨hl,x,y,h,hc⟩
    exact (C.guards h).endpoints hl hc
  cross := by
    rintro u a b c d ⟨_,x,y,h,hc⟩ ⟨_,x',y',h',hc'⟩
    rw [add_comm]
    exact (C.guards h).cross (C.guards h') hc hc'

theorem SlotChain.rich (h : C.tag.mark u a b) : u ∈ C.test.rich := by
  obtain ⟨_,_,_,hl,_⟩ := h
  exact (C.second.valid _ hl.2.1).2

theorem SlotChain.drop (h : C.tag.mark u a b) (ht : (u,v) ∈ C.test.graph) :
    g.drop u v a b := by
  obtain ⟨hl,_,_,hp,hc⟩ := h
  have he := (C.guards hp).maximal (C.test.valid _ ht).1 hl hc
  exact ⟨he.1,fun c _ d _ => he.2 c d⟩

theorem SlotChain.test_shift (h : C.tag.atStep X i) (ht : (X i,v) ∈ C.test.graph) :
    g.shift i X (Function.update X i v) := by
  refine ⟨fun l hl => (Function.update_of_ne hl v X).symm,?_⟩
  rw [Function.update_self]
  exact C.drop h ht

def SlotChain.output (S : ℝ) (i : Fin M) : Set (Fin M → RationalField) :=
  g.center S ∩ {X | C.tag.atStep X i}

def SlotChain.request (S : ℝ) (i : Fin M) : Set (Fin M → RationalField) :=
  C.left.likely i (C.right.likely i (C.output S i))

theorem SlotChain.output_meas (S : ℝ) (i : Fin M) : MeasurableSet (C.output S i) :=
  (g.center_meas S).inter (C.tag.step_meas i)

theorem SlotChain.request_meas (S : ℝ) (i : Fin M) : MeasurableSet (C.request S i) :=
  C.left.likely_meas _ (C.right.likely_meas _ (C.output_meas _ _))

theorem SlotChain.request_bound (hQ : 0 < Q) (hp : 16 / Q ≤ unitTail ν H)
    (S : ℝ) (i : Fin M) :
    (P).real (C.request S i) ≤ (2 * Q)^2 * (P).real (C.output S i) := by
  rw [sq,mul_assoc]
  exact (C.left.charge i (C.right.likely_meas i (C.output_meas _ _))
    (C.left.inv_le hQ hp)).trans (mul_le_mul_of_nonneg_left
    (C.right.charge i (C.output_meas _ _) (C.right.inv_le hQ hp)) (by positivity))

end FPP3
