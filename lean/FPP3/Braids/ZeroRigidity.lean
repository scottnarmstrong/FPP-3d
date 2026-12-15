module

public import FPP3.Braids.ZeroProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A nonnegative correction must vanish identically
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}

theorem small_zeroEvent (hν : CompositionLaw ν) (hr : 0 ≤ r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i) (n : ℕ) :
    ∃ j : RationalStep, (∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X j) ∧
      (ν : Measure RationalField).real (zeroEvent j r) ≤ (ν : Measure RationalField).real (zeroEvent i r) ∧
      (ν : Measure RationalField).real (zeroEvent j r) ≤
        ((ν : Measure RationalField).real (zeroEvent i r))^n := by
  induction n with
  | zero => exact ⟨i,h,le_rfl,by rw [pow_zero]; exact measureReal_le_one⟩
  | succ n ih =>
    obtain ⟨j,hj,hp,hq⟩ := ih
    obtain ⟨he,hs⟩ := zeroEvent_square hν hr hj
    refine ⟨doubleStep j,he,hs.trans ((pow_le_of_le_one measureReal_nonneg measureReal_le_one (by decide : (2:ℕ) ≠ 0)).trans hp),
      hs.trans ?_⟩
    rw [sq,pow_succ]
    exact mul_le_mul hq hp measureReal_nonneg (pow_nonneg measureReal_nonneg _)

theorem certain_zeroEvent (hν : CompositionLaw ν) (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i) :
    ∀ᵐ X ∂(ν : Measure RationalField), ZeroChord i r X := by
  let p := (ν : Measure RationalField).real (zeroEvent i r)
  have he : p = 1 := by
    refine le_antisymm measureReal_le_one (le_of_not_gt fun hp => ?_)
    have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one (by exact measureReal_nonneg) hp).mul_const
      zeroPressureFactor
    rw [zero_mul] at ht
    refine zero_lt_one.not_ge (ge_of_tendsto ht (Eventually.of_forall fun n => ?_))
    obtain ⟨j,hj,_,hs⟩ := small_zeroEvent hν hr.le h n
    have hh := zero_path_pressure (A := zeroEvent j r) hν.2.2.2.2 hr
      (hj.mono fun _ hX => ⟨hX,id⟩)
    have hK : 0 ≤ zeroPressureFactor := mul_nonneg (exp_pos _).le
      (tsum_nonneg (fun _ => (exp_pos _).le))
    exact hh.trans (mul_le_mul_of_nonneg_right hs hK)
  change zeroEvent i r ∈ ae (ν : Measure RationalField)
  apply (mem_ae_iff_prob_eq_one (zeroEvent_closed i hr.le).measurableSet).mpr
  change ((ν : Measure RationalField) (zeroEvent i r)).toReal = 1 at he
  rw [← ENNReal.ofReal_toReal (measure_ne_top (ν : Measure RationalField) (zeroEvent i r)),
    he,ENNReal.ofReal_one]


theorem zero_origin_of_small_chords
    (h : ∀ n : ℕ, ZeroChord i (1/((n:ℝ)+1)) X) : rationalOrigin i X = 0 := by
  choose x hx he using h
  have ht : Tendsto x atTop (𝓝 0) := by
    refine tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ => dist_nonneg)
      (fun n => ?_) tendsto_one_div_add_atTop_nhds_zero_nat)
    simpa only [labelPosition_zero] using labelCube_radius (by positivity) (hx n)
  have hh := (X i).continuous.continuousAt.tendsto.comp (ht.prodMk_nhds ht)
  exact tendsto_nhds_unique hh (tendsto_const_nhds.congr fun n => (he n).symm)

theorem nonnegative_origin_zero (hν : CompositionLaw ν)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin i X) :
    ∀ᵐ X ∂(ν : Measure RationalField), rationalOrigin i X = 0 := by
  have hd : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i := by
    filter_upwards [rationalCorrection_ae_forall hν.2.1 hν.2.2.1 i
      (isClosed_Ici (a := 0)) h] with X hX
    intro x y
    exact sub_nonneg.mp (hX (x,y))
  filter_upwards [ae_all_iff.mpr (fun n : ℕ => certain_zeroEvent hν
    (by positivity : 0 < 1 / ((n:ℝ)+1)) hd)] with X hX
  exact zero_origin_of_small_chords hX

theorem nonnegative_correction_zero (hν : CompositionLaw ν)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin i X) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, rationalCorrection i X z = 0 :=
  rationalCorrection_ae_forall hν.2.1 hν.2.2.1 i (show IsClosed ({0} : Set ℝ) from isClosed_singleton)
    (nonnegative_origin_zero hν h)

end FPP3
