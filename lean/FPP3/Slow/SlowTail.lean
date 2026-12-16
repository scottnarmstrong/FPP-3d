module

public import FPP3.Braids.RegionalStepBound
public import FPP3.Braids.MeshCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential errors dominate the polynomial cost of both grids
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {ρ D K C δ A s : ℝ}

theorem slow_exponential_majorant (hρ : 0 < ρ) (hD : 0 < D) :
    ∃ K : ℝ, 0 < K ∧ ∀ s : ℝ, 0 < s → exp (-(D/s^ρ)) ≤ K*s^6 := by
  obtain ⟨N,hN⟩ := exists_nat_ge (6/ρ)
  have he : (6:ℝ) ≤ ρ*(N:ℝ) := by
    rw [mul_comm]
    exact (div_le_iff₀ hρ).mp hN
  let K := (Nat.factorial N:ℝ)/D^N
  have hK : 0 ≤ K := by unfold K; positivity
  refine ⟨max 1 K,lt_of_lt_of_le zero_lt_one (le_max_left _ _),?_⟩
  intro s hs
  rcases le_total s 1 with h | h
  · have ht := Real.pow_div_factorial_le_exp (D/s^ρ) (by positivity) N
    have h₀ : (0:ℝ) < (Nat.factorial N:ℝ) := by exact_mod_cast Nat.factorial_pos N
    rw [exp_neg]
    refine (inv_anti₀ (by positivity) ht).trans ?_
    have hp : (s^ρ)^N ≤ s^6 := by
      rw [← Real.rpow_mul_natCast hs.le,← Real.rpow_natCast s 6]
      exact Real.rpow_le_rpow_of_exponent_ge hs h (by simpa using he)
    rw [div_pow,inv_div,div_div_eq_mul_div,← div_mul_eq_mul_div]
    exact mul_le_mul (le_max_right _ _) hp (by positivity) (zero_le_one.trans (le_max_left _ _))
  have hh : exp (-(D/s^ρ)) ≤ 1 := Real.exp_le_one_iff.mpr (by simp only [neg_nonpos]; positivity)
  exact hh.trans (one_le_mul_of_one_le_of_one_le (le_max_left _ _) (one_le_pow₀ h))

theorem slow_short_tail (hρ : 0 < ρ) (hC : 0 < C) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ s : ℝ, 0 < s →
      2*exp (-((δ/2)^2/(C*s^ρ))) ≤ K*s^6 := by
  obtain ⟨K,hK,hh⟩ := slow_exponential_majorant hρ (by positivity : 0 < (δ/2)^2/C)
  refine ⟨2*K,by positivity,?_⟩
  intro s hs
  rw [← div_div,mul_assoc]
  exact mul_le_mul_of_nonneg_left (hh s hs) (by norm_num)

theorem slow_spatial_union_tail (hρ : 0 < ρ) (hC : 0 < C) (hδ : 0 < δ) (R : ℕ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ N : ℕ, 1 ≤ N → ∀ s : ℝ, s = A/N →
      (Fintype.card (WindowMesh R N) : ℝ) * (2*exp (-((δ/2)^2/(C*s^ρ)))) ≤ D/(N:ℝ)^2 := by
  obtain ⟨K,hK,hh⟩ := slow_short_tail hρ hC hδ
  refine ⟨(4*(R:ℝ)+1)^2 * K * A^6,by positivity,?_⟩
  intro N hN s he
  subst s
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  refine (mul_le_mul (window_count R hN) (hh _ (div_pos hA hN')) (by positivity)
    (by positivity)).trans_eq ?_
  field_simp

theorem slow_mesh_tail (R : ℕ) (hK : 0 < K) (hδ : 0 < δ) :
    ∀ᶠ k : ℕ in atTop,
      (Fintype.card (WindowMesh R k × WindowMesh R k) : ℝ) * (K*(meshTime k)^6) ≤ δ := by
  have ht := ((tendsto_natCast_atTop_atTop (R := ℝ)).inv_tendsto_atTop.pow 10).const_mul
    ((4*(R:ℝ)+1)^4 * K)
  rw [zero_pow (by decide : 10 ≠ 0),mul_zero] at ht
  filter_upwards [ht.eventually (ge_mem_nhds hδ),eventually_ge_atTop (1:ℕ)] with k hk hk'
  have he : (0:ℝ) < k := by exact_mod_cast hk'
  refine (mul_le_mul_of_nonneg_right (mesh_pair_count R hk') (by positivity :
    0 ≤ K*(meshTime k)^6)).trans ?_
  refine le_trans (le_of_eq ?_) hk
  simp only [meshTime,Pi.inv_apply]
  field_simp

end FPP3
