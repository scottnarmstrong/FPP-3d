module

public import FPP3.Braids.RationalMeanConvergence
public import FPP3.Braids.RecordJumpMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Termwise convergence of the pressure sum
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
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

noncomputable def jumpMean (ν : ProbabilityMeasure RationalField) (i : RationalStep)
    (r R : ℝ) (k : BraidLabel) : ℝ :=
  ∫ X, jumpReward i r R k X ∂(ν : Measure RationalField)

theorem jump_mean_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) (k : BraidLabel) :
    Integrable (jumpReward i r R k) (ν : Measure RationalField) ∧
      Tendsto (fun j => recordJumpWeight μ hf hσ hb L M (φ j) i r R k) atTop
        (𝓝 (jumpMean ν i r R k)) := by
  obtain ⟨K,_,hh⟩ := record_jump_moments hμ hrad hf hσ ha hb hX h i hr
    (by positivity : 0 < 2*R) k
  obtain ⟨hi,ht⟩ := rational_mean_convergence hμ hf hσ ha hb hφ hν
    (jumpReward_continuous i hr.le R k) (fun X => (jumpReward_pos _ _ _ _ X).le)
    (jumpReward_continuous i hr.le (2*R) k) (fun X => (jumpReward_sq i r R k X).le) hh
  have he := hφ.tendsto_atTop.eventually (recordJumpWeight_eventually μ hf hσ hb h i r R k)
  exact ⟨hi,ht.congr' (he.mono fun _ hh => hh.symm)⟩

end FPP3
