module

public import FPP3.Scaling.RealField
public import FPP3.Scaling.DyadicSites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Summing costs to approach a point from either side in time
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k l : ℕ} {S : TimePoint → TimePoint → ℝ} {D γ : ℝ} {p q : TimePoint}

noncomputable def gridNode (i : ScaleSite R k) : TimePoint := (gridTime i,gridSpace i)

def GridJump (k : ℕ) (p q : TimePoint) : Prop :=
  q.1 - p.1 ∈ Icc (timeMesh k) (5 * timeMesh k) ∧ dist p.2 q.2 ≤ 3 * timeMesh k

def ChordTriangle (S : TimePoint → TimePoint → ℝ) : Prop :=
  (∀ p q z, S p z ≤ S p q + S q z) ∧ (∀ p, S p p = 0) ∧ Continuous (Function.uncurry S)

theorem ChordTriangle.flip (h : ChordTriangle S) : ChordTriangle (fun x y => S y x) :=
  ⟨fun p q z => (h.1 z q p).trans_eq (add_comm _ _),h.2.1,h.2.2.comp continuous_swap⟩

noncomputable def jumpBudget (D γ : ℝ) (k : ℕ) :=
  D * (timeMesh k)^γ / (1 - ((2:ℝ)⁻¹)^γ)

theorem jumpBudget_nonneg (hD : 0 < D) (hγ : 0 < γ) (k : ℕ) : 0 ≤ jumpBudget D γ k :=
  div_nonneg (mul_nonneg hD.le (Real.rpow_pos_of_pos (timeMesh_pos k) γ).le)
    (sub_nonneg.mpr (Real.rpow_le_one (by norm_num) (by norm_num) hγ.le))

theorem jumpBudget_tendsto (D : ℝ) (hγ : 0 < γ) :
    Tendsto (jumpBudget D γ) atTop (𝓝 0) := by
  have hh := timeMesh_tendsto.rpow_const (Or.inr hγ.le)
  rw [Real.zero_rpow hγ.ne'] at hh
  unfold jumpBudget
  simpa only [mul_zero,zero_div] using
    (hh.const_mul D).div_const (1 - ((2:ℝ)⁻¹)^γ)

theorem jumpBudget_step (D : ℝ) (hγ : 0 < γ) (k : ℕ) :
    D * (timeMesh k)^γ + jumpBudget D γ (k+1) = jumpBudget D γ k := by
  have hx : ((2:ℝ)⁻¹)^γ < 1 := Real.rpow_lt_one (by norm_num) (by norm_num) hγ
  rw [jumpBudget,jumpBudget,timeMesh_succ,div_eq_mul_inv (timeMesh k),
    Real.mul_rpow (timeMesh_pos k).le (by norm_num)]
  have he := sub_pos.mpr hx
  rw [← eq_sub_iff_add_eq,← sub_div,eq_div_iff he.ne']
  ring

theorem jump_chain {v : ℕ → TimePoint} (h : ChordTriangle S)
    (hD : 0 < D) (hγ : 0 < γ) (hv : Tendsto v atTop (𝓝 p))
    (hstep : ∀ l, k ≤ l → S (v l) (v (l+1)) ≤ D * (timeMesh l)^γ) :
    S (v k) p ≤ jumpBudget D γ k := by
  have hs (l : ℕ) (hl : k ≤ l) :
      S (v k) (v l) + jumpBudget D γ l ≤ jumpBudget D γ k := by
    induction l,hl using Nat.le_induction with
    | base => rw [h.2.1,zero_add]
    | succ l hl ih =>
      have he := h.1 (v k) (v l) (v (l+1))
      linarith only [he,hstep l hl,jumpBudget_step D hγ l,ih]
  have hc : Continuous (S (v k)) := h.2.2.comp (continuous_const.prodMk continuous_id)
  refine le_of_tendsto (hc.continuousAt.tendsto.comp hv) ?_
  filter_upwards [eventually_ge_atTop k] with l hl
  exact (le_add_of_nonneg_right (jumpBudget_nonneg hD hγ l)).trans (hs _ hl)

def GridLinks (S : TimePoint → TimePoint → ℝ) (R k : ℕ) (D γ : ℝ) : Prop :=
  ∀ i : ScaleSite R k, ∀ j : ScaleSite R (k+1),
    (GridJump k (gridNode i) (gridNode j) → S (gridNode i) (gridNode j) ≤ D*(timeMesh k)^γ) ∧
    (GridJump k (gridNode j) (gridNode i) → S (gridNode j) (gridNode i) ≤ D*(timeMesh k)^γ)

end FPP3
