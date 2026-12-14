module

public import FPP3.Prism.DiscountedGap
public import FPP3.Prism.InformationSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian information transport over a dyadic row

At each exposure level the test may depend on the entire noisy
state. Only the squared Lipschitz bound in the terminal innovation
is shared between levels. The first term costs one copy of the
atom information up to a numerical factor.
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
  {L t : ℝ} {F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

theorem measurable_innovationGap (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (hm : Measurable (Function.uncurry F)) :
    Measurable (fun w => innovationGap U C A p q w (F w)) := by
  have he := hq.1.comp (measurable_bridgeNoise U C A p)
  exact (he.mul hm).stronglyMeasurable.integral_prod_right'.measurable.sub
    ((measurable_bridgeLikelihood U C A p hq.1).mul
      hm.stronglyMeasurable.integral_prod_right'.measurable)

theorem innovationGap_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hm : Measurable (Function.uncurry F)) (hf : ∀ w, EuclideanLipSq L (F w))
    (ht : 0 < t) (j : ℕ) :
    let G := fun w => innovationGap U C A p q w (F w)
    Integrable G μ ∧ (∫ w, |G w| ∂μ) ≤
      (∫ w, discountedInformation U C A q j p w ∂μ) / t + ((π/2)^2 * L * t) * ∫ w, q w ∂μ := by
  intro G
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi := integrable_discountedInformation hμ hU C A hp hp' hq j
  have hj := likelihood_integrable (P := μ) (bridgeLikelihood_unit U C A p hq)
  have he := (hi.div_const t).add (hj.const_mul ((π/2)^2 * L * t))
  have hh (w : WhiteNoiseConfig (Pt 2)) := discounted_gap_abs hU C A hp hp' hq w hL (hf w) ht j
  have hg : Integrable G μ := he.mono' (measurable_innovationGap U C A p hq hm).aestronglyMeasurable
    (ae_of_all _ fun w => by rw [Real.norm_eq_abs]; exact hh w)
  have hu := integral_mono hg.abs he hh
  simp only [Pi.add_apply] at hu
  rw [integral_add (hi.div_const _) (hj.const_mul _),integral_div,integral_const_mul,
    bridgeLikelihood_mass hμ hU C A hp hp' hq] at hu
  exact ⟨hg,hu⟩

theorem dyadic_likelihood_transport (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {F : ℕ → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ} (K : ℕ) (hL : 0 ≤ L)
    (hm : ∀ k ∈ Finset.range K, Measurable (Function.uncurry (F k)))
    (hf : ∀ k ∈ Finset.range K, ∀ w, EuclideanLipSq L (F k w)) (ht : 0 < t) :
    (∑ k ∈ Finset.range K, ∫ w, |innovationGap U C A (p * exposureVariance k) q w (F k w)| ∂μ)
      ≤ 8 * atomInformation μ q / t + K * (((π/2)^2 * L * t) * ∫ w, q w ∂μ) := by
  have hh (k : ℕ) (hk : k ∈ Finset.range K) := (innovationGap_integral hμ hU C A
    (scaledVariance_bounds hp hp' k).1 (scaledVariance_bounds hp hp' k).2 hq hL
    (hm k hk) (hf k hk) ht K).2
  refine (Finset.sum_le_sum hh).trans ?_
  rw [Finset.sum_add_distrib,← Finset.sum_div,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  exact add_le_add (div_le_div_of_nonneg_right
    (discountedInformation_sum hμ hU C A hp hp' hq K) ht.le) le_rfl

end FPP3
