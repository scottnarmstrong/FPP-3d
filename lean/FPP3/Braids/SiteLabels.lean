module

public import FPP3.Braids.BlockStarts
public import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable nearest sites with a fixed assignment of ties
-/

@[expose] public section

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
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def siteLabel (r : ℝ) (x : BraidSpace) : BraidLabel :=
  fun i => -⌊-(x i / r) + 1/2⌋

theorem siteLabel_measurable (r : ℝ) : Measurable (siteLabel r) := by
  refine Measurable.of_eval (fun i => ?_)
  exact (((PiLp.continuous_apply 2 (fun _ : Fin 2 => ℝ) i).measurable.div_const r).neg.add
    measurable_const).floor.neg

theorem siteLabel_mem (hr : 0 < r) (x : BraidSpace) : x ∈ labelCube r (siteLabel r x) := by
  intro i
  have hh := Int.floor_le (-(x i / r) + 1/2)
  have hu := Int.lt_floor_add_one (-(x i / r) + 1/2)
  have hl := mul_le_mul_of_nonneg_left hh hr.le
  have hh' := mul_lt_mul_of_pos_left hu hr
  rw [mul_add,mul_neg,mul_div_cancel₀ _ hr.ne'] at hl
  rw [mul_add,mul_neg,mul_div_cancel₀ _ hr.ne',mul_add] at hh'
  rw [siteLabel,Int.cast_neg]
  exact abs_le.mpr ⟨by linarith only [hh'],by linarith only [hl]⟩

theorem siteLabel_dist (hr : 0 < r) (x : BraidSpace) :
    dist x (labelPosition r (siteLabel r x)) ≤ r :=
  labelCube_radius hr.le (siteLabel_mem hr x)

noncomputable def siteLabels (r R : ℝ) : Finset BraidLabel := by
  classical
  exact (Finset.univ.image (startingLabel (2*R/r))).filter fun k => ‖labelPosition r k‖ ≤ 2*R

theorem siteLabels_spec (hr : 0 < r) (k : BraidLabel) :
    k ∈ siteLabels r R ↔ ‖labelPosition r k‖ ≤ 2*R := by
  classical
  rw [siteLabels,Finset.mem_filter]
  refine and_iff_right_of_imp ?_
  intro h
  have hk : ‖labelPosition 1 k‖ ≤ 2*R/r := by
    rw [labelPosition_norm zero_le_one,one_mul,le_div_iff₀ hr,mul_comm]
    rwa [labelPosition_norm hr.le] at h
  obtain ⟨g,hg⟩ := starting_label_exists hk (labelCube_center zero_le_one k)
  exact Finset.mem_image.mpr ⟨g,Finset.mem_univ _,hg⟩

theorem siteLabel_inside (hr : 0 < r) (hr' : r ≤ R) (hx : ‖x‖ ≤ R) :
    siteLabel r x ∈ siteLabels r R := by
  rw [siteLabels_spec hr]
  have h := dist_triangle 0 x (labelPosition r (siteLabel r x))
  rw [dist_zero_left,dist_zero_left] at h
  linarith only [siteLabel_dist hr x,h,hx,hr']

theorem siteLabels_card (r R : ℝ) :
    ((siteLabels r R).card:ℝ) ≤ (2*(⌈2*R/r⌉₊:ℝ)+3)^2 := by
  classical
  rw [← startingGrid_card,siteLabels]
  exact_mod_cast ((Finset.card_filter_le _ _).trans Finset.card_image_le).trans_eq
    (Finset.card_univ (α:=StartingGrid (2*R/r)))

end FPP3
