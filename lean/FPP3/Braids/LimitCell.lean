module

public import FPP3.Braids.CellMaximumRecord
public import FPP3.Braids.RationalOrlicz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Critical cell moments for the rational-time limit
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

def HasCellMoments (ν : ProbabilityMeasure RationalField) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
    IsOs (ν : Measure RationalField) 1 (C*(stepSize i)^((1:ℝ)/3)) (cellMaximum i p q ((stepSize i)^((2:ℝ)/3)))

theorem rational_cell_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    HasCellMoments ν := by
  obtain ⟨C,hC,hh⟩ := cellMaximum_record hμ hrad hf hσ ha hb hX h
  exact ⟨C,hC,fun i hi p q => rational_isOs hμ hf hσ ha hb hφ hν
    (cellMaximum_continuous i p q _) (hh i hi p q)⟩

theorem rational_cell_tails (h : HasCellMoments ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
      ∀ a : ℝ, 0 ≤ a →
      (ν : Measure RationalField) {X | C*(stepSize i)^((1:ℝ)/3)*a ≤ cellMaximum i p q ((stepSize i)^((2:ℝ)/3)) X} ≤
        ENNReal.ofReal (2*exp (-a)) := by
  obtain ⟨C,hC,hh⟩ := h
  refine ⟨C,hC,?_⟩
  intro i hi p q a ha
  have hs := stepSize_pos i
  have h₁ := measure_ge_le_of_isOs (hh i hi p q) zero_lt_one (by positivity) ha
  rwa [rpow_one] at h₁

end FPP3
