module

public import FPP3.Braids.DirectedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common rational cut for two nearby price queries
-/

public section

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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


theorem profile_cut_toward (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hu : 0 < u)
    (he : arcDuration s t ≤ u) (σ : Bool) :
    (arcDuration s (profileBoundary σ a b) ≤ 3*u ∧
      arcDuration t (profileBoundary σ a b) ≤ 3*u) ∨
    ∃ m ∈ Icc a b, Towards σ s m ∧ Towards σ t m ∧
      arcDuration s m ∈ Icc u (3*u) ∧ arcDuration t m ∈ Icc u (3*u) := by
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn (show u < 2*u by linarith only [hu])
  have hp : (0:ℚ) < q := by exact_mod_cast hu.trans hq
  have hd := abs_le.mp he
  cases σ
  · let m := max s t + q
    have hm : s < m := lt_add_of_le_of_pos (le_max_left _ _) hp
    have hm' : t < m := lt_add_of_le_of_pos (le_max_right _ _) hp
    have hh : (m:ℝ) = max (s:ℝ) (t:ℝ) + q := by simp [m]
    have hc : (m:ℝ) - s ≤ 3*u ∧ (m:ℝ) - t ≤ 3*u := by
      rw [hh]
      rcases max_choice (s:ℝ) t with h | h <;> rw [h] <;> constructor <;>
        linarith only [hu,hq',hd.1,hd.2]
    rcases le_or_gt m b with hb | hb
    · refine Or.inr ⟨m,⟨hs.1.trans hm.le,hb⟩,hm,hm',?_,?_⟩
      · rw [arcDuration_ordered hm.le]
        exact ⟨by linarith only [hh,hq,le_max_left (s:ℝ) (t:ℝ)],hc.1⟩
      rw [arcDuration_ordered hm'.le]
      exact ⟨by linarith only [hh,hq,le_max_right (s:ℝ) (t:ℝ)],hc.2⟩
    have hb' : (b:ℝ) < m := by exact_mod_cast hb
    left
    rw [show profileBoundary false a b = b from rfl,arcDuration_ordered hs.2,
      arcDuration_ordered ht.2]
    exact ⟨by linarith only [hc.1,hb'],by linarith only [hc.2,hb']⟩
  let m := min s t - q
  have hm : m < s := (sub_lt_self _ hp).trans_le (min_le_left _ _)
  have hm' : m < t := (sub_lt_self _ hp).trans_le (min_le_right _ _)
  have hh : (m:ℝ) = min (s:ℝ) (t:ℝ) - q := by simp [m]
  have hc : (s:ℝ) - m ≤ 3*u ∧ (t:ℝ) - m ≤ 3*u := by
    rw [hh]
    rcases min_choice (s:ℝ) t with h | h <;> rw [h] <;> constructor <;>
      linarith only [hu,hq',hd.1,hd.2]
  rcases le_or_gt a m with ha | ha
  · refine Or.inr ⟨m,⟨ha,hm.le.trans hs.2⟩,hm,hm',?_,?_⟩
    · rw [arcDuration_comm,arcDuration_ordered hm.le]
      exact ⟨by linarith only [hh,hq,min_le_left (s:ℝ) (t:ℝ)],hc.1⟩
    rw [arcDuration_comm,arcDuration_ordered hm'.le]
    exact ⟨by linarith only [hh,hq,min_le_right (s:ℝ) (t:ℝ)],hc.2⟩
  have ha' : (m:ℝ) < a := by exact_mod_cast ha
  left
  rw [show profileBoundary true a b = a from rfl,arcDuration_comm s,arcDuration_comm t,
    arcDuration_ordered hs.1,arcDuration_ordered ht.1]
  exact ⟨by linarith only [hc.1,ha'],by linarith only [hc.2,ha']⟩

end FPP3
