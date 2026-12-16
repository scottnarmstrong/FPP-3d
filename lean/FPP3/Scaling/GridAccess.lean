module

public import FPP3.Scaling.GridLinks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Approximating real endpoints by grid endpoints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k l : ℕ} {S : TimePoint → TimePoint → ℝ} {D γ : ℝ} {p q : TimePoint}

def GridAccess (S : TimePoint → TimePoint → ℝ) (R k : ℕ) (B : ℝ) : Prop :=
  ∀ p : TimePoint, ‖p‖ ≤ (R:ℝ) →
    (∃ i : ScaleSite R k, dist p (gridNode i) ≤ 7 * timeMesh k ∧ S p (gridNode i) ≤ B) ∧
    ∃ i : ScaleSite R k, dist p (gridNode i) ≤ 7 * timeMesh k ∧ S (gridNode i) p ≤ B

theorem node_convergence {u : ℕ → TimePoint}
    (hu : ∀ l, dist p (u l) ≤ 7*timeMesh l) : Tendsto u atTop (𝓝 p) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have ht := timeMesh_tendsto.const_mul (7:ℝ)
  rw [mul_zero] at ht
  exact squeeze_zero (fun _ => dist_nonneg) (fun l => (dist_comm _ _).le.trans (hu l)) ht

theorem adjacent_nodes (hx : dist p.2 q.2 ≤ 2*timeMesh k)
    {r : TimePoint} (hy : dist p.2 r.2 ≤ 2*timeMesh (k+1)) :
    dist q.2 r.2 ≤ 3*timeMesh k := by
  rw [timeMesh_succ] at hy
  exact (dist_triangle_left _ _ p.2).trans (by linarith only [hx,hy])

theorem grid_access (h : ChordTriangle S) (hD : 0 < D) (hγ : 0 < γ)
    (hg : ∀ l, k ≤ l → GridLinks S R l D γ) :
    GridAccess S R k (jumpBudget D γ k) := by
  intro p hp
  rw [Prod.norm_def,max_le_iff,Real.norm_eq_abs] at hp
  obtain ⟨⟨u,hu⟩,⟨v,hv⟩⟩ := grid_both_sides hp.1 hp.2
  have ha (l) : dist p (gridNode (u l)) ≤ 7 * timeMesh l := by
    rw [Prod.dist_eq,max_le_iff,Real.dist_eq,abs_sub_comm]
    obtain ⟨⟨h₁,h₂⟩,h₃⟩ := hu l
    exact ⟨abs_le.mpr ⟨(by linarith only [timeMesh_pos l] : - (7*timeMesh l) ≤
      5*timeMesh l).trans h₁,h₂⟩,h₃.trans (by linarith only [timeMesh_pos l])⟩
  have hb (l) : dist p (gridNode (v l)) ≤ 7 * timeMesh l := by
    rw [Prod.dist_eq,max_le_iff,Real.dist_eq]
    obtain ⟨⟨h₁,h₂⟩,h₃⟩ := hv l
    exact ⟨abs_le.mpr ⟨(by linarith only [timeMesh_pos l] : - (7*timeMesh l) ≤
      5*timeMesh l).trans h₁,h₂⟩,h₃.trans (by linarith only [timeMesh_pos l])⟩
  refine ⟨⟨u k,ha k,?_⟩,⟨v k,hb k,?_⟩⟩
  · refine jump_chain h.flip hD hγ (node_convergence ha) (fun l hl => ?_)
    refine (hg l hl (u l) (u (l+1))).2 ⟨?_,?_⟩
    · obtain ⟨h₁,h₂⟩ := (hu l).1
      obtain ⟨h₃,h₄⟩ := (hu (l+1)).1
      rw [timeMesh_succ] at h₃ h₄
      simp only [gridNode,mem_Icc]
      constructor <;> linarith only [h₁,h₂,h₃,h₄,timeMesh_pos l]
    · rw [dist_comm]
      exact adjacent_nodes (p := p) (hu l).2 (hu (l+1)).2
  · refine jump_chain h hD hγ (node_convergence hb) (fun l hl => ?_)
    refine (hg l hl (v l) (v (l+1))).1 ⟨?_,adjacent_nodes (p := p) (hv l).2 (hv (l+1)).2⟩
    obtain ⟨h₁,h₂⟩ := (hv l).1
    obtain ⟨h₃,h₄⟩ := (hv (l+1)).1
    rw [timeMesh_succ] at h₃ h₄
    simp only [gridNode,mem_Icc]
    constructor <;> linarith only [h₁,h₂,h₃,h₄,timeMesh_pos l]

end FPP3
