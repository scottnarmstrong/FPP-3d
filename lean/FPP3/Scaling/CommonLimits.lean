module

public import FPP3.Scaling.SpaceTimeLimits
public import FPP3.Growth.CommonAxis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform powers and compactness for the smooth three-dimensional metric
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {u : ℝ}

theorem axis_powers_div_response (hu : 0 < u)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β) :
    AxisPowers (axisFluctuation μ id f (fun z => σ z / u)) T c α β := by
  intro m hm n hn
  rw [axisFluctuation_div_response μ f σ hu,axisFluctuation_div_response μ f σ hu,
    mul_div_mul_left _ _ (inv_pos.mpr hu).ne']
  exact ⟨mul_pos (inv_pos.mpr hu) (h.positive hm),(h m hm n hn).2⟩

/-- All models satisfy the same field estimates. The threshold and the time
constant are allowed to depend on the input. -/
theorem common_axis_limits :
    ∃ ε K c c₀ c₁ : ℝ, 0 < ε ∧ 0 < K ∧ 0 < c ∧ 0 < c₀ ∧ 0 < c₁ ∧
    ∀ {μ : Measure (WhiteNoiseConfig (Pt 2))} {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
      {σ : ℝ → ℝ} {a b : ℝ} (hμ : IsWhiteNoise id μ),
    (∀ x, 0 ≤ f x) → (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    ∀ hf : tsupport ⇑f ⊆ closedBall 0 1, 0 < (∫ x, f x) →
    ∀ (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b),
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ (T u : ℝ) (hu : 0 < u), 1 ≤ T ∧
      let g := fun z => σ z / u
      let A := axisFluctuation μ id f g
      let V := realFluctuationLaw hμ hf (hσ.continuous.div_const u)
        (div_pos ha hu) (response_bounds_div hb hu)
      NormalizedDirection μ f g ∧
      AxisPowers A T c (50/1099+ε) (1/3-ε) ∧
      SpaceTimeLimits V A (axisBias μ f g) T K c c₀ c₁ (50/1099+ε) (1/3-ε) (1/100) := by
  obtain ⟨ε,c,c₀,c₁,hε,hc,hc₀,hc₁,hw⟩ := common_axis_growth
  let K := (c*c₀)⁻¹
  have hK : 0 < K := inv_pos.mpr (mul_pos hc hc₀)
  have he : K*c*c₀ = 1 := by rw [mul_assoc,inv_mul_cancel₀ (mul_pos hc hc₀).ne']
  refine ⟨ε,K,c,c₀,c₁,hε,hK,hc,hc₀,hc₁,?_⟩
  intro μ f σ a b hμ hf₀ hrad hf hI hσ ha hb hder hsign
  obtain ⟨T,hT,⟨u,hu,hX,hcmp⟩,hp⟩ :=
    hw hμ hf₀ hrad hf hI hσ ⟨a,b,ha,hb⟩ hder hsign
  obtain ⟨d,hd⟩ := signed_response_order hsign
  have h := axis_powers_div_response (μ := μ) (f := f) (σ := σ)
    (T := T) (c := c) (α := 50/1099+ε) (β := 1/3-ε) hu hp
  refine ⟨T,u,hu,hT,hX,h,?_⟩
  exact space_time_limits hμ hrad hf (hσ.continuous.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) hX hf₀
    (fun x y h => div_le_div_of_nonneg_right (hd x y h) hu.le)
    hT hc hc₀ (by norm_num) le_rfl (by linarith only [hε]) (by linarith only [hε])
    hK he h (fun t ht => (hcmp t ht).1) hc₁ (fun t ht => (hcmp t ht).2)

end FPP3
