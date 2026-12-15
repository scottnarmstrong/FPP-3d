module

public import FPP3.Prism.ColumnCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the Gaussian correction at one record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

noncomputable def columnCorrection (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (τ β : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  ∫ z, gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel β (β+1) x z) ∂(μ.prod (normalVector (BoxGrid M)))

theorem integrable_columnCorrection (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hx : x ∈ arrayEntries n J) (hβ : 1 ≤ β) (hβ' : β ≤ 3) :
    Integrable (fun z => gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel β (β+1) x z)) (μ.prod (normalVector (BoxGrid M))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  exact integrable_gaussianCorrection hτ
    (measurable_columnEnergy hU hl hf hσ.continuous ha hb hsel).aemeasurable
    (ae_of_all _ fun z => ⟨columnEnergy_nonneg _,
      columnEnergy_bound hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall
        hβ (by linarith only) (by linarith only [hβ']) hx z⟩)

theorem columnCorrection_nonneg (hτ : 0 < τ) :
    0 ≤ columnCorrection μ U l f σ Q δ W c u n Γ sel τ β x :=
  integral_nonneg fun _ => gaussianCorrection_nonneg hτ _

theorem columnCorrection_bound (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hx : x ∈ arrayEntries n J) (hβ : 1 ≤ β) (hβ' : β ≤ 3) :
    columnCorrection μ U l f σ Q δ W c u n Γ sel τ β x ≤ (((π/2)^2*(16*stripEnergy f a b c D 1))^2/(2*τ^2)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hh := integrable_columnCorrection (u := u) (Γ := Γ) hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hsel hτ hx hβ hβ'
  have he (z) : gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel β (β+1) x z) ≤ (((π/2)^2*(16*stripEnergy f a b c D 1))^2/(2*τ^2)) :=
    (gaussianCorrection_le hτ (columnEnergy_nonneg _)).trans
      (div_le_div_of_nonneg_right (pow_le_pow_left₀ (columnEnergy_nonneg _)
        (columnEnergy_bound hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall
          hβ (by linarith only) (by linarith only [hβ']) hx z) 2) (by positivity))
  have hi := integral_mono hh (integrable_const _) he
  rw [integral_const,probReal_univ,one_smul] at hi
  exact hi

end FPP3
