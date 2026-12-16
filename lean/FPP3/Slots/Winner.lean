module

public import FPP3.Slots.TrackMeas
public import Mathlib.Order.PiLex
public import Mathlib.Data.Prod.Lex
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing the first minimizing path
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}

/-- Compare vertices by their two coordinates and then paths by their first
different vertex. This order will only be used to resolve ties. -/
noncomputable def slotCode (p : Fin (M + 1) → BraidSpace) :
    Lex (Fin (M + 1) → Lex (Fin 2 → ℝ)) :=
  toLex fun i => toLex fun j => p i j

theorem slotCode_injective : Function.Injective (slotCode (M := M)) := by
  intro p q h
  have he := toLex.injective h
  funext i
  exact PiLp.ext fun j => congrFun (toLex.injective (congrFun he i)) j

def SlotWinner (X : Fin M → RationalField) (G : Finset BraidSpace) (W : ℚ)
    (p : Fin (M + 1) → BraidSpace) : Prop :=
  SlotLegal G W p ∧ ∀ q, SlotLegal G W q →
    slotCost X W p ≤ slotCost X W q ∧ (slotCost X W p = slotCost X W q → slotCode p ≤ slotCode q)

theorem SlotWinner.unique (h : SlotWinner X G W p) (h' : SlotWinner X G W q) : p = q := by
  have h₁ := h.2 q h'.1
  have h₂ := h'.2 p h.1
  have he := h₁.1.antisymm h₂.1
  exact slotCode_injective ((h₁.2 he).antisymm (h₂.2 he.symm))

theorem slotWinner_meas (G : Finset BraidSpace) (hW : 0 < W) (p : Fin (M + 1) → BraidSpace) :
    MeasurableSet {X | SlotWinner X G W p} := by
  refine MeasurableSet.inter (.const _) (slotLegal_all fun q _ => ?_)
  have hp := slotCost_measurable W hW p
  have hq := slotCost_measurable W hW q
  exact (measurableSet_le hp hq).inter
    ((measurableSet_eq_fun hp hq).imp (MeasurableSet.const _))

theorem slotWinner_exists (X : Fin M → RationalField) (hG : 0 ∈ G) (hW : 0 < W) :
    ∃ p, SlotWinner X G W p := by
  classical
  let L := (slotLegal_finite (M := M) G W).toFinset
  have hm (p : Fin (M + 1) → BraidSpace) : p ∈ L ↔ SlotLegal G W p := by simp [L]
  have h₀ : L.Nonempty :=
    ⟨fun _ => 0,(hm _).2 ⟨rfl,rfl,fun _ => hG,fun _ => by simp [hW.le]⟩⟩
  obtain ⟨p,hp,hle⟩ := L.exists_min_image (fun q => toLex (slotCost X W q,slotCode q)) h₀
  refine ⟨p,(hm _).1 hp,fun q hq => ?_⟩
  rcases Prod.Lex.toLex_le_toLex.mp (hle q ((hm _).2 hq)) with h|⟨he,hc⟩
  · exact ⟨h.le,fun he => (h.ne he).elim⟩
  exact ⟨he.le,fun _ => hc⟩

/-- Grid data are deterministic. -/
structure SlotGrid where
  grid : Finset BraidSpace
  W : ℚ
  root : 0 ∈ grid
  width : 0 < W

variable (g : SlotGrid)

noncomputable def SlotGrid.win (X : Fin M → RationalField) :=
  (slotWinner_exists X g.root g.width).choose

theorem SlotGrid.winner (X : Fin M → RationalField) :
    SlotWinner X g.grid g.W (g.win X) :=
  (slotWinner_exists X g.root g.width).choose_spec

theorem SlotGrid.legal (X : Fin M → RationalField) :
    SlotLegal g.grid g.W (g.win X) := (g.winner X).1

theorem SlotGrid.win_eq (X : Fin M → RationalField) :
    g.win X = p ↔ SlotWinner X g.grid g.W p :=
  ⟨fun h => h ▸ g.winner X, fun h => (g.winner X).unique h⟩

noncomputable def SlotGrid.price (X : Fin M → RationalField) := slotCost X g.W (g.win X)

theorem SlotGrid.minimum (X : Fin M → RationalField) (hp : SlotLegal g.grid g.W p) :
    g.price X ≤ slotCost X g.W p := ((g.winner X).2 _ hp).1

theorem SlotGrid.bounds (hs : SlotSafe X g.grid g.W H S) :
    |g.price X| ≤ S := by
  obtain ⟨⟨p,hp,h⟩,hl,_⟩ := hs
  exact abs_le.mpr ⟨hl _ (g.legal X),(g.minimum _ hp).trans h⟩

end FPP3
