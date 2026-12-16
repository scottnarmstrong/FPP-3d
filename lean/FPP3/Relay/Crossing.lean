module

public import FPP3.Relay.Budget
public import FPP3.Relay.Layer

/-!
# First crossing of a level by the cumulative record weight
-/

@[expose] public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {a b H s : ℝ} {f g : Ω → ℝ} (r : RelayRecords μ N H)

/-- Sum of the first `n` terms in the level. -/
noncomputable def RelayRecords.through (a b : ℝ) (g : Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ :=
  ∑ i ∈ Finset.univ.filter (fun j : Fin N => j.val < n), relayLength a b i * r.weight i g ω

/-- Event that cell `j` crosses the specified level. -/
def RelayRecords.crossing (a b : ℝ) (g : Ω → ℝ) (j : Fin N) (s : ℝ) : Set Ω :=
  {ω | r.through a b g j.val ω < s ∧ s ≤ r.through a b g (j.val + 1) ω}

theorem RelayRecords.through_zero (a b : ℝ) (g : Ω → ℝ) (ω : Ω) :
    r.through a b g 0 ω = 0 := by
  simp [RelayRecords.through]

theorem RelayRecords.through_all (a b : ℝ) (g : Ω → ℝ) (ω : Ω) :
    r.through a b g N ω = r.level a b g ω := by
  simp [RelayRecords.through, RelayRecords.level]

theorem RelayRecords.through_succ (a b : ℝ) (g : Ω → ℝ) (j : Fin N) (ω : Ω) :
    r.through a b g (j.val + 1) ω =
      r.through a b g j.val ω + relayLength a b j * r.weight j g ω := by
  have he : Finset.univ.filter (fun i : Fin N => i.val < j.val + 1) =
      insert j (Finset.univ.filter fun i : Fin N => i.val < j.val) := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.ext_iff]
    omega
  unfold RelayRecords.through
  rw [he, Finset.sum_insert (by simp), add_comm]

theorem RelayRecords.through_meas (a b : ℝ) (g : Ω → ℝ) (j : Fin N)
    (n : ℕ) (hn : n ≤ j.val + 1) : Measurable[r.past j] (r.through a b g n) := by
  refine Finset.measurable_fun_sum _ fun i hi => measurable_const.mul ?_
  have hi' := (Finset.mem_filter.mp hi).2
  exact (r.weight_meas i g).mono (r.mono (show i ≤ j from Nat.le_of_lt_succ (hi'.trans_le hn))) le_rfl

theorem RelayRecords.crossing_meas (a b : ℝ) (g : Ω → ℝ) (j : Fin N) (s : ℝ) :
    MeasurableSet[r.past j] (r.crossing a b g j s) :=
  (measurableSet_lt (r.through_meas a b g j _ j.val.le_succ) measurable_const).inter
    (measurableSet_le measurable_const (r.through_meas a b g j _ le_rfl))

variable [IsFiniteMeasure μ]

theorem RelayRecords.crossing_bounds (w : RelayWindow N a b) (hg : RelayBound μ g 1) (j : Fin N) :
    ∀ᵐ ω ∂μ, 0 ≤ r.through a b g j.val ω ∧
      r.through a b g j.val ω ≤ r.through a b g (j.val + 1) ω ∧
      r.through a b g (j.val + 1) ω ≤ b - a := by
  filter_upwards [ae_all_iff.mpr (fun i => (r.weight_bound i hg).nonneg),
    (r.level_bound w hg).upper] with ω hω h
  have hp (i : Fin N) : 0 ≤ relayLength a b i * r.weight i g ω :=
    mul_nonneg (relayLength_nonneg _ _ _) (hω i)
  refine ⟨Finset.sum_nonneg fun i _ => hp i, ?_, ?_⟩
  · rw [r.through_succ]
    exact le_add_of_nonneg_right (hp j)
  · exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun i _ _ => hp i)).trans h

theorem RelayRecords.integral_crossing (w : RelayWindow N a b) (hg : RelayBound μ g 1)
    (hf : Integrable f μ) (j : Fin N) :
    IntegrableOn (fun s => ∫ ω in r.crossing a b g j s, f ω ∂μ) (Ioc 0 (b - a)) ∧
      (∫ s in Ioc 0 (b - a), ∫ ω in r.crossing a b g j s, f ω ∂μ) =
        relayLength a b j * ∫ ω, f ω * r.weight j g ω ∂μ := by
  obtain ⟨hi, he⟩ := relay_layer
    ((r.through_meas a b g j _ j.val.le_succ).mono (r.le j) le_rfl)
    ((r.through_meas a b g j _ le_rfl).mono (r.le j) le_rfl) (r.crossing_bounds w hg j) hf
  refine ⟨hi, he.trans ?_⟩
  simp_rw [r.through_succ a b g j, add_sub_cancel_left, mul_left_comm (f _) (relayLength a b j)]
  rw [integral_const_mul]

theorem RelayRecords.crossing_diff (w : RelayWindow N a b) (hg : RelayBound μ g 1)
    (hf : Integrable f μ) (j : Fin N) (s : ℝ) :
    (∫ ω in r.crossing a b g j s, f ω ∂μ) =
      (∫ ω in {ω | s ≤ r.through a b g (j.val + 1) ω}, f ω ∂μ) -
      (∫ ω in {ω | s ≤ r.through a b g j.val ω}, f ω ∂μ) := by
  have hu := measurableSet_le (measurable_const (a := s))
    ((r.through_meas a b g j _ le_rfl).mono (r.le j) le_rfl)
  have hl := measurableSet_le (measurable_const (a := s))
    ((r.through_meas a b g j _ j.val.le_succ).mono (r.le j) le_rfl)
  rw [← integral_indicator (r.le j _ (r.crossing_meas a b g j s)),
    ← integral_indicator hu, ← integral_indicator hl,
    ← integral_sub (hf.indicator hu) (hf.indicator hl)]
  refine integral_congr_ae ?_
  filter_upwards [r.crossing_bounds w hg j] with ω hω
  rcases le_or_gt s (r.through a b g j.val ω) with h | h
  · simp [RelayRecords.crossing, h, h.trans hω.2.1, h.not_gt]
  · simp [RelayRecords.crossing, Set.indicator, h, h.not_ge]

theorem RelayRecords.sum_crossing (w : RelayWindow N a b) (hg : RelayBound μ g 1)
    (hf : Integrable f μ) (hs : 0 < s) :
    ∑ j, (∫ ω in r.crossing a b g j s, f ω ∂μ) =
      ∫ ω in {ω | s ≤ r.level a b g ω}, f ω ∂μ := by
  let v : ℕ → ℝ := fun n => ∫ ω in {ω | s ≤ r.through a b g n ω}, f ω ∂μ
  have he := (Fin.sum_univ_eq_sum_range (fun n => v (n + 1) - v n) N).trans
    (Finset.sum_range_sub v N)
  simp_rw [r.crossing_diff w hg hf]
  simpa [v, r.through_zero, r.through_all, hs.not_ge] using he

end FPP3
