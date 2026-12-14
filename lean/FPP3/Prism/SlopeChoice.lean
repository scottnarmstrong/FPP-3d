module

public import FPP3.Prism.SlopeProbe
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a common tilt and a small slope displacement
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {B : Finset ι} {J : ℕ → Set ι} {m : ℕ}
  {W : ι → ℝ} {E K θ ε : ℝ}

noncomputable def slopeCost (E K θ : ℝ) : ℝ :=
  √((π/2)^2*(4*E)) + displacementCoefficient E K θ + K

def SlopeChoice (E K θ ε : ℝ) : Prop :=
  0 < θ ∧ θ*√(4*E) ≤ 1 ∧ (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12 ∧
  0 < ε ∧ ε^2 * slopeMaximum E ≤ 1 ∧ ε * slopeCost E K θ ≤ 1/2

theorem slopeChoice_exists (he : 0 ≤ E) (hk : 0 ≤ K) :
    ∃ θ ε, SlopeChoice E K θ ε := by
  obtain ⟨θ,hθ,hm,hs⟩ := displacementTilt_exists he
  have hc : 0 ≤ slopeCost E K θ := by
    have hh := displacementCoefficient_nonneg he hk hθ.le
    unfold slopeCost
    positivity
  have hu : 0 ≤ slopeMaximum E := by unfold slopeMaximum; positivity
  let L := 1 + slopeMaximum E + 2*slopeCost E K θ
  have hL : 1 ≤ L := by unfold L; linarith only [hu,hc]
  have hl := zero_lt_one.trans_le hL
  refine ⟨θ,1/L,hθ,hm,hs,by positivity,?_,?_⟩
  · have hh : (1/L)^2 ≤ 1/L := pow_le_of_le_one (by positivity)
      ((div_le_one hl).mpr hL) (by decide)
    refine (mul_le_mul_of_nonneg_right hh hu).trans ?_
    rw [one_div,inv_mul_le_iff₀ hl,mul_one]
    unfold L
    linarith only [hc]
  rw [one_div,inv_mul_le_iff₀ hl]
  unfold L
  linarith only [hu]

theorem slopeChoice_absorb (hc : SlopeChoice E K θ ε) (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) :
    ε/2 * slopeError B F W + slopeCost E K θ * (∑ i, slopeProbe B F W ε i^2) ≤
      ε * slopeError B F W := by
  rw [slopeProbe_sq]
  have hh := mul_le_mul_of_nonneg_right hc.2.2.2.2.2
    (mul_nonneg hc.2.2.2.1.le (slopeError_nonneg B F W))
  linarith only [hh]

theorem slope_linear (hf : DisplacementProfile E K m S J F)
    (hB : ∀ i ∈ B, i ∉ S) (hw : (∑ i ∈ B, W i^2) ≤ 4*E) (hc : SlopeChoice E K θ ε) :
    ε * slopeError B F W + (∑ i, W i * slopeProbe B F W ε i) ≤
      (∫ x, forwardDifference F (slopeProbe B F W ε) x ∂normalVector ι) +
      √((π/2)^2*(4*E)) * (∑ i, slopeProbe B F W ε i^2) := by
  have he := hf.1
  have hL : 0 ≤ 4*E*(2:ℝ)^m := by positivity
  have hi := euclideanLipSq_memLp hL hf.2.2.1
  have hj := euclideanLipSq_memLp hL (euclideanLipSq_translate hf.2.2.1 (slopeProbe B F W ε))
  have hu := slopeProbe_unit hf hB hw hc.2.2.2.2.1
  have hv : ∀ i ∈ S, slopeProbe B F W ε i = 0 :=
    fun i hi => slopeProbe_zero (fun h => hB i h hi)
  have hh := normalVector_local_linear (euclideanLipSq_lipschitz hL hf.2.2.1).continuous.measurable
    hi (by positivity) hf.2.2.2.1 hv hu
  unfold forwardDifference
  rw [integral_sub (hj.integrable (by norm_num)) (hi.integrable (by norm_num))]
  linarith only [(abs_le.mp hh).1,slopeProbe_pair B F W ε]

end FPP3
