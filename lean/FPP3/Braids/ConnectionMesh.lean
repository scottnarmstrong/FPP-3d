module

public import FPP3.Braids.RecordModel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial nets for inexpensive connections from and to a point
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem ScaledModel.point_tail (h : ScaledModel ν ρ) (hi : stepSize i ≤ 1)
    (x y : BraidSpace) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real {X | (stepSize i)^ρ * v ≤
      |rationalCorrection i X (x,y)|} ≤ 2*exp (-v) := by
  obtain ⟨p,q,hp⟩ := correction_origin_map i x y
  have ht := affineRational_preserves h.2.1 h.2.2.1 p q
  have hs := stepSize_pos i
  have hh := measure_ge_le_of_isOs (h.2.2.2.2.2.2.2 i hi) zero_lt_one (by positivity) hv
  rw [Real.rpow_one] at hh
  have hm : MeasurableSet {X | (stepSize i)^ρ * v ≤ |rationalOrigin i X|} :=
    measurableSet_le measurable_const (rationalOrigin_continuous i).abs.measurable
  simp only [hp]
  rw [measureReal_def]
  refine (ENNReal.toReal_mono ENNReal.ofReal_ne_top ?_).trans_eq
    (ENNReal.toReal_ofReal (by positivity))
  exact (ht.measure_preimage hm.nullMeasurableSet).trans_le hh

abbrev ConnectionMesh (n : ℕ) := WindowMesh 1 (2^n)

noncomputable def connectionPoint (W : ℝ) (n : ℕ) (k : ConnectionMesh n) : BraidSpace :=
  if n = 0 then 0 else W • windowPoint 1 (2^n) k

theorem connectionPoint_zero (W : ℝ) (k : ConnectionMesh 0) :
    connectionPoint W 0 k = 0 :=
  ite_eq_left rfl

theorem connectionPoint_cover (hW : 0 < W) (hx : ‖x‖ ≤ W) (n : ℕ) :
    ∃ k : ConnectionMesh n, dist x (connectionPoint W n k) ≤ W*dyadicSize n := by
  have hj : ‖W⁻¹ • x‖ ≤ ((1:ℕ):ℝ) := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hW),Nat.cast_one,← div_eq_inv_mul]
    exact (div_le_one hW).mpr hx
  obtain ⟨k,hk⟩ := windowPoint_cover (one_le_pow₀ (by decide : (1:ℕ) ≤ 2) (n := n)) hj
  refine ⟨k,?_⟩
  by_cases hn : n = 0
  · subst n
    simpa only [connectionPoint_zero,dist_zero_right,dyadicSize,pow_zero,inv_one,mul_one] using hx
  have he : meshRadius (2^n) ≤ dyadicSize n := by
    simpa only [Real.rpow_one] using dyadic_mesh_radius (γ := 1) le_rfl n
  have hh := mul_le_mul_of_nonneg_left (hk.trans he) hW.le
  rw [connectionPoint,ite_eq_right hn,dist_eq_norm]
  rw [← smul_inv_smul₀ hW.ne' x,← smul_sub,norm_smul,Real.norm_eq_abs,abs_of_pos hW,
    ← dist_eq_norm]
  exact hh


theorem connection_mesh_bound (n : ℕ) :
    (Fintype.card (ConnectionMesh n × ConnectionMesh (n+1)) : ℝ) ≤
      ((4*(2:ℝ)^0+1)^4 * ((2:ℝ)^(n+1))^8) := by
  have hh := mesh_pair_count 1 (one_le_pow₀ (by decide : (1:ℕ) ≤ 2) (n := n+1))
  have he : Fintype.card (ConnectionMesh n) ≤ Fintype.card (ConnectionMesh (n+1)) := by
    rw [grid_card,grid_card]
    gcongr
    norm_num
  have hs : Fintype.card (ConnectionMesh n × ConnectionMesh (n+1)) ≤
      Fintype.card (ConnectionMesh (n+1) × ConnectionMesh (n+1)) := by
    rw [Fintype.card_prod,Fintype.card_prod]
    exact Nat.mul_le_mul_right _ he
  refine (Nat.cast_le (α := ℝ) |>.mpr hs).trans ?_
  simpa only [Nat.cast_one,Nat.cast_pow,Nat.cast_ofNat,pow_zero] using hh

theorem connection_budget (ρ : ℝ) (hρ : 0 < ρ) (n : ℕ) (hv : 0 ≤ v) :
    (dyadicSize (n+1))^ρ * (v + 16 * ((n:ℝ)+1)) ≤
      (v+16) * (((n:ℝ)+1) * (dyadicRatio ρ)^n) := by
  rw [dyadicSize_factor,pow_succ]
  have hr := dyadicRatio_pos ρ
  have h₁ := mul_le_of_le_one_right (pow_nonneg hr.le n) (dyadicRatio_lt hρ).le
  have h₂ : v + 16*((n:ℝ)+1) ≤ (v+16)*((n:ℝ)+1) := by
    nlinarith only [mul_nonneg hv (Nat.cast_nonneg (α := ℝ) n)]
  exact (mul_le_mul h₁ h₂ (by positivity) (by positivity)).trans_eq (by ring)

end FPP3
