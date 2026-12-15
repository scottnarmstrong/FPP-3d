module

public import FPP3.Braids.StretchPressure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regularity of the rescaled field and transport of outer probabilities
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem stretchStep_inverse (hu : 0 < u) (i : RationalStep) :
    stretchStep hu (stretchStep (inv_pos.mpr hu) i) = i := by
  apply Subtype.ext
  exact Prod.ext (mul_inv_cancel_left₀ hu.ne' _) (mul_inv_cancel_left₀ hu.ne' _)

theorem stretchField_inverse (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (X : RationalField) :
    stretchField (inv_pos.mpr hu) W⁻¹ Q⁻¹ (stretchField hu W Q X) = X := by
  funext i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  rw [stretchField_eval,stretchField_eval,stretchStep_inverse,smul_inv_smul₀ hW.ne',
    smul_inv_smul₀ hW.ne',div_inv_eq_mul,div_mul_cancel₀ _ hQ.ne']

theorem stretchField_embedding (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) :
    MeasurableEmbedding (stretchField hu W Q) :=
  (stretchField_continuous hu W Q).measurableEmbedding
    (Function.LeftInverse.injective (stretchField_inverse hu hW hQ))

theorem stretchLaw_apply (ν : ProbabilityMeasure RationalField)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (A : Set RationalField) :
    (stretchLaw ν hu W Q : Measure RationalField) A =
      (ν : Measure RationalField) (stretchField hu W Q ⁻¹' A) :=
  (stretchField_embedding hu hW hQ).map_apply _ _

theorem stretchLaw_ae (ν : ProbabilityMeasure RationalField)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (P : RationalField → Prop) :
    (∀ᵐ X ∂(stretchLaw ν hu W Q : Measure RationalField), P X) ↔
      ∀ᵐ X ∂(ν : Measure RationalField), P (stretchField hu W Q X) := by
  rw [ae_iff,ae_iff,stretchLaw_apply ν hu hW hQ]
  rfl

theorem stretch_error (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (X : RationalField) (hde : d < e) (x y : BraidSpace) :
    rationalError (stretchField hu W Q X) d e x y =
      rationalError X (u*d) (u*e) (W • x) (W • y) / Q := by
  rw [rationalError,rationalError,rationalCost_apply _ hde,
    rationalCost_apply _ (mul_lt_mul_of_pos_left hde hu)]
  exact stretch_correction hu hW hQ hU X (rationalStep d e hde) x y

theorem stretch_global (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (hX : GlobalEnvelope X) : GlobalEnvelope (stretchField hu W Q X) := by
  intro a b
  obtain ⟨K,hK,hl⟩ := hX (u*a) (u*b)
  refine ⟨K*(1+W)/Q,by positivity,?_⟩
  intro d e hd hde he x y
  have hh := hl (u*d) (u*e) (mul_le_mul_of_nonneg_left hd hu.le)
    (mul_lt_mul_of_pos_left hde hu) (mul_le_mul_of_nonneg_left he hu.le) (W • x) (W • y)
  rw [norm_smul,norm_smul,Real.norm_eq_abs,abs_of_pos hW] at hh
  rw [stretch_error hu hW hQ hU _ hde,abs_div,abs_of_pos hQ,div_mul_eq_mul_div]
  refine div_le_div_of_nonneg_right (hh.trans ?_) hQ.le
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (by nlinarith only [hW,norm_nonneg x,norm_nonneg y]) hK

theorem stretch_small (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (hX : ∀ a b, SmallCorrection X a b) (a b : ℚ) :
    SmallCorrection (stretchField hu W Q X) a b := by
  intro H ε hε
  obtain ⟨δ,hδ,hl⟩ := hX (u*a) (u*b) (W*H) (ε*Q) (mul_pos hε hQ)
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  refine ⟨δ/(u:ℝ),by positivity,?_⟩
  intro d e hd hde he ht x y hx hy
  rw [stretch_error hu hW hQ hU _ hde,abs_div,abs_of_pos hQ,div_le_iff₀ hQ]
  refine hl _ _ (mul_le_mul_of_nonneg_left hd hu.le) (mul_lt_mul_of_pos_left hde hu)
    (mul_le_mul_of_nonneg_left he hu.le) ?_ _ _ ?_ ?_
  · rw [Rat.cast_mul,Rat.cast_mul,← mul_sub,mul_comm]
    exact (le_div_iff₀ hu').mp ht
  · rw [norm_smul,Real.norm_eq_abs,abs_of_pos hW]
    exact mul_le_mul_of_nonneg_left hx hW.le
  · rw [norm_smul,Real.norm_eq_abs,abs_of_pos hW]
    exact mul_le_mul_of_nonneg_left hy hW.le

theorem stretch_regular (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q) (hX : RegularField X) :
    RegularField (stretchField hu W Q X) :=
  ⟨stretch_composes hu hW hQ hX.1,stretch_global hu hW hQ hU hX.2.1,
    stretch_small hu hW hQ hU hX.2.2⟩

end FPP3
