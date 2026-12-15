module

public import FPP3.Prism.DriftPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact signed derivative as a sum over physical age intervals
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
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {η : ℝ} {V : Finset ι}
variable {h : ℝ}
open Finset

theorem profileRate_partition (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hrh : r ≤ h)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u n : ℝ) (hr : 0 < r) (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) :
    -(4*τ^3*profileRate μ Y U C (t+10) (t-h) p r f σ Q δ W c u t (1-τ^4)) =
      ∑ m ∈ range (youngLevel n+1), (-(4*τ/√r))*priceDriftBlock μ Y U C (t+10) (t-h) p (τ^4*p) (driftStrip C t n h r m) f σ Q δ W c u t := by
  have hh : t-h ≤ t+10 := by linarith only [hrh,hr]
  rw [profileRate_strip hμ hf hσ ha hb hu hh hU hp hp' hτ hQ hδ hδ' r W c u hr Y,
    sub_sub_cancel,← Finset.mul_sum,neg_mul]
  refine congrArg Neg.neg (congrArg (fun x => (4*τ/√r)*x) ?_)
  unfold priceDriftBlock
  rw [Finset.sum_comm (s := range (youngLevel n+1))]
  exact Finset.sum_congr rfl fun d _ =>
    (driftStrip_partition C t n hr.le hrh (fun i =>
      priceDriftPair μ U C (t+10) (t-h) p (τ^4*p) (recordLikelihood μ (crossingInfo 1 t 12) Y d) f σ Q δ W c u t d i)).symm

end FPP3
