module

public import FPP3.Slots.Moves
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing an output set across a subdivision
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

theorem CutMoves.restrict_source {S : Set Ω}
    (hs : ∀ᵐ x ∂P.restrict r.domain, x ∈ S → x ∈ U) (hv : d₀.sends a b h U V) :
    d₀.sends a b h S V := by
  obtain ⟨D,hm,hd,he⟩ := hv
  obtain ⟨E,hm',he',hh⟩ := slot_full ((ae_restrict_iff' r.meas).mp hs)
  exact ⟨D ∩ E,hm.inter hm',hd.and he',
    fun x hx y hy hu hg => he _ hx.1 _ hy.1 (hh x hx.2 hg hu) hg⟩

theorem CutMoves.restrict_slots (hac : a ≤ c) (hdb : d ≤ b)
    (hv : d₀.sends a b h U V) : d₀.sends c d h U V := by
  obtain ⟨D,hm,hd,he⟩ := hv
  exact ⟨D,hm,hd,fun x hx y hy hu hg hw =>
    he x hx y hy hu hg (hw.mono fun _ _ => d₀.step_mono hac hdb)⟩

theorem CutMoves.one {p : ℝ} (hc : d₀.capacity p)
    (hj : a ≤ j.val) (hk : (j.val : ℝ) + 1 ≤ b)
    (hu : MeasurableSet U) (hv : MeasurableSet V)
    (hr : ∀ᵐ x ∂P.restrict r.domain, x ∈ U → x ∈ d₀.ready a b)
    (hs : d₀.sends a b 1 U V) :
    (P.restrict r.domain).real U ≤ p * (P.restrict r.domain).real V := by
  obtain ⟨D,hm,hd,he⟩ := hs
  let A := (U ∩ d₀.ready a b) ∩ D
  let B := (V ∪ Dᶜ) ∩ r.domain
  have ha : A =ᵐ[P] U ∩ r.domain := by
    filter_upwards [hd,(ae_restrict_iff' r.meas).mp hr] with x hx h
    exact propext ⟨fun h => ⟨h.1.1,h.1.2.1⟩,fun h' => ⟨⟨h'.1,h h'.2 h'.1⟩,hx⟩⟩
  have hb : B =ᵐ[P] V ∩ r.domain := by
    filter_upwards [hd] with x hx
    simp [B,hx]
  rw [measureReal_def,measureReal_def,Measure.restrict_apply hu,Measure.restrict_apply hv,
    ← measure_congr ha,← measure_congr hb]
  refine hc j A B ((hu.inter (d₀.ready_meas a b)).inter hm)
    ((hv.union hm.compl).inter r.meas) (fun _ hx => hx.1.2.1) ?_ inter_subset_right ?_
  · intro x hx
    exact (d₀.ready_iff.mp hx.1.2).2 j (by linarith only [hk]) (by linarith only [hj])
  intro x hx y hxy
  refine ⟨?_,d₀.target hxy⟩
  by_cases hy : y ∈ D
  · exact Or.inl (he _ hx.2 _ hy hx.1.1 (d₀.source hxy)
      (changeWalk.single ⟨j,hj,hk,hxy⟩))
  exact Or.inr hy

variable [TopologicalSpace Ω] [PolishSpace Ω] [BorelSpace Ω]

theorem CutMoves.divide (hab : a < b) (hbc : b < c)
    (hu : MeasurableSet U) (hv : MeasurableSet V)
    (hr : ∀ᵐ x ∂P.restrict r.domain, x ∈ U → x ∈ d₀.ready a c)
    (hs : d₀.sends a c (k+h) U V) :
    ∃ O, MeasurableSet O ∧ d₀.sends b c h U O ∧
      (∀ᵐ x ∂P.restrict r.domain, x ∈ O → x ∈ d₀.ready a b) ∧ d₀.sends a b k O V := by
  obtain ⟨D,hm,hd,he⟩ := hs
  obtain ⟨E,hm',he',hh⟩ := slot_full ((ae_restrict_iff' r.meas).mp hr)
  let A := (U ∩ D) ∩ r.domain
  let B := Vᶜ ∩ D
  have h₁ := changeWalk.reachable (d₀.step_meas b c) ((hu.inter hm).inter r.meas) h
  have hflip : MeasurableSet {p : Ω × Ω | d₀.step a b p.2 p.1} :=
    measurable_swap (d₀.step_meas a b)
  have h₂ := changeWalk.reachable (R := fun x y => d₀.step a b y x) hflip
    (hv.compl.inter hm) k
  have hsep : Disjoint {z | ∃ x ∈ A, changeWalk (d₀.step b c) h x z}
      {z | ∃ y ∈ B, changeWalk (fun t u => d₀.step a b u t) k y z} := by
    refine disjoint_left.mpr ?_
    rintro z ⟨x,hx,hxz⟩ ⟨y,hy,hyz⟩
    apply hy.1
    apply he _ hx.1.2 _ hy.2 hx.1.1 hx.2
    rw [Nat.add_comm]
    exact (hxz.mono fun _ _ => d₀.step_mono hab.le le_rfl).append
      (hyz.flip.mono fun _ _ => d₀.step_mono le_rfl hbc.le)
  obtain ⟨O,hO,ho,hmO⟩ := h₁.measurablySeparable h₂ hsep
  refine ⟨O ∩ d₀.ready a b,hmO.inter (d₀.ready_meas _ _),?_,
    Eventually.of_forall (fun _ hx => hx.2),?_⟩
  · refine ⟨D ∩ E,hm.inter hm',hd.and he',?_⟩
    intro x hx y _ hu hg hw
    exact ⟨hO ⟨x,⟨⟨hu,hx.1⟩,hg⟩,hw⟩,
      d₀.walk_ready (d₀.ready_sub (hh _ hx.2 hg hu) le_rfl hbc.le) hw⟩
  refine ⟨D,hm,hd,?_⟩
  intro x _ y hy hx _ hw
  by_contra hn
  exact disjoint_left.mp ho (show x ∈ {z | ∃ y ∈ B,
    changeWalk (fun t u => d₀.step a b u t) k y z} from ⟨y,⟨hn,hy⟩,hw.flip⟩) hx.1

end FPP3
