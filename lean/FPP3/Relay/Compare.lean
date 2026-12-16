module

public import FPP3.Relay.Middle
public import FPP3.Relay.Pass
import Mathlib.Tactic.Linarith

/-!
# Comparing tests on the left and right intervals
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N h k : ℕ} {a b c d H m mA mR p₀ θ β q R T : ℝ} {f F : Ω → ℝ} {V S : Set Ω}
  {A : Fin 8 → ℝ} {r : RelayRecords μ N H} (D : RelayChanges r p₀)

theorem relay_mass_inter (hV : MeasurableSet V) (S : Set Ω) :
    (∫ ω in S, V.indicator (fun _ => (1 : ℝ)) ω ∂μ) = μ.real (V ∩ S) := by
  rw [setIntegral_indicator hV, setIntegral_const, smul_eq_mul, mul_one, inter_comm]

variable [IsFiniteMeasure μ]

theorem relay_mass_compl (hV : MeasurableSet V) (hS : MeasurableSet S) :
    μ.real (V ∩ Sᶜ) = μ.real V - (∫ ω in S, V.indicator (fun _ => (1 : ℝ)) ω ∂μ) := by
  have he := integral_add_compl hS (relayBound_one μ hV).integrable
  rw [relay_mass_inter hV Sᶜ, integral_indicator (μ := μ) hV, setIntegral_const,
    smul_eq_mul, mul_one] at he
  exact eq_sub_of_add_eq' he

/-- Test the original input on the complement of an event on its left. -/
theorem RelayChanges.apply_late_compl (e : D.estimate m h β R) (hH : 0 < H)
    (hh : 0 < h) (hR : 0 ≤ R) (w : RelayWindow N a d) (hac : a < c) (hcd : c < d)
    (hl : d - c ≤ m) (hf : RelayBound μ f 1) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a d)
    (hs : D.sends c d h {ω | 0 < f ω} V) (j : Fin N) (hj : (j.val : ℝ) < c)
    (hS : MeasurableSet[r.past j] S) :
    (∫ ω, f ω ∂μ) - (∫ ω in S, f ω ∂μ) ≤
      β * (μ.real V - (∫ ω in S, V.indicator (fun _ => (1 : ℝ)) ω ∂μ)) +
        R * √(H * r.budget c d f) / (d - c) := by
  have he := D.apply_late e hH hh hR w hac hcd hl hf hV hr hs j hj hS.compl
  rw [relay_mass_compl hV (r.le j S hS)] at he
  rw [← integral_add_compl (r.le j S hS) hf.integrable, add_sub_cancel_left]
  exact he

/-- Pass the two families of restricted estimates to the trimming inequality. -/
theorem RelayChanges.compare_inputs
    (ea : ∀ i, D.estimate mA k (tariffAlpha θ q β T i) (A i))
    (er : D.estimate mR h β R) (hH : 0 < H) (hk : 0 < k) (hh : 0 < h)
    (hθ : 0 < θ) (hq : 0 < q) (hA : ∀ i, 0 ≤ A i) (hR : 0 ≤ R)
    (w : RelayWindow N a d) (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hl : b - a ≤ mA) (hl' : d - c ≤ mR)
    (hf : RelayBound μ f 1) (hV : MeasurableSet V)
    (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a d)
    (hs : D.sends a d h {ω | 0 < f ω} V) (hF : RelayBound μ F 1)
    (hrF : ∀ᵐ ω ∂μ, 0 < F ω → ω ∈ D.ready a c)
    (hsF : D.sends a c k {ω | 0 < F ω} V)
    (hcond : ∀ j : Fin N, (j.val : ℝ) < c → ∀ᵐ ω ∂μ, θ * μ[F | r.past j] ω ≤ μ[f | r.past j] ω) :
    ∃ F' : Ω → ℝ, RelayBound μ F' 1 ∧ F' ≤ᵐ[μ] F ∧ θ * (∫ ω, F ω ∂μ) ≤
        (∑ i, tariffWeight i * (A i * √(H * r.budget a b f) / (b - a))) +
        q * (R * √(H * r.budget c d f) / (d - c) + β * μ.real V - ∫ ω, f ω ∂μ) +
        θ * (∫ ω, F' ω ∂μ) ∧ (T * θ) ^ 2 * r.budget b c F' ≤ r.budget b c f := by
  have hac := hab.trans hbc
  have wl := w.sub le_rfl hac hcd.le
  have wj := w.sub hab.le hbc hcd.le
  have hsR := D.sends_sub w hac.le hcd le_rfl hh hf.positiveSet hV hr hs
  have hu := er (w.sub hac.le hcd le_rfl) hl' hf hV
    (D.ready_sub w hac.le hcd le_rfl hr) hsR
  refine r.middle wj hf (relayBound_one μ hV) hF hθ hq T
    (fun i => div_nonneg (mul_nonneg (hA i) (sqrt_nonneg _)) (sub_nonneg.mpr hab.le)) hu ?_ ?_
  · intro i s
    rw [relay_mass_inter hV]
    exact D.apply_early (ea i) hH hk hθ.le (hA i) wl hab hbc hl hF hV hrF hsF
      (r.budget_cond_mono (wl.sub le_rfl hab hbc.le) hf hF hθ.le
        (fun j hj => hcond j (hj.trans hbc))) s
  · intro s
    obtain ⟨j, hj, hj'⟩ := wj.lastCell
    exact D.apply_late_compl er hH hh hR w hac hcd hl' hf hV hr hsR j hj
      (measurableSet_le measurable_const (r.level_past wj _ hj'))

end FPP3
