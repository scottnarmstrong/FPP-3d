module

public import FPP3.Prism.ObservationScoreParts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mean-zero Gaussian balance identities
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


theorem observation_balance (hf : DirectionalTest (observationDirection α i) F F') :
    TestMoments (normalVector ι) (fun x => observationScore α i x * F x - F' x) ∧
    (∫ x, observationScore α i x * F x - F' x ∂normalVector ι) = 0 := by
  have ha := (observationScore_moments α i).mul (hf.1.moments _)
  have hb := hf.2.1.moments (normalVector ι)
  refine ⟨ha.sub hb,?_⟩
  rw [integral_sub ha.integrable hb.integrable,observation_parts hf,sub_self]

theorem observation_score_balance (hf : DirectionalTest (observationDirection α i) F F') (j : ι) :
    TestMoments (normalVector ι) (fun x => observationScore α i x * (observationScore α j x * F x) -
      (α^2 * Pi.basisFun ℝ ι i j * F x + observationScore α j x * F' x)) ∧
    (∫ x, observationScore α i x * (observationScore α j x * F x) -
      (α^2 * Pi.basisFun ℝ ι i j * F x + observationScore α j x * F' x) ∂normalVector ι) = 0 := by
  have ha := (observationScore_moments α i).mul ((observationScore_moments α j).mul (hf.1.moments _))
  have hb := ((hf.1.moments (normalVector ι)).const_mul (α^2 * Pi.basisFun ℝ ι i j)).add
    ((observationScore_moments α j).mul (hf.2.1.moments _))
  refine ⟨ha.sub hb,?_⟩
  rw [integral_sub ha.integrable hb.integrable,observation_parts_score hf j,sub_self]

theorem integral_balance_three {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B C D : Ω → ℝ}
    (ha : TestMoments P A ∧ (∫ x, A x ∂P) = 0)
    (hb : TestMoments P B ∧ (∫ x, B x ∂P) = 0)
    (hc : TestMoments P C ∧ (∫ x, C x ∂P) = 0)
    (he : ∀ x, D x = A x - B x + C x) :
    (∫ x, D x ∂P) = 0 := by
  simp_rw [he]
  rw [integral_add (ha.1.sub hb.1).integrable hc.1.integrable,
    integral_sub ha.1.integrable hb.1.integrable,ha.2,hb.2,hc.2]
  ring

end FPP3
