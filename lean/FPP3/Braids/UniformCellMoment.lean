module

public import FPP3.Braids.MomentExpansion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform moments on every fixed cell and compact duration interval
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem braid_finite_cover (hr : 0 < r) (H : ℝ) :
    ∃ S : Set BraidSpace, S.Finite ∧
      ∀ x, dist x 0 ≤ H → ∃ p : S, dist x (p : BraidSpace) ≤ r := by
  obtain ⟨S,_,hS,he⟩ := (isCompact_closedBall (0:BraidSpace) H).finite_cover_balls hr
  refine ⟨S,hS,?_⟩
  intro x hx
  obtain ⟨p,hp,hx'⟩ := mem_iUnion₂.mp (he hx)
  exact ⟨⟨p,hp⟩,(mem_ball.mp hx').le⟩

theorem UniformCellBound.enlarge (h : UniformCellBound ρ s t r R K)
    (hr : 0 < r) (hH : 0 ≤ H) (hR : 0 ≤ R) :
    ∃ K', UniformCellBound ρ s t H R K' := by
  obtain ⟨S,hS,he⟩ := braid_finite_cover hr H
  let : Fintype S := hS.fintype
  refine ⟨∑' _ : S × S, K,?_⟩
  intro ν hν i hi
  refine affine_cell_bound hν.2.1 hν.2.2.1 hH hR ?_
  have hh (k : S × S) := h _ hν _ hi k.1 k.2
  refine IntegralBound.tsum (fun _ => expCell_nonneg _ _ _ _ _) hh
    Summable.of_finite (expCell_continuous _ _ _ _ _).measurable
    (expCell_nonneg _ _ _ _ _) (ae_of_all _ fun X => ?_)
  obtain ⟨x,y,hx,hy,hxy⟩ := cellMaximum_attained i 0 0 hH X
  obtain ⟨p,hp⟩ := he x hx
  obtain ⟨q,hq⟩ := he y hy
  exact ⟨(p,q),exp_le_exp.mpr (mul_le_mul_of_nonneg_left
    (hxy.trans_le (le_cellMaximum _ _ hp hq)) hR)⟩

theorem uniform_cell_moment (hρ : 0 < ρ) (hr : ρ ≤ 1) (hs : 0 < s) (ht : 0 < t)
    (hR : 0 < R) (hH : 0 ≤ H) :
    ∃ K : ℝ, 1 ≤ K ∧ UniformCellBound ρ s t H R K := by
  obtain ⟨r,hr',_,hh⟩ := radius_uniform_moment hρ hr hs ht hR
  obtain ⟨K,hK⟩ := hh.enlarge hr' hH hR.le
  exact ⟨max 1 K,le_max_left _ _,fun _ hν _ hi p q =>
    (hK _ hν _ hi p q).enlarge (le_max_right _ _)⟩

end FPP3
