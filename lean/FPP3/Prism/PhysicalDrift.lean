module

public import FPP3.Prism.ProxyHardy
public import FPP3.Prism.PhysicalReindex
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the proxy and energy over the dyadic array
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {χ : Type*} [Fintype χ] {Y : WhiteNoiseConfig (Pt 2) → χ}
  {F : ℕ → WhiteNoiseConfig (Pt 2) → ι → ℝ} {β L : ℝ}

theorem physical_drift_energy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    (t : ℝ) (hJ : J ≤ scaleCount n) (hβ : β ≤ 4) (m : ℕ) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      (p*exposureVariance k)*recordDriftEnergy μ S Y U C A (p*exposureVariance k) (physicalStrip C t n β m (physicalIndex n j k))) ≤
      (32*((m:ℝ)+1)) * (4 * recordInformation μ (symbolMass μ (regionInfo S) Y univ)) := by
  refine le_trans (sum_physicalIndices n J
    (F := fun v k => (p*exposureVariance k)*recordDriftEnergy μ S Y U C A (p*exposureVariance k) (physicalStrip C t n β m v))
    (fun v k => mul_nonneg (mul_nonneg hp.le (exposureVariance_bounds k).1.le)
      (recordDriftEnergy_nonneg _ _ _ _ _ _ _ _))) ?_
  exact sampled_record_family hμ hU C A hp hp' S hd (physicalIndices n J)
    (physicalStrip C t n β m) (physical_overlap C t hJ hβ m) (by positivity) (scaleCount n+1)

theorem physical_drift_proxy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    (t : ℝ) (hJ : J ≤ scaleCount n) (hβ : β ≤ 4) (m : ℕ)
    (hL : 0 ≤ L) (hb : ∀ v w i, |F v w i| ≤ L)
    (hM : 0 ≤ M) (hF : ∀ v w, (∑ i ∈ physicalStrip C t n β m v, F v w i^2) ≤ M) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      recordDriftProxy μ S Y U C A (p*exposureVariance k) (physicalStrip C t n β m (physicalIndex n j k)) (F (physicalIndex n j k))) ≤
      8 * √((32*((m:ℝ)+1)) * recordInformation μ (symbolMass μ (regionInfo S) Y univ) * (2*((scaleCount n:ℝ)+1)*M)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  refine le_trans (sum_physicalIndices n J
    (F := fun v k => recordDriftProxy μ S Y U C A (p*exposureVariance k) (physicalStrip C t n β m v) (F v))
    (fun _ _ => recordDriftProxy_nonneg _ _ _ _ _ _ _ _ _)) ?_
  refine le_trans (proxy_hardy hμ hU C A hp hp' S hd (physicalIndices n J)
    (physicalStrip C t n β m) (physical_overlap C t hJ hβ m) (by positivity)
    hL hb hM hF (scaleCount n+1)) ?_
  have hi : 0 ≤ recordInformation μ (symbolMass μ (regionInfo S) Y univ) :=
    recordInformation_nonneg (regionInfo_le S) hd
  exact mul_le_mul_of_nonneg_left (sqrt_le_sqrt (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (physicalIndices_card hJ) hM) (by positivity))) (by norm_num)

end FPP3
