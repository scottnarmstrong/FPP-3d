module

public import FPP3.Braids.ArcSupremum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coordinates in the window twice as long as a tested subarc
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


def ArcWindow (r a b s : ℚ) (B : ℝ) : Prop :=
  1 ≤ B ∧ -(1/r) ≤ a ∧ b ≤ 1/r ∧ |(s:ℝ)| ≤ B

theorem ArcWindow.radius (h : ArcWindow r a b s B) (hb : B ≤ U)
    (hu : arcDuration s t ≤ 2*U) : |(t:ℝ)| ≤ 3*U := by
  have hh : |(t:ℝ)| ≤ arcDuration s t + |(s:ℝ)| :=
    by simpa only [arcDuration,sub_add_cancel] using abs_add_le ((t:ℝ)-s) (s:ℝ)
  linarith only [hh,hu,h.2.2.2,hb]

theorem ArcWindow.horizon (h : ArcWindow r a b s B) (hb : B ≤ U)
    (hd : a ≤ u₁) (he : v₁ ≤ b) (hu : arcDuration s u₁ ≤ 2*U)
    (hv : arcDuration s v₁ ≤ 2*U) :
    LocalHorizon r u₁ v₁ (3*U) :=
  ⟨by linarith only [h.1,hb],h.2.1.trans hd,he.trans h.2.2.1,
    (abs_le.mp (h.radius hb hu)).1,(abs_le.mp (h.radius hb hv)).2⟩

def ArcTrial (w : RationalTrajectory) (a b s : ℚ) (H B M : ℝ) : Prop :=
  1 ≤ H ∧ 1 ≤ B ∧ 1 ≤ M ∧ ‖w s‖ ≤ H ∧
    ∀ t ∈ Icc a b, dist (w s) (w t) ≤ M * arcScale H B s t

theorem ArcTrial.double (h : ArcTrial w a b s H B M) (hb : B ≤ U)
    (ht : t ∈ Icc a b) (hu : arcDuration s t ≤ 2*U) :
    dist (w s) (w t) ≤ pathDoubling * M * pathScale H U := by
  have hh := pathScale_window h.1 h.2.1 hu hb
  exact (h.2.2.2.2 t ht).trans ((mul_le_mul_of_nonneg_left hh
    (zero_le_one.trans h.2.2.1)).trans_eq (by ring))

theorem ArcTrial.distance (h : ArcTrial w a b s H B M) (hb : B ≤ U)
    (ht : t ∈ Icc a b) (hu : arcDuration s t ≤ 2*U) :
    dist (w s) (w t) ≤ 2 * M * pathScale H U := by
  have hp := zero_le_one.trans (h.2.1.trans hb)
  exact (h.double hb ht hu).trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right pathDoubling_lt.le (zero_le_one.trans h.2.2.1))
    (zero_le_one.trans (pathScale_one h.1 hp)))

theorem ArcTrial.norm (h : ArcTrial w a b s H B M) (hb : B ≤ U)
    (ht : t ∈ Icc a b) (hu : arcDuration s t ≤ 2*U) :
    ‖w t‖ ≤ 3 * M * pathScale H U := by
  have hp := zero_le_one.trans (h.2.1.trans hb)
  have he := (h.2.2.2.1.trans (pathScale_base H hp)).trans
    (le_mul_of_one_le_left (zero_le_one.trans (pathScale_one h.1 hp)) h.2.2.1)
  have hh := dist_triangle (w t) (w s) 0
  rw [dist_zero_right,dist_zero_right,dist_comm (w t)] at hh
  linarith only [hh,h.distance hb ht hu,he]

end FPP3
