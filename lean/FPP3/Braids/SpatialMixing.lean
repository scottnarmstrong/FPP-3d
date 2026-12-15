module

public import FPP3.Braids.SeparatingTranslations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mixing of all finite orders for spatial translations in the critical limit
-/

@[expose] public section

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
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {κ : ProbabilityMeasure (I → RationalField)}

def RationalMixing (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (I : Type) [Fintype I] (V : ℕ → I → BraidSpace),
    (Pairwise fun i k => Tendsto (fun n => dist (V n i) (V n k)) atTop atTop) →
    Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 (fieldCopies I ν))

theorem rational_mixing (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalMixing ν := by
  intro I _ V hd
  apply tendsto_of_subseq_tendsto
  intro ns hn
  obtain ⟨γ,_,hγ⟩ := separating_translations
    (V := V ∘ ns) (fun _ _ h => (hd h).comp hn)
  obtain ⟨δ,κ,_,hκ,hm,hi⟩ := separated_subsequence hμ hrad hf hσ ha hb hX h hφ hν
    (V := (V ∘ ns) ∘ γ) tendsto_natCast_atTop_atTop hγ
  rw [fieldCopies_unique hm hi] at hκ
  exact ⟨γ ∘ δ,hκ⟩

end FPP3
