module

public import FPP3.Braids.CriticalTube
public import FPP3.Braids.CanonicalMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement on canonical white-noise configurations
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}
open IsotropicVariance.Paper.Proofs.Profiles

theorem canonical_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hd : 0 < d) (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (B B' : Set (Pt 2)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * recordWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * recordWidth M j n) →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C * recordScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          passageTime (convolutionDensity f σ ω) u z + passageTime (convolutionDensity f σ ω) z v ≤ passageTime (convolutionDensity f σ ω) u v + 1 →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j) :=
    profileScale_canonical hμ hrad hf hσ ha hb (recordAmplitude_pos h.1 j) (h.2 j).1
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact critical_tubes (by decide : 1 ≤ 2) h ha (fun _ _ => (hb _).1) hb'
    (fun _ _ => (hb _).2) hn hp hd hK

end FPP3
