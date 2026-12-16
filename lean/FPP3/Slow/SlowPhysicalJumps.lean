module

public import FPP3.Slow.SlowOriginal
public import FPP3.Slow.SlowPressureGrid
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.PhysicalRewardBound
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moments and kinetic cost for jumps between boxes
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
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

noncomputable def slowJumpBox (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep)
    (r : ℝ) (k : BraidLabel) : CubePair 2 :=
  gridPair (stepSize i*L j) (r*slowWidth M j (L j)) 0 0 k

noncomputable def slowJumpError (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (i : RationalStep) (r : ℝ) (k : BraidLabel) :
    WhiteNoiseConfig (Pt 2) → ℝ :=
  boxError f σ (slowJumpBox L M j i r k).first (slowJumpBox L M j i r k).second

theorem slow_jump_box_threshold (h : SlowEnvelope P F M L) (r : ℝ) (hN : 1 ≤ N) :
    ∀ᶠ j in atTop, 16 * (2 * √2 * (r*slowWidth M j (L j))) ≤ L j / N := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have he := (slow_width_ratio h).const_mul (16 * 2 * √2 * r)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (by positivity : 0 < (1:ℝ)/N))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (slow_length_pos h j),one_div,inv_mul_eq_div] at hj
  linarith only [hj]

theorem slow_jump_box_radius_sq (h : SlowEnvelope P F M L) (r : ℝ) (j : ℕ) :
    (2 * √2 * (r*slowWidth M j (L j))) ^ 2 = (8*r^2) * L j * slowScale M j (L j) := by
  rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2),mul_pow,
    slowWidth_square h.1 j (slow_length_pos h j)]
  ring

theorem slow_jumpBox_admissible (h : SlowEnvelope P F M L) (hr : 0 ≤ r)
    (hk : r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2) :
    (slowJumpBox L M j i r k).IsAdmissible (stepSize i*L j) (r*slowWidth M j (L j)) 1 := by
  have hp := slow_length_pos h j
  apply gridPair_isAdmissible (mul_pos (stepSize_pos i) hp)
    (mul_nonneg hr (slowWidth_pos h.1 _ hp).le)
  rwa [sub_zero]

theorem slow_jump_curvature (h : SlowEnvelope P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*slowWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hu : u₁ ∈ (slowJumpBox L M j i r k).first)
    (hv : u₂ ∈ (slowJumpBox L M j i r k).second) :
    stepSize i * L j +
      slowScale M j (L j) * (r^2/(6*stepSize i)) * (zNorm k ^ 2 - 4) ≤ dist u₁ u₂ := by
  have ht := stepSize_pos i
  have hp := slow_length_pos h j
  have hs := mul_pos ht hp
  have hW := mul_pos hr (slowWidth_pos h.1 j hp)
  have hw' : 4 * √(2:ℕ) * (r*slowWidth M j (L j)) ≤ stepSize i*L j := by
    norm_num only [Nat.cast_ofNat]
    linarith only [hw,hs]
  rw [slowJumpBox,gridPair_first] at hu
  rw [slowJumpBox,gridPair_second] at hv
  have hh := dist_gridCube_ge hs hW.le hw' (by rwa [sub_zero]) hu hv
  rw [sub_zero,mul_pow,slowWidth_square h.1 j hp] at hh
  norm_num only [Nat.cast_ofNat] at hh
  refine le_trans (le_of_eq ?_) hh
  field_simp
  ring

theorem slow_jump_box_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ k : BraidLabel,
      r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 →
      Integrable (fun ω => exp (R * slowJumpError f σ L M j i r k ω / slowScale M j (L j))) μ ∧
        (∫ ω, exp (R * slowJumpError f σ L M j i r k ω / slowScale M j (L j)) ∂μ) ≤ K := by
  have ht := stepSize_pos i
  obtain ⟨N,K,hN,hK,hh⟩ := slow_original_box_moments hμ hrad hf hσ ha hb hX h ht
    (by positivity : 0 < 2*stepSize i) hR (by positivity : 0 ≤ 8*r^2)
  refine ⟨K,hK,?_⟩
  filter_upwards [hh,slow_grid_width h ht r,slow_jump_box_threshold h r hN] with j hj hw hn
  intro k hk
  have hs := mul_pos ht (slow_length_pos h j)
  obtain ⟨d,e,hd,hd',he,he',ha',hb'⟩ := jump_box_chord hs hw hn
    (slow_jumpBox_admissible h hr.le hk)
  exact hj d _ _ _ e _ _ ⟨hd,by linarith only [hs,hd']⟩
    (slow_jump_box_radius_sq h r j).le he he' ha' hb'

theorem slow_physical_reward_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : SlowEnvelope P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*slowWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*slowWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hu : u₁ ∈ (slowJumpBox L M j i r k).first)
    (hv : u₂ ∈ (slowJumpBox L M j i r k).second)
    (ω : WhiteNoiseConfig (Pt 2)) :
    exp (R * (stepSize i * L j - passageTime (convolutionDensity f σ ω) u₁ u₂) /
        slowScale M j (L j)) ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) *
        exp (R * slowJumpError f σ L M j i r k ω / slowScale M j (L j)) := by
  have hp := slow_length_pos h j
  have hW := mul_pos hr (slowWidth_pos h.1 j hp)
  exact jump_exponent hR (slowScale_pos h.1 j hp) (slow_jump_curvature h hr hw hk hu hv)
    (cube_error_le hf hσ hb (p₀ := slowJumpBox L M j i r k) hW.le hW.le ω hu hv)

end FPP3
