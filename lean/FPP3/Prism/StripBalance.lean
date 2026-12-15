module

public import FPP3.Prism.StripJacobian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the cancellation identity over all pairs of coordinates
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


noncomputable def stripPair (α : ℝ) (m : (ι → ℝ) → ℝ) (dm g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (i j : ι) (x : ι → ℝ) : ℝ :=
  m x * (stripDivTerm α g dg i x * stripDivTerm α g dg j x) -
      dm x i * g x i * stripDivTerm α g dg j x -
      α^2 * Pi.basisFun ℝ ι i j * (m x * (g x i * g x j)) -
      (dm x j * g x i + m x * dg x j i) * dg x i j

theorem stripPair_moments (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg) (hi : i ∈ J) (hj : j ∈ J) :
    TestMoments (normalVector ι) (stripPair α m dm g dg i j) := by
  have ha := hm.1.moments (normalVector ι)
  have hb := hg.g_moments hi
  have hc := hg.divTerm_moments hj
  exact (((ha.mul ((hg.divTerm_moments hi).mul hc)).sub (((hm.dm_moments hi).mul hb).mul hc)).sub
    ((ha.mul (hb.mul (hg.g_moments hj))).const_mul _)).sub
    ((((hm.dm_moments hj).mul hb).add (ha.mul (hg.dg_moments hj hi))).mul (hg.dg_moments hi hj))

theorem stripPair_zero (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg) (hi : i ∈ J) (hj : j ∈ J) :
    (∫ x, stripPair α m dm g dg i j x ∂normalVector ι) = 0 := by
  obtain ⟨_,hk,hk'⟩ := hg.2 i hi j hj
  exact stripDivTerm_pair (hm.2 i hi) (hm.2 j hj)
    (hg.1 i hi i hi) (hg.1 j hj i hi) (hg.1 i hi j hj) hk hk'

theorem stripPair_sum (x : ι → ℝ) :
    (∑ i ∈ J, ∑ j ∈ J, stripPair α m dm g dg i j x) = stripBalance α J m dm g dg x := by
  classical
  have he (i) (hi : i ∈ J) :
      (∑ j ∈ J, α^2 * Pi.basisFun ℝ ι i j * (m x * (g x i * g x j))) =
        α^2 * (m x * g x i ^ 2) := by
    simp [Pi.basisFun_apply,Pi.single_apply,ite_mul,mul_ite,hi,sq]
  simp only [stripPair,stripBalance,stripDiv,stripMixed,stripNormSq,Finset.sum_sub_distrib,
    ← Finset.mul_sum]
  rw [Finset.sum_congr rfl he]
  simp only [← Finset.mul_sum,← Finset.sum_mul,sq]

theorem stripBalance_zero (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg) :
    (∫ x, stripBalance α J m dm g dg x ∂normalVector ι) = 0 := by
  simp_rw [← stripPair_sum]
  have hi (i) (hi : i ∈ J) (j) (hj : j ∈ J) :=
    (stripPair_moments hm hg hi hj).integrable
  rw [integral_finsetSum _ (fun i h => integrable_finsetSum _ (hi i h))]
  refine Finset.sum_eq_zero fun i h => ?_
  rw [integral_finsetSum _ (hi i h)]
  exact Finset.sum_eq_zero fun _ hj => stripPair_zero hm hg h hj

end FPP3
