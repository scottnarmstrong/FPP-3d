module

public import FPP3.Prism.BoxGrid
public import FPP3.Braids.WindowMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Finite space-time grids for dyadic chaining
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k : ℕ} {t : ℝ} {x : BraidSpace}

noncomputable def timeMesh (k : ℕ) : ℝ := ((2:ℝ) ^ k)⁻¹
abbrev ScaleSite (R k : ℕ) := BoxGrid ((R+6)*2^k)

noncomputable def gridTime (i : ScaleSite R k) : ℚ := tickValue i.1 / (2:ℚ)^k

noncomputable def gridSpace (i : ScaleSite R k) : BraidSpace :=
  Pt.tr (gridCenter (timeMesh k) 0 i.2)

theorem timeMesh_pos (k : ℕ) : 0 < timeMesh k := by unfold timeMesh; positivity

theorem timeMesh_le_one (k : ℕ) : timeMesh k ≤ 1 :=
  inv_le_one_of_one_le₀ (one_le_pow₀ (by norm_num))

theorem timeMesh_succ (k : ℕ) : timeMesh (k+1) = timeMesh k / 2 := by
  rw [timeMesh,timeMesh,pow_succ,mul_inv,div_eq_mul_inv,mul_comm]

theorem timeMesh_tendsto : Tendsto timeMesh atTop (𝓝 0) :=
  (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).inv_tendsto_atTop

theorem gridTime_cast (i : ScaleSite R k) :
    (gridTime i : ℝ) = timeMesh k * tickValue i.1 := by
  simp [gridTime,timeMesh,div_eq_inv_mul]

theorem scaleSite_cover (k : ℕ) (ht : |t| ≤ (R:ℝ)+6) (hx : ‖x‖ ≤ (R:ℝ)) :
    ∃ i : ScaleSite R k, |t - (gridTime i:ℝ)| ≤ timeMesh k ∧ dist x (gridSpace i) ≤ 2*timeMesh k := by
  let m := (R+6)*2^k
  let h := timeMesh k
  have hp := timeMesh_pos k
  have he : timeMesh k * (m:ℝ) = (R:ℝ)+6 := by
    unfold m timeMesh
    push_cast
    field_simp
  let v : Pt 2 := Pt.mk 0 x
  have hv : ‖v‖ = ‖x‖ := by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_
    rw [norm_sq_eq_lon_tr]
    simp [v]
  refine ⟨(meshTick m h t,gridCode m h v),?_,?_⟩
  · rw [gridTime_cast]
    exact meshTick_error hp (ht.trans_eq he.symm)
  have hh := grid_distance hp (show ‖v‖ ≤ h * (m:ℝ) from
    hv.trans_le (hx.trans ((le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 6)).trans_eq he.symm)))
  rw [Labels.dist_eq_norm_tr_sub (gridCenter_depth _ _ _).symm] at hh
  rw [dist_eq_norm]
  exact hh

/-- At every resolution choose one grid point on each side in time.
At the next resolution the intervals for the chosen times are disjoint. -/
theorem grid_both_sides (ht : |t| ≤ (R:ℝ)) (hx : ‖x‖ ≤ (R:ℝ)) :
    (∃ i : ∀ k, ScaleSite R k, ∀ k,
      (gridTime (i k):ℝ)-t ∈ Icc (5*timeMesh k) (7*timeMesh k) ∧
        dist x (gridSpace (i k)) ≤ 2*timeMesh k) ∧
    (∃ i : ∀ k, ScaleSite R k, ∀ k,
      t-(gridTime (i k):ℝ) ∈ Icc (5*timeMesh k) (7*timeMesh k) ∧
        dist x (gridSpace (i k)) ≤ 2*timeMesh k) := by
  obtain ⟨hl,hu⟩ := abs_le.mp ht
  constructor
  · have hb (k) : |t+6*timeMesh k| ≤ (R:ℝ)+6 := by
      exact abs_le.mpr ⟨by linarith only [hl,timeMesh_pos k],by linarith only [hu,timeMesh_le_one k]⟩
    choose i hi he using fun k => scaleSite_cover k (hb k) hx
    refine ⟨i,fun k => ⟨?_,he k⟩⟩
    obtain ⟨h₁,h₂⟩ := abs_le.mp (hi k)
    constructor <;> linarith only [h₁,h₂]
  · have hb (k) : |t-6*timeMesh k| ≤ (R:ℝ)+6 := by
      exact abs_le.mpr ⟨by linarith only [hl,timeMesh_le_one k],by linarith only [hu,timeMesh_pos k]⟩
    choose i hi he using fun k => scaleSite_cover k (hb k) hx
    refine ⟨i,fun k => ⟨?_,he k⟩⟩
    obtain ⟨h₁,h₂⟩ := abs_le.mp (hi k)
    constructor <;> linarith only [h₁,h₂]

end FPP3
