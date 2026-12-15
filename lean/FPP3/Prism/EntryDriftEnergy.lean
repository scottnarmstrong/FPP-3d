module

public import FPP3.Prism.SelectedProfileLinear
public import FPP3.Prism.EntryPrefixMark
public import FPP3.Prism.PrefixChargeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A strip drift cost bounded by the prefix budget
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}


theorem recordDriftEnergy_subset {ι γ : Type*} [Fintype ι] [Fintype γ]
    {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2)) (Y : WhiteNoiseConfig (Pt 2) → γ)
    {I J : Finset ι} (h : I ⊆ J) :
    recordDriftEnergy μ S Y U C A p I ≤ recordDriftEnergy μ S Y U C A p J := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  refine sum_le_sum fun d _ => ?_
  have hq := recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d
  refine integral_mono (integrable_driftEnergy hU C A hp hp' hq I)
    (integrable_driftEnergy hU C A hp hp' hq J) fun w => ?_
  exact mul_le_mul_of_nonneg_left (sum_le_sum_of_subset_of_nonneg h (fun _ _ _ => sq_nonneg _))
    ((bridgeLikelihood_unit U C A p hq).2 w).1

theorem entryDriftEnergy_le (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hψ : 1 ≤ ψ) :
    exposureVariance x.2.1 * recordDriftEnergy μ (planePast 1 (1*entryPlane n x+12)) (recordAt f σ n u Γ sel (entryPlane n x)) U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) (entryStrip l n ψ β x) ≤
      prefixEnergy μ U l f σ u n Γ sel (entryPlane n x) 1 β 0 x.2.2 x.2.1 := by
  unfold prefixEnergy
  simp only [one_mul]
  have hp := exposureVariance_bounds x.2.1
  exact mul_le_mul_of_nonneg_left
    (recordDriftEnergy_subset hμ hU (boxPoint l) _ hp.1 hp.2 _ _ (entryStrip_drift hψ)) hp.1.le

theorem entryVariance_half (hK : 20 ≤ scaleCount n) (hx : x ∈ arrayEntries n J) :
    exposureVariance x.2.1 ≤ 1/2 := by
  have hh := (mem_exposureLevels.mp (mem_arrayEntries.mp hx).2.1).1
  exact (exposureVariance_antitone (by omega : 1 ≤ x.2.1)).trans_eq (by norm_num [exposureVariance])

end FPP3
