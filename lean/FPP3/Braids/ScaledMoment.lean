module

public import FPP3.Braids.AxialError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential moments under division by the limiting speed
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem response_bounds_div (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hu : 0 < u) (z : ℝ) :
    a / u ≤ σ z / u ∧ σ z / u ≤ b / u :=
  ⟨div_le_div_of_nonneg_right (hb z).1 hu.le,div_le_div_of_nonneg_right (hb z).2 hu.le⟩

theorem scaled_moment_iff (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hu : 0 < u) (ht : 0 ≤ t) (hQ : 0 < Q) :
    braidMoment μ (axialError f (fun z => σ z / u) t) Q ≤ 2 ↔
      (∫⁻ ν, ENNReal.ofReal (exp
          (|passageTime (convolutionDensity f σ ν) 0 (t • e₁) - u * t| / (u * Q))) ∂μ) ≤ 2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hm := measurable_axialError hf (hσ.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) t
  rw [braidMoment_le_iff hm.aemeasurable
    (axialError_bound f (div_pos ha hu) (response_bounds_div hb hu) ht) hQ]
  simp_rw [axialError_scaled f σ hu]

theorem scaled_base_moment (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hu : 0 < u) {ε : ℝ} (hε : 0 < ε) (hC : 0 < C)
    (hbase : ∀ x : Pt 2, 1 ≤ ‖x‖ →
      (∫⁻ ν, ENNReal.ofReal (exp
        (|passageTime (convolutionDensity f σ ν) 0 x - u * ‖x‖| /
          (C * ‖x‖ ^ ((1-ε)/2)))) ∂μ) ≤ 2)
    (t : ℝ) (ht : 1 ≤ t) :
    braidMoment μ (axialError f (fun z => σ z / u) t) (C/u * √t) ≤ 2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have ht' := zero_lt_one.trans_le ht
  have hn : ‖t • (e₁ : Pt 2)‖ = t := by
    rw [norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_pos ht',mul_one]
  have he := hbase (t • e₁) (ht.trans_eq hn.symm)
  rw [hn] at he
  have hm := measurable_axialError hf (hσ.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) t
  have hs : C/u * t^((1-ε)/2) ≤ C/u * √t := by
    rw [Real.sqrt_eq_rpow]
    exact mul_le_mul_of_nonneg_left (rpow_le_rpow_of_exponent_le ht (by linarith))
      (by positivity)
  refine (braidMoment_mono hm.aemeasurable
    (axialError_bound f (div_pos ha hu) (response_bounds_div hb hu) ht'.le)
    (by positivity) hs).trans ?_
  rw [scaled_moment_iff hμ hf hσ ha hb hu ht'.le (by positivity),← mul_assoc,
    mul_div_cancel₀ _ hu.ne']
  exact he

end FPP3
