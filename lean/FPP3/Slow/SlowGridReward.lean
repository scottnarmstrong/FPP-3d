module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowJumps
public import FPP3.Slow.SlowPhysicalJumps
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.IntegratedReward
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the shift of the physical grid
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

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

noncomputable def slowGrid (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep)
    (r : ℝ) (n : ℕ) (k : BraidLabel) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  gridPlacement (L j) (slowWidth M j (L j)) (stepStart i) (stepEnd i) r n k

theorem slow_grid_translation_reward (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j n : ℕ) (k k' : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) :
    ∀ u ∈ (gridPair (stepSize i*L j) (r*slowWidth M j (L j)) n k k').first,
      ∀ w ∈ (gridPair (stepSize i*L j) (r*slowWidth M j (L j)) n k k').second,
      exp (R * (stepSize i*L j-passageTime (convolutionDensity f σ ω) u w) /
        slowScale M j (L j)) ≤
        slowJump hf hσ hb L M j i r R (k'-k) (whiteAct (slowGrid L M j i r n k).symm ω) := by
  intro u hu w hw
  let g := slowGrid L M j i r n k
  have hp := slowWidth_pos h.1 j (slow_length_pos h j)
  rw [stepSize,gridPair_image_first hp] at hu
  rw [stepSize,gridPair_image_second hp] at hw
  obtain ⟨x,hx,rfl⟩ := hu
  obtain ⟨y,hy,rfl⟩ := hw
  have he := le_jumpReward i hr hR
    (slowRational hf hσ hb L M j (whiteAct g.symm ω)) (k := k'-k) (x := x) (y := y) ⟨hx,hy⟩
  rw [slowRecord_jump_formula] at he
  have h₀ := white_motion_passage hrad σ g.symm ω
    (g (slowPoint L M j (stepStart i) x)) (g (slowPoint L M j (stepEnd i) y))
  rw [AffineIsometryEquiv.symm_apply_apply,AffineIsometryEquiv.symm_apply_apply] at h₀
  rw [h₀] at he
  exact he

noncomputable def slowJumpMean (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) : ℝ :=
  ∫ ω, slowJump hf hσ hb L M j i r R k ω ∂μ

theorem slow_grid_translation_average (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ha : 0 < a)
    (h : SlowEnvelope P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) :
    (∫⁻ ω, ENNReal.ofReal (slowJump hf hσ hb L M j i r R k (whiteAct g ω)) ∂μ) =
      ENNReal.ofReal (slowJumpMean μ hf hσ hb L M j i r R k) := by
  have hm := slowJump_measurable hf hσ hb ha L M j i hr R k
  have hp := white_motion_preserving hμ g
  have he := hm.ennreal_ofReal
  rw [← lintegral_map he hp.measurable,hp.map_eq,slowJumpMean,
    ofReal_integral_eq_lintegral_ofReal (slowJump_integrable hμ hf hσ hb ha h i hr hR j k)
      (ae_of_all _ fun ω => (slowJump_pos _ _ _ _ _ _ _ _ _ _ ω).le)]

noncomputable def slowJumpWeight (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) : ℝ :=
  if r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 then
    slowJumpMean μ hf hσ hb L M j i r R k else 0

theorem slowJumpWeight_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) :
    0 ≤ slowJumpWeight μ hf hσ hb L M j i r R k := by
  unfold slowJumpWeight
  split_ifs
  · exact integral_nonneg (fun _ => (slowJump_pos _ _ _ _ _ _ _ _ _ _ _).le)
  exact le_rfl

theorem slow_physical_jump_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R) (j : ℕ) :
    ∀ n : ℕ, ∀ k k' : BraidLabel, r*slowWidth M j (L j) * zNorm (k'-k) ≤ stepSize i*L j/2 →
      ∃ Z : WhiteNoiseConfig (Pt 2) → ℝ≥0∞,
        (∫⁻ ω, Z ω ∂μ) ≤ ENNReal.ofReal (slowJumpWeight μ hf hσ hb L M j i r R (k'-k)) ∧
        ∀ ω, ∀ u ∈ (gridPair (stepSize i*L j) (r*slowWidth M j (L j)) n k k').first,
          ∀ w ∈ (gridPair (stepSize i*L j) (r*slowWidth M j (L j)) n k k').second,
          ENNReal.ofReal (exp (R * (stepSize i*L j -
            passageTime (convolutionDensity f σ ω) u w) / slowScale M j (L j))) ≤ Z ω := by
  intro n k k' hk
  let g := slowGrid L M j i r n k
  refine ⟨fun ω => ENNReal.ofReal (slowJump hf hσ hb L M j i r R (k'-k) (whiteAct g.symm ω)),?_,?_⟩
  · rw [slowJumpWeight,ite_eq_left hk]
    exact (slow_grid_translation_average hμ hf hσ hb ha h i hr hR j _ g.symm).le
  intro ω u hu w hw
  exact ENNReal.ofReal_le_ofReal (slow_grid_translation_reward hrad hf hσ hb h i hr hR j n k k'
    ω u hu w hw)

end

section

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

theorem slow_centered_reward_bound (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : SlowEnvelope P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*slowWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (ω : WhiteNoiseConfig (Pt 2)) :
    slowJump hf hσ hb L M j i r R k ω ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) *
        exp (R * slowJumpError f σ L M j i r k (whiteAct (slowGrid L M j i r 0 0) ω) / slowScale M j (L j)) := by
  let g := slowGrid L M j i r 0 0
  have hp := slowWidth_pos h.1 j (slow_length_pos h j)
  refine jumpReward_le _ hr.le R k _ ?_
  intro x y hxy
  have hu : g (slowPoint L M j (stepStart i) x) ∈ (slowJumpBox L M j i r k).first := by
    rw [slowJumpBox,stepSize,gridPair_image_first hp]
    exact ⟨x,hxy.1,rfl⟩
  have hv : g (slowPoint L M j (stepEnd i) y) ∈ (slowJumpBox L M j i r k).second := by
    rw [slowJumpBox,stepSize,gridPair_image_second hp,sub_zero]
    exact ⟨y,hxy.2,rfl⟩
  have he := slow_physical_reward_bound hf hσ hb hR h hr hw hk hu hv (whiteAct g ω)
  rw [white_motion_passage hrad] at he
  rw [slowRecord_jump_formula]
  exact he

theorem slow_integrated_reward (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : SlowEnvelope P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*slowWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hI : Integrable (fun ω => exp (R * slowJumpError f σ L M j i r k ω / slowScale M j (L j))) μ)
    (hK : (∫ ω, exp (R * slowJumpError f σ L M j i r k ω / slowScale M j (L j)) ∂μ) ≤ K) :
    slowJumpMean μ hf hσ hb L M j i r R k ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) * K :=
  integral_preserving_majorant (white_motion_preserving hμ (slowGrid L M j i r 0 0))
    (slowJump_integrable hμ hf hσ hb ha h i hr.le hR j k)
    hI (by positivity) hK (slow_centered_reward_bound hrad hf hσ hb hR h hr hw hk)

end

end FPP3
