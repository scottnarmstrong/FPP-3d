module

public import FPP3.Prism.WeightedDivergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted first-order integration by parts on a Gaussian strip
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
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}


noncomputable def stripParts (α : ℝ) (J : Finset ι) (m : (ι → ℝ) → ℝ) (V g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (H : (ι → ℝ) → ℝ) (dH : (ι → ℝ) → ι → ℝ) (x : ι → ℝ) : ℝ :=
  m x * ((∑ i ∈ J, g x i * dH x i) - (stripDiv α J g dg x - (∑ i ∈ J, V x i * g x i)) * H x)

theorem weighted_parts (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg)
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hh : StripDensity α J H dH) :
    TestMoments (normalVector ι) (stripParts α J m V g dg H dH) ∧
    (∫ x, stripParts α J m V g dg H dH x ∂normalVector ι) = 0 := by
  let L := fun i x => observationScore α i x * (m x * g x i * H x) -
    ((dm x i * g x i + m x * dg x i i) * H x + m x * g x i * dH x i)
  have he (i) (hi : i ∈ J) : TestMoments (normalVector ι) (L i) ∧
      (∫ x, L i x ∂normalVector ι) = 0 :=
    observation_balance (((hm.2 i hi).mul (hg.1 i hi i hi)
      (observationDirection_zero _ _)).mul (hh.2 i hi) (observationDirection_zero _ _))
  have hz : stripParts α J m V g dg H dH = fun x => -(∑ i ∈ J, L i x) := by
    funext x
    simp only [stripParts,stripDiv,← Finset.sum_sub_distrib,Finset.sum_mul,Finset.mul_sum,
      ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [L,stripDivTerm,hV x i hi]
    ring
  rw [hz]
  refine ⟨(testMoments_sum J (fun i hi => (he i hi).1)).neg,?_⟩
  rw [integral_neg,integral_finsetSum _ (fun i hi => (he i hi).1.integrable),
    Finset.sum_eq_zero (fun i hi => (he i hi).2),neg_zero]

end FPP3
