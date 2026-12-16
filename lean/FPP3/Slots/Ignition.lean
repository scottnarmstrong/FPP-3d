module

public import FPP3.Slots.TagChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Forcing a marked step through a nearby center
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

theorem SlotChain.ignite {u x : RationalField} (hx : X i = x) (h : C.link x u (Y i))
    (hoff : ∀ l, l ≠ i → X l = Y l) (hs : SlotSafe X g.grid g.W H S) (hS : 3 * H ≤ S)
    {w : BraidSpace} (hw : dist w z ≤ Real.sqrt (Λ * H))
    (hc : rationalCost (X i) (-g.W) 0 (g.win X i.castSucc) w +
          rationalCost (X i) 0 g.W w (g.win X i.succ) ≤
          rationalCost (X i) (-g.W) g.W (g.win X i.castSucc) (g.win X i.succ)) :
    Y ∈ C.output S i := by
  subst x
  have hg := C.guards h
  obtain ⟨hl,ha,hlow,hup⟩ := SlotGrid.activate hoff hs
    (fun a b => sub_nonneg.mpr (hg.price (neg_lt_self g.width) a b)) hg.saving_le
  have hh := hg.activate (SlotGrid.short hs C.scale.H_pos.le i) hw hc
  refine ⟨?_,hl,X i,u,h,hh.trans ha⟩
  change |g.price Y| ≤ 2 * S
  exact abs_le.mpr ⟨by linarith only [hlow,hS],by linarith only [hup,hS,C.scale.H_pos]⟩

theorem SlotChain.request_of_midpoint (hs : SlotSafe X g.grid g.W H S) (hS : 3 * H ≤ S)
    (hr : PortalRegular (X i) g.W z H θ) (hu : X i ∈ C.start.rich)
    {w : BraidSpace} (hw : dist w z ≤ Real.sqrt (Λ * H))
    (hc : rationalCost (X i) (-g.W) 0 (g.win X i.castSucc) w +
          rationalCost (X i) 0 g.W w (g.win X i.succ) ≤
          rationalCost (X i) (-g.W) g.W (g.win X i.castSucc) (g.win X i.succ)) :
    X ∈ C.request S i := by
  refine SlotStage.likely hu fun u h => ?_
  have h₁ : Function.update X i u i ∈ C.second.rich := by
    rw [Function.update_self]
    exact (C.start.valid _ h).2
  refine SlotStage.likely h₁ fun v hv => ?_
  rw [Function.update_self] at hv
  rw [Function.update_idem]
  refine C.ignite (u := u) rfl ⟨h,?_,hr⟩ (fun l hl => (Function.update_of_ne hl v X).symm)
    hs hS hw hc
  rw [Function.update_self]
  exact hv

theorem SlotChain.start_regular (hx : u ∈ C.start.rich) : RegularField u := by
  have hh : 0 < (C.left.κ u).real {v | (u,v) ∈ C.start.graph} :=
    lt_of_lt_of_le (by norm_num) (C.start.chance hx)
  obtain ⟨v,hv⟩ := nonempty_of_measure_ne_zero ((measureReal_ne_zero_iff).mp hh.ne')
  exact (C.start.valid (u,v) hv).1.old

end FPP3
