module

public import FPP3.Braids.AffineMatches
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the endpoint net by an arbitrarily high power
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


theorem match_net_scale (hδ : 0 < δ) (hd : δ ≤ 1) :
    ∃ k : ℕ, 1 ≤ k ∧ meshRadius k ≤ δ ∧ (k:ℝ) ≤ 2/δ := by
  let k := ⌈1/δ⌉₊
  have he : 1 ≤ 1/δ := (one_le_div hδ).mpr hd
  have hh : 1/δ ≤ (k:ℝ) := Nat.le_ceil _
  have hk := he.trans hh
  refine ⟨k,by exact_mod_cast hk,?_,?_⟩
  · have hi : (k:ℝ)⁻¹ ≤ δ := by
      rw [inv_le_comm₀ (by positivity) hδ,← one_div]
      exact hh
    exact (pow_le_pow_left₀ (by positivity) hi 2).trans (by nlinarith)
  have ht : (k:ℝ) < 1/δ+1 := Nat.ceil_lt_add_one (by positivity)
  rw [show (2:ℝ)/δ = 1/δ+1/δ by ring]
  linarith

theorem affine_count (m : ℕ) (hδ : 0 < δ) (hk : 1 ≤ k) (h : (k:ℝ) ≤ 2/δ) (M : ℝ) :
    Fintype.card (AffineNet m k)*(5*δ)^(M+9) ≤
      ((4*(m:ℝ)+1)^4*2^8*5^(M+9)*δ)*δ^M := by
  have hc := (mesh_pair_count m hk).trans
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Nat.cast_nonneg _) h 8)
      (by positivity))
  refine (mul_le_mul_of_nonneg_right hc (by positivity : 0 ≤ (5*δ)^(M+9))).trans_eq ?_
  rw [Real.mul_rpow (by positivity) hδ.le,Real.rpow_add hδ,show (9:ℝ) = ((9:ℕ):ℝ) by norm_num,
    Real.rpow_natCast]
  field_simp

theorem affine_count_small (m : ℕ) (M : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∃ k : ℕ, 1 ≤ k ∧ meshRadius k ≤ δ ∧
      Fintype.card (AffineNet m k)*(5*δ)^(M+9) ≤ δ^M := by
  let K := (4*(m:ℝ)+1)^4*2^8*5^(M+9)
  have hK : 0 < K := by unfold K; positivity
  filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds
    (gt_mem_nhds (show (0:ℝ) < min 1 (1/K) by positivity))] with δ hδ h
  change 0 < δ at hδ
  obtain ⟨hd,hk⟩ := lt_min_iff.mp (show δ < min 1 (1/K) from h)
  obtain ⟨k,hl,hr,hu⟩ := match_net_scale hδ hd.le
  refine ⟨k,hl,hr,(affine_count m hδ hl hu M).trans ?_⟩
  exact mul_le_of_le_one_left (by positivity) ((le_div_iff₀' hK).mp hk.le)

theorem tendsto_match_radius :
    Tendsto (fun δ : ℝ => 5*δ) (𝓝[>] (0:ℝ)) (𝓝[>] (0:ℝ)) := by
  refine tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩
  · have ht := (continuous_const.mul continuous_id' :
      Continuous (fun δ : ℝ => 5*δ)).continuousWithinAt (x := 0) (s := Ioi 0)
    have hh : Tendsto (fun δ : ℝ => 5*δ) (𝓝[>] (0:ℝ)) (𝓝 (5*0)) := ht.tendsto
    rwa [mul_zero] at hh
  filter_upwards [self_mem_nhdsWithin] with δ hδ
  exact mul_pos (by norm_num) (show 0 < δ from hδ)

end FPP3
