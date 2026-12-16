module

public import FPP3.Relay.Bounds
import Mathlib.Tactic.Ring

/-!
# Test identity for record densities
-/

public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {H K : ℝ} {S : Set Ω} {f g : Ω → ℝ} (r : RelayRecords μ N H)

theorem RelayRecords.weight_meas (j : Fin N) (f : Ω → ℝ) :
    Measurable[r.past j] (r.weight j f) :=
  (r.meas j).mul stronglyMeasurable_condExp.measurable

theorem RelayRecords.density_bound (j : Fin N) : RelayBound μ (r.density j) 1 :=
  ⟨(r.meas j).mono (r.le j) le_rfl, ((r.pos j).mono fun _ h => h.le).and (r.bounded j)⟩

theorem RelayRecords.integrable_density_mul (j : Fin N) (hf : Integrable f μ) :
    Integrable (r.density j * f) μ := by
  refine hf.bdd_mul (c := 1) (r.density_bound j).meas.aestronglyMeasurable ?_
  filter_upwards [(r.density_bound j).bounds] with ω hω
  simpa only [Real.norm_eq_abs, abs_of_nonneg hω.1] using hω.2

theorem RelayRecords.cond_density_mul (j : Fin N) (hf : Integrable f μ) :
    μ[r.density j * f | r.past j] =ᵐ[μ] r.weight j f :=
  condExp_mul_of_stronglyMeasurable_left (r.meas j).stronglyMeasurable
    (r.integrable_density_mul j hf) hf

variable [IsFiniteMeasure μ]

theorem RelayRecords.weight_bound (j : Fin N) (hf : RelayBound μ f K) :
    RelayBound μ (r.weight j f) K := by
  unfold RelayRecords.weight
  simpa only [one_mul] using
    (r.density_bound j).mul (hf.cond (r.le j))

theorem RelayRecords.setIntegral_weight (j : Fin N) (hf : Integrable f μ)
    (hS : MeasurableSet[r.past j] S) :
    (∫ ω in S, r.weight j f ω ∂μ) = ∫ ω in S, r.density j ω * f ω ∂μ := by
  exact (integral_congr_ae (ae_restrict_of_ae (r.cond_density_mul j hf).symm)).trans
    (setIntegral_condExp (r.le j) (r.integrable_density_mul j hf) hS)

/-- Characterization by all measurable record events, up to input-null sets. -/
theorem RelayRecords.ae_eq_weight (j : Fin N) (hf : Integrable f μ) (hg : Integrable g μ)
    (hgm : AEStronglyMeasurable[r.past j] g μ)
    (htest : ∀ S, MeasurableSet[r.past j] S →
      (∫ ω in S, g ω ∂μ) = ∫ ω in S, r.density j ω * f ω ∂μ) :
    g =ᵐ[μ] r.weight j f :=
  (ae_eq_condExp_of_forall_setIntegral_eq (r.le j) (r.integrable_density_mul j hf)
    (fun _ _ _ => hg.integrableOn) (fun S hS _ => htest S hS) hgm).trans
    (r.cond_density_mul j hf)

/-- A single summand of the budget. -/
theorem RelayRecords.integral_weight (j : Fin N) (hf : RelayBound μ f K) :
    (∫ ω, f ω * r.weight j f ω ∂μ) =
      ∫ ω, r.density j ω * μ[f | r.past j] ω ^ 2 ∂μ := by
  rw [← hf.integral_cond_mul (r.weight_bound j hf) (r.le j) (r.weight_meas j f)]
  refine integral_congr_ae (Eventually.of_forall fun ω => ?_)
  dsimp only [RelayRecords.weight]
  ring

end FPP3
