module

public import FPP3.Prism.BridgeComposition
public import FPP3.Prism.SlopeMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Three independent normals realizing a varying correlation
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem third_normal_factors (hab : a^2+b^2 = 1) (hac : a^2 + c^2 + d^2 = 1)
    (ht : a^2 + b*c = t) (ht' : t^2 < 1) :
    ((a*(b-c))/√(1-t^2))^2 + (d/√(1-t^2))^2 = 1 := by
  have hh : 0 < 1-t^2 := sub_pos.mpr ht'
  rw [div_pow,div_pow,sq_sqrt hh.le,← add_div,div_eq_iff hh.ne',one_mul,← ht]
  linarith only [congrArg (fun x => x*(a^2+c^2)) hab,hac]

omit [Fintype ι] in
theorem third_normal_identity (hab : a^2+b^2 = 1)
    (ht : a^2 + b*c = t) (ht' : t^2 < 1) (d : ℝ)
    (z : (((ι → ℝ) × (ι → ℝ)) × (ι → ℝ))) :
    mixNormals t (√(1-t^2)) (mixNormals a b z.1.1 z.1.2)
      (mixNormals ((a*(b-c))/√(1-t^2)) (d/√(1-t^2)) ((normalPair (fun _ => a) (fun _ => b)) z.1).2 z.2) =
      a • z.1.1 + c • z.1.2 + d • z.2 := by
  have hh : 0 < 1-t^2 := sub_pos.mpr ht'
  have hu : 0 < √(1-t^2) := sqrt_pos_of_pos hh
  unfold mixNormals
  rw [smul_add (√(1-t^2)),smul_smul,smul_smul,
    mul_div_cancel₀ _ hu.ne', mul_div_cancel₀ _ hu.ne']
  funext i
  simp only [normalPair,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Pi.mul_apply,smul_eq_mul,← ht]
  linarith only [congrArg (fun x => x*(a*z.1.1 i + c*z.1.2 i)) hab]

theorem third_normal_preserving (ι : Type*) [Fintype ι] (hab : a^2+b^2 = 1) (hac : a^2 + c^2 + d^2 = 1)
    (ht : a^2 + b*c = t) (ht' : t^2 < 1) :
    MeasurePreserving (fun z : (((ι → ℝ) × (ι → ℝ)) × (ι → ℝ)) =>
      (mixNormals a b z.1.1 z.1.2,mixNormals ((a*(b-c))/√(1-t^2)) (d/√(1-t^2)) ((normalPair (fun _ => a) (fun _ => b)) z.1).2 z.2))
      ((normalPairLaw ι).prod (normalVector ι)) (normalPairLaw ι) := by
  let N := normalVector ι
  have he := (normalPair_preserving (ι := ι) (a := fun _ => a) (b := fun _ => b)
    (fun _ => hab)).prod (MeasurePreserving.id N)
  have hc := mixNormals_preserving ι (third_normal_factors hab hac ht ht')
  exact ((MeasurePreserving.id N).prod hc).comp ((measurePreserving_prodAssoc N N N).comp he)

end FPP3
