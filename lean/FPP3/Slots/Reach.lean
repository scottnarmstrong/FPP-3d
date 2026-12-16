module

public import FPP3.Slots.Alarm
public import FPP3.Abundance.Selection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finding the two layers to change from the original winning step
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable {W : ℕ} {R S : ℝ} (A : MarkGrid W R)
    (C : ∀ z, SlotChain ν g z H ε ζ Λ θ δ)

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem MarkGrid.reach (he : g.W = (W:ℚ)) (hG : ∀ a ∈ g.grid, dist a 0 ≤ R)
    (hS : 3*H ≤ S) (hr : 2 ≤ Real.sqrt (Λ*H))
    (hs : SlotSafe X g.grid g.W H S) (i : Fin M)
    (hz : dist (g.win X i.castSucc) z ≤ 2) (hu : X i ∉ A.warning C z) :
    ∃ z' ∈ A.centers, X ∈ (C z').request S i := by
  obtain ⟨hl,hh⟩ := (C z).silent (fun h => hu (.inl h))
  have p := (C z).scale
  have hw : (g.W:ℝ) = W := by rw [he]; simp
  have hm := SlotGrid.short hs p.H_pos.le i
  obtain ⟨x,hx,hc⟩ := hl.locate p ((C z).start_regular hh) hz hm
  have hd : dist x 0 ≤ R + W := by
    have hg := hG _ ((g.legal X).2.2.1 i.castSucc)
    linarith only [hg,hx,hw,p.W_pos,dist_triangle x (g.win X i.castSucc) 0]
  obtain ⟨z',hz',hd'⟩ := A.cover x hd
  have hzz' : dist z z' ≤ (W:ℝ) := by
    linarith only [hz,hx,hw,p.W_ge,hd',dist_triangle_left x z (g.win X i.castSucc),
      dist_triangle_left z z' x,dist_comm x (g.win X i.castSucc),dist_comm z x]
  have hcl : z' ∈ A.close z := Finset.mem_filter.mpr ⟨hz',hzz'⟩
  have hv : X i ∉ (C z').alarm := fun h => hu (.inr (mem_iUnion₂.mpr ⟨z',hcl,h⟩))
  obtain ⟨hl',hh'⟩ := (C z').silent hv
  exact ⟨z',hz',(C z').request_of_midpoint hs hS hl' hh' (hd'.trans hr) hc⟩

theorem MarkGrid.select_tags {Q : ℕ} (hQ : 100 ≤ Q) (hW : 128 ≤ W) (hw : W ≤ Q)
    (hM : 4 ≤ M) (he : g.W = (W:ℚ)) (hG : ∀ x ∈ g.grid, dist x 0 ≤ R)
    (hS : 3*H ≤ S) (hr : 2 ≤ Real.sqrt (Λ*H))
    (hp : 16/(Q:ℝ) ≤ unitTail ν H) (hd : 0 < δ) (hd' : δ ≤ 1/(W:ℝ)^60)
    (h : ∀ z, ν.toMeasure.real {u | ¬PortalRegular u g.W z H θ} ≤ δ)
    (hs : (P).real {X | ¬SlotSafe X g.grid g.W H S} ≤ 1 / (M:ℝ)) :
    ∃ Z : Finset BraidSpace, Z ⊆ A.centers ∧ ∃ m : SlotMarking g Z,
      (∀ z : ↥Z, m.tag z = (C z).tag) ∧
        (M:ℝ)/(Q:ℝ)^14 ≤ ∑ i, (P).real (g.center S ∩ m.lit i) := by
  have hq : (0:ℝ) < Q := by exact_mod_cast (show 0 < Q by omega)
  exact A.abundant ν.toMeasure hQ hW hw hM he hG (fun z => (C z).tag)
    (fun i z => (C z).request S i) (fun i z => (C z).request_meas _ _)
    (fun i z => (C z).request_bound hq hp _ i) (A.warning C) (A.warning_meas C)
    (A.warning_bound C hW hd hd' h) hs (fun _ hx i _ => A.reach C he hG hS hr hx i)

end FPP3
