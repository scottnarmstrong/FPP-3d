module

public import FPP3.Prism.RecordVariation
public import FPP3.Prism.RecordBridgeMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mark variation for the observed path
-/

@[expose] public section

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

variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M L : ℝ} {B : Finset ι}

noncomputable def recordVariation (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) : ℝ :=
  ∑ d, ∑ i ∈ B, markIncrement μ U C A p s
    (recordLikelihood μ (regionInfo S) Y d) (fun w => recordMark μ (regionInfo S) Y d F w i)

theorem recordVariation_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) :
    0 ≤ recordVariation μ S Y U C A p s B F := by
  refine Finset.sum_nonneg fun d _ => Finset.sum_nonneg fun i _ =>
    integral_nonneg fun w => integral_nonneg fun x => mul_nonneg ?_ (sq_nonneg _)
  exact ((bridgeLikelihood_unit U C A s (recordLikelihood_unit (regionInfo_le S) d)).2 _).1

theorem recordVariation_sum (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (S : Set (Pt 2)) (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L)
    (hM : 0 ≤ M) (hB : ∀ w, (∑ i ∈ B, F w i^2) ≤ M)
    (K : ℕ) {l : ℕ} (hl : 0 < l) :
    (∑ k ∈ Finset.range K, recordVariation μ S Y U C A (exposureVariance k)
      (exposureVariance (k+l)) B F) ≤ l * M := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let G := fun d i w => recordMark μ (regionInfo S) Y d F w i
  have hm (d i) : Measurable (G d i) :=
    (measurable_pi_apply i).comp (regional_recordMark.mono (regionInfo_le S) le_rfl)
  have he := sampled_record_variation (F := G) hμ hU C A zero_lt_one le_rfl S hy
    hm hL (fun _ i w => recordMark_bound i hL (fun w => hb w i) w) B
    (fun _ w => recordMark_sq hM hB w) K hl
  simp only [one_mul] at he
  unfold recordVariation
  rw [Finset.sum_comm]
  refine le_trans (Finset.sum_le_sum fun d _ => ?_) he
  rw [Finset.sum_comm]

end FPP3
