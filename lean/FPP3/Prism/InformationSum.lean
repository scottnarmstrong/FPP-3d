module

public import FPP3.Prism.DiscountedInformation
public import FPP3.Prism.FirstDyadic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One entropy charge over the full row

At fixed recursion depth the one-step entropy increments telescope
in the dyadic exposure level. A geometric factor controls the last
step, which may have revealed the entire remaining input.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

theorem scaledVariance_bounds (hp : 0 ≤ p) (hp' : p ≤ 1) (k : ℕ) :
    0 ≤ p * exposureVariance k ∧ p * exposureVariance k ≤ 1 := by
  have he : exposureVariance k ≤ 1 := by
    rw [exposureVariance,div_le_one (by positivity)]
    exact one_le_pow₀ (by norm_num)
  exact ⟨by unfold exposureVariance; positivity,(mul_le_of_le_one_right hp he).trans hp'⟩

theorem scaledVariance_step (p : ℝ) (k : ℕ) :
    p * exposureVariance k / 2 = p * exposureVariance (k+1) := by
  rw [exposureVariance,exposureVariance,pow_succ]
  field_simp

theorem discountedInformation_sum_bound (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (K j : ℕ) :
    (∑ k ∈ Finset.range K, ∫ w, discountedInformation U C A q j
      (p * exposureVariance k) w ∂μ) ≤
      (4 + (3/4:ℝ)^j * K) * atomInformation μ q := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi := atomInformation_nonneg (P := μ) hq
  induction j generalizing p with
  | zero =>
    have hh (k : ℕ) :
        (∫ w, discountedInformation U C A q 0 (p * exposureVariance k) w ∂μ) ≤
        atomInformation μ q := by
      obtain ⟨hl,hu⟩ := scaledVariance_bounds hp hp' k
      rw [discountedInformation,innovationInformation_integral hμ hU C A hl hu hq]
      exact sub_le_self _ (bridgeInformation_bounds hμ hU C A hl hu hq).1
    refine (Finset.sum_le_sum (s := Finset.range K) (fun k _ => hh k)).trans ?_
    rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul,pow_zero,one_mul]
    exact mul_le_mul_of_nonneg_right (by linarith) hi
  | succ j ih =>
    let H := fun k => bridgeInformation μ U C A (p * exposureVariance k) q
    let V := fun k => ∫ w, discountedInformation U C A q j (p/2 * exposureVariance k) w ∂μ
    have hh (k : ℕ) :
        (∫ w, discountedInformation U C A q (j+1) (p * exposureVariance k) w ∂μ) =
          H (k+1) - H k + 3/4 * V k := by
      obtain ⟨hl,hu⟩ := scaledVariance_bounds hp hp' k
      rw [discountedInformation_step hμ hU C A hl hu hq]
      unfold H V
      rw [show p/2 * exposureVariance k = p * exposureVariance k / 2 by ring,scaledVariance_step]
    simp_rw [hh]
    rw [Finset.sum_add_distrib,Finset.sum_range_sub,← Finset.mul_sum]
    have hb (k : ℕ) : 0 ≤ H k ∧ H k ≤ atomInformation μ q := by
      obtain ⟨hl,hu⟩ := scaledVariance_bounds hp hp' k
      exact bridgeInformation_bounds hμ hU C A hl hu hq
    have hv : (∑ k ∈ Finset.range K, V k) ≤ (4 + (3/4:ℝ)^j * K) * atomInformation μ q :=
      ih (by positivity : 0 ≤ p/2) (by linarith)
    rw [pow_succ]
    linarith only [hv,(hb K).2,(hb 0).1]

theorem discounted_geometric (K : ℕ) : (3/4:ℝ)^K * K ≤ 4 := by
  induction K with
  | zero => norm_num
  | succ K ih =>
    have he := pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 3/4) (by norm_num) (n := K)
    rw [pow_succ,Nat.cast_succ]
    linarith only [ih,he]

theorem discountedInformation_sum (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (K : ℕ) :
    (∑ k ∈ Finset.range K, ∫ w, discountedInformation U C A q K
      (p * exposureVariance k) w ∂μ) ≤ 8 * atomInformation μ q := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine (discountedInformation_sum_bound hμ hU C A hp hp' hq K K).trans ?_
  exact mul_le_mul_of_nonneg_right (by linarith only [discounted_geometric K])
    (atomInformation_nonneg hq)

end FPP3
