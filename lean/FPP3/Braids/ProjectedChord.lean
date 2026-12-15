module

public import FPP3.Braids.BoxConnection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing point costs to a projection by extending and shortening a chord
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}

theorem projected_chord (hb : ∀ ω y, X.ρ ω y ≤ b) (ω : X.Ω)
    (hpq : ⟪q-p,e⟫ = dist p q) (hpq' : ⟪q'-p',e⟫ = dist p' q')
    {α β γ η : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (hγ : 0 ≤ γ) (hη : 0 ≤ η)
    (hp : X.passTime ω p u - ⟪u-p,e⟫ ≤ α)
    (hp' : X.passTime ω p' u + ⟪u-p',e⟫ ≤ β)
    (hq : X.passTime ω q v + ⟪v-q,e⟫ ≤ γ)
    (hq' : X.passTime ω q' v - ⟪v-q',e⟫ ≤ η) :
    |X.passTime ω u v - ⟪v-u,e⟫| ≤ (α+β)+(γ+η) +
      (|X.passTime ω p q - dist p q| + |X.passTime ω p' q' - dist p' q'|) := by
  have he : dist p q = ⟪v-u,e⟫ + ⟪u-p,e⟫ - ⟪v-q,e⟫ := by
    rw [← hpq,← inner_add_left,← inner_sub_left]
    congr 1
    abel
  have he' : ⟪v-u,e⟫ = dist p' q' + ⟪v-q',e⟫ - ⟪u-p',e⟫ := by
    rw [← hpq',← inner_add_left,← inner_sub_left]
    congr 1
    abel
  rw [abs_le]
  constructor
  · have h₁ := passTime_triangle hb ω p u q
    have h₂ := passTime_triangle hb ω u v q
    rw [passTime_comm ω v q] at h₂
    linarith only [he,hp,hq,h₁,h₂,hβ,hη,neg_abs_le (X.passTime ω p q - dist p q),
      abs_nonneg (X.passTime ω p' q' - dist p' q')]
  · have h₁ := passTime_triangle hb ω u p' v
    have h₂ := passTime_triangle hb ω p' q' v
    rw [passTime_comm ω u p'] at h₁
    linarith only [he',hp',hq',h₁,h₂,hα,hγ,le_abs_self (X.passTime ω p' q' - dist p' q'),
      abs_nonneg (X.passTime ω p q - dist p q)]

theorem projected_excess (he : ‖e‖ = 1) (hxy : y-x = s • e) (hs : 0 < s)
    (ht : t ≤ s) (hB : ChordBox B x e t w) (hB' : ChordBox B' y e t w)
    (hu : u ∈ B) (hv : v ∈ B') :
    0 ≤ dist u v - ⟪v-u,e⟫ ∧ dist u v - ⟪v-u,e⟫ ≤ 4*w^2/s := by
  have hu' := hB.2.1 u hu x (chordBox_center hB)
  have hv' := hB'.2.1 v hv y (chordBox_center hB')
  have hp := (profile_excess he hs hxy le_rfl (by linarith only [ht,hs]) hu' hv').1
  have hm : ‖perp e (v-u)‖ ≤ 2*w := by
    rw [show v-u = (v-y)-(u-x)+(y-x) by abel,perp_add,perp_sub,hxy,
      perp_smul,perp_self he,smul_zero,add_zero]
    refine (norm_sub_le _ _).trans ?_
    rw [two_mul]
    exact add_le_add (chordBox_perp hB' he _ hv) (chordBox_perp hB he _ hu)
  rw [dist_comm,dist_eq_norm]
  constructor
  · have hh := abs_real_inner_le_norm (v-u) e
    rw [he,mul_one] at hh
    exact sub_nonneg.mpr ((le_abs_self _).trans hh)
  · refine (norm_sub_inner_le he (lt_of_lt_of_le (by positivity) hp)).trans ?_
    rw [div_le_div_iff₀ (by linarith only [hs,hp]) hs]
    have h₁ := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hm 2) hs.le
    have h₂ := mul_le_mul_of_nonneg_right hp (sq_nonneg w)
    linarith only [h₁,h₂]

end FPP3
