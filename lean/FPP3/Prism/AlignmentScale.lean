module

public import FPP3.Prism.Aligned
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# From a metric estimate to a uniform direction scale
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.SlabComparison
open IsotropicVariance.Infra.TimeConstant Real

namespace FPP3

theorem alignment_cutoff {a b α : ℝ} (ha : 0 < a) (hb : 0 < b) (hα : 0 < α) (A : ℝ) :
    ∃ L δ : ℝ, 0 < L ∧ 0 < δ ∧ 16 * δ ≤ min α (1 / 2) ∧
      ∀ S : ℝ, 1 ≤ S → ∃ R : ℝ, 0 < R ∧ S ^ 2 ≤ R ∧
        noReturnScale A * S ^ 2 < R ∧ (6 * (3 * A + 1)) ^ 2 * S ^ 2 ≤ δ ^ 4 * R ∧
        2 * (b * R + 1) ≤ a * (L * S ^ 2) := by
  let δ := min α (1 / 2) / 16
  have hd : 0 < δ := by unfold δ; positivity
  let Q := max 1 (max (noReturnScale A + 1) ((6 * (3 * A + 1)) ^ 2 / δ ^ 4))
  have hQ : 1 ≤ Q := le_max_left _ _
  have hn : noReturnScale A < Q := lt_of_lt_of_le (lt_add_one _)
    ((le_max_left _ _).trans (le_max_right _ _))
  have hsmall : (6 * (3 * A + 1)) ^ 2 ≤ δ ^ 4 * Q :=
    (div_le_iff₀' (by positivity)).mp ((le_max_right _ _).trans (le_max_right _ _))
  let L := 2 * (b * Q + 1) / a
  have hL : 0 < L := by unfold L; positivity
  refine ⟨L, δ, hL, hd, by unfold δ; linarith, fun S hS => ?_⟩
  have hp := sq_pos_of_pos (zero_lt_one.trans_le hS)
  refine ⟨Q * S ^ 2, by positivity, le_mul_of_one_le_left hp.le hQ,
    mul_lt_mul_of_pos_right hn hp, ?_, ?_⟩
  · rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hsmall hp.le
  unfold L
  rw [← mul_assoc a, mul_div_cancel₀ _ ha.ne']
  nlinarith only [one_le_pow₀ hS (n := 2)]

variable {m : ℕ}

theorem aligned_of_metric (X : Setting m) {a b α A : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hab : ∀ ω z, a ≤ X.ρ ω z ∧ X.ρ ω z ≤ b)
    (hα : 0 < α) (hA : 0 ≤ A) :
    ∃ L : ℝ, 0 < L ∧ ∀ {K n S : ℝ}, 1 ≤ n → 1 ≤ S → ∀ ω : X.Ω,
    (∀ u ∈ closedBall (0 : Pt m) n, ∀ v ∈ closedBall (0 : Pt m) n,
      ∀ γ : RectifiableCurve (Pt m), IsOneOptimal ((normalized X).ρ ω) univ u v γ →
        ∀ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∈ closedBall (0 : Pt m) K) →
    (∀ x ∈ closedBall (0 : Pt m) K, ∀ y ∈ closedBall (0 : Pt m) K,
      |(normalized X).passTime ω x y - dist x y| ≤ A * (S * √(dist x y) + S ^ 2)) →
    ∀ {ε : ℝ}, 0 ≤ ε → ε ≤ min 1 (timeConstant X) →
    ∀ γ : RectifiableCurve (Pt m), γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ →
      NearCurve (X.ρ ω) ε γ → Aligned γ (L * S ^ 2) (a / (4 * b)) α := by
  obtain ⟨L, δ, hL, hd, hα', hcut⟩ := alignment_cutoff ha hb hα A
  refine ⟨L, hL, ?_⟩
  intro K n S hn hS ω hball hmetric ε hε he γ h0 h1 hγ
  obtain ⟨R, hR, hscale, hNR, hsmall, hW⟩ := hcut S hS
  have hq : Measurable (X.ρ ω) := X.measurable_ρ.comp measurable_prodMk_left
  obtain ⟨he₁, he₂⟩ := le_min_iff.mp he
  refine aligned_of_direction hq ha hb (hab ω) hε he₁ hγ hR.le hα.le hW ?_
  intro s t hs hst ht hch hp
  have hn' := zero_lt_one.trans_le hn
  have hx : (0 : Pt m) ∈ closedBall 0 n := mem_closedBall_self hn'.le
  have hy : n • (e₁ : Pt m) ∈ closedBall (0 : Pt m) n := by
    rw [mem_closedBall_zero_iff, norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_pos hn', mul_one]
  rw [h0] at hp
  have hh := subarc_direction (normalized X) ω hA hS hR hscale hd.le hNR hsmall hball hmetric
    hx hy (normalized_oneOptimal X ω hε he₂ h0 h1 hγ) hs hst ht hch hp
  rw [direction_axis hn'] at hh
  exact hh.trans hα'

end FPP3
