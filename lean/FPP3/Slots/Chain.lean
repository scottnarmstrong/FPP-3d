module

public import FPP3.Slots.ActEvent
public import FPP3.Portal.Exchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A compact witness to the activation of an edge
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

theorem portal_regular_closed (W : ℚ) (z : BraidSpace) (H θ : ℝ) :
    IsClosed {u | PortalRegular u W z H θ} := by
  unfold PortalRegular
  refine closed_all fun _ => closed_all fun _ => closed_all fun _ => closed_all fun hst =>
    closed_all fun _ => closed_all fun a => closed_all fun b => ?_
  exact isClosed_le ((rationalCost_continuous hst a b).sub continuous_const).abs continuous_const

/-- Each of the first two changes prepares the next one. -/
structure SlotChain (ν : ProbabilityMeasure RationalField) (g : SlotGrid)
    (z : BraidSpace) (H ε ζ Λ θ δ : ℝ) where
  scale : PortalScale g.W H ε ζ Λ θ
  left : SlotLayer ν (-4) z H ε ζ Λ δ
  right : SlotLayer ν 3 z H ε ζ Λ δ
  mid : SlotLayer ν (-1/2) z H ε ζ Λ δ
  test : SlotStage mid univ
  second : SlotStage right test.rich
  start : SlotStage left second.rich
  fail : ν.toMeasure.real start.richᶜ ≤ 100 * δ
  meas : MeasurableSet start.rich

variable (C : SlotChain ν g z H ε ζ Λ θ δ)

def SlotChain.link (x y u : RationalField) : Prop :=
  (x,y) ∈ C.start.graph ∧ (y,u) ∈ C.second.graph ∧ PortalRegular x g.W z H θ

def SlotChain.active (u : RationalField) (a b : BraidSpace) : Prop :=
  dist a b ≤ (g.W : ℝ) / 10 ∧ ∃ x y, C.link x y u ∧
    (2 - ε / 10) * H ≤ slotGain g.W x u a b

theorem SlotChain.guards {x y : RationalField} (h : C.link x y u) :
    PortalGuards x y u g.W z H ε ζ Λ θ :=
  ⟨C.scale,h.2.2,(C.start.valid _ h.1).1,(C.second.valid _ h.2.1).1⟩

theorem SlotChain.active_meas (a b : BraidSpace) :
    MeasurableSet {u | C.active u a b} := by
  let V := {s : SlotPair × SlotPair | s.1.2 = s.2.1 ∧ PortalRegular s.1.1 g.W z H θ ∧
    (2 - ε / 10) * H ≤ slotGain g.W s.1.1 s.2.2 a b}
  have hv : IsClosed V := by
    have hc := rationalCost_continuous (neg_lt_self g.width) a b
    exact (isClosed_eq continuous_fst.snd continuous_snd.fst).inter
      (((portal_regular_closed g.W z H θ).preimage continuous_fst.fst).inter
        (isClosed_le continuous_const ((hc.comp continuous_fst.fst).sub (hc.comp continuous_snd.snd))))
  let D := (C.start.graph ×ˢ C.second.graph) ∩ V
  have hd : IsCompact D := (C.start.compact.prod C.second.compact).inter_right hv
  have he : {u | C.active u a b} = {_u : RationalField | dist a b ≤ (g.W : ℝ) / 10} ∩
      (fun s : SlotPair × SlotPair => s.2.2) '' D := by
    ext v
    constructor
    · rintro ⟨h,x,y,⟨h₁,h₂,h₃⟩,hp⟩
      exact ⟨h,((x,y),(y,v)),⟨⟨h₁,h₂⟩,rfl,h₃,hp⟩,rfl⟩
    rintro ⟨h,⟨⟨x,y⟩,⟨y',u⟩⟩,⟨⟨h₁,h₂⟩,hy,h₃,hp⟩,hu⟩
    change y = y' at hy
    change u = v at hu
    subst y' v
    exact ⟨h,x,y,⟨h₁,h₂,h₃⟩,hp⟩
  rw [he]
  exact (MeasurableSet.const _).inter (hd.image continuous_snd.snd).measurableSet

end FPP3
