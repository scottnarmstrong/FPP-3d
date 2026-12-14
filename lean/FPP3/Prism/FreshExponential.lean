module

public import FPP3.Prism.FreshAverage
public import FPP3.Prism.ExpMoment
public import FPP3.Prism.ReferenceMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reference variance from the signed mean

The normalized size of the strip divided by Q can vary between
half the terminal ratio and the full ratio.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

theorem fresh_change_exponential (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p : ℝ) (h : E ≤ B) (h' : B ≤ A) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (∫ x, exp (-(v/Q) * referenceChange U C p A B E v f σ Q δ W c u t d ν x) ∂normalVector ι) = 1 := by
  let ψ := fun x => exp (-(v/Q) * x)
  have hc : Continuous ψ := continuous_exp.comp (continuous_const.mul continuous_id)
  have hm := measurable_fresh_slice (measurable_referenceChange hf hσ ha hb U C
    p A B E v Q δ W c u t d) ν
  have hi := (memLp_reference_test hf hσ ha hb U C p A B E hv hQ hδ hδ' W c u t d ν hc).integrable
    (by norm_num)
  refine (gaussianSplice_average {i | B < Pt.lon (C i)} (hc.measurable.comp hm) hi).symm.trans ?_
  simp only [Function.comp_def,ψ,
    referenceChange_conditional_exponential hf hσ ha hb U C p h h' hv hQ hδ hδ',
    integral_const,probReal_univ,one_smul]

theorem terminal_reference_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) :
    ∃ K : ℝ, 0 < K ∧
      ∀ {ι : Type*} [Fintype ι] {N J : ℕ} {p A B E r Q δ W t : ℝ}
        {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2},
      OrthoTests U → (∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) →
      1 ≤ W → 0 < Q → 0 < δ → δ ≤ 1 → 0 < p → E ≤ B → B ≤ A → W ≤ 4*r →
      t - 4*r ≤ E → √(p*r) ≤ Q → ∀ u (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)),
      let X := referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
      ∀ η : ℝ, 0 < η → η/2 ≤ √(p*r)/Q → √(p*r)/Q ≤ η →
        η/4 * (∫ x, X x^2 ∂normalVector ι) ≤ (∫ x, X x ∂normalVector ι) + η^2 * K := by
  obtain ⟨α,L,hα,hL,hsq⟩ := normalized_reference_moments hf hσ ha hb hD hc
  refine ⟨(1 + ((3 : ℕ).factorial : ℝ) / α^3) * L, by positivity, ?_⟩
  intro ι _ N J p A B E r Q δ W t U C hU hu hW hQ hδ hδ' hp h h' hr hE hS u d ν X η hη hlo hhi
  have hv := sqrt_pos_of_pos (mul_pos hp (show 0 < r by linarith only [hW,hr]))
  obtain ⟨hi,hl⟩ := (hsq hU hu hW hQ hδ hδ' hp h h' hr hE hS u d ν).1
  have hm : Measurable X := measurable_fresh_slice (measurable_referenceChange hf hσ.continuous
    ha hb U C p A B E _ Q δ W c u t d) ν
  obtain ⟨h₃,hb₃⟩ := abs_moment_of_exp_sq hα hm.aemeasurable hi 3
  have hx : MemLp X 2 (normalVector ι) := memLp_two_of_exp_sq hα hm.aemeasurable hi
  have he := fresh_change_exponential hf hσ.continuous ha hb U C p h h' hv hQ hδ hδ' W c u t d ν
  have hh := reference_mean_lower (div_pos hv hQ) hx h₃ he
  have hu₃ := hb₃.trans (mul_le_mul_of_nonneg_left hl (by positivity))
  have hs : (√(p*r)/Q)^2 * (∫ x, |X x|^3 ∂normalVector ι) ≤
      η^2 * ((1 + ((3 : ℕ).factorial : ℝ) / α^3) * L) :=
    (mul_le_mul_of_nonneg_left hu₃ (sq_nonneg _)).trans
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (div_pos hv hQ).le hhi 2) (by positivity))
  have ht := mul_le_mul_of_nonneg_right hlo
    (integral_nonneg (μ := normalVector ι) (f := fun x => X x ^ 2) fun _ => sq_nonneg _)
  linarith only [ht,hs,hh]

end FPP3
