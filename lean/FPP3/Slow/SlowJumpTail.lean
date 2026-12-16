module

public import FPP3.Slow.SlowGridReward
public import FPP3.Slow.SlowJumps
public import FPP3.Slow.SlowPhysicalJumps
public import FPP3.Slow.SlowPressureGrid
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RecordJumpMoments
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exponential moments and summable tails for jumps
-/

public section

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
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem slow_eventual_moderate_jump (h : SlowEnvelope P F M L)
    (i : RationalStep) (r : ℝ) (k : BraidLabel) :
    ∀ᶠ j in atTop, r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 := by
  have he := (slow_width_ratio h).const_mul (r*zNorm k)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (half_pos (stepSize_pos i)))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (slow_length_pos h j)] at hj
  linarith only [hj]

theorem slowJumpWeight_eventually (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (h : SlowEnvelope P F M L)
    (i : RationalStep) (r R : ℝ) (k : BraidLabel) :
    (fun j => slowJumpWeight μ hf hσ hb L M j i r R k) =ᶠ[atTop]
      (fun j => slowJumpMean μ hf hσ hb L M j i r R k) := by
  filter_upwards [slow_eventual_moderate_jump h i r k] with j hj
  exact ite_eq_left hj

theorem slow_gaussian_jump_tail (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    ∃ c K : ℝ, 0 < c ∧ 0 < K ∧ ∀ᶠ j in atTop, ∀ k : BraidLabel,
      slowJumpWeight μ hf hσ hb L M j i r R k ≤ K * exp (-c * zNorm k ^ 2) := by
  obtain ⟨K,hK,hh⟩ := slow_jump_box_moments hμ hrad hf hσ ha hb hX h i hr hR
  have ht := stepSize_pos i
  refine ⟨R * (r^2/(6*stepSize i)),exp (4*(R * (r^2/(6*stepSize i))))*K,by positivity,by positivity,?_⟩
  filter_upwards [hh,slow_grid_width h ht r] with j hj hw
  intro k
  unfold slowJumpWeight
  split_ifs with hk
  · obtain ⟨hi,he⟩ := hj _ hk
    exact (slow_integrated_reward hμ hrad hf hσ ha hb hR h hr hw hk hi he).trans_eq (by ring)
  positivity

theorem slowRecord_jump_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R)
    (k : BraidLabel) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop,
      Integrable (slowJump hf hσ hb L M j i r R k) μ ∧ slowJumpMean μ hf hσ hb L M j i r R k ≤ K := by
  obtain ⟨c,K,_,hK,hh⟩ := slow_gaussian_jump_tail hμ hrad hf hσ ha hb hX h i hr hR
  refine ⟨K * exp (-c * zNorm k ^ 2),by positivity,?_⟩
  filter_upwards [hh,slowJumpWeight_eventually μ hf hσ hb h i r R k] with j hj he
  exact ⟨slowJump_integrable hμ hf hσ hb ha h i hr.le hR j k,he.symm.trans_le (hj k)⟩

end FPP3
