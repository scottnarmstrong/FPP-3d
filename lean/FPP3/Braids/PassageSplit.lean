module

public import FPP3.Braids.LevelSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Optimal splitting across every intermediate continuous level
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {m : ℕ} {ρ : Pt m → ℝ} {D : Pt m → ℝ} {p q : Pt m}

theorem passage_level_split (hρ : Measurable ρ) (ha : 0 < a)
    (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hD : Continuous D) (hs : s ∈ Icc (D p) (D q)) :
    ∃ z, D z = s ∧ passageTime ρ p q = passageTime ρ p z + passageTime ρ z q := by
  let S := {z | D z = s} ∩ closedBall p ((passageTime ρ p q + 1)/a)
  let F : Pt m → ℝ := fun z => passageTime ρ p z + passageTime ρ z q
  have hb' (z : Pt m) := (hb z).2
  have hS : IsCompact S := (isCompact_closedBall _ _).inter_left
    (isClosed_eq hD continuous_const)
  have hc := continuous_passageTime hρ hb'
  have hF : Continuous F :=
    (hc.comp (continuous_const.prodMk continuous_id)).add
      (hc.comp (continuous_id.prodMk continuous_const))
  obtain ⟨z,hz,_⟩ := compact_level_split hρ ha hb hD hs zero_lt_one le_rfl
  obtain ⟨y,hy,hmin⟩ := hS.exists_isMinOn ⟨z,hz⟩ hF.continuousOn
  refine ⟨y,hy.1,le_antisymm (passageTime_triangle hρ hb' p y q) ?_⟩
  apply le_of_forall_pos_le_add
  intro ε hε
  obtain ⟨w,hw,hh⟩ := compact_level_split hρ ha hb hD hs
    (lt_min hε zero_lt_one) (min_le_right _ _)
  exact (hmin hw).trans (hh.trans (add_le_add le_rfl (min_le_left _ _)))

end FPP3
