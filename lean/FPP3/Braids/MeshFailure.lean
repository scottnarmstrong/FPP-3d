module

public import FPP3.Braids.CellFailure
public import FPP3.Braids.MeshTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From all pairs of mesh cells to the entire bounded window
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

def HasWindowBound (D : BraidCost) (t u B ε : ℝ) : Prop :=
  ∀ x y, ‖x‖ ≤ B → ‖y‖ ≤ B → |fieldCorrection D t u x y| ≤ ε

theorem mesh_window_bound (D : BraidCost) (hk : 1 ≤ k) (hB : B ≤ (R:ℝ))
    (h : ∀ i j, HasCellBound D t u (windowPoint R k i) (windowPoint R k j) (meshRadius k) ε) :
    HasWindowBound D t u B ε := by
  intro x y hx hy
  obtain ⟨i,hi⟩ := windowPoint_cover hk (hx.trans hB)
  obtain ⟨j,hj⟩ := windowPoint_cover hk (hy.trans hB)
  exact h i j x y hi hj

theorem mesh_failure [IsFiniteMeasure P] {D : Ω → BraidCost}
    (hk : 1 ≤ k) (hB : B ≤ (R:ℝ))
    (h : ∀ i j, P.real {ω | ¬ HasCellBound (D ω) t u (windowPoint R k i)
        (windowPoint R k j) (meshRadius k) ε} ≤ a) :
    P.real {ω | ¬ HasWindowBound (D ω) t u B ε} ≤ (Fintype.card (WindowMesh R k × WindowMesh R k) : ℝ) * a := by
  let A (ij : WindowMesh R k × WindowMesh R k) :=
    {ω | ¬ HasCellBound (D ω) t u (windowPoint R k ij.1) (windowPoint R k ij.2) (meshRadius k) ε}
  refine finite_failure_union (A := A) ?_ (fun ij => h ij.1 ij.2)
  intro ω hω
  by_contra he
  apply hω
  refine mesh_window_bound (D ω) hk hB ?_
  intro i j
  by_contra hf
  exact he (mem_iUnion.mpr ⟨(i,j),hf⟩)

end FPP3
