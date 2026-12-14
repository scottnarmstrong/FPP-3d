module

public import FPP3.Prism.ReferenceAdjacent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reference second moment for a doubled strip

The error is a model-dependent coefficient times the normalization
divided by Q. It is independent of the record and of all the
observations that are held fixed in this experiment.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {D r G : ℝ}

noncomputable def adjacentCost (L : ℝ) : ℝ :=
  ((π/2)^2 * L / 2) * (1 + (π/2)^2 * (4*L) + ((π/2)^2 * L / 2)^2)

theorem normalized_reference_double (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h₀ : G ≤ E) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hG : t - 4*r ≤ G) (hS : √(p*r) ≤ Q)
    (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    let X := referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
    let Y := referenceChange U C p A E G (√(p*r)) f σ Q δ W c u t d ν
    let Z := referenceChange U C p A B G (√(p*(2*r))) f σ Q δ W c u t d ν
    ((∫ x, X x^2 ∂normalVector ι) + (∫ x, Y x^2 ∂normalVector ι)) / 2 -
      adjacentCost (stripEnergy f a b c D 4) * (√(p*r)/Q) ≤ ∫ x, Z x^2 ∂normalVector ι := by
  intro X Y Z
  let L := stripEnergy f a b c D 4
  let m := (π/2)^2 * L / 2
  have hl : 0 ≤ L := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num)
  have hm : 0 ≤ m := by unfold m; positivity
  have hx : EuclideanLipSq (4*L) X := normalized_reference_lipschitz hf hσ ha hb hU hu hD hc hW
    hQ hδ hδ' hp h h' hr (hG.trans h₀) u d ν
  have hy : EuclideanLipSq (4*L) Y := normalized_reference_lipschitz hf hσ ha hb hU hu hD hc hW
    hQ hδ hδ' hp h₀ (h.trans h') hr hG u d ν
  have hz : Measurable Z := measurable_fresh_slice (measurable_referenceChange hf hσ.continuous
    ha hb U C p A B G (√(p*(2*r))) Q δ W c u t d) ν
  have he (x : ι → ℝ) :
      |∫ y, Y (gaussianSplice {i | E < Pt.lon (C i)} x y) ∂normalVector ι| ≤ m * (√(p*r)/Q) := by
    obtain ⟨hl',hu'⟩ := referenceChange_conditional_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h₀ (h.trans h') hr hG u d ν x
    exact (abs_of_nonneg hl').trans_le hu'
  have hh := adjacent_spliced_moment {i | E < Pt.lon (C i)}
    (euclideanLipSq_memLp (by positivity) hx) (euclideanLipSq_memLp (by positivity) hy)
    (euclideanLipSq_lipschitz (by positivity) hy).continuous.measurable hz
    (referenceChange_ignores_earlier U C p _ le_rfl h h' f σ Q δ W c u t d ν)
    (referenceChange_double U C p A B E G r f σ Q δ W c u t d ν) he
  have hx' : |∫ x, X x ∂normalVector ι| ≤ m := by
    obtain ⟨hl',hu'⟩ := normalized_reference_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h h' hr (hG.trans h₀) u d ν
    exact ((abs_of_nonneg hl').trans_le hu').trans
      (mul_le_of_le_one_right hm ((div_le_one hQ).mpr hS))
  have hk := normalVector_first_moment (by positivity) hx hx'
  refine le_trans (sub_le_sub_left ?_ _) hh
  refine (mul_le_mul_of_nonneg_left hk (by positivity : 0 ≤ m * (√(p*r)/Q))).trans_eq ?_
  unfold adjacentCost m L
  ring

end FPP3
