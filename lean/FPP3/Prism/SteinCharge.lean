module

public import FPP3.Prism.SlopeDirection
public import FPP3.Prism.SteinPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The pointwise estimate after Gaussian integration by parts
-/

@[expose] public section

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


noncomputable def steinCharge (K a r d e : ℝ) : ℝ :=
  steinCost*K^2 * (2*a^2 + 2*K*r + d) + 2*e

theorem normalStein_charge (ht : t ∈ Icc 0 u) (hv : ∀ i ∉ J, v i = 0)
    (hk : stripNormSq J v ≤ K) (hD : ∀ i ∈ J, ∀ j ∉ J, D' i j = 0)
    (hf : TestMoments (normalVector ι) F) (a : ℝ) (w : ι → ℝ) :
    |(a - (∑ i ∈ J, w i * v i)) * (∫ x, normalStein u t v x * F x ∂normalVector ι) -
      (∫ x, normalSteinD u t v (slopeDirection J v D') x * F x ∂normalVector ι)| ≤
      u^2 * (steinCharge K a (stripNormSq J w) (∑ i ∈ J, ∑ j ∈ J, D' i j^2) (∫ x, F x^2 ∂normalVector ι)) := by
  have hh : (∑ i, v i^2) ≤ K := (stripNormSq_univ hv).symm.trans_le hk
  have ha := normalStein_pair_le ht hh hf (a - (∑ i ∈ J, w i * v i))
  have hb := normalSteinD_pair_le ht hh hf (slopeDirection_sq hD hk)
    (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hc : (∑ i ∈ J, w i * v i)^2 ≤ stripNormSq J w * K :=
    (Finset.sum_mul_sq_le_sq_mul_sq J w v).trans
      (mul_le_mul_of_nonneg_left hk (Finset.sum_nonneg fun _ _ => sq_nonneg _))
  have hs : (a - (∑ i ∈ J, w i * v i))^2 ≤ 2*a^2 + 2*K*stripNormSq J w := by
    nlinarith only [hc,sq_nonneg (a + ∑ i ∈ J, w i * v i)]
  refine (abs_sub _ _).trans ((add_le_add ha hb).trans ?_)
  have hz := steinCost_nonneg
  unfold steinCharge
  linarith only [mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ u^2*(steinCost*K^2))]

end FPP3
