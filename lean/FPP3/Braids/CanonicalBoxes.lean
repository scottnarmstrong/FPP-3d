module

public import FPP3.Braids.UniformBoxes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-box estimates for the continuum first-passage model
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}

theorem canonical_boxes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : FirstCrossing μ (axialError f σ) A χ L)
    (hA : 1 ≤ A) (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (hs : 256 ≤ s)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ))
    (hL : 2*s ≤ L) (he : ‖e‖ = 1) (hxy : y-x = s • e)
    (hB : ChordBox B x e (s/16) w) (hB' : ChordBox B' y e (s/16) w) :
    ∃ U : WhiteNoiseConfig (Pt 2) → ℝ,
      IsOs μ 1 (boxBudget 2 (3/10) b Λ * (A*s^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |passageTime (convolutionDensity f σ ω) u v - dist u v| ≤ U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hS := profileScale_canonical hμ hrad hf hσ ha hb (zero_lt_one.trans_le hA) h
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact uniform_boxes (by decide : 1 ≤ 2) hS (fun _ _ => (hb _).2) hA
    (by norm_num : (0:ℝ) < 3/10) hχ hχ' hs hb' hΛ hw hL he hxy hB hB'

theorem canonical_small_boxes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : FirstCrossing μ (axialError f σ) A χ L)
    (hA : 1 ≤ A) (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (hs : 256 ≤ s)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ))
    (hL : 2*s ≤ L) (hxy : dist x y = s) (hw' : 256*w ≤ s)
    (hB : IsRectBox B x) (hB' : IsRectBox B' y)
    (hu : ∀ u ∈ B, dist u x ≤ w) (hv : ∀ v ∈ B', dist v y ≤ w) :
    ∃ U : WhiteNoiseConfig (Pt 2) → ℝ,
      IsOs μ 1 (boxBudget 2 (3/10) b Λ * (A*s^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |passageTime (convolutionDensity f σ ω) u v - dist u v| ≤ U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hS := profileScale_canonical hμ hrad hf hσ ha hb (zero_lt_one.trans_le hA) h
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact uniform_small_boxes (by decide : 1 ≤ 2) hS (fun _ _ => (hb _).2) hA
    (by norm_num : (0:ℝ) < 3/10) hχ hχ' hs hb' hΛ hw hL hxy hw' hB hB' hu hv

end FPP3
