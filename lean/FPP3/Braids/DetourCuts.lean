module

public import FPP3.Braids.MarkMove
public import FPP3.Braids.VisitPoints
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational cuts at an exit and the next return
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


theorem outer_cut (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hH : 0 < H) (ha : ‖w a‖ ≤ H) (h : ¬TracksIn a b (3*H) w) :
    ∃ d ∈ Ioo a b, 5*H/2 ≤ ‖w d‖ ∧ TracksIn a d (3*H) w := by
  let E := (closedBall (0:BraidSpace) (3*H))ᶜ
  have hs : (visits E w a b).Nonempty := by
    by_contra hn
    refine h fun i hi => ?_
    have he : w i ∈ closedBall 0 (3*H) := not_not.mp fun h' => hn ⟨i,hi,h'⟩
    simpa only [mem_closedBall,dist_zero_right] using he
  have hu : ∀ x ∈ E, closedBall x (H/2) ⊆ (ball 0 (5*H/2))ᶜ := by
    intro x hx y hy
    simp only [E,mem_compl_iff,mem_closedBall,mem_ball,not_le,not_lt] at hx hy ⊢
    linarith only [hx,hy,dist_triangle x y 0,dist_comm x y]
  obtain ⟨d,e,hd,hde,he,hu',_,hl,_⟩ := enclosing_cuts hX hab hw hs (half_pos hH) hu
  rw [mem_compl_iff,mem_ball,dist_zero_right,not_lt] at hu'
  have had : a < d := hd.lt_of_ne (by
    rintro rfl
    linarith only [hH,hu',ha])
  refine ⟨d,⟨had,hde.trans_le he⟩,hu',?_⟩
  intro i hi
  have hh : w i ∈ closedBall 0 (3*H) := not_not.mp ((hl i hi).resolve_left had.ne)
  simpa only [mem_closedBall,dist_zero_right] using hh

theorem return_cut (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hH : 0 < H) (ha : 5*H/2 ≤ ‖w a‖) (hb : ‖w b‖ ≤ H/2) :
    ∃ d ∈ Ioo a b, ‖w d‖ ≤ H ∧ ∀ i ∈ Icc a d, w i ∈ (ball 0 (H/4))ᶜ := by
  let E := ball (0:BraidSpace) (3*H/4)
  have hs : (visits E w a b).Nonempty := by
    refine ⟨b,right_mem_Icc.mpr hab.le,?_⟩
    simp only [E,mem_ball,dist_zero_right]
    linarith only [hb,hH]
  have hu : ∀ x ∈ E, closedBall x (H/4) ⊆ closedBall 0 H := by
    intro x hx y hy
    simp only [E,mem_closedBall,mem_ball] at hx hy ⊢
    linarith only [hx,hy,dist_triangle y x 0]
  obtain ⟨d,e,hd,hde,he,hu',_,hl,_⟩ := enclosing_cuts hX hab hw hs (by positivity) hu
  rw [mem_closedBall,dist_zero_right] at hu'
  have had : a < d := hd.lt_of_ne (by
    rintro rfl
    linarith only [hH,hu',ha])
  refine ⟨d,⟨had,hde.trans_le he⟩,hu',?_⟩
  intro i hi
  exact compl_subset_compl.mpr (ball_subset_ball (by linarith only [hH] : H/4 ≤ 3*H/4))
    ((hl i hi).resolve_left had.ne)

end FPP3
