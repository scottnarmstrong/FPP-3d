module

public import FPP3.Prism.TestSplice
public import Mathlib.Logic.Function.DependsOn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing a coordinate projection by local functions
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}

omit [Fintype ι] in
theorem dependsOn_splice (h : DependsOn F S) (x y : ι → ℝ) :
    F (gaussianSplice S x y) = F x :=
  h (fun _ hi => gaussianSplice_left hi x y)

omit [Fintype ι] in
theorem dependsOn_splice_disjoint (h : DependsOn F S) (hd : Disjoint S T) (x y : ι → ℝ) :
    F (gaussianSplice T x y) = F y :=
  h (fun _ hi => gaussianSplice_right (Set.disjoint_left.mp hd hi) x y)

theorem dependsOn_spliceAverage (S : Set ι) (F : (ι → ℝ) → ℝ) :
    DependsOn (spliceAverage S F) S := by
  intro x y he
  have hh (z) : gaussianSplice S x z = gaussianSplice S y z := by
    funext i
    by_cases hi : i ∈ S
    · rw [gaussianSplice_left hi,gaussianSplice_left hi,he i hi]
    rw [gaussianSplice_right hi,gaussianSplice_right hi]
  simp only [spliceAverage,hh]

theorem spliceAverage_unit (S : Set ι) (hq : UnitLikelihood q) :
    UnitLikelihood (spliceAverage S q) :=
  projected_likelihood (normalVector ι)
    (likelihood_preserving (gaussianSplice_preserving S).measurable hq)

theorem spliceAverage_test (hq : UnitLikelihood q)
    (hf : Measurable F) (hi : Integrable F (normalVector ι)) (h : DependsOn F S) :
    (∫ x, q x * F x ∂normalVector ι) = ∫ x, spliceAverage S q x * F x ∂normalVector ι := by
  rw [← gaussianSplice_average S (F := fun x => q x * F x) (hq.1.mul hf) (likelihood_mul_integrable hq hi)]
  simp_rw [dependsOn_splice h,integral_mul_const,spliceAverage]

theorem splice_disjoint_mul (hf : Measurable F) (hg : Measurable G)
    (hi : Integrable F (normalVector ι)) (hj : Integrable G (normalVector ι))
    (h : DependsOn F S) (h' : DependsOn G T) (hd : Disjoint S T) :
    Integrable (fun x => F x * G x) (normalVector ι) ∧
    (∫ x, F x * G x ∂normalVector ι) =
      (∫ x, F x ∂normalVector ι) * ∫ x, G x ∂normalVector ι := by
  have hm : Measurable (fun x => F x * G x) := hf.mul hg
  constructor
  · rw [← (gaussianSplice_preserving S).integrable_comp hm.aestronglyMeasurable]
    simp only [Function.comp_def,Function.uncurry,dependsOn_splice h,
      dependsOn_splice_disjoint h' hd.symm]
    exact hi.mul_prod hj
  rw [← gaussianSplice_integral S hm]
  simp only [dependsOn_splice h,dependsOn_splice_disjoint h' hd.symm]
  exact integral_prod_mul F G

end FPP3
