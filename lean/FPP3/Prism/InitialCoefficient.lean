module

public import FPP3.Prism.MaskedSlope
public import FPP3.Prism.StageHeat
public import FPP3.Prism.StagePriceBound
public import FPP3.Prism.ProfileSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price coefficient at the first observation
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
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem fixedSlope_difference (β : Finset ι) (G : (ι → ℝ) → ℝ) (V : ι → ℝ) :
    markDifference (blockCoefficient β G) (fun _ => maskedSlope β V) = slopeError β G V := by
  unfold markDifference
  rw [integral_const,probReal_univ,one_smul]
  exact maskedSlope_difference β (normalFirst G) V

theorem initialCoefficient_eq {i : ι} (hi : i ∈ ageStrip C t v h)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    normalFirst (profileIncrement U C p v h r f σ Q δ W c u t d w) i =
      normalFirst (unitFinePrice U C (t+10) (t-h) p p r f σ Q δ W c u t d (w,0)) i := by
  have hr' : 0 < r := by linarith only [hr,hW]
  have he := stageSwitch_initial U C (t+10) (t-h) hp hr' hr'
    f σ Q δ W c u t d (w,0) i
  rw [div_self hr'.ne',sqrt_one,one_mul] at he
  exact (profileIncrement_first hi hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d w).trans he

theorem initialCoefficient_slope (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hβ : ageStrip C t v h ⊆ β)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    markDifference (blockCoefficient (ageStrip C t v h)
        (profileIncrement U C p v h r f σ Q δ W c u t d w))
      (fun _ => maskedSlope (ageStrip C t v h) (bridgeMarks U C (t+10) p q F w)) ≤
      stageSlope U C (t+10) (t-h) p p r q F β f σ Q δ W c u t d (w,0) := by
  rw [fixedSlope_difference,stageSlope]
  unfold slopeError
  refine le_trans (le_of_eq ?_) (Finset.sum_le_sum_of_subset_of_nonneg hβ (fun _ _ _ => sq_nonneg _))
  exact Finset.sum_congr rfl fun i hi => by
    rw [initialCoefficient_eq hi hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh]

end FPP3
