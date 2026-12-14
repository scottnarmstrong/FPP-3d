module

public import FPP3.Prism.SampledDrift
public import FPP3.Prism.RecordLikelihood
public import FPP3.Prism.TripInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sampled drift of the crossing record

The average is written as a sum over possible records. At each
noisy observation the drift energy already includes the conditional
mass, so the information bound carries no alphabet factor.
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

noncomputable def recordDriftEnergy {β : Type*} [Fintype β]
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (A p : ℝ) (J : Finset ι) : ℝ :=
  ∑ i, meanDriftEnergy μ U C A p (recordLikelihood μ (regionInfo S) Y i) J

theorem sampled_record_drift {β : Type*} [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (S : Set (Pt 2))
    {Y : WhiteNoiseConfig (Pt 2) → β}
    (hd : ∀ i, MeasurableSet {w | Y w = i}) (K : ℕ) (J : ℕ → Finset ι) :
    (∑ k ∈ Finset.range K, (p*exposureVariance k) *
      recordDriftEnergy μ S Y U C A (p*exposureVariance k) (J k)) ≤
      4 * recordInformation μ (symbolMass μ (regionInfo S) Y univ) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hm := regionInfo_le S
  simp only [recordDriftEnergy,Finset.mul_sum]
  rw [Finset.sum_comm,← recordLikelihood_information hm hd,Finset.mul_sum]
  exact Finset.sum_le_sum fun i _ =>
    sampled_drift_energy hμ hU C A hp hp' (recordLikelihood_unit hm i) K J

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b n u B : ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}

theorem trip_drift_energy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (hp : 0 < p) (hp' : p ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (K : ℕ) (J : ℕ → ℕ → Finset ι) :
    (∑ i ∈ planeIndices n, ∑ k ∈ Finset.range K, (p*exposureVariance k) *
      recordDriftEnergy μ (planePast 1 (1 * (planeStart n+i) + 12)) (tripCode f σ n u Γ sel i)
        U C (planeStart n+i+10) (p*exposureVariance k) (J i k)) ≤
      4 * ((planeIndices n).card * (12 + 1600 * log B)) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hJ (by norm_num : (0 : ℝ) ≤ 4))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  exact sampled_record_drift hμ hU C (planeStart n+i+10) hp hp'
    (planePast 1 (1 * (planeStart n+i) + 12))
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _) K (J i)

end FPP3
