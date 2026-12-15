module

public import FPP3.Braids.ActionSplit
public import FPP3.Braids.ConfinedLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splicing paths and composing confined crossings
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}

noncomputable def pathSplice (u : ℚ) (w₁ w₂ : RationalTrajectory) : RationalTrajectory :=
  fun i => if i ≤ u then w₁ i else w₂ i

theorem pathSplice_left (u : ℚ) (w₁ w₂ : RationalTrajectory) (hi : d ≤ u) :
    pathSplice u w₁ w₂ d = w₁ d :=
  ite_eq_left hi

theorem pathSplice_right (he : w₁ u = w₂ u) (hi : u ≤ d) :
    pathSplice u w₁ w₂ d = w₂ d := by
  rcases hi.eq_or_lt with rfl | hi
  · exact (pathSplice_left _ _ _ le_rfl).trans he
  · exact ite_eq_right hi.not_ge

theorem actionLe_splice (hX : RationalComposes X) (ha : a ≤ u) (hb : u ≤ b)
    (he : w₁ u = w₂ u)
    (hl : ActionLe X w₁ (Icc a u) a u D₁) (hr : ActionLe X w₂ (Icc u b) u b D₂)
    (hD : D₁ + D₂ ≤ D) : ActionLe X (pathSplice u w₁ w₂) (Icc a b) a b D := by
  refine actionLe_join hX ha hb ?_ ?_ hD
  · exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr ha) (right_mem_Icc.mpr ha)
      hl (fun _ hi => (pathSplice_left u w₁ w₂ hi.2).symm)
  · exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr hb) (right_mem_Icc.mpr hb)
      hr (fun _ hi => (pathSplice_right he hi.1).symm)

theorem confinedCrossing_split (hX : GlobalEnvelope X) (ha : a ≤ u) (hb : u ≤ b)
    (h : X ∈ confinedCrossing E a b x y D) :
    ∃ z ∈ E, ∃ D₁ D₂ : ℝ, X ∈ confinedCrossing E a u x z D₁ ∧
      X ∈ confinedCrossing E u b z y D₂ ∧ D₁ + D₂ ≤ D := by
  obtain ⟨w,hl,hr,hw,hc⟩ := (confinedCrossing_iff hX (ha.trans hb)).mp h
  obtain ⟨D₁,D₂,h₁,h₂,hD⟩ := actionLe_split ha hb hc
  exact ⟨w u,hw _ ⟨ha,hb⟩,D₁,D₂,
    (confinedCrossing_iff hX ha).mpr ⟨w,hl,rfl,
      fun i hi => hw i (Icc_subset_Icc le_rfl hb hi),h₁⟩,
    (confinedCrossing_iff hX hb).mpr ⟨w,rfl,hr,
      fun i hi => hw i (Icc_subset_Icc ha le_rfl hi),h₂⟩,hD⟩

theorem confinedCrossing_join (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (ha : a ≤ u) (hb : u ≤ b)
    (hl : X ∈ confinedCrossing E a u x z D₁) (hr : X ∈ confinedCrossing E u b z y D₂)
    (hD : D₁ + D₂ ≤ D) : X ∈ confinedCrossing E a b x y D := by
  obtain ⟨w₁,h₁,h₁',hw₁,hc₁⟩ := (confinedCrossing_iff hX ha).mp hl
  obtain ⟨w₂,h₂,h₂',hw₂,hc₂⟩ := (confinedCrossing_iff hX hb).mp hr
  have he := h₁'.trans h₂.symm
  refine (confinedCrossing_iff hX (ha.trans hb)).mpr ⟨pathSplice u w₁ w₂,
    (pathSplice_left _ _ _ ha).trans h₁,(pathSplice_right he hb).trans h₂',?_,
    actionLe_splice hc ha hb he hc₁ hc₂ hD⟩
  intro i hi
  rcases le_total i u with h | h
  · rw [pathSplice_left _ _ _ h]
    exact hw₁ i ⟨hi.1,h⟩
  · rw [pathSplice_right he h]
    exact hw₂ i ⟨h,hi.2⟩

end FPP3
