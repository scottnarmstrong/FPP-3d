module

public import FPP3.Relay.Weight
public import FPP3.Relay.Window
import Mathlib.Tactic.Ring

/-!
# Comparing sums of squares

For two inputs the comparison only needs to hold after conditioning
at the last record used in the interval.
-/

@[expose] public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {a b c H K L t : ℝ} {f F : Ω → ℝ} (r : RelayRecords μ N H)

/-- Sum of the weighted record densities over an interval. -/
noncomputable def RelayRecords.level (a b : ℝ) (f : Ω → ℝ) (ω : Ω) : ℝ :=
  ∑ j : Fin N, relayLength a b j * r.weight j f ω

theorem RelayRecords.level_restrict (a b : ℝ) (f : Ω → ℝ) (ω : Ω) :
    r.level a b f ω = ∑ j ∈ Finset.univ.filter (fun i : Fin N => 0 < relayLength a b i),
      relayLength a b j * r.weight j f ω := by
  apply Eq.symm
  refine Finset.sum_subset (Finset.filter_subset _ _) ?_
  intro j hj hj'
  have hz : relayLength a b j = 0 :=
    (le_of_not_gt (fun h => hj' (Finset.mem_filter.mpr ⟨hj, h⟩))).antisymm
      (relayLength_nonneg _ _ _)
  rw [hz, zero_mul]

theorem RelayRecords.level_past (w : RelayWindow N a b) (f : Ω → ℝ) {j : Fin N}
    (hj : ∀ i : Fin N, (i.val : ℝ) < b → i ≤ j) :
    Measurable[r.past j] (r.level a b f) := by
  rw [show r.level a b f = _ from funext (r.level_restrict a b f)]
  refine Finset.measurable_fun_sum _ fun i hi => measurable_const.mul ?_
  exact (r.weight_meas i f).mono
    (r.mono (hj i ((relayLength_pos w.lt i).mp (Finset.mem_filter.mp hi).2).1)) le_rfl

theorem RelayRecords.budget_add (hab : a ≤ b) (hbc : b ≤ c) (f : Ω → ℝ) :
    r.budget a b f + r.budget b c f = r.budget a c f := by
  unfold RelayRecords.budget
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [← add_mul, relayLength_add hab hbc]

variable [IsFiniteMeasure μ]

theorem RelayRecords.level_bound (w : RelayWindow N a b) (hf : RelayBound μ f 1) :
    RelayBound μ (r.level a b f) (b - a) := by
  have hb (j : Fin N) := (RelayBound.const μ (relayLength_nonneg a b j)).mul_unit
    (r.weight_bound j hf)
  rw [← sum_relayLength w]
  exact relayBound_sum Finset.univ hb

theorem RelayRecords.budget_nonneg (a b : ℝ) (hf : RelayBound μ f K) :
    0 ≤ r.budget a b f :=
  Finset.sum_nonneg fun j _ => mul_nonneg (relayLength_nonneg _ _ _)
    (hf.mul (r.weight_bound j hf)).integral_nonneg

theorem RelayRecords.integral_level (a b : ℝ) (hf : RelayBound μ f K) (hF : RelayBound μ F L) :
    (∫ ω, F ω * r.level a b f ω ∂μ) =
      ∑ j, relayLength a b j * ∫ ω, F ω * r.weight j f ω ∂μ := by
  simp_rw [RelayRecords.level, Finset.mul_sum, mul_left_comm (F _) (relayLength _ _ _)]
  rw [integral_finsetSum]
  · simp_rw [integral_const_mul]
  · exact fun j _ => (hF.mul (r.weight_bound j hf)).integrable.const_mul _

theorem RelayRecords.budget_cond_mono (w : RelayWindow N a b)
    (hf : RelayBound μ f K) (hF : RelayBound μ F L) (ht : 0 ≤ t)
    (h : ∀ j : Fin N, (j.val : ℝ) < b →
      ∀ᵐ ω ∂μ, t * μ[F | r.past j] ω ≤ μ[f | r.past j] ω) :
    t ^ 2 * r.budget a b F ≤ r.budget a b f := by
  unfold RelayRecords.budget
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  rcases (relayLength_nonneg a b j).eq_or_lt with he | hp
  · simp [← he]
  rw [mul_left_comm, r.integral_weight j hF, r.integral_weight j hf]
  apply mul_le_mul_of_nonneg_left _ hp.le
  rw [← integral_const_mul]
  have hi {g : Ω → ℝ} {M : ℝ} (hg : RelayBound μ g M) :
      Integrable (fun ω => r.density j ω * μ[g | r.past j] ω ^ 2) μ :=
    ((r.density_bound j).mul (hg.cond (r.le j)).sq).integrable
  refine integral_mono_ae ((hi hF).const_mul _) (hi hf) ?_
  filter_upwards [h j ((relayLength_pos w.lt j).mp hp).1,
    (hF.cond (r.le j)).nonneg, r.pos j] with ω hω hFω hd
  rw [mul_left_comm, ← mul_pow]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_nonneg ht hFω) hω _) hd.le

theorem RelayRecords.budget_mono (w : RelayWindow N a b)
    (hf : RelayBound μ f K) (hF : RelayBound μ F L) (h : F ≤ᵐ[μ] f) :
    r.budget a b F ≤ r.budget a b f := by
  have hc (j : Fin N) : ∀ᵐ ω ∂μ, 1 * μ[F | r.past j] ω ≤ μ[f | r.past j] ω := by
    simp only [one_mul]
    exact condExp_mono hF.integrable hf.integrable h
  simpa only [one_pow, one_mul] using r.budget_cond_mono w hf hF zero_le_one (fun j _ => hc j)

theorem RelayRecords.cond_mono_earlier {i j : Fin N} (hij : i ≤ j)
    (h : ∀ᵐ ω ∂μ, t * μ[F | r.past j] ω ≤ μ[f | r.past j] ω) :
    ∀ᵐ ω ∂μ, t * μ[F | r.past i] ω ≤ μ[f | r.past i] ω := by
  have hc : μ[t • μ[F | r.past j] | r.past i] ≤ᵐ[μ] μ[μ[f | r.past j] | r.past i] :=
    condExp_mono (integrable_condExp.const_mul t) integrable_condExp h
  filter_upwards [hc, condExp_smul (μ := μ) t (μ[F | r.past j]) (r.past i),
    condExp_condExp_of_le (μ := μ) (f := F) (r.mono hij) (r.le j),
    condExp_condExp_of_le (μ := μ) (f := f) (r.mono hij) (r.le j)] with ω hω hs hF hf
  rwa [hs, Pi.smul_apply, smul_eq_mul, hF, hf] at hω

end FPP3
