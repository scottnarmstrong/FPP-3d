module

public import FPP3.Braids.MarkGeodesics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two cylinder agreements used in the mark construction
-/

@[expose] public section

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
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}


def innerStart (r : ℚ) (y : MarkCenter) := worldTime r (centerTime r y) (-5)
def innerStop (r : ℚ) (y : MarkCenter) := worldTime r (centerTime r y) (-4)

theorem inner_order (hr : 0 < r) (y : MarkCenter) : innerStart r y < innerStop r y :=
  worldTime_strict hr _ (by norm_num : (-5:ℚ) < -4)

theorem innerStart_eq (r : ℚ) (y : MarkCenter) :
    innerStart r y = centerTime r y-5*r := by
  unfold innerStart worldTime
  ring

theorem innerStop_eq (r : ℚ) (y : MarkCenter) :
    innerStop r y = centerTime r y-4*r := by
  unfold innerStop worldTime
  ring

theorem mark_order (hr : 0 < r) (hy : centerValid r y₀) :
    markStart r y₀ < markStop r y₀ := by
  obtain ⟨hl,hu⟩ := mark_crossing_interval hr hy
  exact hl.trans_lt ((inner_order hr y₀).trans_le hu)

theorem MarkMove.outer (h : MarkMove ν hr H ε ζ y₀ X Y Z₀)
    (hx : RegularField X) (hW : 0 < localWidth ν r) (hH : 0 < H)
    (hy : centerValid r y₀) :
    CylinderAgreement X Y (markStart r y₀) (markStop r y₀) (centerPosition (localWidth ν r) y₀)
      (2*H^3*localWidth ν r) := by
  refine ⟨mark_order hr hy,by positivity,hx,h.1.1,h.2.2.1,?_⟩
  rw [show 2*H^3*localWidth ν r/2=H^3*localWidth ν r by ring]
  exact h.2.2.2.1

theorem MarkMove.inner (h : MarkMove ν hr H ε ζ y₀ X Y Z₀)
    (hW : 0 < localWidth ν r) (hH : 0 < H) :
    CylinderAgreement Y Z₀ (innerStart r y₀) (innerStop r y₀) (centerPosition (localWidth ν r) y₀)
      (H/2*localWidth ν r) := by
  refine ⟨inner_order hr _,by positivity,h.1.1,h.2.1.1,?_,?_⟩
  · rw [innerStart_eq,innerStop_eq]
    push_cast
    exact h.2.2.2.2.1.2.2.1
  rw [show H/2*localWidth ν r/2=H/4*localWidth ν r by ring]
  exact h.2.2.2.2.1.2.2.2

theorem MarkErrorControl.inner (h : MarkErrorControl ν r L₀ H y₀ X)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (hH : 2 ≤ H) (hy : centerValid r y₀) :
    CylinderError X (innerStart r y₀) (innerStop r y₀) (centerPosition (localWidth ν r) y₀)
      (H/2*localWidth ν r) (markError L₀ H*localGauge ν r) := by
  obtain ⟨hl,hu⟩ := mark_crossing_interval hr hy
  exact CylinderError.mono h hl hu
    (mul_le_mul_of_nonneg_right (by linarith only [hH,cube_gap hH]) hW.le) le_rfl

end FPP3
