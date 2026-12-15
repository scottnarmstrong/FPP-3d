module

public import FPP3.Braids.ProjectedChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two longer and shorter chords and their record budgets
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

theorem chord_dist (he : ‖e‖ = 1) (hxy : y-x = s • e) (hs : 0 ≤ s) :
    dist x y = s := by
  rw [dist_comm,dist_eq_norm,hxy,norm_smul,he,Real.norm_eq_abs,abs_of_nonneg hs,mul_one]

theorem chord_extensions (he : ‖e‖ = 1) (hxy : y-x = s • e)
    (ht : 0 < t) (hts : 16*t ≤ s) :
    ∃ p q p' q' : Pt m,
      dist p q = s+2*t ∧ dist p' q' = s-2*t ∧
      ⟪q-p,e⟫ = dist p q ∧ ⟪q'-p',e⟫ = dist p' q' ∧
      p + t • e = x ∧ p' + t • (-e) = x ∧ q + t • (-e) = y ∧ q' + t • e = y := by
  have hs : 0 < s := by linarith
  have hd := chord_dist he hxy hs.le
  obtain ⟨e',p,q,p',q',_,he',hl,hr,h₁,h₂,h₃,h₄,h₅,h₆,_⟩ :=
    exists_profile_points (show 0 < 16*t by positivity) (hts.trans_eq hd.symm)
  rw [hd] at he' hl hr
  have heq : e' = e := by
    have hh := congrArg (fun z : Pt m => s⁻¹ • z) (he'.symm.trans hxy)
    simpa only [smul_smul,inv_mul_cancel₀ hs.ne',one_smul] using hh
  subst e'
  rw [show 16*t/16=t by ring] at h₃ h₄ h₅ h₆
  exact ⟨p,q,p',q',by linarith only [hl],by linarith only [hr],h₁,h₂,h₃,h₄,h₅,h₆⟩

theorem profileScale_pair_le (hm : 1 ≤ m) (hA : 0 < A) (hχ : 0 ≤ χ)
    (h : ProfileScale X A χ L) (hd : dist p q ∈ Icc 1 L) (hu : dist p q ≤ s) :
    IsOs X.P 1 (A*s^χ) (fun ω => |X.passTime ω p q - dist p q|) := by
  have hp := zero_lt_one.trans_le hd.1
  refine (profileScale_pair hm h p q hd).mono_scale zero_le_one
    (mul_pos hA (by positivity)) ?_
  exact mul_le_mul_of_nonneg_left (rpow_le_rpow hp.le hu hχ) hA.le

end FPP3
