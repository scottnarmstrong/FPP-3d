module

public import FPP3.Prism.ReverseIncrement
public import FPP3.Prism.RegionalVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variation charge for a projected regional gradient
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
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M L : ℝ} {B J : Finset ι} {d : β}

omit [Fintype β] in
theorem projected_atom_variation (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L)
    (d : β) (J : Finset ι) :
    (∫ w, bridgeLikelihood U C A s (recordLikelihood μ (regionInfo S) Y d) w *
      markDifference (maskedSlope J (recordBridgeMark μ S Y d U C A s F w))
        (fun y => maskedSlope J (recordBridgeMark μ S Y d U C A p F
          (bridgeNoise U C A (bridgeStep p s) w y))) ∂μ) = ∑ i ∈ J,
      markIncrement μ U C A p s (recordLikelihood μ (regionInfo S) Y d)
        (fun w => recordMark μ (regionInfo S) Y d F w i) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let T (p : ℝ) := recordBridgeMark μ S Y d U C A p F
  let R (i : ι) (w) := recordMark μ (regionInfo S) Y d F w i
  have hm (i) : Measurable (R i) :=
    (measurable_pi_apply i).comp (regional_recordMark.mono (regionInfo_le S) le_rfl)
  have he (i w) : |R i w| ≤ L := recordMark_bound i hL (fun w => hb w i) w
  have hq := recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d
  have ht (r : ℝ) : Measurable (T r) :=
    Measurable.of_eval fun i => measurable_bridgeMark U C A r hq (hm i)
  have hu (r : ℝ) (i w) : |T r w i| ≤ L :=
    bridgeMark_bound U C A r hq (hm i) hL (he i) w
  let V (w y) := T p (bridgeNoise U C A (bridgeStep p s) w y)
  have hv : Measurable (Function.uncurry V) :=
    (ht p).comp (measurable_bridgeNoise U C A _)
  have hh := maskedSlope_change (P := μ) (J := J) (bridgeLikelihood_unit U C A s hq)
    (ht s) hv (fun i _ w => hu s i w) (fun i _ _ _ => hu p i _)
  refine hh.trans (Finset.sum_congr rfl fun i _ => ?_)
  exact markIncrement_reverse hμ hU C A hp' h hs' hq (hm i) hL (he i)

theorem projected_variation_le (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L)
    (hJ : J ⊆ B) :
    (∑ d, (∫ w, bridgeLikelihood U C A s (recordLikelihood μ (regionInfo S) Y d) w *
      markDifference (maskedSlope J (recordBridgeMark μ S Y d U C A s F w))
        (fun y => maskedSlope J (recordBridgeMark μ S Y d U C A p F
          (bridgeNoise U C A (bridgeStep p s) w y))) ∂μ)) ≤
      recordVariation μ S Y U C A p s B F := by
  refine Finset.sum_le_sum fun d _ => ?_
  rw [projected_atom_variation hμ hU C A hp' h hs' S Y hL hb]
  refine Finset.sum_le_sum_of_subset_of_nonneg hJ fun _ _ _ =>
    integral_nonneg fun w => integral_nonneg fun x => mul_nonneg ?_ (sq_nonneg _)
  exact ((bridgeLikelihood_unit U C A s (recordLikelihood_unit (regionInfo_le S) d)).2 _).1

end FPP3
