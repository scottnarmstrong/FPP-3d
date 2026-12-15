module

public import FPP3.Braids.CriticalWidthLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent observations from separated tubes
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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem tube_observations_independent (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hW : 1 ≤ recordWidth M j (L j))
    (hd : Pairwise fun i k => 2*H + 2 < dist (v₀ i) (v₀ k)) :
    iIndepFun (fun i => tubeObservation hf hσ ha hb L M j H (v₀ i)) μ := by
  let S := fun i => transverseTube (recordWidth M j (L j)) H (v₀ i)
  have he : Pairwise (fun i k => Disjoint (interior (S i)) (interior (S k))) :=
    fun _ _ h => (transverseTube_disjoint hW (hd h)).mono interior_subset interior_subset
  rw [iIndepFun_iff_iIndep]
  exact iIndep_of_iIndep_of_le (Infra.WhiteNoiseProps.iIndep_info hμ S he)
    (fun i => (tubeObservation_regional hf hσ ha hb L M j H (v₀ i)).comap_le)

end FPP3
