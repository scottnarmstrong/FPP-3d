module

public import FPP3.Braids.ZeroPressure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform lower bound for a zero chord in a nonnegative correction field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

open IsotropicVariance.Paper

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ}
variable {k' : BraidLabel}

def ZeroChord (i : RationalStep) (r : ℝ) (X : RationalField) : Prop :=
  ∃ x ∈ labelCube r 0, X i (x,x) = 0

def DominatesKinetic (X : RationalField) (i : RationalStep) : Prop :=
  ∀ x y, kinetic (stepSize i) x y ≤ X i (x,y)

theorem DominatesKinetic.nonneg (h : DominatesKinetic X i) (z : BraidPair) :
    0 ≤ X i z :=
  (kinetic_nonneg (stepSize_pos i) z.1 z.2).trans (h _ _)

theorem DominatesKinetic.equal (h : DominatesKinetic X i) (hz : X i (x,y) = 0) :
    x = y := by
  by_contra hn
  have hh : 0 < kinetic (stepSize i) x y :=
    div_pos (sq_pos_of_pos (dist_pos.mpr hn)) (mul_pos (by norm_num) (stepSize_pos i))
  exact hh.not_ge ((h _ _).trans_eq hz)

theorem DominatesKinetic.zeroJump (h : DominatesKinetic X i) (hr : 0 < r)
    (hz : X ∈ zeroJump i r k') :
    ZeroChord i r X ∧ zNorm k' ^ 2 ≤ 8 := by
  obtain ⟨x,y,hxy,he⟩ := jumpMinimum_attained i hr.le k' X
  have hh : X i (x,y) = 0 := he.symm.trans hz
  obtain rfl := h.equal hh
  have hk := jumpCells_square hr.le hxy
  rw [dist_self,zero_pow (by decide : 2 ≠ 0)] at hk
  have he' := nonpos_of_mul_nonpos_right hk (by positivity : 0 < r^2)
  exact ⟨⟨x,hxy.1,hh⟩,by linarith only [he']⟩


noncomputable def zeroPressureFactor : ℝ :=
  exp 8 * ∑' k : BraidLabel, exp (-(1:ℝ) * zNorm k ^ 2)

theorem zeroJump_bound {A : Set RationalField} (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i ∧ (ZeroChord i r X → X ∈ A))
    (k : BraidLabel) :
    (ν : Measure RationalField).real (zeroJump i r k) ≤
      ((ν : Measure RationalField).real A * exp 8) * exp (-(1:ℝ) * zNorm k ^ 2) := by
  by_cases hk : zNorm k ^ 2 ≤ 8
  · have hh : zeroJump i r k ≤ᵐ[(ν : Measure RationalField)] A :=
      h.mono fun _ hX hz => hX.2 (hX.1.zeroJump hr hz).1
    rw [mul_assoc,← Real.exp_add]
    refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hh)).trans ?_
    exact le_mul_of_one_le_right measureReal_nonneg
      (Real.one_le_exp_iff.mpr (by linarith only [hk]))
  have he : ∀ᵐ X ∂(ν : Measure RationalField), X ∉ zeroJump i r k :=
    h.mono fun _ hX hz => hk (hX.1.zeroJump hr hz).2
  have hz : (ν : Measure RationalField) (zeroJump i r k) = 0 := by
    have hh := ae_iff.mp he
    simp only [not_not] at hh
    exact hh
  rw [measureReal_def,hz,ENNReal.toReal_zero]
  have hA := measureReal_nonneg (μ := (ν : Measure RationalField)) (s := A)
  positivity

theorem zero_path_pressure {A : Set RationalField} (hp : RationalPressure ν) (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i ∧ (ZeroChord i r X → X ∈ A)) :
    1 ≤ (ν : Measure RationalField).real A * zeroPressureFactor := by
  have hh := zero_pressure hp hr (h.mono fun _ hX => hX.1.nonneg)
  have he := label_gaussian_domination zero_lt_one (fun _ => measureReal_nonneg)
    (zeroJump_bound hr h)
  rw [zeroPressureFactor,← mul_assoc,← tsum_mul_left]
  exact hh.trans (he.tsum_le_tsum (zeroJump_bound hr h)
    ((label_gaussian_summable zero_lt_one).mul_left _))

end FPP3
