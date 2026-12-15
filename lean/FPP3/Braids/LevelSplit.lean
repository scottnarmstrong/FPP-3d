module

public import FPP3.Prism.SplitCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximate splitting in a compact part of a level set
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {m : ℕ} {ρ : Pt m → ℝ} {D : Pt m → ℝ} {p q : Pt m}

theorem compact_level_split (hρ : Measurable ρ) (ha : 0 < a)
    (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hD : Continuous D) (hs : s ∈ Icc (D p) (D q))
    (hε : 0 < ε) (hε' : ε ≤ 1) :
    ∃ z ∈ {z | D z = s} ∩ closedBall p ((passageTime ρ p q + 1)/a),
      passageTime ρ p z + passageTime ρ z q ≤ passageTime ρ p q + ε := by
  have hb' (z : Pt m) := (hb z).2
  obtain ⟨γ,h₀,h₁,hγ⟩ := exists_near_path hb' p q hε
  obtain ⟨v,hv,hv'⟩ := intermediate_value_Icc zero_le_one
    (hD.comp_continuousOn γ.continuousOn)
    (show s ∈ Icc (D (γ.toFun 0)) (D (γ.toFun 1)) by rwa [h₀,h₁])
  have hh := nearCurve_split hρ hb' hε.le h₀ h₁
    ((pathCost_near_iff hb' hε.le γ h₀ h₁).mpr hγ) hv
  refine ⟨γ.toFun v,⟨hv',?_⟩,hh⟩
  have hL := (Infra.TimeConstant.passage_bounds ha.le hb p (γ.toFun v)).1
  have hR := (Infra.TimeConstant.passage_bounds ha.le hb (γ.toFun v) q).1
  rw [Infra.TimeConstant.passage_eq_surface] at hL hR
  have hq := (mul_nonneg ha.le dist_nonneg).trans hR
  rw [mem_closedBall,dist_comm,le_div_iff₀ ha]
  linarith only [hh,hL,hq,hε']

end FPP3
