module

public import FPP3.Prism.ProfileComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exact strip rate after the quartic change of variable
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

theorem profileRate_strip (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hB : B ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (r W c u : ℝ) (hr : 0 < r) (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) :
    4*τ^3*profileRate μ Y U C (t+10) B p r f σ Q δ W c u t (1-τ^4) =
      (4*τ/√r) * (∑ d, ∑ i ∈ (ageStrip C t (-10) (t-B)), priceDriftPair μ U C (t+10) B p (τ^4*p) (recordLikelihood μ (crossingInfo 1 t 12) Y d) f σ Q δ W c u t d i) := by
  have ht := hτ.1
  have hs : √(τ^4*p) = τ^2*√p := by
    rw [sqrt_mul (by positivity),show τ^4 = (τ^2)^2 by ring,sqrt_sq (sq_nonneg _)]
  rw [profileRate,Finset.mul_sum,Finset.mul_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  have hq : UnitLikelihood (recordLikelihood μ (crossingInfo 1 t 12) Y d) := recordLikelihood_unit (crossingInfo_le 1 t 12) d
  rw [quartic_price_rate_strip hμ hf hσ ha hb hu hB hU hp hp' hτ hq hQ hδ hδ' r W c u d,
    hs,sqrt_mul hp.le]
  field_simp

end FPP3
