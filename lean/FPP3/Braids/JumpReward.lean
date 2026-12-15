module

public import FPP3.Braids.JumpMinimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Laplace weights of the free jump minima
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

noncomputable def jumpReward (i : RationalStep) (r R : ℝ) (k : BraidLabel) (X : RationalField) : ℝ :=
  exp (-R * jumpMinimum i r k X)

theorem jumpReward_continuous (i : RationalStep) (hr : 0 ≤ r) (R : ℝ) (k : BraidLabel) :
    Continuous (jumpReward i r R k) :=
  (continuous_const.mul (jumpMinimum_continuous i hr k)).rexp

theorem jumpReward_pos (i : RationalStep) (r R : ℝ) (k : BraidLabel) (X : RationalField) :
    0 < jumpReward i r R k X := exp_pos _

theorem jumpReward_sq (i : RationalStep) (r R : ℝ) (k : BraidLabel) (X : RationalField) :
    jumpReward i r R k X ^ 2 = jumpReward i r (2*R) k X := by
  unfold jumpReward
  rw [sq,← Real.exp_add]
  congr 1
  ring

theorem le_jumpReward (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R) (X : RationalField)
    (h : (x,y) ∈ jumpCells r k) :
    exp (-R * X i (x,y)) ≤ jumpReward i r R k X :=
  Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left (jumpMinimum_le i hr X h) (neg_nonpos.mpr hR.le))

theorem jumpReward_le (i : RationalStep) (hr : 0 ≤ r) (R : ℝ) (k : BraidLabel)
    (X : RationalField)
    (h : ∀ x y, (x,y) ∈ jumpCells r k → exp (-R * X i (x,y)) ≤ B) :
    jumpReward i r R k X ≤ B := by
  obtain ⟨x,y,hxy,he⟩ := jumpMinimum_attained i hr k X
  rw [jumpReward,he]
  exact h _ _ hxy

end FPP3
