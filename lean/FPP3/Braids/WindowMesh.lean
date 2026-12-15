module

public import FPP3.Braids.MeshTime
public import FPP3.Prism.Grid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A polynomial-size net for each fixed transverse ball
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}

abbrev WindowMesh (R k : ℕ) := Grid (2*R*k^2)

noncomputable def windowPoint (R k : ℕ) (i : WindowMesh R k) : BraidSpace :=
  Pt.tr (gridCenter (meshRadius k/2) 0 i)

theorem windowPoint_bound (R k : ℕ) :
    ∃ B : ℝ, ∀ i, ‖windowPoint R k i‖ ≤ B := by
  obtain ⟨B,hB⟩ := (Set.finite_range (fun i => ‖windowPoint R k i‖)).bddAbove
  exact ⟨B,fun i => hB (mem_range_self i)⟩

theorem windowPoint_cover (hk : 1 ≤ k) (hx : ‖x‖ ≤ (R:ℝ)) :
    ∃ i, dist x (windowPoint R k i) ≤ meshRadius k := by
  have hp : (0:ℝ) < k := by exact_mod_cast hk
  let v : Pt 2 := Pt.mk 0 x
  have hv : ‖v‖ = ‖x‖ := by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_
    rw [norm_sq_eq_lon_tr]
    simp [v]
  have h : ‖v‖ ≤ meshRadius k/2 * ((2*R*k^2:ℕ):ℝ) := by
    rw [hv]
    refine hx.trans_eq ?_
    unfold meshRadius
    push_cast
    field_simp
  have hh := grid_distance (by unfold meshRadius; positivity) h
  refine ⟨gridCode (2*R*k^2) (meshRadius k/2) v,?_⟩
  rw [IsotropicVariance.Paper.Proofs.Labels.dist_eq_norm_tr_sub
    (gridCenter_depth _ _ _).symm,mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] at hh
  rw [dist_eq_norm]
  exact hh

end FPP3
