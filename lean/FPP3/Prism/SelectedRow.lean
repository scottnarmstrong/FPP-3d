module

public import FPP3.Prism.SelectedExposure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sum of discrepancies on a row

Summing the transport estimate for the atoms gives one copy of
the record information. The second term uses the total record
mass one, with no factor for the size of the alphabet.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {β : Type*} [Fintype β] {D : WhiteNoiseConfig (Pt 2) → β}
  {L t : ℝ}
  {F : ℕ → β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

theorem selected_row_transport (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i}) (hp : 0 ≤ p) (hp' : p ≤ 1) (K : ℕ)
    (hobs : ∀ k ∈ Finset.range K, ObservedIn U
      (cutLeft C (p*exposureVariance k) A) (cutRight C (p*exposureVariance k) A) S)
    (hm : ∀ k ∈ Finset.range K, ∀ i, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (F k i)))
    (hi : ∀ k ∈ Finset.range K, ∀ i,
      Integrable (Function.uncurry (F k i)) (μ.prod (normalVector ι)))
    (hL : 0 ≤ L) (hf : ∀ k ∈ Finset.range K, ∀ i w, EuclideanLipSq L (F k i w))
    (ht : 0 < t) :
    (∑ k ∈ Finset.range K, |∫ z, exposureTest U C A (p*exposureVariance k)
      (F k (D z.1)) z ∂μ.prod (normalVector ι)|) ≤
      8 * recordInformation μ (symbolMass μ (regionInfo S) D univ) / t +
        K * ((π/2)^2 * L * t) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh (k : ℕ) (hk : k ∈ Finset.range K) := selected_exposure_bound hμ hU hd
    (scaledVariance_bounds hp hp' k).1 (scaledVariance_bounds hp hp' k).2
    (hobs k hk) (hm k hk) (hi k hk)
  refine (Finset.sum_le_sum hh).trans ?_
  rw [Finset.sum_comm]
  have he (i : β) := dyadic_likelihood_transport (F := fun k => F k i)
    hμ hU C A hp hp' (recordLikelihood_unit (P := μ) (D := D) (regionInfo_le S) i)
    K hL (fun k hk => measurable_product_extension (regionInfo_le S) (hm k hk i))
    (fun k hk => hf k hk i) ht
  refine (Finset.sum_le_sum (s := Finset.univ) (fun i _ => he i)).trans_eq ?_
  rw [Finset.sum_add_distrib,← Finset.sum_div,← Finset.mul_sum,
    recordLikelihood_information (regionInfo_le S) hd,← Finset.mul_sum,← Finset.mul_sum,
    recordLikelihood_total (regionInfo_le S) hd,mul_one]

theorem selected_subrow_transport (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i}) (hp : 0 ≤ p) (hp' : p ≤ 1)
    {J : Finset ℕ} {K : ℕ} (hJ : J ⊆ Finset.range K)
    (hobs : ∀ k ∈ Finset.range K, ObservedIn U
      (cutLeft C (p*exposureVariance k) A) (cutRight C (p*exposureVariance k) A) S)
    (hm : ∀ k ∈ J, ∀ i, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (F k i)))
    (hi : ∀ k ∈ J, ∀ i,
      Integrable (Function.uncurry (F k i)) (μ.prod (normalVector ι)))
    (hL : 0 ≤ L) (hf : ∀ k ∈ J, ∀ i w, EuclideanLipSq L (F k i w))
    (ht : 0 < t) :
    (∑ k ∈ J, |∫ z, exposureTest U C A (p*exposureVariance k)
      (F k (D z.1)) z ∂μ.prod (normalVector ι)|) ≤
      8 * recordInformation μ (symbolMass μ (regionInfo S) D univ) / t +
        K * ((π/2)^2 * L * t) := by
  let G := fun k => if k ∈ J then F k else 0
  have hm' (k : ℕ) (_ : k ∈ Finset.range K) (i : β) :
      Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (G k i)) := by
    by_cases hk : k ∈ J
    · simpa only [G,hk,↓reduceIte] using hm k hk i
    simp only [G,hk,↓reduceIte,Pi.zero_apply]
    exact measurable_const
  have hi' (k : ℕ) (_ : k ∈ Finset.range K) (i : β) :
      Integrable (Function.uncurry (G k i)) (μ.prod (normalVector ι)) := by
    by_cases hk : k ∈ J
    · simpa only [G,hk,↓reduceIte] using hi k hk i
    simp only [G,hk,↓reduceIte,Pi.zero_apply]
    exact integrable_zero _ _ _
  have hf' (k : ℕ) (_ : k ∈ Finset.range K) (i : β) (w : WhiteNoiseConfig (Pt 2)) :
      EuclideanLipSq L (G k i w) := by
    by_cases hk : k ∈ J
    · simpa only [G,hk,↓reduceIte] using hf k hk i w
    intro x y
    simp only [G,hk,↓reduceIte,Pi.zero_apply,sub_zero,zero_pow (by decide : 2 ≠ 0)]
    exact mul_nonneg hL (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have he := selected_row_transport hμ hU hd hp hp' K hobs hm' hi' hL hf' ht
  refine le_trans ?_ he
  refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg hJ (fun _ _ _ => abs_nonneg _))
  exact Finset.sum_le_sum fun k hk => by simp only [G,hk,↓reduceIte,le_refl]

end FPP3
