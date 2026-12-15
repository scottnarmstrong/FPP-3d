module

public import FPP3.Braids.MeshShellFrequency
public import FPP3.Braids.LocalUnits
public import FPP3.Braids.ActivePrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coarse centers associated to mesh sites
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}


abbrev MarkCenter := ℤ × BraidLabel

def centerTime (r : ℚ) (y : MarkCenter) := (y.1:ℚ)*r

noncomputable def centerPosition (W : ℝ) (y : MarkCenter) := labelPosition W y.2

noncomputable def markCenter (r : ℚ) (W : ℝ) (t : ℚ) (z : BraidSpace) : MarkCenter :=
  (⌊t/r⌋, siteLabel W z)

noncomputable def meshCenter (ν : ProbabilityMeasure RationalField) (r : ℚ)
    (o : MeshSite ν (1/5) n) :=
  markCenter r (localWidth ν r) (meshSiteTime o) (meshSitePoint o)

theorem markCenter_time (hr : 0 < r) (W : ℝ) (t : ℚ) (z : BraidSpace) :
    centerTime r (markCenter r W t z) ≤ t ∧ t < centerTime r (markCenter r W t z) + r := by
  change (⌊t/r⌋:ℚ)*r ≤ t ∧ t < (⌊t/r⌋:ℚ)*r + r
  have he := (div_lt_iff₀ hr).mp (Int.lt_floor_add_one (t/r))
  rw [add_mul,one_mul] at he
  exact ⟨(le_div_iff₀ hr).mp (Int.floor_le _),he⟩

theorem markCenter_position (hW : 0 < W) (r t : ℚ) (z : BraidSpace) :
    dist z (centerPosition W (markCenter r W t z)) ≤ W :=
  siteLabel_dist hW z

theorem markCenter_ready (hr : 0 < r) (ht : 13*r ≤ t) (ht' : t ≤ 1) (W : ℝ) (z : BraidSpace) :
    centerTime r (markCenter r W t z) ∈ Icc (12*r) 1 := by
  have hh := markCenter_time hr W t z
  exact ⟨by linarith only [hh.2,ht],hh.1.trans ht'⟩

theorem labelPosition_sub (W : ℝ) (i j : BraidLabel) :
    labelPosition W (i-j) = labelPosition W i - labelPosition W j := by
  ext l
  simp [labelPosition_apply,mul_sub]

theorem near_label_offset (hW : 0 < W) (hB : 0 ≤ B)
    (h : dist x (labelPosition W k₀) ≤ B*W) :
    k₀ - siteLabel W x ∈ siteLabels W ((B+1)*W) := by
  rw [siteLabels_spec hW,labelPosition_sub,← dist_eq_norm]
  have ht := dist_triangle (labelPosition W k₀) x (labelPosition W (siteLabel W x))
  rw [dist_comm (labelPosition W k₀) x] at ht
  linarith only [ht,h,siteLabel_dist hW x,hW,mul_nonneg hB hW.le]

end FPP3
