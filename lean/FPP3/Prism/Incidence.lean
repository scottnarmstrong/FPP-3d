module

public import FPP3.Prism.Collision
import Mathlib.Tactic.Linarith

/-!
# Transferring conditional mass bounds between nearby positions

The nearby coarse position need not be determined by the fine one.
It is enough that each fine value has a short list of possible coarse
values on a large event.
-/

public section

open MeasureTheory Set Filter Finset

namespace FPP3

variable {Ω ι κ : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E F : Set Ω} {D : Ω → ι} {C : Ω → κ}
  {α : ℝ}

theorem finite_event_cover {A : ι → Set Ω} {s : Finset ι}
    (hE : MeasurableSet E) (hA : ∀ i ∈ s, MeasurableSet (A i))
    (h : ∀ ω ∈ E, ∃ i ∈ s, ω ∈ A i) :
    ∀ᵐ ω ∂P, eventMass P m E ω ≤ ∑ i ∈ s, eventMass P m (A i) ω := by
  let f := fun i => (A i).indicator (fun _ => (1 : ℝ))
  have hi (i) (hi : i ∈ s) : Integrable (f i) P := (integrable_const _).indicator (hA i hi)
  have hl (ω) : E.indicator (fun _ => (1 : ℝ)) ω ≤ (∑ i ∈ s, f i) ω := by
    rw [Finset.sum_apply]
    have hn (i) (_ : i ∈ s) : 0 ≤ f i ω := indicator_nonneg (fun _ _ => zero_le_one) _
    by_cases hω : ω ∈ E
    · obtain ⟨i, his, hiω⟩ := h ω hω
      rw [indicator_of_mem hω]
      refine le_trans ?_ (single_le_sum hn his)
      exact (indicator_of_mem hiω (fun _ => (1 : ℝ))).ge
    rw [indicator_of_notMem hω]
    exact sum_nonneg hn
  have hh := condExp_mono (m := m) ((integrable_const _).indicator hE)
    (integrable_finsetSum' s hi) (Eventually.of_forall hl)
  have he := condExp_finsetSum (s := s) (f := f) hi m
  filter_upwards [hh, he] with ω hω heω
  rw [heω, Finset.sum_apply] at hω
  exact hω

theorem incident_symbol_bound (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hc : ∀ j, MeasurableSet {ω | C ω = j}) (hE : MeasurableSet E) (hF : MeasurableSet F)
    (hEF : E ⊆ F) {A : ι → Finset κ} (h : ∀ ω ∈ E, C ω ∈ A (D ω))
    (hcap : ∀ j, ∀ᵐ ω ∂P, symbolMass P m C F j ω ≤ α) (i : ι) :
    ∀ᵐ ω ∂P, symbolMass P m D E i ω ≤ (A i).card * α := by
  have hl := finite_event_cover (P := P) (m := m) (A := fun j => F ∩ {ω | C ω = j})
    (s := A i) (hE.inter (hd i)) (fun j _ => hF.inter (hc j)) (fun ω hω =>
      ⟨C ω, (show D ω = i from hω.2) ▸ h ω hω.1, hEF hω.1, rfl⟩)
  filter_upwards [hl, (Finset.eventually_all (A i)).mpr (fun j _ => hcap j)] with ω hω hs
  rw [← nsmul_eq_mul, ← Finset.sum_const]
  exact hω.trans (sum_le_sum hs)

/-- Restricting the event by a conditional mass cap costs collision
energy divided by the cap. A list of N possibilities gives cap N α. -/
theorem exists_incident_cap [Fintype κ] {N : ℕ} (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hc : ∀ j, MeasurableSet {ω | C ω = j})
    (hE : MeasurableSet E) (hα : 0 < α) {A : ι → Finset κ}
    (hcard : ∀ i, (A i).card ≤ N) (h : ∀ ω ∈ E, C ω ∈ A (D ω)) :
    ∃ G : Set Ω, MeasurableSet G ∧ G ⊆ E ∧
      P.real Gᶜ ≤ P.real Eᶜ + collisionEnergy P m C univ / α ∧
      ∀ i, ∀ᵐ ω ∂P, symbolMass P m D G i ω ≤ N * α := by
  obtain ⟨F, hF, _, hprob, hcap⟩ := exists_capped_event (P := P) hα hm hc MeasurableSet.univ
  have hh (j) : ∀ᵐ ω ∂P, symbolMass P m C F j ω ≤ α := by
    refine eventMass_le_of_le_on hα.le hm (hF.inter (hc j)) ?_
    filter_upwards [hcap] with ω hω hmem
    have hc' : C ω = j := hmem.2
    exact hc' ▸ hω hmem.1
  refine ⟨E ∩ F, hE.inter hF, inter_subset_left, ?_, ?_⟩
  · rw [compl_inter]
    rw [← Set.compl_eq_univ_sdiff] at hprob
    exact (measureReal_union_le Eᶜ Fᶜ).trans (add_le_add le_rfl hprob)
  intro i
  have hi := incident_symbol_bound hd hc (hE.inter hF) hF inter_subset_right
    (A := A) (fun ω hω => h ω hω.1) hh i
  exact hi.mono fun ω hω =>
    hω.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast hcard i) hα.le)

end FPP3
