module

public import FPP3.Braids.LimitPressure
public import IsotropicVariance.Infra.WhiteNoise.Summability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nonnegative series with summable means
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem series_moment {Ω ι : Type*} [MeasurableSpace Ω] [Countable ι] {P : Measure Ω}
    {Y : ι → Ω → ℝ} (h : ∀ k ω, 0 ≤ Y k ω) (hi : ∀ k, Integrable (Y k) P)
    (hs : Summable (fun k => ∫ ω, Y k ω ∂P)) :
    (∀ᵐ ω ∂P, Summable (fun k => Y k ω)) ∧ Integrable (fun ω => ∑' k, Y k ω) P := by
  let Z := fun k ω => ENNReal.ofReal (Y k ω)
  have hz (k : ι) : AEMeasurable (Z k) P := (hi k).aemeasurable.ennreal_ofReal
  have hh : (∫⁻ ω, ∑' k, Z k ω ∂P) ≠ ∞ := by
    rw [lintegral_tsum hz]
    have he (k : ι) : (∫⁻ ω, Z k ω ∂P) = ENNReal.ofReal (∫ ω, Y k ω ∂P) :=
      (ofReal_integral_eq_lintegral_ofReal (hi k) (ae_of_all _ (h k))).symm
    simp_rw [he]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => integral_nonneg (h k)) hs]
    exact ENNReal.ofReal_ne_top
  have ha : ∀ᵐ ω ∂P, Summable (fun k => Y k ω) := by
    filter_upwards [ae_lt_top' (AEMeasurable.tsum hz) hh] with ω hω
    exact (Infra.WhiteNoise.summable_iff_tsum_ofReal_ne_top (fun k => h k ω)).2 hω.ne
  refine ⟨ha,(AEMeasurable.tsum fun k => (hi k).aemeasurable).aestronglyMeasurable,?_⟩
  apply lt_top_iff_ne_top.mpr
  refine ne_of_eq_of_ne (lintegral_congr_ae ?_) hh
  filter_upwards [ha] with ω hω
  rw [Real.enorm_eq_ofReal_abs,abs_of_nonneg (tsum_nonneg (fun k => h k ω)),
    ENNReal.ofReal_tsum_of_nonneg (fun k => h k ω) hω]

end FPP3
