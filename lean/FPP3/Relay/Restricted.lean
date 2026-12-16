module

public import FPP3.Relay.BasicEstimate

/-!
# Estimates restricted by record tests on a neighboring interval
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N h : ℕ} {a b c d H K p₀ p m C t : ℝ} {f F : Ω → ℝ} {V S : Set Ω}
  {r : RelayRecords μ N H} (D : RelayChanges r p₀)

omit mΩ in
theorem relay_indicator_pos (S : Set Ω) (f : Ω → ℝ) :
    {ω | 0 < S.indicator f ω} = {ω | 0 < f ω} ∩ S := by
  ext ω
  by_cases h : ω ∈ S <;> simp [h]

theorem RelayBound.indicator_le (hf : RelayBound μ f K) (S : Set Ω) :
    S.indicator f ≤ᵐ[μ] f := by
  filter_upwards [hf.nonneg] with ω hω
  by_cases h : ω ∈ S
  · rw [indicator_of_mem h]
  · rwa [indicator_of_notMem h]

theorem RelayChanges.ready_sub (w : RelayWindow N a b) (hac : a ≤ c) (hcd : c < d) (hdb : d ≤ b)
    (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a b) :
    ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready c d := by
  filter_upwards [hr, D.ready_mono w hac hcd hdb] with ω hω h' h
  exact h' (hω h)

theorem RelayChanges.ready_restrict (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a b) (S : Set Ω) :
    ∀ᵐ ω ∂μ, 0 < S.indicator f ω → ω ∈ D.ready a b := by
  filter_upwards [hr] with ω hω h
  by_cases hm : ω ∈ S
  · rw [indicator_of_mem hm] at h
    exact hω h
  · simp [hm] at h

theorem RelayChanges.sends_level (w : RelayWindow N a c) (hab : a < b) (hbc : b < c)
    (hh : 0 < h) (hf : RelayBound μ f 1) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a c) (hs : D.sends a c h {ω | 0 < f ω} V)
    (s : ℝ) :
    D.sends a b h ({ω | 0 < f ω} ∩ {ω | s ≤ r.level b c f ω})
      (V ∩ {ω | s ≤ r.level b c (V.indicator fun _ => 1) ω}) := by
  have ha := D.early w hab hbc hh hf hV hr hs
    (Finset.univ.filter (fun i : Fin N => 0 < relayLength b c i)) (relayLength b c)
    (fun j hj => ((relayLength_pos hbc j).mp (Finset.mem_filter.mp hj).2).2)
    (fun _ _ => relayLength_nonneg _ _ _) s
  simpa only [r.level_restrict b c] using ha

variable [IsFiniteMeasure μ]

/-- Restrict a change in the right interval by an event at a preceding record. -/
theorem RelayChanges.apply_late (e : D.estimate m h p C) (hH : 0 < H)
    (hh : 0 < h) (hC : 0 ≤ C) (w : RelayWindow N a c) (hab : a < b) (hbc : b < c)
    (hl : c - b ≤ m) (hf : RelayBound μ f 1) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a c)
    (hs : D.sends b c h {ω | 0 < f ω} V) (j : Fin N) (hj : (j.val : ℝ) < b)
    (hS : MeasurableSet[r.past j] S) :
    (∫ ω in S, f ω ∂μ) ≤ p * μ.real (V ∩ S) + C * √(H * r.budget b c f) / (c - b) := by
  have wr := w.sub hab.le hbc le_rfl
  have hm := r.le j S hS
  have ht := D.late w hab hbc hh hf.positiveSet hV hr hs j hj S hS
  rw [← relay_indicator_pos] at ht
  have hu := D.apply_scaled e hH zero_le_one hC wr hl (hf.indicator hm) (hV.inter hm)
    (D.ready_restrict (D.ready_sub w hab.le hbc le_rfl hr) S) ht
    (by simpa only [one_pow, one_mul] using r.budget_mono wr hf (hf.indicator hm) (hf.indicator_le S)
      : 1 ^ 2 * r.budget b c (S.indicator f) ≤ r.budget b c f)
  simpa only [one_mul, integral_indicator hm] using hu

/-- Restrict a change in the left interval by a level of the next interval. -/
theorem RelayChanges.apply_early (e : D.estimate m h p C) (hH : 0 < H)
    (hh : 0 < h) (ht : 0 ≤ t) (hC : 0 ≤ C) (w : RelayWindow N a c)
    (hab : a < b) (hbc : b < c) (hl : b - a ≤ m)
    (hF : RelayBound μ F 1) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, 0 < F ω → ω ∈ D.ready a c)
    (hs : D.sends a c h {ω | 0 < F ω} V)
    (hB : t ^ 2 * r.budget a b F ≤ r.budget a b f) (s : ℝ) :
    t * (∫ ω in {ω | s ≤ r.level b c F ω}, F ω ∂μ) ≤
      t * p * μ.real (V ∩ {ω | s ≤ r.level b c (V.indicator fun _ => 1) ω}) +
        C * √(H * r.budget a b f) / (b - a) := by
  have wa := w.sub le_rfl hab hbc.le
  have wj := w.sub hab.le hbc le_rfl
  have hm := measurableSet_le (measurable_const (a := s)) (r.level_bound wj hF).meas
  have hg := measurableSet_le (measurable_const (a := s)) (r.level_bound wj (relayBound_one μ hV)).meas
  have ht' := D.sends_level w hab hbc hh hF hV hr hs s
  rw [← relay_indicator_pos] at ht'
  have hu := D.apply_scaled e hH ht hC wa hl (hF.indicator hm) (hV.inter hg)
    (D.ready_restrict (D.ready_sub w le_rfl hab hbc.le hr) _) ht'
    ((mul_le_mul_of_nonneg_left (r.budget_mono wa hF (hF.indicator hm) (hF.indicator_le _))
      (sq_nonneg t)).trans hB)
  simpa only [integral_indicator hm] using hu

end FPP3
