module

public import FPP3.Prism.StripTranslation
public import FPP3.Prism.BlockOrthogonal
public import FPP3.Prism.DriftSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Derivative energy of the observed slope controlled by the remainder
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}
variable {J : Finset ι} {R : ι → ℝ → Ω → Ω} {H : Ω → (ι → ℝ) → ℝ}
    {f' g' : Ω → ℝ} {Y : ℝ → Ω → Ω}


theorem normalSecond_depends (hg : TestMoments (normalVector ι) G)
    {S : Set ι} (hd : DependsOn G S) (hi : i ∉ S) (j : ι) :
    normalSecond G i j = 0 := by
  classical
  refine normalSecond_ignores hg (fun h => ⟨0,fun x => ?_⟩) j
  rw [zero_add]
  refine hd fun k hk => ?_
  have hki : k ≠ i := fun e => hi (e ▸ hk)
  simp [Pi.basisFun_apply,hki]

theorem blockCoefficient_remove (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (hd : DependsOn G (↑J : Set ι)ᶜ) :
    blockCoefficient J (fun x => F x - G x) = blockCoefficient J F := by
  funext i
  by_cases hi : i ∈ J
  · have hi' : i ∉ (↑J : Set ι)ᶜ := not_not.mpr hi
    rw [blockCoefficient_mem hi,blockCoefficient_mem hi,normalFirst_sub hf.memLp hg.memLp,
      normalFirst_depends hg.1 hd hi',sub_zero]
  rw [blockCoefficient_out hi,blockCoefficient_out hi]

theorem normalSecond_remainder (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (hd : DependsOn G (↑J : Set ι)ᶜ)
    (hi : i ∈ J) (j : ι) :
    normalSecond (blockRemainder J (fun x => F x - G x)) i j = normalSecond F i j := by
  have hi' : i ∉ (↑J : Set ι)ᶜ := not_not.mpr hi
  unfold blockRemainder blockLinear
  rw [normalSecond_sub (hf.sub hg) (testMoments_linear _),
    normalSecond_sub hf hg, normalSecond_linear,normalSecond_depends hg hd hi',sub_zero,sub_zero]

theorem normalSecond_remainder_energy (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (hd : DependsOn G (↑J : Set ι)ᶜ) :
    (∑ i ∈ J, ∑ j ∈ J, normalSecond F i j ^ 2) ≤
      2 * ∫ x, blockRemainder J (fun x => F x - G x) x ^ 2 ∂normalVector ι := by
  have hr : TestMoments (normalVector ι) (blockRemainder J (fun x => F x - G x)) :=
    (hf.sub hg).sub (testMoments_linear _)
  refine le_trans (le_of_eq ?_) (normalSecond_strip hr J)
  exact Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j _ => by
    rw [normalSecond_remainder hf hg hd hi j]

end FPP3
