module

public import FPP3.Prism.FamilyFlow
public import FPP3.Prism.WeightedSteinSpeed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Identifying the terminal interpolation with the linear cosine-loss term
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}
variable {A B C D₀ E₀ : (ι → ℝ) → ℝ}


theorem normalLossPair_flow (hf : TestMoments (normalVector ι) F) (J : Finset ι) (τ : ℝ) :
    normalLossPair τ (blockCoefficient J F) (blockRemainder J F) =
      -(2*τ) * (∫ x, normalSteinFlow τ⁻¹ τ⁻¹ (blockCoefficient J F) x * blockRemainder J F x
        ∂normalVector ι) := by
  let v := blockCoefficient J F
  let A := normalLinear v
  let N := blockRemainder J F
  let V := ∑ i, v i^2
  let C := 2-2*τ*τ⁻¹*steinWeight τ⁻¹ 0 V
  have he (x : ι → ℝ) : cosineLossSlope τ (A x)*N x =
      C * (A x * N x) - 2*τ*(normalSteinFlow τ⁻¹ τ⁻¹ v x * N x) := by
    rw [cosineLossSlope_flow τ V]
    unfold C normalSteinFlow A V
    ring
  have hn : TestMoments (normalVector ι) N := hf.sub (testMoments_linear _)
  have hz : (∫ x, A x * N x ∂normalVector ι) = 0 := blockRemainder_orthogonal hf.memLp J
  have hi := ((testMoments_linear v).mul hn).integrable.const_mul C
  have hj := ((moments_normalSteinFlow τ⁻¹ τ⁻¹ v).mul hn).integrable.const_mul (2*τ)
  change (∫ x, cosineLossSlope τ (A x)*N x ∂normalVector ι) = _
  simp_rw [he]
  rw [integral_sub hi hj,integral_const_mul,integral_const_mul,hz,mul_zero,zero_sub,neg_mul]

theorem weighted_loss_flow (hτ : 0 < τ) (hm : BoundedTest m)
    (hy : StripTranslation J (observationDirection α) Y) (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    ∃ t ∈ Ioo 0 τ⁻¹,
      (∫ w, m w * normalLossPair τ (blockCoefficient J (Y w))
        (blockRemainder J (fun y => Y w y - Z w y)) ∂normalVector ι) = -2 * (∫ w, m w * steinSpeedMean τ⁻¹ t J Y Z w ∂normalVector ι) := by
  obtain ⟨t,ht,he⟩ := family_flow_mean_value (normalVector ι) hm hy.bounded_slope
    (hy.remainder_family hz hd) (inv_pos.mpr hτ)
  have hx (w : ι → ℝ) : normalLossPair τ (blockCoefficient J (Y w)) (blockRemainder J (fun y => Y w y - Z w y)) =
      -(2*τ) * (∫ x, normalSteinFlow τ⁻¹ τ⁻¹ (blockCoefficient J (Y w)) x *
        blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι) := by
    have hf := hy.section_moments w
    have hg := (normalFamily_bounded hz).slice w
    have hh := normalLossPair_flow (hf.sub hg) J τ
    rw [blockCoefficient_remove hf hg (hd w)] at hh
    exact hh
  refine ⟨t,ht,?_⟩
  simp_rw [hx,mul_left_comm (m _) (-(2*τ))]
  rw [integral_const_mul,he,← mul_assoc,neg_mul,mul_assoc,mul_inv_cancel₀ hτ.ne',mul_one]
  rfl

end FPP3
