module

public import FPP3.Braids.MarkPosition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The final position is controlled by a near minimizer before lowering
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
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


theorem inner_subset (hr : 0 < r) (hy : centerValid r y₀) :
    Icc (innerStart r y₀) (innerStop r y₀) ⊆ Icc (markStart r y₀) (markStop r y₀) :=
  Icc_subset_Icc (mark_crossing_interval hr hy).1 (mark_crossing_interval hr hy).2

theorem innerStart_nonneg (hr : 0 < r) (hy : centerValid r y₀) :
    0 ≤ innerStart r y₀ :=
  (le_max_left _ _).trans (mark_crossing_interval hr hy).1

theorem CaughtSegment.position
    (hw : CaughtSegment Y Z₀ (innerStart r y₀) (innerStop r y₀)
      (centerPosition (localWidth ν r) y₀) (H/2*localWidth ν r) J ℓ p₀
      (2*M*localGauge ν r) w)
    (hx : TypicalField Y) (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hc : LocalCorrection (localField ν hr t z Y) r L₀)
    (hL : 0 ≤ L₀) (hH : 2 ≤ H) (hM : H ≤ M)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (he : y₀ = markCenter r (localWidth ν r) t z) (hy : centerValid r y₀) :
    dist (w (innerStop r y₀)) (centerPosition (localWidth ν r) y₀) ≤
      markReach L₀ (2*M) M * localWidth ν r := by
  obtain ⟨l,m,D,hh,_,w',hu,hm,hb⟩ := hw
  have hW := localWidth_pos hν (by exact_mod_cast hr) hr'
  have hm' : m ∈ Icc (innerStart r y₀) (innerStop r y₀) :=
    ⟨hh.1.trans hh.2.1.le,hh.2.2.1⟩
  have hl := inner_subset hr hy hm'
  have hr₀ := inner_subset hr hy (right_mem_Icc.mpr (inner_order hr y₀).le)
  have he' : dist (centerPosition (localWidth ν r) y₀) z ≤ localWidth ν r := by
    rw [he,dist_comm]
    exact markCenter_position hW r t z
  have hM' : 1 ≤ M := by linarith only [hH,hM]
  rw [← hb]
  refine hu.in_mark hx hℓ hν hr hr' ht hc hL (by linarith only [hM'] : 0 ≤ 2*M)
    le_rfl hv hM' he hl hr₀ ?_
  rw [hm]
  refine (dist_triangle _ _ _).trans ((add_le_add hh.2.2.2.2.1 he').trans ?_)
  linarith only [mul_le_mul_of_nonneg_right
    (show H/2+1 ≤ M by linarith only [hM,hH]) hW.le]

end FPP3
