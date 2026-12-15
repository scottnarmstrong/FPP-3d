module

public import FPP3.Braids.CompactMinima
public import FPP3.Braids.ShortComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving the two endpoints by replacing two short increments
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

def ShortCorrection (X : RationalField) (a b : ℚ) (H δ ε : ℝ) : Prop :=
  ∀ d e : ℚ, a ≤ d → d < e → e ≤ b → (e:ℝ)-(d:ℝ) ≤ δ →
    ∀ x y, ‖x‖ ≤ H → ‖y‖ ≤ H → |rationalError X d e x y| ≤ ε

theorem actionLe_three (hd : d < i₁) (hi : i₁ < i₂) (he : i₂ < e)
    (hw : ActionLe X w (Icc d e) d e D) :
    rationalCost X d i₁ (w d) (w i₁) + rationalCost X i₁ i₂ (w i₁) (w i₂) +
      rationalCost X i₂ e (w i₂) (w e) ≤ D := by
  have hh := (hd.trans (hi.trans he)).le
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hh).mp hw
  have h₁ : i₁ ∈ Icc d e := ⟨hd.le,(hi.trans he).le⟩
  have h₂ : i₂ ∈ Icc d e := ⟨(hd.trans hi).le,he.le⟩
  have hl := budget_link hp' (left_mem_Icc.mpr hh) h₁ hd.le
  have hm := budget_link hp' h₁ h₂ hi.le
  have hr := budget_link hp' h₂ (right_mem_Icc.mpr hh) he.le
  rw [linkCost_strict _ _ hd] at hl
  rw [linkCost_strict _ _ hi] at hm
  rw [linkCost_strict _ _ he] at hr
  rw [rationalCost_apply _ hd,rationalCost_apply _ hi,rationalCost_apply _ he]
  linarith only [hl,hm,hr,hp]

theorem rational_gap_pos (hr : 0 < r) (ht : r ≤ (e:ℝ)-(d:ℝ)) : d < e := by
  exact_mod_cast sub_pos.mp (hr.trans_le ht)


theorem rational_cost_perturbation (hc : RationalComposes X)
    (hC : CompactMinima X a b α B H) (hB : B ≤ H)
    (hS : ShortCorrection X a b H δ ε) (hr : 0 < r)
    (hd : a ≤ d) (hde : d < e) (he : e ≤ b)
    (ht : α ≤ (e:ℝ)-d) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B)
    (hd' : a ≤ d') (he' : e' ≤ b) (hp : ‖p‖ ≤ B) (hq : ‖q‖ ≤ B)
    (hi : i₁ < i₂)
    (h₁ : (i₁:ℝ)-d ∈ Icc r δ) (h₂ : (e:ℝ)-i₂ ∈ Icc r δ)
    (h₁' : (i₁:ℝ)-d' ∈ Icc r δ) (h₂' : (e':ℝ)-i₂ ∈ Icc r δ)
    (h₃ : |(d:ℝ)-d'| ≤ η) (h₄ : |(e:ℝ)-e'| ≤ η)
    (hxp : dist x p ≤ η) (hyq : dist y q ≤ η) :
    rationalCost X d' e' p q - rationalCost X d e x y ≤
      2*(kineticSlope H r * η + 2*ε) := by
  obtain ⟨w,hw,hw',hwH,ha⟩ := hC d e hd hde he ht x y hx hy
  have hd₁ := rational_gap_pos hr h₁.1
  have he₂ := rational_gap_pos hr h₂.1
  have hd₁' := rational_gap_pos hr h₁'.1
  have he₂' := rational_gap_pos hr h₂'.1
  have h₁H := hwH i₁ ⟨hd₁.le,(hi.trans he₂).le⟩
  have h₂H := hwH i₂ ⟨(hd₁.trans hi).le,he₂.le⟩
  have hb₁ := (hi.trans he₂).le.trans he
  have ha₂ := hd.trans (hd₁.trans hi).le
  have hl := kinetic_variation hr h₁'.1 h₁.1 (hp.trans hB) (hx.trans hB) h₁H
    (by rwa [sub_sub_sub_cancel_left] : |((i₁:ℝ)-d')-((i₁:ℝ)-d)| ≤ η)
    (by rwa [dist_comm] : dist p x ≤ η)
  have hr' := kinetic_variation hr h₂'.1 h₂.1 (hq.trans hB) (hy.trans hB) h₂H
    (by rwa [sub_sub_sub_cancel_right,abs_sub_comm] : |((e':ℝ)-i₂)-((e:ℝ)-i₂)| ≤ η)
    (by rwa [dist_comm] : dist q y ≤ η)
  rw [kinetic_comm _ q _,kinetic_comm _ y _] at hr'
  have hu := increment_comparison
    (hS _ _ hd' hd₁' hb₁ h₁'.2 _ _ (hp.trans hB) h₁H)
    (hS _ _ hd hd₁ hb₁ h₁.2 _ _ (hx.trans hB) h₁H) hl
  have hv := increment_comparison
    (hS _ _ ha₂ he₂' he' h₂'.2 _ _ h₂H (hq.trans hB))
    (hS _ _ ha₂ he₂ he h₂.2 _ _ h₂H (hy.trans hB)) hr'
  have hm := actionLe_three hd₁ hi he₂ ha
  rw [hw,hw',← rationalCost_apply] at hm
  have hn := rationalCost_three hc hd₁' hi he₂' p q (w i₁) (w i₂)
  linarith only [hu,hv,hm,hn]

end FPP3
