module

public import FPP3.Braids.BoxOutcome
public import FPP3.Braids.DetourCuts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Locating a rational excursion outside the support of a box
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}


theorem ball_exit_cut (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hH : 0 < H) (ha : dist (w a) z ≤ H)
    (h : ¬∀ i ∈ Icc a b, dist (w i) z ≤ 3*H) :
    ∃ d ∈ Ioo a b, 5*H/2 ≤ dist (w d) z ∧ dist (w d) z ≤ 3*H := by
  let E := (closedBall z (3*H))ᶜ
  have hs : (visits E w a b).Nonempty := by
    by_contra hn
    refine h fun i hi => ?_
    have he : w i ∈ closedBall z (3*H) := not_not.mp fun h' => hn ⟨i,hi,h'⟩
    exact mem_closedBall.mp he
  have hu : ∀ x ∈ E, closedBall x (H/2) ⊆ (ball z (5*H/2))ᶜ := by
    intro x hx y hy
    simp only [E,mem_compl_iff,mem_closedBall,mem_ball,not_le,not_lt] at hx hy ⊢
    linarith only [hx,hy,dist_triangle x y z,dist_comm x y]
  obtain ⟨d,e,hd,hde,he,hu',_,hl,_⟩ := enclosing_cuts hX hab hw hs (half_pos hH) hu
  rw [mem_compl_iff,mem_ball,not_lt] at hu'
  have had : a < d := hd.lt_of_ne (by
    rintro rfl
    linarith only [hH,hu',ha])
  have hh : w d ∈ closedBall z (3*H) :=
    not_not.mp ((hl d (right_mem_Icc.mpr had.le)).resolve_left had.ne)
  exact ⟨d,⟨had,hde.trans_le he⟩,hu',mem_closedBall.mp hh⟩

theorem ball_excursion (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D) (hH : 0 < H)
    (ha : dist (w a) z ≤ H/2) (hb : dist (w b) z ≤ H/2)
    (h : ¬∀ i ∈ Icc a b, dist (w i) z ≤ 3*H) :
    ∃ s d e, a ≤ s ∧ s < d ∧ d < e ∧ e ≤ b ∧
      dist (w s) z ≤ H ∧ dist (w e) z ≤ H ∧
      5*H/2 ≤ dist (w d) z ∧ dist (w d) z ≤ 3*H ∧
      ∀ i ∈ Icc s e, w i ∈ (ball z (H/4))ᶜ := by
  obtain ⟨d,⟨hd,hb'⟩,hl,hr⟩ :=
    ball_exit_cut hX hab hw hH (ha.trans (half_le_self hH.le)) h
  obtain ⟨D₁,D₂,h₁,h₂,_⟩ := actionLe_split hd.le hb'.le hw
  let E := ball z (3*H/4)
  have he : ∀ x ∈ E, closedBall x (H/4) ⊆ closedBall z H := by
    intro x hx y hy
    simp only [E,mem_closedBall,mem_ball] at hx hy ⊢
    linarith only [hx,hy,dist_triangle y x z]
  have hs₁ : (visits E w a d).Nonempty :=
    ⟨a,left_mem_Icc.mpr hd.le,mem_ball.mpr (by linarith only [ha,hH])⟩
  have hs₂ : (visits E w d b).Nonempty :=
    ⟨b,right_mem_Icc.mpr hb'.le,mem_ball.mpr (by linarith only [hb,hH])⟩
  obtain ⟨l,s,hal,hls,hsd,_,hs,_,hf⟩ := enclosing_cuts hX hd h₁ hs₁ (by positivity) he
  obtain ⟨e,j,hde,hej,hjb,hu,_,hg,_⟩ := enclosing_cuts hX hb' h₂ hs₂ (by positivity) he
  rw [mem_closedBall] at hs hu
  have hs' : s < d := hsd.lt_of_ne (by rintro rfl; linarith only [hH,hl,hs])
  have hd' : d < e := hde.lt_of_ne (by rintro rfl; linarith only [hH,hl,hu])
  refine ⟨s,d,e,hal.trans hls.le,hs',hd',hej.le.trans hjb,hs,hu,hl,hr,?_⟩
  intro i hi
  apply compl_subset_compl.mpr (ball_subset_ball (by linarith only [hH] : H/4 ≤ 3*H/4))
  rcases le_total i d with ht|ht
  · exact (hf i ⟨hi.1,ht⟩).resolve_left hs'.ne
  exact (hg i ⟨ht,hi.2⟩).resolve_left hd'.ne

end FPP3
