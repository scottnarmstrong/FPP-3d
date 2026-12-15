module

public import FPP3.Prism.DirectionalBalance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cancellation of mixed derivatives in a weighted divergence pairing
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
variable {F₁ F₂ H₁ : (ι → ℝ) → ℝ}


theorem observation_pair
    (hi : DirectionalTest (observationDirection α i) F F₁)
    (hj : DirectionalTest (observationDirection α j) F F₂)
    (hg : DirectionalTest (observationDirection α i) G G')
    (hh : DirectionalTest (observationDirection α i) H H₁)
    (hc : DirectionalTest (observationDirection α j) G' H₁) :
    (∫ x, (observationScore α i x * F x - F₁ x) * (observationScore α j x * G x - H x) -
      α^2 * Pi.basisFun ℝ ι i j * (F x * G x) - F₂ x * G' x ∂normalVector ι) = 0 := by
  refine integral_balance_three
    (observation_score_balance (hi.mul hg (observationDirection_zero _ _)) j)
    (observation_balance (hi.mul hh (observationDirection_zero _ _)))
    (observation_balance (hj.mul hc (observationDirection_zero _ _))) (fun x => ?_)
  ring

noncomputable def stripDivTerm (α : ℝ) (g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (i : ι) (x : ι → ℝ) : ℝ :=
  observationScore α i x * g x i - dg x i i

noncomputable def stripDiv (α : ℝ) (J : Finset ι) (g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i ∈ J, stripDivTerm α g dg i x

theorem stripDivTerm_pair
    (hmi : DirectionalTest (observationDirection α i) m (fun x => dm x i))
    (hmj : DirectionalTest (observationDirection α j) m (fun x => dm x j))
    (hi : DirectionalTest (observationDirection α i) (fun x => g x i) (fun x => dg x i i))
    (hj : DirectionalTest (observationDirection α j) (fun x => g x i) (fun x => dg x j i))
    (hij : DirectionalTest (observationDirection α i) (fun x => g x j) (fun x => dg x i j))
    (hk : DirectionalTest (observationDirection α i) (fun x => dg x j j) H₁)
    (hk' : DirectionalTest (observationDirection α j) (fun x => dg x i j) H₁) :
    (∫ x, m x * (stripDivTerm α g dg i x * stripDivTerm α g dg j x) -
      dm x i * g x i * stripDivTerm α g dg j x -
      α^2 * Pi.basisFun ℝ ι i j * (m x * (g x i * g x j)) -
      (dm x j * g x i + m x * dg x j i) * dg x i j ∂normalVector ι) = 0 := by
  have hh := observation_pair (hmi.mul hi (observationDirection_zero _ _))
    (hmj.mul hj (observationDirection_zero _ _)) hij hk hk'
  refine Eq.trans (integral_congr_ae (ae_of_all _ fun x => ?_)) hh
  unfold stripDivTerm
  ring

end FPP3
