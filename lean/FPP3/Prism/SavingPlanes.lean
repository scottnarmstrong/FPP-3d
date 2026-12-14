module

public import FPP3.Prism.SavingBudget
public import FPP3.Prism.TripFraction
public import FPP3.Prism.ContactExpectation
import Mathlib.Tactic.Linarith

/-!
# The first saving, indexed by the earlier plane

The later plane is two strip lengths farther along the trip. Indexing
by the earlier plane applies the exceptional-fraction bound directly.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q δ u B : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}
  {n r β κ : ℝ} {E : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}

noncomputable def middleStrip (C : BoxGrid M → Pt 2) (e r : ℝ) : Finset (BoxGrid M) :=
  ageStrip C e (5 * r / 4) (7 * r / 4)

theorem middleStrip_after {C : BoxGrid M → Pt 2} {d r : ℝ} (hr : 0 < r)
    (i : BoxGrid M) (hi : i ∈ middleStrip C (d+2*r) r) : d < Pt.lon (C i) := by
  have hh := (mem_ageStrip.mp hi).2
  linarith only [hh,hr]

noncomputable def occupationTail (a b β n r : ℝ) : ℝ :=
  (⌈3 * (1 + (b * n + 1) / a)⌉₊ : ℝ) ^ 3 * (1 / 2) ^ ⌈β * r⌉₊

noncomputable def redrawTail (M : ℕ) (L : ℝ) : ℝ :=
  6 * (Fintype.card (BoxGrid M) : ℝ) * exp (-(L ^ 2) / 2)

noncomputable def tripCharge (M : ℕ) (L B Q δ v : ℝ) : ℝ :=
  v + Q * (4 * redrawTail M L / δ) + 2 * exp (-(B ^ 2)) * priceRange Q δ

def tripSavingEvent (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s p : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n r : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2))
    (sel : WhiteNoiseConfig (Pt 2) → ℕ) (i : ℕ) (gain : ℝ) : Set (Drawing (BoxGrid M)) :=
  let d := planeStart n + i
  let e := d + 2*r
  let S := middleStrip (boxPoint (M := M) s) e r
  let D₀ := tripCode f σ n u Γ sel i
  let D₁ := fun ν => recordCode (recordExtent n) (recordExtent n) u e
    (convolutionDensity f σ ν) (Γ (sel ν))
  savingEvent U (boxPoint s) S p d e f σ Q δ W c u D₀ D₁ gain

theorem measurable_tripSavingEvent (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s p Q δ W c u n r : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (i : ℕ) (gain : ℝ) :
    MeasurableSet (tripSavingEvent U s p f σ Q δ W c u n r Γ sel i gain) :=
  measurable_savingEvent hf hσ ha hb U _ p _ _ _ _ _ _ _ _
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _)
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _) gain

end FPP3
