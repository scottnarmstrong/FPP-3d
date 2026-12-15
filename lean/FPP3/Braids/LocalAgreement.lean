module

public import FPP3.Braids.DetourLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transport of agreement on all paths outside the lowered ball
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}


theorem worldTrack_action_iff (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace) (hab : a ≤ b) :
    ActionLe (localField ν hr t z X) w (Icc a b) a b C ↔
      ActionLe X (worldTrack (localWidth ν r) r t z w)
        (Icc (worldTime r t a) (worldTime r t b)) (worldTime r t a) (worldTime r t b)
          (C * localGauge ν r) := by
  simpa only [localTrack_world hr hW] using
    (localTrack_action_iff (X:=X) (w:=worldTrack (localWidth ν r) r t z w) (C:=C)
      hr hW hQ t z hab)

theorem SameSpatialActions.mono (h : SameSpatialActions E X Y) (he : E' ⊆ E) :
    SameSpatialActions E' X Y :=
  fun a b hab B H w hw => h a b hab B H w ⟨hw.1,fun i hi => he (hw.2.1 i hi),hw.2.2⟩

theorem SameSpatialActions.localize (h : SameSpatialActions E X Y)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r) (t : ℚ)
    (he : worldPoint (localWidth ν r) z '' E' ⊆ E) :
    SameSpatialActions E' (localField ν hr t z X) (localField ν hr t z Y) := by
  intro a b hab B H w hw C
  rw [worldTrack_action_iff hr hW hQ t z hab.le,worldTrack_action_iff hr hW hQ t z hab.le]
  have hw' := worldTrack_window hr hW t z
    (show {w} ⊆ pathWindow (Icc a b) E' B H from singleton_subset_iff.mpr hw)
  exact (h.mono he) _ _ (worldTime_strict hr t hab) _ _ _
    (hw' (mem_image_of_mem _ (mem_singleton w))) _

theorem SameSpatialActions.ball (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (t : ℚ)
    (h : SameSpatialActions (Metric.ball z (R*localWidth ν r))ᶜ X Y) :
    SameSpatialActions (Metric.ball 0 R)ᶜ (localField ν hr t z X) (localField ν hr t z Y) := by
  refine h.localize hr hW hQ t ?_
  rintro _ ⟨x,hx,rfl⟩
  rw [mem_compl_iff,mem_ball,dist_zero_right,not_lt] at hx
  rw [mem_compl_iff,mem_ball,not_lt,worldPoint_distance hW]
  exact mul_le_mul_of_nonneg_right hx hW.le

end FPP3
