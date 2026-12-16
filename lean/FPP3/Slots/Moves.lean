module

public import FPP3.Slots.CutBudget
public import FPP3.Slots.Walk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving one position at a time
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable {r : CutList P N ι} {h k : ℕ} {x y : Ω}

/-- Local moves at a marked position, before iterating them. No choice of a
transformation on null sets is needed. -/
structure CutMoves (r : CutList P N ι) where
  live : Fin N → Set Ω
  meas : ∀ j, MeasurableSet (live j)
  move : Fin N → Ω → Ω → Prop
  borel : ∀ j, MeasurableSet {p : Ω × Ω | move j p.1 p.2}
  source : ∀ {j x y}, move j x y → x ∈ r.domain
  target : ∀ {j x y}, move j x y → y ∈ r.domain
  preserve : ∀ {j k x y}, j ≠ k → move j x y → x ∈ live k → y ∈ live k
  later : ∀ {j k i x y}, j < k → move k x y → x ∈ r.cell j i →
    y ∈ r.cell j i ∧ (r.cut i).keeps x y
  before : ∀ {j k i x y}, k < j → move k x y → x ∈ r.cell j i →
    y ∈ r.cell j i ∧ ∀ z, (r.cut i).splice x z ∈ r.cell j i →
      (r.cut i).splice y z ∈ r.cell j i ∧
        move k ((r.cut i).splice x z) ((r.cut i).splice y z)

variable (d₀ : CutMoves r)

def CutMoves.ready (a b : ℝ) : Set Ω :=
  r.domain ∩ ⋂ j : Fin N, ⋂ (_ : (j.val : ℝ) < b ∧ a < (j.val : ℝ)+1), d₀.live j

def CutMoves.step (a b : ℝ) (x y : Ω) : Prop :=
  ∃ j : Fin N, a ≤ j.val ∧ (j.val : ℝ)+1 ≤ b ∧ d₀.move j x y

def CutMoves.sends (a b : ℝ) (h : ℕ) (U V : Set Ω) : Prop :=
  ∃ D : Set Ω, MeasurableSet D ∧ (∀ᵐ x ∂P, x ∈ D) ∧
    ∀ x ∈ D, ∀ y ∈ D, x ∈ U → x ∈ r.domain → changeWalk (d₀.step a b) h x y → y ∈ V

def CutMoves.capacity (p : ℝ) : Prop :=
  ∀ (j : Fin N) U V, MeasurableSet U → MeasurableSet V →
    U ⊆ r.domain → U ⊆ d₀.live j → V ⊆ r.domain →
    (∀ x ∈ U, ∀ y, d₀.move j x y → y ∈ V) → P.real U ≤ p * P.real V

theorem CutMoves.ready_iff :
    x ∈ d₀.ready a b ↔ x ∈ r.domain ∧
      ∀ j : Fin N, (j.val : ℝ) < b → a < (j.val : ℝ)+1 → x ∈ d₀.live j := by
  simp only [CutMoves.ready, mem_inter_iff, mem_iInter, and_imp]

theorem CutMoves.ready_meas (a b : ℝ) : MeasurableSet (d₀.ready a b) :=
  r.meas.inter (MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ => d₀.meas j)

theorem CutMoves.ready_sub (h : x ∈ d₀.ready a b) (hac : a ≤ c) (hdb : d ≤ b) :
    x ∈ d₀.ready c d := by
  rw [d₀.ready_iff] at h ⊢
  exact ⟨h.1,fun j hj hj' => h.2 j (hj.trans_le hdb) (hac.trans_lt hj')⟩

theorem CutMoves.step_meas (a b : ℝ) :
    MeasurableSet {p : Ω × Ω | d₀.step a b p.1 p.2} := by
  simp only [CutMoves.step, Set.ofPred_exists, Set.ofPred_and]
  refine MeasurableSet.iUnion fun j => ?_
  exact (MeasurableSet.const _).inter ((MeasurableSet.const _).inter (d₀.borel j))

theorem CutMoves.step_mono (hac : a ≤ c) (hdb : d ≤ b) (hxy : d₀.step c d x y) :
    d₀.step a b x y := by
  obtain ⟨j,hj,hj',he⟩ := hxy
  exact ⟨j,hac.trans hj,hj'.trans hdb,he⟩

theorem CutMoves.walk_ready (hx : x ∈ d₀.ready a b)
    (hw : changeWalk (d₀.step b c) h x y) : y ∈ d₀.ready a b := by
  refine hw.propagate (p := fun u => u ∈ d₀.ready a b) hx ?_
  rintro x y hx ⟨k,hk,_,hxy⟩
  apply d₀.ready_iff.mpr
  refine ⟨d₀.target hxy,fun j hj h' =>
    d₀.preserve ?_ hxy ((d₀.ready_iff.mp hx).2 j hj h')⟩
  rintro rfl
  exact hj.not_ge hk

theorem CutMoves.walk_target (hx : x ∈ r.domain) (hw : changeWalk (d₀.step a b) h x y) :
    y ∈ r.domain :=
  hw.propagate (p := fun u => u ∈ r.domain) hx
    (fun _ _ _ ⟨_,_,_,he⟩ => d₀.target he)

end FPP3
