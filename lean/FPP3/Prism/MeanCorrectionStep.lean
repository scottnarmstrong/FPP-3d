module

public import FPP3.Prism.MeanCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Doubling inequality for the mean correction
-/

public section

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

theorem integral_midpoint_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G H : Ω → ℝ} (hf : Integrable F P) (hg : Integrable G P)
    (hh : Integrable H P) {E : ℝ} (he : ∀ z, F z ≤ (G z + H z)/2 + E) :
    (∫ z, F z ∂P) ≤ ((∫ z, G z ∂P) + (∫ z, H z ∂P))/2 + E := by
  have hu : Integrable (fun z => G z + H z) P := hg.add hh
  have hv : Integrable (fun z => (G z + H z)/2 + E) P := (hu.div_const _).add (integrable_const _)
  have hi := integral_mono hf hv he
  rw [integral_add (hu.div_const 2) (integrable_const E),integral_const,
    probReal_univ,one_smul,integral_div,integral_add hg hh] at hi
  exact hi

theorem columnCorrection_step (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hγ : rowSize n J ≤ Q) (hx : x ∈ strictEntries n J) :
    columnCorrection μ U l f σ Q δ W c u n Γ sel τ 1 (nextRowEntry x) ≤
      (columnCorrection μ U l f σ Q δ W c u n Γ sel τ 2 x + columnCorrection μ U l f σ Q δ W c u n Γ sel τ 3 x)/2 + ((((π/2)^2*(16*stripEnergy f a b c D 1)) + 2*((π/2)^2 * stripEnergy f a b c D 4 / 2)^2) * (rowSize n x.2.2/Q)/2) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have ho := strictEntries_subset n J hx
  have hi {x : ℕ × ℕ × ℕ} {β : ℝ} := integrable_columnCorrection (x := x) (β := β) (u := u) (Γ := Γ) hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hsel hτ
  have hf₁ := hi (nextRowEntry_mem hx) (β := 1) le_rfl (by norm_num)
  have hg := hi ho (β := 2) (by norm_num) (by norm_num)
  have hh := hi ho (β := 3) (by norm_num) le_rfl
  have hw := entryRadius_lower hsmall x ho
  have hk' := hk _ (mem_strictEntries.mp hx).2.1
  have hr := (rowSize_mono n (mem_strictEntries.mp hx).2.2.le).trans hγ
  refine integral_midpoint_bound hf₁ hg hh fun z => ?_
  rw [show (1:ℝ)+1 = 2 by norm_num,show (2:ℝ)+1 = 3 by norm_num,show (3:ℝ)+1 = 4 by norm_num]
  exact column_correction_step hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hw hk' hr hτ Γ sel u z

end FPP3
