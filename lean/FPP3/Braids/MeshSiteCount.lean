module

public import FPP3.Braids.SiteLabels
public import FPP3.Braids.MeshSpeed
public import FPP3.Braids.DyadicPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic bound for the full catalogue of mesh sites
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {Q : Bool → ℕ → ℕ → RationalField → ℝ}
variable {κ : ℕ → Kernel RationalField RationalField}


theorem siteLabels_mesh_count (hN : 1 ≤ R) (hu : 0 < u)
    (hu' : R⁻¹ ≤ K*u) :
    ((siteLabels u R).card:ℝ) ≤ (4*K+5)^2 * R^4 := by
  refine (siteLabels_card u R).trans ?_
  have hR := zero_lt_one.trans_le hN
  have hh : 1 ≤ K*u*R := (inv_le_iff_one_le_mul₀ hR).mp hu'
  have hc : 2*R/u ≤ 2*K*R^2 := by
    rw [div_le_iff₀ hu]
    linarith only [mul_le_mul_of_nonneg_left hh hR.le]
  have ht := Nat.ceil_lt_add_one (show 0 ≤ 2*R/u by positivity)
  have he : 2*(⌈2*R/u⌉₊:ℝ)+3 ≤ (4*K+5)*R^2 := by
    linarith only [hc,ht,one_le_pow₀ (n:=2) hN]
  have hs := pow_le_pow_left₀ (by positivity) he 2
  exact hs.trans_eq (by ring)

abbrev MeshSite (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (n : ℕ) :=
  Fin (2^n) × ↥(siteLabels (motionWidth ν ρ n) (2^n))

theorem meshSite_card (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∀ᶠ n : ℕ in atTop, (Fintype.card (MeshSite ν ρ n):ℝ) ≤ ((2:ℝ)^n)^6 := by
  obtain ⟨K,hK,hh⟩ := gauge_ratio_power hρ hr (by norm_num : (1:ℝ)/2 < 1)
  filter_upwards [(powerBound_const (sq_nonneg (4*K+5))).dyadic_le] with n hn
  have hu := motionWidth_floor (hh ν hν) hK hν hr (le_refl n)
  have hc := siteLabels_mesh_count (one_le_pow₀ (n:=n) (by norm_num : (1:ℝ) ≤ 2))
    (motionWidth_pos hν hr n) hu
  unfold MeshSite
  rw [Fintype.card_prod,Fintype.card_fin,Fintype.card_coe]
  push_cast
  refine (mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ (2:ℝ)^n)).trans ?_
  refine le_trans (b := (2:ℝ)^n * (2^n * (2^n : ℝ)^4)) ?_ (by exact le_of_eq (by ring))
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hn (by positivity)) (by positivity)

end FPP3
