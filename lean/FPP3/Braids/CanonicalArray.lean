module

public import FPP3.Braids.SlabArray
public import FPP3.Braids.CanonicalMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent slab approximations for the canonical white noise records
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem canonical_slab_array [Countable I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    ∃ V : ℕ → I → WhiteNoiseConfig (Pt 2) → RationalSite → ℝ,
      (∀ j i, Measurable (V j i)) ∧ (∀ j, iIndepFun (V j) μ) ∧
        ∀ i z, TendstoInMeasure μ (fun j ω => V j i ω z -
          rationalObservation (restrictRational (α i) (β i) (recordRational hf hσ hb L M j ω)) z)
          atTop (fun _ => 0) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  exact slab_array (D := X) (b := b) (P := μ) (L := L) (M := M)
    (α := α) (β := β) (U := recordRational hf hσ hb L M) hn
    (show X.IsUpperBound b from fun _ _ => (hb _).2) h (fun _ _ _ _ _ => rfl) hd

end FPP3
