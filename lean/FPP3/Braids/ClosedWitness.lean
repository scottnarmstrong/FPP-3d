module

public import FPP3.Braids.RationalTimes
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closedness of a condition witnessed in a compact set
-/

public section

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
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}

theorem closed_all {E : Type*} [TopologicalSpace E] {ι : Sort*} {A : E → ι → Prop}
    (h : ∀ i, IsClosed {x | A x i}) : IsClosed {x | ∀ i, A x i} := by
  rw [Set.ofPred_forall]
  exact isClosed_iInter h

theorem closed_witness {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    {S : Set F} (hS : IsCompact S) {A : E → F → Prop}
    (h : IsClosed {w : E × F | A w.1 w.2}) :
    IsClosed {x | ∃ z ∈ S, A x z} := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hS
  have hc : Continuous (fun w : E × S => (w.1,(w.2 : F))) :=
    continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd)
  have he : {x | ∃ z ∈ S, A x z} = Prod.fst '' {w : E × S | A w.1 w.2} := by
    ext x
    constructor
    · rintro ⟨z,hz,hz'⟩
      exact ⟨(x,⟨z,hz⟩),hz',rfl⟩
    · rintro ⟨⟨y,z⟩,hz,rfl⟩
      exact ⟨z,z.property,hz⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ (h.preimage hc)

theorem closed_ball_witness {E : Type*} [TopologicalSpace E] (H : ℝ)
    {A : E → BraidSpace → Prop}
    (h : IsClosed {w : E × BraidSpace | A w.1 w.2}) :
    IsClosed {x | ∃ z, ‖z‖ ≤ H ∧ A x z} := by
  simpa only [mem_closedBall,dist_zero_right] using
    closed_witness (A := A) (isCompact_closedBall (0:BraidSpace) H) h

end FPP3
