module

public import FPP3.Prism.BridgeComposition
public import FPP3.Prism.InformationChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lipschitz bounds for the projected test

After splitting a terminal innovation as ax + by, the squared
bounds on the x projection and the remaining y test are multiplied
by a² and b² respectively.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {F : (ι → ℝ) → ℝ} {a b L : ℝ}

theorem mixNormals_right_lipschitz (hf : EuclideanLipSq L F) (a b : ℝ) (x : ι → ℝ) :
    EuclideanLipSq (L*b^2) (fun y => F (mixNormals a b x y)) := by
  intro y z
  have he := hf (mixNormals a b x y) (mixNormals a b x z)
  simp only [mixNormals,Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_sub_add_left_eq_sub,
    ← mul_sub,mul_pow,← Finset.mul_sum] at he
  rw [mul_assoc]
  exact he

theorem mixNormals_left_lipschitz (hf : EuclideanLipSq L F) (a b : ℝ) (y : ι → ℝ) :
    EuclideanLipSq (L*a^2) (fun x => F (mixNormals a b x y)) := by
  have he : (fun x => F (mixNormals a b x y)) = fun x => F (mixNormals b a y x) := by
    funext x
    rw [mixNormals,mixNormals,add_comm]
  rw [he]
  exact mixNormals_right_lipschitz hf b a y

theorem projectInput_lipschitz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {G : (ι → ℝ) × Ω → ℝ} (hL : 0 ≤ L)
    (hi : ∀ x, Integrable (fun y => G (x,y)) P)
    (hf : ∀ y, EuclideanLipSq L (fun x => G (x,y))) :
    EuclideanLipSq L (projectInput P G) := by
  intro x z
  let K := L * (∑ i, (x i - z i)^2)
  have hk : 0 ≤ K := mul_nonneg hL (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have he (y : Ω) : |G (x,y) - G (z,y)| ≤ √K := by
    rw [← sqrt_sq_eq_abs]
    exact sqrt_le_sqrt (hf y x z)
  have hh : Integrable (fun y => G (x,y) - G (z,y)) P := (hi x).sub (hi z)
  have hb : |∫ y, G (x,y) - G (z,y) ∂P| ≤ √K := by
    have hu := integral_mono hh.abs (integrable_const _) he
    simpa only [integral_const,probReal_univ,one_smul] using abs_integral_le_integral_abs.trans hu
  rw [integral_sub (hi x) (hi z)] at hb
  have hu := pow_le_pow_left₀ (abs_nonneg _) hb 2
  rw [sq_abs,sq_sqrt hk] at hu
  exact hu

theorem mixNormals_projection_lipschitz (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (a b : ℝ) :
    EuclideanLipSq (L*a^2)
      (projectInput (normalVector ι) (F ∘ Function.uncurry (mixNormals a b))) := by
  refine projectInput_lipschitz (by positivity) ?_ (mixNormals_left_lipschitz hf a b)
  intro x
  exact (euclideanLipSq_memLp (by positivity) (mixNormals_right_lipschitz hf a b x)).integrable
    (by norm_num)

end FPP3
