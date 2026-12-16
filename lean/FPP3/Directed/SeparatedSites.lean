module

public import FPP3.Directed.QuadraticPenalty
public import FPP3.Braids.ClosedWitness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Separated minimizers can occur at most once in a small range of shifts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

open scoped ENNReal RealInnerProductSpace

variable {F : SitePotential} {P : Measure SitePotential} {D : BraidSpace → ℝ}
    {e w : BraidSpace} {r p L : ℝ}

theorem siteMinimum_closed (hc : Continuous D) :
    IsClosed {z : SitePotential × BraidSpace | SiteMinimum z.1 D z.2} := by
  refine closed_all fun y => ?_
  have he : Continuous (fun z : SitePotential × BraidSpace => z.1 z.2) := continuous_eval
  exact isClosed_le (he.add (hc.comp continuous_snd))
    (((continuous_eval_const y).comp continuous_fst).add continuous_const)

/-- Two minimizing sites in a fixed ball on opposite sides of a fixed strip. -/
def straddles (D : BraidSpace → ℝ) (e : BraidSpace) (R a b : ℝ) : Set SitePotential :=
  {F | (∃ x, ‖x‖ ≤ R ∧ SiteMinimum F D x ∧ ⟪x,e⟫ ≤ a) ∧
       (∃ y, ‖y‖ ≤ R ∧ SiteMinimum F D y ∧ b ≤ ⟪y,e⟫)}

theorem straddles_closed (hc : Continuous D) (e : BraidSpace) (R a b : ℝ) :
    IsClosed (straddles D e R a b) := by
  have he : Continuous (fun z : SitePotential × BraidSpace => ⟪z.2,e⟫) :=
    continuous_snd.inner continuous_const
  refine IsClosed.inter (closed_ball_witness R ?_) (closed_ball_witness R ?_)
  · exact (siteMinimum_closed hc).inter (isClosed_le he continuous_const)
  · exact (siteMinimum_closed hc).inter (isClosed_le continuous_const he)

theorem straddles_disjoint (h : QuadraticPenalty D L) (hL : 0 < L)
    (hrp : r < p) (hgap : (p-r)*‖e‖^2 < b-a) (R : ℝ) :
    Disjoint (movePotential (r • e) ⁻¹' straddles D e R a b)
      (movePotential (p • e) ⁻¹' straddles D e R a b) := by
  apply Set.disjoint_left.mpr
  intro F h₁ h₂
  obtain ⟨x,_,hx,hb⟩ := h₁.2
  obtain ⟨y,_,hy,ha⟩ := h₂.1
  have hh := hx.ordered hy h hL hrp
  simp only [inner_add_left,real_inner_smul_left,real_inner_self_eq_norm_sq] at hh
  linarith only [hh,ha,hb,hgap]

theorem short_shifts (hab : a < b) (e : BraidSpace) :
    ∃ r : ℕ → ℝ, StrictMono r ∧ ∀ i j, (r j-r i)*‖e‖^2 < b-a := by
  let d := (b-a)/(‖e‖^2+1)
  have hd : 0 < d := div_pos (sub_pos.mpr hab) (by positivity)
  have he : d*‖e‖^2 < b-a := by
    have hh : d*(‖e‖^2+1) = b-a := div_mul_cancel₀ _ (by positivity)
    linarith only [hd,hh]
  refine ⟨fun i => -(d/(i+1)),?_,?_⟩
  · intro i j hij
    exact neg_lt_neg (div_lt_div_of_pos_left hd (by positivity)
      (by exact_mod_cast Nat.add_lt_add_right hij 1))
  intro i j
  refine lt_of_le_of_lt (mul_le_mul_of_nonneg_right ?_ (sq_nonneg ‖e‖)) he
  have hi : d/((i:ℝ)+1) ≤ d := div_le_self hd.le (by simp)
  have hj : 0 ≤ d/((j:ℝ)+1) := by positivity
  linarith only [hi,hj]

end FPP3
