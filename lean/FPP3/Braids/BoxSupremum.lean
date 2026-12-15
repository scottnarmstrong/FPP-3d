module

public import FPP3.Braids.CanonicalBoxes
public import IsotropicVariance.Paper.Proofs.Profiles.ProfilesShort
public import IsotropicVariance.Paper.Proofs.Profiles.RowEnergy
public import IsotropicVariance.Paper.Proofs.Profiles.ParentBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential costs pass to rectangular suprema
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
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}

theorem passTime_box_supremum (hb : ∀ ω y, X.ρ ω y ≤ b)
    (hB : B.Nonempty) (hB' : B'.Nonempty) (hθ : 0 < θ)
    {U : X.Ω → ℝ} (hU : IsOs X.P 1 θ U)
    (he : ∀ ω, ∀ u ∈ B, ∀ v ∈ B', |X.passTime ω u v - dist u v| ≤ U ω) :
    IsOs X.P 1 θ (fun ω => ⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) := by
  let : Nonempty B := hB.to_subtype
  let : Nonempty B' := hB'.to_subtype
  refine IsOs.mono hU zero_le_one hθ ?_ (ae_of_all _ fun ω => ?_)
  · refine aemeasurable_iSup₂_of_continuous
      (F := fun ω (u : B) (v : B') => |X.passTime ω u v - dist (u : Pt m) v|)
      (fun ω => continuous_abs_passTime_sub_dist hb ω B B') (fun ω => ?_)
      (fun u v => aemeasurable_abs_passTime_sub_dist X _ _)
    refine ⟨U ω,?_⟩
    rintro z ⟨⟨u,v⟩,rfl⟩
    exact he ω _ u.2 _ v.2
  · exact ciSup_le fun u => ciSup_le fun v => he ω _ u.2 _ v.2

theorem admissible_width (hp : p.IsAdmissible s W 1) :
    (∀ u ∈ p.first, dist u p.center₁ ≤ 2 * √m * W) ∧
    (∀ v ∈ p.second, dist v p.center₂ ≤ 2 * √m * W) := by
  obtain ⟨_,h₁,h₁',h₂,h₂',_⟩ := hp
  constructor
  · intro u hu
    refine (cubePair_dist_center₁_le p hu h₁).trans ?_
    linarith only [mul_le_mul_of_nonneg_left h₁' (sqrt_nonneg (m:ℝ))]
  · intro v hv
    refine (cubePair_dist_center₂_le p hv h₂).trans ?_
    linarith only [mul_le_mul_of_nonneg_left h₂' (sqrt_nonneg (m:ℝ))]

theorem admissible_width_sq (hs : 0 < s) (hA : 0 < A) (hχ : 0 ≤ χ)
    (hW : W^2 = s * (A*s^χ)) (hr : s ≤ r) (m : ℕ) :
    (2 * √m * W)^2 ≤ (4*(m:ℝ))*r*(A*r^χ) := by
  rw [mul_pow,mul_pow,Real.sq_sqrt (Nat.cast_nonneg _),hW]
  have h := mul_le_mul hr (mul_le_mul_of_nonneg_left (rpow_le_rpow hs.le hr hχ) hA.le)
    (by positivity) (hs.le.trans hr)
  linarith only [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg m : (0:ℝ) ≤ m)]

end FPP3
