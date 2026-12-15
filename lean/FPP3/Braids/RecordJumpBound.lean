module

public import FPP3.Braids.RecordJump
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrability at a fixed record before uniform estimates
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
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}

theorem recordJump_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel) (ω : WhiteNoiseConfig (Pt 2)) :
    recordJump hf hσ hb L M j i r R k ω ≤
      exp (R * (stepSize i * L j) / recordScale M j (L j)) := by
  refine jumpReward_le _ hr R k _ ?_
  intro x y _
  rw [record_jump_formula]
  have hp := recordScale_pos h.1 j (critical_length_pos h j)
  exact Real.exp_le_exp.mpr (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (sub_le_self _ (passageTime_nonneg _ _ _)) hR.le) hp.le)

theorem recordJump_integrable (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ha : 0 < a)
    (h : CriticalRecords P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel) :
    Integrable (recordJump hf hσ hb L M j i r R k) μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := recordJump_measurable hf hσ hb ha L M j i hr R k
  refine (integrable_const (exp (R * (stepSize i * L j) / recordScale M j (L j)))).mono'
    hm.aestronglyMeasurable (ae_of_all _ ?_)
  intro ω
  rw [Real.norm_eq_abs,abs_of_pos (recordJump_pos _ _ _ _ _ _ _ _ _ _ ω)]
  exact recordJump_bound hf hσ hb h i hr hR j k ω

end FPP3
