module

public import FPP3.Slots.MovesCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous transport of all later weights
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable {r : CutList P N ι} {h k : ℕ} {x y : Ω}
variable (d₀ : CutMoves r)

variable [IsProbabilityMeasure P] [Fintype ι]

theorem CutMoves.early (hH : ∀ j, r.capacity j ≤ H)
    (hf : RelayBound (P.restrict r.domain) f 1) (hv : MeasurableSet V)
    (hs : d₀.sends a b h {x | 0 < f x} V)
    (S : Finset (Fin N)) (t : Fin N → ℝ)
    (hj : ∀ j ∈ S, b < (j.val : ℝ) + 1) (ht : ∀ j ∈ S, 0 ≤ t j) (s : ℝ) :
    d₀.sends a b h ({x | 0 < f x} ∩ {x | s ≤ ∑ j ∈ S, t j * (r.records hH).weight j f x})
      (V ∩ {x | s ≤ ∑ j ∈ S,
        t j * (r.records hH).weight j (V.indicator (fun _ => 1)) x}) := by
  obtain ⟨D,_,hd,he⟩ := hs
  have hw (j : Fin N) := (r.weight_cell hH j hf).and
    (r.weight_cell hH j (relayBound_one (P.restrict r.domain) hv))
  have hg (j : Fin N) (i : ι) := (r.cut i).avg_ae (hd.and (r.cell_bound hf j i).upper)
  obtain ⟨E,hm,hu,hh⟩ := slot_full (hd.and ((ae_all_iff.mpr hw).and
    (ae_all_iff.mpr fun j => ae_all_iff.mpr (hg j))))
  refine ⟨E,hm,hu,?_⟩
  intro x hx y hy hx' hG hxy
  have h₁ := hh x hx
  have h₂ := hh y hy
  refine ⟨he _ h₁.1 _ h₂.1 hx'.1 hG hxy,?_⟩
  rw [mem_ofPred_eq]
  have hl := hx'.2
  rw [mem_ofPred_eq] at hl
  refine hl.trans (Finset.sum_le_sum ?_)
  intro j hj'
  obtain ⟨i,hi⟩ := r.cover j x hG
  have hyi := (d₀.walk_before (hj j hj') hi hxy).1
  apply mul_le_mul_of_nonneg_left _ (ht j hj')
  rw [(h₁.2.1 j).1 i hi,(h₂.2.1 j).2 i hyi]
  exact d₀.lift_one (hj j hj') hi hxy hv he (h₁.2.2 j i) ((h₂.2.2 j i).mono fun _ hz => hz.1)

variable [TopologicalSpace Ω] [PolishSpace Ω] [BorelSpace Ω]

/-- Every measurable one-step system with the local cut properties gives
the full interval comparison for any number of changes. -/
noncomputable def CutMoves.changes {p : ℝ} (hH : ∀ j, r.capacity j ≤ H)
    (hp : d₀.capacity p) : RelayChanges (r.records hH) p where
  ready := d₀.ready
  sends := d₀.sends
  ready_mono := fun _ h _ h' => Eventually.of_forall fun _ hx => d₀.ready_sub hx h h'
  sends_mono := fun _ _ _ _ _ => d₀.restrict_source
  sends_sub := fun _ h _ h' _ _ _ _ => d₀.restrict_slots h h'
  unit := fun _ ⟨_,hj,hk⟩ => d₀.one hp hj hk
  compose := fun _ h h' _ _ => d₀.divide h h'
  late := fun _ _ _ _ _ _ _ hs _ hj _ => d₀.late hs hj
  early := fun _ _ h _ hf hv _ hs => d₀.early hH hf hv
    (d₀.restrict_slots le_rfl h.le hs)

end FPP3
