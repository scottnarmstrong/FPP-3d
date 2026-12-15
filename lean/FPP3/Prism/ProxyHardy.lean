module

public import FPP3.Prism.RecordDriftProxy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Hardy bound for record proxies over physical blocks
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

theorem recordDriftEnergy_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → χ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ) (V : Finset ι) :
    0 ≤ recordDriftEnergy μ S Y U C A s V :=
  Finset.sum_nonneg fun d _ => meanDriftEnergy_nonneg μ U C A s
    (recordLikelihood_unit (regionInfo_le S) d) V

theorem proxy_hardy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    (V : Finset ℕ) (B : ℕ → Finset ι) (hB : ∀ i, overlapDegree V B i ≤ D) (hD : 0 ≤ D)
    (hL : 0 ≤ L) (hb : ∀ v w i, |F v w i| ≤ L)
    (hM : 0 ≤ M) (hF : ∀ v w, (∑ i ∈ B v, F v w i^2) ≤ M) (K : ℕ) :
    (∑ v ∈ V, ∑ k ∈ Finset.range K, recordDriftProxy μ S Y U C A (p*exposureVariance k) (B v) (F v)) ≤
      8 * √(D * recordInformation μ (symbolMass μ (regionInfo S) Y univ) * ((V.card:ℝ)*M)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hf (v : ℕ) (d : χ) : Measurable (recordMark μ (regionInfo S) Y d (F v)) :=
    regional_recordMark.mono (regionInfo_le S) le_rfl
  have hh := physical_hardy hμ hU C A hp hp' S hd V B hB hD
    (F := (fun v d i x => recordMark μ (regionInfo S) Y d (F v) x i)) (M := fun _ => M)
    (fun v d i => (measurable_pi_apply i).comp (hf v d)) hL
    (fun v _ i => recordMark_bound i hL (fun w => hb v w i))
    (fun v _ => recordMark_sq hM (hF v)) K (I := fun _ _ => Finset.range K)
    (fun _ _ _ => Finset.Subset.refl _) (Finset.sum_nonneg fun _ _ => hM)
  rw [Finset.sum_const,nsmul_eq_mul] at hh
  refine le_trans (le_of_eq ?_) hh
  unfold recordDriftProxy
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun d _ => Finset.sum_comm

end FPP3
