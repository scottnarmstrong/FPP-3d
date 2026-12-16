module

public import FPP3.Relay.Charge
public import FPP3.Relay.Trim
public import FPP3.Relay.Schwarz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The middle-interval estimate

The level of the transferred input determines which mass to remove.
The integral of the tests at the output level is paid for by the
original input.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {W G f g F α : Ω → ℝ} {M K : ℝ} {C : Fin 8 → ℝ} {Y : ℝ → ℝ}

theorem relay_trim_area (hG : RelayBound μ G K) (hW : RelayBound μ W M)
    (hC : ∀ i, 0 ≤ C i) (hY : IntegrableOn Y (Ioc 0 M))
    (h : ∀ s : ℝ, 0 < s →
      RelayAbove C (∫ ω, G ω ∂μ) (∫ ω in {ω | s ≤ W ω}, G ω ∂μ) (Y s)) :
    ∃ α : Ω → ℝ, RelayBound μ α 1 ∧
      (∫ ω, G ω ∂μ) ≤ (∑ i, tariffWeight i * C i) + (∫ ω, G ω * α ω ∂μ) ∧
      64 * (∫ ω, G ω * α ω ^ 2 * W ω ∂μ) ≤ ∫ s in Ioc 0 M, Y s := by
  obtain ⟨α, hα, hm, ht⟩ := relay_trim hG hW hC
  refine ⟨α, hα, hm, ?_⟩
  obtain ⟨hi, he⟩ := relay_under hW (hG.mul hα.sq).integrable
  rw [← he, ← integral_const_mul]
  refine integral_mono_ae (hi.const_mul _) hY ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with s hs
  exact ht s _ (h s hs.1)

variable {N : ℕ} {a b H q θ β T v u R : ℝ} {A : Fin 8 → ℝ} (r : RelayRecords μ N H)

theorem RelayRecords.trim_scaled (hF : RelayBound μ F 1) (hα : RelayBound μ α 1)
    (hθ : 0 < θ) (T : ℝ) (a b : ℝ)
    (ht : 64 * (∫ ω, θ * F ω * α ω ^ 2 * r.level a b F ω ∂μ) ≤ u)
    (hu : θ * T ^ 2 / 64 * u ≤ r.budget a b f) :
    (T * θ) ^ 2 * r.budget a b (F * α) ≤ r.budget a b f := by
  have he (ω : Ω) : θ * F ω * α ω ^ 2 * r.level a b F ω =
      θ * (F ω * α ω ^ 2 * r.level a b F ω) := by ring
  simp_rw [he, integral_const_mul] at ht
  have hb := mul_le_mul_of_nonneg_left (r.trim_budget a b hF hα) (sq_nonneg (T * θ))
  have hc := (mul_le_mul_of_nonneg_left ht (show 0 ≤ θ * T ^ 2 / 64 by positivity)).trans hu
  exact hb.trans (le_trans (le_of_eq (by ring)) hc)

/-- From the two level tests obtain a usable input on the middle interval.
The bound at this interval still uses the original input `f`. -/
theorem RelayRecords.middle (w : RelayWindow N a b) (hf : RelayBound μ f 1)
    (hg : RelayBound μ g 1) (hF : RelayBound μ F 1) (hθ : 0 < θ) (hq : 0 < q)
    (T : ℝ) (hA : ∀ i, 0 ≤ A i) (hr : u ≤ β * v + R)
    (hl : ∀ i s, θ * (∫ ω in {ω | s ≤ r.level a b F ω}, F ω ∂μ) ≤
      θ * tariffAlpha θ q β T i * (∫ ω in {ω | s ≤ r.level a b g ω}, g ω ∂μ) + A i)
    (hs : ∀ s, u - (∫ ω in {ω | s ≤ r.level a b g ω}, f ω ∂μ) ≤
      β * (v - (∫ ω in {ω | s ≤ r.level a b g ω}, g ω ∂μ)) + R) :
    ∃ F' : Ω → ℝ, RelayBound μ F' 1 ∧ F' ≤ᵐ[μ] F ∧
      θ * (∫ ω, F ω ∂μ) ≤
        (∑ i, tariffWeight i * A i) + q * (R + β * v - u) + θ * (∫ ω, F' ω ∂μ) ∧
      (T * θ) ^ 2 * r.budget a b F' ≤ r.budget a b f := by
  let G := fun ω => θ * F ω
  let M := θ * T ^ 2 / 64
  let D := fun i => A i + q * (R + β * v - u)
  have hD (i) : 0 ≤ D i := add_nonneg (hA i) (mul_nonneg hq.le (by linarith only [hr]))
  have hG : RelayBound μ G θ := (RelayBound.const μ hθ.le).mul_unit hF
  have hM : 0 ≤ M := by unfold M; positivity
  have hW := r.level_bound w hF
  obtain ⟨hi, hc⟩ := r.integral_charge hM hq.le w hf hg
  have he (s : ℝ) (hpos : 0 < s) : RelayAbove D (∫ ω, G ω ∂μ)
      (∫ ω in {ω | s ≤ r.level a b F ω}, G ω ∂μ) (r.charge a b M q f g s) := by
    refine ⟨integral_nonneg_of_ae (ae_restrict_of_ae hG.nonneg),
      setIntegral_le_integral hG.integrable hG.nonneg, r.charge_nonneg _ _ _ _ _ _ _, fun i => ?_⟩
    unfold G
    rw [integral_const_mul]
    exact (relayTangent_price hθ hq.le i (hl i s) (hs s)).trans
      (r.charge_tangent hM hq.le w hf hg hpos i)
  obtain ⟨α, hα, hm, ht⟩ := relay_trim_area hG hW hD hi he
  refine ⟨F * α, hF.mul_unit hα, ?_, ?_, r.trim_scaled hF hα hθ T a b ht hc⟩
  · filter_upwards [hF.nonneg, hα.upper] with ω h₁ h₂
    exact mul_le_of_le_one_right h₁ h₂
  · unfold G D at hm
    simp_rw [mul_assoc θ (F _) (α _), integral_const_mul,
      mul_add (tariffWeight _) (A _) _, Finset.sum_add_distrib,
      ← Finset.sum_mul, sum_tariffWeight, one_mul] at hm
    exact hm

end FPP3
