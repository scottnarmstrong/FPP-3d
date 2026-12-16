module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RecordJumpBound
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational jump weights and finite means
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

noncomputable def slowJump (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) : ℝ :=
  jumpReward i r R k (slowRational hf hσ hb L M j ω)

theorem slowJump_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ha : 0 < a) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (hr : 0 ≤ r)
    (R : ℝ) (k : BraidLabel) :
    Measurable (slowJump hf hσ hb L M j i r R k) :=
  (jumpReward_continuous i hr R k).measurable.comp
    (slowRational_measurable hf hσ ha hb L M j)

theorem slowJump_pos (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) :
    0 < slowJump hf hσ hb L M j i r R k ω := jumpReward_pos _ _ _ _ _

theorem slowRecord_jump_formula (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (R : ℝ)
    (ω : WhiteNoiseConfig (Pt 2)) (x y : BraidSpace) :
    -R * (slowRational hf hσ hb L M j ω i (x,y)) =
      R * (stepSize i * L j - passageTime (convolutionDensity f σ ω)
        (slowPoint L M j (stepStart i) x) (slowPoint L M j (stepEnd i) y)) /
        slowScale M j (L j) := by
  change -R * ((passageTime _ _ _ - stepSize i * L j) / slowScale M j (L j)) = _
  unfold slowPoint
  ring

theorem slowJump_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel) (ω : WhiteNoiseConfig (Pt 2)) :
    slowJump hf hσ hb L M j i r R k ω ≤
      exp (R * (stepSize i * L j) / slowScale M j (L j)) := by
  refine jumpReward_le _ hr R k _ ?_
  intro x y _
  rw [slowRecord_jump_formula]
  have hp := slowScale_pos h.1 j (slow_length_pos h j)
  exact Real.exp_le_exp.mpr (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (sub_le_self _ (passageTime_nonneg _ _ _)) hR.le) hp.le)

theorem slowJump_integrable (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ha : 0 < a)
    (h : SlowEnvelope P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel) :
    Integrable (slowJump hf hσ hb L M j i r R k) μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := slowJump_measurable hf hσ hb ha L M j i hr R k
  refine (integrable_const (exp (R * (stepSize i * L j) / slowScale M j (L j)))).mono'
    hm.aestronglyMeasurable (ae_of_all _ ?_)
  intro ω
  rw [Real.norm_eq_abs,abs_of_pos (slowJump_pos _ _ _ _ _ _ _ _ _ _ ω)]
  exact slowJump_bound hf hσ hb h i hr hR j k ω

end FPP3
