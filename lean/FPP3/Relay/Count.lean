module

public import FPP3.Relay.Tariff
import FPP3.Tariff.Induction

/-!
# Counting dyadic numbers of changes on the full row
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

universe u

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  {N h : ℕ} {H p₀ p C : ℝ} {U V : Set Ω} {r : RelayRecords μ N H}

theorem RelayChanges.apply_full (D : RelayChanges r p₀) (e : D.estimate N h p C)
    (hN : 0 < N) (hU : MeasurableSet U) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, ω ∈ U → ω ∈ D.ready 0 N) (hs : D.sends 0 N h U V) :
    μ.real U ≤ p * μ.real V + C * √(H * r.budget 0 N (U.indicator (fun _ => 1))) / N := by
  let f := U.indicator (fun _ => (1 : ℝ))
  have he : {ω | 0 < f ω} = U := by
    ext ω
    by_cases h : ω ∈ U <;> simp [f, h]
  have hw : RelayWindow N 0 N := ⟨le_rfl, Nat.cast_pos.mpr hN, le_rfl⟩
  have hr' : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready 0 N := by
    filter_upwards [hr] with ω hω h
    exact hω (he ▸ (show ω ∈ {ω | 0 < f ω} from h))
  have hs' : D.sends 0 N h {ω | 0 < f ω} V := by rwa [he]
  have hu := e hw (by simp) (relayBound_one μ hU) hV hr' hs'
  simpa only [integral_indicator_const _ hU, smul_eq_mul, mul_one, sub_zero] using hu

/-- Uniform in the measured space, reference mass, number of cells, and
one-change price. The number of changes is `2^d`. -/
theorem relay_count_dyadic :
    ∃ K : ℝ, 1 < K ∧ (K ^ 2) ^ 50 < 2 ^ 949 ∧ ∃ P C : ℝ, 0 < P ∧ 0 < C ∧
      ∀ (n : ℕ) (p₀ : ℝ), p₀ ≤ 2 ^ n →
      ∀ {Ω : Type u} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
        {N : ℕ} {H : ℝ} {r : RelayRecords μ N H} (D : RelayChanges r p₀),
      0 < H → 0 < N → ∀ (d : ℕ) {U V : Set Ω}, MeasurableSet U → MeasurableSet V →
      (∀ᵐ ω ∂μ, ω ∈ U → ω ∈ D.ready 0 N) → D.sends 0 N (2 ^ d) U V →
      μ.real U ≤ P * μ.real V +
        (C * 64 ^ n * K ^ d) * √(H * r.budget 0 N (U.indicator (fun _ => 1))) / N := by
  obtain ⟨K, hK, hK', P, C, hP, hC, e⟩ := tariff_dyadic
  refine ⟨K, hK, hK', P, C, hP, hC, ?_⟩
  intro n p₀ hp Ω _ μ _ N H r D hH hN d U V
  exact D.apply_full (e n p₀ hp _ (D.tariffRules hH) d N (Nat.cast_pos.mpr hN)) hN

end FPP3
