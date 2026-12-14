module

public import FPP3.Prism.GradientUpper
import Mathlib.Tactic.Linarith

/-!
# The actual prefix to the first visit

An unrestricted near minimizer has a uniform local arclength bound.
Its prefix is itself a near minimizer and satisfies the arrival cone
at a regular crossing.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem firstDepth_range (γ : RectifiableCurve (Pt 2)) (t : ℝ) :
    firstDepth Pt.lon γ t ∈ Icc (0 : ℝ) 1 := by
  let S := {u ∈ Icc (0 : ℝ) 1 | Pt.lon (γ.toFun u) = t}
  change sInf S ∈ Icc (0 : ℝ) 1
  rcases S.eq_empty_or_nonempty with h | h
  · rw [h, Real.sInf_empty]
    exact ⟨le_rfl, zero_le_one⟩
  have hh : ∀ u ∈ S, 0 ≤ u := fun _ h => h.1.1
  exact ⟨le_csInf h hh, (csInf_le ⟨0,hh⟩ h.choose_spec).trans h.choose_spec.1.2⟩

noncomputable def prefixPath (γ : RectifiableCurve (Pt 2)) (t : ℝ) : RectifiableCurve (Pt 2) :=
  γ.subcurve 0 (firstDepth Pt.lon γ t) le_rfl (firstDepth_range γ t).1 (firstDepth_range γ t).2

theorem prefixPath_start (γ : RectifiableCurve (Pt 2)) (t : ℝ) :
    (prefixPath γ t).toFun 0 = γ.toFun 0 :=
  γ.subcurve_start _ _ _

theorem prefixPath_end (γ : RectifiableCurve (Pt 2)) (t : ℝ) :
    (prefixPath γ t).toFun 1 = crossingPoint Pt.lon γ t :=
  γ.subcurve_end _ _ _

variable {γ : RectifiableCurve (Pt 2)} {ρ : Pt 2 → ℝ} {a b ε t W c α R : ℝ}

theorem prefixPath_near (hρ : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (hγ : NearCurve ρ ε γ) (t : ℝ) : NearCurve ρ ε (prefixPath γ t) :=
  nearCurve_subarc hρ hb hγ _ _ _

theorem prefixPath_cone (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (ht : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1))) :
    ConeArc t W (coneSlope c) (prefixPath γ t) 0 :=
  first_visit_arc hal hc hW ht le_rfl (firstDepth_range γ t).1 (by norm_num)

theorem nearCurve_occupied_ball (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ) (x : Pt 2) (hR : 0 ≤ R) :
    occupiedLength γ (closedBall x R) ≤ (2 * b * R + ε) / a := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  refine occupiedLength_bound isClosed_closedBall (by positivity) ?_
  intro l r hl hlr hr h₁ h₂
  have hd : dist (γ.toFun l) (γ.toFun r) ≤ R + R :=
    (dist_triangle_right _ _ x).trans (add_le_add (mem_closedBall.mp h₁) (mem_closedBall.mp h₂))
  rw [le_div_iff₀' ha]
  linarith only [nearCurve_chord hρ ha.le hb hε hγ hl hlr hr,
    mul_le_mul_of_nonneg_left hd hb'.le]

end FPP3
