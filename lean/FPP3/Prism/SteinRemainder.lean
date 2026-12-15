module

public import FPP3.Prism.SteinCenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Stein test annihilates the omitted terms even after translation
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
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}


theorem normalLinear_translated (v x w : ι → ℝ) :
    normalLinear v (x+w) = normalLinear v x + normalLinear v w := by
  simp only [normalLinear,Pi.add_apply,add_mul,Finset.sum_add_distrib]

theorem normalStein_affine (ht : t ∈ Icc 0 u) (v w r : ι → ℝ) :
    (∫ x, normalStein u t v x * normalLinear r (x+w) ∂normalVector ι) = 0 := by
  have hh := (bounded_normalStein ht v).moments (normalVector ι)
  simp_rw [normalLinear_translated r _ w,mul_add]
  rw [integral_add (hh.mul (testMoments_linear r)).integrable (hh.integrable.mul_const _),
    normalStein_linear ht,integral_mul_const,normalStein_centered,zero_mul,add_zero]

theorem normalStein_depends (hv : ∀ i ∉ J, v i = 0) (u t : ℝ) :
    DependsOn (normalStein u t v) (↑J : Set ι) := by
  intro x y he
  have hh : normalLinear v x = normalLinear v y := by
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : i ∈ J
    · rw [he i hi]
    rw [hv i hi,mul_zero,mul_zero]
  rw [normalStein,normalStein,hh]

theorem normalStein_remainder (ht : t ∈ Icc 0 u)
    (hf : TestMoments (normalVector ι) F) (hg : TestMoments (normalVector ι) G)
    (hd : DependsOn G (↑J : Set ι)ᶜ) (hv : ∀ i ∉ J, v i = 0)
    (hw : ∀ i ∉ J, w i = 0) :
    (∫ x, normalStein u t v x * F (x+w) ∂normalVector ι) =
      ∫ x, normalStein u t v x * blockRemainder J (fun y => F y - G y) (x+w) ∂normalVector ι := by
  have he (x : ι → ℝ) : G (x+w) = G x := by
    refine hd fun i hi => ?_
    rw [Pi.add_apply,hw i hi,add_zero]
  have hh := (bounded_normalStein ht v).moments (normalVector ι)
  let r := blockCoefficient J (fun x => F x - G x)
  have hc : (∫ x, normalStein u t v x * G x ∂normalVector ι) = 0 := by
    rw [normalVector_separate hh.1 hg.1 (normalStein_depends hv _ _) hd,
      normalStein_centered,zero_mul]
  have ha := (hh.mul (hf.shift w)).integrable
  have hb := (hh.mul hg).integrable
  have hd' := (hh.mul ((testMoments_linear r).shift w)).integrable
  have hs : Integrable (fun x => normalStein u t v x * F (x+w) - normalStein u t v x * G x)
      (normalVector ι) := ha.sub hb
  simp only [blockRemainder,blockLinear,mul_sub,he]
  rw [integral_sub hs hd',integral_sub ha hb,hc,normalStein_affine ht,sub_zero,sub_zero]

end FPP3
