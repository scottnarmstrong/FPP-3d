module

public import Mathlib.MeasureTheory.Function.ConditionalExpectation.Basic
public import Mathlib.Analysis.Real.Sqrt

/-!
# Measured records and changes on intervals

The index `j : Fin N` labels the unit cell from `j` to `j+1`. Record densities
are relative to a dominating reference measure. Pulling them back to the
input space gives the factor in front of conditional expectation.
-/

@[expose] public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {H : ℝ}

/-- The interval of real endpoints on the row of positions. -/
structure RelayWindow (N : ℕ) (a b : ℝ) : Prop where
  lo : 0 ≤ a
  lt : a < b
  hi : b ≤ N

/-- Length of the part of cell `j` in the interval. -/
noncomputable def relayLength (a b : ℝ) (j : Fin N) : ℝ :=
  max 0 (min b ((j.val : ℝ) + 1) - max a (j.val : ℝ))

/-- A measurable input with a fixed almost sure upper bound. -/
structure RelayBound (μ : Measure Ω) (f : Ω → ℝ) (K : ℝ) : Prop where
  meas : Measurable f
  bounds : ∀ᵐ ω ∂μ, 0 ≤ f ω ∧ f ω ≤ K

/-- Ordered records. The last two conditions bound the reference mass
on the support of the input law. -/
structure RelayRecords (μ : Measure Ω) (N : ℕ) (H : ℝ) where
  past : Fin N → MeasurableSpace Ω
  le : ∀ j, past j ≤ mΩ
  mono : Monotone past
  density : Fin N → Ω → ℝ
  meas : ∀ j, Measurable[past j] (density j)
  pos : ∀ j, ∀ᵐ ω ∂μ, 0 < density j ω
  bounded : ∀ j, ∀ᵐ ω ∂μ, density j ω ≤ 1
  integrable : ∀ j, Integrable (fun ω => (density j ω)⁻¹) μ
  mass : ∀ j, (∫ ω, (density j ω)⁻¹ ∂μ) ≤ H

/-- Density of the input-weighted record law relative to the reference. -/
noncomputable def RelayRecords.weight (r : RelayRecords μ N H) (j : Fin N)
    (f : Ω → ℝ) (ω : Ω) : ℝ :=
  r.density j ω * μ[f | r.past j] ω

/-- Sum of squares on an interval, in its dual form on the input space. -/
noncomputable def RelayRecords.budget (r : RelayRecords μ N H) (a b : ℝ) (f : Ω → ℝ) : ℝ :=
  ∑ j, relayLength a b j * ∫ ω, f ω * r.weight j f ω ∂μ

/-- The measured change relation. `sends a b h U V` requires all allowed
outputs of size `h` from `U` on this interval to lie in `V`.
The last two fields transport record tests across a subdivision. -/
structure RelayChanges (r : RelayRecords μ N H) (p₀ : ℝ) where
  ready : ℝ → ℝ → Set Ω
  sends : ℝ → ℝ → ℕ → Set Ω → Set Ω → Prop
  ready_mono : ∀ {a b c d}, RelayWindow N a b → a ≤ c → c < d → d ≤ b →
    ∀ᵐ ω ∂μ, ω ∈ ready a b → ω ∈ ready c d
  sends_mono : ∀ {a b h U U' V}, RelayWindow N a b → 0 < h →
    MeasurableSet U → MeasurableSet U' → MeasurableSet V →
    (∀ᵐ ω ∂μ, ω ∈ U' → ω ∈ U) → sends a b h U V → sends a b h U' V
  sends_sub : ∀ {a b c d h U V}, RelayWindow N a b → a ≤ c → c < d → d ≤ b →
    0 < h → MeasurableSet U → MeasurableSet V → (∀ᵐ ω ∂μ, ω ∈ U → ω ∈ ready a b) →
    sends a b h U V → sends c d h U V
  unit : ∀ {a b U V}, RelayWindow N a b → (∃ j : Fin N, a ≤ j.val ∧ (j.val : ℝ) + 1 ≤ b) →
    MeasurableSet U → MeasurableSet V → (∀ᵐ ω ∂μ, ω ∈ U → ω ∈ ready a b) →
    sends a b 1 U V → μ.real U ≤ p₀ * μ.real V
  compose : ∀ {a b c k h U V}, RelayWindow N a c → a < b → b < c → 0 < k → 0 < h →
    MeasurableSet U → MeasurableSet V → (∀ᵐ ω ∂μ, ω ∈ U → ω ∈ ready a c) →
    sends a c (k + h) U V → ∃ O, MeasurableSet O ∧ sends b c h U O ∧
      (∀ᵐ ω ∂μ, ω ∈ O → ω ∈ ready a b) ∧ sends a b k O V
  late : ∀ {a b c h U V}, RelayWindow N a c → a < b → b < c → 0 < h →
    MeasurableSet U → MeasurableSet V → (∀ᵐ ω ∂μ, ω ∈ U → ω ∈ ready a c) →
    sends b c h U V → ∀ j : Fin N, (j.val : ℝ) < b →
    ∀ S, MeasurableSet[r.past j] S → sends b c h (U ∩ S) (V ∩ S)
  early : ∀ {a b c h f V}, RelayWindow N a c → a < b → b < c → 0 < h →
    RelayBound μ f 1 → MeasurableSet V → (∀ᵐ ω ∂μ, 0 < f ω → ω ∈ ready a c) →
    sends a c h {ω | 0 < f ω} V →
    ∀ (S : Finset (Fin N)) (t : Fin N → ℝ), (∀ j ∈ S, b < (j.val : ℝ) + 1) →
    (∀ j ∈ S, 0 ≤ t j) → ∀ s : ℝ,
      sends a b h ({ω | 0 < f ω} ∩ {ω | s ≤ ∑ j ∈ S, t j * r.weight j f ω})
        (V ∩ {ω | s ≤ ∑ j ∈ S, t j * r.weight j (V.indicator (fun _ => 1)) ω})

/-- The estimate at price `p`, uniformly over intervals of length at most `m`. -/
def RelayChanges.estimate {p₀ : ℝ} {r : RelayRecords μ N H} (D : RelayChanges r p₀)
    (m : ℝ) (h : ℕ) (p C : ℝ) : Prop :=
  ∀ {a b : ℝ} {f : Ω → ℝ} {V : Set Ω}, RelayWindow N a b → b - a ≤ m →
    RelayBound μ f 1 → MeasurableSet V → (∀ᵐ ω ∂μ, 0 < f ω → ω ∈ D.ready a b) →
    D.sends a b h {ω | 0 < f ω} V →
    (∫ ω, f ω ∂μ) ≤ p * μ.real V + C * Real.sqrt (H * r.budget a b f) / (b - a)

end FPP3
