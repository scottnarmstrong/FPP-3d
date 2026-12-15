module

public import FPP3.Braids.RationalMeans
public import FPP3.Braids.RationalUnit
public import FPP3.Braids.RationalCompose
public import FPP3.Braids.LimitCell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized rational-time limit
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}

def RationalNormalized (ν : ProbabilityMeasure RationalField) : Prop :=
  (∀ i, Integrable (rationalOrigin i) (ν : Measure RationalField)) ∧
  (∀ (m : ℚ) (hm : 0 < m), 0 ≤ ∫ X, rationalOrigin (rationalStep 0 m hm) X ∂(ν : Measure RationalField)) ∧
  Integrable (fun X => exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X|) (ν : Measure RationalField) ∧
  (∫ X, exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X| ∂(ν : Measure RationalField)) = 2

theorem rational_normalized (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalNormalized ν :=
  ⟨limit_origin_integrable hμ hrad hf hσ ha hb hX h hφ hν,fun _ hm =>
    rational_origin_mean hμ hrad hf hσ ha hb hX h hφ hν hm,
    rational_origin_unit hμ hrad hf hσ ha hb hX h hφ hν⟩

theorem rational_origin_not_zero (h : RationalNormalized ν) :
    ¬ (∀ᵐ X ∂(ν : Measure RationalField), rationalOrigin (rationalStep 0 1 zero_lt_one) X = 0) := by
  intro hh
  have he : (∫ X, exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X| ∂(ν : Measure RationalField)) =
      ∫ _X, (1:ℝ) ∂(ν : Measure RationalField) := by
    refine integral_congr_ae ?_
    filter_upwards [hh] with X hX
    rw [hX,abs_zero,exp_zero]
  rw [h.2.2.2,integral_const,probReal_univ,one_smul] at he
  norm_num at he

theorem rational_normalized_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      (∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) ∧
      HasCellMoments ν ∧ RationalNormalized ν := by
  obtain ⟨φ,ν,hφ,hν,hC⟩ := rational_composing_limit hμ hrad hf hσ ha hb hX h
  exact ⟨φ,ν,hφ,hν,hC,rational_cell_moments hμ hrad hf hσ ha hb hX h hφ hν,
    rational_normalized hμ hrad hf hσ ha hb hX h hφ hν⟩

end FPP3
