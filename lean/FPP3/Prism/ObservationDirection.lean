module

public import FPP3.Prism.StripTranslation
public import FPP3.Prism.NormalParts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian integration by parts in a rescaled observation coordinate
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}


noncomputable def observationDirection (α : ℝ) (i : ι) (h : ℝ) (x : ι → ℝ) : ι → ℝ :=
  x + h • (α • Pi.basisFun ℝ ι i)

noncomputable def observationScore (α : ℝ) (i : ι) (x : ι → ℝ) : ℝ := α * x i

theorem observationDirection_zero (α : ℝ) (i : ι) : observationDirection α i 0 = id := by
  funext x
  simp [observationDirection]

theorem observationScore_moments (α : ℝ) (i : ι) :
    TestMoments (normalVector ι) (observationScore α i) :=
  (testMoments_coordinate i).const_mul _

theorem normalLinear_direction (α : ℝ) (i : ι) (x : ι → ℝ) :
    normalLinear (α • Pi.basisFun ℝ ι i) x = observationScore α i x := by
  rw [observationScore,← normalLinear_basis i x]
  simp only [normalLinear,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_left_comm]

theorem observationScore_shift (α : ℝ) (i j : ι) (x : ι → ℝ) (h : ℝ) :
    observationScore α j (observationDirection α i h x) =
      observationScore α j x + h * (α^2 * Pi.basisFun ℝ ι i j) := by
  simp only [observationScore,observationDirection,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

theorem observationScore_deriv (α : ℝ) (i j : ι) (x : ι → ℝ) :
    HasDerivAt (fun h => observationScore α j (observationDirection α i h x))
      (α^2 * Pi.basisFun ℝ ι i j) 0 := by
  simp_rw [observationScore_shift]
  simpa only [one_mul] using (((hasDerivAt_id' (0:ℝ)).mul_const
    (α^2 * Pi.basisFun ℝ ι i j)).const_add (observationScore α j x))

theorem observation_parts (hf : DirectionalTest (observationDirection α i) F F') :
    (∫ x, observationScore α i x * F x ∂normalVector ι) = ∫ x, F' x ∂normalVector ι := by
  obtain ⟨M,_,hb⟩ := hf.2.1.2
  have hh := normalVector_parts hf.1.1 (hf.1.moments _).memLp hf.2.1.1
    (v := α • Pi.basisFun ℝ ι i) (fun x => hf.2.2 x)
    (integrable_const M) (fun _ _ _ => hb _)
  simpa only [normalLinear_direction] using hh

end FPP3
