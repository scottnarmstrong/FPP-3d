module

public import FPP3.Braids.ClosedWitness
public import FPP3.Braids.RationalTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compactly attained composition on one triple of rational times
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

def CompactSplit (X : RationalField) (i i₁ i₂ : RationalStep) (B H : ℝ) : Prop :=
  ∀ x y, ‖x‖ ≤ B → ‖y‖ ≤ B →
    (∀ z, X i (x,y) ≤ X i₁ (x,z) + X i₂ (z,y)) ∧
    ∃ z, ‖z‖ ≤ H ∧ X i (x,y) = X i₁ (x,z) + X i₂ (z,y)

def RationalComposes (X : RationalField) : Prop :=
  ∀ (l m n : ℚ) (hlm : l < m) (hmn : m < n) (x y : BraidSpace),
    (∀ z, X (rationalStep l n (hlm.trans hmn)) (x,y) ≤
      X (rationalStep l m hlm) (x,z) + X (rationalStep m n hmn) (z,y)) ∧
    ∃ z, X (rationalStep l n (hlm.trans hmn)) (x,y) =
      X (rationalStep l m hlm) (x,z) + X (rationalStep m n hmn) (z,y)

theorem compactSplit_compose (h : CompactSplit X i i₁ i₂ B H) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    (∀ z, X i (x,y) ≤ X i₁ (x,z) + X i₂ (z,y)) ∧
    ∃ z, X i (x,y) = X i₁ (x,z) + X i₂ (z,y) := by
  obtain ⟨hh,z,_,hz⟩ := h x y hx hy
  exact ⟨hh,z,hz⟩

end FPP3
