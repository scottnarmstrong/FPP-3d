module

public import FPP3.Braids.SubcriticalFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Critical diagonal records in continuum first-passage percolation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

def NormalizedDirection (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) : Prop :=
  Tendsto (fun t : ℝ => t⁻¹ *
        (∫ ν, passageTime (convolutionDensity f σ ν) 0 (t • e₁) ∂μ)) atTop (𝓝 1) ∧
      (∀ t : ℝ, 0 ≤ t → t ≤
        (∫ ν, passageTime (convolutionDensity f σ ν) 0 (t • e₁) ∂μ))

theorem continuum_critical_records {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    let μ := P.map W
    ∃ (u M : ℝ) (L : ℕ → ℝ), 0 < u ∧
      NormalizedDirection μ f (fun z => σ z / u) ∧
      CriticalRecords μ (axialError f (fun z => σ z / u)) M L := by
  intro μ
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have haxis := canonical_upper_failure hW hrad hf hσ ha hb hfail
  obtain ⟨u,hu,ht,hl,M,hM,hbound,hbase⟩ :=
    canonical_normalized_base hμ hrad hf hσ ha hb
  have hm := measurable_axialError hf (hσ.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu)
  have hc := continuous_axialError hf (hσ.div_const u) (response_bounds_div hb hu)
  obtain ⟨L,hL⟩ := critical_records (fun t => (hm t).aemeasurable) hc hM hbound hbase
    (fun _ _ hχ _ hA => subcritical_crossing hμ hf hσ ha hb haxis hu hχ hA)
  exact ⟨u,M,L,hu,⟨ht,hl⟩,hL⟩

end FPP3
