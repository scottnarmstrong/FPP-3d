module

public import FPP3.Prism.BridgeScore
public import FPP3.Prism.BridgeInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Energy of the sampled Gaussian drift

At a single observation with remaining variance p, testing the
half-step likelihood by a linear functional pays for p times the
squared drift. The energy includes the likelihood weight.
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

theorem normal_drift_bound {q : (ι → ℝ) → ℝ} (hq : UnitLikelihood q)
    {t m : ℝ} (hm : (∫ x, q x ∂normalVector ι) = m)
    {V : ι → ℝ} (h : ∀ i, normalFirst q i = t * (m * V i)) :
    t^2 * (m * ∑ i, V i^2) ≤ 2 * atomInformation (normalVector ι) q := by
  have hh := normal_linear_entropy hq (fun i => t*V i)
  have he (i) : normalFirst q i * (t*V i) = (t^2*m) * V i^2 := by rw [h]; ring
  simp_rw [he,mul_pow,← Finset.mul_sum,hm] at hh
  linarith only [hh]

noncomputable def driftEnergy (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (J : Finset ι) (w : WhiteNoiseConfig (Pt 2)) : ℝ :=
  bridgeLikelihood U C A p q w * ∑ i ∈ J, bridgeDrift U C A p q w i ^ 2

theorem driftEnergy_nonneg (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (J : Finset ι) (w : WhiteNoiseConfig (Pt 2)) :
    0 ≤ driftEnergy U C A p q J w :=
  mul_nonneg ((bridgeLikelihood_unit U C A p hq).2 w).1
    (Finset.sum_nonneg fun _ _ => sq_nonneg _)

theorem measurable_driftEnergy (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (J : Finset ι) :
    Measurable (driftEnergy U C A p q J) :=
  (bridgeLikelihood_unit U C A p hq).1.mul (Finset.measurable_sum _ fun i _ =>
    (((measurable_pi_apply i).comp (measurable_bridgeDrift U C A p hq))).pow_const 2)

theorem driftEnergy_univ (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) :
    p * driftEnergy U C A p q Finset.univ w ≤ 4 * dyadicInformation U C A p q w := by
  let m := bridgeLikelihood U C A p q w
  let q' := terminalLikelihood U C A (halfBridge p) (bridgeLikelihood U C A (p/2) q) w
  have hq' : UnitLikelihood q' :=
    terminalLikelihood_unit U C A _ (bridgeLikelihood_unit U C A _ hq) _
  have hm : (∫ x, q' x ∂normalVector ι) = m :=
    congrFun (halfBridge_likelihood hU C A hp.le hp' hq) w
  have he (i) : normalFirst q' i = √(p-p/2) * (m * bridgeDrift U C A p q w i) := by
    unfold m
    rw [bridgeDrift_weight U C A p hq]
    exact bridgeScore_revealed hU C A hp (by linarith) (half_pos hp) (by linarith) hq w i
  have hh := normal_drift_bound hq' hm he
  rw [sq_sqrt (by linarith : 0 ≤ p-p/2)] at hh
  change p * (m * ∑ i, bridgeDrift U C A p q w i ^ 2) ≤
    4 * atomInformation (normalVector ι) q'
  linarith only [hh]

theorem driftEnergy_le (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (J : Finset ι) (w : WhiteNoiseConfig (Pt 2)) :
    p * driftEnergy U C A p q J w ≤ 4 * dyadicInformation U C A p q w := by
  refine le_trans ?_ (driftEnergy_univ hU C A hp hp' hq w)
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J) (fun _ _ _ => sq_nonneg _))
    ((bridgeLikelihood_unit U C A p hq).2 w).1) hp.le

end FPP3
