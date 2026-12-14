module

public import FPP3.Prism.HalfGap
public import FPP3.Prism.InformationBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite Gaussian information transport for a Lipschitz test

The test need only be Lipschitz in the final innovation. The bound
holds pointwise at every fixed normalized state. It is consequently
uniform over choices of the test based on the record and that state.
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
  {F : (ι → ℝ) → ℝ} {L t : ℝ}

theorem discounted_cost_step {m J H : ℝ} (hm : 0 ≤ m) (hL : 0 ≤ L) (ht : 0 < t) :
    J/t + ((π/2)^2*L*t/4)*m + (H/(4*t/3) + ((π/2)^2*(L/2)*(4*t/3))*m) ≤
      (J + 3/4*H)/t + ((π/2)^2*L*t)*m := by
  field_simp
  linarith only [show 0 ≤ π^2 * L * t^2 * m by positivity]

theorem discounted_gap (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 < t) (j : ℕ) :
    innovationGap U C A p q w F ≤ discountedInformation U C A q j p w / t +
      ((π/2)^2 * L * t) * bridgeLikelihood U C A p q w := by
  induction j generalizing p w F L t with
  | zero =>
    have hm := terminalLikelihood_unit U C A p hq w
    have hh := gaussian_likelihood_gap hm hL hf ht
    refine hh.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_right ?_
      (likelihood_integral_bounds hm).1))
    exact half_le_self (by positivity)
  | succ j ih =>
    let W := bridgeNoise U C A (halfBridge p) w
    let J := fun x => discountedInformation U C A q j (p/2) (W x)
    let M := fun x => bridgeLikelihood U C A (p/2) q (W x)
    let g := fun x => innovationGap U C A (p/2) q (W x) (fun y => F (halfMix (x,y)))
    have hh (x : ι → ℝ) : g x ≤ J x / (4*t/3) + ((π/2)^2 * (L/2) * (4*t/3)) * M x := by
      have hl : EuclideanLipSq (L/2) (fun y => F (halfMix (x,y))) := by
        have he := mixNormals_right_lipschitz hf (√(1/2)) (√(1/2)) x
        rw [sq_sqrt (by norm_num),mul_one_div] at he
        exact he
      exact ih (p := p/2) (by positivity) (by linarith) (W x) (by positivity) hl (by positivity)
    have hm : UnitLikelihood M :=
      terminalLikelihood_unit U C A (halfBridge p) (bridgeLikelihood_unit U C A (p/2) hq) w
    have hi : Integrable J (normalVector ι) :=
      integrable_discounted_information_slice U C A p hq j w
    have hj : Integrable M (normalVector ι) := likelihood_integrable hm
    obtain ⟨hg,he⟩ := halfGap_step hU C A hp hp' hq w hL hf ht
    have hu := integral_mono hg
      ((hi.div_const (4*t/3)).add (hj.const_mul ((π/2)^2 * (L/2) * (4*t/3)))) hh
    simp only [Pi.add_apply] at hu
    rw [integral_add (hi.div_const _) (hj.const_mul _),integral_div,integral_const_mul] at hu
    have hw : (∫ x, M x ∂normalVector ι) = bridgeLikelihood U C A p q w :=
      congrFun (halfBridge_likelihood hU C A hp hp' hq) w
    rw [hw] at hu
    rw [discountedInformation]
    exact (he.trans (add_le_add le_rfl hu)).trans (discounted_cost_step
      ((bridgeLikelihood_unit U C A p hq).2 w).1 hL ht)

theorem discounted_gap_abs (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 < t) (j : ℕ) :
    |innovationGap U C A p q w F| ≤ discountedInformation U C A q j p w / t +
      ((π/2)^2 * L * t) * bridgeLikelihood U C A p q w := by
  have hn : EuclideanLipSq L (-F) := by
    intro x y
    rw [Pi.neg_apply,Pi.neg_apply,neg_sub_neg,sub_sq_comm]
    exact hf x y
  have hh := discounted_gap hU C A hp hp' hq w hL hn ht j
  rw [show innovationGap U C A p q w (-F) = -innovationGap U C A p q w F by
    simp only [innovationGap,likelihoodGap,Pi.neg_apply,mul_neg,integral_neg]; ring] at hh
  exact abs_le.mpr ⟨neg_le.mp hh,discounted_gap hU C A hp hp' hq w hL hf ht j⟩

end FPP3
