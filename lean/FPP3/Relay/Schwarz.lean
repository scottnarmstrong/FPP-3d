module

public import FPP3.Relay.Budget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Conditional Cauchy inequality for the trimmed input

The two coefficients in the square are conditional expectations.
Using them before pulling out the record-measurable factors avoids
a division on the set where a conditional expectation vanishes.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_schwarz_point {x : ℝ} (hx : 0 ≤ x) (t a b : ℝ) :
    x * t * (2 * a * b) ≤ x * t ^ 2 * a ^ 2 + x * b ^ 2 := by
  nlinarith only [mul_nonneg hx (sq_nonneg (t * a - b))]

theorem relay_schwarz_cancel {a b c : ℝ} (hb : 0 ≤ b) (hba : b ≤ a)
    (h : b * (2 * a * b) ≤ c * a ^ 2 + a * b ^ 2) :
    b ^ 2 ≤ a * c := by
  rcases (hb.trans hba).eq_or_lt with he | hp
  · have hb' := hb.antisymm (hba.trans_eq he.symm)
    simp [← he, ← hb']
  apply (mul_le_mul_iff_right₀ hp).mp
  linarith only [h]

variable {Ω : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {μ : Measure Ω} [IsFiniteMeasure μ] {F α : Ω → ℝ} {a b H : ℝ} {N : ℕ}

theorem relay_cond_schwarz (hm : m ≤ mΩ) (hF : RelayBound μ F 1) (hα : RelayBound μ α 1) :
    ∀ᵐ ω ∂μ, μ[F * α | m] ω ^ 2 ≤ μ[F | m] ω * μ[fun u => F u * α u ^ 2 | m] ω := by
  let g := F * α
  let k := fun ω => F ω * α ω ^ 2
  have hg : RelayBound μ g 1 := hF.mul_unit hα
  have hk : RelayBound μ k 1 := hF.mul_unit (by simpa only [one_pow] using hα.sq)
  let A := μ[F | m]
  let B := μ[g | m]
  have hA : Measurable[m] A := stronglyMeasurable_condExp.measurable
  have hB : Measurable[m] B := stronglyMeasurable_condExp.measurable
  let x := fun ω => 2 * A ω * B ω
  let y := fun ω => A ω ^ 2
  let z := fun ω => B ω ^ 2
  have hx : Measurable[m] x := (measurable_const.mul hA).mul hB
  have hy : Measurable[m] y := hA.pow_const _
  have hz : Measurable[m] z := hB.pow_const _
  have hx' : Integrable (g * x) μ :=
    (hg.mul (((RelayBound.const μ zero_le_two).mul (hF.cond hm)).mul (hg.cond hm))).integrable
  have hy' : Integrable (k * y) μ := (hk.mul (hF.cond hm).sq).integrable
  have hz' : Integrable (F * z) μ := (hF.mul (hg.cond hm).sq).integrable
  have hpt : g * x ≤ᵐ[μ] k * y + F * z := by
    filter_upwards [hF.nonneg] with ω hω
    exact relay_schwarz_point hω (α ω) (A ω) (B ω)
  have hc : μ[g * x | m] ≤ᵐ[μ] μ[k * y + F * z | m] :=
    condExp_mono hx' (hy'.add hz') hpt
  have hgf : g ≤ᵐ[μ] F := by
    filter_upwards [hF.nonneg, hα.upper] with ω h h'
    exact mul_le_of_le_one_right h h'
  have hBA : B ≤ᵐ[μ] A := condExp_mono hg.integrable hF.integrable hgf
  filter_upwards [hc, hBA, (hg.cond hm).nonneg,
    condExp_mul_of_stronglyMeasurable_right hx.stronglyMeasurable hx' hg.integrable,
    condExp_mul_of_stronglyMeasurable_right hy.stronglyMeasurable hy' hk.integrable,
    condExp_mul_of_stronglyMeasurable_right hz.stronglyMeasurable hz' hF.integrable,
    condExp_add hy' hz' m] with ω hω h₁ h₂ hxω hyω hzω haω
  rw [hxω, haω, Pi.add_apply, hyω, hzω] at hω
  exact relay_schwarz_cancel h₂ h₁ hω

theorem RelayRecords.trim_weight (r : RelayRecords μ N H) (hF : RelayBound μ F 1)
    (hα : RelayBound μ α 1) (j : Fin N) :
    (∫ ω, (F * α) ω * r.weight j (F * α) ω ∂μ) ≤
      ∫ ω, F ω * α ω ^ 2 * r.weight j F ω ∂μ := by
  have hg : RelayBound μ (F * α) 1 := hF.mul_unit hα
  have hk := hF.mul hα.sq
  rw [r.integral_weight j hg, ← hk.integral_cond_mul (r.weight_bound j hF) (r.le j)
    (r.weight_meas j F)]
  refine integral_mono_ae ((r.density_bound j).mul (hg.cond (r.le j)).sq).integrable
    ((hk.cond (r.le j)).mul (r.weight_bound j hF)).integrable ?_
  filter_upwards [relay_cond_schwarz (r.le j) hF hα, r.pos j] with ω hω hd
  refine (mul_le_mul_of_nonneg_left hω hd.le).trans_eq ?_
  unfold RelayRecords.weight
  ring

theorem RelayRecords.trim_budget (r : RelayRecords μ N H) (a b : ℝ) (hF : RelayBound μ F 1)
    (hα : RelayBound μ α 1) :
    r.budget a b (F * α) ≤ ∫ ω, F ω * α ω ^ 2 * r.level a b F ω ∂μ := by
  rw [r.integral_level a b hF (hF.mul hα.sq)]
  exact Finset.sum_le_sum fun j _ =>
    mul_le_mul_of_nonneg_left (r.trim_weight hF hα j) (relayLength_nonneg _ _ _)

end FPP3
