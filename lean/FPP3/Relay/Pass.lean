module

public import FPP3.Relay.Transfer
import Mathlib.Tactic.Linarith

/-!
# Passing mass to the left interval
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {N k h : ℕ} {a b c H p₀ m R θ : ℝ} {f : Ω → ℝ} {V : Set Ω}
  {r : RelayRecords μ N H} (D : RelayChanges r p₀)

/-- Transfer through `h` changes on the right, with the original input as
the new input when no right changes are needed. The comparison holds at
every record to the left of the subdivision point. -/
theorem RelayChanges.pass (hH : 0 < H) (hk : 0 < k) (hθ : 0 < θ) (hR : 0 ≤ R)
    (e : (h = 0 ∧ θ = 1 ∧ R = 0) ∨ (0 < h ∧ D.estimate m h θ R))
    (w : RelayWindow N a c) (hab : a < b) (hbc : b < c) (hl : c - b ≤ m)
    (hf : RelayBound μ f 1) (hV : MeasurableSet V) (hr : ∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a c)
    (hs : D.sends a c (k + h) {ω | 0 < f ω} V) :
    ∃ F, RelayBound μ F 1 ∧ (∀ᵐ ω ∂μ, 0 < F ω → ω ∈ D.ready a b) ∧
      D.sends a b k {ω | 0 < F ω} V ∧
      (∀ j : Fin N, (j.val : ℝ) < b → ∀ᵐ ω ∂μ, θ * μ[F | r.past j] ω ≤ μ[f | r.past j] ω) ∧
      (∫ ω, f ω ∂μ) ≤ θ * (∫ ω, F ω ∂μ) + R * √(H * r.budget b c f) / (c - b) := by
  rcases e with ⟨rfl, rfl, rfl⟩ | ⟨hh, e⟩
  · exact ⟨f, hf, D.ready_sub w le_rfl hab hbc.le hr,
      D.sends_sub w le_rfl hab hbc.le hk hf.positiveSet hV hr hs, by simp, by simp⟩
  obtain ⟨O, hO, hso, hro, hos⟩ := D.compose w hab hbc hk hh hf.positiveSet hV hr hs
  obtain ⟨j, hj, hj'⟩ := (w.sub le_rfl hab hbc.le).lastCell
  obtain ⟨F, S, hF, hFO, hS, hcond, hdef⟩ := relay_transfer (r.le j) hθ hf hO
  refine ⟨F, hF, ?_, D.sends_mono (w.sub le_rfl hab hbc.le) hk hO hF.positiveSet hV
    (Eventually.of_forall (fun _ hx => hFO hx)) hos,
    fun i hi => r.cond_mono_earlier (hj' i hi) hcond, ?_⟩
  · filter_upwards [hro] with ω hω h
    exact hω (hFO h)
  · linarith only [hdef, D.apply_late e hH hh hR w hab hbc hl hf hO hr hso j hj hS]

end FPP3
