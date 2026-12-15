module

public import FPP3.Braids.LimitCompactSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Almost sure composition for all rational triples and every spatial pair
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

theorem rational_compose (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X := by
  unfold RationalComposes
  refine ae_all_iff.mpr fun l => ae_all_iff.mpr fun m => ae_all_iff.mpr fun n =>
    ae_all_iff.mpr fun hlm => ae_all_iff.mpr fun hmn => ?_
  have hh (k : ℕ) := limit_compactSplit hμ hrad hf hσ ha hb hX h hφ hν
    hlm hmn (by positivity : 0 < (k:ℝ)+1)
  filter_upwards [ae_all_iff.mpr hh] with X hX'
  intro x y
  obtain ⟨k,hk⟩ := exists_nat_ge (max ‖x‖ ‖y‖)
  obtain ⟨_,he⟩ := hX' k
  obtain ⟨hx,hy⟩ := max_le_iff.mp hk
  exact compactSplit_compose he (by linarith only [hx]) (by linarith only [hy])

theorem rational_composing_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X := by
  obtain ⟨φ,ν,hφ,hν⟩ := rational_limit hμ hrad hf hσ ha hb hX h
  exact ⟨φ,ν,hφ,hν,rational_compose hμ hrad hf hσ ha hb hX h hφ hν⟩

end FPP3
