module

public import FPP3.Prism.ReferenceMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform reference moments

The same constants cover all records, mean configurations and finite
orthonormal families, before or after conditioning on the terminal
coordinates already observed at the first cutoff.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {D r : ℝ}

theorem fresh_mean_splice {F : (ι → ℝ) → ℝ} (hm : Measurable F)
    (hi : Integrable F (normalVector ι)) (S : Set ι) {L : ℝ}
    (h : ∀ x, 0 ≤ (∫ y, F (gaussianSplice S x y) ∂normalVector ι) ∧
      (∫ y, F (gaussianSplice S x y) ∂normalVector ι) ≤ L) :
    0 ≤ (∫ x, F x ∂normalVector ι) ∧ (∫ x, F x ∂normalVector ι) ≤ L := by
  rw [← gaussianSplice_average S hm hi]
  have hj : Integrable (fun z => F (gaussianSplice S z.1 z.2)) (normalPairLaw ι) :=
    ((gaussianSplice_preserving S).integrable_comp hi.aestronglyMeasurable).mpr hi
  refine ⟨integral_nonneg (fun x => (h x).1),?_⟩
  have hh := integral_mono hj.integral_prod_left (integrable_const L) fun x => (h x).2
  simpa only [integral_const,probReal_univ,one_smul] using hh

theorem normalized_reference_mean (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hE : t - 4*r ≤ E) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    let M := referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
    0 ≤ (∫ x, M x ∂normalVector ι) ∧ (∫ x, M x ∂normalVector ι) ≤
      ((π/2)^2 * stripEnergy f a b c D 4 / 2) * (√(p*r)/Q) := by
  have hl := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  have he := normalized_reference_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hp h h' hr hE u d ν
  exact fresh_mean_splice (euclideanLipSq_lipschitz (by positivity) he).continuous.measurable
    ((euclideanLipSq_memLp (by positivity) he).integrable (by norm_num))
    {i | B < Pt.lon (C i)}
    (referenceChange_conditional_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h h' hr hE u d ν)

theorem normalized_reference_moments (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) :
    ∃ α K : ℝ, 0 < α ∧ 0 < K ∧
      ∀ {ι : Type*} [Fintype ι] {N J : ℕ} {p A B E r Q δ W t : ℝ}
        {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2},
      OrthoTests U → (∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) →
      1 ≤ W → 0 < Q → 0 < δ → δ ≤ 1 → 0 < p → E ≤ B → B ≤ A → W ≤ 4*r →
      t - 4*r ≤ E → √(p*r) ≤ Q → ∀ u (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)),
      let M := referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
      (Integrable (fun x => exp (α * M x^2)) (normalVector ι) ∧
        (∫ x, exp (α * M x^2) ∂normalVector ι) ≤ K) ∧
      ∀ x : ι → ℝ,
        let Y := fun y => M (gaussianSplice {i | B < Pt.lon (C i)} x y)
        Integrable (fun y => exp (α * Y y^2)) (normalVector ι) ∧
        (∫ y, exp (α * Y y^2) ∂normalVector ι) ≤ K := by
  let L := stripEnergy f a b c D 4
  have hl : 0 ≤ L := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num)
  let m := (π/2)^2 * L / 2
  have hm : 0 ≤ m := by unfold m; positivity
  obtain ⟨α,K,hα,hK,hsq⟩ := normalVector_uniform_square (show 0 ≤ 4*L by positivity) m
  refine ⟨α,K,hα,hK,?_⟩
  intro ι _ N J p A B E r Q δ W t U C hU hu hW hQ hδ hδ' hp h h' hr hE hS u d ν M
  have hh {x : ℝ} (hh : 0 ≤ x ∧ x ≤ m * (√(p*r)/Q)) : |x| ≤ m := by
    rw [abs_of_nonneg hh.1]
    exact hh.2.trans (mul_le_of_le_one_right hm ((div_le_one hQ).mpr hS))
  constructor
  · exact hsq (normalized_reference_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h h' hr hE u d ν)
      (hh (normalized_reference_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
        hp h h' hr hE u d ν))
  intro x Y
  have he : EuclideanLipSq L Y := referenceChange_conditional_lipschitz hf hσ ha hb hU hu hD
    hc hW hQ hδ hδ' hp h h' hr hE u d ν x
  refine hsq (F := Y) ?_ (hh (referenceChange_conditional_mean hf hσ ha hb hU hu hD hc
    hW hQ hδ hδ' hp h h' hr hE u d ν x))
  intro y z
  exact (he y z).trans (mul_le_mul_of_nonneg_right (by linarith only [hl])
    (Finset.sum_nonneg fun _ _ => sq_nonneg _))

end FPP3
