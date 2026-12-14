module

public import FPP3.Prism.Normalized
public import IsotropicVariance.Paper.Proofs.Straight.Statement
public import IsotropicVariance.Paper.Proofs.SlabComparison.Cones
import Mathlib.Tactic.Linarith

/-!
# Direction of an interior chord

Compare the reversed chord with the reversed prefix and then compare the
forward prefix with the full chord. Both applications use the same event
controlling the normalized metric.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.SlabComparison
open Real

namespace FPP3

variable {m : ℕ}

theorem direction_sub_swap (x y : Pt m) :
    direction (x - y) = -direction (y - x) := by
  unfold direction
  rw [← smul_neg, neg_sub, norm_sub_rev]

theorem subarc_direction (X : Setting m) (ω : X.Ω)
    {A S R δ K n : ℝ} (hA : 0 ≤ A) (hS : 1 ≤ S) (hR : 0 < R)
    (hscale : S ^ 2 ≤ R) (hδ : 0 ≤ δ)
    (hNR : noReturnScale A * S ^ 2 < R)
    (hsmall : (6 * (3 * A + 1)) ^ 2 * S ^ 2 ≤ δ ^ 4 * R)
    (hball : ∀ u ∈ closedBall (0 : Pt m) n, ∀ v ∈ closedBall (0 : Pt m) n,
      ∀ γ : RectifiableCurve (Pt m), IsOneOptimal (X.ρ ω) univ u v γ →
        ∀ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∈ closedBall (0 : Pt m) K)
    (hmetric : ∀ x ∈ closedBall (0 : Pt m) K, ∀ y ∈ closedBall (0 : Pt m) K,
      |X.passTime ω x y - dist x y| ≤ A * (S * √(dist x y) + S ^ 2))
    {x y : Pt m} (hx : x ∈ closedBall (0 : Pt m) n) (hy : y ∈ closedBall (0 : Pt m) n)
    {γ : RectifiableCurve (Pt m)} (hγ : IsOneOptimal (X.ρ ω) univ x y γ)
    {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1)
    (hchord : R ≤ dist (γ.toFun s) (γ.toFun t))
    (hprefix : R ≤ dist x (γ.toFun t)) :
    ‖direction (γ.toFun t - γ.toFun s) - direction (y - x)‖ ≤ 16 * δ := by
  obtain ⟨η, τ, hη, hm, hτ, he⟩ := reverse_oneOptimal X ω hγ
  have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs, hst.trans ht⟩
  have ht' : t ∈ Icc (0 : ℝ) 1 := ⟨hs.trans hst, ht⟩
  have hrev : R ≤ dist (η.toFun (τ t)) (η.toFun (τ s)) := by
    rwa [he t ht', he s hs', dist_comm]
  have hr := curve_direction_close_of_radius X ω η hη hA hS hR hscale hδ hNR hsmall
    (fun a ha b hb => hmetric _ (hball y hy x hx η hη a ha) _ (hball y hy x hx η hη b hb))
    (hτ ht').1 (hm hst) (hτ hs').2 le_rfl hrev
  rw [he t ht', he s hs', hη.2.1, direction_sub_swap (γ.toFun s), direction_sub_swap x,
    neg_sub_neg, norm_sub_rev] at hr
  have hf := curve_direction_close_of_radius X ω γ hγ hA hS hR hscale hδ hNR hsmall
    (fun a ha b hb => hmetric _ (hball x hx y hy γ hγ a ha) _ (hball x hx y hy γ hγ b hb))
    le_rfl ht'.1 ht'.2 le_rfl (by rw [hγ.1]; exact hprefix)
  rw [hγ.1, hγ.2.1] at hf
  exact (norm_sub_le_norm_sub_add_norm_sub _ (direction (γ.toFun t - x)) _).trans
    ((add_le_add hr hf).trans_eq (by ring))

theorem direction_axis {n : ℝ} (hn : 0 < n) :
    direction (n • (e₁ : Pt m) - 0) = e₁ := by
  rw [sub_zero, direction, norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_pos hn, mul_one,
    smul_smul, inv_mul_cancel₀ hn.ne', one_smul]

end FPP3
