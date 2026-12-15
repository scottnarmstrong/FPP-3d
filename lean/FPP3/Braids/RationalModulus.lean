module

public import FPP3.Braids.CostPerturbation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform continuity of all rational costs away from the zero-duration diagonal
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
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}

theorem rational_moving_cuts (hr : 0 < r) (hr' : 4*r ≤ α) (hr'' : 3*r ≤ δ)
    (hη : η ≤ r/2) (ht : α ≤ (e:ℝ)-d) (hd : |(d:ℝ)-d'| ≤ η) (he : |(e:ℝ)-e'| ≤ η) :
    ∃ i₁ i₂ : ℚ, i₁ < i₂ ∧ (i₁:ℝ)-d ∈ Icc r δ ∧ (e:ℝ)-i₂ ∈ Icc r δ ∧
      (i₁:ℝ)-d' ∈ Icc r δ ∧ (e':ℝ)-i₂ ∈ Icc r δ := by
  obtain ⟨i₁,h₁,h₁'⟩ := exists_rat_btwn
    (by linarith only [hr] : (d:ℝ) + 3*r/2 < (d:ℝ) + 2*r)
  obtain ⟨i₂,h₂,h₂'⟩ := exists_rat_btwn
    (by linarith only [hr] : (e:ℝ) - 2*r < (e:ℝ) - 3*r/2)
  have hi : (i₁:ℝ) < i₂ := by linarith only [ht,hr',h₁',h₂]
  obtain ⟨hd₁,hd₂⟩ := abs_le.mp hd
  obtain ⟨he₁,he₂⟩ := abs_le.mp he
  refine ⟨i₁,i₂,by exact_mod_cast hi,?_,?_,?_,?_⟩
  · constructor <;> linarith only [h₁,h₁',hr,hr'']
  · constructor <;> linarith only [h₂,h₂',hr,hr'']
  · constructor <;> linarith only [h₁,h₁',hr,hr'',hd₁,hd₂,hη]
  · constructor <;> linarith only [h₂,h₂',hr,hr'',he₁,he₂,hη]

def RationalModulus (X : RationalField) (a b : ℚ) (α B η ε : ℝ) : Prop :=
  ∀ d e d' e' : ℚ, a ≤ d → e ≤ b → α ≤ (e:ℝ)-d →
    a ≤ d' → e' ≤ b → α ≤ (e':ℝ)-d' →
    ∀ x y p q, ‖x‖ ≤ B → ‖y‖ ≤ B → ‖p‖ ≤ B → ‖q‖ ≤ B →
    |(d:ℝ)-d'| ≤ η → |(e:ℝ)-e'| ≤ η → dist x p ≤ η → dist y q ≤ η →
    |rationalCost X d' e' p q - rationalCost X d e x y| ≤ ε

theorem rational_modulus_estimate (hc : RationalComposes X)
    (hC : CompactMinima X a b α B H) (hB : B ≤ H)
    (hS : ShortCorrection X a b H δ ε) (hr : 0 < r)
    (hα : 0 < α) (hr' : 4*r ≤ α) (hr'' : 3*r ≤ δ) (hη : η ≤ r/2) :
    RationalModulus X a b α B η (2*(kineticSlope H r * η + 2*ε)) := by
  intro d e d' e' hd he ht hd' he' ht' x y p q hx hy hp hq h₃ h₄ hxp hyq
  obtain ⟨i₁,i₂,hi,h₁,h₂,h₁',h₂'⟩ := rational_moving_cuts hr hr' hr'' hη ht h₃ h₄
  have hh := rational_cost_perturbation hc hC hB hS hr hd (rational_gap_pos hα ht) he ht
    hx hy hd' he' hp hq hi h₁ h₂ h₁' h₂' h₃ h₄ hxp hyq
  have hk := rational_cost_perturbation hc hC hB hS hr hd' (rational_gap_pos hα ht') he' ht'
    hp hq hd he hx hy hi h₁' h₂' h₁ h₂
    ((abs_sub_comm _ _).trans_le h₃) ((abs_sub_comm _ _).trans_le h₄)
    ((dist_comm _ _).trans_le hxp) ((dist_comm _ _).trans_le hyq)
  exact abs_le.mpr ⟨by linarith only [hk],hh⟩

theorem rational_modulus (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (hs : SmallCorrection X a b) (B : ℝ) (hα : 0 < α) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ RationalModulus X a b α B η ε := by
  obtain ⟨H,hB,hH,hC⟩ := compact_minima hX hc a b B hα
  obtain ⟨δ,hδ,hS⟩ := hs H (ε/8) (by positivity)
  let r := min (α/4) (δ/3)
  have hr : 0 < r := by unfold r; positivity
  have hr' : 4*r ≤ α := by linarith only [show r ≤ α/4 from min_le_left _ _]
  have hr'' : 3*r ≤ δ := by linarith only [show r ≤ δ/3 from min_le_right _ _]
  let K := kineticSlope H r
  have hK : 0 ≤ K := kineticSlope_nonneg hH hr
  let η := min (r/2) (ε/4/(K+1))
  have hη : 0 < η := by unfold η; positivity
  have he : K*η ≤ ε/4 := by
    have hh := (le_div_iff₀ (by positivity : 0 < K+1)).mp
      (show η ≤ ε/4/(K+1) from min_le_right _ _)
    linarith only [hh,hη]
  refine ⟨η,hη,?_⟩
  intro d e d' e' hd he' ht hd' he'' ht' x y p q hx hy hp hq h₃ h₄ hxp hyq
  have hh := rational_modulus_estimate hc hC hB (show ShortCorrection X a b H δ (ε/8) from hS)
    hr hα hr' hr'' (show η ≤ r/2 from min_le_left _ _)
    _ _ _ _ hd he' ht hd' he'' ht' _ _ _ _ hx hy hp hq h₃ h₄ hxp hyq
  exact hh.trans (by change 2*(K*η+2*(ε/8)) ≤ ε; linarith only [he])

end FPP3
