module

public import FPP3.Braids.CriticalTree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The connection estimate on the white-noise configuration law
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

theorem canonical_tree (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : FirstCrossing μ (axialError f σ) A χ L)
    (hA : 1 ≤ A) (hχ : 3/10 ≤ χ)
    (ht : 16 ≤ t) (ht' : t ≤ L) (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*t*(A*t^χ))
    (he : ‖e‖ = 1) (hB : IsRectBox B (x + t • e))
    (hdiam : ∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ t / 8)
    (hline : ∀ z ∈ B, infDist z (Set.range fun s : ℝ => x + s • e) ≤ w) :
    ∃ U : WhiteNoiseConfig (Pt 2) → ℝ,
      IsOs μ 1 (connectionBudget 2 (3/10) b Λ * (A*t^χ)) U ∧
      (∀ ν, 0 ≤ U ν) ∧ ∀ ν, ∀ z ∈ B,
        passageTime (convolutionDensity f σ ν) x z - ⟪z - x, e⟫ ≤ U ν := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := zero_lt_one.trans_le hA
  have hκ : 1 ≤ A*t^χ :=
    one_le_mul_of_one_le_of_one_le hA
      (one_le_rpow (by linarith only [ht]) (by linarith only [hχ]))
  have hS := profileScale_canonical hμ hrad hf hσ ha hb hp h
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact critical_tree (by decide : 1 ≤ 2) hp (by norm_num : (0:ℝ) < 3/10) hχ
    hS ht ht' hκ hb' (fun _ _ => (hb _).2) hΛ hw he hB hdiam hline

theorem canonical_pair (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : FirstCrossing μ (axialError f σ) A χ L)
    (hA : 0 < A) (x y : Pt 2) (hd : dist x y ∈ Icc 1 L) :
    IsOs μ 1 (A * dist x y ^ χ)
      (fun ν => |passageTime (convolutionDensity f σ ν) x y - dist x y|) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  exact profileScale_pair (by decide : 1 ≤ 2)
    (profileScale_canonical hμ hrad hf hσ ha hb hA h) x y hd

end FPP3
