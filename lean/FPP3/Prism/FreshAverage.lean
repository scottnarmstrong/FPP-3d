module

public import FPP3.Prism.FreshSelected
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional and joint reference averages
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

theorem integrable_fresh_expectation [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E : ℝ) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    (hψ : Continuous ψ) :
    Integrable (fun z => ∫ y, ψ (freshChange U C p A B E v f σ Q δ W c u t (R z.1) z y) ∂normalVector ι)
      (μ.prod (normalVector ι)) :=
  ((memLp_fresh_change (μ := μ) hf hσ ha hb hU C hp hp' A B E hv hQ hδ hδ' W c u t hd hψ).integrable
    (by norm_num)).integral_prod_left

theorem freshChangeMean_joint [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E : ℝ) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    (hψ : Continuous ψ) :
    freshChangeMean μ ψ U C p A B E v f σ Q δ W c u t R =
      ∫ z : Drawing ι, ψ (freshChange U C p A B E v f σ Q δ W c u t (R z.1.1) z.1 z.2) ∂drawLaw μ ι :=
  (integral_prod _ ((memLp_fresh_change (μ := μ)
    hf hσ ha hb hU C hp hp' A B E hv hQ hδ hδ' W c u t hd hψ).integrable (by norm_num))).symm

theorem freshChangeMean_abs_sq [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E : ℝ) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i}) :
    freshChangeMean μ abs U C p A B E v f σ Q δ W c u t R ^ 2 ≤
      freshChangeMean μ (fun x => x^2) U C p A B E v f σ Q δ W c u t R := by
  rw [freshChangeMean_joint hf hσ ha hb hU C hp hp' A B E hv hQ hδ hδ' W c u t hd continuous_abs,
    freshChangeMean_joint hf hσ ha hb hU C hp hp' A B E hv hQ hδ hδ' W c u t hd (show Continuous (fun x : ℝ => x^2) from continuous_id.pow 2)]
  exact sq_integral_abs_le (memLp_fresh_change
    hf hσ ha hb hU C hp hp' A B E hv hQ hδ hδ' W c u t hd continuous_id)

end FPP3
