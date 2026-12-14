module

public import FPP3.Prism.DiscountedInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform boundedness of the remaining information

An atom has information at most one. This coarse bound suffices
for integrability on every fiber of the Gaussian bridge, even at
a fixed, exceptional value of the initial state.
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

theorem atomInformation_le_one {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q : Ω → ℝ} (hq : UnitLikelihood q) :
    atomInformation P q ≤ 1 := by
  have he : (∫ x, q x * log (q x) ∂P) ≤ 0 := integral_nonpos fun x =>
    mul_nonpos_of_nonneg_of_nonpos (hq.2 x).1 (log_nonpos (hq.2 x).1 (hq.2 x).2)
  have hh := (likelihood_integral_bounds (P := P) hq).1
  unfold atomInformation
  linarith only [he,hh,self_sub_one_le_mul_log hh]

theorem bounded_innovationInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) :
    |innovationInformation U C A p q w| ≤ 1 := by
  rw [abs_of_nonneg (innovationInformation_nonneg U C A p hq w)]
  exact atomInformation_le_one (terminalLikelihood_unit U C A p hq w)

theorem bounded_discountedInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (j : ℕ) (w : WhiteNoiseConfig (Pt 2)) :
    |discountedInformation U C A q j p w| ≤ 4 := by
  induction j generalizing p w with
  | zero =>
    exact (bounded_innovationInformation U C A p hq w).trans (by norm_num)
  | succ j ih =>
    let F := discountedInformation U C A q j (p/2)
    let G := fun x => F (bridgeNoise U C A (halfBridge p) w x)
    have hm : Measurable G := (measurable_discountedInformation U C A (p/2) hq j).comp
      ((measurable_bridgeNoise U C A (halfBridge p)).comp (measurable_prodMk_left (x := w)))
    have hh (x : ι → ℝ) : |G x| ≤ 4 := ih (p/2) (bridgeNoise U C A (halfBridge p) w x)
    have hi : Integrable G (normalVector ι) := Integrable.of_bound hm.aestronglyMeasurable 4
      (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hh x)
    have hu : |bridgeLikelihood U C A (halfBridge p) F w| ≤ 4 := by
      change |∫ x, G x ∂normalVector ι| ≤ 4
      have he := integral_mono hi.abs (integrable_const _) hh
      simpa only [integral_const,probReal_univ,one_smul] using abs_integral_le_integral_abs.trans he
    have hv : |dyadicInformation U C A p q w| ≤ 1 :=
      bounded_innovationInformation U C A _ (bridgeLikelihood_unit U C A _ hq) w
    rw [discountedInformation]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_of_pos (by norm_num : (0 : ℝ) < 3/4)]
    unfold F at hu
    linarith only [hu,hv]

theorem integrable_discounted_information_slice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (j : ℕ) (w : WhiteNoiseConfig (Pt 2)) :
    Integrable (fun x => discountedInformation U C A q j (p/2)
      (bridgeNoise U C A (halfBridge p) w x)) (normalVector ι) := by
  have hm := (measurable_discountedInformation U C A (p/2) hq j).comp
    ((measurable_bridgeNoise U C A (halfBridge p)).comp (measurable_prodMk_left (x := w)))
  refine Integrable.of_bound hm.aestronglyMeasurable 4 (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  exact bounded_discountedInformation U C A _ hq j _

end FPP3
