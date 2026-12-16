module

public import FPP3.Relay.Compare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Three-interval estimate with two uses of the right interval
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_divide_middle {T θ u γ v E : ℝ} (hT : 0 < T)
    (h : T * θ * u ≤ T * θ * γ * v + E) :
    θ * u ≤ θ * γ * v + E / T := by
  apply (mul_le_mul_iff_right₀ hT).mp
  rw [mul_add, mul_div_cancel₀ _ hT.ne']
  linarith only [h]

theorem relay_collect_three {θ γ β q u v U U' J R₀ R x z a r : ℝ} {A : Fin 8 → ℝ}
    (hu : u ≤ θ * U + R₀ * z / r)
    (ht : θ * U ≤ (∑ i, tariffWeight i * (A i * x / a)) + q * (R * z / r + β * v - u) + θ * U')
    (hj : θ * U' ≤ θ * γ * v + J) :
    (1 + q) * u ≤ (θ * γ + q * β) * v + (∑ i, tariffWeight i * A i) * x / a + J +
      (R₀ + q * R) * z / r := by
  have he : (∑ i, tariffWeight i * (A i * x / a)) = (∑ i, tariffWeight i * A i) * x / a := by
    rw [Finset.sum_mul, Finset.sum_div]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [he] at ht
  simp only [div_eq_mul_inv] at hu ht ⊢
  linarith only [hu, ht, hj]

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {N h k : ℕ} {a b c d H mA mJ mR p₀ θ β q γ R₀ R J T : ℝ} {f : Ω → ℝ} {V : Set Ω}
  {A : Fin 8 → ℝ} {r : RelayRecords μ N H} (D : RelayChanges r p₀)

/-- Lemma 3.1 of Relays at the eight slopes used for the first table. -/
theorem RelayChanges.three (hH : 0 < H) (hk : 0 < k) (hθ : 0 < θ) (hq : 0 < q)
    (hT : 0 < T) (hA : ∀ i, 0 ≤ A i) (hJ : 0 ≤ J) (hR₀ : 0 ≤ R₀) (hR : 0 ≤ R)
    (er₀ : (h = 0 ∧ θ = 1 ∧ R₀ = 0) ∨ (0 < h ∧ D.estimate mR h θ R₀))
    (ea : ∀ i, D.estimate mA k (tariffAlpha θ q β T i) (A i))
    (ej : D.estimate mJ k γ J) (er : D.estimate mR (k + h) β R)
    (w : RelayWindow N a d) (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hla : b - a ≤ mA) (hlj : c - b ≤ mJ) (hlr : d - c ≤ mR)
    (hf : RelayBound μ f 1) (hV : MeasurableSet V) (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a d)
    (hs : D.sends a d (k + h) {ω | 0 < f ω} V) :
    (1 + q) * (∫ ω, f ω ∂μ) ≤ (θ * γ + q * β) * μ.real V +
      (∑ i, tariffWeight i * A i) * √(H * r.budget a b f) / (b - a) +
      J * √(H * r.budget b c f) / (c - b) / T +
      (R₀ + q * R) * √(H * r.budget c d f) / (d - c) := by
  have hac := hab.trans hbc
  obtain ⟨F, hF, hrF, hsF, hcond, hu⟩ :=
    D.pass hH hk hθ hR₀ er₀ w hac hcd hlr hf hV hr hs
  obtain ⟨F', hF', hle, ht, hB⟩ := D.compare_inputs ea er hH hk (Nat.add_pos_left hk h)
    hθ hq hA hR w hab hbc hcd hla hlr hf hV hr hs hF hrF hsF hcond
  have wl := w.sub le_rfl hac hcd.le
  have wj := w.sub hab.le hbc hcd.le
  have hsub : ∀ᵐ ω ∂μ, 0 < F' ω → 0 < F ω :=
    hle.mono fun _ hω h' => h'.trans_le hω
  have hr' : ∀ᵐ ω ∂μ, 0 < F' ω → ω ∈ D.ready b c := by
    filter_upwards [hsub, D.ready_sub wl hab.le hbc le_rfl hrF] with ω h₁ h₂ h₃
    exact h₂ (h₁ h₃)
  have hs' := D.sends_mono wj hk hF.positiveSet hF'.positiveSet hV hsub
    (D.sends_sub wl hab.le hbc le_rfl hk hF.positiveSet hV hrF hsF)
  have hj := D.apply_scaled ej hH (mul_pos hT hθ).le hJ wj hlj hF' hV hr' hs' hB
  exact relay_collect_three hu ht (relay_divide_middle hT hj)

end FPP3
