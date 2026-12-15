module

public import FPP3.Prism.ObservationDirection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A product rule with one unbounded observation coordinate
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}


theorem observation_parts_score (hf : DirectionalTest (observationDirection α i) F F') (j : ι) :
    (∫ x, observationScore α i x * (observationScore α j x * F x) ∂normalVector ι) =
      ∫ x, α^2 * Pi.basisFun ℝ ι i j * F x + observationScore α j x * F' x ∂normalVector ι := by
  let c := α^2 * Pi.basisFun ℝ ι i j
  let X := observationScore α j
  let H := fun x => X x * F x
  let H' := fun x => c * F x + X x * F' x
  have hx : TestMoments (normalVector ι) X := observationScore_moments _ _
  have hh : TestMoments (normalVector ι) H := hx.mul (hf.1.moments _)
  have hh' : TestMoments (normalVector ι) H' :=
    ((hf.1.moments _).const_mul c).add (hx.mul (hf.2.1.moments _))
  have hd (x) : HasLineDerivAt ℝ H (H' x) x (α • Pi.basisFun ℝ ι i) := by
    have hu := (observationScore_deriv α i j x).mul (hf.2.2 x)
    rw [observationDirection_zero,id_eq] at hu
    exact hu
  obtain ⟨M,_,hb⟩ := hf.1.2
  obtain ⟨N,hN,hb'⟩ := hf.2.1.2
  have hi := (integrable_const (|c| * M)).add ((hx.abs.integrable.add (integrable_const |c|)).mul_const N)
  have he (x : ι → ℝ) (t : ℝ) (ht : |t| < 1) :
      |H' (x + t • α • Pi.basisFun ℝ ι i)| ≤ |c| * M + (|X x|+|c|)*N := by
    have hz : |X (observationDirection α i t x)| ≤ |X x|+|c| := by
      unfold X
      rw [observationScore_shift]
      refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
      rw [abs_mul]
      exact mul_le_of_le_one_left (abs_nonneg _) ht.le
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hb _) (abs_nonneg _)
    · rw [abs_mul]
      exact mul_le_mul hz (hb' _) (abs_nonneg _) (by positivity)
  have hz := normalVector_parts hh.1 hh.memLp hh'.1 hd hi he
  simpa only [normalLinear_direction] using hz

end FPP3
